"""Finite diagnostics for the analytic greedy and expansion theorems.
Run python3 weighted_prefix_agent16.py (stdlib only).
"""
from itertools import product, combinations
from collections import Counter
from functools import lru_cache

R = [(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
     (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]

def ud(C):
    seen=set(); todo=[v[len(u):] for u in C for v in C if u!=v and v.startswith(u)]
    while todo:
        x=todo.pop()
        if x in seen: continue
        seen.add(x)
        for a in C:
            if x==a: return False
            if x.startswith(a): todo.append(x[len(a):])
            elif a.startswith(x): todo.append(a[len(x):])
    return True

def profile(C):
    p=Counter()
    for w in C: p[len(w)]+=1<<w.count('a')
    return tuple(p[k] for k in range(1,max(p,default=0)+1))

def expand(s):
    return tuple([s[0]]+[s[i]+s[i-1] for i in range(1,len(s))]+[s[-1]])

def greedy(W):
    s=(1,); n=0
    for w in W:
        a=list(expand(s))
        for i in reversed(range(len(a))):
            t=min(a[i],w>>i); a[i]-=t; w-=t<<i; n+=t
        if w: return None
        s=tuple(a)
        supp=[i for i,c in enumerate(s) if c]
        assert not supp or supp==list(range(supp[0],supp[-1]+1))
    return n

def witness(t):
    K=15*t; s=2*t+1
    C={'a'*(t*i+r)+'b'+'a'*(t*j) for i,j in R for r in range(t)}
    m=Counter(map(len,C)); P={'a'*K}; used=set(); z=s+1
    for k in range(1,K):
        demand=m[k]
        if 7*t+1<=k<=8*t-1:
            demand-=1
            for _ in range(2):
                assert s<z<=k
                P.add('a'*(s-1)+'b'+'a'*(z-s-1)+'b'+'a'*(k-z)); z+=1
        for _ in range(demand):
            i=next(i for i in range(1,k+1) if i not in used and not(t>1 and i==s and k<=8*t))
            used.add(i); P.add('a'*(i-1)+'b'+'a'*(k-i))
    assert len(C)==16*t and len(P)==17*t-2
    assert profile(C)==profile(P)
    Q=sorted(P)
    assert all(not v.startswith(u) for u,v in zip(Q,Q[1:]))
    return C,P

@lru_cache(None)
def allprofiles(s,depth):
    if depth==0: return {()}
    a=expand(s); out=set()
    for pick in product(*(range(c+1) for c in a)):
        w=sum(c<<i for i,c in enumerate(pick))
        rem=tuple(x-y for x,y in zip(a,pick))
        out.update((w,)+tail for tail in allprofiles(rem,depth-1))
    return out

def main():
    D=3; possible=allprofiles((1,),D); checked=0
    for W in product(*(range(3**k+1) for k in range(1,D+1))):
        assert (greedy(W) is not None)==(W in possible)
        checked+=1
    print('exact depth-3 profile checks',checked,len(possible))
    words=[''.join(x) for k in range(1,5) for x in product('ab',repeat=k)]
    seen=set(); nc=0
    for n in range(1,6):
        for C in combinations(words,n):
            if ud(C):
                nc+=1; w=profile(C); seen.add(w); assert greedy(w) is not None
    print('UD cases',nc,'distinct profiles',len(seen))
    for t in range(1,101):
        C,P=witness(t)
        if t<=5: assert ud(C)
    print('expansion witnesses t=1..100; UD tested t=1..5')

if __name__=='__main__': main()
