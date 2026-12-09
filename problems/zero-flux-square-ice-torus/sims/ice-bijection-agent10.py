#!/usr/bin/env python3
"""Constructive square-ice / proper 3-coloring bijection, even rectangular tori.
Uses two sign-reversing involutions on decorated smoothings. No global rank
comparison between orientations and colorings. Rank/unrank only binary words
with a specified residue, by suffix DP. This is a finite algorithm, not a
claim of polynomial bound on the alternating-path length.
"""
from functools import lru_cache
import argparse, random

@lru_cache(maxsize=16384)
def suffix(coeff):
    """Bit 0 contributes +c, bit 1 contributes -c modulo 3."""
    out=[(1,0,0)]
    for c in reversed(coeff):
        a=out[-1]
        out.append(tuple(a[(r-c)%3]+a[(r+c)%3] for r in range(3)))
    return tuple(reversed(out))

def residue(coeff,bits):
    return sum(c if not b else -c for c,b in zip(coeff,bits))%3

def rank(coeff,bits,r):
    assert residue(coeff,bits)==r
    counts=suffix(coeff); ans=0
    for i,(c,b) in enumerate(zip(coeff,bits)):
        if b: ans+=counts[i+1][(r-c)%3]
        r=(r+c if b else r-c)%3
    assert r==0
    return ans

def unrank(coeff,r,j):
    counts=suffix(coeff); assert 0<=j<counts[0][r]
    bits=[]
    for i,c in enumerate(coeff):
        n=counts[i+1][(r-c)%3]
        b=int(j>=n); bits.append(b)
        if b:j-=n
        r=(r+c if b else r-c)%3
    assert r==j==0
    return tuple(bits)

def opposite(r,j,major,spare):
    """Pair opposite classes by rank, with first spare majority ranks fixed."""
    if r==major:
        if j<spare:return None
        return 1-r,j-spare
    return 1-r,j+spare

