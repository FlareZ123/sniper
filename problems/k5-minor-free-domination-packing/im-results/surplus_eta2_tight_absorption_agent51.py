#!/usr/bin/env python3
"""Exact surplus-two absorption of the tight order-17 component.
Standard library. See surplus-eta2-classification-agent51.md.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, permutations

def bits(mask):
    while mask:
        x=mask&-mask
        yield x.bit_length()-1
        mask^=x

def adjacency(n, es):
    g=[0]*n
    for a,b in es:g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)

def canonical(n, es):
    g=adjacency(n,es)
    cells=tuple(tuple(v for v in range(n) if g[v].bit_count()==d)
                for d in sorted({x.bit_count() for x in g}))
    def refine(P):
        while True:
            masks=[sum(1<<v for v in C) for C in P]
            Q=[]
            for C in P:
                groups={}
                for v in C:
                    key=tuple((g[v]&m).bit_count() for m in masks)
                    groups.setdefault(key,[]).append(v)
                Q.extend(tuple(groups[k]) for k in sorted(groups))
            Q=tuple(Q)
            if Q==P:return P
            P=Q
    def rec(P):
        P=refine(P)
        if all(len(C)==1 for C in P):
            lab={C[0]:i for i,C in enumerate(P)}
            return tuple(sorted(tuple(sorted((lab[a],lab[b]))) for a,b in es))
        i=next(i for i,C in enumerate(P) if len(C)>1)
        C=P[i]
        return min(rec(P[:i]+((v,),tuple(w for w in C if w!=v))+P[i+1:]) for v in C)
    return rec(cells)

def replace(n,es):
    g=adjacency(n,es);out=set()
    for x,u,v,y in permutations(range(n),4):
        if (g[u].bit_count()!=2 or g[v].bit_count()!=2
                or not(g[x]>>u&1 and g[u]>>v&1 and g[v]>>y&1)):continue
        old=[i for i in range(n) if i not in (u,v)];mp={i:j for j,i in enumerate(old)}
        E=[(mp[a],mp[b]) for a,b in es if a in mp and b in mp]
        a,b,c,d,w=range(n-2,n+3)
        E += [(a,b),(b,c),(c,d),(d,w),(w,a),(mp[x],a),(mp[x],d),(mp[y],w)]
        out.add(canonical(n+3,E))
    return out

def tight17():
    es={canonical(5,[(i,(i+1)%5) for i in range(5)])}
    for n in (5,8,11,14):
        es={e for E in es for e in replace(n,E)}
        print('tight',n+3,len(es),flush=True)
    assert len(es)==1
    return next(iter(es))

def max_is(n,es):
    em=[(1<<a)|(1<<b) for a,b in es]
    for r in range(n,0,-1):
        ans=[sum(1<<i for i in s) for s in combinations(range(n),r)]
        ans=[m for m in ans if not any(m&e==e for e in em)]
        if ans:return tuple(ans)

def factor_critical(g):
    @lru_cache(None)
    def perfect(m):
        if not m:return True
        x=m&-m;i=x.bit_length()-1
        return any(perfect(m^x^(1<<j)) for j in bits(g[i]&m))
    return all(perfect(((1<<len(g))-1)^(1<<i)) for i in range(len(g)))

def distances(g,s,omit=None):
    d=[10**6]*len(g);d[s]=0;q=deque([s])
    while q:
        a=q.popleft()
        for b in bits(g[a]):
            if omit and ((a,b)==omit or (b,a)==omit):continue
            if d[b]>d[a]+1:d[b]=d[a]+1;q.append(b)
    return d

def direct_masks(n,es):
    def rec(k,used,direct):
        if k==len(es):
            w=[];cent=[];N=n
            for j,(a,b) in enumerate(es):
                if j in direct:w.append((a,b));cent.append((a,b))
                else:w.extend(((a,N),(N,b)));cent.append((N,));N+=1
            g=adjacency(N,w)
            if all(distances(g,a,(a,b))[b]>=7 for a,b in w):yield tuple(direct),g,cent
            return
        yield from rec(k+1,used,direct)
        a,b=es[k];m=(1<<a)|(1<<b)
        if not used&m:yield from rec(k+1,used|m,direct+[k])
    yield from rec(0,0,[])

def patterns(n,es,W,cent,mis):
    N=len(W);D=[distances(W,i) for i in range(N)]
    near=[x&((1<<n)-1) for x in W]
    ad=[near[i]|((1<<i) if i<n else 0) for i in range(N)]
    ec=[sum(1<<e for e,cs in enumerate(cent) if i in cs) for i in range(N)]
    s0=[sum(1<<j for j in range(n) if D[i][j]<=2) for i in range(N)]
    ps=set();selfp=set()
    def rec(opts,start,cur,S,E,A,is_out):
        if all(S&m for m in mis):
            p=(S,E,A);ps.add(p)
            if is_out and not A:selfp.add(p)
        for k in range(start,len(opts)):
            v,l=opts[k]
            if any(D[v][w]+l+t<8 for w,t in cur):continue
            if l==1:rec(opts,k+1,cur+[(v,l)],S|ad[v],E|ec[v],A|((1<<v) if v<n else 0),is_out)
            else:rec(opts,k+1,cur+[(v,l)],S|(1<<v),E,A,is_out)
    opts=[(v,1) for v in range(N)]+[(v,2) for v in range(n)]
    rec(opts,0,[],0,0,0,True)
    for z in range(n,N):
        opts=[(v,1) for v in range(n,N) if D[z][v]>=7]+[(v,2) for v in range(n) if D[z][v]>=6]
        E=ec[z]
        for v in bits(W[z]):E|=ec[v]
        rec(opts,0,[],s0[z],E,near[z],False)
    return sorted(ps),sorted(selfp)

def check(n,es,pats,selfp):
    # In the actual tight order-17 case no self-center pattern survives.
    assert not selfp
    theta=(n+1)//2;allm=(1<<n)-1;em=[(1<<a)|(1<<b) for a,b in es]
    @lru_cache(None)
    def cover(m):
        if not m:return 0
        x=m&-m
        return min([1+cover(m^x)]+[1+cover(m^e) for e in em if x&e and m&e==e])
    assert cover(allm)==theta
    def choices(p):
        S,E,A=p
        return [1<<i for i in bits(S)]+[em[j] for j in bits(E)]
    def absorb(group):
        @lru_cache(None)
        def go(j,used):
            if j==len(group):return j+cover(allm&~used)<=theta
            return any(go(j+1,used|m) for m in choices(group[j]) if not used&m)
        return go(0,0)
    num=0;bad=0;maxg=0
    def go(group,start,S):
        nonlocal num,bad,maxg
        num+=1;maxg=max(maxg,len(group))
        if not absorb(group):bad+=1
        for j in range(start,len(pats)):
            p=pats[j]
            if not p[0]&S:go(group+(p,),j+1,S|p[0])
    go((),0,0)
    return num,bad,maxg

def main():
    n=17;es=tight17();g=adjacency(n,es);mis=max_is(n,es)
    assert mis[0].bit_count()==6 and factor_critical(g)
    print('H',es,'maximum independent sets',len(mis),flush=True)
    total=Counter();maxg=0
    for direct,W,cent in direct_masks(n,es):
        p,s=patterns(n,es,W,cent,mis);num,bad,mg=check(n,es,p,s)
        maxg=max(maxg,mg);total.update(masks=1,pats=len(p),self=len(s),groups=num,bad=bad)
    print('TOTAL',total,'max group',maxg,flush=True)
    assert total==Counter(masks=200,pats=63920,self=0,groups=383038,bad=0)
    assert maxg==3
if __name__=='__main__':main()
