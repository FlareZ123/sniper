#!/usr/bin/env python3
"""Exact incidence enumeration after the marked-component ordering reduction."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from collections import Counter
from math import ceil
import time,json,sys
from triangle_residual_dp import q,P,path,cycle,marksets,part,coarse

@lru_cache(None)
def canonical(c):
    cy,bs,ms=c;n=len(bs)
    if not cy:return min(c,(False,bs[::-1],ms[::-1]))
    return min((True,bs,m[i:]+m[:i]) for m in (ms,ms[::-1]) for i in range(n))
@lru_cache(None)
def val(c):
    cy,bs,ms=c
    return cycle(len(bs),ms) if cy else path(bs,ms)
@lru_cache(None)
def key(c):
    cy,bs,ms=c;n=len(bs)
    return n,sum(bs),n if cy else n-1,sum(ms)
components=set()
for n in range(1,12):
    if n==1:
        for b in (2,3):components.add((False,(b,),()))
    else:
        for l in (1,2):
            for r in (1,2):
                for marks in marksets(n):components.add(canonical((False,(l,)+(1,)*(n-2)+(r,),marks)))
        if n>=5:
            for marks in marksets(n,True):components.add(canonical((True,(1,)*n,marks)))
components=sorted(components,key=lambda x:(key(x),x))
keys=[key(c) for c in components]; vals=[val(c) for c in components]

def patterns(rem,target,start=0,prefix=(),v=F(1)):
    if rem==(0,0,0,0):
        if v<target:yield prefix
        return
    if min(rem)<0:return
    tail=part(*rem)
    if tail is None or v*tail[0]>=target:return
    for i in range(start,len(components)):
        k=keys[i]
        if k[0]>rem[0]:break
        if any(x>y for x,y in zip(k,rem)):continue
        yield from patterns(tuple(y-x for x,y in zip(k,rem)),target,i,prefix+(components[i],),v*vals[i])

def graph_from_pattern(cs):
    b=[]; adj=[];marks=[]
    for cy,bs,ms in cs:
        l=len(b);n=len(bs);b.extend(bs);adj.extend([0]*n)
        for i,m in enumerate(ms):
            u=l+i;v=l+(i+1)%n;adj[u]|=1<<v;adj[v]|=1<<u
            if m:marks.append((u,v))
    return tuple(b),tuple(adj),tuple(marks)

def independent_subsets(adj):
    result=[0]
    for i,g in enumerate(adj):result.extend([m|(1<<i) for m in result if not m&g])
    return result

def bititer(s):
    while s:
        a=s&-s;yield a.bit_length()-1;s-=a

def connect_without(adj,k):
    mask=((1<<len(adj))-1)^(1<<k);seen=mask&-mask;todo=seen
    while todo:
        v=(todo&-todo).bit_length()-1;todo&=todo-1
        ns=adj[v]&mask&~seen;todo|=ns;seen|=ns
    return seen==mask

def factorcritical(adj):
    @lru_cache(None)
    def perfect(s):
        if not s:return True
        v=min(bititer(s),key=lambda j:(adj[j]&s).bit_count())
        r=s^(1<<v)
        return any(perfect(r^(1<<w)) for w in bititer(adj[v]&r))
    return all(perfect(((1<<len(adj))-1)^(1<<i)) for i in range(len(adj)))

def component_bound(adj,I,triangles):
    n=len(adj); R=((1<<n)-1)^I
    if any(not (tr&I) for tr in triangles):return F(0)
    marked=set()
    for tr in triangles:
        u,v=bititer(tr&R);marked.add((min(u,v),max(u,v)))
    z=F(1);remaining=R
    while remaining:
        v=(remaining&-remaining).bit_length()-1
        if not adj[v]&R:
            z*=q[(adj[v]&I).bit_count()];remaining^=1<<v;continue
        comp=1<<v;todo=comp
        while todo:
            w=(todo&-todo).bit_length()-1;todo&=todo-1
            new=adj[w]&R&~comp;comp|=new;todo|=new
        ends=[w for w in bititer(comp) if (adj[w]&R).bit_count()==1]
        cy=not ends;start=v if cy else ends[0];order=[start];last=-1;cur=start
        while True:
            nxt=[w for w in bititer(adj[cur]&R) if w!=last and w!=start]
            if not nxt:break
            assert len(nxt)==1 or (cy and len(order)==1)
            last,cur=cur,nxt[0];order.append(cur)
        assert len(order)==comp.bit_count()
        bs=tuple((adj[w]&I).bit_count() for w in order)
        ms=tuple((min(u,v),max(u,v)) in marked for u,v in zip(order,order[1:]+([start] if cy else [])))
        z*=val(canonical((cy,bs,ms)));remaining^=comp
    return z

def enumerate_pattern(a,cs,target,stats,unresolved):
    bs,radj,marks=graph_from_pattern(cs);r=len(bs);n=a+r
    marked=set(marks);marked|={(v,u) for u,v in marks}
    # 0 = disjoint, 1 = at most one common neighbor, 2 = exactly one.
    typ=[[1]*r for _ in range(r)]
    for i in range(r):
        for j in range(i):
            if (i,j) in marked:typ[i][j]=typ[j][i]=2
            elif radj[i]&(1<<j) or radj[i]&radj[j]:typ[i][j]=typ[j][i]=0
            # Maximum I: two nonadjacent b=1 vertices cannot share their sole neighbor.
            elif bs[i]==bs[j]==1:typ[i][j]=typ[j][i]=0
    order=[];left=set(range(r))
    while left:
        i=max(left,key=lambda j:(sum(typ[j][k]!=1 for k in order),2*(bs[j]-1)+sum(typ[j][k]!=1 for k in left),bs[j],-j))
        order.append(i);left.remove(i)
    options={d:[sum(1<<j for j in S) for S in combinations(range(a),d)] for d in (1,2,3)}
    deg=[0]*a;hist=[0]*a;A=[0]*r;ind=independent_subsets(radj);ind.sort(key=int.bit_count,reverse=True)
    I0=(1<<a)-1
    suffix=[0]*(r+1)
    for k in range(r-1,-1,-1):suffix[k]=suffix[k+1]+bs[order[k]]
    def complete():
        stats['incidence_completions']+=1
        exchange=[]
        for s in ind:
            if not s:continue
            u=0
            for i in bititer(s):u|=A[i]
            d=s.bit_count()-u.bit_count()
            if d>0:stats['nonmaximum']+=1;return
            if d==0:exchange.append((I0^u)|(s<<a))
        adj=[0]*a+[g<<a for g in radj]
        for i,m in enumerate(A):
            adj[a+i]|=m
            for j in bititer(m):adj[j]|=1<<(a+i)
        triangles=[]
        for i,j in marks:triangles.append((A[i]&A[j])|(1<<(a+i))|(1<<(a+j)))
        assert all(g.bit_count() in (2,3) for g in adj)
        assert all((adj[i]&adj[j]).bit_count()<=1 for i in range(n) for j in range(i))
        assert sum((adj[i]&adj[j]).bit_count() for i in range(n) for j in bititer(adj[i]) if j<i)==3*len(marks)
        for J in exchange:
            if component_bound(adj,J,triangles)>=target:
                stats['exchange_pass']+=1;return
        stats['exchange_fail']+=1
        if not all(connect_without(adj,k) for k in range(n)):
            stats['not_2connected']+=1;return
        if not factorcritical(adj):stats['not_factorcritical']+=1;return
        stats['residual']+=1
        rec={'a':a,'adj':adj,'triangles':triangles,'I0':I0}
        unresolved.append(rec)
        if stats['residual']<=3: print('actual residual',rec,flush=True)
    def dfs(k,used):
        stats['nodes']+=1
        if sum(max(0,2-d) for d in deg)>suffix[k]:return
        if k==r:
            if all(2<=d<=3 for d in deg):complete()
            return
        i=order[k];oldmask=(1<<used)-1
        # Same-type isolated vertices may be permuted. A lexicographically
        # smallest mask sequence has them in nondecreasing mask order.
        prev=next((A[j] for j in reversed(order[:k]) if radj[i]==radj[j]==0 and bs[i]==bs[j]),0)
        # Labels with identical previous incidence are interchangeable.
        classes={}
        for j,h in enumerate(hist):classes[h]=classes.get(h,0)|(1<<j)
        def canonical_mask(m):
            for group in classes.values():
                chosen=group&m;count=chosen.bit_count()
                if count:
                    lo=group
                    for _ in range(count):lo &= lo-1
                    if chosen!=group^lo:return False
            return True
        for m in options[bs[i]]:
            if m<prev or not canonical_mask(m):continue
            new=m&~oldmask
            if new and new!=(((1<<new.bit_count())-1)<<used):continue
            if any(deg[j]>=3 for j in bititer(m)):continue
            good=True
            for j in order[:k]:
                v=(m&A[j]).bit_count();t=typ[i][j]
                if (t==0 and v) or (t==1 and v>1) or (t==2 and v!=1):good=False;break
            if not good:continue
            A[i]=m
            for j in bititer(m):deg[j]+=1;hist[j]|=1<<i
            dfs(k+1,used+new.bit_count())
            for j in bititer(m):deg[j]-=1;hist[j]^=1<<i
        A[i]=0
    dfs(0,0)

def main():
    total=Counter();unresolved=[]
    starttime=time.monotonic()
    for T,N in [(1,55),(2,31)]:
        for n in range(13,N+1,2):
            a0=ceil(F(3*(n+2*T),8))-T if n+2*T!=19 else ceil(F(5*(n+2*T),14))-T
            target=P**((n-1)//2)
            for a in range(a0,(n-1)//2+1):
                for m in range(n,(3*n-1)//2+1):
                    if coarse(n,a,m)>=target:continue
                    r=n-a
                    for b in range(2*a,3*a+1):
                        e=m-b
                        if e<T:continue
                        res=part(r,b,e,T)
                        if res is None or res[0]>=target:continue
                        assert r<=11
                        if len(sys.argv)>1 and tuple(map(int,sys.argv[1:]))!=(T,n,a,m,b,e):continue
                        st=Counter()
                        for cs in patterns((r,b,e,T),target):
                            st['patterns']+=1
                            enumerate_pattern(a,cs,target,st,unresolved)
                        total+=st
                        print('case',T,n,a,m,b,e,dict(st),'elapsed',round(time.monotonic()-starttime,1),flush=True)
                        with open('/tmp/triangle_residual_graphs.json','w') as f:json.dump(unresolved,f)
    print('TOTAL',dict(total), 'elapsed',round(time.monotonic()-starttime,1),flush=True)
if __name__=='__main__':main()
