from pathlib import Path
from contextlib import redirect_stdout,redirect_stderr
from io import StringIO
from math import comb
import runpy
with redirect_stdout(StringIO()),redirect_stderr(StringIO()):
    g=runpy.run_path(str(Path(__file__).with_name('ade_sixth_two_types_agent38.py')))
N,T,V,L,Z=(g[k] for k in ('N','T','V','L','Z'))
print(N,L,len(T))
for t,v,z in zip(T,V,Z):
    b=[L*sum(comb(i,j)*v[i-1] for i in range(j,8)) for j in range(1,8)]
    assert all(x.denominator==1 for x in b) and b[-1]%L==z
    print(t[1],z,*map(int,b))
