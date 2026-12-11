#!/usr/bin/env python3
"""Exact finite Laurent-polynomial pivots for all-order rectangle determinants.
No field-size-q dense matrix and no probabilistic or numerical rank test.
"""
from functools import lru_cache

@lru_cache(None)
def mul(a,b):
    if a>b: return mul(b,a)
    if a==0: return 0
    if a==1: return b
    d=1
    while 1<<d<=b: d*=2
    h=d//2; q=1<<h
    a0,a1=a%q,a//q; b0,b1=b%q,b//q
    z=mul(a1,b1)
    return (mul(a0,b0)^mul(q//2,z)) ^ ((mul(a0,b1)^mul(a1,b0)^z)*q)

def val(x,h):
    return h if not x else (x&-x).bit_length()-1

class Ring:
    # Laurent polynomials in h commuting invertible variables modulo 2^h.
    def __init__(self,h):
        self.h=h; self.mask=(1<<h)-1; self.one={(0,)*h:1}
    def add(self,a,b,sign=1,mask=None):
        if mask is None: mask=self.mask
        out=a.copy()
        for x,y in b.items(): out[x]=(out.get(x,0)+sign*y)&mask
        return {x:y for x,y in out.items() if y}
    def mul(self,a,b,mask=None):
        if mask is None: mask=self.mask
        out={}
        for x,y in a.items():
            for z,w in b.items():
                p=tuple(i+j for i,j in zip(x,z))
                out[p]=(out.get(p,0)+y*w)&mask
        return {x:y for x,y in out.items() if y}
    def v(self,a):
        return min((val(x,self.h) for x in a.values()),default=self.h)
    def div2(self,a,v):
        assert all(y%(1<<v)==0 for y in a.values())
        return {x:y>>v for x,y in a.items() if y>>v}
    def inv(self,a,k):
        mask=(1<<k)-1
        odd=[x for x,y in a.items() if y&1]
        if len(odd)!=1: return None
        p=odd[0]; c=pow(a[p],-1,1<<k)
        mon={tuple(-i for i in p):c}
        b=self.mul(a,mon,mask); z=self.add(self.one,b,-1,mask)
        s=self.one; u=self.one
        for _ in range(1,k):
            u=self.mul(u,z,mask); s=self.add(s,u,1,mask)
        out=self.mul(mon,s,mask)
        assert self.mul(a,out,mask)==self.one
        return out

def solve(b):
    h=1
    while 1<<h<b: h*=2
    R=Ring(h); r=b-1; c=1<<(h-1); M=[]
    for x in range(1,b):
        row=[]
        for y in range(1,b):
            z=mul(c,mul(x,y))
            row.append({tuple(int(i==j) for i in range(h)):1<<j
                        for j in range(h) if z>>j&1})
        M.append(row)
    hist=[]
    for k in range(r):
        v=min(R.v(M[i][j]) for i in range(k,r) for j in range(k,r))
        if v==h: return h,hist,'precision'
        pick=None
        for i in range(k,r):
            for j in range(k,r):
                if R.v(M[i][j])==v:
                    inv=R.inv(R.div2(M[i][j],v),h-v)
                    if inv is not None: pick=i,j,inv; break
            if pick: break
        if not pick: return h,hist,'nonmonomial'
        i,j,inv=pick; M[k],M[i]=M[i],M[k]
        for row in M: row[k],row[j]=row[j],row[k]
        mask=(1<<(h-v))-1
        for i in range(k+1,r):
            a=R.mul(R.div2(M[i][k],v),inv,mask)
            for j in range(k+1,r):
                M[i][j]=R.add(M[i][j],R.mul(a,M[k][j]),-1)
            M[i][k]={}
        hist.append(v)
    return h,hist,'ok'

# (minimum subfield bit count, sum of all pivot valuations).
EXPECTED={2:(1,0),3:(2,0),4:(2,1),5:(4,5),6:(4,6),7:(4,8),
          15:(4,14),16:(4,17),17:(8,74),18:(8,75),19:(8,77),
          20:(8,82),21:(8,87),22:(8,93),31:(8,148)}

if __name__=='__main__':
    for b,(H,V) in EXPECTED.items():
        h,hist,status=solve(b)
        assert status=='ok' and h==H and len(hist)==b-1
        assert sum(hist)==V and max(hist)<h
        print(b,h,V,hist,'PASS',flush=True)
