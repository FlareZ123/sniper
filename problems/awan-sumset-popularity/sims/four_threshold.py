"""Exact q0(h,4), with an all-q rational tail certificate. Python 3 stdlib."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import gcd, comb, lcm
from fractions import Fraction
from functools import lru_cache
import argparse

def weight(c):
    a,b,d=c
    return (abs(a)+abs(a-b)+abs(b-d)+abs(d))//2

def normals(h):
    return [c for c in product(range(-h,h+1),repeat=3)
            if min(c)<0<max(c) and gcd(*c)==1 and next(x for x in c if x)>0 and weight(c)<=h]

def cross(a,b):
    return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])

def dot(a,b): return sum(x*y for x,y in zip(a,b))

def rays(C):
    out=defaultdict(set)
    for i,j in combinations(range(len(C)),2):
        x,y,z=cross(C[i],C[j])
        if (x>0 and y>0 and z>0) or (x<0 and y<0 and z<0):
            g=gcd(x,y,z);r=(abs(x)//g,abs(y)//g,abs(z)//g)
            out[r].update((i,j))
    return out

def extreme_rays(c):
    out=[]
    for i in range(3):
        if c[i]==0:
            out.append(tuple(int(j==i) for j in range(3)))
    for i,j in combinations(range(3),2):
        if c[i]*c[j]<0:
            g=gcd(c[i],c[j]); r=[0]*3
            r[i]=abs(c[j])//g;r[j]=abs(c[i])//g;out.append(tuple(r))
    assert len(out)==2
    return out

@lru_cache(None)
def parallelogram(c):
    u,v=extreme_rays(c)
    _,i,j=max((abs(u[i]*v[j]-u[j]*v[i]),i,j) for i,j in combinations(range(3),2))
    det=u[i]*v[j]-u[j]*v[i]
    out=Counter()
    for p in product(*(range(1,x+y+1) for x,y in zip(u,v))):
        if dot(c,p): continue
        a=Fraction(p[i]*v[j]-p[j]*v[i],det);b=Fraction(u[i]*p[j]-u[j]*p[i],det)
        if 0<a<=1 and 0<b<=1:
            assert all(x==a*y+b*z for x,y,z in zip(p,u,v))
            out[sum(p)]+=1
    assert out
    A,B=sorted((sum(u),sum(v)))
    return A,B,tuple(sorted(out.items()))

def ray_size(h,r):
    a=(0,r[0],r[0]+r[1],sum(r)); bits=1
    for _ in range(h): bits=bits | (bits<<a[1]) | (bits<<a[2]) | (bits<<a[3])
    return bits.bit_count()

def ray_count(q,L):
    if q<=0:return 0
    m=(q-1)//L
    return q*m-L*m*(m+1)//2

def plane_values(data,Q):
    A,B,P=data
    f=[0]*(Q+1)
    for p,m in P:
        if p<=Q:f[p]+=m
    for a in (A,B):
        for i in range(a,Q+1):f[i]+=f[i-a]
    res=[0]*(Q+1);s=0
    for q in range(1,Q+1):
        s+=f[q-1];res[q]=res[q-1]+s
    return res

def arrangement(h):
    C=normals(h);R=rays(C);M=comb(h+3,3)
    vs=[M-comb(h-weight(c)+3,3) for c in C];P={M}|set(vs)
    assert len(P)==h
    planes=defaultdict(Counter);alpha=defaultdict(Counter)
    for i,c in enumerate(C):
        # Permuting gap coordinates or changing the normal's sign preserves T_c.
        cc=min(tuple(sorted(c)),tuple(sorted(-x for x in c)))
        data=parallelogram(cc);assert max(data[:2])<=h
        planes[vs[i]][data]+=1
    for r,I in R.items():
        L=sum(r);assert L<=h*h
        v=ray_size(h,r);assert v<M
        alpha[v][L]+=1;alpha[M][L]+=len(I)-1
        for i in I:alpha[vs[i]][L]-=1
    return M,P,planes,alpha,len(C),len(R)

def coefficients(A):
    M,P,planes,alpha,_,_=A
    lead={v:sum((Fraction(m*sum(t for _,t in data[2]),6*data[0]*data[1]) for data,m in terms.items()),Fraction(0)) for v,terms in planes.items()}
    upper={v:sum((Fraction(m,2*L) for L,m in terms.items()),Fraction(0)) for v,terms in alpha.items() if v not in P}
    assert all(m>=0 for v,terms in alpha.items() if v not in P for m in terms.values())
    K=max(upper.values(),default=Fraction(0))
    corr={v:sum((Fraction(-m,2*L) for L,m in alpha[v].items() if m<0),Fraction(0)) for v in P}
    return lead,K,corr

def tail_ok(h,A,Q):
    M,P,_,_,_,_=A;lead,K,corr=coefficients(A)
    assert Q>=max(2*h,4) and corr[M]==0
    ok=all(lead[v]*(Q-2*h)**3>(corr[v]+K)*Q**2 for v in P if v!=M)
    return ok and comb(Q,4)>sum(lead.values())*(Q+2*h)**3+K*Q**2

def frequency_table(h,A,Q):
    M,P,planes,alpha,_,_=A
    V={v:[0]*(Q+1) for v in P|set(alpha)}
    V[M]=[comb(q,4) for q in range(Q+1)]
    cached={}
    for v,terms in planes.items():
        for data,m in terms.items():
            if data not in cached:cached[data]=plane_values(data,Q)
            f=cached[data]
            for q in range(4,Q+1):V[M][q]-=m*f[q];V[v][q]+=m*f[q]
    W={L:[ray_count(q,L) for q in range(Q+1)] for L in {L for terms in alpha.values() for L in terms}}
    for v,terms in alpha.items():
        for L,m in terms.items():
            if m:
                for q in range(4,Q+1):V[v][q]+=m*W[L][q]
    for q in range(4,Q+1):
        assert min(f[q] for f in V.values())>=0 and sum(f[q] for f in V.values())==comb(q,4),(h,q)
    return V

def good(V,P,q): return min(V[v][q] for v in P)>max((f[q] for v,f in V.items() if v not in P),default=0)

def certified_threshold(h):
    A=arrangement(h);M,P,planes,alpha,C,R=A;Q=max(16,2*h*h)
    while not tail_ok(h,A,Q):Q*=2
    V=frequency_table(h,A,Q)
    bad=[q for q in range(4,Q+1) if not good(V,P,q)]
    q0=max(bad,default=3)+1
    assert q0<=Q and good(V,P,q0)
    if q0>4:assert not good(V,P,q0-1)
    return q0,Q,C,R

def test():
    checks=0
    for h in range(2,5):
        A=arrangement(h);V=frequency_table(h,A,22)
        for q in range(4,23):
            actual=Counter(ray_size(h,(b-a,c-b,d-c)) for a,b,c,d in combinations(range(1,q+1),4))
            assert all(f[q]==actual[v] for v,f in V.items()) and all(v in V for v in actual)
            checks+=1
    print('independent four-set frequency tables:',checks)
    expected={2:8,3:16,4:24,5:36,6:46,7:62,8:77,9:95,10:109}
    for h,q0 in expected.items():
        v=certified_threshold(h);assert v[0]==q0
        print(h,*v)
    print('all exact thresholds and finite/tail certificates passed')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('h',nargs='*',type=int);p.add_argument('--test',action='store_true');args=p.parse_args()
    if args.test:test()
    for h in args.h:
        print(h,*certified_threshold(h),flush=True)
