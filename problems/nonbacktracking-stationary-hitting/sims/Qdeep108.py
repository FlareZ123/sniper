#!/usr/bin/env python3
"""Second-stage exact completion: integer edge labels on every exposed graph,
plus multi-response PSD cuts on deeper incidence masks.  Floating LP/eigen
solvers are only witness generators; all exclusions have exact checks.
"""
import Qnext108 as base
from Qnext108 import *
from math import gcd
from time import monotonic
from Qpair108 import prepare as pair_prepare

old_masks=base.new_masks

class SafeLP(LP):
    """Scale exact integer rows before converting to the proposal solver.
    LP.verify continues to check the original integer rows exactly."""
    def scaled(self):
        rows=[];rhs=[]
        for a,b in zip(self.A,self.b):
            d=max(1,abs(b),*(abs(x) for x in a))
            rows.append([float(F(x,d)) for x in a]);rhs.append(float(F(b,d)))
        return np.array(rows,dtype=float),np.array(rhs,dtype=float)
    def solve(self):
        from scipy.optimize import linprog
        A,b=self.scaled()
        return linprog(np.zeros(self.n),A_ub=A,b_ub=b,bounds=[(None,None)]*self.n,method='highs')
    def farkas(self):
        from scipy.optimize import linprog
        A,b=self.scaled()
        r=linprog(b,A_eq=np.concatenate((A.T,np.ones((1,len(b)))),axis=0),b_eq=np.r_[np.zeros(self.n),1],bounds=(0,None),method='highs')
        if r.status!=0 or r.fun>=-1e-10:return None
        inds=[i for i,v in enumerate(r.x) if v>1e-10]
        mat=sp.Matrix([[self.A[i][k] for i in inds] for k in range(self.n)])
        for v in mat.nullspace():
            if all(x<=0 for x in v):v=-v
            if all(x>=0 for x in v) and sum(x*self.b[i] for i,x in zip(inds,v))<0:
                coeff=[F(int(x.p),int(x.q)) for x in v]
                den=lcm(*(x.denominator for x in coeff));num=[int(x*den) for x in coeff];g=gcd(*num) or 1
                res=[(i,x//g) for i,x in zip(inds,num) if x]
                assert self.verify(res)
                return res
        return None


def graph_gram(G,ctx,pairinfo=None):
    """Ground at cycle vertex 0; unknown covariance only on unsaturated vertices.
    All known edges and all stubs have separate length-1/2 label variables.
    Called only after direct frontier adjacency has been decided.
    """
    m=ctx.m;ps=pentagons(G)
    assert ps is not None
    front=[i for i in range(len(G)) if len(G[i])<3]
    core=[i for i in range(1,len(G)) if i not in front]
    assert front and 0 not in front
    q=len(front)
    if q>16:return None,None,None
    D=[[3*int(x==y)-int(y in G[x]) for y in core] for x in core]
    K=invert(D);assert K is not None
    E=[[int(y in G[x]) for y in front] for x in core]
    J=mm(K,E);loc={x:i for i,x in enumerate(core)}
    Z=[J[loc[x]] if x in loc else [F(int(x==y)) for y in front] for x in range(len(G))]
    xp=[(i,j) for i in range(q) for j in range(i,q)]
    n0=len(xp);edges=[(x,y) for x in range(len(G)) for y in sorted(G[x]) if x<y]
    ei={e:n0+i for i,e in enumerate(edges)}
    st=[(x,k) for x in front for k in range(3-len(G[x]))]
    si={e:n0+len(edges)+i for i,e in enumerate(st)}
    lp=SafeLP(n0+len(edges)+len(st))
    def edge(x,y):return ei[tuple(sorted((x,y)))]
    def rr(x,y):
        a=[u-v for u,v in zip(Z[x],Z[y])]
        c=m*((K[loc[x]][loc[x]] if x in loc else 0)+(K[loc[y]][loc[y]] if y in loc else 0)-(2*K[loc[x]][loc[y]] if x in loc and y in loc else 0))
        return [(i,(1 if u==v else 2)*a[u]*a[v]) for i,(u,v) in enumerate(xp)],c
    for j in range(n0):lp.bounds(j,0,m*(ctx.nmax-1))
    for j in list(ei.values())+list(si.values()):lp.bounds(j,1,2)
    if pairinfo:
        for (x,y),dom in pairinfo['domains'].items():
            j=ei[x,y] if y>=0 else si[x,-1-y]
            lp.bounds(j,min(dom),max(dom))
    # Exact ten-vertex boundary metric; same derivation as Qfull108.gram_system.
    S,PP,VP=data((1,)*5,m)
    DD=dmat((2,)*5,(1,)*5)
    RC=[[F(0) if i==j else (F(2,3) if (i-j)%5 in (1,4) else F(1))-F(DD[i][j],m) for j in range(5)] for i in range(5)]
    for i,j in combinations(range(10),2):
        val=RC[i][j] if j<5 else PP[i-5][j-5] if i>=5 else VP[i][j-5]
        a,c=rr(i,j);lp.eq(a,m*val-c)
    for (x,y),i in ei.items():
        a,c=rr(x,y);lp.eq(a+[(i,1)],F(2*m,3)-c)
    # In contrast to the first-layer version, enforce the two-known-neighbor
    # identity also at degree-two frontier vertices, using their unique stub.
    for x,ns in enumerate(G):
        if len(ns)<2:continue
        for y,z in combinations(sorted(ns),2):
            if len(ns)==3:
                w=next(u for u in ns if u not in (y,z));other=edge(x,w)
            else:other=si[x,0]
            a,c=rr(y,z)
            lp.eq(a+[(edge(x,y),2),(edge(x,z),2),(other,-1)],m-c)
    for p in ps:
        P=set(p)
        for i,v in enumerate(p):
            lp.bounds(edge(v,p[(i+1)%5]),2,2)
            for w in G[v]:
                if w not in P:lp.bounds(edge(v,w),1,1)
            for k in range(3-len(G[v])):lp.bounds(si[v,k],1,1)
    # All stubs go to deeper vertices: these edges are distinct, not doubled.
    ds=base.possible_n(G,[3-len(G[x]) for x in front],0,ctx,ps)
    if not ds:return lp,n0,'size'
    e0=len(edges)+len(st)
    rem=[3*(len(G)+d)//2-e0 for d in ds]
    assert min(rem)>=0
    ls=list(ei.values())+list(si.values())
    lp.le([(i,1) for i in ls],m-min(rem))
    lp.le([(i,-1) for i in ls],2*max(rem)-m)
    dist=graphdist(G)
    for i,j in combinations(range(len(G)),2):
        if len(G[i])<3 or len(G[j])<3 or dist[i][j]<3:continue
        a,c=rr(i,j);bound=F(5*m,6)
        if dist[i][j]>=4 and (all(len(G[x])==3 for x in G[i]) or all(len(G[x])==3 for x in G[j])):bound=F(m)
        lp.le([(k,-v) for k,v in a],c-bound)
    loc2={a:i for i,a in enumerate(xp)}
    for i,j in combinations(range(q),2):
        lp.le([(loc2[i,j],2),(loc2[i,i],-1),(loc2[j,j],-1)],0)
    return lp,n0,None

def gram_reject(G,ctx,pairinfo=None):
    lp,n0,why=graph_gram(G,ctx,pairinfo)
    if why:return why
    if lp is None:return None
    ok,why=integer_gate(equalities(lp,n0))
    if ok:return 'integer_'+why
    r=lp.solve()
    if r.status==2:
        if lp.farkas():return 'Farkas'
        return None
    if r.status!=0:return None
    # PSD cuts on the unknown grounded covariance.  Directions may be
    # proposed numerically, but exact integer-checked Farkas is mandatory.
    q=0
    while q*(q+1)//2<n0:q+=1
    xp=[(i,j) for i in range(q) for j in range(i,q)]
    for it in range(12):
        M=np.zeros((q,q))
        for t,(i,j) in enumerate(xp):M[i,j]=M[j,i]=r.x[t]
        ev,VV=np.linalg.eigh(M)
        if ev[0]>=-1e-8:break
        for t,v in enumerate(ev):
            if v>=-1e-8:break
            y=[int(x) for x in np.rint(VV[:,t]*10000)]
            lp.le([(k,-(1 if i==j else 2)*y[i]*y[j]) for k,(i,j) in enumerate(xp)],0)
        r=lp.solve()
        if r.status==2:return 'PSD_Farkas' if lp.farkas() else None
        if r.status!=0:return None
    return None

def deep_relax(G,front,s,R,V,E0,M,rankV,rankM,dmax,ctx,pairinfo=None):
    q=len(front);need=max(0,rankM-(q-rankV))
    if q>18:return None
    if not any(s):return None
    K=invert(E0);assert K is not None
    U=mm(V,K);R0=add(R,sm(-1,mm(U,trans(V))))
    p,n,z=base.inertia(R0)
    if n or any(v<0 for row in R0 for v in row):return 'response'
    need=max(need,p)
    if need>dmax or need>sum(s):return 'rank_count'
    active=[i for i in range(q) if s[i]];dist=graphdist(G)
    onp=set().union(*map(set,pentagons(G)))
    cand=[];sing={}
    for k in (1,2,3):
        for ns in combinations(active,k):
            if any(dist[front[i]][front[j]]<=2 or
                   (dist[front[i]][front[j]]==3 and (front[i] in onp or front[j] in onp))
                   for i,j in combinations(ns,2)):continue
            den=3-sum(K[i][j] for i in ns for j in ns)
            if den<=0:continue
            v=[sum(row[i] for i in ns) for row in U]
            con=tuple(v[i]*v[j]/den for i,j in pair5)
            if k==1:sing[ns[0]]=con
            if any(i not in sing for i in ns):continue
            ext=tuple(con[t]-sum(sing[i][t] for i in ns) for t in range(15))
            assert all(x>=0 for x in ext)
            cand.append((ns,ext,v))
    if any(i not in sing for i in active):return 'singleton'
    budget=tuple(R0[i][j]-sum(s[w]*sing[w][t] for w in active) for t,(i,j) in enumerate(pair5))
    if any(v<0 for v in budget):return 'entrywise'
    cand=[c for c in cand if all(a<=b for a,b in zip(c[1],budget))]
    if any(not any(i in ns for ns,_,v in cand) for i in active):return 'no_mask'
    # Two independent Loewner tests:
    # M >= F diag(1/(6-k)) F^T, and
    # R0 >= U F diag(1/(6-k)) F^T U^T by Woodbury and Edeep <= Ddeep.
    n=len(cand);lp=SafeLP(n)
    for j,(ns,_,v) in enumerate(cand):lp.bounds(j,0,min(s[i] for i in ns))
    for i in active:lp.eq([(j,1) for j,(ns,_,v) in enumerate(cand) if i in ns],s[i])
    for i,j in combinations(active,2):
        inds=[(k,1) for k,(ns,_,v) in enumerate(cand) if i in ns and j in ns]
        if inds:lp.le(inds,1)
    lp.le([(j,1) for j in range(n)],dmax)
    lp.le([(j,-1) for j in range(n)],-need)
    for t,b in enumerate(budget):lp.le([(j,c[1][t]) for j,c in enumerate(cand)],b)
    if pairinfo:
        for t,b in enumerate(pairinfo['caps']):
            lp.le([(j,pairinfo['costs'][ns][t]) for j,(ns,_,v) in enumerate(cand)],b)
    vs=[[[F(int(i in ns)) for i in range(q)] for ns,_,v in cand],[v for ns,_,v in cand]]
    mats=[M,R0]
    def cut(t,y):
        lp.le([(j,F(sum(a*b for a,b in zip(v,y))**2,6-len(cand[j][0]))) for j,v in enumerate(vs[t])],base.quad(mats[t],y))
    for t,A in enumerate(mats):
        dim=len(A)
        for i in range(dim):cut(t,[int(k==i) for k in range(dim)])
        for i,j in combinations(range(dim),2):
            for sg in (-1,1):cut(t,[int(k==i)+sg*int(k==j) for k in range(dim)])
    approx=[np.array([np.outer(np.array(v,dtype=float),np.array(v,dtype=float))/(6-len(cand[j][0])) for j,v in enumerate(vs[t])]) for t in range(2)]
    for it in range(35):
        r=lp.solve()
        if r.status==2:return 'Farkas' if lp.farkas() else None
        if r.status!=0:return None
        addcuts=0
        for t,A in enumerate(mats):
            D=np.array(A,dtype=float)-np.einsum('t,tij->ij',r.x,approx[t])
            ev,vec=np.linalg.eigh(D)
            for k,e in enumerate(ev):
                if e>=-1e-9:break
                y=[int(x) for x in np.rint(vec[:,k]*10000)]
                d=gcd(*y)
                if d:cut(t,[x//d for x in y]);addcuts+=1
        if not addcuts:break
    return None

def pair_info(G,front,s,ctx):
    """All exposed-pair resistance budgets before deeper mask enumeration."""
    m=ctx.m;ps=pentagons(G);assert ps is not None
    onp=set().union(*map(set,ps));dist=graphdist(G)
    active=[i for i in range(len(front)) if s[i]]
    masks=tuple(ns for k in (1,2,3) for ns in combinations(active,k)
                if not any(dist[front[i]][front[j]]<=2 or
                           (dist[front[i]][front[j]]==3 and (front[i] in onp or front[j] in onp))
                           for i,j in combinations(ns,2)))
    fixed={}
    def fix(e,l):
        assert e not in fixed or fixed[e]==l
        fixed[e]=l
    for p in ps:
        P=set(p)
        for i,v in enumerate(p):
            fix(tuple(sorted((v,p[(i+1)%5]))),2)
            for w in G[v]:
                if w not in P:fix(tuple(sorted((v,w))),1)
            for k in range(3-len(G[v])):fix((v,-1-k),1)
    S,PP,VP=data((1,)*5,m)
    DD=dmat((2,)*5,(1,)*5)
    RC=[[F(0) if i==j else (F(2,3) if (i-j)%5 in (1,4) else F(1))-F(DD[i][j],m) for j in range(5)] for i in range(5)]
    exact={(i,j):RC[i][j] if j<5 else PP[i-5][j-5] if i>=5 else VP[i][j-5]
           for i,j in combinations(range(10),2)}
    return pair_prepare(G,m,front,s,masks,fixed,exact)

def checked_masks(G,front,s,R,V,E0,M,rankV,rankM,dmax,ctx):
    info=None
    if any(s):
        why,info=pair_info(G,front,s,ctx)
        if why:
            ctx.st['pair_budget_'+why]+=1
            return False
        why=gram_reject(G,ctx,info)
        if why:
            ctx.st['deep_gram_'+why]+=1
            return False
        why=deep_relax(G,front,s,R,V,E0,M,rankV,rankM,dmax,ctx,info)
        if why:
            ctx.st['deep_relax_'+why]+=1
            return False
    return old_masks(G,front,s,R,V,E0,M,rankV,rankM,dmax,ctx,info)

base.new_masks=checked_masks

def retry(path,limit,output):
    prior=json.load(open(path));rows=prior['unresolved'];ret=[];log=[]
    for i,row in enumerate(rows):
        m,ed,ns,reason=row[:4]
        if ns is None or reason=='WITNESS':
            ret.append(row);continue
        g=[[] for _ in range(10)]
        for a,b in ed:g[a].append(b);g[b].append(a)
        S,PP,VP=data((1,)*5,m);G,ps=known_graph(g,ns)
        ctx=base.Search(m,S,limit)
        try:
            ok=base.search(G,ctx)
        except Cap:
            ret.append([m,ed,ns,'recursive cap',dict(ctx.st)])
            verdict='CAP'
        else:
            if ok:ret.append([m,ed,ns,'WITNESS',ctx.witness]);verdict='WITNESS'
            else:verdict='EXCLUDED'
        log.append([row,verdict,dict(ctx.st)])
        print('TARGET',i,m,ed,ns,verdict,dict(ctx.st),flush=True)
        if output:
            with open(output,'w') as f:json.dump({'prior_count':len(rows),'unresolved':ret+rows[i+1:],'rows':log},f,separators=(',',':'))
    print('FINAL TARGETS',len(rows),'retained',len(ret),flush=True)
    for x in ret:print('RETAIN',x,flush=True)
    if output:
        with open(output,'w') as f:json.dump({'prior_count':len(rows),'unresolved':ret,'rows':log},f,separators=(',',':'))
    return ret

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('source');p.add_argument('m',type=int)
    p.add_argument('--mode',choices=['frontier','unresolved'],default='unresolved')
    p.add_argument('--limit',type=int,default=200000)
    p.add_argument('--output')
    a=p.parse_args()
    if a.mode=='frontier':base.run(json.load(open(a.source)),a.m,a.m,a.limit,a.output)
    else:retry(a.source,a.limit,a.output)
