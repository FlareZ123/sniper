"""Exact small-domain diagnostics for adaptive rank projection."""
from itertools import combinations,combinations_with_replacement,permutations,product
from math import comb

def couple(counts,D):
    assert len(counts)==3 and all(sum(row)==D and min(row)>=0 for row in counts)
    assert sum(row[0] for row in counts)<=D and sum(row[0]+row[1] for row in counts)<=2*D
    alloc=[[[0]*3 for _ in range(3)] for _ in range(3)];cap=[D]*3
    for j in range(3):
        for i in range(3):
            x=counts[i][j]
            for k in range(j+1):
                z=min(x,cap[k]);alloc[i][k][j]=z;cap[k]-=z;x-=z
            assert x==0
    assert cap==[0]*3
    out=[];remaining=D
    while remaining:
        perm=next(p for p in permutations(range(3)) if all(sum(alloc[i][p[i]])>0 for i in range(3)))
        slots=tuple(next(j for j,v in enumerate(alloc[i][perm[i]]) if v) for i in range(3))
        amount=min(alloc[i][perm[i]][slots[i]] for i in range(3));assert amount>0
        for i in range(3):alloc[i][perm[i]][slots[i]]-=amount
        out.append((slots,amount));remaining-=amount
    for i in range(3):assert [sum(q for slots,q in out if slots[i]==j) for j in range(3)]==list(counts[i])
    assert all(slots.count(0)<=1 and slots.count(2)>=1 for slots,_ in out)
    return out

def pref(A,n):return tuple(sum(a<=t for a in A) for t in range(n+1))
def admissible(triple,n):return all(sum(p[t] for p in triple)<=t for t in range(n+1))
def rankcheck(r):
    n=3*r+1;k=r-1;cnt=0
    for T in combinations(range(1,n+1),3):
        D=tuple(t for t in range(1,n+1) if t not in T);lo=tuple(combinations(range(1,len(D)+1),k));pp=[pref(E,len(D)) for E in lo]
        triples=[q for q in combinations_with_replacement(range(len(lo)),3) if admissible([pp[i] for i in q],len(D))]
        for j in range(1,k+1):
            p1,p2=2*j-1,3*j-1
            ext=[T[0] if p[p1]>=j else T[1] if p[p2]>=j else T[2] for p in pp]
            up=[pref(tuple(D[z-1] for z in E)+(a,),n) for E,a in zip(lo,ext)]
            for q in triples:
                assert admissible([up[i] for i in q],n);cnt+=1
            for i,E in enumerate(lo):
                for h,F in enumerate(lo):
                    if all(x<=y for x,y in zip(E,F)):
                        assert ext[i]<=ext[h] and all(x>=y for x,y in zip(up[i],up[h]))
    return cnt

if __name__=='__main__':
    c=0
    for D in range(1,7):
        rows=[(a,b,D-a-b) for a in range(D+1) for b in range(D-a+1)]
        for counts in product(rows,repeat=3):
            if sum(row[0] for row in counts)<=D and sum(row[0]+row[1] for row in counts)<=2*D:
                couple(counts,D);c+=1
    print('exact rational slot couplings',c)
    print('literal rank2/3 adaptive deadline triples',rankcheck(2),rankcheck(3))
    from averaged_block_agent43 import model
    from adaptive_projection_agent43 import projection_coeff
    import numpy as np
    L,A,W,s,_,_=model(9,k=0);A=np.asarray(A);target=comb(25,8)-comb(23,8)
    for a in range(3,27):
        c=projection_coeff(L,A,W,a);assert int(c[:s].sum())==target
    print('rank9 consecutive stable row star identities',24,target)
