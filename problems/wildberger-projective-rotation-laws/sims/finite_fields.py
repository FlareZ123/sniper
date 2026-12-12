#!/usr/bin/env python3
"""Independent exhaustive parameter census for Wildberger Problem 81.
Prime powers through 49; arithmetic uses polynomial quotient fields.
The universal proof is in finite-fields-agent25.md, not the census.
"""
from collections import Counter, defaultdict
from itertools import product

class Field:
    def __init__(self,p,f=None):
        self.p=p;self.f=tuple(f or (0,1)); self.d=len(self.f)-1; self.q=q=p**self.d
        def digits(x):
            a=[]
            for i in range(self.d):a.append(x%p);x//=p
            return a
        self.ds=[digits(x) for x in range(q)]
        def enc(a):return sum((z%p)*p**i for i,z in enumerate(a))
        self.add=[[enc([x+y for x,y in zip(a,b)]) for b in self.ds] for a in self.ds]
        self.neg=[enc([-z for z in a]) for a in self.ds]
        def mul(a,b):
            c=[0]*(2*self.d-1)
            for i,x in enumerate(a):
                for j,y in enumerate(b):c[i+j]+=x*y
            for i in range(len(c)-1,self.d-1,-1):
                x=c[i]%p
                for j,z in enumerate(self.f[:-1]):c[i-self.d+j]-=x*z
            return enc(c[:self.d])
        self.mul=[[mul(a,b) for b in self.ds] for a in self.ds]
        self.inv=[0]+[self.mul[x].index(1) for x in range(1,q)]
        self.sq=[self.mul[x][x] for x in range(q)]
        squares=set(self.sq)
        self.eta=[0]+[1 if x in squares else -1 for x in range(1,q)]
    def plus(self,*a):
        s=0
        for x in a:s=self.add[s][x]
        return s
    def div(self,x,y):return self.mul[x][self.inv[y]]
    def sub(self,x,y):return self.add[x][self.neg[y]]
    def Q(self,v):return self.plus(*(self.sq[z] for z in v))
    def normline(self,v):
        j=next(z for z in v if z)
        return tuple(self.div(z,j) for z in v)

def reps(q,n):
    for i in range(n):
        for tail in product(range(q),repeat=n-i-1):yield (0,)*i+(1,)+tail

def check(F):
    q=F.q;eta=F.eta;sgn=eta[F.neg[1]]
    acount=Counter(eta[F.Q(v)] for v in reps(q,3))
    assert acount=={0:q+1,1:q*(q+sgn)//2,-1:q*(q-sgn)//2}
    joint=Counter();axes=defaultdict(Counter);n=0
    for x,*v in reps(q,4):
        Q=F.Q(v);N=F.add[F.sq[x]][Q]
        if not N:continue
        n+=1;h=F.div(Q,N);chi=eta[N]
        if not any(v):
            assert (h,chi)==(0,1);typ='identity'
        else:
            a=eta[Q]
            axis=F.normline(v)
            axes[axis][h,chi]+=1
            typ='parabolic' if not Q else ('split' if sgn*a==1 else 'nonsplit')
        joint[h,chi,typ]+=1
    assert n==q*(q*q-1)
    expected=Counter({(0,1,'identity'):1,(0,1,'parabolic'):q*q-1})
    for h in range(2,q):
        z=F.sub(1,h);e=sgn*eta[h]*eta[z]
        expected[h,eta[z],'split' if e==1 else 'nonsplit']=q*(q+e)
    for a in (-1,1):expected[1,a,'split' if sgn*a==1 else 'nonsplit']=q*(q+sgn*a)//2
    assert expected==joint,(q,expected-joint,joint-expected)
    assert set(axes)==set(reps(q,3))
    for axis,got in axes.items():
        a=eta[F.Q(axis)]
        if not a:want=Counter({(0,1):q-1})
        else:
            want=Counter({(1,a):1})
            for h in range(2,q):
                z=F.sub(1,h)
                if eta[h]*eta[z]==a:want[h,eta[z]]=2
            for b in (-1,1):
                assert sum(h not in (0,1) and chi==b for h,chi in want)==(q-2-a*b-b-a*sgn)//4
            assert 1+sum(want.values())==q-sgn*a
        assert got==want,(q,axis,got,want)
    print(f'q={q}: PASS {n} rotations, {len(axes)} axes, {len(joint)} joint bins')

if __name__=='__main__':
    for p in (3,5,7,11,13,17,19,23,29,31):check(Field(p))
    for p,f in ((3,(1,0,1)),(5,(2,0,1)),(3,(1,2,0,1)),(7,(1,0,1))):check(Field(p,f))
