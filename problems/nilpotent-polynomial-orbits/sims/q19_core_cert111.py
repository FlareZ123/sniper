"""Verify complete core factorizations and emit exact sieve input."""
import json, math, sys
from pathlib import Path
f=json.load(open(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("q19_core_cert111.json")))
cert=f["primes"]; proved=set()
def prime(p):
    if p in proved:return
    assert p>=2
    if p<=100000:assert all(p%d for d in range(2,math.isqrt(p)+1))
    else:
        F=1;seen=set()
        for q,e,a in cert[str(p)]:
            assert q not in seen and q<p and e>=1 and 1<a<p
            seen.add(q);prime(q);F*=q**e
            assert pow(a,p-1,p)==1 and math.gcd(pow(a,(p-1)//q,p)-1,p)==1
        assert (p-1)%F==0 and F*F>p
    proved.add(p)
print(len(f["cores"]))
for key,fs in f["cores"].items():
    m,sg=map(int,key.split(","));assert m>=1 and sg in (-1,1)
    a=sg*3**m;assert len(fs)==2
    print(m,sg,len(fs[0]),len(fs[1]))
    for t,g in zip([19,18],fs):
        assert math.prod(int(p)**e for p,e in g.items())==abs((a**t-1)//(a-1))
        for p,e in g.items():
            prime(int(p));assert e>0;print(p,e)
print("certified cores",len(f["cores"]),"primes",len(proved),file=sys.stderr)
