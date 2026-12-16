#!/usr/bin/env python3
"""Exact certificate checker for the five-cell-off-chain skew theorem.

No third-party packages are used for verification. --discover uses SciPy MILP
only to find witnesses; every returned vector is checked with Python integers.
The certificate stream is indexed by the deterministic order of cases below.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from functools import lru_cache
from math import comb
import argparse, base64, pathlib, zlib, hashlib


def comps(n, k):
    if k == 1:
        if n > 0: yield (n,)
        return
    for a in range(1, n-k+2):
        for b in comps(n-a, k-1): yield (a,) + b


def shape(p, overlaps):
    m = [0]*len(p)
    for i in range(len(p)-2,-1,-1): m[i] = m[i+1]+p[i+1]-overlaps[i]
    return tuple(x+y for x,y in zip(p,m)), tuple(m)


def cells(lam, mu):
    return [(i,j) for i in range(len(lam)) for j in range(mu[i],lam[i])]


def leq(x,y): return x[0] <= y[0] and x[1] <= y[1]


def height(lam, mu):
    return max(j-i+lam[j]-mu[i] for i in range(len(lam))
               for j in range(i,len(lam)) if lam[j] > mu[i])


def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z


def word(w):
    p=[1]
    for i in w: p=mul(p,[i,1])
    return p


def quotient(e,L,k):
    """Natural-label descent expansion divided by t(t+1)...(t+L-1)."""
    q=[0]*(k+1)
    assert len(e)==k+1 and e[0]==1
    for d,c in enumerate(e):
        p=word(list(range(-d,0))+list(range(L,L+k-d)))
        for i,v in enumerate(p): q[i]+=c*v
    return q


def patterns(k):
    r=[]
    for h in range(3,k+1):
        for p in comps(k,h):
            for i in range(h+1):
                rows=p[:i]+(0,)+p[i:]
                for o in product(*[range(1,min(k if a==0 else a,k if b==0 else b)+1)
                                   for a,b in zip(rows,rows[1:])]):
                    x=(rows,o); r.append(min(x,(rows[::-1],o[::-1])))
    return sorted(set(r))


def instantiate(pat,L):
    rows,o=pat
    return shape([L if x==0 else x for x in rows],o)


def groupings(pi):
    k=len(pi)
    for mask in range(1<<(k-1)):
        groups=[[pi[0]]]
        for i,x in enumerate(pi[1:]):
            if mask>>i&1: groups.append([x])
            else: groups[-1].append(x)
        yield groups


def gap_coeff(pat):
    """Counts a[d][q] in e_d(L)=sum_q a[d][q] choose(L-2B+1,q)."""
    rows,_=pat; k=sum(rows); B=max(rows); L=2*B+k+1
    lam,mu=instantiate(pat,L); r=rows.index(0)
    ext=[x for x in cells(lam,mu) if x[0]!=r]
    chain=[(r,j) for j in range(mu[r],lam[r])]
    lo=[max([i+1 for i,c in enumerate(chain) if leq(c,x)]+[0]) for x in ext]
    hi=[min([i for i,c in enumerate(chain) if leq(x,c)]+[L]) for x in ext]
    up=[x[0]<r for x in ext]
    assert all(lo[i] in range(B+1) and hi[i] in range(L-B,L+1) for i in range(k))
    # The upper and lower boundary gaps are fixed; the middle interval is
    # [B,L-B]. Select q middle gaps symbolically in increasing order.
    boundary=list(range(B))+list(range(L-B+1,L+1))
    a=[[0]*(k+1) for _ in range(k+1)]
    for pi in permutations(range(k)):
        if any(leq(ext[pi[j]],ext[pi[i]]) for i in range(k) for j in range(i+1,k)): continue
        for groups in groupings(pi):
            s=len(groups)
            for q in range(max(0,s-2*B),s+1):
                for ends in combinations(boundary,s-q):
                    gaps=sorted(ends+tuple(range(B,B+q)))
                    if not all(lo[x]<=g<=hi[x] for g,grp in zip(gaps,groups) for x in grp):continue
                    d=0
                    for g,grp in zip(gaps,groups):
                        d+=sum(x>y for x,y in zip(grp,grp[1:]))
                        d+=int(g>0 and up[grp[0]])+int(g<L and not up[grp[-1]])
                    assert d<=k
                    a[d][q]+=1
    return a,B


def e_eval(a,B,L):
    return [sum(c*comb(L-2*B+1,j) for j,c in enumerate(row)) for row in a]


def exact_descents(lam,mu,L):
    """Independent ideal-mask/last-label recursion, only on small diagrams."""
    c=cells(lam,mu); n=len(c); k=n-L
    pred=[sum(1<<j for j,y in enumerate(c) if y!=x and leq(y,x)) for x in c]
    @lru_cache(None)
    def go(mask,last):
        if mask==(1<<n)-1:return (1,)+(0,)*k
        out=[0]*(k+1)
        for i in range(n):
            if mask>>i&1 or pred[i]&~mask:continue
            sub=go(mask|1<<i,i); d=int(last>i)
            assert not d or not sub[-1]
            for j in range(k+1-d):out[j+d]+=sub[j]
        return tuple(out)
    return go(0,-1)


def diffs(qs):
    out=[]
    while qs:
        out.append(qs[0]);qs=[[b-a for a,b in zip(u,v)] for u,v in zip(qs,qs[1:])]
    return out


def nonaxis(K):
    out=[]
    for n in range(7,2*K+3):
        for r in range(4,n-2):
            for p in comps(n,r):
                for o in product(*[range(1,min(a,b)+1) for a,b in zip(p,p[1:])]):
                    if (p,o)>(p[::-1],o[::-1]):continue
                    l,m=shape(p,o)
                    if l[0]<4:continue
                    L=height(l,m);k=n-L
                    if k>K:continue
                    colmax=max(sum(m[i]<=j<l[i] for i in range(r)) for j in range(l[0]))
                    if max(max(p),colmax)==L:continue
                    q=quotient(exact_descents(l,m,L),L,k)
                    out.append((('nonaxis',l,m),q,L-1))
    return out


def cases(K=5):
    """All finite certificate obligations; degree bound is 2*k, not extrapolation."""
    out=[]; stats=[]
    for k in range(3,K+1):
        P=patterns(k); nf=0; nd=0
        for pat in P:
            a,B=gap_coeff(pat); L0=max(5,k+1,2*B)
            qs=[quotient(e_eval(a,B,L),L,k) for L in range(L0,L0+2*k+1)]
            # Exact independent finite check at the first two tail values.
            for L in (L0,L0+1):
                l,m=instantiate(pat,L)
                assert height(l,m)==L
                assert tuple(e_eval(a,B,L))==exact_descents(l,m,L),(pat,L)
            for j,q in enumerate(diffs(qs)):
                if any(q):out.append((('tail',k,pat,L0,j),q,L0-1));nd+=1
            for L in range(max(4,B),L0):
                l,m=instantiate(pat,L)
                if height(l,m)!=L:continue
                q=quotient(exact_descents(l,m,L),L,k)
                out.append((('prefix',k,pat,L),q,L-1));nf+=1
        stats.append((k,len(P),nd,nf))
    ns=nonaxis(K);out+=ns
    return out,stats,len(ns)


def verify(q,A,cert):
    z=[0]*len(q)
    for count,w in cert:
        assert type(count) is int and count>0 and len(w)==len(q)-1
        assert all(type(i) is int and 0<=i<=A for i in w)
        for j,c in enumerate(word(w)):z[j]+=count*c
    assert z==q,(q,z,A,cert)


def discover(q,A):
    import numpy as np
    from scipy.optimize import milp, LinearConstraint, Bounds
    W=list(combinations_with_replacement(range(A+1),len(q)-1));C=[word(w) for w in W]
    M=np.array(C,dtype=float).T;scale=np.maximum(1,np.max(M,axis=1));M=M/scale[:,None];rhs=np.array(q)/scale
    # Every solver result is only a proposed certificate, never proof of infeasibility.
    for lim in (2,15):
        r=milp(np.ones(len(W)),integrality=np.ones(len(W)),bounds=Bounds(0,np.inf),
               constraints=LinearConstraint(M,rhs,rhs),options={'time_limit':lim})
        if r.x is None:continue
        cert=[(int(round(x)),list(w)) for x,w in zip(r.x,W) if round(x)>0]
        try:verify(q,A,cert);return cert
        except AssertionError:pass
    raise RuntimeError(('no exact witness',q,A))


def unpack(raw, cs):
    it=iter(raw)
    def var():
        x=0;shift=0
        while True:
            b=next(it);x|=(b&127)<<shift
            if b<128:return x
            shift+=7
    out=[]
    for key,q,A in cs:
        W=list(combinations_with_replacement(range(A+1),len(q)-1))
        terms=[];j=0
        for _ in range(var()):
            j+=var();terms.append((var(),list(W[j])))
        out.append(terms)
    assert next(it,None) is None
    return out


def pack(data, cs):
    raw=bytearray()
    def var(x):
        while x>=128:raw.append((x&127)|128);x>>=7
        raw.append(x)
    for (_,q,A),C in zip(cs,data):
        W={w:i for i,w in enumerate(combinations_with_replacement(range(A+1),len(q)-1))}
        C=sorted((W[tuple(w)],c) for c,w in C);var(len(C));prev=0
        for w,c in C:var(w-prev);var(c);prev=w
    return bytes(raw)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--discover',action='store_true');ap.add_argument('--certificate',default=str(pathlib.Path(__file__).with_name('near_chain60_packed.b64')));args=ap.parse_args()
    cs,stats,n=cases(); path=pathlib.Path(args.certificate)
    if args.discover:
        data=[]
        for i,(key,q,A) in enumerate(cs):
            data.append(discover(q,A))
            if i%50==0:print('found',i,'/',len(cs),flush=True)
        raw=pack(data,cs);path.write_text(base64.b64encode(zlib.compress(raw,9)).decode()+'\n')
    raw=zlib.decompress(base64.b64decode(path.read_text())); data=unpack(raw,cs)
    assert len(data)==len(cs)
    for (key,q,A),cert in zip(cs,data):verify(q,A,cert)
    print('PASS axis (defect, rotation classes, nonzero Newton coefficients, finite prefixes):',stats)
    print('PASS nonaxis shapes (rotation representatives, no polynomial deduplication):',n)
    print('PASS exact shift-word identities:',len(cs),'certificate terms:',sum(map(len,data)))
    print('uncompressed packed certificate SHA256:',hashlib.sha256(raw).hexdigest())
if __name__=='__main__':main()
