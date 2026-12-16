#!/usr/bin/env python3
"""Verify symbolic block trees/matchings and construct full paired trees exactly."""
from verify_nonprimitive_cosets_agent9 import prime64, carryless, mul, power
from itertools import combinations
from math import gcd, lcm, prod
from functools import lru_cache
from pathlib import Path
import json, sys, base64, gzip, hashlib


def add(a,b):
    return tuple(x^y for x,y in zip(a,b))


class Field:
    def __init__(self,n,record):
        d,p,m,primes,g=record
        self.d=d; self.p=p=int(p,16); self.m=m=int(m,16); self.g=g=int(g,16); self.q=q=1<<d
        assert p.bit_length()==d+1 and p&1 and d>=2 and 0<g<q
        assert len({r for r,e in primes})==len(primes)
        assert all(prime64(r) and e>0 for r,e in primes)
        assert prod(r**e for r,e in primes)==q-1 and m>0 and (q-1)%m==0
        assert power(g,q-1,p)==1 and all(power(g,(q-1)//r,p)!=1 for r,e in primes)
        assert power(2,m,p)==1 and all(power(2,m//r,p)!=1 for r,e in primes if m%r==0)
        self.J=power(2,(1-n)%m,p);self.C=power(2,(-n)%m,p)
        assert self.C==self.J^1 and self.C not in (0,1)
    def label_tables(self,D):
        self.D=D;self.k=(self.q-1)//self.m
        self.cosets={self.power(self.g,self.m*i):i for i in range(self.k)}
        self.phase={self.power(2,self.m//D*i):i for i in range(D)}
        assert len(self.cosets)==self.k and len(self.phase)==D
        self.refinv=[self.power(self.g,(-i*(self.m//D))%(self.q-1)) for i in range(self.k)]
        self.label=lru_cache(None)(self.label)
    def power(self,x,e):return power(x,e,self.p)
    def mul(self,x,y):return mul(x,y,self.p)
    def label(self,x):
        if not x:return (-1,0)
        c=self.cosets[self.power(x,self.m)]
        phase=self.phase[self.mul(self.power(x,self.m//self.D),self.refinv[c])] if self.D>1 else 0
        return c,phase


class Block:
    def __init__(self,n,recs):
        self.n=n;self.fields=[Field(n,r) for r in recs];self.M=lcm(*(f.m for f in self.fields))
        self.degree=sum(f.d for f in self.fields)
        self.zero=(0,)*len(self.fields);self.one=(1,)*len(self.fields)
        self.J=tuple(f.J for f in self.fields);self.C=tuple(f.C for f in self.fields)
        self.shifts=(self.zero,self.one,self.J,self.C)
        self.gcds=[(i,j,gcd(f.m,g.m)) for i,f in enumerate(self.fields) for j,g in enumerate(self.fields[:i])]
        for i,f in enumerate(self.fields):f.label_tables(lcm(*(gcd(f.m,g.m) for j,g in enumerate(self.fields) if i!=j)))
        self.c=sum(prod(f.q-1 for f in S)//lcm(*(f.m for f in S)) for j in range(1,len(self.fields)+1) for S in combinations(self.fields,j))
        self.root=self.label(self.one);self.z=self.label(self.zero)
        self.label=lru_cache(None)(self.label)
    def label(self,x):
        ls=[f.label(a) for f,a in zip(self.fields,x)]
        return tuple(c for c,e in ls)+tuple((ls[i][1]-ls[j][1])%d if ls[i][0]>=0 and ls[j][0]>=0 else -1 for i,j,d in self.gcds)
    def quartet(self,x):return [add(x,s) for s in self.shifts]
    def scale(self,x,y):return tuple(f.mul(a,b) for f,a,b in zip(self.fields,x,y))
    def wrap(self):return {self.zero}|{tuple(f.power(2,(-i)%f.m) for f in self.fields) for i in range(self.n)}
    def unpack(self,s):
        w=(self.degree+3)//4;assert len(s)%w==0
        ans=[]
        for pos in range(0,len(s),w):
            v=int(s[pos:pos+w],16);x=[]
            for f in self.fields:x.append(v&(f.q-1));v>>=f.d
            assert not v;ans.append(tuple(x))
        return ans


class Product:
    def __init__(self,B,C):
        assert B.n==C.n and gcd(B.M,C.M)==1
        self.B=B;self.K=C;self.n=B.n;self.fields=B.fields+C.fields;self.M=B.M*C.M
        self.sizeB=len(B.fields);self.c=(B.c+1)*(C.c+1)-1
        self.shifts=tuple(a+b for a,b in zip(B.shifts,C.shifts));self.zero,self.one,self.J,self.C=self.shifts
        self.root=self.label(self.one);self.z=self.label(self.zero)
        self.label=lru_cache(None)(self.label)
    def label(self,x):return self.B.label(x[:self.sizeB]),self.K.label(x[self.sizeB:])
    def quartet(self,x):return [add(x,s) for s in self.shifts]
    def wrap(self):return {self.zero}|{tuple(f.power(2,(-i)%f.m) for f in self.fields) for i in range(self.n)}


def tree_orient(B,pairs,protected):
    """Verify exact spanning tree and return two child slot indices per pair."""
    assert len(pairs)*2==B.c-1
    bad=B.wrap() if protected else {B.zero}
    G={B.root:[]};labs=[]
    for x in pairs:
        Q=B.quartet(x)
        assert not any(y in bad for y in Q)
        lab=tuple(map(B.label,Q));assert B.z not in lab
        for i,j in ((0,1),(2,3)):
            a,b=lab[i],lab[j];assert a!=b
            G.setdefault(a,[]).append(b);G.setdefault(b,[]).append(a)
        labs.append(lab)
    assert len(G)==B.c
    parent={B.root:None};queue=[B.root]
    for a in queue:
        for b in G[a]:
            if b not in parent:parent[b]=a;queue.append(b)
    assert len(parent)==B.c
    out=[]
    for a,b,c,d in labs:
        assert parent[a]==b or parent[b]==a
        assert parent[c]==d or parent[d]==c
        out.append((0 if parent[a]==b else 1,2 if parent[c]==d else 3))
    return out


def matching(B,states):
    m={}
    for x in states:
        y=add(x,B.one);a,b=B.label(x),B.label(y)
        assert a!=b and a not in m and b not in m
        m[a]=x;m[b]=y
    assert len(m)==B.c+1 and B.z in m and B.root in m
    return m


def lift(B,treeB,K,treeK,matchK):
    """Explicit realization of the block theorem, including protected wrap."""
    assert B.M>B.n
    ob=tree_orient(B,treeB,True);ok=tree_orient(K,treeK,False)
    Q=Product(B,K);tree=[]
    for x,(i,j) in zip(treeK,ok):
        tree.append(B.shifts[i]+x);tree.append(B.shifts[j]+x)
    tree.append(B.J+K.zero)
    for x,(i,j) in zip(treeB,ob):
        delta=K.shifts[i^j]
        assert i^j in (2,3)
        for y in matchK.values():
            z=add(K.scale(delta,y),K.shifts[i]);tree.append(x+z)
    tree_orient(Q,tree,True)
    return Q,tree


def check(entry):
    n,h,records=entry;assert 0<=h<len(records) and len(records)>1
    blocks=[Block(n,r[0]) for r in records]
    assert all(gcd(a.M,b.M)==1 for i,a in enumerate(blocks) for b in blocks[:i])
    p=1
    for B in blocks:
        for f in B.fields:p=carryless(p,f.p)
    assert p==(1<<n)^3 and blocks[h].M>n
    trees=[B.unpack(r[1]) for B,r in zip(blocks,records)]
    matches=[matching(B,B.unpack(r[2])) for B,r in zip(blocks,records)]
    for i,B in enumerate(blocks):tree_orient(B,trees[i],i==h)
    B,tree=blocks[h],trees[h]
    for i,K in enumerate(blocks):
        if i!=h:B,tree=lift(B,tree,K,trees[i],matches[i])
    assert len(tree)*2==B.c-1
    return n,[x.c for x in blocks],len(tree),sum(map(len,trees))


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions must be enabled')
    fn=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('coprime_block_certificate_agent9.json.gz.b64')
    raw=gzip.decompress(base64.b64decode(fn.read_text()))
    assert hashlib.sha256(raw).hexdigest()=='80024ace6da647260d84aae3d821e812d31f409a251bbbb2ef8a96992cc3d4f6'
    entries=json.loads(raw);seen=set();pairs=0;local=0
    for e in entries:
        n,counts,t,l=check(e);assert n not in seen;seen.add(n);pairs+=t;local+=l
        print(n,counts,t,l,flush=True)
    print('PASS:',len(seen),'orders,',local,'local pairs,',pairs,'explicit global lifted pairs')
