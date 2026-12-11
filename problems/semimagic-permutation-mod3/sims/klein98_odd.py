#!/usr/bin/env python3
"""Exact constructive 3m+3 upper bound for odd, zero-residue Klein-four matrices
whose number of zeros in every line is even. No solver dependencies.
Labels 0,1,2,3 are bitwise-XOR group elements.
"""
from collections import defaultdict, deque
from functools import reduce
from operator import xor
import random


def xorline(row):
    return reduce(xor,row,0)


def semimagic(a,s=0):
    n=len(a)
    return all(len(r)==n and xorline(r)==s for r in a) and all(xorline(c)==s for c in zip(*a))


def full_witness(m,x,y,z):
    n=2*m+1
    assert x+y+z==n and min(x,y,z)>0 and all(t%2 for t in (x,y,z))
    majority=[1]*x+[2]*y+[3]*z
    a=[[g]*n for g in (1,2,3)]+[majority[:] for _ in range(n-3)]
    for j,u,v in [(0,0,1),(x,1,2),(x+y,2,0)]:
        a[u][j],a[v][j]=a[v][j],a[u][j]
    assert semimagic(a) and all(0 not in r for r in a)
    return a


def lower_witness_condition(m,x,y,z):
    return max(x,y,z)<m-2


class Trails:
    def __init__(self,n,edges,odd):
        self.n=n; self.edges=edges; self.odd=odd
        self.inc=[[] for _ in range(2*n)]
        for e,(u,v) in enumerate(edges):
            self.inc[u].append(e);self.inc[v].append(e)
        self.mate={}
        for v,es in enumerate(self.inc):
            assert len(es)%2==int(v in odd)
            if v in odd:self.mate[v,es[-1]]=None;es=es[:-1]
            for i in range(0,len(es),2):
                e,f=es[i:i+2];self.mate[v,e]=f;self.mate[v,f]=e

    def other(self,v,e):
        u,w=self.edges[e];return w if v==u else u

    def extract(self):
        seen=set();tr=[]
        def go(v,e):
            vs=[v];es=[]
            while e not in seen:
                seen.add(e);es.append(e);v=self.other(v,e);vs.append(v)
                f=self.mate[v,e]
                if f is None:return (vs,es,False)
                e=f
            assert vs[0]==vs[-1]
            return (vs,es,True)
        for (v,e),f in self.mate.items():
            if f is None and e not in seen:tr.append(go(v,e))
        for e,(u,v) in enumerate(self.edges):
            if e not in seen:tr.append(go(u,e))
        assert len(seen)==len(self.edges)
        return tr

    def splice(self,w,e,f):
        assert self.mate[w,e]==f and self.mate[w,f]==e
        [u]=[j for j in self.inc[w] if self.mate[w,j] is None]
        self.mate[w,e]=u;self.mate[w,u]=e;self.mate[w,f]=None


def components(n,edges):
    g=[[] for _ in range(n)]
    for u,v in edges:g[u].append(v);g[v].append(u)
    c=[-1]*n;num=0
    for s in range(n):
        if c[s]>=0:continue
        c[s]=num;q=[s]
        for u in q:
            for v in g[u]:
                if c[v]<0:c[v]=num;q.append(v)
        num+=1
    return c,num


