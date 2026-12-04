#!/usr/bin/env python3
"""Exact binary-rank-two simple-graph permanent minimum, bit-polynomial.
Uses T4, T7, T8 from the accompanying manuscript's cited proofs.
All arithmetic exact; a witness is returned as three part sizes.
"""
from itertools import product
from collections import defaultdict
from math import factorial

s = int.bit_count

def v2(x):
    assert x > 0
    return (x & -x).bit_length() - 1

def D(x):
    return max(2*s(x), s(x)+x.bit_length()-1) if x else 0

def Q(u):
    return 2*u-s(u)

def envelope(h):
    candidates = [h] + [h-1-(h % (1 << t)) for t in range(h.bit_length()) if (h >> t)&1]
    M = max(D(x)-Q(h-x) for x in candidates)
    return M, sorted(x for x in candidates if D(x)-Q(h-x)==M)

def products(x, U, mod):
    """List (valuation, odd unit mod mod) for falling factorials."""
    out = [(0,1)]
    for t in range(U):
        if t>=x:
            out.append(None)
        else:
            a=x-t; v=v2(a)
            b,w=out[-1]
            out.append((b+v, (w*(a>>v)) % mod))
    return out

def classes(h,U,K):
    """Each class is (residue, width, max representative, fallings)."""
    B=1 << U.bit_length(); ell=B.bit_length()-1
    mod=1 << K; C=B*mod; J=h.bit_length()-1
    out=[]
    def add(r,w):
        if r<=h:
            hi=r+((h-r)>>w)*(1<<w)
            out.append((r,w,hi,products(r,U,mod)))
    # No exceptionally divisible factor in x, x-1, ..., x-U+1.
    for r in range(min(C,h+1)):
        if r%B>=U: add(r,ell+K)
    # Zero exception (singleton); positive exception fixes valuation and unit.
    for r in range(min(U,h+1)):
        add(r,J+1)
        for v in range(ell,J+1):
            for w in range(1,mod,2):
                add(r+(w<<v),v+K)
    return out,C

