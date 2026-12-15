#!/usr/bin/env python3
"""Check relay metadata and exact rational count/rate bounds."""
import argparse,re,tempfile
from pathlib import Path
from verify_adaptive_stop_agent46 import read as read_count,gate
from verify_two_step_saturated_agent46 import CAP,census

def transform(src,dest):
    lines=Path(src).read_text().splitlines();m=re.fullmatch(r'RELAY n=(\d+) t=(\d+) L=(\d+) sign=(-?\d+) cap=(\d+) K=(\d+) O=(\d+) warm=(\d+) coarsefull=(\d+) coarsefrozen=(\d+)',lines.pop(0));assert m
    n,t,L,sign,cap,k,o,w,full,frozen=map(int,m.groups());assert cap==CAP and sign in (1,-1) and 2<=t<n<=20 and 1<=L<n and 0<=k<=t and 0<=o<=t and 0<=w
    assert full==census(n,t,L,k,o,0,0) and frozen==census(n,t-2,L,k,o,0,0)
    i=next(i for i,s in enumerate(lines) if s.startswith('SWITCH '));assert i==w
    m=re.fullmatch(r'SWITCH h=(\d+) min=(-?\d+) max=(-?\d+) K=(\d+) O=(\d+) B=(\d+) QLOW=(\d+) full=(\d+) frozen=(\d+)',lines.pop(i));assert m
    h,mn,mx,K,O,B,Q,full,frozen=map(int,m.groups());assert h==w and k<=K<=t and o<=O<=t and 0<=Q<=min(B,K+1) and B<=L
    assert full==census(n,t,L,K,O,B,Q) and frozen==census(n,t-2,L,K,O,B,Q)
    m=re.match(r'h (\d+) div \d+ min (-?\d+) max (-?\d+) ',lines[i]);assert m and tuple(map(int,m.groups()))==(h,mn,mx)
    header=f'n={n} t={t} L={L} K={K} old={O} B={B} QLOW={Q} sign={sign} cap={cap} full={full} frozen={frozen} count=2'
    Path(dest).write_text('\n'.join([header]+lines)+'\n');print('RELAY METADATA PASS',src,'switch',w,'fine cells',full)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--lower',required=True);p.add_argument('--upper',required=True);p.add_argument('--through',type=int,default=300);a=p.parse_args()
    with tempfile.TemporaryDirectory() as d:
        l=Path(d)/'lower.log';u=Path(d)/'upper.log';transform(a.lower,l);transform(a.upper,u);raise SystemExit(0 if gate([l],[u],a.through) else 1)
