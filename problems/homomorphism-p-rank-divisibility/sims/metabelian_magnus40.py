#!/usr/bin/env python3
"""Exact diagnostics for the metabelian class-p symmetric section.
All polynomial arithmetic is in (Z/p^j)[t,u]/(t,u)^p, with
no floating point and no inversion of p.  The unbounded theorem is analytic.
"""
from math import comb, factorial
from random import Random
from itertools import product

class Ring:
    def __init__(self, p, j):
        self.p, self.q = p, p**j
        self.one = {(0,0): 1}
        self.t, self.u = {(1,0): 1}, {(0,1): 1}
    def clean(self, x, cut=None):
        if cut is None: cut=self.p
        return {k:v%self.q for k,v in x.items() if sum(k)<cut and v%self.q}
    def add(self,*xs):
        ans={}
        for x in xs:
            for k,v in x.items(): ans[k]=ans.get(k,0)+v
        return self.clean(ans)
    def scale(self,x,a): return self.clean({k:v*a for k,v in x.items()})
    def sub(self,x,y): return self.add(x,self.scale(y,-1))
    def mul(self,*xs):
        ans=self.one
        for x in xs:
            out={}
            for (i,j),v in ans.items():
                for (k,l),w in x.items():
                    if i+j+k+l<self.p:
                        h=(i+k,j+l);out[h]=out.get(h,0)+v*w
            ans=self.clean(out)
        return ans
    def power(self,x,a):
        ans=self.one
        while a:
            if a&1: ans=self.mul(ans,x)
            x=self.mul(x,x);a//=2
        return ans
    def invunit(self,x):
        c=x.get((0,0),0);ci=pow(c,-1,self.q)
        z=self.sub(self.one,self.scale(x,ci))
        return self.scale(self.add(*(self.power(z,i) for i in range(self.p))),ci)
    def log(self,x):
        return self.add(*(self.scale(self.power(x,k),(-1)**(k+1)*pow(k,-1,self.q)) for k in range(1,self.p)))
    def exp(self,x):
        return self.add(*(self.scale(self.power(x,k),pow(factorial(k),-1,self.q)) for k in range(self.p)))
    def E(self,x):
        return self.clean(self.add(*(self.scale(self.power(x,k),pow(factorial(k+1),-1,self.q)) for k in range(self.p-1))),self.p-1)
    def norm(self,x,a):
        return self.add(*(self.scale(self.power(x,k),comb(a,k+1)) for k in range(self.p-1)))
    def section(self,a,b):
        p,q=self.p,self.q
        L,M=self.log(self.t),self.log(self.u)
        V=self.add(self.scale(L,a),self.scale(M,b));E=self.E(V)
        A=self.mul(self.power(self.add(self.one,self.t),a),self.power(self.add(self.one,self.u),b))
        assert self.exp(V)==A
        v=(self.clean(self.scale(self.mul(E,self.invunit(self.E(L))),a),p-1),
           self.clean(self.scale(self.mul(E,self.invunit(self.E(M))),b),p-1))
        w=(self.clean(self.mul(self.power(self.add(self.one,self.u),b),self.norm(self.t,a)),p-1),self.norm(self.u,b))
        dx,dy=(self.sub(v[i],w[i]) for i in range(2))
        assert not self.add(self.mul(self.t,dx),self.mul(self.u,dy))
        assert all(j>0 for i,j in dx)
        f={(i,j-1):z for (i,j),z in dx.items()}
        assert dy==self.scale(self.mul(self.t,f),-1)
        if a==0 or b==0: assert not f
        if a and b:
            va=0; aa=a
            while aa%p==0: va+=1;aa//=p
            vb=0; bb=b
            while bb%p==0: vb+=1;bb//=p
            assert all(z%p**min(va+vb,len_digits(q,p)-1)==0 for z in f.values())
        return A,E,v,f
    def compare(self,a,b,c,d,cache):
        A,E,v,f=cache[a,b];B,F,w,g=cache[c,d]
        left=tuple(self.sub(self.mul(self.sub(B,self.one),v[i]),self.mul(self.sub(A,self.one),w[i])) for i in range(2))
        L,M=self.log(self.t),self.log(self.u)
        coeff=self.scale(self.mul(E,F,self.invunit(self.E(L)),self.invunit(self.E(M))),a*d-c*b)
        right=(self.mul(coeff,self.u),self.scale(self.mul(coeff,self.t),-1))
        assert left==right, (self.p,self.q,a,b,c,d,left,right)
        if (a*d-c*b)%self.q==0: assert not left[0] and not left[1]
        return int((a*d-c*b)%self.q==0)

def len_digits(q,p):
    n=0
    while q: q//=p;n+=1
    return n

def run():
    rng=Random(4012)
    total_sections=total_pairs=total_wedge=0
    for p,j in [(2,1),(2,2),(2,4),(3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(7,2),(11,1)]:
        R=Ring(p,j);q=R.q
        if q<=9:
            pairs=list(product(range(q),repeat=4))
        else:
            pairs=[tuple(rng.randrange(q) for _ in range(4)) for i in range(450)]
            for _ in range(250):
                a,b,k=[rng.randrange(q) for i in range(3)]
                pairs.append((a,b,a*k%q,b*k%q))
            for _ in range(100):
                a,b,c,d=[p*rng.randrange(max(1,q//p))%q for i in range(4)]
                pairs.append((a,b,c,d))
        points={x for a,b,c,d in pairs for x in [(a,b),(c,d)]}
        cache={pt:R.section(*pt) for pt in points}
        wedge=sum(R.compare(*row,cache) for row in pairs)
        print(f'p={p:2d} j={j}: {len(points):4d} sections; {len(pairs):5d} commutator identities; {wedge:4d} wedge-zero pairs')
        total_sections+=len(points);total_pairs+=len(pairs);total_wedge+=wedge
    print('PASS',total_sections,'sections,',total_pairs,'commutator identities,',total_wedge,'wedge-zero pairs')
if __name__=='__main__': run()
