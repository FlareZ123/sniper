#!/usr/bin/env python3
"""High-row necessary profile relaxation for near-saturated six-column bases.
All proposed duals are checked by profile37's exact integer certificate checker.
"""
from profile37 import Geometry,solve,dual_check,csc_matrix,coo_matrix,vstack,np
from itertools import combinations
from fractions import Fraction as Q
from concurrent.futures import ProcessPoolExecutor
from collections import defaultdict
import json,sys,time
N=6;G=Geometry(N);P=G.P;T=G.T;PI={p:i for i,p in enumerate(P)}
FULL=63;S5=tuple(FULL^(1<<j) for j in range(N));SCOLS=G.cols

def partitions(n,cap=6,maxval=None):
    if n==0:yield (0,)*cap;return
    if cap==0:return
    if maxval is None:maxval=n
    for a in range(min(n,maxval),1-1,-1):
        for b in partitions(n-a,cap-1,a):yield (a,)+b

def high_profiles(m):
    for h in range(1,m+1):
        yield from partitions(h)

def row_options(m,regime,high,base=None,status=None,allowfull=False,minsize=1):
    # m=12,14; regime 0 leaves one uncovered base pair, regime 1 covers all.
    t=(14-m)//2+regime;s=regime
    supports=[v for v in G.ss if v.bit_count()>=minsize and (v!=63 or allowfull) and (v not in S5 or high is None or high[S5.index(v)]>0)]
    if status is not None:supports=[v for v in supports if all(status[i]!=0 for i in G.trips[v])]
    baseopts=tuple(base) if base is not None else tuple(b for b in G.ss if b.bit_count()<=3 and (b.bit_count()!=3 or t) and (b.bit_count()!=1 or s))
    return t,s,supports,baseopts