def digit_min(h,target,A):
    """Minimum sum popcount(i)-popcount(h-i), with i+j+k=target."""
    # State: sum carry, subtraction borrows. Value: cost, partial triple.
    dp={(0,0,0,0):(0,(0,0,0))}
    for t in range(h.bit_length()):
        ht=(h>>t)&1; nt=(target>>t)&1; new={}
        allowed=[((r>>t)&1,) if t<w else (0,1) for r,w,_,_ in A]
        for bits in product(*allowed):
            bs=sum(bits)
            for state,(cost,nums) in dp.items():
                c,*borrow=state; z=bs+c
                if z%2!=nt: continue
                sub=[ht-b-b0 for b,b0 in zip(bits,borrow)]
                key=(z//2,*(int(v<0) for v in sub))
                val=cost+bs-sum(v%2 for v in sub)
                if key not in new or val<new[key][0]:
                    new[key]=(val,tuple(a+(b<<t) for a,b in zip(nums,bits)))
        dp=new
        if not dp: return None
    return dp.get((0,0,0,0))

def exact_min(n):
    assert n>=2
    h,eps=divmod(n,2); J=h.bit_length()-1
    M,X=envelope(h); borrowed=[h-x for x in X if x<h]
    # T8 upper bound; T5 covers all other unique-maximizer cases.
    E=s(max(borrowed)) if borrowed else (2 if eps and h%2==0 else 0)
    K=E+1; mod=1<<K; floor=n-M; cutoff=floor+K
    lower=floor+int(sum(1 for x in X if not eps or x%2)%2==0)
    U0=min((h-eps)//3,2*(J+1)-M+E)
    layers=[u for u in range(U0+1) if D(h-u)-Q(u)>=M-E]
    assert layers
    U=max(layers)
    A,C=classes(h,U,K)
    buckets=defaultdict(list)
    for j,a in enumerate(A): buckets[a[0]%C].append(j)
    hp=products(h,U,mod)
    den={}
    for u in layers:
        d=2*u+eps; f=factorial(d); v=v2(f); w=(f>>v)%mod
        vh,wh=hp[u]
        den[u]=(2*u-v-vh,pow((w*wh)%mod,-1,mod))
    best=cutoff; witness=None; target=h-eps
    for aidx,a in enumerate(A):
        for bidx in range(aidx,len(A)):
            b=A[bidx]
            if a[0]+b[0]>target: continue
            for cidx in buckets[(target-a[0]-b[0])%C]:
                if cidx<bidx: continue
                c=A[cidx]
                if a[0]+b[0]+c[0]>target or a[2]+b[2]+c[2]<target: continue
                terms=[]
                for u in layers:
                    p,q,r=a[3][u],b[3][u],c[3][u]
                    if p is None or q is None or r is None: continue
                    dv,dw=den[u]
                    terms.append((dv+p[0]+q[0]+r[0],dw*p[1]*q[1]*r[1]%mod))
                if not terms: continue
                rho=min(t[0] for t in terms)
                W=sum(w<<(v-rho) for v,w in terms if v-rho<K)%mod
                if not W: continue
                z=digit_min(h,target,(a,b,c))
                if z is None: continue
                cost,nums=z
                V0=n+2*eps-s(h)+cost
                assert V0+rho>=floor
                val=V0+rho+v2(W)
                if val<best:
                    best=val; witness=tuple(h-i for i in nums)
                    if best==lower: return best,witness
    assert witness is not None, (n,M,X,E,layers,len(A))
    return best,witness

def permanent(a,b,c):
    n=a+b+c; h,eps=divmod(n,2)
    if max(a,b,c)>h: return 0
    i,j,k=h-a,h-b,h-c
    return factorial(a)*factorial(b)*factorial(c)*sum(
        (1<<(2*u+eps))*factorial(h-u)//(
            factorial(i-u)*factorial(j-u)*factorial(k-u)*factorial(2*u+eps))
        for u in range(min(i,j,k)+1))

def brute(n):
    h=n//2; best=n+100
    for a in range(h+1):
        for b in range(a,h+1):
            c=n-a-b
            if b<=c<=h: best=min(best,v2(permanent(a,b,c)))
    return best

def check():
    import random
    rng=random.Random(231204)
    count=0
    for h in range(1,40):
        for d in range(h+1):
            for i in range(h-d+1):
                for j in range(h-d-i+1):
                    k=h-d-i-j
                    E=sum(s(h-z)-s(z) for z in (i,j,k))
                    assert E<=max(s(h),h.bit_length()-1)+2*s(d)
                    count+=1
    for _ in range(200):
        h=rng.randrange(1,500); U=rng.randrange(min(h,25)+1); K=rng.randrange(1,6)
        A,C=classes(h,U,K)
        for i in range(h+1):
            matches=[a for a in A if i%(1<<a[1])==a[0]]
            assert len(matches)==1 and matches[0][3]==products(i,U,1<<K)
    for n in range(2,201):
        g,p=exact_min(n)
        assert sum(p)==n and v2(permanent(*p))==g==brute(n),(n,g,p,brute(n))
    # Sparse huge orders: actual graph factorials are not formed; use the
    # exact termwise modular certificate in exact_min itself.
    for h in [(1<<40)+3,(1<<60)+5,(1<<100)+11,(1<<130)-2]:
        for eps in (0,1):
            n=2*h+eps; g,p=exact_min(n)
            assert sum(p)==n and max(p)<=h
    print(f'PASS {count} termwise digit bounds; 200 residue partitions; 199 exhaustive orders; 8 huge-order certificates')

if __name__=='__main__':
    import sys
    if len(sys.argv)>1:
        for arg in sys.argv[1:]:
            n=int(arg); print(n,exact_min(n))
    else: check()
