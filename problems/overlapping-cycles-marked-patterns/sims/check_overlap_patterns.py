#!/usr/bin/env python3
"""Exact tests of conditional product and bounded rational overlap formulas."""
import itertools, math
from collections import Counter
from fractions import Fraction
from functools import lru_cache

def parts(n,lo=1):
    if n==0:
        yield ()
    else:
        for i in range(lo,n+1):
            for p in parts(n-i,i):
                yield (i,)+p

def cycles_on(support,n):
    support=tuple(support)
    first=support[0]
    for tail in itertools.permutations(support[1:]):
        p=list(range(n)); c=(first,)+tail
        for a,b in zip(c,c[1:]+c[:1]): p[a]=b
        yield tuple(p)

def cycle_masks(p):
    visited=0; masks=[]
    for i in range(len(p)):
        if visited>>i&1: continue
        j=i; mask=0
        while not mask>>j&1:
            mask |= 1<<j; j=p[j]
        visited|=mask; masks.append(mask)
    return tuple(sorted(masks))

def direct_overlap_hist(m,a,b):
    n=m+a+b
    sig=tuple(cycles_on(range(m+a),n))
    tau=tuple(cycles_on(tuple(range(m))+tuple(range(m+a,n)),n))
    h=Counter()
    for s in sig:
        for t in tau:
            h[cycle_masks(tuple(s[t[i]] for i in range(n)))]+=1
    return h,len(sig)*len(tau)

def block_triples(m,a,b):
    triples=[t for t in itertools.product(range(m+1),range(a+1),range(b+1)) if sum(t)>0]
    def go(rem,idx,blocks):
        yield blocks
        for j in range(idx,len(triples)):
            t=triples[j]
            if all(x<=y for x,y in zip(t,rem)):
                yield from go(tuple(y-x for x,y in zip(t,rem)),j,blocks+(t,))
    yield from go((m,a,b),0,())

def masks_for_blocks(m,a,b,blocks):
    offsets=[0,m,m+a]; out=[]
    for t in blocks:
        mask=0
        for j,u in enumerate(t):
            for x in range(offsets[j],offsets[j]+u): mask |= 1<<x
            offsets[j]+=u
        out.append(mask)
    return out

def weak_event(cycles,marks):
    return all(any(c&u==u for c in cycles) for u in marks)

def strong_event(cycles,marks):
    hits=[c for c in cycles for u in marks if c&u==u]
    return len(hits)==len(marks)==len(set(hits))

def falling(x,n): return math.prod(x-i for i in range(n))
def rising(x,n): return math.prod(x+i for i in range(n))
def gb(x,n): return falling(x,n)//math.factorial(n) if n>=0 else 0
def poly_mul(a,b):
    ans=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): ans[i+j]+=x*y
    return tuple(ans)

@lru_cache(None)
def core_types(m):
    # Boccara integral: polynomial in t from product [(1-t)^l-(-t)^l]
    ans={}
    for mu in parts(m):
        p=(1,)
        for l in mu:
            p=poly_mul(p,tuple((-1)**d*math.comb(l,d) for d in range(l)))
        z=math.prod(l**c*math.factorial(c) for l,c in Counter(mu).items())
        ans[mu]=Fraction(m,z)*sum(Fraction(x,i+1) for i,x in enumerate(p))
    assert sum(ans.values())==1
    return ans

def subset_counts(blocks):
    s=len(blocks); counts=[(0,0,0)]*(1<<s)
    for i in range(1,1<<s):
        bit=i&-i; j=bit.bit_length()-1
        counts[i]=tuple(a+b for a,b in zip(counts[i^bit],blocks[j]))
    return counts

def nilpotent_mul(p,q):
    out=[0]*len(p); full=len(p)-1
    for i,x in enumerate(p):
        if not x:continue
        r=full^i; j=r
        while True:
            out[i|j]+=x*q[j]
            if j==0:break
            j=(j-1)&r
    return out

def marked_overlap(m,blocks,strong=False,by_count=False):
    sc=subset_counts(blocks); full=len(sc)-1
    im,am,bm=sc[-1]
    denom=falling(m,im)*rising(m,am)*rising(m,bm)
    assert denom>0
    poly={}
    for l in range(1,m+1):
        poly[l]=[falling(l,i)*rising(l,a)*rising(l,b) if (not strong or s.bit_count()<=1) else 0
                 for s,(i,a,b) in enumerate(sc)]
    result=Counter()
    for mu,p in core_types(m).items():
        if not p:continue
        f=[1]+[0]*full
        for l in mu:f=nilpotent_mul(f,poly[l])
        result[len(mu)]+=p*Fraction(f[-1],denom)
    return result if by_count else sum(result.values())

