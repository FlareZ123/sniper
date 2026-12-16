#!/usr/bin/env python3
"""Constructive tests of the short-necklace junction and central-corridor lemmas.
All coordinates are doubled integers. Graph distances are literal BFS.
No claim of exhaustive graph verification: this checks new constructions only.
"""
import argparse
import random
from collections import Counter
from functools import lru_cache
from itertools import combinations
import networkx as nx


def distances(g):
    return dict(nx.all_pairs_shortest_path_length(g))


def is_drs(vs, ds, marks):
    s = sorted(marks)
    if not s:
        return len(vs) <= 1
    r = s[0]
    codes = {tuple(ds[x][a] - ds[x][r] for a in s[1:]) for x in vs}
    return len(codes) == len(vs)


def select_drs(g, ds, forced, budget, rng):
    forced = set(forced)
    rest = list(set(g) - forced)
    rng.shuffle(rest)
    sizes = list(range(min(len(rest), budget-len(forced))+1))
    rng.shuffle(sizes)
    for k in sizes:
        for extra in combinations(rest, k):
            marks = forced | set(extra)
            if is_drs(g, ds, marks):
                return marks
    raise AssertionError(('local D unavailable', list(g.edges), forced, budget))


class Necklace:
    def __init__(self, blocks, rng):
        self.g = nx.Graph()
        self.blocks = []
        self.pos = {0:0}
        self.owner = {}
        self.junc = [0]
        v0 = 0
        left = 0
        nextv = 1
        for src in blocks:
            p, q = rng.sample(list(src), 2)
            mp = {p:v0}
            for x in src:
                if x != p:
                    mp[x] = nextv
                    nextv += 1
            g = nx.relabel_nodes(src, mp)
            p,q = mp[p],mp[q]
            ds = distances(g)
            d = ds[p][q]
            c = g.number_of_edges() - g.number_of_nodes() + 1
            j = len(self.blocks)
            self.blocks.append(dict(g=g,ds=ds,p=p,q=q,l=left,r=left+2*d,c=c))
            self.g.add_edges_from(g.edges)
            for x in g:
                self.pos[x] = left+ds[p][x]-ds[q][x]+d
                if x not in (p,q):
                    self.owner[x] = j
            v0 = q
            left += 2*d
            self.junc.append(q)
        self.D = left//2
        self.L = rng.randint(1,self.D-1)
        self.C = 2*(self.D+self.L)
        self.K = self.D+self.L
        self.ear = {2*self.D:v0,self.C:0}
        for k in range(1,self.L):
            self.ear[2*(self.D+k)] = nextv
            self.pos[nextv] = 2*(self.D+k)
            self.junc.append(nextv)
            self.g.add_edge(v0,nextv)
            v0=nextv
            nextv+=1
        self.g.add_edge(v0,0)
        self.ds = distances(self.g)
        self.c = self.g.number_of_edges()-len(self.g)+1
        self.rng = rng

    def carrier(self,x):
        if x not in self.owner:
            t = self.pos[x]
            return (t,t,None)
        i=self.owner[x]
        b=self.blocks[i]
        return (b['l'],b['r'],i)

    def local(self,i,forced,omit=()):
        b=self.blocks[i]
        return select_drs(b['g'],b['ds'],forced,b['c']+2,self.rng)-set(omit)

    def all_other(self,skip):
        marks=set()
        for i,b in enumerate(self.blocks):
            if i in skip or not b['c']:
                continue
            s=self.local(i,(b['p'],b['q']),(b['p'],b['q']))
            if not s:
                s={self.rng.choice(list(set(b['g'])-{b['p'],b['q']}))}
            marks |= s
        return marks

    def gate_mark(self,a,i,side):
        if i is None:
            return {a}
        b=self.blocks[i]
        p=b[side]
        return self.local(i,(a,p),(p,))

    def verify(self,marks,a,b,tag):
        if not ({a,b}<=marks and len(marks)<=self.c+2 and is_drs(self.g,self.ds,marks)):
            raise AssertionError(dict(tag=tag,edges=list(self.g.edges),a=a,b=b,marks=marks,
                D=self.D,L=self.L,positions=self.pos,blocks=[(v['p'],v['q'],v['l'],v['r']) for v in self.blocks]))
        return len(self.g)

    def rotate(self,x,z):
        l,r,i=self.carrier(x)
        lz=(l-self.pos[z])%self.C
        if i is None:
            return lz,lz,lz,i
        return lz,lz+r-l,lz+self.pos[x]-l,i

    def junction_case(self,a,b):
        # Third landmark z may be an old junction or any ear vertex.
        zlist=list(self.junc)
        self.rng.shuffle(zlist)
        for z in zlist:
            A,B=self.rotate(a,z),self.rotate(b,z)
            aa,bb=a,b
            if A[2]>B[2]:
                A,B=B,A
                aa,bb=b,a
            l,r,t,i=A
            p,q,w,j=B
            if not (0<t<w<self.C and w-t<=self.K and r<=self.K<=p and q<=self.C and (i is None or i!=j)):
                continue
            adj=r==p
            if adj and ((i is not None and r-l>=self.K) or (j is not None and q-p>=self.K)):
                continue
            # Use outward port by default. In the adjacent case, a pure inward
            # coordinate on at least one carrier is required if both are blocks.
            ai=(i is not None and l>0 and w-l<=self.K)
            bi=(j is not None and q<self.C and q-t<=self.K)
            if adj and i is not None and j is not None and not (ai or bi):
                continue
            aside='q' if adj and ai else 'p'
            bside='p' if adj and bi else 'q'
            # If exterior anchor coincides with inward port in virtual position,
            # the inward omission is required for the short-arc equality.
            if i is not None and r==w:
                if not ai: continue
                aside='q'
            if j is not None and p==t:
                if not bi: continue
                bside='p'
            marks={z}|self.gate_mark(aa,i,aside)|self.gate_mark(bb,j,bside)|self.all_other({i,j})
            self.verify(marks,a,b,'junction')
            return 'junction_adjacent' if adj else 'junction_separated'
        return None

    def central(self,x):
        l,r,i=self.carrier(x)
        return 2*self.D-self.K<=l<=r<=self.K

    def at_ear(self,m):
        return self.ear[self.K+m]

    def central_old_old(self,a,b):
        if not (self.central(a) and self.central(b)):
            return None
        l,r,i=self.carrier(a)
        p,q,j=self.carrier(b)
        if i is not None and i==j:
            S=self.local(i,(a,b))
            R=S|self.all_other({i})
            sm=min(self.pos[s]-l for s in S)
            sp=max(self.pos[s]-l for s in S)
            ilo=min(self.pos[s]-l for s in R)
            ihi=max(self.pos[s]-l for s in R)
            jlo,jhi=r-l-sp,r-l-sm
            if ihi<jlo:
                m0=sp
            elif ilo>jhi:
                m0=sm
            else:
                m0=self.rng.randint(max(ilo,jlo),min(ihi,jhi))
            choices=[m for m in range(0,r-l+1) if (self.K+l+m)%2==0]
            m=min(choices,key=lambda x:abs(x-m0))
            assert abs(m-m0)<=1
            z=self.at_ear(l+m)
            self.verify(R|{z},a,b,'central_same')
            return 'central_same'
        if r>p:
            a,b=b,a
            l,r,i,p,q,j=p,q,j,l,r,i
        assert r<=p
        choices=[m for m in range(r,p+1) if (self.K+m)%2==0]
        m=self.rng.choice(choices) if choices else (r+1 if j is not None else r-1)
        z=self.at_ear(m)
        marks={z}|self.gate_mark(a,i,'q')|self.gate_mark(b,j,'p')|self.all_other({i,j})
        self.verify(marks,a,b,'central_distinct')
        return 'central_distinct_rounded' if not choices else 'central_distinct'

    def one_internal(self,a,b):
        if not self.central(a):
            return None
        l,r,i=self.carrier(a)
        m=self.pos[b]-self.K
        if i is not None and l<=m<=r:
            A=self.blocks[i]
            t=self.pos[a]
            port=A['p'] if t>m else A['q']
            if t==m:
                port=A['p'] if l!=m else A['q']
            S=self.local(i,(a,port))|self.all_other({i})|{b}
            self.verify(S,a,b,'central_one_inside')
            return 'central_one_inside'
        js=[z for z in self.junc if z!=a and z not in self.ear.values() and self.central(z) and (
            (r<=m<=self.pos[z]) or (self.pos[z]<=m<=l))]
        if not js:
            return None
        z=self.rng.choice(js)
        side='q' if r<=m<=self.pos[z] else 'p'
        S={z,b}|self.gate_mark(a,i,side)|self.all_other({i})
        self.verify(S,a,b,'central_one_outside')
        return 'central_one_outside'

    def two_internal(self,a,b):
        m1,m2=sorted((self.pos[a]-self.K,self.pos[b]-self.K))
        js=[z for z in self.junc if m1<=self.pos[z]<=m2]
        if js:
            S={a,b,self.rng.choice(js)}|self.all_other(set())
            self.verify(S,a,b,'two_internal_junction')
            return 'two_internal_junction'
        is_=[i for i,B in enumerate(self.blocks) if B['l']<m1<m2<B['r']]
        assert len(is_)==1
        i=is_[0]
        A=self.blocks[i]
        l,r=A['l'],A['r']
        if not 2*self.D-self.K<=l<=r<=self.K:
            return None
        d=(r-l)//2
        C=self.C//2
        eps=C%2
        L0=d+eps
        t=(C-d-L0)//2
        assert t>=1
        k1=(m1-l+eps)//2
        k2=(m2-l+eps)//2
        assert 0<k1<k2<L0 and (m1-l+eps)%2==0 and (m2-l+eps)%2==0
        g=A['g'].copy()
        path=[A['q']]+list(range(len(self.g),len(self.g)+L0-1))+[A['p']]
        g.add_edges_from(zip(path,path[1:]))
        S0=select_drs(g,distances(g),(path[k1],path[k2]),A['c']+3,self.rng)
        if S0&set(A['g']):
            S=set(S0)&set(A['g'])
            for k,v in enumerate(path[1:-1],start=1):
                if v in S0:
                    S.add(self.at_ear(l+2*k-eps))
        else:
            S={A['p'],A['q'],a,b}
        S |= self.all_other({i})
        self.verify(S,a,b,'two_internal_stretch')
        return 'two_internal_stretch'


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--seed',type=int,default=128)
    p.add_argument('--graphs',type=int,default=5000)
    p.add_argument('--pairs',type=int,default=12)
    args=p.parse_args()
    rng=random.Random(args.seed)
    atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7 and nx.is_biconnected(g) and g.number_of_edges()-len(g)+1<=5]
    bridge=nx.path_graph(2)
    count=Counter()
    vertex_checks=0
    for _ in range(args.graphs):
        blocks=[rng.choice(atlas) for _ in range(rng.randint(2,5))]
        for i in range(len(blocks)-1,0,-1):
            if rng.random()<0.45:
                blocks[i:i]=[bridge]*rng.randint(1,3)
        N=Necklace(blocks,rng)
        if any(B['r']-B['l']>N.K for B in N.blocks):
            count['long_block_skipped']+=1
            continue
        count['short_necklaces']+=1
        old=[v for v in N.g if N.pos[v]<=2*N.D]
        internal=[v for v in N.ear.values() if v not in old]
        for _ in range(args.pairs):
            a,b=rng.sample(list(N.g),2)
            tag=N.junction_case(a,b)
            if tag:
                count[tag]+=1
                vertex_checks+=len(N.g)
            mode=rng.randrange(3)
            if mode==0:
                a,b=rng.sample(old,2)
                tag=N.central_old_old(a,b)
            elif mode==1 and internal:
                a,b=rng.choice(old),rng.choice(internal)
                tag=N.one_internal(a,b)
            elif mode==2 and len(internal)>=2:
                a,b=rng.sample(internal,2)
                tag=N.two_internal(a,b)
            else:
                tag=None
            if tag:
                count[tag]+=1
                vertex_checks+=len(N.g)
    print(dict(sorted(count.items())))
    print('vertex codes checked:',vertex_checks)

if __name__=='__main__':
    main()
