"""Exact diagnostics for the complete Pareto-minimal frontier (Agent13).
Run python pareto_min_agent13.py 13; no external dependencies."""
from functools import reduce,lru_cache
from itertools import product
import random,sys

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c

def mul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        if v:
            for j,w in enumerate(b):c[i+j]+=v*w
    return c

def prod(a):return reduce(mul,a,[1])
def shift(a,j):return [0]*j+a if a else []
def trim(a):
    while a and not a[-1]:a.pop()
    return a

@lru_cache(None)
def rooted(t):
    info=[rooted(u) for u in t]
    totals=[add(a,b) for a,b,_,_ in info]
    A=prod(totals);B=[]
    for i,(_,_,n,p) in enumerate(info):
        if p:B=add(B,shift(prod(totals[:i]+totals[i+1:]),n))
    return A,B,1+sum(i[2] for i in info),len(info)<=1 and all(i[3] for i in info)

def cycle(trees):
    c=len(trees);rs=[rooted(t) for t in trees];P=[add(a,b) for a,b,_,_ in rs]
    F=prod(P)
    for i in range(c):
        for m in range(1,c-1):
            wh=[(i+j)%c for j in range(1,m+1)]
            if any(not rs[w][3] for w in wh):break
            end=(i+m+1)%c
            intern=[j+1 for j,w in enumerate(wh) if rs[w][2]>1]
            if intern and intern[-1]-intern[0]>=2:continue
            R=prod(P[j] for j in range(c) if j not in wh and j not in (i,end))
            term=[]
            for a,b in product(range(2),repeat=2):
                barriers=([0] if a else [])+intern+([m+1] if b else [])
                if barriers and barriers[-1]-barriers[0]>1:continue
                term=add(term,mul(rs[i][a],rs[end][b]))
            F=add(F,shift(mul(R,term),sum(rs[w][2] for w in wh)))
    return tuple(trim(F))

@lru_cache(None)
def rt(n):
    if n==1:return ((),)
    pool=[(i,t) for i in range(1,n) for t in rt(i)]
    out=[]
    def rec(s,k,l):
        if s==0:out.append(tuple(l));return
        for j in range(k,len(pool)):
            m,t=pool[j]
            if m>s:break
            rec(s-m,j,l+[t])
    rec(n-1,0,[])
    return tuple(out)
@lru_cache(None)
def sz(t):return 1+sum(map(sz,t))
@lru_cache(None)
def leaves(t):return sum(map(leaves,t)) if t else 1

def compositions(k,m):
    if k==1:
        yield (m,);return
    for i in range(1,m-k+2):
        for t in compositions(k-1,m-i):yield (i,)+t

def uni(n):
    for c in range(3,n+1):
        for comp in compositions(c,n):
            if comp[0]!=min(comp):continue
            for ts in product(*(rt(i) for i in comp)):
                ks=tuple((sz(t),t) for t in ts)
                if ks!=min(ks[i:]+ks[:i] for i in range(c)):continue
                rs=ks[::-1]
                if ks>min(rs[i:]+rs[:i] for i in range(c)):continue
                yield ts

def dom(a,b):return len(a)<=len(b) and all(x<=y for x,y in zip(a,b))

def candidates(n,p):
    e=int(n>p+3);K=(1,p+2,2*p)
    if p==2:return {'K':K,'V':(1,3)+(5,)*(n-4)+(2,)}
    Q=(1,p+1,2*p,(p-1)*(1+e))
    if p==3:return {'K':K,'Q':Q,'V':(1,3,6)+(8,)*(n-6)+(7,)}
    R=tuple(trim([1,p+1,3*p-4,e*(2*p-4)]))
    T1=tuple(trim([1,p,2*p-1,3*p-4,e*(2*p-4)]))
    d={'K':K,'Q':Q,'R':R,'T1':T1}
    if p>=5:d['T2']=tuple(trim([1,p,3*p-6,3*p-7,e*(2*p-6)]))
    if p>=6:d['S']=(1,p,4*p-12,4*p-16)
    return d

def frontier(d):return {k:v for k,v in d.items() if not any(w!=v and dom(w,v) for w in d.values())}

def graphstar(q,stem):
    t=tuple(() for i in range(q))
    for i in range(stem):t=(t,)
    return t

def witness(n,p,k):
    e=n-p-3
    if k=='V':return (graphstar(1,0),graphstar(1,n-5),()) if p==2 else (graphstar(1,0),graphstar(1,0),graphstar(1,n-6))
    v={'K':(p,0,0),'Q':(p-1,1,0),'R':(p-2,2,0),'T1':(p-2,1,1),'T2':(p-3,2,1),'S':(p-4,2,2)}[k]
    return tuple(graphstar(q,e if i==0 else 0) for i,q in enumerate(v))

def check(n,p):
    d=candidates(n,p)
    for k,v in d.items():assert cycle(witness(n,p,k))==v,(n,p,k,cycle(witness(n,p,k)),v)
    return d

def freeze(t):return tuple(map(freeze,t))

if __name__=='__main__':
    m=0
    for n in range(5,int(sys.argv[1] if len(sys.argv)>1 else 13)+1):
        cand={p:check(n,p) for p in range(2,n-2)}
        count=0
        for ts in uni(n):
            p=sum(leaves(t) for t in ts if t)
            if p<2:continue
            a=cycle(ts)
            assert any(dom(v,a) for v in cand[p].values()),(n,p,a,ts,cand[p])
            count+=1
        m+=count
        print(n,count,m,flush=True)
    for p in range(2,31):
        for n in (p+3,p+4,p+20):check(n,p)
    random.seed(13)
    for k in range(20000):
        c=random.randint(3,25);n=random.randint(c+1,c+30)
        ts=[[] for i in range(c)];nodes=ts[:]
        for _ in range(n-c):
            q=[];random.choice(nodes).append(q);nodes.append(q)
        ts=tuple(map(freeze,ts));p=sum(leaves(t) for t in ts if t)
        if p<2:continue
        a=cycle(ts)
        assert any(dom(v,a) for v in candidates(n,p).values()),(n,p,a,ts)
    print("All witnesses, exhaustive and random checks passed.")
