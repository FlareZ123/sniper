"""Exact unrestricted root regression for singleton odd-cycle transversal."""
from itertools import combinations
from connected_root_agent26 import graph, edges, square, mincover, exact_solver, distances, bits

def apex_target(F,k,r):
    n=len(F); U=list(range(n,n+r)); C0=list(range(n+r,n+2*r)); C1=list(range(n+2*r,n+2*r+k)); L=list(range(n+2*r+k,n+3*r+k)); R=list(range(n+3*r+k,n+4*r+k)); b=n+4*r+k; C=C0+C1
    E=edges(F)+[(x,u) for x in range(n) for u in U]+list(combinations(U,2))+list(combinations(C+L,2))+list(combinations(R,2))
    E += [(l,z) for l in L for z in R]+[(z,u) for z in R for u in U]+[(b,x) for x in U+C0]
    return graph(b+1,E),(U,C0,C1,L,R,b)

def apex_root(F,k,r,cover):
    G,(U,C0,C1,L,R,b)=apex_target(F,k,r)
    cv=cover+[[] for _ in range(k-len(cover))]
    E=[(u,x) for u in U for x in C0+C1+L]+[(b,x) for x in L+R]+[(c,z) for c in C0 for z in R]+[(c,x) for c,Q in zip(C1,cv) for x in Q]
    H=graph(len(G),E)
    assert square(H)==G and all(not(H[i]&H[j]) for i,j in edges(H))
    return G,H,(U,C0,C1,L,R,b)

def pad(F,cover,r):
    n=len(F); s=max(2,r); E=edges(F); Q=[list(c) for c in cover]
    for x in range(n):
        start=n+x*(2*s-1)
        L=[x]+list(range(start,start+s-1)); R=list(range(start+s-1,start+2*s-1))
        for a in L:
            for b in R: E.append((a,b)); Q.append([a,b])
    return graph(2*s*n,E),Q

def main():
    decisions=no=forced=construction=deletions=0
    for n in range(2,5):
        es=list(combinations(range(n),2))
        for m in range(1<<len(es)):
            F=graph(n,[e for j,e in enumerate(es) if m>>j&1])
            if not all(F): continue
            cv=mincover(F)
            for r in (1,2,3):
                if r==3 and n>3: continue
                for k in (1,2,3):
                    G,(U,C0,C1,L,R,b)=apex_target(F,k,r)
                    solve=exact_solver(G); ans=solve()
                    assert (ans is not None)==(len(cv)<=k)
                    decisions+=1; no+=ans is None
                    if ans is not None and (r==1 or n<=3):
                        for z in L+R:
                            assert solve(forbidden=[(b,z)]) is None
                            forced+=1
                        for x in range(n):
                            for z in list(range(n))+U+C0+L+R+[b]:
                                if x!=z and not G[x]>>z&1:
                                    assert solve(required=[(x,z)]) is None
                                    forced+=1
            for r in range(1,5):
                F1,cv1=pad(F,cv,r)
                G,H,(U,C0,C1,L,R,b)=apex_root(F1,len(cv1),r,cv1)
                N=len(G); allmask=(1<<N)-1
                assert max(distances(G,x)[1] for x in range(N))==4
                assert max(distances(H,x)[1] for x in range(N))==4
                P=set(range(len(F1)))|set(U)|set(R)
                assert all(x==b or y==b or (x in P)!=(y in P) for x,y in edges(H))
                cycle=[U[0],L[0],b,R[0],C0[0]]
                assert all(H[x]>>y&1 for x,y in zip(cycle,cycle[1:]+cycle[:1]))
                for J in (G,H):
                    assert all(v.bit_count()>=r for v in J)
                    if n==2 and r<=3:
                        for j in range(r):
                            for cut in combinations(range(N),j):
                                mask=sum(1<<x for x in cut); start=next(x for x in range(N) if x not in cut)
                                assert distances(J,start,mask)[0]==allmask^mask
                                deletions+=1
                construction+=1
    print(f'{decisions} exact apex-target root/ECC decisions ({no} NO); {forced} forced-edge/exclusion queries; {construction} r-connected apex constructions; {deletions} exact vertex-deletion checks')

if __name__=='__main__': main()
