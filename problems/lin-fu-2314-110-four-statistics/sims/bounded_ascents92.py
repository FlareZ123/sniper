#!/usr/bin/env python3
from collections import Counter
from functools import lru_cache
import sys
sys.setrecursionlimit(100000)

def graph(a,kind):
    n=a+1; full=(1<<n)-1
    def maxbit(m):return m.bit_length()-1
    def minbit(m):return (m&-m).bit_length()-1 if m else n
    if kind=='P':
        init=(0,full,(n,)*a)
        def succ(s):
            S,R,H=s
            if not R:return True,[]
            edges=[]
            for r in range(n):
                b=1<<r
                if not R&b:continue
                h=list(H)
                if not S&b and r<a:
                    h[r]=minbit(S & ~((1<<(r+1))-1))
                SS=S|b
                w=(int(r>maxbit(S)),int(r<=minbit(S)),int(r==maxbit(R)))
                for last in (0,1):
                    RR=R^b if last else R
                    hh=h[:]
                    if last and r>0:
                        if not S&(1<<(r-1)):continue
                        if maxbit(RR)>hh[r-1]:continue
                        hh[r-1]=n
                    # irrelevant threshold if its target last already ended or no future larger t
                    for j in range(a):
                        if not RR&(1<<(j+1)) or hh[j]>=maxbit(RR):hh[j]=n
                    edges.append((w,(SS,RR,tuple(hh))))
            return False,edges
    else:
        init=(0,0,(),False)
        def succ(s):
            ex,mi,p,started=s; edges=[]
            accept=started and ex==mi==a and not p
            for m in range(a-ex+2):
                EX=ex+max(m-1,0); MI=mi+(m==0)
                if MI>a:continue
                pp=p+((m,False,not started),) if m else p
                for j,(r,u,z0) in enumerate(pp):
                    if u and j:continue
                    w=(int(z0),int(m>0 and j==len(pp)-1),int(j==0 and r==1))
                    q=pp[:j]+(((r-1,True,z0),) if r>1 else ())+pp[j+1:]
                    edges.append((w,(EX,MI,q,True)))
            return accept,edges
    classes=[];lookup={};stack=set();calls=0
    @lru_cache(None)
    def dfs(s):
        nonlocal calls
        calls+=1
        if s in stack:raise RuntimeError('cycle '+str(s))
        stack.add(s)
        acc,edges=succ(s); loops=Counter(); ed=Counter()
        for w,t in edges:
            if s==t:loops[w]+=1
            else:
                c=dfs(t)
                if c>=0:ed[w,c]+=1
        stack.remove(s)
        if not acc and not ed:return -1
        sig=(acc,tuple(sorted(loops.items())),tuple(sorted(ed.items())))
        if sig not in lookup:lookup[sig]=len(classes);classes.append(sig)
        return lookup[sig]
    rt=dfs(init)
    # trim unused classes (dead DFS might have computed children only if accepting, so likely all live)
    used=set()
    def mark(i):
        if i in used:return
        used.add(i)
        for (w,j),c in classes[i][2]:mark(j)
    mark(rt)
    inds={i:j for j,i in enumerate(sorted(used))}
    classes=[(ac,lo,tuple(((w,inds[j]),c) for (w,j),c in ed)) for i,(ac,lo,ed) in enumerate(classes) if i in used]
    rt=inds[rt]
    return classes,rt,calls

def bounds(g,root):
    # max edge length and max visit count per distinct nonempty loop polynomial
    types={l for ac,l,ed in g if l}
    types=sorted(types); idx={l:i for i,l in enumerate(types)}
    vals=[]
    for i,(ac,l,ed) in enumerate(g):
        m=[0]*len(types); length=0
        for (w,j),c in ed:
            ll,v=vals[j];length=max(length,ll+1)
            m=[max(x,y) for x,y in zip(m,v)]
        if l:m[idx[l]]+=1
        vals.append((length,m))
    length,m=vals[root]
    return length,{l:c for l,c in zip(types,m) if c}


def deficit(g,root):
    ds=[]
    for ac,l,ed in g:
        best=max(([0] if ac else [])+[1+ds[j] for (w,j),c in ed])
        ds.append(best-int(bool(l)))
    return ds[root]

def export(a):
    data=[];den={};defi=-100
    for k in 'PI':
        g,r,c=graph(a,k);L,bb=bounds(g,r)
        for l,v in bb.items():den[l]=max(den.get(l,0),v)
        df=deficit(g,r);defi=max(defi,df);data.append((g,r))
        print(a,k,'states',len(g),'raw',c,'loopless excess',df,'denominator degree',sum(bb.values()),flush=True)
    D=sum(den.values());N=D+defi
    maxdeg=max(sum(c for w,c in l)+sum(c for (w,j),c in ed) for g,r in data for ac,l,ed in g)
    print('a',a,'common D',D,'deficit',defi,'N',N,'maxdeg',maxdeg,flush=True)
    with open(f'asc_{a}.txt','w') as f:
        print(a,N,maxdeg,file=f)
        for g,r in data:
            print(len(g),r,file=f)
            for i,(ac,l,ed) in enumerate(g):
                ee=[(w,i,c) for w,c in l]+[(w,j,c) for (w,j),c in ed]
                print(int(ac),len(ee),file=f)
                for w,j,c in ee:print(j,c,*w,file=f)
if __name__=='__main__':
    for a in map(int,sys.argv[1:]):export(a)