def construct(a):
    n=len(a);m=n//2;V=2*n
    assert n%2==1 and semimagic(a)
    assert all(r.count(0)%2==0 for r in a) and all(c.count(0)%2==0 for c in zip(*a))
    edges={g:[(i,n+j) for i in range(n) for j in range(n) if a[i][j]==g] for g in range(4)}
    ts={g:Trails(n,edges[g],set(range(V)) if g else set()) for g in range(4)}
    support,ns=components(V,edges[1]+edges[2]+edges[3]); merges=0
    while True:
        trails={g:ts[g].extract() for g in range(4)}
        aux=[(vs[0],vs[-1]) for g in (1,2,3) for vs,es,closed in trails[g] if not closed]
        cc,nc=components(V,aux)
        if nc==ns:break
        changed=False
        for g in (1,2,3):
            for vs,es,closed in trails[g]:
                if not closed:
                    for i in range(1,len(vs)-1):
                        if cc[vs[i]]!=cc[vs[0]]:
                            ts[g].splice(vs[i],es[i-1],es[i]);changed=True;break
                elif len({cc[v] for v in vs})>1:
                    # Absorb closed trail into the open trail with endpoint vs[0].
                    ts[g].splice(vs[0],es[-1],es[0]);changed=True
                if changed:break
            if changed:break
        assert changed
        # Open-trail splice reduces components; closed absorption enables such splice.
        merges+=1
        assert merges<=4*V+sum(map(len,edges.values()))
    selected=[[False]*n for _ in range(n)]
    graph=[[] for _ in range(V)];delta=[[0]*V for _ in range(4)]
    actions=[]
    def add_edge(u,v,act):
        k=len(actions);actions.append(act);graph[u].append((v,k));graph[v].append((u,k))
    def cell(g,e):
        i,j=edges[g][e];return i,j-n
    for g,tr in trails.items():
        for vs,es,closed in tr:
            for i,e in enumerate(es):
                r,c=cell(g,e);selected[r][c]=i%2==0
            if not closed:
                assert g!=0
                delta[g][vs[0]]=1;delta[g][vs[-1]]=1 if len(es)%2 else -1
                add_edge(vs[0],vs[-1],('trail',g,es))
    # Every unselected zero cell currently carries a triple; it may be removed.
    for e,(u,v) in enumerate(edges[0]):
        i,j=cell(0,e)
        if not selected[i][j]:add_edge(u,v,('zero',0,[e]))
    bad=[int(delta[1][v]*delta[2][v]*delta[3][v]==1) for v in range(V)]
    assert sum(bad)%2==0
    parent=[None]*V;parent[0]=(-1,-1);q=[0]
    for u in q:
        for v,k in graph[u]:
            if parent[v] is None:parent[v]=(u,k);q.append(v)
    assert len(q)==V  # Connectivity is proved in the manuscript.
    flip=[]
    for v in reversed(q[1:]):
        if bad[v]:
            u,k=parent[v];flip.append(k);bad[u]^=1;bad[v]=0
    assert not any(bad)
    for k in flip:
        typ,g,es=actions[k]
        for e in es:
            i,j=cell(g,e);selected[i][j]=not selected[i][j]
    # Convert selection into three occurrence matrices.
    mats=[];target=m+1
    for g in (1,2,3):
        b=[[int(a[i][j]==g) if selected[i][j] else int(a[i][j]!=g) for j in range(n)] for i in range(n)]
        rd=[target-sum(r) for r in b];cd=[target-sum(c) for c in zip(*b)]
        assert all(t>=0 and t%2==0 for t in rd+cd), (g,rd,cd)
        i=j=0
        while i<n and j<n:
            t=min(rd[i],cd[j]);b[i][j]+=t;rd[i]-=t;cd[j]-=t
            if rd[i]==0:i+=1
            if cd[j]==0:j+=1
        assert not any(rd+cd)
        mats.append(b)
    perms=[]
    for g,b in enumerate(mats,1):
        for _ in range(target):
            match=[-1]*n
            def aug(i,seen):
                for j in range(n):
                    if b[i][j] and j not in seen:
                        seen.add(j)
                        if match[j]<0 or aug(match[j],seen):match[j]=i;return True
                return False
            for i in range(n):assert aug(i,set())
            p=[-1]*n
            for j,i in enumerate(match):p[i]=j;b[i][j]-=1
            perms.append((g,p))
        assert all(not any(r) for r in b)
    got=[[0]*n for _ in range(n)]
    for g,p in perms:
        assert sorted(p)==list(range(n))
        for i,j in enumerate(p):got[i][j]^=g
    assert got==a and len(perms)==3*(m+1)
    return perms,merges


def random_switch(a,rng,steps,allowzero=True):
    n=len(a)
    for _ in range(steps):
        i,j=rng.sample(range(n),2);k,l=rng.sample(range(n),2);g=rng.randint(1,3)
        old=[a[i][k],a[i][l],a[j][k],a[j][l]]
        new=[x^g for x in old]
        if not allowzero and 0 in new:continue
        if allowzero and any((old[u]==0)+(old[v]==0)!=(new[u]==0)+(new[v]==0) and ((old[u]==0)+(old[v]==0)-(new[u]==0)-(new[v]==0))%2 for u,v in ((0,1),(2,3),(0,2),(1,3))):continue
        a[i][k],a[i][l],a[j][k],a[j][l]=new
    return a


def main():
    rng=random.Random(98);tests=zero=merges=0
    for m in list(range(1,16))+[20,30,50]:
        u,v,w=[(m-1)//3]*3
        rem=m-1-u-v-w
        u+=rem>0;v+=rem>1
        x,y,z=2*u+1,2*v+1,2*w+1
        a=full_witness(m,x,y,z)
        _,k=construct(a);tests+=1;merges+=k
        for allowzero in (False,True):
            for _ in range(8):
                a=random_switch(a,rng,(2*m+1)**2,allowzero)
                _,k=construct(a);tests+=1;merges+=k;zero+=any(0 in r for r in a)
    print('PASS',tests,'matrices,',zero,'with zeros;',merges,'trail splices; all output permutations checked')

if __name__=='__main__':main()
