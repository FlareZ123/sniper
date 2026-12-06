#!/usr/bin/env python3
"""Exact finite diagnostic for the cycle-tag arithmetic proof (not an asymptotic proof)."""
from collections import Counter, defaultdict
from itertools import product
from math import prod
from fractions import Fraction

def ff(n,k):
    return prod(range(n-k+1,n+1)) if n>=k else 0

def run(k,mode):
    # Two source blocks share only root 0. For the witness, use both roles
    # at cyclic distance two. Vertex/arc labels vary in the colored cases.
    blocks=[list(range(k)),[0]+list(range(k,2*k-1))]
    m=2*k-1
    vc=[0 if mode==0 else x%2 for x in range(k)]
    ec=[0 if mode==0 else x%3 for x in range(k)]
    dr=[0 if mode!=2 else (1 if x%3 else -1) for x in range(k)]
    R=[{} for _ in range(m)]; col=[None]*m
    for B in blocks:
        for x,i in enumerate(B): col[i]=vc[x]
        for x,i in enumerate(B):
            j=B[(x+1)%k]; R[i][j]=(ec[x],dr[x]); R[j][i]=(ec[x],-dr[x])
    def maps(adj,colors,injective):
        def go(seq):
            x=len(seq)
            if x==k:
                if adj[seq[-1]].get(seq[0])==(ec[-1],dr[-1]):yield tuple(seq)
                return
            opts=range(len(adj)) if x==0 else adj[seq[-1]]
            for i in opts:
                if colors[i]!=vc[x] or (injective and i in seq):continue
                if x and adj[seq[-1]].get(i)!=(ec[x-1],dr[x-1]):continue
                yield from go(seq+[i])
        return go([])
    hom=list(maps(R,col,False))
    coeff=defaultdict(Counter)
    for h in hom:
        for x in range(k):
            i=h[x]
            for sg in (-1,1):
                j=h[(x+sg)%k]; l=h[(x+2*sg)%k]
                ex=tuple(sorted(h[t] for t in range(k) if t not in (x,(x+sg)%k,(x+2*sg)%k)))
                coeff[i,l][ex]+=1
    l=blocks[0][2]; lp=blocks[1][2]; witness=tuple(sorted(blocks[0][3:]))
    assert coeff[0,l][witness]>0 and coeff[0,lp][witness]==0 and coeff[0,lp]
    # 3 bulk copies per role; exact code classes, both fine stages vary.
    roles=[]; codes=[]; colors=[]
    for i in range(m):
        for c in [(0,0,0),(0,1,1),(1,1,0)]:
            roles.append(i);codes.append(c);colors.append(col[i])
    bulk=len(roles); tags={}
    for j in range(m):
        for g in range(3):
            for l in range(2):
                tags[j,g,l]=len(roles);roles.append(j);codes.append(None);colors.append(col[j])
    adj=[{} for _ in roles]
    for u in range(len(roles)):
        for v in range(u+1,len(roles)):
            if roles[v] not in R[roles[u]]:continue
            if u>=bulk:continue
            if v>=bulk:
                j,g,l=next(key for key,z in tags.items() if z==v)
                if codes[u][g]!=l:continue
            adj[u][v]=R[roles[u]][roles[v]];adj[v][u]=R[roles[v]][roles[u]]
    embs=list(maps(adj,colors,True)); root_deg=Counter(); one=Counter(); multi=0; check=0
    for h in embs:
        ts=[x for x,v in enumerate(h) if v>=bulk]
        for x,u in enumerate(h):
            if u>=bulk:continue
            root_deg[u]+=1
            for sg in (-1,1):
                tx=(x+sg)%k; t=h[tx]
                if t<bulk:continue
                if len(ts)==1:one[u,t]+=1
                else:
                    multi+=1
                    # The second tag has an unconstrained neighbor other
                    # than the root and the first tag's other neighbor.
                    a=(x+2*sg)%k
                    for t2 in ts:
                        if t2==tx:continue
                        ns={(t2-1)%k,(t2+1)%k}
                        assert ns-{x,a} and all(h[z]<bulk for z in ns)
                        check+=1
    # Exact one-tag rooted-edge formula (unexcluded comparison root here).
    for u in range(bulk):
        i=roles[u]
        for (j,g,l),t in tags.items():
            if t not in adj[u]:continue
            d=Counter(roles[v] for v in adj[t]); val=0
            for h in hom:
                for x in range(k):
                    if h[x]!=i:continue
                    for sg in (-1,1):
                        tx=(x+sg)%k; ax=(x+2*sg)%k
                        if h[tx]!=j:continue
                        a=h[ax]; b=Counter(h[z] for z in range(k) if z not in (x,tx,ax))
                        val+=(d[a]-(a==i))*prod(ff(3-(p==i)-(p==a),e) for p,e in b.items())
            assert val==one[u,t],(k,mode,u,t,val,one[u,t])
    return len(hom),len(embs),multi,check

if __name__=='__main__':
    total=[0]*4
    for k in (5,6):
        for mode in range(3):
            result=run(k,mode);print(k,mode,result)
            total=[a+b for a,b in zip(total,result)]
    print('PASS homomorphisms, embeddings, multitag charges, private-neighbor checks:',total)
