"""Exact order-five normality certificates and U5 witness formula checks."""
from itertools import combinations, permutations, product
from fractions import Fraction as Q
from tt_certificate33 import circulant
P=list(combinations(range(5),2));IX={p:i for i,p in enumerate(P)}
def arc(x,i,j):return bool(x>>IX[tuple(sorted((i,j)))]&1)==(i<j)
def relabel(x,p):return sum(1<<k for k,(i,j) in enumerate(P) if arc(x,p[i],p[j]))
def catalog():
    canon={}
    for x in range(1024):
        if x in canon:continue
        orb={relabel(x,p) for p in permutations(range(5))}
        canon.update((y,min(orb)) for y in orb)
    assert len(set(canon.values()))==12
    return canon
C=catalog()
def masks(a):
    for s in combinations(range(len(a)),5):
        yield s,sum(1<<k for k,(i,j) in enumerate(P) if a[s[i]]>>s[j]&1)
def finite_witnesses():
    cases=[(7,3,[4,9,10,12,40,76]),(9,9,[8]),(11,1,[0]),(11,29,[2,5,11])]
    seen=set()
    for n,m,targets in cases:
        a=circulant(n,m)
        present={C[x] for s,x in masks(a)}
        assert not present.intersection(targets)
        for d in range(1,n//2+1):
            b=a.copy();b[0]^=1<<d;b[d]^=1
            found={}
            for s,x in masks(b):
                k=C[x]
                if k in targets:found.setdefault(k,s)
            assert set(found)==set(targets),(n,m,d,found)
            print('n,m,d',n,m,d,'witnesses',found)
        seen.update(targets)
    assert set(C.values())-seen=={41}
    print('PASS all 11 finite witnesses; residual U5 only')
def cyclic(x,s):
    i,j,k=s
    return arc(x,i,j) and arc(x,j,k) and arc(x,k,i) or arc(x,i,k) and arc(x,k,j) and arc(x,j,i)
def u5_checks():
    u=946 # T5 with pair 01 reversed
    assert C[u]==41
    assert C[646]==C[689]==41
    assert relabel(u,(2,0,3,4,1))==646
    assert relabel(u,(0,2,3,4,1))==689
    tri=[s for s in combinations(range(5),3) if cyclic(u,s)]
    assert tri==[(0,2,3),(0,2,4),(1,2,4),(1,3,4)]
    assert not any(all(len({c[i] for i in s})==3 for s in tri) for c in product(range(3),repeat=5))
    assert cyclic(u,(1,3,4)) and all(arc(u,i,0) for i in (1,3,4))
    assert not any(all(len({arc(u,i,j) for j in s})==1 for i in range(5) if i not in s) for k in range(2,5) for s in combinations(range(5),k))
    # Symbolic proof in manuscript; finite rational samples here only check transcription.
    def b(c,d):return 0 if c==d else 1 if (d-c)%3==1 else -1
    for d in [Q(-100),Q(-3),Q(-1001,1000),Q(-999,1000),Q(-1,2),Q(0),Q(1,1000),Q(1),Q(100)]:
        cases=[]
        if d>0:
            e=min(d,1)/4;cases.append((646,(0,0,0,1,2),(0,d,e,-1+2*e,0)))
        if d>-1:
            e=min(d+1,1)/4;cases.append((646,(0,1,0,1,2),(0,d,e,-1+2*e,-2+3*e)))
        if d<-1:
            e=min(-1-d,1)/4;cases.append((689,(0,1,1,2,0),(0,d,d+e,d+3*e,d+2*e)))
        for h,c,t in cases:
            for k,(i,j) in enumerate(P):
                if not (h^1)>>k&1:i,j=j,i
                assert t[i]-t[j]<b(c[i],c[j]),(d,h,i,j,c,t)
    print('PASS U5 isomorphisms, rainbow obstruction, formula diagnostics')
if __name__=='__main__':
    finite_witnesses();u5_checks()
