#!/usr/bin/env python3
"""Build full-only Ferrers solver with final-visible-run group factorization.

The underlying projected recurrent transfer and exact prefix oracle are
unchanged. This variant replaces only the coarse (physical mask, flag)
DP with a polynomial-moment recurrence on hidden masks.
"""
from pathlib import Path
import hashlib, subprocess, sys
here=Path(__file__).resolve().parent
src=here/"prefix_mass_ferrers_agent83.hpp"
raw=src.read_bytes()
assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()=="9913f4c89ba107cd5948076bca9a6988aaff4726"
s=raw.decode()
i=s.index(" // Exact coarse mass")
j=s.index(" assert(U128(pm_total)==",i)
s=s[:i]+" pm_factor_groups();\n"+s[j:]
s=s.replace("void pm_init(){",'#include "prefix_group_factor_agent83.hpp"\nvoid pm_init(){')
out=Path(sys.argv[1])
hdr=out.with_suffix(".hpp")
hdr.write_text(s)
subprocess.run([sys.executable,str(here/"build_prefix_ferrers_agent83.py"),str(out)],check=True)
src=out.read_text()
assert src.count('#include "prefix_mass_ferrers_agent83.hpp"')==1
src=src.replace('#include "prefix_mass_ferrers_agent83.hpp"',f'#include "{hdr.name}"')
out.write_text(src)
