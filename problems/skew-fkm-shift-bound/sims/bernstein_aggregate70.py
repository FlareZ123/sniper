"""Aggregate exact Bernstein checker for the near-diagonal theorem.
No numerical rounding: all words, residues, quotient and conductor checked in Z.
"""
from fractions import Fraction as F
from math import comb, factorial
from UniformMiddle3 import residues, polyword
from bernstein_four_run70 import bernstein
from bernstein_mixed70 import split

def lin(a,x,y):
    # Multiply by x+y*z.
    if not a:
        return []
    out=[0]*(len(a)+1)
    for i,v in enumerate(a):
        out[i]+=x*v
        out[i+1]+=y*v
    return out

def add(a,b):
    if len(a)<len(b):
        a.extend([0]*(len(b)-len(a)))
    for i,v in enumerate(b):
        a[i]+=v
    return a

def part(r,s,c):
    """Same exact recurrence, incrementally build each rising product."""
    C=comb(r+s,s)
    for i in range(1,c+1):
        C*=r+s+i
    n=r+s
    U=[F(0)]*(c+1)
    v=F(1,comb(s+c,c));L=[1];fac=1
    for i in range(c+1):
        z=v/fac
        for j,a in enumerate(L):
            U[j]+=z*a
        if i<c:
            L=lin(L,i,1);fac*=i+1;v*=F(s+i,i+1)
    V=[F(s,n)]+[F(0)]*c
    A=[-1,1];den=r+1
    for i in range(c):
        alpha=F(r+i,n+i+1)
        V=[alpha*x for x in V]
        b=F(s,den*(n+i+1))
        for j,a in enumerate(A):
            V[j]+=b*a
        A=lin(A,r+i,1)
        den*=r+i+2
    P=[C*(a-b) for a,b in zip(U,V)]
    assert all(v.denominator==1 for v in P)
    return C,[v.numerator for v in P]

def radix_num(H,bases,k,u,K):
    """Sum actual digit-word numerators in Bernstein form by reverse Horner.
    First u offsets have negative sign; remaining offsets have positive sign.
    """
    ds=[]
    for base in bases:
        assert base>=1
        H,d=divmod(H,base)
        ds.append(d)
    A=[H];D=[1]
    count=int(H>0)
    for i in range(len(bases)-1,-1,-1):
        s=-1 if i<u else 1
        a=k+s*bases[i]
        assert 0<=a<=K
        A=lin(A,a,K-a)
        if ds[i]:
            a=k+s*ds[i]
            assert 0<=a<=K
            A=add(A,lin(D,a,K-a))
            count+=1
        a=k+s
        assert 0<=a<=K
        D=lin(D,a,K-a)
    return A,count

def homog_eval(a,k,d):
    v=a[-1];p=d
    for x in reversed(a[:-1]):
        v=v*(-k)+x*p
        p*=d
    return v

def regular(num,H,k,K,alt):
    """Divide the exact transformed numerator-minus-residue polynomial."""
    d=K-k;c=len(num)-2
    assert homog_eval(num,k,d)==H*K**(c+1)
    a=[x-H*y for x,y in zip(num,alt)]
    out=[0]*(c+1)
    if k==0:
        assert a[0]==0
        for j in range(c+1):
            out[j],rem=divmod(a[j+1],K);assert rem==0
    else:
        for j in range(c+1):
            out[j],rem=divmod(a[j]-(d*out[j-1] if j else 0),k)
            assert rem==0
        assert a[c+1]==d*out[c]
    return out

def construct(r,s,c,near):
    S,R=min(r,s),max(r,s)
    if near:
        assert c>=512 and S>=c+2
        margin=32*(c+1)
    else:
        assert c>=10 and S>=2*(c+2)
        margin=32
    K=R-1+int(r==s and c%2==0)
    C,P=part(r,s,c)
    b=bernstein(P,K);orig=b[:];rec=[0]*(c+1)
    alt=[(-1)**j*comb(c+1,j) for j in range(c+2)]
    count=0;Kpow=K**(c+1)
    for k,H in residues(r,s,c):
        d=K-k;rem=H
        num=[0]*(c+2)
        if k:
            mix=split(c,k,K,H)
            for u,m,a in mix:
                mm=m.numerator//m.denominator
                rem-=mm*a
                num[u]+=mm*Kpow
                count+=int(mm>0)
            u,_,mx=max(mix,key=lambda z:z[2])
            assert 0<=rem<len(mix)*mx
        else:
            u=0
        tail,nn=radix_num(rem,[k]*u+[d]*(c+1-u),k,u,K)
        num=add(num,tail);count+=nn
        q=regular(num,H,k,K,alt)
        b=[z-v for z,v in zip(b,q)]
        rec=add(rec,q)
    assert b[0]>0
    core=bernstein(polyword(range(c)),K)
    assert all(margin*factorial(c)*b[j]>=C*core[j] for j in range(1,c+1)),(r,s,c,"margin")
    assert all(2*b[j]>c*(c+1)*K**c for j in range(1,c+1))
    print("RESERVES PASS",r,s,c,"pole word types",count,flush=True)
    for i in range(c+1):
        a,rem=divmod(b[i],K**i)
        assert rem==0 and a>=0 and not any(b[:i])
        tail,nn=radix_num(a,[K]*(c-i),0,0,K)
        q=[0]*i+[K**i*v for v in tail]
        b=[z-v for z,v in zip(b,q)]
        rec=add(rec,q);count+=nn
        assert b[i]==0
    assert not any(b) and rec==orig
    return count

def main():
    for c in (10,16,32):
        S=2*(c+2)
        print("PASS",S,S,c,construct(S,S,c,False),flush=True)
    for r,s,c in [(514,514,512),(515,515,513),(514,642,512)]:
        print("NEAR PASS",r,s,c,construct(r,s,c,True),flush=True)
    print("ALL AGGREGATE PASS",flush=True)
if __name__=="__main__":
    main()
