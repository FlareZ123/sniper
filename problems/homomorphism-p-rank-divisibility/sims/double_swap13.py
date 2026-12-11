from collections import Counter
from itertools import product
from math import comb
from functools import lru_cache

MASKS=[0x8f,0x1ad,0x3bf,0xbdf]
def v2(x): return (x&-x).bit_length()-1 if x else 10000

# Label tuple (a+x0,a,b+x1,b,c), x0 and x1 independent, a arbitrary,
# b in span(x1,B) of dim d-2 where B size d-3, c either zero or independent x2.
# GL sum separates b in <x1> (2 choices) and b outside (2^(d-2)-2 choices).
# For latter, x0,x1,b and active c independent. Count embeddings of rank q<=4
# by their intersection kernel with the fixed support span U=F2^4.

def span(B):
    s={0}
    for x in B:s|={x^y for y in s}
    return s

def rank(B): return (len(span(B))).bit_length()-1

def bases(q):
    # all subspaces by extending once, canonical basis via sorted independent vectors
    D={frozenset({0}):()}
    for i in range(q):
        for U,B in list(D.items()):
            if len(B)!=i:continue
            for x in range(1,2**q):
                if x not in U:
                    V=U|{x^y for y in U}
                    D.setdefault(frozenset(V),B+(x,))
    return D.items()

def inj(k):
    def go(B,U):
        if len(B)==k: yield B;return
        for x in range(1,16):
            if x not in U:yield from go(B+(x,),U|{x^y for y in U})
    yield from go((),{0})

def basis_map(B):
    D={0:0}
    for j,x in enumerate(B):D.update({x^y:(1<<j)^v for y,v in list(D.items())})
    return D

# Pair weight distribution for x0 in U or outside U (representative 16).
def pair(n,S,x0):
    cnt=Counter()
    for a in range(16 if x0<16 else 32):
        b=a^x0
        cnt[int(a!=0)+int(b!=0),int(a in S)+int(b in S)]+=1
    cnt[2,0]+=n-(16 if x0<16 else 32)
    return cnt

@lru_cache(None)
def enum_counts(mask,q,rows):
    S={x for x in range(1,16) if mask>>(x-1)&1}
    out=Counter()
    for K,B in bases(q):
        k=len(B); kb=basis_map(B)
        nzero=sum(bool(x) for x in rows)
        xs=[kb[x] if x in K else -1 for x in (1,*rows)]
        for C in inj(k):
            cb=basis_map(C)
            cm={v:x for x,v in cb.items()}
            im=[cm[x] if x>=0 else 16 for x in xs]
            out[k,im[0],nzero,sum(x in S for x in im[1:])]+=1
    return out

def poly(d,mask):
    n=2**d; S={x for x in range(1,16) if mask>>(x-1)&1}
    out=Counter()
    # first two domain vectors are x0=1,x1=2. b=0 or x1 gives same
    # weight and multiplicity two, otherwise b=4. c independent if active.
    for bnon,cactive in product((0,1),repeat=2):
        q=2+bnon+cactive
        rows=(4^2,4,1<<(q-1) if cactive else 0) if bnon else (2,0,1<<(q-1) if cactive else 0)
        mult=(2**(d-2)-2) if bnon else 2
        F=2**(6-comb(q,2))
        for i in range(1,d-q+1):F*=2**i-1
        for (k,x0,i,j),cnt in enum_counts(mask,q,rows).items():
            m=q-k
            if m>d-4:continue
            # injection of complement mod U and arbitrary lifts
            factor=16**m
            for a in range(m):factor*=2**(d-4)-2**a
            if not factor:continue
            for (p,s),v in pair(n,S,x0).items():
                out[p+i,s+j]+=F*mult*cnt*factor*v
    C=Counter()
    for (i,j),v in out.items():
        for a in range(i+1):
            for b in range(j+1):C[a,b]+=v*comb(i,a)*comb(j,b)
    return C

if __name__=='__main__':
    for d in range(4,16):
        print('d=',d,flush=True)
        for S in MASKS:
            C=poly(d,S)
            small=[(a,b,v2(v)+a+b,v//(2**v2(v))%8) for (a,b),v in sorted(C.items()) if v2(v)+a+b<10]
            print(hex(S),small,flush=True)

# Independent direct GL4 count, with both pair-label variables enumerated.
def direct4(mask):
    S={x for x in range(1,16) if mask>>(x-1)&1}
    out=Counter()
    for x0,x1,x2,x3 in inj(4):
        for b,c in product((0,x1,x3,x1^x3),(0,x2)):
            for a in range(16):
                rows=(a^x0,a,b^x1,b,c)
                out[sum(x!=0 for x in rows),sum(x in S for x in rows)]+=1
    C=Counter()
    for (i,j),v in out.items():
        for a in range(i+1):
            for b in range(j+1):C[a,b]+=v*comb(i,a)*comb(j,b)
    return C

if __name__=='__main__':
    for S in MASKS:
        for d in range(4,16):
            C=poly(d,S)
            assert C[0,5]%32==16
            assert all((a,b)==(0,5) or v2(v)+a+b>=10 for (a,b),v in C.items())
        assert direct4(S)==poly(4,S)
        for d in (14,15):
            C,D=poly(d,S),poly(d+2,S)
            assert all((C[k]-D[k])%1024==0 for k in C.keys()|D.keys())
    print('PASS 48 dimension/support certificates, 4 direct GL4 cross-checks, 8 periodicity cross-checks')
