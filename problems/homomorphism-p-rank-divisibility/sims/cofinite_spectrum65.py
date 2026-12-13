#!/usr/bin/env python3
"""Literal finite-group and exact arithmetic checks for the cofinite theorem.
No database, GAP, randomness, or floating point is required.
The all-parameter theorem is proved separately in the manuscript.
"""
from itertools import product
from functools import lru_cache
from low_valuation65 import cyclotomic, valuation

class FiniteGroup:
    def __init__(self, n, mul, gens):
        self.n, self.mul, self.gens = n, mul, tuple(gens)
        self.inv = [next(y for y in range(n) if mul(x,y)==0) for x in range(n)]
    def power(self,x,n):
        y=0
        while n:
            if n&1:y=self.mul(y,x)
            n//=2;x=self.mul(x,x)
        return y
    def conj(self,x,y): return self.mul(self.mul(x,y),self.inv[x])
    def comm(self,x,y): return self.mul(self.conj(x,y),self.inv[y])
    def generated(self,gens):
        gens=tuple(set(gens)); seen={0}; stack=[0]
        while stack:
            x=stack.pop()
            for g in gens:
                y=self.mul(x,g)
                if y not in seen:seen.add(y);stack.append(y)
        return seen

class Target:
    def __init__(self,p,q,add,actions):
        self.p,self.q,self.add,self.actions=p,q,add,actions
    def mul(self,x,y):
        a,u=divmod(x,self.q);b,v=divmod(y,self.q)
        return ((a+b)%self.p)*self.q+self.add(u,self.actions[a][v])


def cyclic_source(q):
    return FiniteGroup(q,lambda x,y:(x+y)%q,[1])

def abelian_source(qs):
    n=1
    gens=[]
    for q in qs:gens.append(n);n*=q
    def mul(x,y):
        z=0;h=1
        for q in qs:
            z+=((x+y)%q)*h;x//=q;y//=q;h*=q
        return z
    return FiniteGroup(n,mul,gens)

def dicyclic(q, twist):
    # actor b in C2, actor conjugation inversion; actor square twist=0 or q/2.
    def mul(x,y):
        a,u=divmod(x,q);b,v=divmod(y,q)
        return ((a+b)%2)*q+(u+((-1)**a)*v+twist*a*b)%q
    return FiniteGroup(2*q,mul,[1,q])

def metacyclic(p,q,u):
    def mul(x,y):
        a,v=divmod(x,q);b,w=divmod(y,q)
        return ((a+b)%p)*q+(v+pow(u,a,q)*w)%q
    return FiniteGroup(p*q,mul,[1,q])

