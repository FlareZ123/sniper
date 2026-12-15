"""Exact checks for sparse-prefix and endpoint-local digit conductor."""
from fractions import Fraction as Q
from itertools import product
from math import comb
from collections import defaultdict

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def epword(C,shifts):
    a=[1]
    for s in shifts: a=mul(a,[C-s,s])
    return [Q(v,C**len(shifts)) for v in a]

def polyword(shifts):
    a=[1]
    for s in shifts: a=mul(a,[1,s])
    return a

def to_endpoint(C,p):
    N=len(p)-1; out=[Q(0)]*(N+1)
    for k,pk in enumerate(p):
        for j in range(k+1):
            out[j]+=Q(pk*comb(k,j)*(-1)**(k-j),C**k)
    return out

def reverse_carry(C,p):
    N=len(p)-1; pending=defaultdict(int); retained=[]
    for k,pk in enumerate(p):
        term=[pk]
        for _ in range(N-k): term=mul(term,[C,-(C-1)])
        for _ in range(k): term=mul(term,[-1,1])
        for j,v in enumerate(term): pending[N-j,0,j]+=v
    for b in range(N,0,-1):
        for a in range(N-b+1):
            j=N-a-b; q,r=divmod(pending[b,a,j],C)
            if r: retained.append((1,(0,)*a+(C-1,)*(b-1)+(C-r,)+(C,)*j))
            pending[b-1,a+1,j]+=q
            pending[b-1,a,j+1]+=(C-1)*q+max(r-1,0)
    ends=[pending[0,N-j,j] for j in range(N+1)]
    reconstructed=[0]*(N+1)
    for r,w in retained+[(h,(0,)*(N-j)+(C,)*j) for j,h in enumerate(ends)]:
        for k,v in enumerate(polyword(w)): reconstructed[k]+=r*v
    assert reconstructed==p
    f=to_endpoint(C,p)
    for j in range(N+1):
        charge=sum((r*epword(C,w)[j] for r,w in retained),Q(0))
        assert 0<=charge<Q((2*j+1)*C,C-1)
        if j==0: assert charge<1
        assert f[j]-charge==ends[j]
        if j==0 and f[j]>=0 or f[j]>=Q((2*j+1)*C,C-1)-1: assert ends[j]>=0
    return ends,retained

def main():
    scalar=0; carry=0; word_count=0
    for C,N,k in product(range(2,11),range(1,13),range(1,7)):
        h=k+1; L=(C-1).bit_length(); s=4*h*(N*L+(h-1).bit_length()+2)
        assert (s*C**N+1)**h<2**s
        scalar+=1
    for C,N in product(range(2,11),range(1,13)):
        for j in range(N+1):
            s=Q(0)
            for b in range(1,N+1):
                s+=sum((Q(comb(b,k)*(C-1)**k,C**b) for k in range(min(b,j)+1)),Q(0))
            assert (C-1)*s<C*j+1
            s=Q(0)
            for b in range(N):
                a=[Q(comb(b,k)*(C-1)**k,C**b) for k in range(min(b,j)+1)]
                s+=sum(a)+sum(a[:j])
            assert s<Q((2*j+1)*C,C-1)
            scalar+=1
    for C,N in product(range(2,5),range(1,5)):
        for w in product(range(C+1),repeat=N):
            f=epword(C,w)
            assert f==to_endpoint(C,polyword(w)) and sum(f)==1 and min(f)>=0
            assert (f[-1]==0)==(0 in w)
            for i,a in enumerate(w):
                if 0<a<C:
                    p=polyword(w); p0=polyword(w[:i]+(0,)+w[i+1:]); pC=polyword(w[:i]+(C,)+w[i+1:])
                    assert all(C*x==(C-a)*y+a*z for x,y,z in zip(p,p0,pC))
                    for copies in range(2,C+2):
                        q,r=divmod(copies*a,C)
                        digit=polyword(w[:i]+(r,)+w[i+1:])
                        assert copies-q-bool(r)>=0
                        assert all(copies*x==(copies-q-bool(r))*y+q*z+bool(r)*b for x,y,z,b in zip(p,p0,pC,digit))
            word_count+=1
    for C,N in product(range(2,8),range(1,7)):
        for seed in range(10):
            p=[(seed*17+k*13+k*k*7)%29-14 for k in range(N+1)]
            reverse_carry(C,p); carry+=1
    for N in range(3,12):
        p=[1,2,2]+[0]*(N-2)
        for j in range(2,N):
            w=(0,)*(N-j)+(2,)*j
            for k,v in enumerate(polyword(w)):p[k]+=10**9*v
        f=to_endpoint(2,p)
        assert f[0]==Q(1,2) and f[1]==0 and f[-1]==0
        assert all(v>=10**9 for v in f[2:-1])
        for w in product(range(3),repeat=N):
            e=epword(2,w)
            if e[0]>0 and e[1]==0: assert w==(0,)*N and e[0]==1
    print(f'PASS: {scalar} exact inequalities; {word_count} word checks; {carry} signed reverse carries; 9 high-reserve nonsaturation examples')
if __name__=='__main__':main()
