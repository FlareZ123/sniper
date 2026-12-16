"""Independent exact radical certificate and colored-tree spectrum checks.
No finite search enters the second-minimum proof.
"""
from collections import Counter
from fractions import Fraction as Q
from math import isqrt
from itertools import combinations

def R(d,c=1):
    for i in range(isqrt(d),0,-1):
        if d%(i*i)==0:return {d//(i*i):Q(c)*i} if c else {}
def add(*xs):
    a=Counter()
    for x in xs:
        for k,v in x.items():a[k]+=v
    return {k:v for k,v in a.items() if v}
def scale(c,x):return {k:c*v for k,v in x.items() if c*v}
def sub(x,y):return add(x,scale(-1,y))
def bounds(x,base=10**14):
    lo=hi=Q(0)
    for d,c in x.items():
        a=isqrt(d*base*base);b=a+(a*a!=d*base*base)
        if c<0:a,b=b,a
        lo+=c*Q(a,base);hi+=c*Q(b,base)
    return lo,hi
def lt(x,y):
    if x==y:return False
    lo,hi=bounds(sub(y,x))
    assert lo>0 or hi<0,(x,y,lo,hi)
    return lo>0
def check(x,y):assert lt(x,y),(x,y,bounds(sub(y,x)))
def f(i,j):return R(i*i+j*j,i+j)
def g(d):return scale(d,sub(f(d,2),scale(Q(1,2),f(2,2))))
def delta(i,j):return add(f(i,j),scale(-1,f(i,2)),scale(-1,f(j,2)),f(2,2))
C=delta(3,3);A=sub(delta(3,4),C);B=add(delta(4,4),scale(-2,delta(3,4)),C);eps=sub(A,C)
K=add(g(4),g(2),scale(-2,g(3)))
check({},eps);check(eps,sub(A,B));check(sub(A,B),sub(B,eps));check(sub(B,eps),B);check(B,C);check(C,A)
check(add(A,B),R(1,2));check(delta(4,4),R(1,3));check(R(1,11),K);check(R(1,21),K)
alpha=add(scale(2,g(2)),scale(-1,g(4)));beta=sub(g(4),g(2));gamma=sub(g(3),g(2))
check({},C);check(K,R(1,22));check(gamma,R(1,26));check(alpha,{})
check(scale(Q(1,2),f(2,2)),R(1,6));check(R(1,Q(9,2)),sub(f(2,2),f(1,2)))
check(add(scale(2,C),scale(6,A),scale(2,B),delta(4,4)),R(1,11))
check(add(scale(2,C),scale(7,A),scale(2,B)),R(1,Q(81,10)))
check(add(C,scale(4,A),B),R(1,Q(9,2)))
check(add(scale(2,C),scale(3,A)),R(1,Q(37,10)))
for d in range(1,7):
    for c in range(d//2+1):
        b=d-2*c;r=b if c!=1 else max(0,b-1)
        q=add(g(d),scale(-1,alpha),scale(-c,beta),scale(-b,gamma))
        loss=Q(81,10)*(c==0)+Q(9,2)*max(0,c-2)+Q(37,10)*r+4*(d==1)+b*max(0,d-4)
        diff=sub(q,R(1,loss))
        if (c,b) in [(1,0),(1,1),(2,0)]:assert diff=={}
        else:check(R(1,3 if b==0 else 2),diff)
signatures=[
 {(2,2):2,(2,3):3,(2,4):3,(3,3):1,(3,4):1},
 {(2,2):2,(2,4):8},
 {(2,2):3,(2,4):6,(4,4):1},
 {(2,2):3,(2,4):6,(4,4):1},
 {(1,3):1,(2,2):1,(2,3):1,(2,4):5,(3,4):1,(4,4):1},
 {(1,3):1,(2,2):2,(2,4):4,(3,4):2,(4,4):1},
 {(2,2):3,(2,3):2,(2,5):4,(3,5):1},
 {(1,5):1,(2,2):2,(2,4):3,(2,5):3,(4,5):1},
 {(2,2):4,(2,6):6},
 {(1,3):1,(2,2):2,(2,3):1,(2,6):5,(3,6):1},
 {(1,7):1,(2,2):3,(2,7):6}
]
def value(sig):return add(*(scale(n,f(*d)) for d,n in sig.items()))
v=list(map(value,signatures));check(v[0],v[1])
for w in v[2:]:check(v[1],w)

def optimum(x,s):
    k=x+s+1
    if k==2:return {},0,0,2
    t=max(0,min(x-2,s-x+1)) if x>=2 else 0
    u=max(0,x-s-1+t) if x>=2 else 0
    ls=min(t+2,x)
    return add(scale(k-2+t,C),scale(2*x-ls,A),scale(u,B)),t,u,ls

def prediction(x,s):
    k=x+s+1
    if k<=3:return None
    _,t,u,ls=optimum(x,s)
    if t>0:return eps
    if x==1:return A if s==2 else C
    if x==2:
        if s==1:return add(A,B)
        if s==2:return A
        if s>=3:return C
    if s==0:return delta(4,4)
    if s==1:return add(A,B)
    if s==2:return B
    return sub(B,eps)

def second_condition(x,s,t,z,L,U):
    k=x+s+1
    _,tau,u,L0=optimum(x,s)
    if tau>0:return t==tau-1 and z==0 and L==tau+1 and U==0
    if x==1:
        if s==2:return t==0 and z==0 and L==0 and U==0
        return t==1 and z==0 and L==1 and U==0
    if x==2:
        if s==1:return t==0 and z==0 and L==1 and U==1
        if s==2:return t==0 and z==0 and L==1 and U==0
        if s>=3:return t==1 and z==0 and L==2 and U==0
    if s==0:return t==1
    if s==1:return t==0 and L==1 and U==u+1
    if s==2:return t==0 and L==2 and U==u+1
    return t==1 and z==0 and L==3 and U==u+1

def test(nmax=10):
    import networkx as nx
    checks=ties=0
    for k in range(3,nmax+1):
        for x in range(1,k):
            s=k-1-x; opt,*_=optimum(x,s);g=prediction(x,s)
            if g is None:continue
            hit=False;second=add(opt,g)
            for T in nx.nonisomorphic_trees(k):
                if max(dict(T.degree()).values())>3:continue
                edges=list(T.edges)
                for inds in combinations(range(k-1),x):
                    a=Counter(v for i in inds for v in edges[i]);d=dict(T.degree())
                    t=sum(v==3 for v in d.values());z=sum(a[v] for v in T if d[v]==3);L=sum(a[v] for v in T if d[v]==1);U=sum(a[v]*(a[v]-1)//2 for v in T)
                    P=add(scale(k-2+t,C),scale(2*x-L+z,A),scale(U,B))
                    if P!=opt:
                        assert not lt(P,second),(k,x,t,z,L,U,P,second)
                        eq=P==second;assert eq==second_condition(x,s,t,z,L,U),(k,x,t,z,L,U,eq)
                        hit|=eq;ties+=eq
                    checks+=1
            assert hit,(k,x,s)
    print('strict radical checks PASS; canonical colored-tree checks',checks,'second-value witnesses',ties)
if __name__=='__main__':test()
