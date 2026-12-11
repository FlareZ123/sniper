"""Exact arithmetic necessary-condition census; requires SymPy (divisors).
Usage: python centroid_near_full_agent116.py [max_t], default 20000.
No incidence-design existence test is performed.
"""
from collections import Counter
from itertools import groupby, combinations_with_replacement
from math import gcd, isqrt
from sympy import divisors
import sys

def pair_types(T):
    for t in range(1,T+1):
        p=t*(t+1)
        for d in divisors(p*p):
            if d>=p: break
            if d<t: continue
            e=p*p//d
            n=d+e+2*p
            D=e-d
            delta=n-4*p
            u,v=d+p,e+p
            assert D*D==n*delta
            disc=(n-2*t)**2-4*n*p
            if disc<0: continue
            root=isqrt(disc)
            if root*root!=disc or (n-2*t-root)%2: continue
            for X in sorted({(n-2*t-root)//2,(n-2*t+root)//2}):
                if not u<X<v or n*(X-u)%D: continue
                m=n*(X-u)//D
                l=n-m
                ah=(X+t)*u-(u-t)*u
                bh=(X+t)*v-(v-t)*u
                if ah%D or bh%D: continue
                lh,hh=ah//D,bh//D
                ll,hl=u-t-lh,v-t-hh
                if min(lh,hh,ll,hl)<0 or lh>m or hh>m or ll>l or hl>l or l*lh!=m*hl: continue
                yield (t,n,d,e,delta,u,v,X,m)

def triangle_types(key, rows):
    t,n,d,e,delta,u,v=key
    rs={r[7]:r[8] for r in rows}
    ans=[]
    for x,y,z in combinations_with_replacement(rs,3):
        for a,b,c in [(x,y,z),(x,z,y),(y,z,x)]:
            num=(a-u)*(b-u)+t*(a+b-c)
            if num%delta: break
            I=num//delta
            if not max(0,rs[a]+rs[b]-n)<=I<=min(rs[a],rs[b]): break
        else: ans.append((x,y,z))
    return ans

def near_full(T):
    for t in range(1,T+1):
        p=t*(t+1)
        for d in divisors(p*p):
            n=d+2*p+p*p//d
            w=t*t+d
            M=n-1
            q=t+2*w
            sn=(n-1)*q+t*(n-2*w)
            pn=2*t*t*(t+w)*(n-2)-t*w*(w-1)
            if sn%q: continue
            yield ('sum',t,n,w,d)
            if pn%q: continue
            yield ('product',t,n,w,d)
            s,P=sn//q,pn//q
            disc=s*s-4*P
            if disc<0: continue
            root=isqrt(disc)
            if root*root!=disc or (s-root)%2: continue
            a,b=(s-root)//2,(s+root)//2
            if not 0<=a<b<=M: continue
            yield ('roots',t,n,w,d,a,b)
            hnum=M*w-n*a
            if hnum%(b-a): continue
            h=hnum//(b-a)
            if not 0<h<n: continue
            yield ('multiplicity',t,n,w,d,a,b,h)
            knum=t*t+M*d-a*w
            if knum%(b-a): continue
            k=knum//(b-a)
            if not 0<=k<=min(h,w) or w-k>n-h: continue
            yield ('tactical',t,n,w,d,a,b,h,k)
            square=n*t*t+M*(2*t*w+t*t)
            if isqrt(square)**2==square:
                yield ('determinant',t,n,w,d,a,b,h,k)

def main(T):
    c=Counter()
    for key,rows in groupby(pair_types(T),lambda r:r[:7]):
        rows=list(rows)
        t,n,d,e,delta,u,v=key
        c['pair_parameter_tuples']+=1
        c['pair_types']+=len(rows)
        g=gcd(d,e)
        a,b=isqrt(d//g),isqrt(e//g)
        assert d==g*a*a and e==g*b*b
        s=b-a
        if t%s:
            c['maximal_parameter_tuples']+=1
            c['maximal_pair_types']+=len(rows)
        else:
            triangles=triangle_types(key,rows)
            if triangles: c['triangle_parameter_tuples']+=1
            if n in (252,405): print('triangles',key,triangles)
    print(c)
    c=Counter()
    for row in near_full(T):
        c[row[0]]+=1
        if row[0] in ('tactical','determinant'): print(row)
    print(c)

if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 20000)
