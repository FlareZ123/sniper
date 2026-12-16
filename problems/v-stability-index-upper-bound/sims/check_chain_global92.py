"""Exact degree-minimum prime-colon checks and certificates for chain follow-up."""
from itertools import product, combinations
from check_chain_stability92 import chain, relation


def base(d,m,P):
    q=d-1
    H=[relation(d,m,1,i,(-q)**(i-1)) for i in P]
    return [max(0,*(-h[j] for h in H)) for j in range(m+2)]


def check_macro(d,m):
    q=d-1
    G,_,_=chain(d,m,1)
    K=(q**m-1)//(q-1)
    if m==1:return
    b=base(d,m,[i for i in range(1,m+1) if i!=m-1])
    assert sum(b)==K-q**(m-2)
    u=[sum(c*g[j] for c,g in zip(b,G))-(j==m) for j in range(m+1)]
    assert min(u)>=0 and u[m-1]==0
    if m==2:
        assert u[m]==q*q-1 and u[0]==q
    else:
        assert u[m-2]==q and u[m-3]==q*q
    # The combination excludes all primes with the two last opposite-parity
    # roots missing, and all its coordinates lie between 0 and h_m.
    if m>=4:
        hm=relation(d,m,1,m,(-q)**(m-1))
        h1=relation(d,m,1,m-1,(-q)**(m-2))
        h2=relation(d,m,1,m-3,(-q)**(m-4))
        hc=[2*y-x for x,y in zip(h1,h2)]
        assert all(min(0,x)<=y<=max(0,x) for x,y in zip(hm,hc))
        assert tuple(sum(c*g[j] for c,g in zip(hc,G)) for j in range(m+1))==tuple(2*(j==m-4)-(j==m-2)-(j==m) for j in range(m+1))


def lifts(d,m):
    G,_,_=chain(d,m,1)
    sizes=[d-1]*(m-1)+[d,d]
    blocks=[];off=0
    for s in sizes:blocks.append(tuple(range(off,off+s)));off+=s
    E=[]
    for g in G:
        for choice in product(*(combinations(B,a) for B,a in zip(blocks,g))):
            supp=set(v for T in choice for v in T)
            E.append(tuple(int(v in supp) for v in range(off)))
    return E,blocks


def first_prime_degree(G, z_indices, terminal_indices, K):
    n=len(G[0]); S={(0,)*n}
    for k in range(1,K+1):
        S={tuple(x+y for x,y in zip(v,g)) for v in S for g in G}
        tested=set();found=False
        for v in S:
            for z in z_indices:
                if v[z]==0:continue
                u=v[:z]+(v[z]-1,)+v[z+1:]
                if u in tested:continue
                tested.add(u)
                if not any(u[:i]+(u[i]+1,)+u[i+1:] in S for i in terminal_indices):continue
                P=tuple(i for i in range(n) if u[:i]+(u[i]+1,)+u[i+1:] in S)
                if len(P)==n or not any(all(w[i]<=u[i] for i in P) for w in S):
                    found=True;break
            if found:break
        assert found==(k==K),(len(G),n,k,K)


def main():
    for d in range(3,43):
        for m in range(1,41):check_macro(d,m)
    for d,m in [(3,1),(3,2),(3,3),(3,4),(4,2),(4,3),(5,2)]:
        G,_,_=chain(d,m,1);q=d-1
        K=1 if m==1 else (q**m-1)//(q-1)-q**(m-2)
        first_prime_degree(G,[m],[m-1],K)
    # Full squarefree power-sumset, all monomial colon tests, no macro reduction.
    for d,m in [(3,1),(3,2),(3,3),(4,1),(4,2),(5,1)]:
        G,B=lifts(d,m);q=d-1
        K=1 if m==1 else (q**m-1)//(q-1)-(1 if m==3 else q**(m-2))
        first_prime_degree(G,B[-1],B[-2],K)
        print('squarefree literal PASS',d,m,K,flush=True)
    print('PASS: 1600 macro certificates, 7 literal macro prime-colon onsets, 6 literal squarefree prime-colon onsets')

if __name__=='__main__':main()
