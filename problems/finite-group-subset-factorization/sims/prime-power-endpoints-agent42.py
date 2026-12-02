from itertools import product, combinations
from collections import Counter
from random import Random

def verify(moduli,p, exhaustive=True):
    G=list(product(*map(range,moduli))); N=len(G); idx={g:i for i,g in enumerate(G)}
    def add(a,b): return tuple((x+y)%m for x,y,m in zip(a,b,moduli))
    T=[[idx[add(a,b)] for b in G] for a in G]
    subgroups={}
    for i in range(N):
        H=[0]; j=i
        while j: H.append(j); j=T[j][i]
        subgroups.setdefault(frozenset(H),H)
    opts={}
    for H in subgroups.values():
        r=len(H); a=0
        while r%p==0: a+=1; r//=p
        n=p
        for u in range(1,a+1):
            if n*p>N: break
            for J in combinations(range(1,len(H)),n-1):
                ex=(0,)+J; A=tuple(sorted(H[j] for j in ex)); active=[]
                for k in range(1,a+1):
                    counts=Counter(j%p**k for j in ex)
                    if all(len({counts[i+t*p**(k-1)] for t in range(p)})==1 for i in range(p**(k-1))):
                        active.append(frozenset(H[i] for i in range(0,len(H),r*p**(k-1))))
                spec=frozenset(active) if len(active)==u else None
                if A in opts: assert opts[A]==spec
                opts[A]=spec
            n*=p
    allmask=(1<<N)-1
    def tiles(A,C):
        S={T[a][c] for a in A for c in C}
        if len(S)!=len(A)*len(C): return False
        masks=[sum(1<<T[s][b] for s in S) for b in range(N)]
        by=[[m for m in masks if m>>i&1] for i in range(N)]
        def go(used):
            if used==allmask: return True
            i=((allmask^used)&-(allmask^used)).bit_length()-1
            return any(not m&used and go(used|m) for m in by[i])
        return go(masks[0])
    items=list(opts.items()); count=0
    pairs= combinations(items,2) if exhaustive else (tuple(Random(i).sample(items,2)) for i in range(10000))
    for (A,sa),(C,sc) in pairs:
        if N%(len(A)*len(C)): continue
        pred=sa is not None and sc is not None and sa.isdisjoint(sc)
        assert pred==tiles(A,C),(moduli,p,A,C,sa,sc)
        count+=1
    # equal endpoints always fail if both have size >1, directly by swapping summands
    print(moduli,p,len(items),count,'PASS')
    return count

if __name__=='__main__':
    print('total',sum(verify(m,p) for m,p in [((8,),2),((12,),2),((16,),2),((4,4),2),((2,8),2),((2,2,2),2),((9,),3),((18,),3),((3,3),3)]))
