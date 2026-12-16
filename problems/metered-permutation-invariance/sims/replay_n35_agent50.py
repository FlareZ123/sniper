"""Replay the exact n35 signed visible-mask certificates (assertions required)."""
import hashlib, math, os, subprocess, sys
from pathlib import Path
assert __debug__
root=Path(__file__).resolve().parents[1]
cases=[
    (10,11,1,31,54234,766045,"lower","2e3601e3487fe16137ac5f6ddfb5d7ae326ef4dea691dd8f2af56e4f201a8181"),
    (11,9,-1,33,23764,942833,"upper","647fe21e53a80e61c6f02e15cfc53fa0a78940db97e526baf7e056363af1ecb5"),
]
for t,L,sign,H,minimum,early,label,digest in cases:
    stored=(root/"im-results"/f"n35-frontier-agent50-{label}.log").read_bytes()
    assert hashlib.sha256(stored).hexdigest()==digest
    raw=subprocess.check_output([sys.argv[1],*map(str,(35,t,L,5,sign,4260,10000,90))],env=dict(os.environ,OMP_NUM_THREADS=os.environ.get("OMP_NUM_THREADS","4")))
    assert raw==stored, (t,"replay mismatch")
    info,*steps=raw.decode().splitlines()
    fields=dict(s.split("=") for s in info.split())
    def census(p):
        return sum(math.comb(L,j)*math.comb(p,j)*math.perm(j,min(j,5)) for j in range(min(p,L)+1))
    assert int(fields["full"])==census(t) and int(fields["total"])==sum(census(p) for p in range(t+1))
    assert len(steps)==H+1
    data=[tuple(map(int,s.split())) for s in steps]
    for i,(h,mn,mx,e) in enumerate(data):
        assert h==i and -10**9<=mn<=e<=mx<=10**9
        if 23<=i<H: assert e>0
    assert data[-1][1]==minimum>0 and min(d[3] for d in data[23:H])==early>0
    print("PASS n35",t,H,minimum,early,flush=True)
