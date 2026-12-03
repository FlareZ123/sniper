"""Generate every three- or four-distinct-type non-A signed pattern at rank <=149."""
from pathlib import Path
from contextlib import redirect_stdout, redirect_stderr
from io import StringIO
from collections import defaultdict
import runpy,sys
with redirect_stdout(StringIO()),redirect_stderr(StringIO()):
    g=runpy.run_path(str(Path(__file__).with_name('ade_sixth_two_types_agent38.py')))
N,T,V,L,Z=(g[k] for k in ('N','T','V','L','Z'))
kinds=int(sys.argv[1]);assert kinds in (3,4)
M=[];by=defaultdict(list)
for i,t in enumerate(T):
    for k in range(1,N//t[1]+1):
        for sign in (-1,1):
            x=(i,k*sign,k*sign*Z[i]%L,k*t[1] if sign>0 else 0,k*t[1] if sign<0 else 0)
            M.append(x)
            if kinds==3:by[x[2]].append(x)
R=[]
if kinds==3:
    for i,k,z,p,n in M:
        if k<0:continue
        for j,l,w,q,m in M:
            if j<=i or p+q>N or n+m>N:continue
            for h,t,u,a,b in by.get((-z-w)%L,[]):
                if h<=j or p+q+a>N or n+m+b>N:continue
                R.append((((i,k),(j,l),(h,t)),p+q+a,n+m+b))
else:
    for i,k,z,p,n in M:
        for j,l,w,q,m in M:
            if j<=i or p+q>N or n+m>N:continue
            by[(z+w)%L].append((i,k,j,l,p+q,n+m))
    assert sum(map(len,by.values()))==416888 and len(by)==250212
    for z,arr in by.items():
        for i,k,j,l,p,n in arr:
            if k<0:continue
            for h,t,g,u,q,m in by.get(-z%L,[]):
                if h<=j or p+q>N or n+m>N:continue
                R.append((((i,k),(j,l),(h,t),(g,u)),p+q,n+m))
assert len(R)=={3:223,4:7747}[kinds] and len(set(R))==len(R)
print(N,len(R))
for pat,p,n in R:
    b=tuple(-sum(k*V[i][j] for i,k in pat) for j in range(7))
    assert all(x.denominator==1 and abs(x)<10**15 for x in b)
    print(N-p,N-n,*map(int,b))
