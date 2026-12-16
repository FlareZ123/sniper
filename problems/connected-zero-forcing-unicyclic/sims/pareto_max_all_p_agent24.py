"""Exact all-p maximal connected zero-forcing polynomial frontier.

The general mode is complete. Consecutive-only mode is complete for graphs
whose occupied cycle roots are consecutive, not asserted globally complete.
All polynomial vectors are in ascending WHITE-size order.
"""
from functools import lru_cache, reduce
from itertools import product
from pareto_max_three_leaf_agent24 import mul, add, shift, U, dominates

def prod(ps):return reduce(mul,ps,[1])

def weak(total,k):
    if k==1:
        yield (total,);return
    for a in range(total+1):
        for b in weak(total-a,k-1):yield (a,)+b

@lru_cache(None)
def partitions_min2(n,m=2):
    if n==0:return ((),)
    return tuple((a,)+b for a in range(m,n+1) for b in partitions_min2(n-a,a))

@lru_cache(None)
def root_types(p):
    return tuple((q,sats) for q in range(p+1) for sats in partitions_min2(p-q) if q or sats)

@lru_cache(None)
def patterns(p):
    if p==0:return ((),)
    return tuple((r,)+tail for a in range(1,p+1) for r in root_types(a) for tail in patterns(p-a))

def group_sizes(pat):
    return tuple(q for d,sats in pat for q in ((d,) if d else ())+sats)

def balanced(total,q):
    a,b=divmod(total,q)
    return (a,)*(q-b)+(a+1,)*b

@lru_cache(None)
def parent(ls):
    if not ls:return [1],[0],[1]
    A=prod(U(l-1) for l in ls)
    B=add(*(shift(prod(U(L-1) for j,L in enumerate(ls) if i!=j),l) for i,l in enumerate(ls)))
    return A,B,add(A,B)

@lru_cache(maxsize=16384)
def gap_counts(c,roots,hard,mask):
    marks={r for i,r in enumerate(roots) if mask>>i&1}
    must={r for i,r in enumerate(roots) if hard[i] or r not in marks}
    out=[1]+[0]*(c-2)
    for m in range(1,c-1):
        for start in range(c):
            if any((r-start)%c<m for r in must):continue
            pos=[(r-start+1)%c for r in marks if (r-start+1)%c<=m+1]
            if not pos or max(pos)-min(pos)<=1:out[m]+=1
    return out

def vector(pat,arms,bs):
    """pat=(direct_count, satellite group sizes) per root; arms per parent."""
    k=len(pat);c=k+sum(bs);r=[];t=0
    for b in bs:r.append(t);t+=b+1
    hard=tuple(d+sum(sats)>=2 for d,sats in pat)
    w=[];m=0;j=0
    for d,sats in pat:
        A,B,P=parent(arms[j] if d else ())
        j+=bool(d)
        for q in sats:
            _,_,S=parent(arms[j]);A=mul(A,S);B=mul(B,S);P=mul(P,S);j+=1;m+=1
        w.append((A,B,P))
    z=[0]
    for mask in range(1<<k):
        if any(mask>>i&1 and w[i][1]==[0] for i in range(k)):continue
        weight=prod(w[i][int(mask>>i&1)] for i in range(k))
        z=add(z,mul(weight,gap_counts(c,tuple(r),hard,mask)))
    n=c+m+sum(map(sum,arms))
    return tuple((z+[0]*n)[:n-1])

def candidates(n,p,consecutive=False):
    """Generate every necessary shallow template (duplicates may remain)."""
    for pat in patterns(p):
        k=len(pat);m=sum(len(s) for _,s in pat);qs=group_sizes(pat);r=len(qs)
        free=n-k-m-p
        if free<0:continue
        if consecutive:
            # Rotating the cycle lets the single bare run be the last one.
            for b in range(free+1):
                if k+b<3:continue
                total=n-k-b-m
                for offsets in product(range(4),repeat=p):
                    if min(offsets)!=0 or (total-sum(offsets))%p:continue
                    base=(total-sum(offsets))//p
                    if base<1:continue
                    arms=[];j=0
                    for q in qs:
                        ls=tuple(base+v for v in offsets[j:j+q]);j+=q
                        if tuple(sorted(ls))!=ls or max(ls)-min(ls)>1:break
                        arms.append(ls)
                    else:yield pat,tuple(arms),(0,)*(k-1)+(b,)
        else:
            for ex in weak(free,k+r):
                bs=ex[:k]
                if k+sum(bs)<3:continue
                arms=tuple(balanced(q+e,q) for q,e in zip(qs,ex[k:]))
                # Rotate equivalent root+gap+arm triples to a canonical cyclic start.
                chunks=[];j=0
                for (d,s),b in zip(pat,bs):
                    cnt=bool(d)+len(s);chunks.append(((d,s),b,arms[j:j+cnt]));j+=cnt
                key=tuple(chunks)
                if any(key>key[i:]+key[:i] for i in range(1,k)):continue
                yield pat,arms,bs

def frontier(n,p,consecutive=False):
    found={};tested=0
    for tpl in candidates(n,p,consecutive):
        tested+=1;v=vector(*tpl)
        if v in found or any(dominates(w,v) for w in found):continue
        found={w:t for w,t in found.items() if not dominates(v,w)}
        found[v]=tpl
    return found,tested

if __name__=='__main__':
    import argparse,json
    ap=argparse.ArgumentParser();ap.add_argument('n',type=int);ap.add_argument('p',type=int)
    ap.add_argument('--consecutive-only',action='store_true');ap.add_argument('--vectors',action='store_true');a=ap.parse_args()
    if not 1<=a.p<=a.n-3:ap.error('requires n>=p+3, p>=1')
    f,ct=frontier(a.n,a.p,a.consecutive_only)
    print(json.dumps({'n':a.n,'p':a.p,'consecutive_only':a.consecutive_only,'templates_tested':ct,'frontier_size':len(f),**({'frontier':[{'white_coefficients':v,'witness':t} for v,t in sorted(f.items())]} if a.vectors else {})},indent=2))
