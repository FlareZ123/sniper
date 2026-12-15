"""Complete arithmetic case generator and replay driver for cap 17/19."""
from math import comb
from subprocess import run
from pathlib import Path
import sys,re

def factors(x):
    x=abs(x); out=set(); z=2
    while z*z<=x:
        if x%z==0:
            out.add(z)
            while x%z==0:x//=z
        z+=1
    if x>1:out.add(x)
    return out

def cases(D,p):
    bad=set()
    for d in range(D+1):
        for c in range(d//2+1):
            s=d-c
            for m in range(1,(d+2)//2+1):
                n=d+2-m;e=m-1
                K=sum((-1)**j*comb(s,j)*comb(c,e-j) for j in range(max(0,e-c),min(s,e)+1))
                if not K:continue
                ps={q for q in factors(K) if q>=p}
                assert len(ps)<=1,(D,p,m,n,c,s,K,ps)
                bad.update((q,m,n,c,s) for q in ps)
    return bad

expected={
    (19,3,10,2,9):10,
    (19,4,13,3,12):676,
    (19,5,11,5,9):20128,
    (19,6,10,4,10):53016,
    (29,5,10,4,9):8957,
    (43,3,13,2,12):10,
    (43,5,12,4,11):15017,
    (53,3,14,2,13):10,
}
cases17=cases(15,19)
cases19=cases(17,23)
assert cases17|cases19==set(expected)
assert cases19=={x for x in expected if x[0]>=23}
# Genuine modular-only critical cover at q=17, degree 15. We must
# leave q=17 out of the low-degree transfer hypothesis.
A={0,1,11,12};B=set(range(12))|{16};C=set(range(6))
T={4,5,6,7,8,9,10,11,16}
assert len(A)==4 and len(B)==13 and len(C)==6 and len(T)==9
assert all((a+b)%17 in C or (b-a)%17 in T for a in A for b in B)
assert sum((-1)**j*comb(9,j)*comb(6,3-j) for j in range(4))==17
print("PROFILE CENSUS PASS",sorted(cases17),sorted(cases19),flush=True)

if len(sys.argv)>1:
    exe=str(Path(sys.argv[1]).resolve())
    # Positive control: an exact three-row triangular cover.
    out=run([exe,"19","3","3","1","3"],capture_output=True,text=True,check=True)
    assert out.stdout.splitlines()[-1].startswith("YES "),out.stdout
    print("POSITIVE CONTROL PASS",out.stdout.splitlines()[-1],flush=True)
    for x,count in sorted(expected.items()):
        r=run([exe,*map(str,x)],capture_output=True,text=True,check=True)
        line=r.stdout.splitlines()[-1]
        print(line,flush=True)
        assert line.startswith("NONE "),r.stdout
        assert int(re.search(r"\bpatterns=(\d+)",line)[1])==count,(x,line,count)
    print("COMPLETE=1 all eight exceptional primary profiles excluded",flush=True)