def heisenberg(p):
    def mul(x,y):
        a,b,c=x%p,(x//p)%p,x//(p*p)
        u,v,w=y%p,(y//p)%p,y//(p*p)
        return (a+u)%p+p*((b+v)%p)+p*p*((c+w+a*v)%p)
    return FiniteGroup(p**3,mul,[1,p])

def tree_and_edges(P):
    order=[0]; paths={0:None}; edges=[]
    for x in order:
        for i,g in enumerate(P.gens):
            y=P.mul(x,g);edges.append((x,i,y))
            if y not in paths:paths[y]=(x,i);order.append(y)
    assert len(order)==P.n
    return order,paths,edges

def extend(P,im,mul,tree):
    order,paths,edges=tree;f=[0]*P.n
    for y in order[1:]:
        x,i=paths[y];f[y]=mul(f[x],im[i])
    if all(mul(f[x],im[i])==f[y] for x,i,y in edges):return f
    return None

def chars(P,p,tree):
    for im in product(range(p),repeat=len(P.gens)):
        f=extend(P,im,lambda x,y:(x+y)%p,tree)
        assert f is not None, ('nonminimal generator tuple',P.n,im)
        yield im,f

def logp(n,p):
    v=valuation(n,p);assert p**v==n;return v

def h(P,K,p,j):
    J=P.generated([P.comm(x,y) for x in K for y in K]+[P.power(x,p**j) for x in K])
    assert J<=set(K)
    return logp(len(K)//len(J),p)

def profile(P,p):
    tree=tree_and_edges(P);d=len(P.gens);K0=range(P.n)
    t=logp(P.n,p);e=max(logp(next(k for k in (p**i for i in range(t+1)) if P.power(x,k)==0),p) for x in K0)
    hs=[h(P,K0,p,j) for j in range(1,e+1)]
    b=max(j for j in range(1,e+1) if hs[j-1]==d*j)
    hh=hs[-1]; profiles={}
    for im,f in chars(P,p,tree):
        if not any(im):continue
        K=[x for x in K0 if f[x]==0];s=f.index(1)
        ss=[P.power(s,i) for i in range(p)]
        ns=[]
        for x in K:
            y=0
            for u in ss:y=P.mul(y,P.conj(u,x))
            ns.append(y)
        J=P.generated([P.comm(x,y) for x in K for y in K]+ns+[P.power(s,p)])
        assert J<=set(K)
        tau=logp(len(K)//len(J),p)
        alpha=(p-1)*b+h(P,K,p,b)
        profiles[im]=(tau,alpha)
    assert min(a for t,a in profiles.values())<p*d*b
    return (p,t,e,d,b,hh,profiles,tree)

def regular_target(p,b):
    q=p**b;Q=q**p
    def add(x,y):
        z=0;w=1
        for _ in range(p):z+=((x+y)%q)*w;x//=q;y//=q;w*=q
        return z
    act=[[(x*q**i)%Q+x//(q**(p-i)) for x in range(Q)] for i in range(p)]
    return Target(p,Q,add,act)

def cyclo_target(p,n):
    # The existing literal cyclotomic implementation includes a multiplication
    # table and checks the actual norm identity; keep test lengths small.
    G=cyclotomic(p,n)
    return Target(p,G.size,lambda x,y:G.add[x][y],G.actions)

def count_fiber(P,H,im,tree):
    return sum(extend(P,tuple(i*H.q+x for i,x in zip(im,base)),H.mul,tree) is not None
               for base in product(range(H.q),repeat=len(im)))

def verify_groups():
    cases=[(2,'C2',cyclic_source(2)),(2,'C4',cyclic_source(4)),(2,'C8',cyclic_source(8)),
           (2,'C2^2',abelian_source([2,2])),(2,'C4xC2',abelian_source([4,2])),
           (2,'C4^2',abelian_source([4,4])),(2,'D8',dicyclic(4,0)),
           (2,'Q8',dicyclic(4,2)),(2,'D16',dicyclic(8,0)),(2,'Q16',dicyclic(8,4)),
           (2,'M16',metacyclic(2,8,5)),(3,'C3',cyclic_source(3)),
           (3,'C9',cyclic_source(9)),(3,'C3^2',abelian_source([3,3])),
           (3,'H27',heisenberg(3)),(3,'M27',metacyclic(3,9,4))]
    tested=0;out=[]
    for p,name,P in cases:
        p,t,e,d,b,hh,prof,tree=profile(P,p);a=e*(p-1)
        H=regular_target(p,b)
        if H.q**d<=100000:
            for im in product(range(p),repeat=d):
                got=count_fiber(P,H,im,tree)
                want=p**(prof[im][1] if any(im) else p*d*b)
                assert got==want,(name,'reg',im,got,want)
                tested+=1
        for s in (0,1):
            n=a+s
            if p**n>200 or p**(n*d)>150000:continue
            H=cyclo_target(p,n)
            for im in product(range(p),repeat=d):
                got=count_fiber(P,H,im,tree)
                want=p**(n+prof[im][0] if any(im) else (p-1)*hh)
                assert got==want,(name,'cyclo',im,got,want)
                tested+=1
        out.append((name,(p,t,e,d,b,hh,prof)))
    return tested,out


def intervals(p,t,e,d,b,hh,prof):
    a=e*(p-1);B0=(p-1)*hh;beta=p*d*b
    alpha=min(v[1] for v in prof.values());T=sum(p**tau for tau,j in prof.values() if j==alpha)
    c=valuation(T,p);k=a+c
    assert 0<alpha<beta
    M=max(c+1,1,(k+alpha-B0+beta-alpha-1)//(beta-alpha))
    assert M<=(p+2)*t
    start=k+M*alpha
    assert start<=p*(p+2)*t*t+(p+1)*t
    for v in range(start,start+4*alpha+7):
        m=(v-k)//alpha;s=(v-k)%alpha
        assert m>=M and 0<=s<alpha and v<B0+beta*m
        count=p**(B0+beta*m)+sum(p**(a+s+tau+m*j) for tau,j in prof.values())
        assert valuation(count,p)==v
    return start,alpha,M,4*alpha+7

if __name__=='__main__':
    n,rows=verify_groups();print('literal fibers:',n)
    checked=0
    for name,args in rows:
        start,alpha,M,k=intervals(*args);checked+=k
        print(name,'certified tail starts at',start,'alpha',alpha,'M',M)
    print('exact consecutive valuation checks:',checked)