class Torus:
    # Ports N,E,S,W clockwise. A=N-E,S-W; B=N-W,S-E.
    pair=((1,0,3,2),(3,2,1,0))
    dx=(0,1,0,-1);dy=(1,0,-1,0)
    def __init__(self,w,h):
        assert min(w,h)>=4 and not w%2 and not h%2
        self.w,self.h,self.n=w,h,w*h
        self.nbr=[];self.edge=[]
        for v in range(self.n):
            x,y=v%w,v//w
            n=tuple(((x+a)%w)+w*((y+b)%h) for a,b in zip(self.dx,self.dy))
            self.nbr.append(n)
            self.edge.append((2*v+1,2*v,2*n[2]+1,2*n[3]))
    def incoming(self,a,v,d):
        return ((a>>self.edge[v][d])&1) ^ int(d<2)
    def flux(self,a):
        w,h=self.w,self.h
        fx=2*sum((a>>(2*(w-1+w*y)))&1 for y in range(h))-h
        fy=2*sum((a>>(2*(x+w*(h-1))+1))&1 for x in range(w))-w
        return fx,fy
    def zero(self,a):return all(f%3==0 for f in self.flux(a))
    @lru_cache(maxsize=65536)
    def arrow_data(self,a):
        forced=0;cv=[];coeff=[]
        for v in range(self.n):
            ins=tuple(self.incoming(a,v,d) for d in range(4))
            assert sum(ins)==2
            if ins[0]==ins[2]:
                cv.append(v)
                coeff.append(2 if ins[0] else 1)
            else:
                if ins[0]==ins[1]:forced|=1<<v
                else: assert ins[0]!=ins[1] and ins[2]!=ins[3]
        assert len(cv)%2==0
        return forced,tuple(cv),tuple(coeff)
    def arrow_smoothing(self,a,r,j):
        forced,cv,c=self.arrow_data(a)
        return forced|sum(b<<v for b,v in zip(unrank(c,r,j),cv))
    @lru_cache(maxsize=65536)
    def loops(self,p):
        """Return canonical contractible/essential (mask,positive bits) loops."""
        seen=0; C=[];K=[]
        for e in range(2*self.n):
            if seen>>e&1:continue
            v=e//2; d=0 if e%2 else 1
            first=(v,d);mask=pos=turn=x=y=0
            while True:
                ed=self.edge[v][d]
                assert not (seen>>ed&1)
                seen|=1<<ed;mask|=1<<ed
                if d<2:pos|=1<<ed
                x+=self.dx[d];y+=self.dy[d]
                v=self.nbr[v][d]
                nd=self.pair[(p>>v)&1][(d+2)%4]
                q=(nd-d)%4;assert q in (1,3)
                turn+=1 if q==3 else -1
                d=nd
                if (v,d)==first:break
            assert x%self.w==0 and y%self.h==0
            if x==y==0:
                assert abs(turn)==4
                if turn<0:pos^=mask
                C.append((mask,pos))
            else:
                from math import gcd
                assert turn==0 and gcd(abs(x//self.w),abs(y//self.h))==1
                if x<0 or (x==0 and y<0):pos^=mask;x=-x;y=-y
                if K:assert (x,y)==hom
                else:hom=(x,y)
                K.append((mask,pos))
        assert seen==(1<<(2*self.n))-1
        return tuple(C),tuple(K)
    @staticmethod
    def word(loops,a):
        out=[]
        for mask,pos in loops:
            x=a&mask
            if x==pos:out.append(0)
            else:assert x==mask^pos;out.append(1)
        return tuple(out)
    @staticmethod
    def arrows(loops,bits):
        a=0
        for (mask,pos),b in zip(loops,bits):a|=mask^pos if b else pos
        return a
    def object_sign(self,obj):
        p,a,t=obj;C,K=self.loops(p)
        cr=residue((1,)*len(C),self.word(C,a));kr=residue((1,)*len(K),self.word(K,a))
        assert cr!=2 and (kr==0)==self.zero(a)
        assert 1<=t<=(2 if kr==0 else 1)
        return (1 if cr==0 else -1)*(1 if kr==0 else -1)
    def A(self,obj):
        p,a,t=obj;forced,cv,c=self.arrow_data(a)
        bits=tuple((p>>v)&1 for v in cv);r=residue(c,bits)
        assert r in (0,1) and p==forced|sum(b<<v for b,v in zip(bits,cv))
        counts=suffix(c)[0];assert counts[0]-counts[1]==1
        q=opposite(r,rank(c,bits,r),0,1)
        if q is None:return obj
        return self.arrow_smoothing(a,*q),a,t
    @staticmethod
    def essential_rank(k,bits,t):
        c=(1,)*k;r=residue(c,bits);counts=suffix(c)[0]
        if r==0:return 0,2*rank(c,bits,r)+t-1
        assert t==1
        return 1,rank(c,bits,r)+(counts[1] if r==2 else 0)
    @staticmethod
    def essential_unrank(k,s,j):
        c=(1,)*k;counts=suffix(c)[0]
        if s==0:return unrank(c,0,j//2),j%2+1
        return (unrank(c,1,j),1) if j<counts[1] else (unrank(c,2,j-counts[1]),1)
    def B(self,obj):
        p,a,t=obj;C,K=self.loops(p);c=(1,)*len(C)
        cb=self.word(C,a);kb=self.word(K,a);r=residue(c,cb)
        major=len(C)%2;counts=suffix(c)[0]
        assert r in (0,1) and counts[major]-counts[1-major]==1
        q=opposite(r,rank(c,cb,r),major,1)
        if q is not None:
            return p,self.arrows(C,unrank(c,*q))|self.arrows(K,kb),t
        s,j=self.essential_rank(len(K),kb,t);major=len(K)%2
        q=opposite(s,j,major,2)
        if q is not None:
            bits,tag=self.essential_unrank(len(K),*q)
            return p,self.arrows(C,cb)|self.arrows(K,bits),tag
        # All residual objects have same sign for fixed p; flip fixed vertex.
        assert j in (0,1)
        pn=p^1;Cn,Kn=self.loops(pn)
        assert (len(C)+len(K)-len(Cn)-len(Kn))%2==1
        cn=unrank((1,)*len(Cn),len(Cn)%2,0)
        kn,tag=self.essential_unrank(len(Kn),len(Kn)%2,j)
        return pn,self.arrows(Cn,cn)|self.arrows(Kn,kn),tag
    def partner(self,a,t,check=False):
        """A-fixed positive <-> negative via alternating B/A path."""
        obj=(self.arrow_smoothing(a,0,0),a,t)
        assert self.A(obj)==obj
        sign=self.object_sign(obj);steps=0
        while True:
            nxt=self.B(obj);steps+=1
            if check:assert self.B(nxt)==obj and self.object_sign(nxt)==-self.object_sign(obj)
            nxt2=self.A(nxt)
            if nxt2==nxt:
                assert self.object_sign(nxt)==-sign
                return nxt[1],nxt[2],steps
            if check:assert self.A(nxt2)==nxt and self.object_sign(nxt2)==-self.object_sign(nxt)
            obj=nxt2
    def orientations(self):
        w,h=self.w,self.h;adj=[]
        for u in range(1<<w):
            row=[]
            for v in range(1<<w):
                if u.bit_count()!=v.bit_count():continue
                for s in (0,1):
                    l=s;hm=0
                    for x in range(w):
                        l+=(u>>x&1)-(v>>x&1)
                        if l not in (0,1):break
                        hm|=l<<x
                    else:
                        assert l==s
                        a=sum(((hm>>x&1)<<2*x)|((v>>x&1)<<(2*x+1)) for x in range(w))
                        row.append((v,a))
            adj.append(row)
        def rec(start,u,y,a):
            if y==h:
                if u==start:yield a
                return
            for v,b in adj[u]:
                if y==h-1 and v!=start:continue
                yield from rec(start,v,y+1,a|(b<<(2*w*y)))
        for start in range(1<<w):yield from rec(start,start,0,0)
    def coloring(self,a,t):
        """Integrate rotated arrow increments on dual faces; t is origin color."""
        assert self.zero(a) and 0<=t<3
        w,h=self.w,self.h
        def step(v,d):
            x,y=v%w,v//w
            if d==1:
                ed=2*((x+1)%w+w*y)+1;sgn=1
            elif d==3:ed=2*v+1;sgn=-1
            elif d==0:ed=2*(x+w*((y+1)%h));sgn=-1
            else:ed=2*v;sgn=1
            return sgn*(2*(a>>ed&1)-1)
        col=[None]*self.n;col[0]=t;q=[0]
        for v in q:
            for d,z in enumerate(self.nbr[v]):
                val=(col[v]+step(v,d))%3
                if col[z] is None:col[z]=val;q.append(z)
                else:assert col[z]==val
        assert all(col[v]!=col[z] for v in range(self.n) for z in self.nbr[v])
        return tuple(col)
    def image(self,a,check=False):
        if self.zero(a):return self.coloring(a,0),0
        b,t,steps=self.partner(a,1,check)
        assert self.zero(b)
        return self.coloring(b,t),steps

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('w',type=int,nargs='?',default=4);ap.add_argument('h',type=int,nargs='?',default=4);ap.add_argument('--sample',type=int,default=0)
    args=ap.parse_args();T=Torus(args.w,args.h)
    all_a=list(T.orientations());assert len(set(all_a))==len(all_a)
    z=sum(T.zero(a) for a in all_a);assert 3*z==len(all_a)
    use=all_a if not args.sample else random.Random(10).sample(all_a,args.sample)
    images=set();maxsteps=totalsteps=0
    for a in use:
        col,n=T.image(a,True);assert col not in images;images.add(col)
        if n:
            b,t,_=T.partner(a,1)
            aa,tt,nn=T.partner(b,t)
            assert aa==a and tt==1 and nn==n
        maxsteps=max(maxsteps,n);totalsteps+=n
    print('size',args.w,args.h,'ice',len(all_a),'mod3zero',z,'tested',len(use),'distinct_images',len(images),'max_B_steps',maxsteps,'total_B_steps',totalsteps)
