#!/usr/bin/env python3
"""Independent integer recurrence, Witt parameters, and fixed-precision carry DP."""
from fractions import Fraction
from functools import lru_cache

def mul(a,b,mod=None):
    z=(a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
    return z if mod is None else (z[0]%mod,z[1]%mod)

def add(a,b,mod=None):
    z=(a[0]+b[0],a[1]+b[1])
    return z if mod is None else (z[0]%mod,z[1]%mod)

def gp(a,n,mod=None):
    z=(1,0)
    while n:
        if n&1: z=mul(z,a,mod)
        a=mul(a,a,mod); n//=2
    return z

def divpi(a):
    return ((a[0]+a[1])/2,(a[1]-a[0])/2)

def v2(x):
    if not x: return float('inf')
    return (abs(x)&-abs(x)).bit_length()-1

def vp(a):
    r=min(v2(a[0]),v2(a[1]))
    if r==float('inf'): return r
    return 2*r+int((a[0]>>r)&1 and (a[1]>>r)&1)

def runs(n): return (n & ~(n<<1)).bit_count()

def integer_B(k, N):
    q=2*k+1; a,b=(1,0),(0,0)
    for n in range(N+1):
        yield a
        a,b=add(mul((-1,2*n+q),a),mul((0,2*n),b)),a

def check_formula(k,N):
    counts=[0,0,0]
    for n,B in enumerate(integer_B(k,N)):
        s=n.bit_count(); w=2*n-s
        assert vp(B)==w,(k,n,B,w,vp(B))
        a=mul((1,-1),mul(gp((0,1),k),B))[0]
        v=v2(a); lower=n-s//2
        A=(s+runs(n)+(k%2==0)*(n%2))%2
        eq=(s%2==0 or A==(s//2+k)%2)
        assert v>=lower and (v==lower)==eq,(k,n,v,lower,A)
        counts[0 if s%2==0 else 1 if eq else 2]+=1
    return counts

def red(a,mod):
    a=tuple(Fraction(t) for t in a)
    assert all(t.denominator%2 for t in a),a
    return tuple(t.numerator*pow(t.denominator,-1,mod)%mod for t in a)

@lru_cache(None)
def artin_hasse(L):
    e=[Fraction(1)]
    for l in range(1,L+1):
        e.append(sum(e[l-(1<<j)] for j in range(l.bit_length()))/l)
    assert all(x.denominator%2 for x in e)
    return e

@lru_cache(None)
def remainder(k,D):
    q=2*k+1; M=2*D; mod=1<<D; L=6*M+3
    A={m:mul(gp((0,1),m),(Fraction(q*2**(m-1)),0))
       for m in range(3,L+1) if m&(m-1)}
    r=[(Fraction(1),Fraction(0))]
    for n in range(1,L+1):
        z=(Fraction(0),Fraction(0))
        for m,a in A.items():
            if m<=n: z=add(z,mul(a,r[n-m]))
        r.append((z[0]/n,z[1]/n))
    out=[]
    for d,a in enumerate(r):
        for j in range(d.bit_count()): a=divpi(a)
        x=red(a,mod)
        if x!=(0,0):out.append((d,x))
    return out

def witt(k,D,J):
    # All v_j=u_j/pi are Gaussian units. Even powers of representatives
    # mod 2^D are exact mod 2^(D+1), enough for the final division by pi.
    q=2*k+1; mod=1<<D; work=mod*2; v=[(k%mod,(k+1)%mod)]
    for j in range(1,J):
        exponent=(1<<j)-1-j
        a=0 if exponent>=D+1 else q*(1<<exponent)*(-1 if j==1 else 1)
        b=0
        for l in range(1,j+1):
            exponent=(1<<(l-1))-l
            if exponent>=D+1:break
            u=gp(v[j-l],1<<l,work)
            coeff=mul(gp((0,1),1<<(l-1),work),(1<<exponent,0),work)
            z=mul(coeff,u,work)
            a=(a-z[0])%work; b=(b-z[1])%work
        assert (a+b)%2==0
        v.append((((a+b)//2)%mod,((b-a)//2)%mod))
    return v

def normalized(k,n,D):
    mod=1<<D; M=2*D
    J=max(n.bit_length(),(6*M+3).bit_length())+1
    vs=witt(k,D,J)
    e=artin_hasse(2*M-1)
    ee=[red((x,0),mod) for x in e]
    pp=[gp((1,1),c,mod) for c in range(M)]
    transitions=[]
    for j in range(J):
        trans={}
        pows=[mul(ee[l],gp(vs[j],l,mod),mod) for l in range(2*M)]
        for b in (0,1):
            for d in (0,1):
                for c in range(M):
                    row=[]
                    for cp in range(M):
                        l=b+2*cp-c-d
                        if l<0:continue
                        z=mul(pp[cp],pows[l],mod)
                        if z!=(0,0):row.append((cp,z))
                    trans[b,d,c]=row
        transitions.append(trans)
    total=(0,0)
    for d,r in remainder(k,D):
        if d>n:continue
        cur={0:r}
        for j in range(J):
            b=(n>>j)&1; bit=(d>>j)&1; nxt={}
            for c,u in cur.items():
                for cp,z in transitions[j][b,bit,c]:
                    nxt[cp]=add(nxt.get(cp,(0,0)),mul(u,z,mod),mod)
            cur={c:z for c,z in nxt.items() if z!=(0,0)}
            if not cur:break
        total=add(total,cur.get(0,(0,0)),mod)
    return total

def check_dp(k,N,D):
    fact=1; mod=1<<D
    for n,B in enumerate(integer_B(k,N)):
        if n:fact*=n
        a=(Fraction(B[0],fact),Fraction(B[1],fact))
        for j in range(n.bit_count()):a=divpi(a)
        assert normalized(k,n,D)==red(a,mod),(k,n,D,normalized(k,n,D),red(a,mod))

def main():
    for k in range(6):
        print('formula',k,check_formula(k,1500),flush=True)
    for D in (1,2,3,4):
        for k in (0,1,2,3):
            check_dp(k,64,D)
        print('carry DP mod',1<<D,'passed',flush=True)
    for D in range(1,9):
        v=witt(1,D,150)
        assert len(set(v[-10:]))==1
        print('Witt stabilization',D,v[-1],flush=True)
    print('large-index normalized unit',normalized(1,(1<<1000)+(1<<13)+1,4),flush=True)

if __name__=='__main__':main()
