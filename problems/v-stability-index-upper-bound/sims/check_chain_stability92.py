"""Exact integer checks for the chain v-stability construction (no CAS)."""
from itertools import combinations
from math import gcd


def chain(d, m, t):
    q = d - 1
    assert 1 <= t < q and gcd(t, d*q) == 1
    N = d*q**(m-1)
    G = [(0,)*m+(d,)]
    for i in range(m-1):
        G.append(tuple(q*(j == i)+(j == i+1) for j in range(m))+(0,))
    G.append((0,)*(m-1)+(d,0))
    G.append((t,)+(0,)*(m-1)+(d-t,))
    residues = [pow(t,-1,N)*pow(-q,i,N)%N for i in range(m)]
    assert 0 not in residues and len(set(residues)) == m
    return G, N, residues


def relation(d,m,t,i,s):
    """Integer signed generator counts giving e_i-e_z (i=1,...,m)."""
    q=d-1
    h=[]
    p=t*s
    for j in range(1,m+1):
        den = d if j == m else q
        c = int(i == j)-p
        assert c%den == 0
        h.append(c//den)
        p=h[-1]
    return (-sum(h)-s,*h,s)


def all_arcs(d,m,t):
    G,N,rs=chain(d,m,t)
    options=[]
    for cut in sorted([0]+rs):
        lifts=[r-N if r>cut else r for r in rs]
        H=[relation(d,m,t,i,s) for i,s in enumerate(lifts,1)]
        for i,h in enumerate(H):
            assert sum(h)==0
            assert tuple(sum(c*g[j] for c,g in zip(h,G)) for j in range(m+1)) == tuple(int(j==i)-int(j==m) for j in range(m+1))
        b=[max(0,*(-h[j] for h in H)) for j in range(m+2)]
        u=list(sum(c*g[j] for c,g in zip(b,G)) for j in range(m+1))
        assert u[-1]>=1
        u[-1]-=1
        k=sum(b)
        assert sum(u)==d*k-1 and min(u)>=0
        for h in H:
            assert min(c+v for c,v in zip(b,h))>=0
            assert sum(c+v for c,v in zip(b,h))==k
        rg=max([0]+lifts)-min([0]+lifts)
        assert rg<N and rg<=k
        options.append((k,cut,tuple(b)))
    return min(options)


def literal_onset(d,m,t,K):
    G,_,_=chain(d,m,t)
    S={(0,)*(m+1)}
    for k in range(1,K+1):
        S={tuple(x+y for x,y in zip(u,g)) for u in S for g in G}
        found=False
        for v in S:
            if v[-1]==0:
                continue
            for i in range(m):
                w=list(v);w[i]+=1;w[-1]-=1
                if tuple(w) not in S:break
            else:
                found=True;break
        assert found==(k==K),(d,m,t,k,K)


def squarefree_lifts(d,m,t):
    G,_,_=chain(d,m,t)
    sizes=[d-1]*(m-1)+[d,d]
    blocks=[];off=0
    for size in sizes:
        blocks.append(tuple(range(off,off+size)));off+=size
    from itertools import product
    lifted=[]
    for g in G:
        for choice in product(*(combinations(B,a) for B,a in zip(blocks,g))):
            lifted.append(frozenset(v for T in choice for v in T))
    assert all(len(e)==d for e in lifted)
    assert len(set(lifted))==len(lifted)
    # Independently check every within-block root is a difference of two edges.
    edges=set(lifted)
    for B in blocks:
        for u,v in combinations(B,2):
            assert any(u in E and v not in E and (E-{u}|{v}) in edges for E in edges)
    return len(lifted)


def main():
    cases=0
    for d in range(3,43):
        q=d-1
        for m in range(1,31):
            Q=q**(m-1)
            K=(q**m-1)//(q-1)
            assert all_arcs(d,m,1)[0]==K
            assert K<d*Q
            cases+=1
            if d%2==1 and d>=5:
                r=q//2
                K=(r*((q+2)*Q-3))//(q-1)
                assert all_arcs(d,m,d-2)[0]==K
                assert r*Q<=K<d*Q
                cases+=1
    literal=[(3,m,1,2**m-1) for m in range(1,5)]
    literal += [(4,2,1,4),(5,2,1,5),(5,2,3,14),(7,1,5,3)]
    for d,m,t,K in literal:
        literal_onset(d,m,t,K)
    lifts=0
    for d in range(3,8):
        for m in range(1,7):
            lifts+=squarefree_lifts(d,m,1)
            if d%2==1 and d>=5:lifts+=squarefree_lifts(d,m,d-2)
    print(f'PASS: {cases} exact cyclic-arc optima, {len(literal)} literal power-sumset onsets, {lifts} squarefree edges (swap witnesses checked).')

if __name__=='__main__':main()
