#!/usr/bin/env python3
"""Exact necessary-condition census, strengthened excess LCM sieve.
Usage: python fiber_spike_refined_agent17.py [max_a] [max_lambda]
Requires sympy and sibling fiber_spike_agent17.py. All tests are integer exact.
"""
from collections import Counter
from functools import lru_cache
from math import gcd,lcm
from sympy import factorint
from fiber_spike_agent17 import totient, order, signed_order, signed_cycle_hist, orbit_feasible
import sys

@lru_cache(maxsize=None)
def excess_lcm(s):
    z=1
    for u in range(1,s//2+1):
        z=lcm(z,3**u-1,3**u+1)
    return z

def cycle_capacity(q,d,L):
    """Necessary flow relaxation of the exact signed cycle packing."""
    b=L*(L-1)//2
    hq,hd=signed_cycle_hist(q),signed_cycle_hist(d)
    # Each quotient u-cycle has b*u preimages, each source v-cycle
    # must satisfy v/u <= b and u|v. No cycle can be split in reality.
    demands={u:b*u*h for u,h in hq.items()}
    capacities={v:v*h for v,h in hd.items()}
    for u,t in demands.items():
        sizes=[v//u for v in capacities if v%u==0 and v<=b*u]
        if sum(capacities[u*z] for z in sizes)<t:
            return False
        # Any single bin of b must be filled by allowed sizes.
        ways=1
        for z in range(1,b+1):
            if any(z>=w and ((ways>>(z-w))&1) for w in sizes):
                ways |= 1<<z
        if not (ways>>b)&1:
            return False
    # A small exact Edmonds-Karp flow; permits splitting, so failure
    # is rigorous, but success is not sufficient for integral packing.
    src=('s',0); sink=('t',0); adj={}; cap={}
    def edge(u,v,n):
        adj.setdefault(u,[]).append(v);adj.setdefault(v,[]).append(u)
        cap[u,v]=n;cap[v,u]=0
    total=sum(demands.values())
    for v,n in capacities.items(): edge(src,('h',v),n)
    for u,n in demands.items(): edge(('q',u),sink,n)
    for v in capacities:
        for u in demands:
            if v%u==0 and v<=b*u: edge(('h',v),('q',u),total)
    flow=0
    from collections import deque
    while flow<total:
        prev={src:None};Q=deque([src])
        while Q and sink not in prev:
            z=Q.popleft()
            for w in adj.get(z,()):
                if w not in prev and cap[z,w]>0:prev[w]=z;Q.append(w)
        if sink not in prev:return False
        z=sink;n=total-flow
        while prev[z] is not None:n=min(n,cap[prev[z],z]);z=prev[z]
        z=sink
        while prev[z] is not None:
            w=prev[z];cap[w,z]-=n;cap[z,w]+=n;z=w
        flow+=n
    return True

def moment_filter(a,q,d,L):
    e2=order(2,q);e3=order(3,q)
    for pp in factorint(d):
        p=int(pp)
        if p<=L+1 or order(3,p)<=L:continue
        if a%p==0:return False
        possible=False
        for j in range(1,L+1):
            c=a*pow(pow(2,j-1,p),-1,p)%p # M_j(x/2)/M_j(x)
            if pow(c,e2,p)!=1 or pow(3,j*e3,p)!=1:continue
            if e2%2==0 and pow(2,e2//2,q)==q-1 and pow(c,e2//2,p)!=pow(-1,j,p):continue
            if e3%2==0 and pow(3,e3//2,q)==q-1 and pow(3,j*(e3//2),p)!=pow(-1,j,p):continue
            possible=True;break
        if not possible:return False
    return True

def kernel_bound(q,t):
    """For a singleton exceptional power of 3, h^2/3^r fixes H."""
    # ord_q(4t) <= 1 + 3(q-1)/phi(q)
    return order(4*t,q) <= 1+3*(q-1)//totient(q)

def census(max_a,max_lambda):
    cnt={L:Counter() for L in range(1,max_lambda+1)}; survivors=[]
    P=[1]+[lcm(*range(1,L+1)) for L in range(1,max_lambda+1)]
    # Precompute powers/LCMs for even s, and signed order sieve bound.
    max_s=4
    while 3**max_s<=max_a**8:max_s+=2
    pow3={s:3**s for s in range(0,max_s+1)}
    lim={s:excess_lcm(s) for s in range(4,max_s,2)}
    for a in range(2,max_a+1):
        upper=4
        while pow3[upper]<=a**8:upper+=2
        for eps in (0,1):
            for s in range(4,upper,2):
                m=a*a-a+eps+2-2*s;t=2*s-eps-1
                if m<=84*s*s or pow3[s]>m**4:continue
                for L in range(1,max_lambda+1):
                    if (m-a)%L or L*(m+a-1)%2:continue
                    q=(m-a)//L;d=L*(m+a-1)//2
                    if q<=1 or d<=1 or q%2==0 or d%2==0 or q%3==0 or d%3==0:continue
                    if 2*d-1>pow3[s//2] or 4*d<=5*L*(a+L):continue
                    c=cnt[L];c['basic']+=1
                    if lim[s]%d:continue
                    c['excess_lcm']+=1
                    if L==1 and gcd(a,d)!=1:continue
                    if not orbit_feasible(d,(-1,3,a) if L==1 else (-1,3),s):continue
                    c['excess_exact']+=1
                    if L==1:
                        h=(1-q)//2
                        if gcd(h,d*q)!=1:continue
                        # Restriction to quotient is faithful on the multiplier group.
                        if pow(h,order(2,q),d*q)!=1:continue
                        v=t
                        while v%3==0:v//=3
                        if v==1 and not kernel_bound(q,t):continue
                    c['single_kernel']+=1
                    n=d*q;o3=order(3,q)
                    if pow(3,o3*P[L],n)!=1:continue
                    c['generation']+=1
                    if L==2 and 4*d<=9*q and q>=10 and pow(3,o3,n)!=1:
                        if gcd(pow(3,o3,n)+1,n)!=d:continue
                    c['involution']+=1
                    if L>=2:
                        ud=signed_order(d)
                        if pow(3,ud,q) not in (1,q-1):continue
                        if ud<=s//2 and (3**ud+1)*L*(2*a-1)<d*(q-4):continue
                        if not cycle_capacity(q,d,L):continue
                    c['cycles']+=1
                    if not moment_filter(a,q,d,L):continue
                    c['moments']+=1;survivors.append((L,a,eps,s,m,d,q))
        if a%10000==0:print('a',a,'basic',sum(c['basic'] for c in cnt.values()),'lcm',sum(c['excess_lcm'] for c in cnt.values()),'exact',sum(c['excess_exact'] for c in cnt.values()),'survivors',len(survivors),flush=True)
    for L,c in cnt.items():print('lambda',L,dict(c),flush=True)
    print('survivors',len(survivors),survivors[:100],flush=True)
    return survivors

if __name__=='__main__':census(int(sys.argv[1]) if len(sys.argv)>1 else 10000,int(sys.argv[2]) if len(sys.argv)>2 else 16)
