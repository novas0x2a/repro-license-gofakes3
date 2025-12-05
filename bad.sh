#!/bin/bash

set -euo pipefail

bazel --ignore_all_rc_files test //:gofakes3_version_test
