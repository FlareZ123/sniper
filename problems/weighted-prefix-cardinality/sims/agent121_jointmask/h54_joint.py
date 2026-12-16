#!/usr/bin/env python3
from functools import lru_cache
from collections import Counter,defaultdict
from fractions import Fraction as Q
from math import comb
from concurrent.futures import ProcessPoolExecutor
import sys,time,json,os
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog
from masks import bases,MASKS,POOL,sp,add,pure_mask,safe
from cliques import PTS,getcl

def add2(C,R,w,am,bm):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if 'b' not in r and not(am>>len(r)&1):return False
        if 'a' not in r and (not bm or len(r)%2==0):return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w) for v in C) or any(not push(r,w) for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v) for v in D):return None
    return frozenset(seen)
def sp2(C,am,bm):
    D=[];r=frozenset(['a'*i for i in range(1,6) if am>>i&1]+(['b'] if bm else []))
    for w in C:
        r=add2(D,r,w,am,bm)
        if r is None:return None
        D.append(w)
    return r
@lru_cache(None)
def clique_members(f,r):
    cs=getcl(f,r)
    return tuple(tuple(i for i,C in enumerate(cs) if C>>p&1) for p in range(36))
@lru_cache(100000)
def signature(w):
    l=len(w)-len(w.lstrip('a'));r=len(w)-len(w.rstrip('a'))
    L=len(w)-len(w.lstrip('b'));R=len(w)-len(w.rstrip('b'))
    assert l<=5 and r<=5
    return w.strip('a'),6*l+r,w.strip('b'),L%2,R%2
def keys(w,normalized,members,bf,br):
    ac,p,bc,l,r=signature(w)
    for k in members[p]:yield ('a',ac,k)
    if normalized and bc:
        if not bf or br:yield ('bl',bc,l)
        if bf or not br:yield ('br',bc,r)
def fixed_lists(F):
    out=[[] for _ in range(5)];out[0]=[('',False,False)]
    for b in range(1,5):
        for w in F:
            h=w.count('b')
            if h>b:continue
            for u,first,last in out[b-h]:out[b].append((u+w,(w=='bb') if not u else first,w=='bb'))
    return out
def optional_lists(F,base,v):
    B=v.count('b');out=[[] for _ in range(5)]
    for b in range(B,5):
        for u,first,last in base[b-B]:out[b].append((u+v,first if u else False,False))
        for u,first,last in out[b-B]:out[b].append((u+v,first,False))
        for w in F:
            h=w.count('b')
            if h<=b:
                for u,first,last in out[b-h]:out[b].append((u+w,first,w=='bb'))
    return out
@lru_cache(None)
def g(j,s):
    if s<0:return 0
    return 3**s if j==0 else sum(comb(j+i-1,i)*3**(s-i) for i in range(s+1))
