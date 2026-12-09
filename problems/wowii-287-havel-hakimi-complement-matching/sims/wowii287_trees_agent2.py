"""Independent exact census and random tree checks of sharp #287 tree repair."""
import networkx as nx
import random
from collections import defaultdict
from wowii287_agent2 import first_zero, gamma_tree_dp, star_corona


def parameters(T):
    n=len(T)
    L={v for v in T if T.degree(v)==1}
    H=set(T)-L
    S={next(iter(T[v])) for v in L}
    P=set()
    for w in S:
        core=[v for v in T[w] if v in H]
        if len(core)==1 and core[0] not in S:
            P.add(core[0])
    return len(H),len(S),len(P),len(L)-len(S)


def labeled_high_phase(T):
    D=dict(T.degree());X=set()
    while max(D.values())>=3:
        order=sorted(D,key=lambda v:(-D[v],v));x=order[0];d=D[x]
        X.add(x);del D[x]
        for v in order[1:d+1]:D[v]-=1
        if min(D.values(),default=0)==0:
            return X,D,True
    return X,D,False


def check(T,dp=True,match=False):
    n=len(T);h,s,p,R=parameters(T);u=p-R
    k=first_zero(dict(T.degree()).values())
    gamma=gamma_tree_dp(T) if dp else None
    if max(dict(T.degree()).values())==n-1:
        assert k==1
        nu=(n-1)//2
    else:
        assert u<=3*(k-1),(n,k,h,s,p,R,list(T.edges()))
        if dp:assert gamma<=(n+u)//2
        nu=n//2
        X,D,zero=labeled_high_phase(T)
        if X and u>0:
            r=len(X)
            if zero:assert u<=3*r-3
            else:assert sum(d-1 for d in D.values())>=u-3*r+2
    if match:
        assert len(nx.max_weight_matching(nx.complement(T),maxcardinality=True))==nu
    if dp:
        assert gamma-nu<=max(1,(3*(k-1)+1)//2)
        if n<27:assert gamma<=nu+k
    return k,gamma-nu if dp else None


def main():
    count=0; observed=defaultdict(lambda:-10**9)
    for n in range(3,17):
        for T in nx.nonisomorphic_trees(n):
            k,d=check(T,match=n<=11)
            observed[k]=max(observed[k],d);count+=1
    rng=random.Random(28720261202)
    for i in range(1000):
        n=rng.randrange(3,151)
        T=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        check(T,match=i<10)
    for k in range(2,101):
        T=star_corona(3*(k-1))
        got,d=check(T)
        assert got==k and d==(3*(k-1)+1)//2
    print('PASS:',count,'nonisomorphic trees, 1000 random trees, 99 sharp witnesses')
    print('observed small-order envelopes',sorted(observed.items()))

if __name__=='__main__':main()
