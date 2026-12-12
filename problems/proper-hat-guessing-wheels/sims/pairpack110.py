#!/usr/bin/env python3
"""Exact aggregate packing and integral-flow detachment for paired palettes.
Usage: python pairpack110.py --check G S; --scan maxG maxS; --analytic G S.
The --check/--scan search uses scipy.milp; all reported primal schedules are
checked as integer equations. --analytic for S=2,3,4,5 or G>=S*S
uses explicit patterns and standard-library integer max flow, no MILP required.
"""
from collections import Counter, defaultdict, deque
from math import comb
from itertools import product
import argparse
import time

def inventory(g,s):
    n=((4*g+1)*s+1)//2-s%2 # ordinary pair vertices; special iff odd s
    types={}
    for r in range(s//2+1):
        k=s-r
        types[k,0]=comb(k,r)*comb(n,k)
        if s%2: types[k-1,1]=comb(k-1,r)*comb(n,k-1)
    delta=sum(k*a for (k,z),a in types.items())//n
    special=sum(z*a for (k,z),a in types.items())
    assert sum(k*a for (k,z),a in types.items())==n*delta
    assert special<=delta
    return n,types,delta,special

def analytic(g,s):
    n,inv,D,Z=inventory(g,s)
    rows=Counter()
    if s==2:
        rows[tuple(1 if k==1 else 2*g for k,z in inv)]=D
    elif s==3:
        # Types (3,0),(2,1),(2,0),(1,1).
        for count,a,b,c,d in [(comb(n,2),2*g-1,1,1,0),(n-1,2*g-1,0,2,0),(4,2*g,0,0,1),(n-4,0,0,3*g,1)]:
            rows[tuple({(3,0):a,(2,1):b,(2,0):c,(1,1):d}[t] for t in inv)]+=count
    elif s==4:
        # Pair the size-three components; divide the ordinary capacity by 2.
        B=inv[3,0]//2; C=inv[2,0]; assert inv[3,0]%2==0
        first3=min(B,D); first1=D-first3; E=(B+C-D)//2
        assert first1<=C and E>=0 and E<=D and (B+C-D)%2==0
        # Put at most one pair of remaining odd items into each bin. For g=1
        # all remaining items have size 1; for g>=2 capacity >=9 suffices.
        initial=[3]*first3+[1]*first1
        extra=[3]*(B-first3)+[1]*(C-first1)
        assert len(extra)==2*E
        for i,v in enumerate(initial):
            stuff=[v]+(extra[2*i:2*i+2] if i<E else [])
            a=((n//2)-sum(stuff))//2
            assert a>=0 and (n//2)-sum(stuff)==2*a
            rows[tuple({(4,0):a,(3,0):2*stuff.count(3),(2,0):stuff.count(1)}[t] for t in inv)]+=1
    elif s==5 and g in (1,2):
        rows.update(dict({
          1:[((0,0,0,1,3,0),165),((0,0,3,0,0,0),110),((0,1,2,0,0,0),495),((1,0,1,0,1,0),165),((1,0,1,1,0,0),495),((2,0,0,0,0,1),66)],
          2:[((0,0,2,0,4,1),231),((0,0,4,1,1,0),980),((0,1,3,0,2,0),1358),((2,0,3,0,0,0),1750),((2,1,2,0,0,0),5957),((3,0,1,1,0,0),3640)]}[g]))
    elif s==5 or g>=s*s:
        return residue(g,s)
    else: raise ValueError('analytic schedules implemented for s<=5 or g>=s*s')
    check(n,inv,rows,D)
    return rows

def residue(g,s):
    n,inv,D,Z=inventory(g,s);ts=list(inv);d=s//2
    rows=Counter();eligible=(s-1,1) if s%2 else None
    eligible_count=inv[eligible] if eligible else D
    rare=sum(inv[s-r,0] for r in range(2,d+1))
    assert rare<=eligible_count
    def baseline(ztype,r=0):
        v=[0]*len(ts);cap=n
        if ztype:
            v[ts.index(ztype)]+=1;cap-=ztype[0]
        if r:
            v[ts.index((s-r,0))]+=1;cap-=s-r
        v[ts.index((s-1,0))]=(-cap)%s
        return tuple(v)
    for r in range(2,d+1):rows[baseline(eligible,r)]+=inv[s-r,0]
    rows[baseline(eligible)]+=eligible_count-rare
    if s%2:
        rows[baseline(None)]+=D-Z
        for t in ts:
            if t[1] and t!=eligible:rows[baseline(t)]+=inv[t]
    i=ts.index((s-1,0));j=ts.index((s,0))
    remaining=inv[s-1,0]-sum(row[i]*a for row,a in rows.items())
    assert remaining>=0 and remaining%s==0 and remaining//s<=D
    q=remaining//s;out=Counter()
    for row,a in rows.items():
        take=min(a,q);q-=take
        for add,m in ((0,a-take),(s,take)):
            if not m:continue
            v=list(row);v[i]+=add
            cap=n-sum(k*x for (k,z),x in zip(ts,v))
            assert cap>=0 and cap%s==0;v[j]=cap//s
            out[tuple(v)]+=m
    assert q==0;check(n,inv,out,D);return out

# A simple exact optimality certificate beyond the degree-bound regime.
def six_certificate():
    n,inv,D,Z=inventory(1,6)
    rows=Counter({(0,0,3,1):455,(0,1,0,0):1,(0,3,0,0):3943,(1,0,2,0):1820,(1,1,1,0):3185})
    L=check(n,inv,rows,9404)
    # Each bin has at most three components of size >=4.
    assert all(sum(row[:3])<=3 for row in patterns(n,list(inv)))
    assert (sum(list(inv.values())[:3])+2)//3==L
    return rows

def check(n,inv,rows,expected=None):
    for row,c in rows.items():
        assert len(row)==len(inv) and c>=0 and all(isinstance(x,int) and x>=0 for x in row)
        assert sum(k*a for (k,z),a in zip(inv,row))<=n
        assert sum(z*a for (k,z),a in zip(inv,row))<=1
    assert all(sum(c*row[i] for row,c in rows.items())==a for i,a in enumerate(inv.values()))
    if expected is not None:assert sum(rows.values())==expected
    return sum(rows.values())

def patterns(n,ts):
    def go(i,rem,zrem,row):
        if i==len(ts):
            if any(row):yield tuple(row)
            return
        k,z=ts[i]
        for a in range(min(rem//k,zrem if z else rem//k)+1):
            yield from go(i+1,rem-k*a,zrem-z*a,row+[a])
    return list(go(0,n,1,[]))

def search(g,s,limit=15,full=False):
    import numpy as np
    from scipy.optimize import milp,LinearConstraint,Bounds
    n,inv,D,Z=inventory(g,s)
    if max(inv.values())>=2**50:raise ValueError('inventory too large for safe floating-point MILP')
    P=patterns(n,list(inv))
    if full:P=[p for p in P if sum(k*a for (k,z),a in zip(inv,p))==n]
    A=np.array(P,dtype=float).T
    b=np.array(list(inv.values()),dtype=float)
    res=milp(np.ones(len(P)),integrality=np.ones(len(P)),bounds=Bounds(0,np.inf),constraints=LinearConstraint(A,b,b),options={'time_limit':limit,'mip_rel_gap':0.0})
    if res.x is None:return None, res.status, getattr(res,'mip_dual_bound',None), len(P)
    rows=Counter({p:round(x) for p,x in zip(P,res.x) if x>0.5})
    check(n,inv,rows)
    return rows,res.status,getattr(res,'mip_dual_bound',None),len(P)

class Dinic:
    def __init__(self,n):self.adj=[[] for _ in range(n)]
    def add(self,u,v,c):
        x=[v,c,None];y=[u,0,x];x[2]=y;self.adj[u].append(x);self.adj[v].append(y);return x
    def flow(self,s,t):
        flow=0
        while True:
            level=[-1]*len(self.adj);level[s]=0;q=deque([s])
            while q:
                u=q.popleft()
                for v,c,_ in self.adj[u]:
                    if c and level[v]<0:level[v]=level[u]+1;q.append(v)
            if level[t]<0:return flow
            cur=[0]*len(self.adj)
            def dfs(u,d):
                if u==t:return d
                while cur[u]<len(self.adj[u]):
                    a=self.adj[u][cur[u]];v,c,rev=a
                    if c and level[v]==level[u]+1:
                        f=dfs(v,min(c,d))
                        if f:a[1]-=f;rev[1]+=f;return f
                    cur[u]+=1
                return 0
            while True:
                f=dfs(s,10**18)
                if not f:break
                flow+=f

def detach(n,inv,rows):
    # Abstract edges are (residual ordinary multiplicity, bitmask of already
    # split ordinary vertices, special flag, filler flag). A colour is a block.
    blocks=[]
    for row,count in rows.items():
        for _ in range(count):
            B=[(k,0,z,0) for (k,z),a in zip(inv,row) for j in range(a)]
            B.extend([(1,0,0,1)]*(n-sum(k*a for (k,z),a in zip(inv,row))))
            blocks.append(B)
    L=len(blocks)
    for j in range(n):
        m=n-j; groups=defaultdict(list)
        for i,B in enumerate(blocks):
            assert sum(e[0] for e in B)==m
            for u,e in enumerate(B):
                if e[0]:groups[e].append((i,u))
        F=Dinic(2+L+len(groups));s=0;t=1
        for i in range(L):F.add(s,2+i,1)
        handles=[]
        for v,(e,positions) in enumerate(groups.items(),2+L):
            num=len(positions)*e[0];assert num%m==0
            F.add(v,t,num//m)
            for i,u in positions:handles.append((i,u,F.add(2+i,v,1)))
        assert F.flow(s,t)==L
        for i,u,a in handles:
            if a[1]==0:
                k,M,z,f=blocks[i][u];blocks[i][u]=(k-1,M|(1<<j),z,f)
    out=[];counts=Counter()
    for B in blocks:
        mask=0;zcount=0;bb=[]
        for k,M,z,f in B:
            assert k==0 and not mask&M;mask|=M;zcount+=z
            if not f:bb.append((M,z));counts[M,z]+=1
        assert mask==(1<<n)-1 and zcount<=1
        out.append(bb)
    for (M,z),v in counts.items():
        k=M.bit_count();assert v==inv[k,z]//comb(n,k)
    assert sum(counts.values())==sum(inv.values())
    return out

def print_result(g,s,rows,run_detach=False):
    n,inv,D,Z=inventory(g,s);L=check(n,inv,rows)
    if run_detach:
        t=time.time();b=detach(n,inv,rows);assert len(b)==L
        print('DETACH PASS',g,s,'ordinary',n,'components',sum(inv.values()),'blocks',L,'seconds',round(time.time()-t,3),flush=True)
    print('PACK',g,s,'n',n,'degree',D,'special',Z,'L',L,'gap',L-D,'patterns',len(rows),flush=True)
    return L

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--check',nargs=2,type=int);p.add_argument('--scan',nargs=2,type=int);p.add_argument('--analytic',nargs=2,type=int);p.add_argument('--six',action='store_true');p.add_argument('--detach',action='store_true');p.add_argument('--limit',type=float,default=10);a=p.parse_args()
    if a.six:print_result(1,6,six_certificate(),a.detach)
    elif a.analytic:print_result(*a.analytic,analytic(*a.analytic),a.detach)
    elif a.check:
        rows,status,dual,c=search(*a.check,limit=a.limit);print('SOLVER',status,dual,c)
        if rows is not None:print_result(*a.check,rows,a.detach);print('PATTERNS',sorted(rows.items()))
    elif a.scan:
        for g in range(1,a.scan[0]+1):
            for s in range(2,a.scan[1]+1):
                if s<=5 or g>=s*s:rows=analytic(g,s);print_result(g,s,rows,a.detach);continue
                try:rows,status,dual,c=search(g,s,limit=a.limit)
                except ValueError as e:print('SKIP',g,s,str(e),flush=True);continue
                if rows is not None:print_result(g,s,rows,a.detach and sum(inventory(g,s)[1].values())<100000);print('SOLVER',status,dual,c,flush=True)
                else:print('NO SOLUTION',g,s,status,dual,c,flush=True)
