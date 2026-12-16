#!/usr/bin/env python3
"""Deterministic opt-in recovery-rank adapter patch; preserve old journals."""
from pathlib import Path
import sys
a='    add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam)'
s=Path(sys.argv[1]).read_text()
if s.count(a)!=1:raise ValueError('missing or ambiguous add_mark_rows anchor')
s=s.replace(a,a+'\n    from golden_recovery_rank_agent93 import add_rank_rows\n    add_rank_rows(S,lin,r,q,e,orb,omega,shape_lam)')
Path(sys.argv[2]).write_text(s,encoding='utf-8')
