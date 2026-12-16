#!/usr/bin/env python3
"""Exact prime-field projective construction and white-plane affine transfer."""
from itertools import product, combinations
import argparse

class Geometry:
    def __init__(self,q):
        assert q>=5 and q%2 and all(q%d for d in range(2,int(q**.5)+1))
        self.q=q
        self.nonsquare=next(d for d in range(2,q) if pow(d,(q-1)//2,q)==q-1)
        self.pts=[(0,)*i+(1,)+z for i in range(4) for z in product(range(q),repeat=3-i)]
        self.pid={p:i for i,p in enumerate(self.pts)}
        self.n=len(self.pts)
    def norm(self,v):
        d=next(x for x in v if x); z=pow(d,-1,self.q)
        return tuple(x*z%self.q for x in v)
    def line(self,a,b):
        p=self.q
        return frozenset([self.pid[self.norm(tuple((x+t*y)%p for x,y in zip(a,b)))] for t in range(p)]+[self.pid[self.norm(b)]])
    def mult(self,a,b):
        p=self.q
        return ((a[0]*b[0]+self.nonsquare*a[1]*b[1])%p,(a[0]*b[1]+a[1]*b[0])%p)
    def graph(self,a):
        return self.line((1,0)+a,(0,1)+self.mult(a,(0,1)))
    def opposite(self,x,beta):
        return self.line(x+(0,0),(0,0)+self.mult(x,beta))
    def construct(self):
        p=self.q;one=(1,0);beta=(0,1)
        S=[self.graph(a) for a in product(range(p),repeat=2) if a[1] and a[0]]
        S += [self.opposite((1,t),one) for t in range(1,p)]
        S += [self.opposite(one,beta),self.opposite(beta,beta)]
        assert len(S)==p*p-p+2
        return S
    def lines(self):
        p=self.q
        for i,j in combinations(range(4),2):
            idx=[(0,k) for k in range(i+1,4) if k!=j]+[(1,k) for k in range(j+1,4)]
            for z in product(range(p),repeat=len(idx)):
                a=[0]*4;b=[0]*4;a[i]=1;b[j]=1
                for (r,k),v in zip(idx,z): (a,b)[r][k]=v
                yield frozenset([self.pid[tuple((x+t*y)%p for x,y in zip(a,b))] for t in range(p)]+[self.pid[tuple(b)]])
    def plane(self,normal):
        return frozenset(i for i,v in enumerate(self.pts) if sum(a*b for a,b in zip(normal,v))%self.q==0)
    def owner(self,S):
        d=[-1]*self.n
        for i,L in enumerate(S):
            assert len(L)==self.q+1
            for x in L:
                assert d[x]==-1
                d[x]=i
        return d
    def rich_planes(self,S):
        q=self.q;bases=[tuple(self.pts[x] for x in list(L)[:2]) for L in S]
        for normal in self.pts:
            if any(all(sum(a*b for a,b in zip(normal,x))%q==0 for x in B) for B in bases): continue
            yield normal,self.plane(normal)
    def verify_affine(self,lines,H,all_lines):
        q=self.q;U=set()
        for L in lines:
            assert len(L)==q and not U.intersection(L) and not H.intersection(L)
            U.update(L)
        holes=set(range(self.n))-H-U
        assert len(holes)>0 and len(holes)%q==0
        for L in all_lines:
            if len(L&H)==1: assert not (L-H)<=holes
        return holes

def run(q):
    g=Geometry(q); S=g.construct(); own=g.owner(S)
    holes={i for i,j in enumerate(own) if j<0}; d=q-1
    assert len(holes)==d*(q+1)
    all_lines=list(g.lines())
    assert len(all_lines)==(q*q+1)*(q*q+q+1)
    assert all(not L<=holes for L in all_lines)
    assert max(len(L&holes) for L in all_lines)==d
    rich=list(g.rich_planes(S));assert len(rich)==d*(q+1)
    normal,H=rich[0]; A=[L-H for L in S]
    h=g.verify_affine(A,H,all_lines);assert len(h)==q*(q-2)
    directions={next(iter(L&H)) for L in S};assert len(directions)==len(S)
    assert len(directions)>q+1
    print(f'PASS q={q}: projective size={len(S)}, holes={len(holes)}, white planes={len(rich)}, all {len(all_lines)} projective lines checked, affine holes={len(h)}')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('q',type=int,nargs='*',default=[5,7,11,13]);a=ap.parse_args()
    for q in a.q:run(q)
