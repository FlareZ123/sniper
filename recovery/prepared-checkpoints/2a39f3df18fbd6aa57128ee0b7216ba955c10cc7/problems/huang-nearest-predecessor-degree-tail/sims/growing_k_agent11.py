"""Ancillary finite checks for the Agent 11 growing-K and conditional CLT proofs.

No finite test is used as a proof of an asymptotic assertion.
"""
from itertools import permutations, product
from collections import Counter
from math import factorial, log
from fractions import Fraction

def literal_graph(p, k):
    n=len(p)
    adj=[set() for _ in p]
    for v in range(n):
        old=sorted((u for u in range(n) if p[u]<p[v]),
                   key=lambda u:(abs(u-v),u))
        for u in old[:k]:
            adj[u].add(v); adj[v].add(u)
    return adj

def prefix_graph(p,k):
    n=len(p)
    adj=[set() for _ in p]
    for v in range(n):
        for direction in [-1,1]:
            ray=list(range(v+direction,n if direction>0 else -1,direction))
            sig=int(direction>0)
            for i,u in enumerate(ray,1):
                j=min(2*i-sig,len(ray))
                if p[v]<p[u] and sum(p[w]<p[u] for w in ray[:j])<k:
                    adj[v].add(u); adj[u].add(v)
    return adj

checked=0
for n in range(2,8):
    for p in permutations(range(n)):
        for k in range(1,n):
            assert literal_graph(p,k)==prefix_graph(p,k),(p,k)
            checked+=1
print("exact full graph/prefix comparisons:", checked)

def count_survivors(marks, k, deadlines, tested):
    # All tested births are after the first K positions.
    return sum(marks[i-k-1]!=0 and marks[i-k-1] not in
               marks[i-k:deadlines[i]-k]
               for i in tested)

histchecks=0
lipchecks=0
for n in range(2,8):
    for k in range(1,min(4,n-1)+1):
        for sig in [0,1]:
            deadlines={i:min(2*i-sig,n) for i in range(k+1,n+1)}
            for tested in [list(deadlines),
                           [i for i in deadlines if 2*i-sig<=n]]:
                hist1=Counter()
                for p in permutations(range(n)):
                    hist1[sum(sum(v<p[i-1] for v in p[:deadlines[i]])<k
                              for i in tested)]+=1
                hist2=Counter()
                for marks in product(range(k+1),repeat=n-k):
                    val=count_survivors(marks,k,deadlines,tested)
                    weight=factorial(k)
                    for j,m in enumerate(marks,k+1):
                        if m==0: weight*=j-k
                    hist2[val]+=weight
                    for j,m in enumerate(marks):
                        for m2 in range(k+1):
                            changed=marks[:j]+(m2,)+marks[j+1:]
                            val2=count_survivors(changed,k,deadlines,tested)
                            assert abs(val-val2)<=(2 if m==0 or m2==0 else 3)
                            lipchecks+=1
                assert hist1==hist2,(n,k,sig,tested,hist1,hist2)
                histchecks+=1
print("exact categorical survivor histograms:",histchecks)
print("single-mark Lipschitz checks:",lipchecks)

def J(k,l,t):
    # Integral of (min(1,k/min(2y,l))-t)_+ over 0<=y<=l.
    if l<=0: return 0.
    if k>=l: return l*(1-t)
    a=k/2
    b=min(l/2,k/(2*t) if t else l/2)
    return a*(1-t)+k/2*log(b/a)-t*(b-a)+l/2*max(k/l-t,0)

def H(k):
    return 2*k+k*log(1/(2*k)) if k<=.5 else 1.

checks=0
for N in range(1,70):
    for K in range(1,N+1):
        for l in [0,N//3,N//2,N]:
            for t in [0,.02,.1,.37,.5,.75,1]:
                for sig in [0,1]:
                    target=N*J(K/N,l/N,t)
                    exact=sum(max(min(1,K/min(2*i-sig,l))-t,0)
                              for i in range(1,l+1))
                    assert abs(exact-target)<=2+1e-10
                    checks+=1
        for L in range(N+1):
            for t in [0,K/N,.5,1.]:
                deg=min(K/N,t)+J(K/N,L/N,t)+J(K/N,1-L/N,t)
                assert deg<=H(K/N)+1e-10
print("deterministic Riemann comparisons:",checks)

def primitives(u):
    if u==0:return (0.,0.,0.)
    z=log(u)
    return u,u*(z-1),u*(z*z-2*z+2)

def variance_integrand(t,y):
    # Directly integrate the influence P_t(y,u)-B_t(y,u) in u.
    if y<=0: y=1e-20
    h=min(1.,1/(2*y))
    cap=min(1.,1/max(1.,y))
    breaks=sorted({0.,t,h,cap,1.})
    m=s=0.
    for a,b in zip(breaks,breaks[1:]):
        if b<=a:continue
        u=(a+b)/2
        p=float(t<u<=h)
        if max(t,u)<cap:
            if u<t: A=p-.5*log(cap/t); B=0.
            else: A=p-.5*log(cap); B=.5
        else:A=p;B=0.
        da,db,dc=(v-w for v,w in zip(primitives(b),primitives(a)))
        m+=A*da+B*db
        s+=A*A*da+2*A*B*db+B*B*dc
    return s-m*m

def V(t):
    L=log(1/t);d=log(2)
    if t<=.5:return (1-d)*L/2+(1+t)*d-.5-t+d*d/4
    return (1.5+t)*L-2+2*t-L*L/4

for t in [.005,.03,.13,.31,.49,.5,.51,.73,.92,.99]:
    # Composite Simpson across every y breakpoint.
    points=sorted({0.,.5,1.,1/(2*t),1/t})
    total=0.
    for a,b in zip(points,points[1:]):
        if a>=1/t:break
        b=min(b,1/t)
        n=2000; step=(b-a)/n
        total+=step/3*sum((1 if j in [0,n] else 4 if j%2 else 2)*
                          variance_integrand(t,a+j*step) for j in range(n+1))
    assert abs(total-V(t))<2e-6,(t,total,V(t))
print("conditional variance integral: 10 parameter checks")
