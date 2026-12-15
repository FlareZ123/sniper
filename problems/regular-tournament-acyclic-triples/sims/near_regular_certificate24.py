#!/usr/bin/env python3
"""Exhaustive finite part of the near-regular tournament classification.

All arbitrary-order reductions are proved in the companion manuscript. For
n=4,6,8,10, normalize an arc that has no return path, sort external types,
and enumerate every remaining orientation subject to exact degree bounds.
Uses only the Python standard library. No approximate solver or sampling.
"""
from itertools import combinations, combinations_with_replacement


def mat(n,mask):
    g=[[False]*n for _ in range(n)]
    for i,(a,b) in enumerate(combinations(range(n),2)):
        g[a][b]=bool(mask>>i&1);g[b][a]=not g[a][b]
    return g


def trans(g,s):
    return any(all(g[a][b] for b in s if b!=a) for a in s)


def reachable(g, source=(0,1,3),target=(0,1,2)):
    n=len(g); seen={source}; q=[source]
    for s in q:
        if s==target:return True
        for i in s:
            for j in range(n):
                if j not in s and g[i][j]:
                    t=tuple(sorted((set(s)-{i})|{j}))
                    if t not in seen and trans(g,t):seen.add(t);q.append(t)
    return False


def extend(g,mask):
    n=len(g)
    return [r+[bool(mask>>i&1)] for i,r in enumerate(g)]+[[not bool(mask>>i&1) for i in range(n)]+[False]]


def local_path(g,path):
    states=[tuple(map(int,s)) for s in path.split()]
    assert states[0]==(0,1,3) and states[-1]==(0,1,2) and len(states)<=7
    for s in states:
        assert len(set(s))==3 and all(i<len(g) for i in s) and trans(g,s)
    for s,t in zip(states,states[1:]):
        a=set(s)-set(t);b=set(t)-set(s)
        assert len(a)==len(b)==1 and g[next(iter(a))][next(iter(b))]


def enumerate_no_reverse(base,n):
    g=mat(4,base);types=[b for b in range(16)if not reachable(extend(g,b))];N=n-4;d=n//2
    adj={(a,b):[e for e in range(2) if not reachable(extend(extend(g,a),b+(e<<4)))] for a in types for b in types}
    for ts in combinations_with_replacement(types,N):
        if any(sum(r)+sum((t>>i)&1 for t in ts) not in (d-1,d) for i,r in enumerate(g)):continue
        if any(not adj[a,b] for a,b in combinations(ts,2)):continue
        hi=[d-(4-t.bit_count()) for t in ts];lo=[x-1 for x in hi]
        if any(h<0 or l>=N for l,h in zip(lo,hi)):continue
        h=[r[:] for r in g]
        for t in ts:h=extend(h,t)
        e=[]
        for i,j in combinations(range(N),2):
            opts=adj[ts[i],ts[j]]
            if len(opts)==1:
                w=opts[0];h[4+i][4+j]=bool(w);h[4+j][4+i]=not w;hi[i if w else j]-=1;lo[i if w else j]-=1
            else:e.append((i,j))
        num=[sum(i in p for p in e)for i in range(N)]
        def dfs(k):
            if any(x<0 or y>z for x,y,z in zip(hi,lo,num)):return
            if k==len(e):
                if not reachable(h):yield [row[:]for row in h]
                return
            i,j=e[k];num[i]-=1;num[j]-=1
            for w in [0,1]:
                x=i if w else j
                hi[x]-=1;lo[x]-=1;h[4+i][4+j]=bool(w);h[4+j][4+i]=not w
                yield from dfs(k+1);hi[x]+=1;lo[x]+=1
            num[i]+=1;num[j]+=1
        yield from dfs(0)


def iso(g,h):
    n=len(g);dg=list(map(sum,g));dh=list(map(sum,h))
    if sorted(dg)!=sorted(dh):return False
    m={};used=set()
    def dfs():
        if len(m)==n:return True
        best=None;opts=None
        for i in range(n):
            if i in m:continue
            o=[j for j in range(n)if j not in used and dg[i]==dh[j] and all(g[i][a]==h[j][b] for a,b in m.items())]
            if not o:return False
            if opts is None or len(o)<len(opts):best=i;opts=o
        for j in opts:
            m[best]=j;used.add(j)
            if dfs():return True
            used.remove(j);del m[best]
        return False
    return dfs()


def model(sizes):
    # Singleton, directed pair, directed triangle, or the unique balanced
    # four-vertex tournament, itself C3[2,1,1].
    blocks=[[[False]],mat(2,1),mat(3,5),mat(4,43)]
    labels=[(i,j)for i,n in enumerate(sizes)for j in range(n)]
    return [[blocks[sizes[i]-1][j][l] if i==k else (k-i)%3==1 for k,l in labels]for i,j in labels]


def main():
    # Additional paths used for the analytic n>=12 argument.
    local_path(extend(mat(4,33),1),'013 134 014 012')
    local_path(extend(mat(4,33),2),'013 034 023 012')
    local_path(extend(extend(mat(4,43),10),10),'013 034 134 145 125 012')
    expected={4:([2,1,1],[0,0,0,1,0,0,0]),6:([2,2,2],[2,2,2,4,2,2,2]),8:([2,3,3],[2,6,6,5,6,6,2]),10:([4,3,3],[0,52,52,16,52,52,0])}
    bases=[33,37,39,43,53,55,63]
    actual=[]
    for base in range(64):
        g=mat(4,base)
        if g[0][1] and g[2][3] and trans(g,(0,1,2)) and trans(g,(0,1,3)) and not reachable(g):actual.append(base)
    assert actual==bases
    for n,(sizes,counts) in expected.items():
        h=model(sizes)
        assert len(h)==n and all(sum(r)in(n//2-1,n//2)for r in h)
        found=[]
        for base in bases:
            count=0
            for g in enumerate_no_reverse(base,n):
                assert all(sum(r)in(n//2-1,n//2)for r in g)
                assert g[0][1] and g[2][3] and trans(g,(0,1,2)) and trans(g,(0,1,3)) and not reachable(g)
                assert iso(g,h),(n,base,g)
                count+=1
            found.append(count)
        assert found==counts,(n,found,counts)
        assert sum(found)>0
        print('PASS n=',n,'normalized nonreturnable-arc configurations=',sum(found),'by base=',found,'unique model block sizes=',sizes,flush=True)
    print('PASS three additional local paths and complete near-regular finite frontier')

if __name__=='__main__':main()
