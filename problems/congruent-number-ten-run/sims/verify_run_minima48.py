"""Exact first maximal congruent-number runs for lengths 1 through 16.
C++17, Boost headers, Python 3; 4 GB RAM recommended. Worker count 1..3.
"""
from pathlib import Path
from math import prod,isqrt
import subprocess,tempfile,re,sys,json
from collections import Counter

HERE=Path(__file__).resolve().parent
STARTS=[0,34,1154,5,28,20,133,884,7995,16146,8783194,957317,7789,20308,129875,113099,5460]
EARLIER=[0,15,473,0,2,0,0,0,14,16,584,117,5,4,5,2,0]

def sf(n):
    p=2
    while p*p<=n:
        while n%(p*p)==0:n//=p*p
        p+=1
    return n

def count(m,c,j):
    ans=0
    for z in range(isqrt(m//j)+1):
        rem=m-j*z*z
        for x in range(isqrt(rem//c)+1):
            v=rem-c*x*x;y=isqrt(v)
            if y*y==v:ans+=(2 if z else 1)*(2 if x else 1)*(2 if y else 1)
    return ans

points=json.loads((HERE/'run_minima_points48.json').read_text())
explicit=set()
for D,ds,us in points:
    assert len(ds)==len(us)==4 and min(ds)>0 and min(us)>0 and prod(ds)==D
    assert sf(D)==D and D not in explicit
    a,b,c,d=[v*u*u for v,u in zip(ds,us)]
    assert a+b==c and a-b==d>0
    assert (a*a-b*b)**2+(2*a*b)**2==(a*a+b*b)**2
    assert (a*a-b*b)*2*a*b==2*D*prod(us)**2
    explicit.add(D)
D,X,Y,Z=5465,-15376,-114508668,13
assert Y!=0 and Z>0 and Y*Y==X**3-D*D*X*Z**4
assert sf(D)==D and D not in explicit
explicit.add(D)

interiors=set();boundaries=set()
for k,n in enumerate(STARTS[1:],1):
    interiors.update(sf(x) for x in range(n,n+k))
    boundaries.update((sf(n-1),sf(n+k)))
assert len(interiors)==130 and len(boundaries)==27
for D in sorted(boundaries):
    m,c=(D,2) if D%2 else (D//2,4)
    A,B=count(m,c,8),count(m,c,32)
    assert A!=2*B,(D,A,B)
print(f'All {len(boundaries)} distinct squarefree boundary values are noncongruent by Tunnell.',flush=True)

workers=int(sys.argv[1]) if len(sys.argv)>1 else 3
assert 1<=workers<=3
with tempfile.TemporaryDirectory(prefix='runs48-') as td:
    t=Path(td)
    for name in ('verify_run_sieve48','verify_run_rank48'):
        subprocess.run(['g++','-std=c++17','-O3','-pthread','-Wall','-Wextra',str(HERE/(name+'.cpp')),'-o',str(t/name)],check=True)
    raw=subprocess.check_output([str(t/'verify_run_sieve48'),str(max(n+k for k,n in enumerate(STARTS[1:],1)))],text=True)
    rows=[tuple(map(int,line.split())) for line in raw.splitlines()]
    seen=set();counts=Counter();needed=set(interiors);witnesses=set()
    for k,n,a,b in rows:
        assert 1<=k<=16 and 1<=n<=STARTS[k] and (k,n) not in seen
        seen.add((k,n));counts[k]+=1
        if n==STARTS[k]:assert a==b==0;continue
        assert n>1
        assert a==0 or a==sf(n-1)
        assert b==0 or b==sf(n+k)
        odd=[d for d in (a,b) if d%8 in (5,6,7)]
        D=min(odd) if odd else min(d for d in (a,b) if d>0)
        assert D in (a,b) and D>0
        witnesses.add(D);needed.add(D)
    assert all((k,STARTS[k]) in seen and counts[k]==EARLIER[k]+1 for k in range(1,17))
    assert explicit<=needed
    ds=sorted(needed-explicit)
    assert all(sf(d)==d and d%8 in (5,6,7) for d in ds)
    (t/'ds.txt').write_text(''.join(f'{d}\n' for d in ds))
    print(f'{len(rows)} windows; {sum(EARLIER)} earlier windows; {len(witnesses)} distinct neighbor parts; {len(needed)} total distinct positive parts, {len(explicit)} explicit and {len(ds)} rank-one.',flush=True)
    raw=subprocess.check_output([str(t/'verify_run_rank48'),str(t/'ds.txt'),'22',str(workers)],text=True)
    pattern=re.compile(r'PASS D=(\d+) cutoff=\d+ fixed-point c=\[\d+,\d+\] derivative in \[(-?\d+),(-?\d+)\]/1000')
    intervals={}
    for line in raw.splitlines():
        m=pattern.fullmatch(line)
        assert m is not None,line
        d,lo,hi=map(int,m.groups());assert 0<lo<=hi and d not in intervals
        intervals[d]=(lo,hi)
    assert set(intervals)==set(ds)
    print(f'All {len(ds)} derivative lower bounds positive; minimum outward-rounded bound {min(lo for lo,hi in intervals.values())}/1000.')
    for k,n in enumerate(STARTS[1:],1):print(k,n,n+k-1,counts[k]-1)
    print('Every listed run is maximal and minimal, unconditionally.')
