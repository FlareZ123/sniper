#!/usr/bin/env python3
"""A17 cross-prime column residue + variance certificates, exact stdlib only."""
import argparse
import csv
import functools
import hashlib
import math
from pathlib import Path

SOURCE = {"cyclic":"0d38407c8ec278c75cd9daa96a55832306694df8",
          "abelian":"0fa13bc5e2a31200dcde9883e578b0421572c047"}
# v,k,l,q,Q,N,L,d,j,R,W, expected K or None for variance-only.
CASES = (
 (4576,550,66,11,11,4,16,26,6,2,1,9),
 (125396,8091,522,29,29,9,46,94,23,3,1,26),
 (263835,16113,984,41,41,9,65,99,15,3,1,38),
 (8401,2976,1054,31,31,2,271,1,0,1,2,None),
 (347601,137776,54609,109,109,7,3189,1,0,1,7,None),
 (423359,155117,56834,181,181,3,2339,1,0,1,3,None),
 (423721,154936,56653,181,181,3,2341,1,0,1,3,None),
 (435737,142569,46647,73,73,18,5969,1,0,3,2,None),
)

@functools.lru_cache(None)
def factor(n):
    assert n>=1
    out=[]
    p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:
                n//=p
                e+=1
            out.append((p,e))
        p=3 if p==2 else p+2
    if n>1:
        out.append((n,1))
    return tuple(out)

def divisors(n):
    out=[1]
    for p,e in factor(n):
        out=[d*p**i for d in out for i in range(e+1)]
    return sorted(out)

