#!/usr/bin/env python3
"""Exact binary Mahler digit rule and finite carry evaluator (Gaussian arithmetic)."""
from fractions import Fraction
from math import factorial
from functools import lru_cache
from verify_three_exact_agent141 import sequence, vp


def mul(a,b,M=None):
    z=(a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
    return z if M is None else tuple(x%M for x in z)


def power(a,n,M=None):
    z=(1,0)
    while n:
        if n&1:z=mul(z,a,M)
        n//=2;a=mul(a,a,M)
    return z


def divpi(a,s):
    for _ in range(s):
        x,y=a;assert (x+y)%2==0
        a=((x+y)//2,(y-x)//2)
    return a


def run_starts(n):
    return (n&~(n<<1)).bit_count()-(n&1)


def binary_rule(n):
    s=n.bit_count();low=n-s//2
    sharp=s%2==0 or (run_starts(n)+int(s//2%2==n%2))%2==1
    return low,sharp


def literal_test(N=1000):
    M=2**(N+30);row=sequence(2,N+1,M)[1:];counts=[0,0,0]
    for n in range(N+1):
        v=vp(row[0],2);low,sharp=binary_rule(n)
        assert v>=low and (v==low)==sharp,(n,v,low,sharp)
        counts[0 if n.bit_count()%2==0 else 1 if sharp else 2]+=1
        if n and n&(n-1)==0:assert v==n+1+int(n==4),(n,v)
        row=[(b-a)%M for a,b in zip(row,row[1:])]
    print('literal digit-law cases',N+1,counts,'PASS')


def ah_coeffs(K):
    a=[Fraction(1)]
    for n in range(1,K+1):
        a.append(sum(a[n-2**j] for j in range(n.bit_length()))/n)
        assert a[-1].denominator%2
    return a


def parameter_chain(m,J,P):
    """a_(m*2^j) mod 2^P, with exactly enough guard bits for divisions."""
    vals=[]
    for j in range(J+1):
        n=m*2**j;M=2**(P+J-j)
        if n==1:z=(-1,3)
        else:
            v=3*pow(2,n-1-j,M)*pow(m,-1,M)%M
            z=mul((v,0),power((0,1),n%4),M)
        for l,a in enumerate(vals):
            r=j-l;q=2**r
            t=power(a,q,M*q)
            assert all(x%q==0 for x in t)
            z=tuple((x-y//q)%M for x,y in zip(z,t))
        vals.append(tuple(x%M for x in z))
    return vals


@lru_cache(None)
def prepare(q,J):
    L=2*q;M=2**q;P=q+L+2
    # Dyadic factors to precision 2^q after division by pi.
    chain=parameter_chain(1,J,P)
    unit=[tuple(x%M for x in divpi(a,1)) for a in chain]
    for j,a in enumerate(chain):
        want=[(7,3),(1,3),(3,5)][j] if j<3 else (7,1)
        assert tuple(x%8 for x in a)==want
    e=ah_coeffs(2*L+1)
    coeff=[x.numerator*pow(x.denominator,-1,M)%M for x in e]
    pi=[power((1,1),i,M) for i in range(L)]
    # Non-dyadic factors: gap at least oddpart-1+2*j.
    ds=[]
    for m in range(3,L+1,2):
        K=(L-m)//2
        if K<0:continue
        vs=parameter_chain(m,K,P)
        for j,a in enumerate(vs):ds.append((m*2**j,m-1+2*j,a))
    # Enumerate only choices whose total gap is < L.  Their product
    # divided by pi^s(delta) is integral; keep enough guard bits for this.
    choices=[];G=2**P
    def rec(k,cost,delta,C):
        if k==len(ds):
            choices.append((delta,tuple(x%M for x in divpi(C,delta.bit_count()))));return
        d,g,a=ds[k]
        for t in range((L-1-cost)//g+1):
            f=e[t];w=f.numerator*pow(f.denominator,-1,G)%G
            prod=mul(power(a,t,G),(w,0),G)
            rec(k+1,cost+t*g,delta+t*d,mul(C,prod,G))
    rec(0,0,0,(1,0))
    # Combine choices with the same delta; discard zero residues.
    D={}
    for d,w in choices:
        z=D.get(d,(0,0));D[d]=tuple((x+y)%M for x,y in zip(z,w))
    D={d:w for d,w in D.items() if w!=(0,0)}
    mats=[]
    for u in unit:
        W=[mul(power(u,m,M),(coeff[m],0),M) for m in range(2*L+2)]
        # weight for carry c->d given bit+fixed-addend sum t
        mats.append([[[mul(W[t+2*d-c],pi[d],M) if 0<=t+2*d-c<len(W) else (0,0)
                       for d in range(L)] for c in range(L)] for t in (-1,0,1)])
    return L,M,D,mats


def carry_eval(n,q,J=None):
    if J is None:J=max(n.bit_length(),1)
    L,M,D,mats=prepare(q,J);out=(0,0)
    for delta,w in D.items():
        if delta>n:continue
        vec=[w]+[(0,0)]*(L-1)
        for j in range(J):
            t=((n>>j)&1)-((delta>>j)&1);mat=mats[j][t+1];v=[(0,0)]*L
            for c,a in enumerate(vec):
                if a==(0,0):continue
                for d,b in enumerate(mat[c]):
                    if b!=(0,0):v[d]=tuple((x+y)%M for x,y in zip(v[d],mul(a,b,M)))
            vec=v
        out=tuple((x+y)%M for x,y in zip(out,vec[0]))
    return out


def gaussian_test(N=150,q=3):
    """Independent exact recurrence for F_n=n![t^n]A(t)."""
    prev=(0,0);F=(1,0);fac=1;M=2**q;J=max(N.bit_length(),1)
    for n in range(N+1):
        s=n.bit_count();pow2=2**(n-s);odd=fac//pow2
        assert all(x%pow2==0 for x in F)
        u=divpi(tuple(x//pow2 for x in F),s)
        u=mul(u,(pow(odd,-1,M),0),M)
        assert carry_eval(n,q,J)==u,(n,u,carry_eval(n,q,J))
        assert (u[0]+u[1])%2==1
        x=mul((-1,2*n+3),F);y=mul((0,2*n),prev)
        prev,F=F,tuple(a+b for a,b in zip(x,y));fac*=n+1
    print('Gaussian carry evaluator vs exact differential recurrence',N+1,'precision',q,'PASS')


if __name__=='__main__':
    literal_test()
    gaussian_test()
    gaussian_test(100,4)
