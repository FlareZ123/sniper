#!/usr/bin/env python3
"""Exact extrema-order DP for bipartite/independent-half/split URM.
Expressions: ('v', label, vertex), ('u', A,B), ('r', i,j,A), ('j', i,j,A).
mode='half' chooses independent left shore, mode='bip' chooses both independent;
mode='split' uses a supplied split partition and permits two exceptional right vertices.
A side map (0=left,1=right) can constrain singleton choices in any mode.
"""
from functools import lru_cache
from itertools import combinations
import random, argparse

# Tokens 3*(2*label+side)+kind, kind 0=minimum,1=maximum,2=pending.
def tok(l,s,t): return 3*(2*l+s)+t
def kind(t): return t%3
def side(t): return (t//3)%2
def label(t): return t//6

def project(blocks, rename=lambda t:t):
    bs=[tuple(rename(t) for t in b) for b in blocks]
    first,last={},{}
    for i,b in enumerate(bs):
        for t in b:
            first.setdefault(t,i); last[t]=i
    return tuple(c for i,b in enumerate(bs) if (c:=tuple(sorted({t for t in b if i==(last[t] if kind(t)==1 else first[t])}))))

def pos(bs): return {t:i for i,b in enumerate(bs) for t in b}
def pend(bs): return {t for b in bs for t in b if kind(t)==2}

def singleton_pending(b):
    p=[t for t in b if kind(t)==2]
    return p[0] if len(p)==1 else None

@lru_cache(maxsize=200000)
def merges(a,b):
    if pend(a)&pend(b): return ()
    def go(i,j):
        if i==len(a): yield b[j:]; return
        if j==len(b): yield a[i:]; return
        for x in go(i+1,j): yield (a[i],)+x
        for x in go(i,j+1): yield (b[j],)+x
        pa,pb=singleton_pending(a[i]),singleton_pending(b[j])
        if pa is not None and pb is not None and side(pa)!=side(pb):
            for x in go(i+1,j+1): yield (a[i]+b[j],)+x
    return tuple(set(project(x) for x in go(0,0)))

def rename_order(a,i,j):
    p=pend(a)
    if any(tok(i,s,2) in p and tok(j,s,2) in p for s in (0,1)): return None
    return project(a,lambda t: t+6*(j-i) if label(t)==i else t)

def cross_join(a,r,l):
    p=pos(a); x,y=tok(r,1,1),tok(l,0,0)
    if x not in p or y not in p: return a,0
    if p[x]>p[y]: return None
    if p[x]<p[y]: return a,0
    # The equal event contains exactly these two vertices, hence they are
    # either its pending pair or an already-owned pair (redundant join).
    pr,pl=tok(r,1,2),tok(l,0,2)
    rr,ll=p.get(pr)==p[x],p.get(pl)==p[y]
    if rr!=ll: return None
    if not rr: return a,0
    return tuple(c for b in a if (c:=tuple(t for t in b if t not in (pr,pl)))),1

def solve(e,mode='bip',sides=None):
    assert mode in ('bip','half','split')
    def rec(x):
        op=x[0]; out={}
        def put(a,z,v):
            key=a,z; out[key]=max(out.get(key,-1),v)
        if op=='v':
            _,i,v=x; put((),(),0)
            for s in ((sides[v],) if sides is not None else (0,1)):
                put(((tok(i,s,0),tok(i,s,1),tok(i,s,2)),),(),0)
                if mode=='split' and s==1: put((),(i,),0)
        elif op=='u':
            for (a,z),v in rec(x[1]).items():
                for (b,w),u in rec(x[2]).items():
                    if len(z)+len(w)>2: continue
                    for c in merges(a,b): put(c,tuple(sorted(z+w)),v+u)
        elif op=='r':
            _,i,j,h=x
            for (a,z),v in rec(h).items():
                b=a if i==j else rename_order(a,i,j)
                if b is not None: put(b,tuple(sorted(j if q==i else q for q in z)),v)
        elif op=='j':
            _,i,j,h=x; assert i!=j
            for (a,z),v in rec(h).items():
                p=pos(a)
                if tok(i,0,0) in p and tok(j,0,0) in p: continue
                if mode=='bip' and tok(i,1,0) in p and tok(j,1,0) in p: continue
                if (i in z and tok(j,0,0) in p) or (j in z and tok(i,0,0) in p): continue
                t=cross_join(a,i,j)
                if t is None: continue
                b,w=t; t=cross_join(b,j,i)
                if t is not None: c,u=t; put(c,z,v+w+u)
        else: raise ValueError(op)
        return out
    states=rec(e)
    return max(v+(len(z)//2) for (a,z),v in states.items() if not pend(a) and len(z) in (0,2))

def graph(e):
    op=e[0]
    if op=='v': return {e[2]:e[1]},set()
    if op=='u':
        a,g=graph(e[1]); b,h=graph(e[2]); return a|b,g|h
    _,i,j,h=e; a,g=graph(h)
    if op=='r': return {v:j if l==i else l for v,l in a.items()},g
    return a,g|{tuple(sorted((u,v))) for u,l in a.items() for v,m in a.items() if l==i and m==j}

def literal(n,edges,mode='full'):
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v; adj[v]|=1<<u
    @lru_cache(None)
    def pm(s):
        if not s:return 1
        v=(s&-s).bit_length()-1; q=s^(1<<v); t=q&adj[v]; c=0
        while t:
            b=t&-t;t^=b;c+=pm(q^b)
            if c>=2:return 2
        return c
    def independent(s):
        return all(not(adj[i]&s) for i in range(n) if s>>i&1)
    def bipartite(s):
        col={}
        for i in range(n):
            if not s>>i&1 or i in col:continue
            col[i]=0;todo=[i]
            while todo:
                v=todo.pop()
                for u in range(n):
                    if not((s&adj[v])>>u&1):continue
                    if u in col:
                        if col[u]==col[v]:return False
                    else:col[u]=1-col[v];todo.append(u)
        return True
    ans=0
    for s in range(1<<n):
        m=s.bit_count()
        if m%2 or m<=2*ans or pm(s)!=1:continue
        if mode=='half':
            if not any(independent(sum(1<<i for i in a)) for a in combinations([i for i in range(n) if s>>i&1],m//2)):continue
        if mode=='bip' and not bipartite(s):continue
        ans=m//2
    return ans

def flat(n,edges):
    e=('v',0,0)
    for i in range(1,n):e=('u',e,('v',i,i))
    for i,j in sorted(edges):e=('j',i,j,e)
    return e

def randexpr(n,k,rng):
    e=[('v',rng.randrange(k),i) for i in range(n)]
    def ops(x):
        for _ in range(rng.randrange(4)):
            i,j=rng.sample(range(k),2);x=(rng.choice(('j','j','r')),i,j,x)
        return x
    e=[ops(x) for x in e]
    while len(e)>1:
        i,j=rng.sample(range(len(e)),2); a,b=e[i],e[j]
        e=[x for q,x in enumerate(e) if q not in (i,j)]+[ops(('u',a,b))]
    return e[0]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--exhaustive-n',type=int,default=5);ap.add_argument('--random',type=int,default=300);args=ap.parse_args()
    cnt=0;peak=0
    for n in range(1,args.exhaustive_n+1):
        for l in range(n+1):
            sides={i:int(i>=l) for i in range(n)};cross=list((i,j) for i in range(l) for j in range(l,n));clique=set(combinations(range(l,n),2))
            for mask in range(1<<len(cross)):
                edges={e for j,e in enumerate(cross) if mask>>j&1}
                v=solve(flat(n,edges),'bip',sides); assert v==literal(n,edges),(n,l,edges,v)
                edges|=clique
                v=solve(flat(n,edges),'split',sides); assert v==literal(n,edges),(n,l,edges,v)
                cnt+=2
        print('exhaustive n',n,'comparisons',cnt,flush=True)
    rng=random.Random(291205);rc=0;sc=0
    for rep in range(args.random):
        n=rng.randrange(2,9);e=randexpr(n,rng.randrange(2,5),rng);_,edges=graph(e)
        for mode in ('half','bip'):
            v=solve(e,mode);assert v==literal(n,edges,mode),(e,mode,v,literal(n,edges,mode));rc+=1
        for m in range(1<<n):
            if all(((i,j) not in edges) if (m>>i&1 and m>>j&1) else ((i,j) in edges) if not(m>>i&1 or m>>j&1) else True for i,j in combinations(range(n),2)):
                sides={i:0 if m>>i&1 else 1 for i in range(n)}
                v=solve(e,'split',sides);assert v==literal(n,edges),(e,sides,v,literal(n,edges));sc+=1;break
        if rep%50==49: print('random',rep+1,'comparisons',rc,'split',sc,flush=True)
    print('PASS',cnt,'exhaustive bip/split',rc,'random half/bip',sc,'random split; seed 291205')
if __name__=='__main__':main()
