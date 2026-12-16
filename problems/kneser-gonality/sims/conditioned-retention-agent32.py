"""Exact conditioned permutation retention and strengthened global envelope."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, ceil
from pathlib import Path
from runpy import run_path
HERE=Path(__file__).resolve().parent
# Colex pair shadow of triples.
triples=sorted(sum(1<<j for j in c) for c in combinations(range(7),3))
U=[0]; z=set()
for a in triples:
    z.update(a^(1<<j) for j in range(7) if a>>j&1)
    U.append(len(z))
n=0; mn=None
for r in range(1,17):
    for s in range(17-r):
        m=r+s
        if m>=15 and r*s+r*r//4 <= (56*m-792)//2: continue
        for k in range(1,s+1):
            for u in range(3,8):
                if comb(u,3)<k: continue
                for q in range(U[k],comb(u,2)+1):
                    # Multiply the claimed inequality by 60*r.
                    v=(10*(42-2*r)*(5*q-3*k)
                       +10*max(30-5*r,0)*(6*u-2*q)-60*r*k
                       -6*r*(331*k-3443))
                    assert v>=0,(r,s,k,u,q,v)
                    n+=1;mn=v if mn is None else min(mn,v)
assert (n,mn)==(18922,0)
print("conditioned retention profiles",n,"min",mn)
old=run_path(str(HERE/"forest-packing-agent11.py"))
upper,certs,B=old["upper"],old["certs"],old["B"]
def margin(t):
    return max(Q(22),25-Q(992,5*t),Q(7932,331)+Q(560,331*t))-min(upper(t,c) for c in certs)
v=min((margin(t),t) for t in range(23,98))
assert v==(Q(193278768223463,3708358500000000),97)
print("outsiders >=98; min margin",v)
N=1287
for tau in range(1,89):
    j=496-tau;p=Q(j,N);u=max(Q(0),(66*p*p-10*p)/25)
    M=ceil(Q(5*j,13)+N*N*Q(10,39)*u/(5*j))
    assert all(j>495+g-B[g] for g in range(max(0,98-tau),j-M+1))
print("cover >=89")
old2=run_path(str(HERE/"separation-linear-envelope-agent32.py"))
assert all(w>=754*m+274*t for m,t,w in old2["opts"])
assert all(735*16+410*t>=754*16+274*t for t in range(3,17))
D=360360
v=min((Q(754*(496-I)+274*89+560*I-D)+
    Q(D*I*max(0,7*(I-165)),33*150150),I) for I in range(497))
assert v==(Q(3192,55),273)
print("new envelope minimum",v)
