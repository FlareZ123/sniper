"""Exact regression for Agent 5's grid-charge lemma and fillable-head bound.
The all-N proof is in ../im-results/one-hole-grid-charge-agent5.md.
This deliberately tests the new lemma, not the existing length-27 census.
"""
from itertools import combinations
from random import Random


def ud(P):
    edges = {}
    for (i,j),(u,v) in combinations(P,2):
        edges.setdefault(abs(i-u),set()).add(abs(j-v))
    seen={0}; queue=[0]
    for x in queue:
        for y in edges.get(x,()):
            if y==0: return False
            if y not in seen: seen.add(y); queue.append(y)
    return True


def axes(P):
    return {i for i,j in P if j==0}, {j for i,j in P if i==0}


def grid(X,Y):
    S={}
    for x in X:
        for y in Y:
            assert x+y not in S, (X,Y,x,y)
            S[x+y]=(x,y)
    return S


def charge(P,N,X,Y,virtual=None):
    S=grid(X,Y)
    P=set(P)
    bad={N}|{s for s in range(1,N) if s not in S or S[s] not in P}
    counts={}
    for i,j in P:
        if i+j!=N: continue
        if i not in S: s=i
        elif j not in S: s=j
        else:
            x,y=S[i]; u,v=S[j]
            s=x+v
            assert s==N or (x,v) not in P, (P,N,(i,j),s)
        assert s in bad, (P,N,s,bad)
        counts[s]=counts.get(s,0)+1
    extra=[]
    for s,k in counts.items():
        if k>1:
            assert k==2 and virtual is not None and s not in S and N-s in S
            assert S[N-s][0]==virtual
            extra.append(s)
    assert sum(counts.values())<=len(bad)+len(extra)
    return len(bad),len(extra)


def heads(L):
    H=[[(0,0)]]
    for n in range(1,L+1):
        H=[P+[(i,n-i)] for P in H for i in range(n+1) if ud(P+[(i,n-i)])]
    return H


def main():
    rng=Random(592905)
    tested=0; fill=0; virtual_cases=0; extra_cases=0
    # All small UD bayonet subsets with the origin, not merely critical profiles.
    pool=[(i,n-i) for n in range(1,5) for i in range(n+1)]
    for mask in range(1<<len(pool)):
        P=[(0,0)]+[p for k,p in enumerate(pool) if mask>>k&1]
        if not ud(P): continue
        X,Y=axes(P)
        for N in range(1,5): charge(P,N,X,Y); tested+=1
    # Larger arbitrary UD sets. Test restricted as well as full actual axes.
    for _ in range(1000):
        P=[(0,0)]; pool=[(i,n-i) for n in range(1,12) for i in range(n+1)]
        rng.shuffle(pool)
        for p in pool[:rng.randrange(8,28)]:
            if ud(P+[p]): P.append(p)
        X,Y=axes(P)
        X={x for x in X if x==0 or rng.randrange(2)}
        Y={y for y in Y if y==0 or rng.randrange(2)}
        for N in range(1,12): charge(P,N,X,Y); tested+=1
    # Complete lower grids, deletion of a single nonzero diagonal, then all
    # individually compatible top words; exhaust UD top subsets for L<=6.
    for L in range(1,7):
        for H in heads(L):
            X,Y=axes(H); S=grid(X,Y)
            assert all(S[s] in H for s in range(L+1))
            for v in H[1:]:
                h=sum(v); P0=[p for p in H if p!=v]
                if v[0]==0: # global reversal makes a missing axis left-sided
                    P0=[(j,i) for i,j in P0]; XX,YY=Y,X
                else: XX,YY=X,Y
                virtual=None
                if v[0]*v[1]==0:
                    if any(y>0 and h+y<=L for y in YY): virtual=h
                    else: XX=XX-{h}
                for t in (2,3):
                    N=L+t
                    top=[(i,N-i) for i in range(N+1) if ud(P0+[(i,N-i)])]
                    for mask in range(1<<len(top)):
                        Q=[p for k,p in enumerate(top) if mask>>k&1]
                        P=P0+Q
                        if not ud(P): continue
                        b,e=charge(P,N,XX,YY,virtual)
                        assert b<=t+1 and e<=1 and len(Q)<=t+2
                        fill+=1; virtual_cases+=virtual is not None; extra_cases+=e>0
    print('PASS: grid-charge checks',tested,'fillable-head extensions',fill,
          'virtual-axis cases',virtual_cases,'mirror-exception cases',extra_cases)

if __name__=='__main__': main()
