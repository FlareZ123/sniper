"""Polynomial-in-k fixed constrained endpoint count via exceptional triples."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb, prod

def compositions(n,d):
    if d==1:
        yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,d-1):yield (a,)+b

def triple_orders(m):
    def walk(w,c):
        if len(w)==3*m:
            yield w;return
        for a in range(m):
            if c[a]<3:
                cc=list(c);cc[a]+=1
                yield from walk(w+((a,c[a]),),tuple(cc))
    yield from walk((),(0,)*m)

def rel(i,j,f,l):
    if j<=f or i>l:return 0
    if i<=f and j>l:return 1
    if i>f and j<=l:return 2
    if i<=f:return 3
    return 4

def solve_order(k,c,m,order):
    R=3*m
    f=[order.index((a,0)) for a in range(m)]
    p=[order.index((a,1)) for a in range(m)]
    l=[order.index((a,2)) for a in range(m)]
    excparent=[m]*m
    emask=0
    crosses=[]
    for a in range(m):
        for b in range(m):
            if a==b:continue
            if f[a]<f[b]<l[b]<l[a]:
                if a<b:return None
                excparent[b]=min(excparent[b],a)
            elif f[a]<f[b]<l[a]<l[b]:
                crosses.append((a,b))
                emask|=1<<(2*b) if a<b else 1<<(2*a+1)
    if emask.bit_count()>c:return None
    sentinel=m+1
    zero=(0,)*(R+1)
    mn0=(sentinel,)*m
    def merge(a,b):return tuple(min(x,y) for x,y in zip(a,b))
    def addvec(a,b):return tuple(x+y for x,y in zip(a,b))
    def first(a):return next(i for i,v in enumerate(a) if v)
    def last(a):return next(i for i in range(R,-1,-1) if a[i])

    @lru_cache(None)
    def local(r,par,i,t,j):
        mask=0;mins=[sentinel]*m;cross=[];containers=[]
        for a in range(m):
            z=rel(i,j,f[a],l[a])
            if z==1:
                if r<=a:return None
                mins[a]=r
            elif z==2:
                if r>a:return None
                containers.append(a)
            elif z>=3:
                if r>a:return None
                if i<=p[a]<j:return None
                mask|=1<<(2*a+(z==4));cross.append(a)
        for a in cross:
            if f[a]<t<=l[a] and par>a and all(b>a for b in containers):
                return None
        if (mask|emask).bit_count()>c:return None
        return mask,tuple(mins)

    @lru_cache(None)
    def forest(par,n):
        if not any(n):return {(zero,0,mn0):1}
        out=defaultdict(int)
        for a in product(*(range(v+1) for v in n)):
            if not any(a):continue
            b=tuple(x-y for x,y in zip(n,a))
            w=prod(comb(x,y) for x,y in zip(n,a))
            for (A,am,an),av in tree(par,a).items():
                la=last(A)
                for (B,bm,bn),bv in forest(par,b).items():
                    if any(B) and la>first(B):continue
                    mask=am|bm
                    if (mask|emask).bit_count()>c:continue
                    out[(addvec(A,B),mask,merge(an,bn))]+=w*av*bv
        return out

    @lru_cache(None)
    def tree(par,n):
        r=max(i for i,v in enumerate(n) if v)
        if r>par:return {}
        rem=list(n);rem[r]-=1;rem=tuple(rem)
        out=defaultdict(int)
        for (A,am,an),av in forest(r,rem).items():
            fi=first(A) if any(A) else R
            la=last(A) if any(A) else 0
            for i in range(fi+1):
                for j in range(max(i,la),R+1):
                    for t in range(i,j+1):
                        loc=local(r,par,i,t,j)
                        if loc is None:continue
                        lm,ln=loc;mask=am|lm
                        if (mask|emask).bit_count()>c:continue
                        B=list(A);B[i]+=1;B[t]+=1;B[j]+=1
                        out[(tuple(B),mask,merge(an,ln))]+=av*(A[t]+1)
        return out

    def exceptional_valid(mask,mins):
        mask|=emask
        if mask.bit_count()!=c or any(not (mask&(3<<(2*a))) for a in range(m)):
            return False
        mins=tuple(min(x,m) for x in mins)
        for a,b in crosses:
            if f[b]<p[a]<l[b] and mins[a]>b and excparent[a]>b:return False
            if f[a]<p[b]<l[a] and mins[b]>a and excparent[b]>a:return False
        return True

    total=0
    for n in compositions(k-m-1,m+1):
        for (A,mask,mins),v in forest(m,n).items():
            if exceptional_valid(mask,mins):total+=v
    # Recursive closures/cache entries can form cycles. Clear between orders.
    tree.cache_clear();forest.cache_clear();local.cache_clear()
    return total

def fixed(k,c,verbose=False):
    if k<1 or c<0:raise ValueError("require k>=1,c>=0")
    if c==0:
        from math import factorial
        return factorial(k-1)*comb(3*k-3,k-1)//(2*k-1)
    if c>2*(k-1):return 0
    result=0
    for m in range((c+1)//2,min(c,k-1)+1):
        total=0;norders=0
        for order in triple_orders(m):
            v=solve_order(k,c,m,order)
            if v is not None:total+=v;norders+=1
        result+=total
        if verbose:print('m',m,'total',total,'orders',norders,flush=True)
    return result

if __name__=='__main__':
    import sys,time
    if len(sys.argv)>1 and sys.argv[1]=='--test':
        values={(4,2):18,(5,2):1300,(6,2):79288,(7,2):4886232,
                (9,1):8898794496,(4,3):0,(5,3):336,(6,3):43292,
                (5,4):12,(5,5):0}
        for (k,c),v in values.items():
            got=fixed(k,c);assert got==v,(k,c,got,v)
            print(k,c,got,flush=True)
        print('PASS')
    else:
        k,c=map(int,sys.argv[1:3]);t=time.monotonic()
        print('fixed',k,c,fixed(k,c,True),'seconds',time.monotonic()-t,flush=True)
