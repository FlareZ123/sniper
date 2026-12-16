#!/usr/bin/env python3
"""Independent exact maximum-lower-part audit of arXiv:2611.38934 Conj 10.1.
No external libraries. The recurrence uses original part weights, not the
fixed-length partition-type table from the candidate proof.
"""
from math import pi


def part(n, allowed):
    p = [1] + [0]*n
    for k in allowed:
        for j in range(k,n+1):
            p[j] += p[j-k]
    return p


def advance(f, p, q, d=2):
    # x^d (1+x^p)(1-x^q) f; ascending in f is immaterial.
    n = len(f)-1
    z = [0]*d + f[:n-d+1]
    for i in range(d+p,n+1): z[i] += f[i-d-p]
    for i in range(d+q,n+1): z[i] -= f[i-d-q]
    for i in range(d+p+q,n+1): z[i] -= f[i-d-p-q]
    return z


def counts(N):
    E = part(N, range(2,N+1,2))
    O = part(N, range(3,N+1,2))
    A = [0]*(N+1)
    B = [0]*(N+1)
    f = [0]*3 + [E[i]-(E[i-2] if i>=2 else 0) for i in range(N-2)]
    for a in range(1,(N-1)//2+1):
        A = [x+y for x,y in zip(A,f)]
        f = advance(f,2*a+1,2*a+2)
    f = [0]*2+O[:-2]
    for a in range(1,N//2+1):
        B = [x+y for x,y in zip(B,f)]
        f = advance(f,2*a,2*a+1)
    return A,B,E,O


def literal(n):
    """Independent brute enumeration of ordinary partitions, for small n."""
    def gen(m,lo=2):
        if m==0:
            yield ()
        for i in range(lo,m+1):
            for t in gen(m-i,i): yield (i,)+t
    a=b=0
    for t in gen(n):
        e=[i for i in t if i%2==0]; o=[i for i in t if i%2]
        if o and len(o)==len(set(o)) and (not e or max(o)<min(e)): a+=1
        if e and len(e)==len(set(e)) and (not o or max(e)<min(o)): b+=1
    return a,b


def even_marker_audit():
    exc=[]
    for l in range(2,9):
        exc.append((l,0,l*(l+1)//2))
        r=1
        while l*(l+1)//2+2*r*l+r<5*l+4*r:
            exc.append((l,r,l*(l+1)//2+2*r*l+r)); r+=1
    exc.sort(key=lambda t:(t[0]+2*t[1],t[0]))
    thresholds=[]
    for e,(l,r,f) in enumerate(exc):
        t=l+2*r; M=50+3*e
        assert t<15<M and M%3==2
        assert f<M
        C=[15+(M-f+i-1)//i for i in range(1,t+1)]
        for i,c in enumerate(C,1):
            s=f+c*i-M-15*i
            assert 0<=s<i
        thresholds.append(f+1+sum(i*(c-1) for i,c in enumerate(C,1)))
    assert len(exc)==17 and max(thresholds)==2457
    return len(exc),max(thresholds)


def coefficients(k,N):
    # Independent recursive largest allowed part computation.
    old=[1]+[0]*N
    for h in range(1,k+1):
        new=[]
        for j in range(N+1): new.append(old[j]+(new[j-h] if j>=h else 0))
        old=new
    return old


def odd_reduced_audit():
    # Relative shift from the B baseline, P_k times bracket. The unbounded
    # marker-pair part is evaluated directly by enumerating their multiplicities.
    total=0
    for s in range(16,64,2):
        k={16:9,18:6,20:5,22:4,24:4,26:4}.get(s,3)
        K=k*(k+1)//2-1; L=s+2; T=3*(k-1)*(L+K)
        p=coefficients(k,T-1)
        a=s//2-5; d=a+2
        def P(j): return p[j] if j>=0 else 0
        for j in range(T):
            pos=sum(P(j-u*(s+1)-v*L) for u in range(j//(s+1)+1)
                    for v in range((j-u*(s+1))//L+1))
            assert pos-P(j-d)-P(j-a)+P(j-a-s)>=0,(s,j)
        total+=T
    tails=[]
    for s in range(2,16,2):
        a=s//2-5; c=max(0,-a); k=s; L=s+2
        b=3*L//2-1
        tails.append(b+3*(k-1)*(L+c+k*(k+1)//2-1))
    assert max(tails)==4703
    return total,max(tails)


def main():
    N=9405
    A,B,E,O=counts(N)
    for n in range(31):
        assert (A[n],B[n])==literal(n),(n,A[n],B[n],literal(n))
    ec,et=even_marker_audit()
    oc,ot=odd_reduced_audit()
    for m in range(et):
        assert B[2*m]+O[2*m]<=E[2*m],m
        if m>=4: assert A[2*m]+E[2*m]>B[2*m]+O[2*m]
    for m in range(8,ot): assert B[2*m+1]>A[2*m+1],m
    print(f'PASS: {ec} exceptional marker types, threshold {et}; {oc} reduced coefficients, odd threshold {ot}')
    print(f'PASS: all {et} even BW stronger-bound checks (m=0..{et-1}); {ot-8} odd A inequalities (m=8..{ot-1}); literal enumeration n=0..30')
    print('n even_ratio/n^.25 odd_ratio/n^.25; predicted',2*3**.25/pi,3**.25/4)
    for n in [100,1000,4000,9404]:
        print(n,(A[n]+E[n])/(B[n]+O[n])/n**.25,B[n+1]/A[n+1]/(n+1)**.25)

if __name__=='__main__': main()
