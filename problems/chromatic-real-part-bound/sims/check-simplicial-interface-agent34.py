# Exact replay: all-deletion matching realization, using the prior exact helpers.
from fractions import Fraction as F
from itertools import product
from random import Random
from pathlib import Path
import runpy
ns=runpy.run_path(str(Path(__file__).with_name('check-rooted-matching-agent34.py')))
rank_poly=ns['rank_poly']; match_poly=ns['match_poly']

def check(weights,isolates,A,B,seed):
    rng=Random(seed); U=[]; stars=[]; edges=[]; n=0
    for w in weights:
        star=list(range(n,n+w+1));stars.append(star);U+=star
        edges += [(star[0],v) for v in star[1:]];n+=w+1
    U+=list(range(n,n+isolates));n+=isolates
    non=[]
    for _ in range(2):
        s=set()
        for star in stars:
            if rng.randrange(2):s.add(star[0])
            else:s.update(v for v in star[1:] if rng.randrange(2))
        s.update(v for v in U if v>=n-isolates and rng.randrange(2))
        non.append(s)
    k=[n-len(s) for s in non]; p=len(weights); total=0
    for a,b in product(range(A+1),range(B+1)):
        ar=list(range(n,n+a));br=list(range(n+a,n+a+b))
        H=edges+[(v,u) for c,rs in enumerate((ar,br)) for v in rs for u in U if u not in non[c]]+list(product(ar,br))
        L=list(range(0,2*p,2));R=list(range(1,2*p,2));N=2*p
        lp=list(range(N,N+k[0]-p));N+=len(lp)
        rp=list(range(N,N+k[1]-p));N+=len(rp)
        aa=list(range(N,N+a));bb=list(range(N+a,N+a+b));N+=a+b
        K=[(u,v,F(w)) for u,v,w in zip(L,R,weights)]
        K += [(u,v,F(1)) for rs,ss in ((aa,L+lp),(bb,R+rp)) for u,v in product(rs,ss)]
        K += [(u,v,F(1)) for u,v in product(aa,bb)]
        assert rank_poly(n+a+b,H)==match_poly(N,K),(weights,k,a,b)
        total+=1
    return total

count=0
for seed in range(30):
    w=([1,2],[2,3],[1],[2,1,1],[])[seed%5]
    count+=check(w,seed%3,2,2,seed)
print(count,'exact two-class terminal deletion cases PASS')
base=[(i,(i+1)%6) for i in range(6)]
A=[0];B=[1,5];U=[6,7]
H=base+[(6,7)]+list(product(A+B,U))
K=[(u,v,F(1)) for u,v in base]+[(6,7,F(1))]+[(u,v,F(1)) for u,v in product(A,[6,8])]+[(u,v,F(1)) for u,v in product(B,[7,9])]
assert rank_poly(8,H)==match_poly(10,K)
print('complete bipartite interface gluing to C6 PASS')
