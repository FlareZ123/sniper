"""Exact integer replay of the constructive crown-core bound.
The proof holds over reals; this is a diagnostic of the layout construction.
"""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import permutations, product, combinations
from random import Random
from functools import lru_cache

def construct(w):
    n=len(w); D=sum(w[0]); assert n>=8 and D>0
    assert all(len(r)==n and sum(r)==D and r[i]==0 and all(0<=2*x<=D for x in r) for i,r in enumerate(w))
    cols=[sum(r[j] for r in w) for j in range(n)]
    order=sorted(range(n),key=lambda j:(-cols[j],j))
    a,b,c,d=order[:4]
    def good(u,v):return 6*(w[u][v]+w[v][u])<=5*D
    pairs=[((a,b),(c,d)),((a,c),(b,d)),((a,d),(b,c))]
    chosen=next((x for x in pairs if all(good(*y) for y in x)),None)
    special={}
    if chosen is None:
        tri=next(T for T in combinations(order[:4],3) if all(not good(*p) for p in combinations(T,2)))
        fourth=next(j for j in order[:4] if j not in tri)
        candidates=[]
        for u,v in combinations(tri,2):
            z=next(j for j in tri if j not in (u,v))
            score=w[u][v]+w[v][u]+D-max(w[z][u],w[z][v],D-w[z][u]-w[z][v])
            candidates.append((score,u,v,z))
        score,u,v,z=min(candidates)
        assert 2*score<=3*D and good(z,fourth)
        chosen=((u,v),(z,fourth));special[frozenset((u,v))]=z
    order=[j for p in chosen for j in p]+order[4:]
    # Original group ports 0..n-1; internal spine n..2n-3.
    G=defaultdict(set)
    def add(a,b): G[a].add(b); G[b].add(a)
    def remove(a,b): G[a].remove(b);G[b].remove(a)
    spine=list(range(n,2*n-2))
    for a,b in zip(spine,spine[1:]): add(a,b)
    for j in order[:2]:add(spine[0],j)
    for j in order[2:4]:add(spine[-1],j)
    for j,x in zip(order[4:],spine[1:-1]):add(x,j)
    original_edges=[(a,b) for a in G for b in G[a] if a<b]
    def branch(a,b):
        q=[b];seen={a,b};leaves=set()
        for x in q:
            if x<n:leaves.add(x)
            for y in G[x]:
                if y not in seen:seen.add(y);q.append(y)
        return leaves
    neigh={x:sorted(G[x]) for x in spine}
    masses={(i,x,y):sum(w[i][j] for j in branch(x,y)) for i in range(n) for x in spine for y in neigh[x]}
    # choose any exactly half cut first; others have unique strict median.
    median={}; half=defaultdict(list); strict=defaultdict(list)
    for i in range(n):
        eq=[(a,b) for a,b in original_edges if 2*sum(w[i][j] for j in branch(a,b))==D]
        if eq:
            a,b=min(eq);median[i]=('edge',a,b);half[a,b].append(i)
        else:
            xs=[x for x in spine if all(2*masses[i,x,y]<D for y in neigh[x])]
            assert len(xs)==1,(i,xs,w)
            x=xs[0];median[i]=('node',x);strict[x].append(i)
    # endpoint group positions on each original edge, nearest endpoint first
    selected=defaultdict(list)
    for x in spine:
        I=strict[x];Y=neigh[x];m=len(I)
        if not I:continue
        singleton=[y for y in Y if y<n]
        if len(singleton)==2 or m<=3:
            fixed=special.get(frozenset(singleton)) if len(singleton)==2 else None
            A={}
            if fixed in I:
                y=max(Y,key=lambda y:masses[fixed,x,y]);assert y<n
                A[fixed]=y;I=[i for i in I if i!=fixed]
            m=len(I);q,r=divmod(m,3)
            @lru_cache(None)
            def dp(k,a,b):
                c=k-a-b
                if max(a,b,c)>q+1 or min(a,b,c)<0:return None
                if k==m:return (0,()) if min(a,b,c)>=q else None
                best=None
                for idx,y in enumerate(Y):
                    ans=dp(k+1,a+(idx==0),b+(idx==1))
                    if ans is None:continue
                    cand=(ans[0]+masses[I[k],x,y],(y,)+ans[1])
                    if best is None or cand>best:best=cand
                return best
            best=dp(0,0,0);assert best is not None
            A.update(zip(I,best[1]))
        else:
            j=singleton[0];l,r=[y for y in Y if y!=j]
            if n==5:
                assert m==4
                top_l=set(sorted(I,key=lambda i:(-masses[i,x,l],i))[:2]);top_r=set(sorted(I,key=lambda i:(-masses[i,x,r],i))[:2]);best=None
                for ll in combinations(I,2):
                    L=set(ll);R=set(I)-L
                    if not all(len(S&T)==1 for S in (L,R) for T in (top_l,top_r)):continue
                    score=sum(masses[i,x,l] for i in L)+sum(masses[i,x,r] for i in R)
                    if best is None or score>best[0]:best=(score,L,R)
                assert best is not None
                A={i:l if i in best[1] else r for i in I}
            else:
                A={i:j for i in I if 3*masses[i,x,j]>D};rest=[i for i in I if i not in A]
                L=[];R=[];a=b=0
                for i in rest:
                    c=masses[i,x,j]
                    if a<=b:L.append(i);a+=c
                    else:R.append(i);b+=c
                assert 3*abs(a-b)<=D
                s=sum(masses[i,x,l] for i in L)+sum(masses[i,x,r] for i in R)
                t=sum(masses[i,x,r] for i in L)+sum(masses[i,x,l] for i in R)
                if t>s:L,R=R,L
                A.update({i:l for i in L});A.update({i:r for i in R})
        for i,y in A.items():selected[x,y].append(i)
    # Insert node-median bases near their median; half-cut bases between endpoint blocks.
    # At the five-port central pair put larger chosen weight farther from the median.
    base=2*n-2;rootport=base+n
    for a,b in original_edges:
        L=selected[a,b];R=selected[b,a]
        if a in neigh:L.sort(key=lambda i:masses[i,a,b])
        if b in neigh:R.sort(key=lambda i:masses[i,b,a])
        seq=L+half[a,b]+R[::-1]
        if not seq:continue
        remove(a,b);last=a
        for i in seq:add(last,base+i);last=base+i;add(base+i,rootport+i)
        add(last,b)
    assert all(len(G[x])<=3 for x in G)
    # Independently sum every actual port-to-port path's weight.
    load=defaultdict(int)
    for i in range(n):
        start=rootport+i
        parent={start:None};q=[start]
        for x in q:
            for y in G[x]:
                if y not in parent:parent[y]=x;q.append(y)
        for j,a in enumerate(w[i]):
            if not a:continue
            v=j
            while v is not None:load[v]+=a;v=parent[v]
    peak=max(load.values());assert 6*peak<=(4*n-3)*D,(n,D,peak,w)
    return peak

def run():
    rng=Random(170132);count=0
    for n in range(8,21):
        for rep in range(180):
            D=6*rng.randint(1,12);w=[]
            # Concentrated rows (including actual worst-case three-column constructions),
            # arbitrary sparse/dense rows, and bad-pair triangles among the heavy columns.
            tri=rng.sample(range(n),3); heavy=tri+rng.sample([j for j in range(n) if j not in tri],2)
            for i in range(n):
                r=[0]*n
                options=[j for j in range(n) if j!=i]
                mode=rep%6
                if mode==0:options=rng.sample(options,min(3,len(options)))
                if mode==1:options=[j for j in tri if j!=i]
                if mode==2:options=[j for j in heavy if j!=i]
                if mode==3 and i in tri:
                    for j in tri:
                        if j!=i:r[j]=D//2
                if mode==3 and i not in tri:options=[j for j in tri if j!=i]
                if mode==4 and i not in tri:
                    for j in tri:r[j]=D//3
                for _ in range(D-sum(r)):
                    j=rng.choice([j for j in options if r[j]<D//2]);r[j]+=1
                w.append(r)
            construct(w);count+=1
    print('exact path-load diagnostics:',count,'integer matrices, n=8..20')
if __name__=='__main__':run()
