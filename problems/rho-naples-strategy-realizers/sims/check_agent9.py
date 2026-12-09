from itertools import product
from functools import lru_cache

def park(a,r,lo=1,hi=None):
    n=len(a); hi=n if hi is None else hi; free=set(range(lo,hi+1)); p=[]
    for ai,ri in zip(a,r):
        x=next((x for x in range(ai,max(lo,ai-ri)-1,-1) if x in free),None)
        if x is None:x=next((x for x in range(ai+1,hi+1) if x in free),None)
        if x is None:return None
        p.append(x);free.remove(x)
    return tuple(p)

def canonical(a,p):return tuple(max(ai-pi,0) for ai,pi in zip(a,p))

def all_trees(a):
    n=len(a)
    @lru_cache(None)
    def data(l,h):
        if l>h:return (),()
        size=h-l+1
        A=[i for i,x in enumerate(a) if l<=x<=h][:size]
        if len(A)<size:return tuple(A),()
        j=A[-1]; rest=A[:-1]
        P=tuple(p for p in range(l,h+1) if all(a[i]!=p for i in rest) and sum(a[i]<p for i in rest)==p-l)
        return tuple(A),P
    @lru_cache(None)
    def trees(l,h):
        if l>h:return ((),)
        A,P=data(l,h)
        if len(A)<h-l+1:return ()
        j=A[-1]
        return tuple(tuple(sorted(L+((j,p),)+R)) for p in P for L in trees(l,p-1) for R in trees(p+1,h))
    return data,trees

def componentwise_le(r,s):return all(x<=y for x,y in zip(r,s))

def mins(a):
    n=len(a);data,trees=all_trees(a)
    @lru_cache(None)
    def sat(l,h,r):
        if l>h:return True
        A,P=data(l,h)
        if len(A)<h-l+1:return False
        j=A[-1]
        return any(r[j]>=max(a[j]-p,0) and sat(l,p-1,r) and sat(p+1,h,r) for p in P)
    @lru_cache(None)
    def min_trees(l,h):
        if l>h:return ((),)
        A,P=data(l,h)
        if len(A)<h-l+1:return ()
        j=A[-1]; out=[]
        for p in P:
            for L in min_trees(l,p-1):
                for R in min_trees(p+1,h):
                    T=tuple(sorted(L+((j,p),)+R))
                    r=[0]*n
                    for i,x in T:r[i]=max(a[i]-x,0)
                    r=tuple(r)
                    if p>a[j] and any(a[j]<=q<p and sat(l,q-1,r) and sat(q+1,h,r) for q in P):continue
                    out.append(T)
        return tuple(out)
    return min_trees(1,n),lambda r:sat(1,n,tuple(r))

def check(n):
    cnt=0;domroots=0;outcnt=0
    for a in product(range(1,n+1),repeat=n):
        data,trees=all_trees(a)
        T=trees(1,n)
        r2p={canonical(a,tuple(x for i,x in t)):tuple(x for i,x in t) for t in T}
        if len(r2p)!=len(T):raise Exception('not injective',a,T)
        for r,p in r2p.items():
            if park(a,r)!=p:raise Exception('canonical invalid',a,r,p,park(a,r))
        minimal={r for r in r2p if not any(s!=r and componentwise_le(s,r) for s in r2p)}
        rec,_=mins(a)
        recmin={canonical(a,tuple(x for i,x in t)) for t in rec}
        if minimal!=recmin:raise Exception('min rec',a,minimal,recmin)
        outcnt+=len(minimal)
        for r,p in r2p.items():
            for s,q in r2p.items():
                if r!=s and componentwise_le(r,s):
                    if p[-1]>q[-1]:raise Exception('root monotonic fail',a,r,s,p,q)
                    domroots+=p[-1]!=q[-1]
        if n<=4:
            for r in product(*(range(i) for i in range(1,n+1))):
                b=park(a,r) is not None
                if b!=any(componentwise_le(s,r) for s in minimal):raise Exception('formula failure',a,r,b,minimal)
                cnt+=1
    print(n,'pref',n**n,'min vectors',outcnt,'strategy tests',cnt,'cross-root dom',domroots,flush=True)
