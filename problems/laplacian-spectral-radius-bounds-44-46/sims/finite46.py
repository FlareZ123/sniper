"""Exact certificate for the bounded-degree part of Bound 46.
Only integer arithmetic and rational sorting; Python 3 standard library.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
import sys


def rad(a,s,b,t):
    return 2*(a*a+b*b)+4-F(16*a*a*b*b,b*s+a*t)


def sign_ge(poly,R):
    # Evaluate a polynomial of degree at most three at sqrt(R) exactly.
    P,Q=R.numerator,R.denominator
    c=list(poly)+[0]*(4-len(poly))
    A,B=c[0]*Q+c[2]*P,c[1]*Q+c[3]*P
    if A>=0 and B>=0: return True
    if A<0 and B<0: return False
    if A>=0: return A*A*Q>=B*B*P
    return B*B*P>=A*A*Q


def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): r[i+j]+=a*b
    return r


def sub_scaled(p,q,k):
    for i,x in enumerate(q): p[i]-=k*x


def val(b,t,R):
    # v(b,t)=min(b,t/(2+sqrt(R)-b)); all denominators positive.
    if sign_ge((b*(2-b)-t,b),R): return t,(2-b,1)
    return b,(1,)


def pair_check(a,s,b,e,T,R):
    nb,db=val(b,T[b],R)
    if b==e:
        p=mul((2-a,1),db);p[0]-=nb
        return sign_ge(p,R)
    ne,de=val(e,T[e],R)
    p=[a*(e-b)*z for z in mul(mul((2-a,1),db),de)]
    sub_scaled(p,de,(a*e-s)*nb)
    sub_scaled(p,db,(s-a*b)*ne)
    return sign_ge(p,R)


def type_sweep(D):
    R0=F(max((D-1)**2,2*D*D-7*D+4)); Rcap=F(min((2*D-2)**2,400))
    events=checks=0
    for a in range(1,D+1):
        for s in range(a,a*D+1):
            c=F(s,a)
            if a+c<2: continue
            cap=min(Rcap,(a+c-2)**2)
            if cap<R0: continue
            ev=[]
            for b in range(1,D+1):
                if not a+b-1<=s<=b+(a-1)*D: continue
                for t in range(a+b-1,a+(b-1)*D+1):
                    R=max(R0,rad(a,s,b,t))
                    if R<=cap: ev.append((R,b,t))
            ev.sort(); T=[0]*(D+1); j=0
            while j<len(ev):
                R=ev[j][0]; changed=set()
                while j<len(ev) and ev[j][0]==R:
                    _,b,t=ev[j]; j+=1
                    if t>T[b]: T[b]=t; changed.add(b)
                events+=1
                for b in sorted(changed):
                    if a*b==s:
                        checks+=1
                        assert pair_check(a,s,b,b,T,R),(D,a,s,b,T[b],R)
                    for e in range(1,D+1):
                        if not T[e] or not min(a*b,a*e)<s<max(a*b,a*e): continue
                        if e in changed and e<b: continue
                        lo,hi=sorted((b,e));checks+=1
                        assert pair_check(a,s,lo,hi,T,R),(D,a,s,lo,hi,T,R)
    return events,checks


def feasible(a,s,degs):
    sums={0}
    for _ in range(a): sums={x+b for x in sums for b in degs if x+b<=s}
    return s in sums


def integer_vector(types,keep,R):
    # Construct a bounded positive integer supersolution by exact monotone
    # relaxation. Only called for exceptional small-degree events.
    ns=[set() for _ in types]
    for i,j in keep:ns[i].add(j);ns[j].add(i)
    rows=[[] for _ in types]
    for i,(a,s) in enumerate(types):
        rows[i]=[mult for mult in combinations_with_replacement(sorted(ns[i]),a)
                 if sum(types[j][0] for j in mult)==s]
    w=[1]*len(types)
    while True:
        changed=False
        for i,(a,s) in enumerate(types):
            target=max((sum(w[j] for j in mult) for mult in rows[i]),default=0)
            while not sign_ge(((2-a)*w[i]-target,w[i]),R):
                w[i]+=1;changed=True
                assert w[i]<=100,(R,types[i],w)
        if not changed: break
    # Verify all rows on the final vector, independent of how it was found.
    assert all(x>0 for x in w)
    assert all(sign_ge(((2-types[i][0])*w[i]-sum(w[j] for j in mult),w[i]),R)
               for i in range(len(types)) for mult in rows[i])


def small_sweep(D):
    R0=F(max((D-1)**2,2*D*D-7*D+4)); Rcap=F(min((2*D-2)**2,400))
    types=[(a,s) for a in range(1,D+1) for s in range(a,a*D+1)]
    ev=[]
    for i,(a,s) in enumerate(types):
        for j in range(i,len(types)):
            b,t=types[j]
            if not (a+b-1<=s<=b+(a-1)*D and a+b-1<=t<=a+(b-1)*D): continue
            R=max(R0,rad(a,s,b,t))
            if R<=Rcap: ev.append((R,i,j))
    ev.sort(); edges=set(); k=0; events=checks=fallbacks=0
    while k<len(ev):
        R=ev[k][0]
        while k<len(ev) and ev[k][0]==R:
            _,i,j=ev[k]; k+=1; edges.add((i,j))
        # Necessary type-edge consistency: if a particular edge appears,
        # each endpoint must have a possible multiset of other neighbors.
        keep=edges.copy()
        while True:
            neigh=[set() for _ in types]
            for i,j in keep:
                neigh[i].add(types[j][0]);neigh[j].add(types[i][0])
            nxt={(i,j) for i,j in keep if
                 feasible(types[i][0]-1,types[i][1]-types[j][0],neigh[i]) and
                 feasible(types[j][0]-1,types[j][1]-types[i][0],neigh[j])}
            if nxt==keep: break
            keep=nxt
        T=[[0]*(D+1) for _ in types]
        for i,j in keep:
            a,s=types[i];b,t=types[j]
            T[i][b]=max(T[i][b],t);T[j][a]=max(T[j][a],s)
        events+=1
        if not any(a==D and any(T[i]) for i,(a,s) in enumerate(types)):
            continue # no actual graph of maximum degree D
        passed=True
        for i,(a,s) in enumerate(types):
            if sign_ge((2-a-F(s,a),1),R): continue # low center
            bs=[b for b in range(1,D+1) if T[i][b]]
            for mult in combinations_with_replacement(bs,a):
                if sum(mult)!=s: continue
                # The exact multiset sum has at most D distinct denominators.
                # Here D<=4, and min(...) fractions only for degrees > L-a.
                # For general degree<=4 exact sign reduction is via Horner.
                numer=[0];denom=[1]
                for b in mult:
                    n,d=val(b,T[i][b],R)
                    nn=mul(numer,d);dd=mul(denom,d)
                    if len(nn)<len(denom): nn += [0]*(len(denom)-len(nn))
                    for h,x in enumerate(denom):nn[h]+=n*x
                    numer,denom=nn,dd
                p=[a*z for z in mul((2-a,1),denom)]
                sub_scaled(p,numer,1)
                # reduce arbitrary polynomial with rational coefficients to degree 1.
                P=sum(F(x)*R**(h//2) for h,x in enumerate(p) if h%2==0)
                Q=sum(F(x)*R**(h//2) for h,x in enumerate(p) if h%2==1)
                checks+=1
                passed &= sign_ge((P,Q),R)
        if not passed:
            integer_vector(types,keep,R)
            fallbacks+=1
    print(f"  {fallbacks} alternative integer vectors certified",flush=True)
    return events,checks


if __name__=='__main__':
    for D in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(2,16)):
        e,c=small_sweep(D) if D<=4 else type_sweep(D)
        print(f'D={D}: {e} events, {c} exact inequalities PASS',flush=True)
