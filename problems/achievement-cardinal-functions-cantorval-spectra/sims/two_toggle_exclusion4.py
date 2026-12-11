#!/usr/bin/env python3
"""Exact finite necessary-condition census for two-toggle cycles.
For m steps in each direction the exceptional ratios have p,q <= m+4.
No floating point or numerical optimization.
"""
from itertools import product
from collections import Counter, defaultdict
from math import gcd
import sys

def add(x,y):
    return tuple(a+b for a,b in zip(x,y)) if isinstance(x,tuple) else x+y
def neg(x):
    return tuple(-a for a in x) if isinstance(x,tuple) else -x
def sub(x,y):
    return add(x,neg(y))

def candidates(m):
    out={}
    exceptional=[(p,q) for p in range(2,m+5) for q in range(1,p) if gcd(p,q)==1]
    for sa in product((-1,1),repeat=m):
      for sb in product((-1,1),repeat=m):
        A=sum(sa); B=sum(sb)
        if A==B==0:
            ratios=exceptional+[None]
        elif A*B<0 and abs(A)>abs(B):
            d=gcd(abs(A),abs(B));ratios=[(abs(A)//d,abs(B)//d)]
        else:
            continue
        vs=[(0,0)];x=y=0
        for i,j in zip(sa,sb):
            x+=i;vs.append((x,y));y+=j;vs.append((x,y))
        for rat in ratios:
            if rat is None:
                v=vs[:-1]
                if vs[-1]!=(0,0) or len(set(v))!=2*m:continue
                a,b=(1,0),(0,1)
                shapes=[]
                for sx,sy in product((-1,1),repeat=2):
                    w=[(sx*x,sy*y) for x,y in v]
                    u=min(x for x,y in w);t=min(y for x,y in w)
                    shapes.append(tuple(sorted((x-u,y-t)for x,y in w)))
                key=(rat,min(shapes))
            else:
                p,q=rat;v=[q*x+p*y for x,y in vs]
                if v[-1]!=0 or len(set(v[:-1]))!=2*m:continue
                v=v[:-1];u=min(v);t=max(v);a,b=q,p
                key=(rat,min(tuple(sorted(x-u for x in v)),tuple(sorted(t-x for x in v))))
            out[key]=(key[1],a,b)
    return out

def row_options(F,a,b):
    F=set(F);vs=sorted(F);N=len(vs);ix={x:i for i,x in enumerate(vs)}
    D=[sub(a,a),a,b,add(a,b)];mask={x:i for i,x in enumerate(D)}
    edges=[]
    for i,d in enumerate((a,b)):
        seen=set()
        for x in vs:
            if x in seen or sub(x,d) in F:continue
            run=[];y=x
            while y in F:run.append(y);seen.add(y);y=add(y,d)
            if len(run)%2:return D,[],[]
            edges.extend((run[j],run[j+1],i)for j in range(0,len(run),2))
        assert seen==F
    assert len(edges)==N
    G=defaultdict(set)
    for x,y,i in edges:G[x].add(y);G[y].add(x)
    reach={vs[0]};stack=[vs[0]]
    while stack:
        for v in G[stack.pop()]-reach:reach.add(v);stack.append(v)
    if reach!=F:return D,[],[]
    anchors=sorted({sub(x,d)for x in F for d in D})
    tiles=[]
    for h in anchors:
        S={add(h,d)for d in D}&F
        vm=sum(1<<ix[x]for x in S)
        em=sum(1<<j for j,(x,y,i) in enumerate(edges)
               if x in S and y in S and (mask[sub(x,h)]^mask[sub(y,h)])==1<<i)
        tiles.append((vm,em,h))
    allm=(1<<N)-1;rows=[]
    def rec(used,good,hs):
        if used==allm:
            counts=Counter(add(h,d)for h in hs for d in D)
            rows.append((good,tuple(hs),counts));return
        j=((allm^used)&-(allm^used)).bit_length()-1
        for vm,em,h in tiles:
            if vm>>j&1 and not vm&used:rec(used|vm,good|em,hs+[h])
    rec(0,0,[])
    return D,edges,rows

def near(w,F,a,b):
    # g > b. For generic formal lattice points only axis steps are used,
    # preserving independent axis-reflection symmetry.
    if isinstance(w,tuple):
        allowed={(0,0),(1,0),(-1,0),(0,1),(0,-1)}
        return any(sub(w,x) in allowed for x in F)
    return any(abs(w-x)<=b for x in F)

def conflicts(F,D,a,b,rows,inds):
    F=set(F)
    counts=[rows[i][2] for i in inds];allp=set().union(*(c.keys()for c in counts))
    forced=[]
    for w in sorted(allp-F):
        c=[t[w] for t in counts]
        if sum(5 if t>1 else t for t in c)>6:return ('capacity',w)
        if not near(w,F,a,b):continue
        present=sum(t>0 for t in c)
        if present<2 or any(t!=1 for t in c if t):continue
        if present==5:continue
        options=[]
        for d in D:
            h=sub(w,d);T={add(h,e) for e in D}
            if not T&F:options.append((h,T))
        if not options:return ('no-new-anchor',w)
        if present==2 and len(options)==1:
            h,T=options[0];forced.append((w,h,T))
    for i,(w,h,T) in enumerate(forced):
        for v,k,U in forced[:i]:
            if h!=k and T&U:return ('overlapping-forced-anchors',v,w,k,h,min(T&U))
    return None

def check(F,a,b):
    D,edges,rows=row_options(F,a,b);N=len(F)
    if not rows:return len(rows),0,0,Counter(),None
    maxe=max(e.bit_count()for e,_,_ in rows)
    if 5*maxe<3*N:return len(rows),0,0,Counter(),None
    bad=Counter();total=survive=0;example=None
    def dfs(start,inds,counts):
        nonlocal total,survive,example
        depth=len(inds)
        if depth==5:
            if any(c<3 for c in counts):return
            total+=1;res=conflicts(F,D,a,b,rows,inds)
            if res is None:
                survive+=1
                if example is None:example=inds
            else:bad[res[0]]+=1
            return
        if any(c+5-depth<3 for c in counts):return
        if sum(max(0,3-c) for c in counts)>(5-depth)*maxe:return
        for j in range(start,len(rows)):
            e=rows[j][0]
            if any(c+((e>>i)&1)+4-depth<3 for i,c in enumerate(counts)):continue
            nc=[c+((e>>i)&1)for i,c in enumerate(counts)]
            dfs(j,inds+(j,),nc)
    dfs(0,(),[0]*N)
    return len(rows),total,survive,bad,example

if __name__=='__main__':
 for m in range(3,int(sys.argv[1])//2+1 if len(sys.argv)>1 else 7):
    C=candidates(m);summary=Counter();cases=[]
    for key,(F,a,b) in sorted(C.items(),key=lambda x:repr(x[0])):
        n,t,s,bad,ex=check(F,a,b)
        summary['shapes']+=1;summary['majority-compatible']+=bool(t);summary['surviving-shapes']+=bool(s);summary['majority-assignments']+=t;summary['surviving-assignments']+=s;summary.update(bad)
        if t:cases.append((key,n,t,s,bad,ex))
    print('length',2*m,dict(summary),flush=True)
    for c in cases:print(' ',c,flush=True)
