#!/usr/bin/env python3
"""Exact rank 2,3,4 observation-threshold certificate; standard library only.
Run: python observation_threshold_check.py --rank 2
     python observation_threshold_check.py --rank 3
     python observation_threshold_check.py --rank 4 --p 5
     python observation_threshold_check.py --rank 4 --p 6
     python observation_threshold_check.py --rank 4 --p 7
     python observation_threshold_check.py --forest
All coordinates zero based. Proof explains reduction to these finite tests.
"""
import argparse
import itertools
from functools import lru_cache

EXCEPTION = [(2,0),(3,0),(1,1),(3,1),(4,1),(0,2),(2,2),
             (4,2),(0,3),(1,3),(3,3),(0,4),(1,4),(2,4)]


def conflict(edges):
    E=set(edges); adj=[0]*len(edges)
    for a,(i,j) in enumerate(edges):
        for b in range(a):
            k,l=edges[b]
            if i!=k and j!=l and ((i,l) in E or (k,j) in E):
                adj[a]|=1<<b; adj[b]|=1<<a
    return adj


def kcolor(adj,k):
    n=len(adj); neigh=[0]*n
    def rec(U,used):
        if not U: return True
        best=-1;score=(-1,-1);V=U
        while V:
            b=V&-V;V-=b;i=b.bit_length()-1
            s=(neigh[i].bit_count(),(adj[i]&U).bit_count())
            if s>score:best=i;score=s
        i=best; U^=1<<i
        allowed=((1<<min(used+1,k))-1)&~neigh[i]
        while allowed:
            c=allowed&-allowed;allowed-=c;changed=[];V=adj[i]&U
            while V:
                b=V&-V;V-=b;j=b.bit_length()-1
                if not neigh[j]&c:neigh[j]|=c;changed.append(j)
            if rec(U,max(used,c.bit_length())):return True
            for j in changed:neigh[j]^=c
        return False
    return rec((1<<n)-1,0)


def patterns(p,q,m,D):
    # Column classes have identical prefixes. Choose row degrees in decreasing order.
    def rec(i,left,cap,classes):
        if i==p:
            if left==0 and all(mask for mask,count in classes):yield classes
            return
        rest=p-i-1
        lo=max(1,(left+p-i-1)//(p-i));hi=min(cap,left-rest,q,D)
        for deg in range(hi,lo-1,-1):
            if left-deg>rest*deg:continue
            caps=[count if mask.bit_count()<D else 0 for mask,count in classes]
            suffix=[0]*(len(caps)+1)
            for k in range(len(caps)-1,-1,-1):suffix[k]=suffix[k+1]+caps[k]
            def choose(k,rem,new):
                if k==len(classes):
                    if rem==0:
                        if sum(count for mask,count in new if not mask)>left-deg:return
                        yield from rec(i+1,left-deg,deg,new)
                    return
                mask,count=classes[k]
                for x in range(max(0,rem-suffix[k+1]),min(caps[k],rem)+1):
                    nextc=new[:]
                    if count>x:nextc.append((mask,count-x))
                    if x:nextc.append((mask|(1<<i),x))
                    yield from choose(k+1,rem-x,nextc)
            yield from choose(0,deg,[])
    yield from rec(0,m,D,[(0,q)])


def edges_from_classes(p,classes):
    E=[];j=0
    for mask,count in classes:
        for _ in range(count):
            E.extend((i,j)for i in range(p)if (mask>>i)&1);j+=1
    return E


def connected(p,q,E):
    adj=[[]for _ in range(p+q)]
    for i,j in E:adj[i].append(p+j);adj[p+j].append(i)
    seen={0};st=[0]
    while st:
        for v in adj[st.pop()]:
            if v not in seen:seen.add(v);st.append(v)
    return len(seen)==p+q


def canon(p,q,E):
    return min(tuple(sorted(sum(1<<perm[i]for i,k in E if k==j)for j in range(q)))
               for perm in itertools.permutations(range(p)))


def run(r,only_p=None):
    cap=(r+1)*(r+2)//2-1;n=0;conn=0;bad=0
    for p in range(r+1,(cap+1)//2+1):
        if only_p is not None and p!=only_p:continue
        n0,c0,b0=n,conn,bad
        for q in range(p,cap+2-p):
            for m in range(p+q-1,min(cap,r*p,r*q)+1):
                for classes in patterns(p,q,m,r):
                    n+=1; E=edges_from_classes(p,classes)
                    if not connected(p,q,E):continue
                    conn+=1
                    if not kcolor(conflict(E),r):
                        assert (r,p,q,m)==(4,5,5,14),(r,p,q,m,E)
                        assert canon(p,q,E)==canon(5,5,EXCEPTION),E
                        bad+=1
        print('rank,p,patterns,connected,exceptions',r,p,n-n0,conn-c0,bad-b0,flush=True)
    print('TOTAL',r,n,conn,bad,flush=True)
    expected={(2,None):(3,2,0),(3,None):(865,501,0),
              (4,5):(100460,76088,12),(4,6):(470953,300606,0),
              (4,7):(979661,415797,0),(4,None):(1551074,792491,12)}
    if (r,only_p) in expected:assert (n,conn,bad)==expected[r,only_p]


def forest_masks(p,q,E):
    masks=set()
    for rs in range(1,1<<p):
        for cs in range(1,1<<q):
            v=0; parent=list(range(p+q));ok=True
            def root(i):
                while parent[i]!=i:i=parent[i]
                return i
            for k,(i,j) in enumerate(E):
                if rs>>i&1 and cs>>j&1:
                    a,b=root(i),root(p+j)
                    if a==b:ok=False;break
                    parent[a]=b;v|=1<<k
            if ok and v:masks.add(v)
    return sorted(masks,key=lambda v:(-v.bit_count(),v))


def forest_check():
    E=EXCEPTION;n=len(E);F=forest_masks(5,5,E);count=0
    assert not kcolor(conflict(E),4)
    for P in range(1,1<<n):
        good=[f for f in F if f&P==f];maximal=[]
        for f in good:
            if not any(f&g==f for g in maximal):maximal.append(f)
        bybit=[[f for f in maximal if f>>k&1]for k in range(n)]
        @lru_cache(None)
        def can(U,left):
            if U==0:return True
            if left==0:return False
            if max((f&U).bit_count()for f in maximal)*left<U.bit_count():return False
            if left==1:return any(f&U==U for f in maximal)
            bit=min((k for k in range(n)if U>>k&1),key=lambda k:len(bybit[k]))
            for f in sorted(bybit[bit],key=lambda g:-(U&g).bit_count()):
                if can(U&~f,left-1):return True
            return False
        assert can(P,4),P
        count+=1
    print('forest masks,positive subsets',len(F),count,flush=True)
    assert (len(F),count)==(341,16383)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rank',type=int,choices=(2,3,4))
    parser.add_argument('--p',type=int)
    parser.add_argument('--forest',action='store_true')
    args=parser.parse_args()
    if args.rank is not None:run(args.rank,args.p)
    if args.forest:forest_check()
    if args.rank is None and not args.forest:parser.error('choose --rank or --forest')
