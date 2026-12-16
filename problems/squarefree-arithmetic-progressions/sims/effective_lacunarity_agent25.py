#!/usr/bin/env python3
"""Exact pointwise evaluator for the centered-block lacunarity construction.
The general algorithm can enumerate a circular base of any needed length.
For this finite diagnostic we use length 13 powers, with exact uniform tests.
"""
from functools import lru_cache
from math import gcd
from bisect import bisect_right
from itertools import product

A=range(3)
def squarefree(w):
    n=len(w)
    return all(w[i:i+h]!=w[i+h:i+2*h] for h in range(1,n//2+1) for i in range(n-2*h+1))
def shift(w,a): return tuple((v+a)%3 for v in w)
def image(base,word): return tuple(x for a in word for x in shift(base,a))
def uniform_ok(base):
    return all(squarefree(image(base,w)) for w in product(A,repeat=3) if squarefree(w))
H=tuple(map(int,'012021201210201021012102012021012102120102012102120210'))
assert len(H)==54 and uniform_ok(H) and uniform_ok(H[1::3])
GUIDE={l:tuple(map(int,'012102120210'+m+'021201210')) for l,m in zip(range(23,27),('12','201','2012','20121'))}
assert all(len(w)==l for l,w in GUIDE.items())

def find_base(M):
    def dfs(w):
        if len(w)==M:
            if uniform_ok(w): return w
            return None
        for a in A:
            v=w+(a,)
            if all(v[-2*d:-d]!=v[-d:] for d in range(1,len(v)//2+1)):
                res=dfs(v)
                if res is not None: return res
        return None
    res=dfs((0,)); assert res is not None
    return res
LEECH=find_base(13)
assert uniform_ok(LEECH)
@lru_cache(None)
def circular_base(M):
    if M==1:return (0,)
    if M%13==0:return image(LEECH,circular_base(M//13)) if M//13==1 or M//13>=13 else find_base(M)
    return find_base(M)

class Seed:
    P=54
    @lru_cache(None)
    def code(self,x): return (x+1)//54,H[(x+1)%54]
    def index(self,x): return self.code(x)[0]

class Stage:
    def __init__(self,old,q):
        self.old=old;self.P=q;self.M=(q-4*old.P)//(24*old.P)
        assert q>=1000*old.P and self.M>=23
        self.E=circular_base(self.M)
    @lru_cache(None)
    def j(self,n):return self.old.index(self.P*n)
    @lru_cache(None)
    def b(self,n):return (self.j(n-1)+self.j(n))//2+1
    def expand(self,lengths):return tuple(x for l,a in zip(lengths,self.E) for x in shift(GUIDE[l],a))
    @lru_cache(None)
    def block(self,n):
        b=self.b(n);e=self.b(n+1);j=self.j(n)-b;l=e-b
        r=l-24*self.M;assert 0<=r<=self.M and j>=100 and l-j>=105
        lengths=[25]*r+[24]*(self.M-r)
        baseline=self.expand(lengths)
        desired=-self.old.code(n*self.P)[1]%3
        d=next(i for i in range(4) if baseline[j+i]==desired)
        ends=[0]
        for k in lengths:ends.append(ends[-1]+k)
        B=bisect_right(ends,j)-1;C=bisect_right(ends,j+d)-1
        assert B>=d and C+d<self.M
        for i in range(B-d,B):lengths[i]-=1
        for i in range(C+1,C+d+1):lengths[i]+=1
        new=self.expand(lengths)
        assert len(new)==l and new[j]==desired
        return new
    @lru_cache(None)
    def code(self,x):
        k,c=self.old.code(x);n=x//self.P
        while k<self.b(n):n-=1
        while k>=self.b(n+1):n+=1
        assert abs(n*self.P-x)<=self.P
        return n,(c+self.block(n)[k-self.b(n)])%3
    def index(self,x):return self.code(x)[0]

class Evaluator:
    def __init__(self,steps):
        self.stages=[Seed()]; self.steps=iter(steps)
    def __call__(self,x):
        for stage in self.stages[1:]:
            i,c=stage.code(x)
            if i==0:return c
        while True:
            stage=Stage(self.stages[-1],next(self.steps));self.stages.append(stage)
            assert stage.code(0)==(0,0)
            i,c=stage.code(x)
            if i==0:return c

def main():
    ps=[3];P=54
    for _ in range(4):
        q=4066*P+1
        while any(gcd(q,p)>1 for p in ps):q+=1
        assert q//P==4066
        ps.append(q);P=q
    ev=Evaluator(ps[1:]);print('steps',ps,'base', ''.join(map(str,LEECH)))
    for origin in (0,-100,ps[1]//2-100,ps[1]-100,-ps[1]-100,ps[2]//2-100):
        w=tuple(ev(origin+i) for i in range(240));assert squarefree(w)
    for p in ps[:4]:
        for origin in (-10,0,20):
            w=tuple(ev((origin+i)*p) for i in range(40));assert squarefree(w)
    for stage in ev.stages[1:]:
        assert stage.code(0)==(0,0)
        for x in (-stage.P//3,0,stage.P//3):
            i,c=stage.code(x);assert i==0
            assert all(later.code(x)==(0,c) for later in ev.stages[ev.stages.index(stage)+1:])
    print('PASS: 6 ambient windows, 12 progression windows, stabilized centered codes;',len(ev.stages)-1,'stages')
if __name__=='__main__':main()
