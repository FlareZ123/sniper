#!/usr/bin/env python3
"""Exact branch-and-bound: LP solutions only propose nonnegative duals.
Every closed node uses an exact bound, masked SP conflict, or a nonnegative row violation.
"""
from pressure import *
from collections import Counter
from functools import lru_cache

def bound2(rows,weights,target,caps):
    n=len(weights)
    if any(b<0 and all(v>=0 for v in r.values()) for r,b in rows):return True,-1,None,None
    if sum(c*u for c,u in zip(weights,caps))<target:return True,sum(c*u for c,u in zip(weights,caps)),None,None
    data=[];ii=[];jj=[];rhs=[];sc=[]
    for k,(r,b) in enumerate(rows):
        s=max(1,abs(b),max(map(abs,r.values()),default=0));sc.append(s);rhs.append(b/s)
        for i,v in r.items():
            if v and caps[i]:ii.append(k);jj.append(i);data.append(v/s)
    A=coo_matrix((data,(ii,jj)),shape=(len(rows),n)).tocsr()
    res=linprog(-np.asarray(weights,dtype=float),A_ub=A,b_ub=rhs,bounds=list(zip([0]*n,caps)),method='highs')
    if not res.success:return False,None,None,None
    D=10**14;y=[max(0,round(-v*D/s))for v,s in zip(res.ineqlin.marginals,sc)]
    red=[D*c for c in weights];U=0
    for (a,b),l in zip(rows,y):
        if l:
            U+=b*l
            for i,v in a.items():red[i]-=v*l
    U+=sum(u*max(0,c)for u,c in zip(caps,red))
    return U<D*target,float(Q(U,D)),res.x,(U,D,red)

def branch(F,V,rows,W,target,f,r,bf,br,maxnodes=30000,report=False):
    G=conflict_graph(F,V,f,r,bf,br);n=len(V);seen=set();rng=random.Random(121);stats=Counter();deep=0
    orders=[sorted(range(n),key=lambda i:G[i].bit_count(),reverse=True),sorted(range(n),key=lambda i:W[i],reverse=True)]
    for order in orders:add_cliques(rows,greed_cliques(G,order),seen)
    # root separating rounds with extra clique orders; every proposed cut checked.
    for it in range(10):
        ok,U,sol=row_bound(rows,W,target)
        if ok:return True,{'root':1,'upper':U,'rows':len(rows)}
        if sol is None:break
        orders=[sorted(range(n),key=lambda i:(sol[i],G[i].bit_count()),reverse=True)]
        for _ in range(3):orders.append(sorted(range(n),key=lambda i:sol[i]*(0.7+0.6*rng.random()),reverse=True))
        new=set()
        for o in orders:new.update(C for C in greed_cliques(G,o) if C not in seen and sum(sol[i]for i in bits(C))>1.0000001)
        if not new:break
        add_cliques(rows,new,seen)
    baseR=sp2(F,f,bf);rev=[w[::-1]for w in F];baseT=sp2(rev,r,br);rv=[v[::-1]for v in V]
    allbits=(1<<n)-1
    def rec(allowed,chosen,rem,depth,R,T,FF,RR):
        nonlocal deep
        stats['nodes']+=1;deep=max(deep,depth)
        if stats['nodes']>maxnodes:stats['limit']+=1;return False
        if rem<=0:
            stats['witness']+=1
            print('WITNESS candidate',FF,'masks',f,r,bf,br,flush=True)
            assert sp(FF)is not None and sum(map(score,FF))>=527
            return False
        if sum(W[i]for i in bits(allowed))<rem:stats['sum']+=1;return True
        caps=[(allowed>>i)&1 for i in range(n)]
        # Rows are all nonnegative; subtract chosen contributions exactly.
        rr=[(a,b-sum(c for i,c in a.items()if chosen>>i&1))for a,b in rows]
        ok,U,sol,cert=bound2(rr,W,rem,caps)
        if ok:stats['dual']+=1;return True
        if sol is None:stats['no-dual']+=1;return False
        UB,D,red=cert;slack=UB-D*rem
        # Any candidate whose exclusion/inclusion would lose more than the slack
        # in this exact dual must be selected/excluded respectively.
        force=sum(1<<i for i in bits(allowed)if red[i]>slack)
        omit=sum(1<<i for i in bits(allowed)if -red[i]>slack)
        if force&omit:stats['inconsistent']+=1;return True
        if force or omit:
            stats['fix']+=1;allowed&=~omit
            if force&~allowed:stats['inconsistent']+=1;return True
            for i in bits(force):
                if not allowed>>i&1:stats['pair']+=1;return True
                R=add2(FF,R,V[i],f,bf);T=add2(RR,T,rv[i],r,br)
                if R is None or T is None:stats['sp']+=1;return True
                FF=FF+[V[i]];RR=RR+[rv[i]];chosen|=1<<i;allowed&=~((1<<i)|G[i]);rem-=W[i]
            return rec(allowed,chosen,rem,depth+1,R,T,FF,RR)
        # First choose a fractional variable with high score and many conflicts.
        frac=[i for i in bits(allowed)if 1e-8<sol[i]<1-1e-8]
        i=max(frac or list(bits(allowed)),key=lambda i:(min(sol[i],1-sol[i])*(1+W[i])*((G[i]&allowed).bit_count()+1)**.5,W[i]))
        A=allowed&~(1<<i)
        # branch exclude then include, either may be closed by exact dual or SP.
        if not rec(A,chosen,rem,depth+1,R,T,FF,RR):return False
        R1=add2(FF,R,V[i],f,bf);T1=add2(RR,T,rv[i],r,br)
        if R1 is None or T1 is None:stats['sp']+=1;return True
        return rec(A&~G[i],chosen|(1<<i),rem-W[i],depth+1,R1,T1,FF+[V[i]],RR+[rv[i]])
    ok=rec(allbits,0,target,0,baseR,baseT,F,rev)
    return ok,dict(stats,depth=deep,rows=len(rows))

def job4(t):
    i,f,r,k,bf,br,*_=t;prep,status=prepare(i,f,r,k,bf,br)
    if prep is None:return t,True,status
    F,V,rows,W,T=prep;PR,N=pressure_rows(F,V,k);rows+=PR
    ok,stats=branch(F,V,rows,W,T,f,r,bf,br)
    return t,ok,stats
if __name__=='__main__':
    data=json.load(open(sys.argv[1]));start=time.time();open4=[]
    with ProcessPoolExecutor(max_workers=4)as e:
        for j,(t,ok,R) in enumerate(e.map(job4,data,chunksize=1),1):
            print(j,t[:6],ok,R,'elapsed',round(time.time()-start,1),flush=True)
            if not ok:open4.append(t[:6]+[R])
    json.dump(open4,open(sys.argv[1]+'.branch.json','w'));print('OPEN',len(open4),flush=True)
