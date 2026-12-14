#!/usr/bin/env python3
"""Exact rational leading-term replay for mixed Laguerre Newton vertices.
Run with Python 3; no dependencies. This tests the theorem, not a proof.
The summand dictionary stores leading orders only, not full coefficients.
At each lower-bound vertex no lower-order summand can contribute.
"""
import collections, functools, itertools, math
from fractions import Fraction as F

def sg(x): return (x>0)-(x<0)

def det(A):
    n=len(A)
    return sum(((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)) * math.prod(A[i][p[i]] for i in range(n)) for p in itertools.permutations(range(n))), F(0))

@functools.lru_cache(None)
def minorconst(m,t):
    return (-1)**(sum(m)-sum(t))*F(math.prod(math.factorial(x) for x in m),math.prod(math.factorial(x) for x in t))*det([[F(1,math.factorial(mj-ti)) if mj>=ti else F(0) for mj in m] for ti in t])

def minor_lead(m,t,b,sgn):
    val=0
    a=minorconst(m,t)
    if not a: return 100000,F(0)
    for mi,ti in zip(m,t):
        for j in range(ti+1,mi+1):
            v=j+sgn*b
            if not v: val+=1; a*=sgn
            else:a*=v
    return val,a

def vander(t):
    return math.prod(t[j]-t[i] for i in range(len(t)) for j in range(i+1,len(t)))

def subs(m):
    return [t[::-1] for t in itertools.combinations(range(m[0]+1),len(m)) if all(x<=y for x,y in zip(t[::-1],m))] if m else [()]

@functools.lru_cache(None)
def subinfo(m,b,sgn):
    return [(t,sum(t)-len(t)*(len(t)-1)//2, *minor_lead(m,t,b,sgn),vander(t)) for t in subs(m)]

def vals_for(m,n,b):
    # assume no coincidences (m_i + b != n_j)
    const= vander(m)*vander(n)*math.prod(y-x-b for x in m for y in n)
    assert const
    ans=collections.defaultdict(F)
    for t,kt,vt,at,dt in subinfo(m,b,1):
        for u,ku,vu,au,du in subinfo(n,b,-1):
            vc=0; ac=1
            for x in t:
                for y in u:
                    z=y-x-b
                    if z: ac*=z
                    else: vc+=1; ac*=-1
            ans[kt+ku,vt+vu+vc]+=F(at*au*dt*du*ac,const)
    return ans

def predicted(m,n,b):
    H=sum(x>=b for x in n); L=len(n)-H; B=b-L; r=len(m); p=min(H,B+r)
    return [((H-v)*(B+r-v),v) for v in range(p+1)]

def vertex_det(m,n,b,v):
    high=sorted(x-b for x in n if x>=b)
    low=set(x-b for x in n if x<b)
    W=lambda x: math.prod(x-a for a in m)*math.prod(x+a for a in range(1,b+1) if -a not in low)
    A=[[F(x**i) for x in high] for i in range(v)] + [[F(W(x)*x**j) for x in high] for j in range(len(high)-v)]
    return det(A)

def pred_sign(m,n,b,v,D):
    r=len(m); H=sum(j>=b for j in n);L=len(n)-H
    high=[j-b for j in n if j>=b]
    q=r+H-v
    den_sign=sg(math.prod(j-b-i for i in m for j in n))
    return (-1)**(q*(q-1)//2+r*(L+v)+sum(m)+sum(high))*den_sign*sg(D)

def main():
    conf = verts = cancelled = 0
    for r in range(4):
        for s in range(1,4):
            for m0 in itertools.combinations(range(6),r):
                m=m0[::-1]
                for n0 in itertools.combinations(range(6),s):
                    n=n0[::-1]
                    for b in range(5):
                        if set(m)&{x-b for x in n}: continue
                        pp=predicted(m,n,b)
                        if len(pp)==1: continue
                        conf+=1
                        vals=vals_for(m,n,b)
                        for k,v in pp:
                            verts+=1
                            D=vertex_det(m,n,b,v)
                            C=vals[k,v]
                            assert (D==0)==(C==0),(m,n,b,k,v,D,C)
                            assert sg(C)==pred_sign(m,n,b,v,D),(m,n,b,k,v,D,C)
                            if not D:
                                cancelled+=1
                                assert 0<v<len(pp)-1
                            for (kk,vv),value in vals.items():
                                if value and vv==v: assert kk>=k
    assert (conf,verts,cancelled)==(3220,7629,86)
    print(f'{conf} configurations, {verts} vertices, {cancelled} cancellations; no mismatches')
if __name__=='__main__': main()