if __name__=='__main__':
 import sys
 for n in range(1,int(sys.argv[1])+1):check(n)

def choice(free,a,r):
    back=[p for p in free if a-r<=p<=a]
    if back:return max(back)
    front=[p for p in free if p>a]
    return min(front) if front else None

def bounds(n,free,p,r):
    if p is None:return (max(free)+r+1,n)
    below=[u for u in free if u<p]
    above=[v for v in free if v>p]
    L=min(p,max(below)+r+1) if below else 1
    U=min(p+r,min(above)-1 if above else n)
    return L,U

def check_inverse(n):
    cnt=0
    for mask in range(1,1<<n):
        free={i+1 for i in range(n) if mask>>i&1}
        for r in range(n):
            for p in list(free)+[None]:
                L,U=bounds(n,free,p,r)
                for a in range(1,n+1):
                    assert (choice(free,a,r)==p)==(L<=a<=U),(n,free,a,r,p,L,U)
                    cnt+=1
    print('inverse',n,cnt,flush=True)

def trace_boxes(n,r,success):
    def go(free,i,box):
        if i==n:
            if success:yield box
            return
        if not success:
            L,U=bounds(n,free,None,r[i])
            if L<=U:yield box+((L,U),)+((1,n),)*(n-i-1)
        for p in sorted(free):
            L,U=bounds(n,free,p,r[i])
            if L<=U:yield from go(free-{p},i+1,box+((L,U),))
    return tuple(go(set(range(1,n+1)),0,()))

def box_intersection(A,B):
    C=tuple((max(l,x),min(h,y)) for (l,h),(x,y) in zip(A,B))
    return C if all(l<=h for l,h in C) else None

def volume(B):
    from math import prod
    return prod(h-l+1 for l,h in B)

def check_realizers(n):
    from collections import Counter
    strategies=list(product(*(range(i) for i in range(1,n+1))))
    masks=Counter(sum(1<<j for j,r in enumerate(strategies) if park(a,r) is not None) for a in product(range(1,n+1),repeat=n))
    tops=[sum(1<<j for j,s in enumerate(strategies) if componentwise_le(r,s)) for r in strategies]
    downs=[sum(1<<j for j,s in enumerate(strategies) if componentwise_le(s,r)) for r in strategies]
    allmask=(1<<len(strategies))-1
    def upsets(i,U,D):
        while i<len(strategies) and ((U|D)>>i&1):i+=1
        if i==len(strategies):yield U;return
        if not tops[i]&D:yield from upsets(i+1,U|tops[i],D)
        if not downs[i]&U:yield from upsets(i+1,U,D|downs[i])
    boxes={(j,b):trace_boxes(n,r,b) for j,r in enumerate(strategies) for b in (True,False)}
    count=0
    for mask in upsets(0,0,0):
        M=[j for j in range(len(strategies)) if mask>>j&1 and mask&downs[j]==1<<j]
        F=[j for j in range(len(strategies)) if not mask>>j&1 and (allmask^mask)&tops[j]==1<<j]
        groups=sorted([boxes[j,True] for j in M]+[boxes[j,False] for j in F],key=len)
        parts=[((1,n),)*n]
        for group in groups:
            parts=[C for A in parts for B in group if (C:=box_intersection(A,B)) is not None]
            if not parts:break
        assert sum(volume(B) for B in parts)==masks[mask],(n,mask,M,F,parts,masks[mask])
        count+=1
    print('realizers',n,'upsets',count,'realizable',len(masks),'preferences',sum(masks.values()),flush=True)

if __name__=='__main__':
 for n in range(1,9):check_inverse(n)
 for n in range(1,5):check_realizers(n)
