#!/usr/bin/env python3
"""Exact finite witness checker for Wmax(5)<=27 and Wmax(6)<=35.
No search assumptions, third-party packages, or guessed detour formula.
Usage: python3 medium_maximal_agent79.py medium_maximal_witnesses_agent79.txt
"""
from itertools import combinations, permutations
from functools import lru_cache
from pathlib import Path
import sys

def ordinary_edges(g):
    L=g; R=g+1
    if g==5:
        return [(0,1),(0,4),(0,L),(1,2),(1,R),(2,3),(3,4),(4,R)]
    if g%2==0:
        k=g//2
        return [(a,b) for a in list(range(k))+[L] for b in list(range(k,g))+[R] if (a,b)!=(L,R)]
    return [(i,(i+1)%g) for i in range(g)]+[(L if i%2==0 else R,i) for i in range(g-2)]


def local_paths(g,terminal_edge=False):
    L=g;R=g+1;n=g+2
    adj=[0]*n
    for a,b in ordinary_edges(g)+([(L,R)] if terminal_edge else []):
        adj[a]|=1<<b;adj[b]|=1<<a
    reach=[]
    for root in range(g):
        dp=[0]*(1<<n);dp[1<<root]=1<<root
        for mask in range(1<<n):
            ends=dp[mask]
            while ends:
                b=ends&-ends;ends^=b;v=b.bit_length()-1
                rem=adj[v]&~mask
                while rem:
                    q=rem&-rem;rem^=q;dp[mask|q]|=q
        reach.append(dp)
    return reach


@lru_cache(None)
def local_data(g,terminal_edge=False):
    reach=local_paths(g,terminal_edge)
    opts=[]; endpoints=[];direct=[]
    inside=(1<<g)-1
    for w,dp in enumerate(reach):
      best={}; ends=[[],[]]; d=[0]*g
      for mask,targets in enumerate(dp):
        if not targets:continue
        for r,t in enumerate((g,g+1)):
          if targets>>t&1:
            both=bool(mask>>(g+1-r)&1)
            key=(bool(r),both);c=(mask&inside).bit_count()
            best[key]=max(best.get(key,0),c)
            if not both:ends[r].append(mask&inside)
        for t in range(g):
          if targets>>t&1:d[t]=max(d[t],mask.bit_count())
      opts.append(best);endpoints.append(ends);direct.append(d)
    return opts,endpoints,direct


def exact_gap_F(gs,H):
 m=len(gs);n=m+sum(gs)
 U=[];v=m
 for g in gs:U.append(list(range(v,v+g)));v+=g
 S=range(m);pairs=[(i,(i+1)%m) for i in S]
 Hset={tuple(sorted(e)) for e in H}
 loc=[local_data(g,tuple(sorted(pair)) in Hset) for g,pair in zip(gs,pairs)]
 def selected_dp(excluded):
    adj=[{} for _ in S]
    for a,b in H:adj[a][b]=adj[b][a]=0
    for i,((a,b),g) in enumerate(zip(pairs,gs)):
      if i not in excluded:adj[a][b]=adj[b][a]=max(adj[a].get(b,0),g)
    @lru_cache(None)
    def dp(mask,v,t):
      if v==t:return 1
      return max((1+c+dp(mask|1<<w,w,t) for w,c in adj[v].items() if not mask>>w&1),default=-10000)
    return dp
 F=[[None]*n for _ in range(n)]
 for i,((l,r),g) in enumerate(zip(pairs,gs)):
    d=selected_dp({i}); opts,ends,direct=loc[i]
    for wi,w in enumerate(U[i]):
      for t in S:
        ans=-10000
        for (right,both),count in opts[wi].items():
            v=r if right else l;u=l if right else r
            if both and u==t:continue
            ans=max(ans,count+int(both)+d((1<<v)|((1<<u) if both else 0),v,t))
        F[w][t]=F[t][w]=n-ans
      for xi,x in enumerate(U[i]):
        if xi<=wi:continue
        ans=direct[wi][xi]
        for right in (0,1):
          a,b=(l,r) if right==0 else (r,l)
          maxlocal=max((p.bit_count()+q.bit_count() for p in ends[wi][right] for q in ends[xi][1-right] if not p&q),default=-10000)
          ans=max(ans,maxlocal+d(1<<a,a,b))
        F[w][x]=F[x][w]=n-ans
    for j in range(i+1,m):
      l2,r2=pairs[j];d2=selected_dp({i,j})
      for wi,w in enumerate(U[i]):
       for xi,x in enumerate(U[j]):
        ans=-10000
        for (right,both),cw in opts[wi].items():
          a,u=(r,l) if right else (l,r)
          ma=(1<<a)|((1<<u) if both else 0)
          for (right2,both2),cx in loc[j][0][xi].items():
            b,v=(r2,l2) if right2 else (l2,r2)
            mb=(1<<b)|((1<<v) if both2 else 0)
            if a==b:
              if ma&mb != 1<<a:continue
              val=cw+cx+(ma|mb).bit_count()
            else:
              if ma&mb:continue
              val=cw+cx+(ma|mb).bit_count()-2+d2((ma|mb)^(1<<b),a,b)
              # d2 counts start and end, plus intermediate newly visited selected vertices
            ans=max(ans,val)
        F[w][x]=F[x][w]=n-ans
 return F


def closure(F,S):
    S=set(S);n=len(F);trace=[]
    while True:
        add=[]
        for w in set(range(n))-S:
            seen={}
            for s in S:
                d=F[w][s]
                if d in seen:add.append((w,seen[d],s,d));break
                seen[d]=s
        if not add:break
        S.update(w for w,*_ in add);trace.extend(add)
    return S,trace


def main():
    rows = [tuple(map(int, line.split())) for line in Path(sys.argv[1]).read_text().splitlines() if line.strip()]
    for m, bound in ((5,27),(6,35)):
        edges = list(combinations(range(m),2))
        edgeid = {e:i for i,e in enumerate(edges)}
        maps = [[edgeid[tuple(sorted((p[a],p[b])))] for a,b in edges] for p in permutations(range(m))]
        covered = set()
        hosts = outside_rows = seeds = pair_entries = 0
        max_order = 0
        for mm, rep, mask, *gs in rows:
            if mm != m:
                continue
            assert len(gs)==m and all(g==2 or g==4 or g==5 or g==6 or g==7 or g==8 for g in gs)
            n=m+sum(gs)
            assert n<=bound
            orbit={sum(1<<p[i] for i in range(len(edges)) if mask>>i&1) for p in maps}
            assert min(orbit)==rep and not (covered & orbit)
            covered.update(orbit)
            H=[e for i,e in enumerate(edges) if mask>>i&1]
            F=exact_gap_F(gs,H)
            for w in range(m,n):
                assert all(isinstance(F[w][t],int) and 0<=F[w][t]<n for t in range(n) if t!=w)
                assert len({F[w][t] for t in range(m)})==m, (m,rep,w)
                assert len(closure(F,(*range(m),w))[0])==n, (m,rep,w)
                outside_rows+=1
                seeds+=1
                pair_entries+=n-1
            hosts+=1
            max_order=max(max_order,n)
        assert covered==set(range(1<<len(edges)))
        assert hosts==({5:34,6:156}[m])
        print(f"m={m} hosts={hosts} labelled_H={len(covered)} max_order={max_order} outside_rows={outside_rows} pair_entries={pair_entries} closure_seeds={seeds} PASS")
if __name__=="__main__":
    main()
