#!/usr/bin/env python3
"""Integer certificate for 14 <= n <= 35, assuming the count reduction.
Run without -O. No solver, numerical LP, random search, or full-word census.
"""
from itertools import combinations


def compressed(p, q):
    """All two-symbol skeletons; return (a,b,v,B,R,Ereverse)."""
    out = []
    for cp in combinations(range(p+q), p):
        cs = set(cp)
        c = l = v = 0
        h = []; k = []
        for t in range(p+q):
            c += t in cs; l += t not in cs
            h.append(min(c,p-1)-l)
            k.append(min(l,q-1)-c)
            v += (t not in cs and k[-1] > 0)
            if t == cp[-2]: a = l
            if t == cp[-1]: b = l
        j = [max(h[t:]) for t in range(p+q)]
        jr = [max(k[t:]) for t in range(p+q)]
        B = sum(j[t]-h[t] for t in range(p+q) if t not in cs)-sum(h[t] for t in cs)
        R = sum((1 if t<cp[-2] else 0 if t<cp[-1] else -1)-k[t] for t in range(p+q))
        E = sum(jr[t]-k[t] for t in range(p+q))
        out.append((a,b,v,B,R,E))
    return out

P = {(p,q):compressed(p,q) for p in range(4,8) for q in range(p-1,p+2)}
T = {(p,q,lam):[max(B-lam*v for a,b,v,B,R,E in rows if a==i) for i in range(q+1)]
     for (p,q),rows in P.items() for lam in range(11)}


def upper(p, groups, X, lam):
    """Groups (q,count,min a,max a); relax telescoping increments."""
    base = mn = mx = 0; inc = []
    for q,k,lo,hi in groups:
        if not k: continue
        if lo>hi: return -10**9
        vals = T[p,q,lam if q==p+1 else 0]
        base += k*vals[lo]; mn += k*lo; mx += k*hi
        inc.extend((vals[i+1]-vals[i],k) for i in range(lo,hi))
    if not mn<=X<=mx: return -10**9
    rem = X-mn
    for value,k in sorted(inc,reverse=True):
        take = min(rem,k); base += take*value; rem -= take
    assert rem==0
    return base+lam*p*p


def cases(N):
    for p in range(4,8):
        a=p-1; r=p-2
        for M in range(max(a*N,4*N+3-p), min((p+1)*N,6*N+p+3)+1):
            m=M+p; delta=M-p*N
            for L in range(max(0,-delta),min(N,(N-delta)//2)+1):
                H=L+delta; S=N-L-H
                for X in range(M+1):
                    A=N*a*M-(M*(M+1)+X*(X-1))//2
                    if A>N*a*a+p*(M-a*N):continue
                    t=X+a
                    if S and 2*t>m+a*a+2:continue
                    if H and X>p*p-p+2:
                        if X>M-3*H or 6*X+9*H>4*M+2*a*a-2*p+9 or 3*t>2*m+a*a-3:continue
                        if not S and X>r*H+a*L:continue
                    if L:
                        if t>a*a and X<a*L:continue
                        if r*L>a*a+1:
                            if 3*(r*L+r-1)>2*m+r*r:continue
                            if r*L+2*X>2*M-p+r*r+6:continue
                    groups=((a,L,a if t>a*a else 0,a),(p,S,0,p),
                            (p+1,H,0,r if X>p*p-p+2 else p+1))
                    if A>min(upper(p,groups,X,lam) for lam in range(11)):continue
                    yield p,M,L,S,H,X,A


def coupled_upper(groups, X, Z, Q):
    """Integer dual bound with both center cut counts and positive-height budget.
    Coordinate search only chooses multipliers; every tested value is a valid bound.
    """
    sets=[]
    for q,k,lo,hi in groups:
        if not k:continue
        rows=[(a,b,v if q==5 else 0,B) for a,b,v,B,R,E in P[4,q]
              if lo<=a<=hi and not(q==4 and a>=3 and (R<Q+1 or E<Q+1))]
        if not rows:return -10**9
        sets.append((k,rows))
    def val(u,w,lam):
        return u*X+w*Z+16*lam+sum(k*max(B-u*a-w*b-lam*v for a,b,v,B in rows) for k,rows in sets)
    u=w=lam=0; best=val(u,w,lam)
    for _ in range(8):
        old=best
        best,u=min((val(i,w,lam),i) for i in range(-10,11))
        best,w=min((val(u,i,lam),i) for i in range(-10,11))
        best,lam=min((val(u,w,i),i) for i in range(11))
        if best>=old:break
    return best


def check(N):
    candidates=list(cases(N)); split=checks=0
    for p,M,L,S,H,X,A in candidates:
        assert p==4 and X>14 and X+3>9
        m=M+4; t=X+3
        for S0 in range(S+1):
            K=3*H+2*S0
            if K*t+K*(K+1)//2>H*(2*m+12)+S0*(m+11) or K>M-X:continue
            for S4 in range(S-S0+1):
                S3=S-S0-S4
                if S3+S4 and 2*X>M+8:continue
                groups=((3,L,3,3),(4,S0,0,2),(4,S3,3,3),(4,S4,4,4),(5,H,0,2))
                lower=A+S4*(S4-1)//2
                if lower>min(upper(4,groups,X,lam) for lam in range(11)):continue
                split+=1
                for Z in range(X,(min(M,M+8-X) if S3+S4 else M)+1):
                    checks+=1
                    assert lower>coupled_upper(groups,X,Z,X+Z-M), (N,p,M,L,S0,S3,S4,H,X,Z)
    return len(candidates),split,checks

if __name__=='__main__':
    expected=[(14,77,368),(9,45,219),(8,31,128),(4,16,56),(2,6,24)]+[(0,0,0)]*17
    for N,target in zip(range(13,35),expected):
        result=check(N)
        assert result==target,(N,result,target)
        print(N,*result)
    print('All orders 14..35 excluded for center p=4..7.')
