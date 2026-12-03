#!/usr/bin/env python3
"""Independent fixed-length audit and short all-order Conj.10.3 certificates."""
from fractions import Fraction


def partitions_by_largest(T, N):
    p = [1] + [0]*N
    out = [p[:]]
    for t in range(1,T+1):
        for m in range(t,N+1):
            p[m] += p[m-t]
        out.append(p[:])
    return out


def marker_exceptions():
    # Slack increases in t; at t=2r it is 2r^2-7r-2, positive for r>=4.
    ex=[]
    for r in range(1,4):
        t=2*r
        while (2*r+1)*t-2*r*r < 2*t+5*r+2:
            ex.append((r,t,(2*r+1)*t-2*r*r)); t+=1
    assert ex == [(1,2,4),(1,3,7),(1,4,10),(1,5,13),(1,6,16),
                  (1,7,19),(1,8,22),(2,4,12),(2,5,17),(2,6,22),(3,6,24)]
    return ex


def polynomial_certificate():
    # H=P7 + x^8/(1-x)*P7 + x^16 P8 + x^18 P9 -5 sum x^f P_t.
    # N=(1-x)*prod_{j=1}^9(1-x^j)*H is a polynomial.
    T=9; M=100
    terms=[(7,0,1,0),(7,8,1,1),(8,16,1,0),(9,18,1,0)]
    terms += [(t,f,-5,0) for r,t,f in marker_exceptions()]
    N=[0]*(M+1)
    for k,f,s,e in terms:
        a=[0]*(M+1); a[f]=s
        factors=list(range(k+1,T+1))+[1]*(1-e)
        assert f+sum(factors)<=M
        for j in factors:
            for i in range(M,j-1,-1): a[i]-=a[i-j]
        N=[u+v for u,v in zip(N,a)]
    c=1+max(i for i,v in enumerate(N) if v<0)
    chain=[c]
    a=N[:]
    for j in [1]+list(range(1,T+1)):
        for i in range(j,M+1): a[i]+=a[i-j]
        while c+j<=M+1 and min(a[c:c+j])<0: c+=1
        assert c+j<=M+1
        chain.append(c)
    assert all(v>=0 for v in a[:c])
    assert [i for i in range(c) if a[i]==0]==[4,7]
    print('H nonnegative all orders: numerator degree',max(i for i,v in enumerate(N) if v),
          'tail starts',chain,'finite zeroes', [i for i in range(c) if a[i]==0])
    print('H numerator nonzero coefficients:',[(i,v) for i,v in enumerate(N) if v])
    return a


def half_counts(M):
    # Direct type counts, entirely separate from Agent37's max-lower recursion.
    P=partitions_by_largest(M,M)
    A=[0]*(M+1); C=[0]*(M+1)
    for t in range(M+1):
        for r in range(t//2+1):
            g=t+2*r*r
            if g>M: break
            row=P[t]
            for m in range(g,M+1): C[m]+=row[m-g]
            if r:
                f=(2*r+1)*t-2*r*r
                for m in range(f,M+1): A[m]+=row[m-f]
    return P[M],A,C


def bw_counts(N):
    # For l distinct evens and k unrestricted odds, t=l+k, fixed type count
    # [q^(n-w)] P_t(q^2); wX=k+l(l+1), wY=(2l+1)k+l(l+1).
    # At t>=N//2 P_t already contains all needed coefficients.
    P=partitions_by_largest(N//2,N//2)
    X=[0]*(N+1); Y=[0]*(N+1)
    for t in range(N+1):
        row=P[min(t,N//2)]
        for l in range(t+1):
            k=t-l; w=k+l*(l+1)
            if w>N: break # w=t+l^2
            v=w+2*l*k
            for j,n in enumerate(range(w,N+1,2)): X[n]+=row[j]
            for j,n in enumerate(range(v,N+1,2)): Y[n]+=row[j]
    return X,Y


def distinct(N):
    # Euler's odd-parts interpretation, independent of fixed types.
    d=[1]+[0]*N
    for k in range(1,N+1,2):
        for n in range(k,N+1): d[n]+=d[n-k]
    return d


def literal(n,nonunitary=False):
    def gen(m,lo):
        if m==0: yield ()
        for a in range(lo,m+1):
            for s in gen(m-a,a): yield (a,)+s
    x=y=0
    for p in gen(n,2 if nonunitary else 1):
        e=[i for i in p if i%2==0]; o=[i for i in p if i%2]
        if nonunitary:
            if len(o)==len(set(o)):
                if o and (not e or max(o)<min(e)): x+=1
                if not o or not e or max(e)<min(o): y+=1
        elif len(e)==len(set(e)):
            if not e or not o or max(o)<min(e): x+=1
            if not e or not o or max(e)<min(o): y+=1
    return x,y


def main():
    polynomial_certificate()
    p,A,C=half_counts(1533)
    assert all(p[m]>=5*A[m] and C[m]>=6*A[m] and C[m]>5*A[m] for m in range(1,1534))
    assert [m for m in range(1,1534) if p[m]==5*A[m]]==[4,7]
    assert [m for m in range(1,1534) if C[m]==6*A[m]]==[4]
    for m in range(16): assert (A[m],C[m])==literal(2*m,True)
    print('Independent original even finite range 1..1533 PASS; literal 0..30; sharp equality m=4')
    d=distinct(2090)
    R=Fraction(d[110],d[111]); L=5
    assert R==Fraction(1004544,1087744)
    s=sum(R**(l*(l+1)) for l in range(L+1))
    assert s>5-2*R
    print('new BW exact tail n>=141: R=',R,'sum=',float(s),'bound=',float(5-2*R))
    R0=Fraction(d[1999],d[2000]); assert sum(R0**(l*(l+1)) for l in range(10))>6
    X,Y=bw_counts(2089)
    assert X[23]>2*Y[23] and all(X[n]>2*Y[n] for n in range(25,2090))
    assert X[22]<2*Y[22] and X[24]<2*Y[24]
    for n in range(26): assert (X[n],Y[n])==literal(n)
    assert all(Y[n]<=2*d[n] for n in range(3,2090))
    print('Independent original BW finite range 23,25..2089 PASS; literal 0..25')
    print('BW n=22..25:',[(n,X[n],Y[n]) for n in range(22,26)])

if __name__=='__main__': main()