def build(m,regime,high=None,base=None,status=None,allowfull=False,minsize=1):
    t,s,supports,baseopts=row_options(m,regime,high,base,status,allowfull,minsize)
    z=(3*m+15)//2
    # C3 witnesses already forced by the exact size-five multiplicity profile.
    hcount={S5[i]:c for i,c in enumerate(high or (0,)*6)}
    def contains_count(H):return sum(c for v,c in hcount.items() if v&H==H)
    def ok(S,j,R,q):
        # return list of required occupied subset counts (H,upper), vertical missing-pair, horizontal.
        if S==R and j!=q:
            if not any(B&S==B and not (B>>j&1 or B>>q&1) for B in baseopts):return None
            Hs=[((1<<j)|(1<<q)|(1<<l),1) for l in SCOLS[S] if l not in (j,q)]
            v=0;horizontal=True
        elif j==q:
            C=S&R
            if C==1<<j:
                if S==R:return None
                Hs=[];v=0;horizontal=False
            elif not regime and C.bit_count()==2:
                if S==R:return None # two singleton bases would be required
                Hs=[(C,2)];v=C;horizontal=False
            else:return None
        else:
            if S>>q&1 and R>>j&1:return None
            Hs=[];v=0;horizontal=False
            for l in SCOLS.get(S&R,()):
                if l in (j,q):continue
                H=(1<<j)|(1<<q)|(1<<l);Hs.append((H,int(H&S==H or H&R==H)))
        for H,lim in Hs:
            if contains_count(H)>lim:return None
            if status is not None and H.bit_count()==3 and status[G.Ti[H]]!=3 and status[G.Ti[H]]>lim:return None
            if v and base is not None and any(B&v==v for B in base):return None
        return Hs,v,horizontal
    X=[(B,S) for B in baseopts for S in supports if B&S==B];ep=sorted({(S,j) for B,S in X for j in SCOLS[S] if not B>>j&1})
    Y=[]
    for i,(S,j) in enumerate(ep):
        for R,q in ep[i+1:]:
            a=ok(S,j,R,q)
            if a is not None:Y.append((S,j,R,q,*a))
    # Iterative isolation pruning. A row using an unpairable endpoint is impossible.
    while True:
        deg={(S,j) for S,j,R,q,*_ in Y}|{(R,q) for S,j,R,q,*_ in Y}
        XX=[(B,S) for B,S in X if all((S,j) in deg for j in SCOLS[S] if not B>>j&1)]
        if len(XX)==len(X):break
        X=XX;ep=sorted({(S,j) for B,S in X for j in SCOLS[S] if not B>>j&1});ee=set(ep)
        Y=[y for y in Y if (y[0],y[1]) in ee and (y[2],y[3]) in ee]
    eq=[('ep',S,j) for S,j in ep]+[('total',),('triple',),('single',)]
    be=[0]*len(ep)+[m,t,s]
    if base is not None:
        for B in base:eq.append(('base',B));be.append(1)
    if high is not None:
        for S,c in hcount.items():
            if c:eq.append(('high',S));be.append(c)
    ineq=[('pair',p) for p in P];bu=[1]*len(P)
    if status is not None:
        for i,v in enumerate(status):
            H=T[i]
            if v in (1,3):ineq.append(('upper',H));bu.append(1)
            if v==1 or v==2:ineq.append(('lower',H));bu.append(-v)
    # Vertical pair on two common columns requires uncovered base pair, at most two such pairs.
    for p0 in P:
        if any(v==p0 for S,j,R,q,Hs,v,ho in Y):ineq.append(('vertical',p0));bu.append(2)
    # Strengthen same-row pairs: a pair cannot exceed the number of rows with both endpoints as holes.
    for S,j,R,q,Hs,v,ho in Y:
        if ho:ineq.append(('horizontal',S,j,q));bu.append(0)
    en={a:i for i,a in enumerate(eq)};un={a:i for i,a in enumerate(ineq)}
    E=[];U=[];NAMES=[];req=[];obj=[]
    for B,S in X:
        e={en['ep',S,j]:-1 for j in SCOLS[S] if not B>>j&1};e[en['total',]]=1
        if B.bit_count()==3:e[en['triple',]]=1
        if B.bit_count()==1:e[en['single',]]=1
        if ('base',B) in en:e[en['base',B]]=1
        if ('high',S) in en:e[en['high',S]]=1
        u={un['pair',p0]:1 for p0 in P if p0&B==p0}
        for p0 in P:
            if p0&B==p0 and ('vertical',p0) in un:u[un['vertical',p0]]=2
        for H in T:
            if H&S==H:
                if ('upper',H) in un:u[un['upper',H]]=1
                if ('lower',H) in un:u[un['lower',H]]=-1
        for j,q in combinations(SCOLS[S],2):
            if not (B>>j&1 or B>>q&1) and ('horizontal',S,j,q) in un:u[un['horizontal',S,j,q]]=-1
        E.append(e);U.append(u);NAMES.append(('x',B,S));req.append([]);obj.append(0)
    for S,j,R,q,Hs,v,ho in Y:
        a,b=en['ep',S,j],en['ep',R,q];e={a:1,b:1};u={}
        if v:u[un['vertical',v]]=1
        if ho:u[un['horizontal',S,j,q]]=1
        E.append(e);U.append(u);NAMES.append(('y',S,j,R,q));req.append(Hs);obj.append(1)
    def mat(L,nd):
        a=[];b=[];c=[]
        for j,d in enumerate(L):
            for i,v in d.items():a.append(i);b.append(j);c.append(v)
        return coo_matrix((c,(a,b)),shape=(nd,len(L)),dtype=np.int64).tocsc()
    return mat(E,len(be)),mat(U,len(bu)),be,bu,np.array(obj,dtype=np.int64),NAMES,req

def one(task):
    m,regime,h=task
    A,B,be,bu,p,N,req=build(m,regime,h)
    # No variables is immediate if row total>0; certificate solve also handles ordinary infeasible cases.
    if len(p)==0:return task,'empty',[]
    b,ce,x=solve(A,B,be,bu,p,True)
    return task,str(b) if b is not None else 'infeasible',ce

def main():
    m=int(sys.argv[1]);target=int(sys.argv[2]);tasks=[(m,r,h) for h in high_profiles(m) for r in (0,1)];t=time.time();print('tasks',len(tasks),flush=True)
    cand=[]
    with ProcessPoolExecutor(max_workers=4) as pool,open(f'high{m}-{target}.jsonl','w') as f:
        for i,(task,b,ce) in enumerate(pool.map(one,tasks,chunksize=1)):
            f.write(json.dumps([task,b,ce],separators=(',',':'))+'\n')
            if b not in ('empty','infeasible') and Q(b)>=target:cand.append((task,b));print('candidate',task,b,flush=True)
            if i%50==0:print('at',i,'seconds',round(time.time()-t),flush=True)
    print('PASS',m,target,'remaining',len(cand),'seconds',round(time.time()-t),flush=True);print(cand,flush=True)
if __name__=='__main__':assert __debug__;main()
