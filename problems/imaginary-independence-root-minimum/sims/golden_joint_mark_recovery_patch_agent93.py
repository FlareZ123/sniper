#!/usr/bin/env python3
"""Opt-in joint marked-recovery lattice patch; preserve old pinned generation."""
from pathlib import Path
import sys
def patch(s):
    for old,new in (
        ('#include "golden_mark_recovery_agent93.hpp"','#include "golden_joint_mark_recovery_agent93.hpp"'),
        ('joint93::mark_caps(ms,mn,15-r,markSwitch)','joint93::joint_mark_caps(ms,mn,15-r,markSwitch)'),
    ):
        if s.count(old)!=1: raise ValueError(f'expected one anchor: {old}')
        s=s.replace(old,new)
    return s
if __name__=='__main__':
    if len(sys.argv)!=3: raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()),encoding='utf-8')
