#!/usr/bin/env python3
"""Exact bounded-simple-arity weighted count and lexicographic algorithms."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial, prod

def std(word):
    rank={v:i+1 for i,v in enumerate(sorted(word))}
    return tuple(rank[v] for v in word)

def subpatterns(p,L):
    return frozenset(std(tuple(p[i] for i in ix))
                     for k in range(min(L,len(p))+1)
                     for ix in combinations(range(len(p)),k))

def simple(p):
    n=len(p)
    return all(max(p[a:b])-min(p[a:b])+1!=b-a for a in range(n)
               for b in range(a+2,n+1) if b-a<n)

@lru_cache(None)
def skeletons(s):
    return ((1,2),(2,1))+tuple(p for k in range(4,s+1)
                              for p in permutations(range(1,k+1)) if simple(p))

@lru_cache(None)
def compositions(n,k):
    if n<k:return ()
    if k==1:return ((n,),)
    return tuple((a,)+b for a in range(1,n-k+2) for b in compositions(n-a,k-1))

def inflate(s,children):
    lens=tuple(map(len,children))
    return tuple(x+sum(lens[j] for j in range(len(s)) if s[j]<s[i])
                 for i,p in enumerate(children) for x in p)

@lru_cache(None)
def profilespec(forbidden):
    relevant=frozenset({()}|set().union(*(subpatterns(p,len(p)) for p in forbidden)))
    return relevant,max(map(len,forbidden),default=0)

@lru_cache(None)
def combine(s,profiles,relevant,L):
    ans=set()
    for pp in product(*profiles):
        if sum(map(len,pp))<=L:
            q=inflate(s,pp)
            if q in relevant:ans.add(q)
    return frozenset(ans)

def restricted_eval(A,forbidden=(),s=2,target=None,marginals=False):
    """Weighted count (optionally strictly lex-smaller than target), or
    count and all cell derivatives. Signed integer weights supported."""
    n=len(A)
    if any(len(row)!=n for row in A):raise ValueError('matrix must be square')
    if target is not None and (len(target)!=n or marginals):raise ValueError('bad target or simultaneous target and marginals')
    F=frozenset(tuple(p) for p in forbidden)
    if () in F or (n and (1,) in F):
        return (0,[[0]*n for _ in range(n)]) if marginals else 0
    if not n:return (1,[]) if marginals else int(target is None)
    relevant,L=profilespec(F)
    leafprof=frozenset(p for p in relevant if len(p)<=1)
    def terms(i,j,l):
        for sk in skeletons(s):
            k=len(sk);sign=1 if sk==(1,2) else -1 if sk==(2,1) else 0
            for lens in compositions(l,k):
                coords,opts=[],[];ipos=i
                for a,la in enumerate(lens):
                    jval=j+sum(lens[b] for b in range(k) if sk[b]<sk[a])
                    coord=(ipos,jval,la);coords.append(coord)
                    opts.append(rect(*coord).items());ipos+=la
                for choices in product(*opts):
                    if sign and choices[0][0][0]==sign:continue
                    P=combine(sk,tuple(t[0][1] for t in choices),relevant,L)
                    if F&P:continue
                    rel=next((t[0][2] for t in choices if t[0][2]),0)
                    yield (sign,P,rel),tuple((c,key,v) for c,(key,v) in zip(coords,choices))
    @lru_cache(None)
    def rect(i,j,l):
        if l==1:
            rel=(j+1>target[i])-(j+1<target[i]) if target is not None else 0
            return {(0,leafprof,rel):A[i][j]} if A[i][j] or marginals else {}
        ans=defaultdict(int)
        for parent,kids in terms(i,j,l):ans[parent]+=prod(kid[2] for kid in kids)
        return dict(ans) if marginals else {key:v for key,v in ans.items() if v}
    root=rect(0,0,n)
    value=sum(v for (_,_,rel),v in root.items() if target is None or rel<0)
    if not marginals:return value
    adj=defaultdict(int)
    for key in root:adj[((0,0,n),key)]=1
    for l in range(n,1,-1):
        for i in range(n-l+1):
            for j in range(n-l+1):
                coord=(i,j,l)
                if not any(adj.get((coord,k),0) for k in rect(*coord)):continue
                for parent,kids in terms(*coord):
                    w=adj.get((coord,parent),0)
                    if w:
                        for k,(child,key,v) in enumerate(kids):
                            adj[(child,key)]+=w*prod(t[2] for h,t in enumerate(kids) if h!=k)
    grad=[[sum(adj.get(((i,j,1),k),0) for k in rect(i,j,1)) for j in range(n)] for i in range(n)]
    return value,grad

def restricted_permanent(A,forbidden=(),s=2):
    return restricted_eval(A,forbidden,s)

def restricted_lex_rank(p,forbidden=(),s=2):
    n=len(p)
    return restricted_eval([[1]*n for _ in range(n)],forbidden,s,target=p)

def restricted_unrank(n,k,forbidden=(),s=2,mask=None):
    A=[list(row) for row in mask] if mask is not None else [[1]*n for _ in range(n)]
    if any(v not in (0,1) for row in A for v in row):raise ValueError('mask must be binary')
    if k<0 or k>=restricted_permanent(A,forbidden,s):raise ValueError('rank out of range')
    result=[]
    for i in range(n):
        value,grad=restricted_eval(A,forbidden,s,marginals=True)
        for j in range(n):
            c=A[i][j]*grad[i][j]
            if k<c:
                result.append(j+1);A[i]=[int(t==j) for t in range(n)];break
            k-=c
        else:raise AssertionError('count inconsistency')
    return tuple(result)

def prefix_321(n,prefix):
    t=len(prefix)
    if t>n or len(set(prefix))!=t or any(x<1 or x>n for x in prefix):return 0
    group=[[],[]];fixedpos={};fixedval={}
    for i,x in enumerate(prefix,1):
        b=int(x>i)
        if group[b] and x<=group[b][-1]:return 0
        group[b].append(x);fixedpos[i]=b;fixedval[x]=b
    maxval=[g[-1] if g else 0 for g in group]
    dp=[0]*(n+1);dp[0]=1
    for k in range(1,n+1):
        vals=[fixedval[k]] if k in fixedval else [b for b in (0,1) if k>maxval[b]]
        pos=[fixedpos[k]] if k in fixedpos else (0,1)
        nxt=[0]*(n+1)
        for d,w in enumerate(dp):
            if not w:continue
            for v in vals:
                if v>d:continue
                for e in pos:nxt[d+e-v]+=w
        dp=nxt
    return dp[0]

S3=frozenset(permutations((1,2,3)))
MONO=frozenset(((1,2,3),(3,2,1)))

def prefix_count(n,prefix,forbidden):
    prefix=tuple(prefix);F=frozenset(tuple(p) for p in forbidden)
    if not F<=S3:raise ValueError('only length-three bases here')
    t=len(prefix)
    if t>n or len(set(prefix))!=t or any(x<1 or x>n for x in prefix):return 0
    if not F:return factorial(n-t)
    if F==frozenset(((3,2,1),)):return prefix_321(n,prefix)
    if F==frozenset(((1,2,3),)):return prefix_321(n,tuple(n+1-x for x in prefix))
    if F==MONO:
        if n>=5:return 0
        return sum(not(F&subpatterns(prefix+tail,3)) for tail in permutations(set(range(1,n+1))-set(prefix)))
    A=[[int(i>=t or j+1==prefix[i]) for j in range(n)] for i in range(n)]
    return restricted_permanent(A,F,2)

def rank(p,forbidden):
    p=tuple(p);n=len(p)
    if set(p)!=set(range(1,n+1)) or not prefix_count(n,p,forbidden):raise ValueError('not a member')
    ans=0;used=set()
    for i,v in enumerate(p):
        ans+=sum(prefix_count(n,p[:i]+(u,),forbidden) for u in range(1,v) if u not in used)
        used.add(v)
    return ans

def unrank(n,k,forbidden):
    if k<0 or k>=prefix_count(n,(),forbidden):raise ValueError('rank out of range')
    prefix=();remain=set(range(1,n+1))
    for i in range(n):
        for u in sorted(remain):
            count=prefix_count(n,prefix+(u,),forbidden)
            if k<count:prefix+=(u,);remain.remove(u);break
            k-=count
        else:raise AssertionError('count inconsistency')
    return prefix
