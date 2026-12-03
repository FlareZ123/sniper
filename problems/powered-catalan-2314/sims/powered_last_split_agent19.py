from functools import lru_cache
from collections import Counter
from itertools import permutations, product
from math import comb

# F(a,b): permutations with a low labels and b high labels,
# all ascent tops high, marking only the high RTL maxima.
# G(a,b): additionally first entry high.
# H(a,b,c): first entry outside a, ascent tops in c.
# Use integer counts indexed by rmax, split at smallest, threshold max(B).
def add(C,D,m=1,shift=0):
    for k,v in D.items(): C[k+shift]+=m*v

def mul(A,B):
    C=Counter()
    for k,v in A.items():
        for l,w in B.items(): C[k+l]+=v*w
    return C

@lru_cache(None)
def H(a,b,c):
    if a+b+c==0:return Counter({0:1})
    if b+c==0:return Counter()
    # smallest low group if available; otherwise smallest high
    if a+b==0:
        return F(0,c)
    a0=a-1 if a else 0; b0=b if a else b-1
    # B empty: if a>0, A must be nonempty so first not low.
    out=H(a0,b0,c).copy()
    if a and a0+b0+c==0:out.clear()
    # B nonempty. Its first entry in high (after min ascent).
    # B includes max high of rank s+1 among c, and any subset below it.
    for s in range(c):
        for i in range(a0+1):
            for j in range(b0+1):
                for k in range(s+1):
                    # choose i,j,k labels for B, plus distinguished max.
                    if a and a0+b0+s-i-j-k+c-s-1==0:continue
                    A=H(a0-i,b0-j+s-k,c-s-1)
                    B=G(i+j,k+1)
                    add(out,mul(A,B),comb(a0,i)*comb(b0,j)*comb(s,k))
    return out

@lru_cache(None)
def F(a,b):
    if a+b==0:return Counter({0:1})
    if a:return H(0,a,b)
    # all labels high. Treat min as low singleton then mark it only when last.
    out=H(0,1,b-1).copy()
    A=F(0,b-1)
    add(out,A,-1);add(out,A,shift=1)
    return +out

@lru_cache(None)
def G(a,b):return H(a,0,b)

@lru_cache(None)
def P(a,b):
    # Fixed final label, a smaller and b larger labels.
    if a==0:return Counter({k+1:v for k,v in F(0,b).items()})
    out=Counter(); a0=a-1
    # max(B) is final label or a marked high label.
    for i in range(a0+1):
        add(out,mul(P(i,0),F(a0-i,b)),comb(a0,i))
        for s in range(b):
            for k in range(s+1):
                add(out,mul(P(i,k+1),F(a0-i+s-k,b-s-1)),comb(a0,i)*comb(s,k))
    return out

@lru_cache(None)
def I(a,b):
    # Independent prepend recurrence. Returns (zeros, rmin)->count.
    if a==b==0:return Counter({(1,1):1})
    out=Counter()
    if b==0:
        for (h,r),v in I(a-1,0).items():
            out[h+1,r]+=v
            if h>1:out[h,r]+=(h-1)*v
    elif b==1:
        for (h,r),v in I(a,0).items():
            out[h,r+1]+=v
            for k in range(1,h):out[k,r+1]+=k*v
    else:
        for (h,r),v in I(a,b-1).items():
            out[h+1,r]+=v
            out[h,r+1]+=v
            if h>1:out[h,r]+=(h-1)*v
            for k in range(1,h):out[k,r+1]+=k*v
    return out

def agg(C):
    out=Counter()
    for (h,r),v in C.items():out[r]+=v
    return out

def brute(n):
    C=[Counter() for _ in range(n)]
    for pi in permutations(range(n)):
        if any(c<a<d and a<b<d for j,(a,b) in enumerate(zip(pi,pi[1:])) for k,c in enumerate(pi[j+2:],j+2) for d in pi[k+1:]):continue
        r=sum(v>max(pi[i+1:],default=-1) for i,v in enumerate(pi))
        C[n-1-pi[-1]][r]+=1
    return C

def brute_inv(n, vincular=False):
    C=[Counter() for _ in range(n)]
    for e in product(*(range(i) for i in range(1,n+1))):
        if vincular:
            bad=any(e[k]<e[i]<e[i+1] for i in range(n-1) for k in range(i+2,n))
        else:
            bad=any(e[i]==e[j]>e[k] for i in range(n) for j in range(i+1,n) for k in range(j+1,n))
        if bad:continue
        r=sum(v<min(e[i+1:],default=n) for i,v in enumerate(e))
        C[e[-1]][r]+=1
    return C

def main(N=16):
    for n in range(1,N+1):
        ps=[P(n-1-b,b) for b in range(n)]
        inv=[agg(I(n-1-b,b)) for b in range(n)]
        assert ps==inv,(n,ps,inv)
        if n<=8:
            assert ps==brute(n),(n,"literal permutation mismatch")
            assert ps==brute_inv(n),(n,"literal 110 mismatch")
            assert ps==brute_inv(n,True),(n,"literal 12-0 mismatch")
        print(n,sum(sum(C.values()) for C in ps),sum(len(C) for C in ps),flush=True)
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 16)
