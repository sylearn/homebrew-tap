#!/usr/bin/env python3
"""Point the cask at AIUsage's latest release. Prints the new version, or nothing when it is current."""
import hashlib, json, os, re, sys, urllib.request
from pathlib import Path

CASK = Path(__file__).resolve().parents[1] / "Casks/aiusage.rb"


def get(url: str) -> bytes:
    headers = {"User-Agent": "homebrew-tap"}
    if url.startswith("https://api.github.com/") and os.getenv("GITHUB_TOKEN"):
        headers["Authorization"] = f"Bearer {os.environ['GITHUB_TOKEN']}"
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=300) as response:
        return response.read()


release = json.loads(get("https://api.github.com/repos/sylearn/AIUsage/releases/latest"))
version = release["tag_name"].removeprefix("v")
if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    sys.exit(f"Unexpected version: {version}")
name = f"AIUsage-{version}-macOS.zip"
asset = next((a for a in release["assets"] if a["name"] == name), None)
if asset is None:
    sys.exit(f"{name} is not in the release yet")

text = CASK.read_text()
digest = hashlib.sha256(get(asset["browser_download_url"])).hexdigest()
if asset.get("digest") and asset["digest"] != f"sha256:{digest}":
    sys.exit("The download does not match the checksum GitHub lists")
updated = re.sub(r'^  version ".*"$', f'  version "{version}"', text, count=1, flags=re.M)
updated = re.sub(r'^  sha256 ".*"$', f'  sha256 "{digest}"', updated, count=1, flags=re.M)
if updated != text:
    CASK.write_text(updated)
    print(version)
