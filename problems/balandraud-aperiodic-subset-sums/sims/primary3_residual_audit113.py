#!/usr/bin/env python3
"""Independent exact check of A41 and A60's 3-primary residual proof.
No imports from the author checkers. Generates subgroup lattices top-down
via kernels of nonzero linear forms on H/3H; tests every actual origin
occupancy in triangle/overlap cases; direct set operations for censuses.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product, combinations
from math import comb, isqrt

F=lambda n: 1+(n+1)**2//4
T=lambda n: n*(n+1)//2
powers=lambda M: [3**i for i in range(1,20) if 3**i<M]

@lru_cache(None)
def Q(c,L):
    assert c>=0 and L>=1
    return 1+sum(F((c+i)//L)-1 for i in range(L))

@lru_cache(None)
def A(M,h,m):
    lim=min(h-1,(F(m)-1)//(M//h))
    a=isqrt(4*lim-1)-1
    assert F(a)<=lim<F(a+1)
    return a

def ms(M):
    return [m for m in range(1,2*isqrt(M)+3) if 2*F(m)>M+1 and F(m-1)<M and m*m<4*M]

# q=0 means cyclic; q=1 means noncyclic and loose hypergeom caps.
def cap(M,h,m,d,q):
    a=A(M,h,m)
    bound=(a+1)//2+d if q==0 else (a+({81:3,243:5,729:12}[M]))//2+d
    return min(a,bound,(h-1)//2,3 if q and h==9 else a)

@lru_cache(None)
def zbound(M,h,s,a,occupied=False):
    c=s-a
    assert c>=0
    z=c+1
    for j,B in [(3,0 if occupied else 1)]+([(9,7)] if M==729 and h>=9 else []):
        assert h%j==0
        z=max(z,Q(c,h//j+B),Q(c-min(c,B),h//j)+min(c,B))
    return z

def group(dims):
    els=list(product(*(range(d) for d in dims)))
    zero=tuple(0 for _ in dims)
    add=lambda a,b: tuple((x+y)%d for x,y,d in zip(a,b,dims))
    neg=lambda a:tuple(-x%d for x,d in zip(a,dims))
    triple=lambda a:tuple(3*x%d for x,d in zip(a,dims))
    return els,zero,add,neg,triple

# Descend every index-3 kernel from each H. Quotient coordinate map is
# constructed by extending an independent basis one element at a time.
def subgroup_counts(dims):
    els,zero,add,neg,triple=group(dims)
    root=frozenset(els);seen={root};stack=[root]
    while stack:
        H=stack.pop();base={triple(x) for x in H};rank=0
        coord={x:() for x in base}
        for a in sorted(H):
            if a in coord: continue
            old=list(coord.items());aa=add(a,a)
            for x,v in old:
                coord[x]=v+(0,)
                coord[add(x,a)]=v+(1,)
                coord[add(x,aa)]=v+(2,)
            rank+=1
        assert len(coord)==len(H) and len(H)==len(base)*3**rank
        for f in product(range(3),repeat=rank):
            if next((a for a in f if a),0)!=1: continue
            K=frozenset(x for x,v in coord.items() if sum(a*b for a,b in zip(f,v))%3==0)
            assert len(K)*3==len(H)
            if K not in seen:seen.add(K);stack.append(K)
    counts=Counter(map(len,seen));del counts[1];del counts[len(els)]
    return dict(counts)

@lru_cache(None)
def bad_split(r,a,D):
    n=r//2
    return sum(comb(a,x)*comb(r-a,n-x) for x in range(max(0,n-r+a),min(a,n)+1) if abs(2*x-a)>D)

def check_splits():
    result=[]
    for dims in [(81,3),(243,3),(81,9),(81,3,3)]:
        M=1
        for d in dims:M*=d
        counts=subgroup_counts(dims);D=5 if M==243 else 12;worst=Fraction(0);checks=0
        for m in ms(M):
            for r in range(m%2,m+1,2):
                den=comb(r,r//2)
                num=sum(k*max(bad_split(r,a,D) for a in range(min(r,A(M,h,m))+1)) for h,k in counts.items())
                assert num<den
                worst=max(worst,Fraction(num,den));checks+=1
        result.append((dims,[counts[h] for h in sorted(counts)],checks,worst))
    return result

@lru_cache(None)
def census(dims,c):
    els,zero,add,neg,triple=group(dims)
    reps=[x for x in els if x<neg(x)]
    lines=[x for x in reps if triple(x)==zero]
    count=0;best=len(els)+1
    for W in combinations(reps,c):
        Y={zero}
        for x in W:Y|={add(y,x) for y in Y}
        # Every nonzero period of a 3-group contains a nonzero order-3
        # period; one representative per opposite pair suffices.
        if any(all(add(y,p) in Y for y in Y) for p in lines):continue
        count+=1;best=min(best,len(Y))
    return len(reps),comb(len(reps),c),count,best

def req_sizes(m,k):
    req={(m//2,0),(m-m//2,0)}
    if m==2*k:req|={(k-1,0),(k-1,1),(k+1,1)}
    # Only the two weak endpoint steps need deletion sizes.
    for s,d in list(req):
        while s>=k:
            s-=1;req.add((s,d))
    return sorted(req)

def word_ball(U,c,t):
    checks=0
    for y in range(F(c),t):
        b=min(y,U-y);alpha=y-F(c-1)
        # Explicit sorted maximum allowed distances, rather than a
        # weighted closed formula for the cumulative ball bound.
        upper=sum(min(b,((i+2*c-1)//(2*c))*alpha) for i in range(1,U))
        assert upper<b*(U-b),(U,c,y,t,upper,b*(U-b))
        checks+=1
    return checks

def triangle(M,m,s,d,q,C):
    k=isqrt(M);t=(T(s)+2)//2;c=s-1;U=M//3
    assert s<=k-1 and 2*s*s+3*s<=2*M+5 and 2*(T(s)+1)<=M
    for h in powers(M):
        if h<9 or h==M//3:continue
        for n in powers(M):
            if n>h:break
            l=(n//2).bit_length()
            hb=2 if n==3 else 7 if n==9 else (n+1)//2
            for a in range(l,min(s,cap(M,h,m,d,q))+1):
                z=zbound(M,h,s,a,n==3)
                assert z>=M//h or z*max((h//n)*hb,F(a),7 if h==9 and a>=3 else 0)>=T(s)+1,(M,m,s,d,q,h,n,a,z)
                C['nonline origin']+=1
    # Occupied line lift can use only a=1; check opposite-residue repair.
    assert 2*F(c)+F(c-2)>=T(s)+1
    if M==81:
        # For noncyclic residuals include every possible order-27
        # quotient type; the rank-two row actually needs only the first two.
        for dims in ([(27,)] if q==0 else [(27,),(9,3),(3,3,3)]):
            r,total,count,best=census(dims,c)
            assert not count or best>=t,(dims,c,best,t)
            C['line census']+=1
        return
    C['word rows']+=word_ball(U,c,t)
    for n in powers(U):
        for l in range(1,(U//n-1)//2+1):
            if c<=l*n:continue
            for a in range(max(1,c-l*n),min(c,(n-1)//2,cap(M,3*n,m,d,q)-1)+1):
                assert c-a>=l*(n-a+1)
                C['nonfaith profiles']+=1
                for N in powers(U):
                    if N<n:continue
                    # Explicitly check every feasible lifted origin count.
                    poss=[a] if N==n else range(a,min(c,(N-1)//2,cap(M,3*N,m,d,q)-1)+1)
                    for aa in poss:
                        z=max(1,Q(c-aa,N)-2)
                        if M==243 and n==N==3 and a==1 and l==4 and c==13:
                            z=max(z,3*(8 if q else 10)-4)
                        assert z>=U//N or N*z+1>=t,(M,m,s,d,q,n,l,a,N,aa,z,t)
                        C['nonfaith origins']+=1

def weak(M,m,s,d,q,C):
    k=isqrt(M)
    assert s in (k,k+1)
    for h in powers(M):
        for l in range(3,M//h+1,2):
            if (l-1)*h>=2*s:break
            out=(l-1)*h//3+1
            if M==729 and h>=9:out=min(out,(l-1)*h//9+7)
            assert cap(M,h,m,d,q)+out<s,(M,m,s,d,q,h,l)
            C['weak faithfulness']+=1
    prev=T(k-1)+1 if s==k else T(k)
    target=T(s) if s==k else T(s)-1
    b=min(prev,M-target+1)
    assert 2*b>=s*(s-3) and prev+s-1>=target

def project(M,m,s,d,q,h,C):
    v=M//h
    for N in powers(M):
        if N<h or N==M//3:continue
        for a in range(min(s,cap(M,N,m,d,q))+1):
            v=min(v,(N//h)*min(M//N,zbound(M,N,s,a)))
            C['overlap origin']+=1
    return v

def check(M,q,rows=None):
    C=Counter();k=isqrt(M)
    for m in ms(M) if rows is None else rows:
        C['cardinalities']+=1
        req=req_sizes(m,k)
        for s,d in req:
            assert s-cap(M,M//3,m,d,q)>=2,(M,m,s,d,q)
            if s<=k-1:
                triangle(M,m,s,d,q,C);C['strong rows']+=1
            else:
                weak(M,m,s,d,q,C);C['weak rows']+=1
        low=lambda s:T(s)+(1 if s<=k-1 else 0 if s==k else -1)
        if m<=2*k-2:
            assert low(m//2)+low((m+1)//2)-1>=F(m)
        elif M!=243 or m==31:
            assert low(m//2)+low((m+1)//2)>M
        else:
            pairs=[(14,15,0,0,226)] if m==29 else [(15,15,0,0,240),(14,16,0,1,241)]
            for s,t,d,e,total in pairs:
                assert low(s)+low(t)==total and total!=M
                # KST type II cyclic interval: both lengths of the
                # weak half and complement are >= its cardinality.
                for x in (s,t):
                    if x>=k:assert min(low(x),M-low(x))>=x
                for h in powers(M):
                    a=project(M,m,s,d,q,h,C);b=project(M,m,t,e,q,h,C)
                    assert a+b>=M//h+2,(M,m,s,t,h,a,b)
                    C['overlap pairs']+=1
    return C

# Every invariant-factor type, with the global order-three collision budget.
def partitions(n,maximum=None):
    if n==0:yield ()
    else:
        for j in range(min(n,maximum or n),0,-1):
            for tail in partitions(n-j,j):yield (j,)+tail

def rank_admissible(M,r,m):
    R=3**r;b=M//R;t,u=divmod(m,b)
    return (b-u)*comb(t,2)+u*comb(t+1,2)<=(R-1)//2

def all_types():
    checked=0;discarded=0;types=0;unions=0;maximum=Fraction(0);C=Counter()
    for D in (4,5,6):
        M=3**D
        for p in partitions(D):
            dims=tuple(3**a for a in p);r=len(p)
            rows=[m for m in ms(M) if rank_admissible(M,r,m)]
            discarded+=len(ms(M))-len(rows)
            if not rows:continue
            types+=1;checked+=len(rows)
            if r==1:
                C+=check(M,0,rows)
                print('type',dims,'rows',rows,'cyclic chain')
                continue
            counts=subgroup_counts(dims);delta={81:3,243:5,729:12}[M]
            worst=Fraction(0)
            for m in rows:
                for r0 in range(m%2,m+1,2):
                    den=comb(r0,r0//2)
                    num=sum(n*max(bad_split(r0,a,delta) for a in range(min(r0,A(M,h,m))+1)) for h,n in counts.items())
                    assert num<den
                    worst=max(worst,Fraction(num,den));unions+=1
            maximum=max(maximum,worst)
            print('type',dims,'rows',rows,'counts',[counts[h] for h in sorted(counts)],'union',worst)
            C+=check(M,1,rows)
    print('ALL TYPES',types,'surviving type-cardinality rows',checked,'discarded',discarded,'split unions',unions,'largest union',maximum,'triangle/endpoint checks',dict(C))
    assert checked+discarded==sum(len(list(partitions(D)))*len(ms(3**D)) for D in (4,5,6))
    print('PASS: all invariant-factor types at orders 81,243,729')

if __name__=='__main__':
    for x in check_splits():print('split',x)
    for dims,c in [((9,),3),((3,3),3),((9,),4),((27,),4),((9,3),4),((3,3,3),4),((27,),6),((27,),7)]:
        r,tot,n,best=census(dims,c);print('census',dims,c,r,tot,n,best)
        if c==3:assert not n or best>=7
        if dims==(9,) and c==4:assert n==0
        if c==4 and dims!=(9,):assert not n or best>=(10 if dims==(27,) else 8)
    total=Counter()
    for M,q in [(81,0),(243,0),(729,0),(243,1),(729,1)]:
        C=check(M,q);print(M,'noncyclic' if q else 'cyclic',dict(C));total+=C
    print('TOTAL',dict(total));assert total['cardinalities']==58
    print('PASS: independent combined 3-primary residual audit')

    all_types()
