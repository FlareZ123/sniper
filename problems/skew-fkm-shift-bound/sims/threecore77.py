#!/usr/bin/env python3
"""Exact sharp-cap constructor for (r+1,4,1^(s-1))/(1)."""
from fractions import Fraction as F
from math import comb, prod

def rising(t,n):
    return prod(range(t,t+n))

def fr(t,n):
    return comb(t+n-1,n) if t else int(n==0)

def coeff(shifts):
    a=[1]
    for x in shifts:
        out=[0]*(len(a)+1)
        for i,c in enumerate(a): out[i]+=c*x;out[i+1]+=c
        a=out
    return a

def divshift(a,k):
    q=[0]*(len(a)-1)
    q[-1]=a[-1]
    for i in range(len(q)-2,-1,-1):q[i]=a[i+1]-k*q[i+1]
    return q,a[0]-k*q[0]

def digits(value,base,d):
    if value<0 or base<1:raise ValueError((value,base,d))
    if base==1:return [(value,(1,)*d)] if value else []
    q=value; terms=[]
    for j in range(d):
        q,digit=divmod(q,base)
        if digit: terms.append((1,(base,)*j+(1,)*(d-1-j)+(digit,)))
    if q:terms.append((q,(base,)*d))
    assert sum(c*prod(xs) for c,xs in terms)==value
    return terms

def parameters(r,s):
    q=r+s;n=q+1;p=(q+2)*(q+3);B=comb(q,s)
    u=F(s,r+1)+F(r,s+1);mu=F(r*s,q)
    den=(s+1)*(s+2)*(s+3)
    Q=[-F(s*(s+5),den),-F(2*s**3+12*s*s+16*s+27,3*den),-F(s**3+5*s*s+9*s+3,den),-F(s*(s+4),3*(s+1)*(s+3))]
    D=q-u;M=1+u-mu
    A=[r*s*comb(r-1,k)*comb(s-1,k) for k in range(min(r,s))]
    c=[p*(B*(M+n*Q[0])+F(sum((3-k)*v for k,v in enumerate(A)),2)),p*(B*(D+F(3,2)*M+n*Q[1])+F(sum(A),2)),p*B*(F(3,2)*D+M/2+n*Q[2]),p*B*(D/2+n*Q[3])]
    assert all(x.denominator==1 for x in c),(r,s,c)
    H=[p*a*(k-1)*(k-2)//2 for k,a in enumerate(A)]
    return [int(x) for x in c],H

def construct(r,s, check=True):
    K=max(r,s,4)-1;c,H=parameters(r,s);res=[];rem=c[:]
    for k,h in enumerate(H):
        base=K if k==0 else k
        if not h:continue
        for w,ds in digits(h,base,4):
            xs=ds if k==0 else tuple(k-x for x in ds)
            poly,rr=divshift(coeff(xs),k)
            if check:assert rr==prod(x-k for x in xs) and rr>0 and all(0<=x<=K for x in xs)
            rem=[a-w*b for a,b in zip(rem,poly)];res.append((k,w,xs))
    if check:
        got=[0]*len(H)
        for k,w,xs in res:got[k]+=w*prod(x-k for x in xs)
        assert H==got
    f=rem[:];out=[]
    for d in range(3,0,-1):
        if f[0]<0:return False,(r,s,'constant',d,rem,f)
        for w,xs in digits(f[0],K,d):
            pc=coeff(xs);f=[a-w*b for a,b in zip(f,pc)];out.append((w,(0,)*(3-d)+xs))
        assert f[0]==0
        f=f[1:]
    if f[0]<0:return False,(r,s,'leading',rem,f)
    if f[0]:out.append((f[0],(0,0,0)))
    if check:
        recovered=[0]*4
        for w,xs in out:
            assert w>=0 and len(xs)==3 and all(0<=x<=K for x in xs)
            recovered=[a+w*b for a,b in zip(recovered,coeff(xs))]
        assert recovered==rem
    return True,(res,out,rem)

def literal_count(r,s,t):
    # Independent enumeration by the three ordered core labels; count A-prefix constraints by nested sums.
    if not t:return 0
    total=0
    for a in range(1,t+1):
        bchain=fr(t,s)-fr(t-a,s)
        for b in range(a,t+1):
            for c in range(b,t+1):
                top=0
                for x in range(1,a+1):
                    for y in range(x,b+1):
                        for z in range(y,c+1):top+=fr(t-z+1,r-3)
                total+=bchain*top
    return total

def fast_count(r,s,t):
    # General single-row-core identity, b=3.
    return sum((fr(t,s)-fr(u,s))*(fr(t,r)*fr(u+1,2)-fr(t+1,2)*fr(u,r)) for u in range(t))

def eval_words(r,s,t,data):
    res,out,rem=data; common=rising(t,r)*rising(t,s)
    return sum(w*(common//(t+k))*prod(t+x for x in xs) for k,w,xs in res)+common*sum(w*prod(t+x for x in xs) for w,xs in out)

if __name__=='__main__':
    import sys,time
    R=int(sys.argv[1]) if len(sys.argv)>1 else 128
    bad=[];n=0;start=time.time()
    for r in range(3,R):
        for s in range(1,R):
            good,data=construct(r,s,True)
            if not good:bad.append(data)
            n+=1
        if r%16==0:print('row',r,'bad',len(bad),'elapsed',round(time.time()-start,1),flush=True)
    print(n,'pairs; bad',len(bad),bad[:30])
    assert not bad
    from math import factorial
    checks=0;literal=0
    for r in range(3,min(12,R)):
        for s in range(1,min(12,R)):
            good,data=construct(r,s,True)
            if not good:continue
            for t in range(1,r+s+4):
                assert eval_words(r,s,t,data)==factorial(r+s+3)*fast_count(r,s,t),(r,s,t)
                checks+=1
            for t in range(1,5):
                assert fast_count(r,s,t)==literal_count(r,s,t),(r,s,t)
                literal+=1
    print(checks,'full-word comparisons; ',literal,'independent literal enumeration comparisons')
