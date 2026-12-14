#!/usr/bin/env python3
"""Exact finite certificate for A19 unrestricted interleaving counterexample."""
from itertools import combinations

Z = [3,1,1,1,1,2,2,2,2,2]
B = [3,0,2,1,0,2,1,2,3,2]
OUT = [748,693,336,678,681,900,58,836,603,68]
LAB = [18,17,30,25,6,25,41,9,41,69,5,69,134,6,134,
       279,23,279,539,27,539,1047,23,1047,2068,20,2068,4119,23,4119]

def dot(a,b):
    return (a&b).bit_count() & 1

def hyper(a,b):
    return ((a&1)*((b>>1)&1)) ^ (((a>>1)&1)*(b&1))

def feasible(vertices,k,form):
    """Complete search over first vertex/label, with safe-choice pruning."""
    L=1<<k
    allowed=[[sum(1<<b for b in range(L) if form(a,b)==t)
              for t in (0,1)] for a in range(L)]
    def visit(R,D):
        if not R:
            return True
        if any(D[i]==0 for i in R):
            return False
        candidates=[]
        for i in R:
            rest=tuple(j for j in R if j!=i)
            for a in range(L):
                if not (D[i]>>a)&1:
                    continue
                dd={j:D[j]&allowed[a][(OUT[j]>>i)&1] for j in rest}
                if any(x==0 for x in dd.values()):
                    continue
                if all(dd[j]==D[j] for j in rest):
                    return visit(rest,dd)
                candidates.append((rest,dd))
        return any(visit(rest,dd) for rest,dd in candidates)
    return visit(tuple(vertices),{i:(1<<L)-1 for i in vertices})

def pos(v):
    i,l=divmod(v,3)
    if i==0: return (0,13,29)[l]
    if i<=4: return 1+3*(i-1)+l
    return 14+3*(i-5)+l

def arc(v,w):
    i,l=divmod(v,3); j,m=divmod(w,3)
    if i!=j: return (OUT[i]>>j)&1
    if i==0: return int((m+1)%3==l)
    return int((l+1)%3==m)

def main():
    calc=[sum(1<<j for j in range(10) if i!=j and
              (int(i<j)^dot(Z[i],B[j])^dot(B[i],Z[j])))
          for i in range(10)]
    assert calc==OUT
    assert sorted(pos(v) for v in range(30))==list(range(30))
    assert all(0<=x<2**13 for x in LAB)
    for v in range(30):
        for w in range(30):
            if v!=w:
                assert arc(v,w)^dot(LAB[v],LAB[w])==int(pos(v)<pos(w))
    counts=[]
    for d in range(4):
        k=3-d
        count=0
        for deleted in combinations(range(10),d):
            keep=[i for i in range(10) if i not in deleted]
            for form in ([dot,hyper] if k==2 else [dot]):
                assert not feasible(keep,k,form), (deleted,k,form.__name__)
                count+=1
        counts.append(count)
    assert counts==[1,20,45,120]
    print("PASS: 870 ordered arcs; exact rank/deletion checks",counts)
    print("rho(T)=4; unrestricted blow-up rank/inversion 13, block-contiguous 14 (analytic frontier theorem).")

if __name__=="__main__":
    main()
