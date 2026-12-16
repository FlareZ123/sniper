#!/usr/bin/env python3
"""Exact majority C-edge-stability for connected complete multipartite graphs.
The formula for one or more odd parts is an O(n^5)-time, O(n^3)-space
count-vector DP. Optional tests compare to actual graph-deletion enumeration.
"""
from itertools import combinations, product
from functools import lru_cache
import argparse

def majority_stability(parts):
    p=tuple(parts);n=sum(p);k=len(p);assert k>=2 and min(p)>=1
    if all(x%2==0 for x in p):
        return 3 if k==2 and min(p)==2 else min(p)//2+1
    # Isolating a vertex of largest part changes original majority number 1.
    best=n-max(p)
    for a in range(1,n//2+1):
        delta=n-2*a
        states={(0,0,0)}
        left=n
        for ni in p:
            left-=ni
            nxt=set()
            for i in range(ni+1):
                x=ni-2*i
                da=i*max(0,delta-x)
                db=(ni-i)*max(0,x-delta)
                if max(da,db)>=best:continue
                for s,c,d in states:
                    if s+i<=a<=s+i+left and c+da<best and d+db<best:
                        nxt.add((s+i,c+da,d+db))
            states=nxt
            if not states:break
        if states:best=min(best,min(max(c,d) for s,c,d in states if s==a))
    return best

def partitions(n,lo=1):
    if n==0:yield ()
    else:
        for i in range(lo,n+1):
            for p in partitions(n-i,i):yield (i,)+p

def demands(p,a):
    delta=sum(p)-2*sum(a)
    rows=[];cols=[]
    for ni,ai in zip(p,a):
        x=ni-2*ai
        if delta>x:rows.extend([delta-x]*ai)
        elif x>delta:cols.extend([x-delta]*(ni-ai))
    return rows,cols

def exact_cover_by_cut(rows,cols):
    # Independent max-flow min-cut formula on demanded vertices.
    rs=sorted(rows,reverse=True);t=0;ans=sum(cols)
    for i,r in enumerate(rs,1):
        t+=r
        ans=max(ans,t+sum(max(0,s-i) for s in cols))
    return ans

def check_demands(N):
    count=0
    for n in range(2,N+1):
      for p in partitions(n):
        if len(p)<2:continue
        for a in product(*(range(ni+1) for ni in p)):
            if not 0<sum(a)<=n//2:continue
            if any(p[i]==p[i-1] and a[i]<a[i-1] for i in range(1,len(p))):continue
            r,s=demands(p,a)
            assert exact_cover_by_cut(r,s)==max(sum(r),sum(s)),(p,a,r,s)
            count+=1
      print('degree-demand cut checks through n=',n,':',count,flush=True)
    return count

def graph(parts):
    n=sum(parts);part=[]
    for i,x in enumerate(parts):part.extend([i]*x)
    return [(u,v) for u in range(n) for v in range(u+1,n) if part[u]!=part[v]]

def majority(n,es):
    adj=[0]*n
    for u,v in es:adj[u]|=1<<v;adj[v]|=1<<u
    good=[[] for i in range(n)]
    for s in range(1,1<<n):
        if all((adj[v]&s).bit_count()*2>=adj[v].bit_count() for v in range(n) if s>>v&1):
            good[(s&-s).bit_length()-1].append(s)
    @lru_cache(None)
    def dp(s):
        if not s:return 0
        ans=-n
        for t in good[(s&-s).bit_length()-1]:
            if s&t==t:ans=max(ans,1+dp(s^t))
        return ans
    return dp((1<<n)-1)

def brute_check(N):
    count=0;cases=0
    for n in range(2,N+1):
        for p in partitions(n):
            if len(p)<2:continue
            es=graph(p);base=majority(n,es);assert base==1+all(x%2==0 for x in p)
            predicted=majority_stability(p)
            seen=False
            for k in range(1,predicted+1):
                for inds in combinations(range(len(es)),k):
                    F=set(inds);v=majority(n,[e for j,e in enumerate(es) if j not in F]);count+=1
                    if v!=base:
                        assert k==predicted,(p,predicted,k,v)
                        seen=True;break
                if seen:break
            assert seen,p
            cases+=1
        print('actual-deletion checks through n=',n,':',cases,'graphs,',count,'deletion sets',flush=True)
    return cases,count

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('parts',nargs='*',type=int);ap.add_argument('--cut-check',type=int,default=0);ap.add_argument('--brute-check',type=int,default=0);args=ap.parse_args()
    if args.cut_check:check_demands(args.cut_check)
    if args.brute_check:brute_check(args.brute_check)
    if args.parts:print(majority_stability(args.parts))