def check_overlap(max_k=5,max_n=8):
    count=0; cases=0
    for m in range(1,max_k+1):
        for a in range(max_k-m+1):
            for b in range(max_k-m+1):
                if m+a+b>max_n:continue
                h,d=direct_overlap_hist(m,a,b)
                cases+=1
                for blocks in block_triples(m,a,b):
                    masks=masks_for_blocks(m,a,b,blocks)
                    for strong,event in [(False,weak_event),(True,strong_event)]:
                        expected=Counter()
                        for cy,v in h.items():
                            if event(cy,masks): expected[len(cy)]+=Fraction(v,d)
                        actual=marked_overlap(m,blocks,strong,True)
                        assert +actual==+expected, (m,a,b,blocks,strong,actual,expected)
                        count+=1
        print("direct",m,cases,count,flush=True)
    return count

def ntcoeff(vals):
    vals=list(vals);r=[]
    while vals:
        r.append(vals[0]);vals=[b-a for a,b in zip(vals,vals[1:])]
    return r

def Rdirect(m,p,q):
    if m<p+q:return Fraction(0)
    L=m-p-q
    return sum(Fraction((-1)**q*math.comb(p+j,j)*gb(1-q,L-j)*math.factorial(p+j)*math.factorial(q+L-j),math.factorial(m+1))
               for j in range(L+1))

@lru_cache(None)
def Rclosed(m,p,q):
    if m<p+q:return Fraction(0)
    if q==0:
        return Fraction(math.comb(m,p),m+1)+Fraction(math.comb(m-1,p) if p<=m-1 else 0,m*(m+1))
    if q==1:return -Fraction(math.comb(m-1,p),m*(m+1))
    d=p+q-2
    v=ntcoeff([gb(-i-1,p)*gb(m+i-1,q-2) for i in range(d+1)])
    def Q(j):
        return sum(Fraction(a*gb(-j-1,i),m+i+2) for i,a in enumerate(v))
    return (Fraction((-1)**(m+p)*(m-p+1),math.comb(m,p))*Q(p)
            -Fraction((-1)**(q-1)*q,math.comb(m,q-1))*Q(m-q+1))/(m+1)

def uv_mul(p,q):
    out=Counter()
    for (a,b),x in p.items():
        for (c,d),y in q.items():out[a+c,b+d]+=x*y
    return {k:v for k,v in out.items() if v}
@lru_cache(None)
def h_polynomial(i,a,b):
    K=i+a+b
    assert K
    coeff=ntcoeff([falling(l,i)*rising(l,a)*rising(l,b)//l for l in range(1,K+1)])
    out={}
    for j,c in enumerate(coeff,1):
        if c:out[j,0]=c;out[0,j]=-c
    return out
@lru_cache(None)
def pattern_uv(blocks,strong=False):
    if not blocks:return {(0,0):1}
    if strong:return uv_mul(h_polynomial(*blocks[0]),pattern_uv(blocks[1:],True))
    out=Counter()
    for mask in range(1<<(len(blocks)-1)):
        selected=(blocks[0],)+tuple(t for j,t in enumerate(blocks[1:]) if mask>>j&1)
        rest=tuple(t for j,t in enumerate(blocks[1:]) if not mask>>j&1)
        H=h_polynomial(*map(sum,zip(*selected)))
        out.update(uv_mul(H,pattern_uv(rest,False)))
    return {k:v for k,v in out.items() if v}

def rational_overlap(m,blocks,strong=False):
    if not blocks:return Fraction(1)
    i,a,b=map(sum,zip(*blocks))
    D=falling(m,i)*rising(m,a)*rising(m,b)
    return Fraction(m,D)*sum(c*Rclosed(m,p,q) for (p,q),c in pattern_uv(blocks,strong).items())

def check_rational():
    ncheck=0
    for m in range(1,21):
        for p in range(m+1):
            for q in range(m-p+1):
                assert Rdirect(m,p,q)==Rclosed(m,p,q),(m,p,q)
                ncheck+=1
    print("R kernel",ncheck)
    nc=0
    for m in range(1,6):
        for blocks in block_triples(m,min(3,5-m),min(3,5-m)):
            if sum(map(sum,blocks))>8:continue
            for strong in [False,True]:
                x=rational_overlap(m,blocks,strong);y=marked_overlap(m,blocks,strong)
                assert x==y,(m,blocks,strong,x,y)
                nc+=1
        print("rational marked",m,nc,flush=True)
    return ncheck,nc

if __name__=="__main__":
    assert check_overlap()==18216
    assert check_rational()==(1770,4950)
