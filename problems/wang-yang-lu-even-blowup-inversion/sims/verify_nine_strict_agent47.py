#!/usr/bin/env python3
"""Independent tuple-domain checker for the nine-vertex strict base."""
from itertools import combinations
from functools import lru_cache

Z=[3,1,1,1,1,2,2,2,2]
B=[1,0,2,1,0,0,2,1,0]
OUT=[300,373,144,358,361,388,37,347,68]
LAB=[29,30,17,25,6,25,41,9,41,69,5,69,134,6,134,
     280,24,280,535,23,535,1051,27,1051,2072,24,2072]
ORDER=[0]+list(range(3,15))+[1]+list(range(15,27))+[2]
def dot(a,b): return (a&b).bit_count()%2
def hyper(a,b): return ((a&1)*((b>>1)&1))^(((a>>1)&1)*(b&1))
def feasible(vertices,k,form):
    L=1<<k
    allow=[[sum(1<<b for b in range(L) if form(a,b)==t) for t in (0,1)] for a in range(L)]
    @lru_cache(None)
    def visit(D):
        R=[i for i in range(9) if D[i]]
        if not R: return True
        candidates=[]
        for i in R:
            for a in range(L):
                if not D[i]>>a&1: continue
                dd=list(D); dd[i]=0; ok=True
                for j in R:
                    if j==i: continue
                    dd[j]&=allow[a][OUT[j]>>i&1]
                    if not dd[j]: ok=False; break
                if not ok: continue
                if all(dd[j]==D[j] for j in R if j!=i): return visit(tuple(dd))
                candidates.append(tuple(dd))
        return any(visit(d) for d in candidates)
    return visit(tuple((1<<L)-1 if i in vertices else 0 for i in range(9)))
def main():
    calc=[sum(1<<j for j in range(9) if i!=j and
              (int(i<j)^dot(Z[i],B[j])^dot(B[i],Z[j]))) for i in range(9)]
    assert calc==OUT
    assert sorted(ORDER)==list(range(27))
    assert all(0<=x<2**12 for x in LAB)
    pos={v:i for i,v in enumerate(ORDER)}
    for v in range(27):
        for w in range(27):
            if v==w: continue
            i,l=divmod(v,3); j,m=divmod(w,3)
            arc=(OUT[i]>>j)&1 if i!=j else ((m+1)%3==l if i==0 else (l+1)%3==m)
            assert (arc^dot(LAB[v],LAB[w]))==(pos[v]<pos[w])
    counts=[]
    for d in range(4):
        k=3-d; c=0
        for deleted in combinations(range(9),d):
            keep=[i for i in range(9) if i not in deleted]
            for form in ([dot,hyper] if k==2 else [dot]):
                assert not feasible(keep,k,form),(deleted,k,form.__name__)
                c+=1
        counts.append(c)
    assert counts==[1,18,36,84]
    print("PASS: 702 ordered arcs; exact rank/deletion checks",counts)
if __name__=="__main__": main()
