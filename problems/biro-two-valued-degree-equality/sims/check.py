"""Exhaustive small quotient checks of Biro equality classification, not a proof premise."""
from itertools import combinations

def prime(p):
    return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))
def subgroup(p,t):
    G=[x for x in range(1,p) if pow(x,t,p)==1]
    assert len(G)==t
    return G

def check(p,t):
    h=t//4; G=subgroup(p,t)
    U=subgroup(p,4)
    target=3*t//4
    hit=0
    # Enough to enumerate the smaller branch. Degree=3t/4 iff the
    # first h-1 positive power sums vanish and the h-th does not.
    table=[[pow(x,j,p) for j in range(1,h+1)] for x in G]
    for k in range(1,t//2+1):
        for A in combinations(range(t),k):
            if any(sum(table[i][j] for i in A)%p for j in range(h-1)):
                continue
            if sum(table[i][h-1] for i in A)%p==0:
                continue
            hit+=1
            S={pow(G[i],h,p) for i in A}
            assert S<=set(U) and k==len(S)*h
            assert len(S)==1 or (len(S)==2 and sum(S)%p!=0)
    assert hit==8, (p,t,hit)
    return hit

if __name__=='__main__':
    pairs=[(p,t) for p in range(5,98) if prime(p) for t in range(4,25,4) if (p-1)%t==0]
    for p,t in pairs:
        print(p,t,check(p,t),flush=True)
    print('PASS',len(pairs),'quotients; 8 smaller-branch indicators in each')