def score(w):return g(5-w.count('a'),4-w.count('b'))
XS=[Q(i,100) for i in range(20,91,5)]+[Q(i,1000) for i in (625,640,650,660,665,675,680,690,710,730,770,820,850,870)]+[Q(2,3)]
SCALE=10**10
def mass_rows(F,V,k):
    fs=[(w.count('a'),w.count('b'))for w in F];ts=[(w.count('a'),w.count('b'))for w in V]
    rows=[]
    for x in XS:
        y=1-x;weights={(a,b):x**a*y**b for a,b in set(ts)}
        rhs=1-x**k-sum((x**a*y**b for a,b in fs),Q(0))
        rows.append(({i:int(SCALE*weights[t]) for i,t in enumerate(ts)},-(-SCALE*rhs//1)))
    return rows
def row_bound(rows,weights,target,caps=None):
    n=len(weights);caps=[1]*n if caps is None else caps
    if any(b<0 and all(v>=0 for v in r.values()) for r,b in rows):return True,-1,None
    if sum(c*u for c,u in zip(weights,caps))<target:return True,sum(c*u for c,u in zip(weights,caps)),None
    if not n:return target>0,0,None
    data=[];ii=[];jj=[];rhs=[];sc=[]
    for k,(r,b) in enumerate(rows):
        s=max(1,abs(b),max(map(abs,r.values()),default=0));sc.append(s);rhs.append(b/s)
        for i,v in r.items():
            if v and caps[i]:ii.append(k);jj.append(i);data.append(v/s)
    A=coo_matrix((data,(ii,jj)),shape=(len(rows),n)).tocsr()
    res=linprog(-np.asarray(weights,dtype=float),A_ub=A,b_ub=rhs,bounds=list(zip([0]*n,caps)),method='highs')
    if not res.success:return False,None,None
    D=10**14;y=[max(0,round(-v*D/s))for v,s in zip(res.ineqlin.marginals,sc)]
    red=[D*c for c in weights];U=0
    for (a,b),l in zip(rows,y):
        if l:
            U+=b*l
            for i,v in a.items():red[i]-=v*l
    U+=sum(u*max(0,c)for u,c in zip(caps,red))
    return U<D*target,float(Q(U,D)),res.x
@lru_cache(None)
def getbase(i):return BS[i],fixed_lists(list(BS[i])+['bb'])
def prepare(i,f,r,k,bf,br):
    B,base=getbase(i);F=list(B)+['bb'];rev=[w[::-1]for w in F]
    R=sp2(F,f,bf);T=sp2(rev,r,br)
    if R is None or T is None:return None,'phase'
    target=527-sum(map(score,F));assert target>0
    V=[v for v in POOL if add2(F,R,v,f,bf)is not None and add2(rev,T,v[::-1],r,br)is not None]
    if sum(map(score,V))<target:return None,'literal'
    members=clique_members(f,r);fixed=Counter()
    for B in range(1,5):
        for w,first,last in base[B]:fixed.update(keys(w,not first and not last,members,bf,br))
    if any(n>1 for n in fixed.values()):return None,'fixed'
    occ=defaultdict(list);keep=[];types=defaultdict(list)
    for v in V:
        q=optional_lists(F,base,v);own=Counter()
        for B in range(v.count('b'),5):
            for w,first,last in q[B]:own.update(keys(w,not first and not last,members,bf,br))
        if any(n>1 or key in fixed for key,n in own.items()):continue
        j=len(keep);keep.append(v)
        for key in own:occ[key].append(j)
        a,b=v.count('a'),v.count('b')
        if a<=3:types[a,b].append(j)
    if sum(map(score,keep))<target:return None,'core-cap'
    groups={tuple(v)for v in list(occ.values())+list(types.values()) if len(v)>1}
    rows=[({i:1 for i in group},1)for group in sorted(groups)];rows+=mass_rows(F,keep,k)
    return (F,keep,rows,list(map(score,keep)),target),None
def job(t):
    i,f,r,k=t;hist=Counter();opened=[]
    for bf,br in [(0,0),(0,1),(1,0)]:
        prep,status=prepare(i,f,r,k,bf,br)
        if prep is None:hist[status]+=1;continue
        F,V,rows,weights,target=prep
        ok,U,sol=row_bound(rows,weights,target)
        if ok:hist['dual']+=1
        else:hist['open']+=1;opened.append((i,f,r,k,bf,br,U,target,len(V),len(rows)))
    return hist,opened
BS=bases();assert len(BS)==3662
if __name__=='__main__':
    ks=set(map(int,sys.argv[1].split(','))) if len(sys.argv)>1 else {10}
    rows=[t for t in json.load(open(os.path.join(os.path.dirname(__file__),'maskrows.json')))if t[-1] in ks]
    lo=int(sys.argv[2]) if len(sys.argv)>2 else 0;hi=int(sys.argv[3])if len(sys.argv)>3 else len(rows)
    rows=rows[lo:hi];start=time.time();total=Counter();opened=[]
    with ProcessPoolExecutor(max_workers=4)as e:
        for n,(h,o) in enumerate(e.map(job,rows,chunksize=4),1):
            total.update(h);opened+=o
            if n%100==0:print(n,total,'time',round(time.time()-start,1),flush=True)
    print('total',len(rows),total,'time',time.time()-start,flush=True)
    name=f'open_{"-".join(map(str,sorted(ks)))}_{lo}_{hi}.json';json.dump(opened,open(os.path.join(os.path.dirname(__file__),name),'w'))
    print(name,flush=True)