@functools.lru_cache(None)
def sc(p,m):
    assert math.gcd(p,m)==1
    if m<=2:
        return 0
    order=math.prod((r-1)*r**(e-1) for r,e in factor(m))
    for r,_ in factor(order):
        while order%r==0 and pow(p,order//r,m)==1:
            order//=r
    return order//2 if order%2==0 and pow(p,order//2,m)==m-1 else None

@functools.lru_cache(None)
def normalization(q,N):
    R=1
    for p,e in factor(N):
        if p!=q and sc(p,q) is not None:
            if e%2:
                return None
            R*=p**(e//2)
    return R

@functools.lru_cache(None)
def roots(q,N):
    return tuple(r for r in range(q) if r*r%q==N%q)

def column_ok(q,N,R,cap,K):
    assert R>=1 and N%(R*R)==0 and math.gcd(q,R)==1
    u=0 if R==1 else (K*pow(q,-1,R))%R
    if u>cap or K<q*u:
        return False
    T=(K-q*u)//R
    H=(cap-u)//R
    if T>q*H:
        return False
    W=N//(R*R)
    z,rem=divmod(T*T+(q-1)*W,q)
    if rem or (z-T)%2:
        return False
    a,r=divmod(T,q)
    lo=q*a*a+r*(2*a+1)
    if H==0:
        return T==z==0
    m,s=divmod(T,H)
    return lo<=z<=m*H*H+s*s

def tr_candidates(k,l,q,Q,N,L,d):
    M=L//Q
    B=l*(L-1)
    pmax=B//(Q*(Q-1))
    kmax=min(k//Q,M*q*d,pmax)
    for r in roots(q,N):
        for K in range(r,kmax+1,q):
            P=max(K,N)
            P+=(K-P)%2
            if P<=M*K and P<=pmax and Q*Q*P-Q*K<=B:
                yield P,K

def verify_case(row):
    v,k,l,q,Q,N,L,d,j,R,W,K0=row
    assert 0<l<k<v and l*(v-1)==k*(k-1)
    assert factor(q)==((q,1),) and factor(Q)==((q,1),)
    assert k-l==Q*Q*N and v==q*L*d and math.gcd(q,d)==1
    assert pow(q,j,d)==(-1)%d and normalization(q,N)==R and W*R*R==N
    if K0 is not None:
        assert L//Q==1
        # Independently enumerate ALL possible P,K for the three tiny budgets.
        B=l*(L-1); pmax=B//(Q*(Q-1)); M=L//Q
        tr=[(P,K) for P in range(N,pmax+1) for K in range(min(P,k//Q,M*q*d)+1)
            if K<=P<=M*K and (P-K)%2==0 and Q*Q*P-Q*K<=B and K*K%q==N%q]
        assert tr==[(K0,K0)] and list(tr_candidates(k,l,q,Q,N,L,d))==tr
        u=(K0*pow(q,-1,R))%R
        assert u==1 and K0<q*u and not column_ok(q,N,R,M*d,K0)
        print("PASS budget",v,"K",K0,"u",u,"required",q*u)
    else:
        rr=roots(q,W)
        assert rr and all(r*(q-r)>(q-1)*W for r in rr)
        print("PASS variance",v,"roots",rr,"min",min(r*(q-r) for r in rr),">",(q-1)*W)

def regress():
    # Test the column bounds against all literal small vectors, including repeated entries.
    import itertools
    count=0
    for q in (2,3,5,7):
        for R in (1,2,3):
            if math.gcd(q,R)!=1:
                continue
            for cap in range(1,5):
                for u in range(min(R,cap+1)):
                    for w in itertools.product(range((cap-u)//R+1),repeat=q):
                        c=[u+R*x for x in w]; K=sum(c)
                        numerator=q*sum(x*x for x in c)-K*K
                        if numerator==0 or numerator%(q-1):
                            continue
                        N=numerator//(q-1)
                        if N%(R*R)==0:
                            assert column_ok(q,N,R,cap,K),(q,N,R,cap,c)
                            count+=1
    return count

@functools.lru_cache(None)
def classify(v,k,l):
    assert 0<l<k<v and l*(v-1)==k*(k-1)
    n=k-l; old=False; new=False
    for q,e in factor(n):
        if e<2 or v%q:
            continue
        for b in range(1,e//2+1):
            Q=q**b; N=n//(Q*Q); R=normalization(q,N)
            for L in divisors(v//q):
                d=v//(q*L)
                if d%q==0 or sc(q,d) is None:
                    continue
                have_old=have_new=False
                for P,K in tr_candidates(k,l,q,Q,N,L,d):
                    have_old=True
                    if R is not None and column_ok(q,N,R,L//Q*d,K):
                        have_new=True
                        break
                if not have_old:
                    old=True
                elif not have_new:
                    new=True
    return old,new


# v,k,l,q,nu_q(n),S,W,L. All primes q | v are eligible, including q not dividing n.
MARGINAL = (
 (8401,2976,1054,31,2,31,2,271),
 (107567,53783,26891,409,0,18,83,263),
 (145801,22600,3503,691,0,13,113,211),
 (151435,75717,37858,977,0,17,131,155),
 (262263,112399,48171,87421,0,2,16057,3),
 (297543,127519,54651,99181,0,2,18217,3),
 (303423,130039,55731,101141,0,2,18577,3),
 (346459,41245,4910,1741,0,13,215,199),
 (347601,137776,54609,109,2,109,7,3189),
 (409263,175399,75171,136421,0,2,25057,3),
 (410575,108486,28665,1493,0,21,181,275),
 (423359,155117,56834,181,2,181,3,2339),
 (423721,154936,56653,181,2,181,3,2341),
 (435737,142569,46647,73,2,219,2,5969),
 (458899,69531,10535,65557,0,2,14749,7),
 (462183,198079,84891,154061,0,2,28297,3),
 (491583,210679,90291,163861,0,2,30097,3),
 (504637,76461,11585,72091,0,2,16219,7),
 (526863,225799,96771,175621,0,2,32257,3),
 (536271,229831,98499,178757,0,2,32833,3),
 (578677,137781,32805,1697,0,324,1,341),
 (610213,201717,66681,617,0,66,31,989),
 (630271,146170,33899,2053,0,19,311,307),
 (638611,63861,6386,701,0,55,19,911),
 (671511,287791,123339,223837,0,2,41113,3),
)

@functools.lru_cache(None)
def marginal_normalization(q,n):
    S=1
    for p,e in factor(n):
        if p==q:
            S*=p**(e//2)
        elif sc(p,q) is not None:
            if e%2:
                return None
            S*=p**(e//2)
    return S

def residue_choices(q,k,S,L):
    g=math.gcd(q,S)
    if k%g:
        return
    step=S//g
    u0=(k//g*pow(q//g,-1,step))%step if step>1 else 0
    yield from range(u0,min(S-1,L)+1,step)

def moment_rejection(q,W,T,H):
    if T<0 or T>q*H:
        return "capacity"
    Z,rem=divmod(T*T+(q-1)*W,q)
    if rem:
        return "noninteger"
    if (Z-T)%2:
        return "parity"
    a,r=divmod(T,q)
    if Z<q*a*a+r*(2*a+1):
        return "lower"
    if H==0:
        return None if Z==0 else "upper"
    m,s=divmod(T,H)
    if Z>m*H*H+s*s:
        return "upper"
    return None

def marginal_rejections(q,k,L,S,W):
    return [(u,moment_rejection(q,W,(k-q*u)//S,(L-u)//S))
            for u in residue_choices(q,k,S,L)]

@functools.lru_cache(None)
def marginal_excludes(v,k,l):
    assert l*(v-1)==k*(k-1)
    n=k-l
    for q,_ in factor(v):
        S=marginal_normalization(q,n)
        if S is None:
            return True
        if not any(reason is None for _,reason in
                   marginal_rejections(q,k,v//q,S,n//(S*S))):
            return True
    return False

def verify_marginal(row):
    from collections import Counter
    v,k,l,q,a,S,W,L=row
    assert 0<l<k<v and l*(v-1)==k*(k-1)
    assert factor(q)==((q,1),) and q*L==v
    n=k-l
    assert dict(factor(n)).get(q,0)==a
    assert S==marginal_normalization(q,n) and S*S*W==n
    choices=marginal_rejections(q,k,L,S,W)
    # Independent exhaustive enumeration of residues for each certificate.
    assert [u for u,_ in choices]==[u for u in range(min(S-1,L)+1)
                                   if (k-q*u)%S==0]
    assert choices and all(reason is not None for _,reason in choices)
    print("PASS marginal",v,"q,S,W,L",q,S,W,L,dict(Counter(r for _,r in choices)))

def regress_marginal():
    import itertools
    count=0
    for q in (2,3,5,7):
        for S in (1,2,3,4,5,7):
            for L in range(1,5):
                for u in range(min(S,L+1)):
                    H=(L-u)//S
                    for w in itertools.product(range(H+1),repeat=q):
                        T=sum(w); k=q*u+S*T
                        m=q*sum(x*x for x in w)-T*T
                        if m==0 or m%(q-1):
                            continue
                        W=m//(q-1)
                        assert (u,None) in marginal_rejections(q,k,L,S,W)
                        count+=1
    return count

def scan(path,typ):
    raw=Path(path).read_bytes()
    blob=hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()
    assert blob==SOURCE[typ],(typ,blob)
    old=0; extra=[]; marginal=[]; union=[]; undecided=0
    with open(path,newline="") as f:
        for row in csv.DictReader(f):
            if row["status"]!="undecided":
                continue
            undecided+=1
            v,k,l=(int(row[c]) for c in ("v","k","lambda"))
            a,b=classify(v,k,l)
            c=marginal_excludes(v,k,l)
            if c:
                marginal.append((v,k,l))
            if not a and (b or c):
                union.append((v,k,l))
            if a:
                old+=1
            elif b:
                extra.append((v,k,l,row.get("group","cyclic")))
    want={r[:3] for r in CASES}
    expected={"cyclic":(22359,24,7),"abelian":(1032,20,5)}[typ]
    assert (undecided,old,len(extra))==expected,(typ,undecided,old,len(extra),extra)
    assert {r[:3] for r in extra}==(want-{(4576,550,66)} if typ=="cyclic" else {(4576,550,66)})
    if typ=="abelian":
        assert {r[3] for r in extra}=={"2x2x2x572","2x2x1144","2x4x572","2x2288","4x1144"}
    want_marginal={r[:3] for r in MARGINAL}
    assert len(marginal)==(25 if typ=="cyclic" else 0),marginal
    assert set(marginal)==(want_marginal if typ=="cyclic" else set()),marginal
    assert len(union)==(27 if typ=="cyclic" else 5),union
    assert set(union)==((want_marginal|want)-{(4576,550,66)} if typ=="cyclic"
                        else {(4576,550,66)}),union
    print("PASS pinned scan",typ,undecided,old,len(extra),"marginal",len(marginal),"union",len(union))

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--cyclic",type=Path); ap.add_argument("--abelian",type=Path)
    args=ap.parse_args()
    for row in CASES:
        verify_case(row)
    print("PASS eight distinct all-abelian parameter certificates; literal-vector regression",regress())
    for row in MARGINAL:
        verify_marginal(row)
    assert len({r[:3] for r in CASES+MARGINAL})==28
    print("PASS 28 distinct all-abelian exclusions; marginal literal-vector regression",regress_marginal())
    for typ in ("cyclic","abelian"):
        path=getattr(args,typ)
        if path:
            scan(path,typ)
