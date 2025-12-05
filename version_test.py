#!/usr/bin/env python3

import json
import os

from python.runfiles import Runfiles

def main():
    r = Runfiles.Create()
    with open(r.Rlocation(os.environ["LICENSES_FILE"]), "r", encoding="utf-8") as f:
        ldata = json.load(f)

        packages = {}
        for group in ldata:
            for p in group["packages"]:
                name = p["package_name"]
                if name in packages:
                    assert packages[name] == p
                else:
                    packages[name] = p

    assert (
        packages[os.environ["PACKAGE_NAME"]]["package_version"]
        == os.environ["EXPECTED_VERSION"]
    )

if __name__ == "__main__":
    main()
