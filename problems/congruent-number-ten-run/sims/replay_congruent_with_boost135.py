#!/usr/bin/env python3
"""Restore the declared Boost dependency, then replay A48's exact pinned driver.

This CI wrapper changes no research source and proves no new mathematical claim.
The original four dependency blobs and driver assertions are preserved exactly.
Setup and execution records are written only under SNIPER_REPLAY_OUT.
"""

import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time


HERE = Path(__file__).resolve().parent
PINS = {
    "verify_run_minima48.py": "996e362d2f3dbe287aba52306b85f6496e30b377",
    "verify_run_sieve48.cpp": "78e65b8d51469ee65a324f284111ec8602aca3e2",
    "verify_run_rank48.cpp": "95cb92456110893a7e84f951cece66a065b0fd48",
    "run_minima_points48.json": "5c5f807a64e91822c967fcca551c7faa365c24b5",
}


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def git_blob(path):
    data = path.read_bytes()
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def probe_boost():
    return subprocess.run(
        ["g++", "-std=c++17", "-x", "c++", "-fsyntax-only", "-"],
        input="#include <boost/multiprecision/cpp_int.hpp>\n",
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )


def main():
    require(len(sys.argv) <= 2, "Expected at most one worker-count argument")
    workers = int(sys.argv[1]) if len(sys.argv) == 2 else 3
    require(1 <= workers <= 3, "Worker count must be between 1 and 3")
    require("SNIPER_REPLAY_OUT" in os.environ, "Use the pinned replay controller")
    out = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
    require(HERE != out and HERE not in out.parents, "Output must be outside source directory")
    out.mkdir(parents=True, exist_ok=True)
    actual = {name: git_blob(HERE / name) for name in PINS}
    require(actual == PINS, "Original certificate bytes differ from reviewed pins")
    print("A48 driver, NTT, rank verifier, and point data: all exact blob pins PASS", flush=True)

    report = {"schema": 1, "source_blobs": actual, "workers": workers}
    manifest = out / "congruent-replay135.json"
    manifest.write_text(json.dumps(report, indent=2) + "\n")
    check = probe_boost()
    installed = False
    if check.returncode != 0:
        require("boost/multiprecision/cpp_int.hpp: No such file or directory" in check.stderr,
                "Boost probe failed for an unexpected reason: " + check.stderr)
        require(os.environ.get("GITHUB_ACTIONS") == "true",
                "Automatic package installation is limited to the GitHub Actions runner")
        print("Installing declared libboost-dev dependency in the disposable CI runner", flush=True)
        with (out / "boost-setup135.log").open("w") as log:
            for command in (["sudo", "apt-get", "update"],
                            ["sudo", "apt-get", "install", "-y", "--no-install-recommends", "libboost-dev"]):
                subprocess.run(command, check=True, stdout=log, stderr=subprocess.STDOUT)
        installed = True
        check = probe_boost()
        require(check.returncode == 0, "Boost remains unavailable after installation: " + check.stderr)
    report["installed_libboost_dev"] = installed
    report["compiler"] = subprocess.check_output(["g++", "--version"], text=True).splitlines()[0]
    report["boost_header_package"] = subprocess.check_output(
        ["dpkg-query", "-S", "/usr/include/boost/multiprecision/cpp_int.hpp"], text=True).strip()
    report["boost_metapackage"] = subprocess.check_output(
        ["dpkg-query", "-W", "libboost-dev"], text=True).strip()
    command = [sys.executable, "-E", "-s", "-B", "-u", str(HERE / "verify_run_minima48.py"), str(workers)]
    report["command"] = command
    manifest.write_text(json.dumps(report, indent=2) + "\n")
    print("Starting original assertion-enabled full length-1-through-16 verifier", flush=True)
    start = time.monotonic()
    output = out / "original-driver135.log"
    with output.open("wb") as log:
        process = subprocess.run(command, cwd=HERE, stdout=log, stderr=subprocess.STDOUT)
    report["exit_code"] = process.returncode
    report["seconds"] = round(time.monotonic() - start, 3)
    report["output_sha256"] = hashlib.sha256(output.read_bytes()).hexdigest()
    after = {name: git_blob(HERE / name) for name in PINS}
    report["source_blobs_after"] = after
    manifest.write_text(json.dumps(report, indent=2) + "\n")
    require(after == PINS, "Certificate source changed during execution")
    print(output.read_text(errors="backslashreplace"), end="", flush=True)
    print(f"Original-driver exit={process.returncode}; seconds={report['seconds']}; "
          f"log SHA256={report['output_sha256']}", flush=True)
    return process.returncode


if __name__ == "__main__":
    sys.exit(main())
