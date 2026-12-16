"""Exact integer replay of the constructive crown-core bound.
The proof holds over reals; this is a diagnostic of the layout construction.
"""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import permutations, product, combinations
from random import Random

def construct(w):
    n=len(w); D=sum(w[0]); assert n>=5 and D>0
    assert all(len(r)==n and sum(r)==D and r[i]==0 and all(0<=2*x<=D for x in r) for i,r in enumerate(w))
    cols=[sum(r[j] for r in w) for j in range(n)]
    order=sorted(range(n),key=lambda j:(-cols[j],j))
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
            # Enumerate balanced assignments. For diagnostic n<=12; exact proof uses averaging.
            q,r=divmod(m,3);best=None
            for vals in product(Y,repeat=m):
                if any(vals.count(y) not in (q,q+1) for y in Y):continue
                score=sum(masses[i,x,y] for i,y in zip(I,vals))
                cand=(score,vals)
                if best is None or cand>best:best=cand
            assert best is not None
            A=dict(zip(I,best[1]))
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
    peak=max(load.values());assert 3*peak<=(2*n-1)*D,(n,D,peak,w)
    return peak

def run():
    rng=Random(17013);count=0
    for n in range(5,13):
        # sparse, dense, and nearly saturated two/three-group rows
        for rep in range(220):
            D=2*rng.randint(1,36);w=[]
            for i in range(n):
                r=[0]*n
                options=[j for j in range(n) if j!=i]
                if rep%3==0:options=rng.sample(options,min(3,len(options)))
                for _ in range(D):
                    j=rng.choice([j for j in options if r[j]<D//2]);r[j]+=1
                w.append(r)
            construct(w);count+=1
    # all 916 simultaneous symmetry classes of support-two/symmetric-three rows
    from itertools import combinations
    n=5;D=6
    rows=[]
    for i in range(n):
        js=[j for j in range(n) if j!=i];r=[]
        for k in (2,3):
            for S in combinations(js,k):r.append(tuple(D//k if j in S else 0 for j in range(n)))
        rows.append(r)
    perms=list(permutations(range(n)));orbits=0
    for w in product(*rows):
        flat=tuple(x for r in w for x in r)
        if any(tuple(w[p[i]][p[j]] for i in range(n) for j in range(n))<flat for p in perms):continue
        construct(w);orbits+=1
    assert orbits==916
    print('exact path-load diagnostics:',count,'random integer matrices +',orbits,'support-two/three symmetry classes')
if __name__=='__main__':run()
