#!/usr/bin/env python3
"""Recursive exact response completion for isolated mixed pentagons.

All exclusions use rational arithmetic or predecessor integer-checked Farkas
certificates. Every resource cap retains the entire corresponding initial case.
"""
from Q63gate108 import *
from Q64early108 import EDGES as EARLY64
from math import floor,ceil
from itertools import combinations
import argparse

class Cap(Exception): pass

class Search:
    def __init__(self,m,S,limit):
        self.m=m;self.S=S;self.limit=limit;self.st=Counter();self.witness=None
        self.nmax=2*((m-5)//3)
    def tick(self,key):
        self.st[key]+=1;self.st['nodes']+=1
        if self.st['nodes']>self.limit:raise Cap()

def quad(A,y):
    return sum(A[i][j]*y[i]*y[j] for i in range(len(y)) for j in range(len(y)))

def inertia(A):
    """Exact symmetric congruence, including zero diagonal/nonzero offdiagonal."""
    A=[[F(v) for v in row] for row in A];p=n=z=0
    while A:
        k=next((i for i in range(len(A)) if A[i][i]),None)
        if k is None:
            e=next(((i,j) for i in range(len(A)) for j in range(i+1,len(A)) if A[i][j]),None)
            if e is None:z+=len(A);break
            i,j=e
            A[i]=[x+y for x,y in zip(A[i],A[j])]
            for row in A:row[i]+=row[j]
            k=i
        order=[k]+[i for i in range(len(A)) if i!=k]
        A=[[A[i][j] for j in order] for i in order]
        a=A[0][0];assert a
        p+=a>0;n+=a<0
        A=[[A[i][j]-A[i][0]*A[0][j]/a for j in range(1,len(A))] for i in range(1,len(A))]
    return p,n,z

def rowbasis(A):
    bas=[];out=[]
    for i,row in enumerate(A):
        v=list(map(F,row))
        for k,b in bas:
            a=v[k]
            if a:v=[x-a*y for x,y in zip(v,b)]
        k=next((j for j,x in enumerate(v) if x),None)
        if k is not None:
            a=v[k];bas.append((k,[x/a for x in v]));out.append(i)
    return out

def pentagons(G):
    ps=[]
    for v in range(len(G)):
        def rec(path):
            if len(path)==5:
                if v in G[path[-1]] and path[1]<path[-1]:ps.append(tuple(path))
                return
            for u in G[path[-1]]:
                if u>v and u not in path:rec(path+[u])
        rec([v])
    if sum(map(len,ps))!=len(set().union(*map(set,ps))):return None
    for p in ps:
        P=set(p);ports=[u for v in p for u in G[v] if u not in P]
        if len(ports)!=len(set(ports)):return None
        if any(v in G[u] for u,v in combinations(ports,2)):return None
        ns=[z for u in ports for z in G[u] if z not in P]
        if len(ns)!=len(set(ns)):return None
    return ps

def compression(G,S):
    """Eliminate all saturated interior vertices; exact boundary covariance."""
    front=[i for i in range(10,len(G)) if len(G[i])<3]
    sat=[i for i in range(10,len(G)) if len(G[i])==3]
    assert front and sat and all(len(G[i])==3 for i in range(10))
    A=[[3*int(x==y)-int(y in G[x]) for y in sat] for x in sat]
    Ainv=invert(A);assert Ainv is not None
    B=[[int(x in (10+2*i,11+2*i)) for x in sat] for i in range(5)]
    # At every invocation W is already saturated.
    assert all(sum(row)==2 for row in B)
    C=[[int(y in G[x]) for y in front] for x in sat]
    R=add(S,sm(-1,mm(mm(B,Ainv),trans(B))))
    V=mm(mm(B,Ainv),C)
    D0=add([[F(3*int(x==y)-int(y in G[x])) for y in front] for x in front],
           sm(-1,mm(mm(trans(C),Ainv),C)))
    q=len(front);I=rowbasis(V);r=len(I)
    if r:
        RI=[[R[i][j] for j in I] for i in I]
        if not positive_definite(RI):return None
        Ri=invert(RI);VI=[V[i] for i in I]
        T=mm([[R[i][j] for j in I] for i in range(5)],Ri)
        if mm(T,VI)!=V or mm(mm(T,RI),trans(T))!=R:return None
        P=mm(mm(trans(VI),Ri),VI)
    else:
        if any(x for row in R for x in row):return None
        P=[[F(0)]*q for _ in range(q)]
    if [sum(row) for row in R]!=[sum(row) for row in V]:return None
    H=add(D0,sm(-1,P));stubs=[3-len(G[x]) for x in front]
    assert [sum(row) for row in H]==stubs
    return front,stubs,R,V,D0,H,r

def girth_budget(n,s):
    """Can n deep vertices have s boundary stubs in a subcubic girth>=5 graph?"""
    t=3*n-s
    if t<0 or t%2 or t>n*(n-1):return False
    if n==0:return s==0
    a,b=divmod(t,n)
    # No adjacent pair has a common neighbor; no nonadjacent pair has two.
    return (n-b)*a*(a-1)//2+b*a*(a+1)//2<=n*(n-1)//2-t//2

def possible_n(G,stubs,need,ctx,ps):
    n=len(G);q=sum(stubs)
    # Exact known union of mandatory short/long labels.
    cyc={tuple(sorted((p[i],p[(i+1)%5]))) for p in ps for i in range(5)}
    stems={tuple(sorted((v,w))) for p in ps for v in p for w in G[v] if w not in p}
    if cyc&stems:return []
    out=[]
    for d in range(0,ctx.nmax-n+1):
        N=n+d
        if N%2 or d<need or bool(d)!=bool(q) or not girth_budget(d,q):continue
        e=3*N//2;s2=ctx.m-e
        if len(cyc)<=s2<=e-len(stems):out.append(d)
    return out

def exact_complete(G,ctx):
    n=len(G);ctx.st['complete_graphs']+=1
    if n%2 or any(len(row)!=3 for row in G):return False
    A=[[3*int(i==j)-int(j in G[i]) for j in range(1,n)] for i in range(1,n)]
    K=invert(A);assert K is not None
    labels=[]
    for i in range(n):
        for j in sorted(G[i]):
            if i>=j:continue
            R=(K[i-1][i-1] if i else 0)+K[j-1][j-1]-(2*K[i-1][j-1] if i else 0)
            l=ctx.m*(F(2,3)-R)
            if l not in (1,2):return False
            labels.append((i,j,int(l)))
    if sum(l for _,_,l in labels)!=ctx.m:return False
    ctx.witness=labels
    return True

def new_masks(G,front,s,R,V,E0,M,rankV,rankM,dmax,ctx,pairinfo=None):
    """Enumerate all next-layer nonempty masks; recurse on exact compression."""
    q=len(front);need=max(0,rankM-(q-rankV))
    if not any(s):return exact_complete(G,ctx)
    active=[i for i in range(q) if s[i]]
    if any(M[i][i]<F(s[i],3) for i in active):return False
    K=invert(E0);assert K is not None
    U=mm(V,K);R0=add(R,sm(-1,mm(U,trans(V))))
    p,n,z=inertia(R0)
    if n or any(v<0 for row in R0 for v in row):ctx.st['next_response']+=1;return False
    need=max(need,p)
    if need>dmax or need>sum(s):return False
    dist=graphdist(G);cand=[];sing={}
    onp=set().union(*map(set,pentagons(G)))
    for k in (1,2,3):
        for ns in combinations(active,k):
            if any(dist[front[i]][front[j]]<=2 or
                   (dist[front[i]][front[j]]==3 and (front[i] in onp or front[j] in onp))
                   for i,j in combinations(ns,2)):continue
            a=3-sum(K[i][j] for i in ns for j in ns)
            if a<=0:continue
            v=[sum(row[i] for i in ns) for row in U]
            con=tuple(v[i]*v[j]/a for i,j in pair5)
            if k==1:sing[ns[0]]=con
            if any(i not in sing for i in ns):continue
            extra=tuple(con[t]-sum(sing[i][t] for i in ns) for t in range(15))
            assert all(x>=0 for x in extra)
            cand.append((ns,extra))
    if any(i not in sing for i in active):return False
    budget=tuple(R0[i][j]-sum(s[w]*sing[w][t] for w in active) for t,(i,j) in enumerate(pair5))
    if any(v<0 for v in budget):ctx.st['next_entry']+=1;return False
    # Exact integer direction capacities; float is never used in this search.
    ys=[]
    for i in range(q):
        ys.append(tuple(int(k==i) for k in range(q)))
    for i,j in combinations(range(q),2):
        for sg in (-1,1):ys.append(tuple(int(k==i)+sg*int(k==j) for k in range(q)))
    cap=[floor(60*quad(M,y)) for y in ys]
    if pairinfo:cap+=list(pairinfo['caps'])
    numcost=len(cap)
    if any(x<0 for x in cap):return False
    assert all(x<2**60 for x in cap)
    cs=[]
    for ns,extra in cand:
        c=[60//(6-len(ns))*sum(y[i] for i in ns)**2 for y in ys]
        if pairinfo:c+=list(pairinfo['costs'][ns])
        if any(a>b for a,b in zip(extra,budget)) or any(a>b for a,b in zip(c,cap)):continue
        cs.append((ns,extra,np.array(c,dtype=np.int64),
                   sum(1<<(q*i+j) for i,j in combinations(ns,2))))
    by=[[] for _ in range(q)]
    for k,(ns,*_) in enumerate(cs):by[ns[0]].append(k)
    if any(not any(i in ns for ns,*_ in cs) for i in active):return False
    # Lower bounds per remaining stub, with all other restrictions relaxed.
    low=[]
    for i in range(q):
        rows=[c//len(ns) for ns,_,c,_ in cs if i in ns]
        low.append(np.min(rows,axis=0) if rows else np.zeros(numcost,dtype=np.int64))
    cap=np.array(cap,dtype=np.int64)
    def rec(left,cap,eb,used,arr,prev):
        ctx.tick('mask_nodes')
        rem=sum(left)
        if len(arr)>dmax or len(arr)+ceil(F(rem,3))>dmax or len(arr)+rem<need:return False
        if np.any(sum((left[i]*low[i] for i in active),np.zeros(numcost,dtype=np.int64))>cap):return False
        if not rem:
            if len(arr)<need:return False
            nslist=[cs[k][0] for k in arr];L=[row[:] for row in M];U0=[row[:] for row in M]
            for ns in nslist:
                for i in ns:
                    for j in ns:
                        L[i][j]-=F(1,6-len(ns));U0[i][j]-=F(1,len(ns))
            if not psd(L):ctx.st['next_psd']+=1;return False
            if inertia(U0)[0]>q-rankV:ctx.st['next_upper_inertia']+=1;return False
            incidence=[[int(i in ns) for ns in nslist] for i in range(q)]
            if len(rowbasis(incidence))<max(0,rankM-(q-rankV)):ctx.st['next_rank']+=1;return False
            G2=[set(row) for row in G]+[set() for _ in nslist]
            for j,ns in enumerate(nslist):
                v=len(G)+j
                for i in ns:G2[v].add(front[i]);G2[front[i]].add(v)
            ps=pentagons(G2)
            if ps is None:ctx.st['next_pentagons']+=1;return False
            return search(G2,ctx)
        i=next(i for i,v in enumerate(left) if v)
        for k in by[i]:
            ns,extra,c,bits=cs[k]
            if prev>=0 and cs[prev][0][0]==i and k<prev:continue
            if used&bits or any(not left[j] for j in ns) or np.any(c>cap) or any(a>b for a,b in zip(extra,eb)):continue
            x=list(left)
            for j in ns:x[j]-=1
            if rec(tuple(x),cap-c,tuple(b-a for a,b in zip(extra,eb)),used|bits,arr+[k],k):return True
        return False
    return rec(tuple(s),cap,budget,0,[],-1)

def search(G,ctx):
    ctx.tick('layer_nodes')
    if len(G)>ctx.nmax:return False
    ps=pentagons(G)
    if ps is None:return False
    if all(len(x)==3 for x in G):return exact_complete(G,ctx)
    data0=compression(G,ctx.S)
    if data0 is None:ctx.st['response_rank']+=1;return False
    front,r,R,V,D0,H,rv=data0;q=len(front);dmax=ctx.nmax-len(G)
    if any(H[i][i]<0 for i in range(q)):ctx.st['diag']+=1;return False
    M0=[row[:] for row in H]
    for i in range(q):M0[i][i]-=r[i]
    if inertia(M0)[0]>q-rv:ctx.st['root_inertia']+=1;return False
    dist=graphdist(G);deg=[0]*q;forced=[];opts=[[] for _ in range(q)]
    for i,j in combinations(range(q),2):
        a,b=H[i][i],H[j][j];x=H[i][j]
        zero=x*x<=a*b
        one=dist[front[i]][front[j]]>=4 and (x-1)*(x-1)<=a*b
        if not zero and not one:ctx.st['pair']+=1;return False
        if not zero:forced.append((i,j));deg[i]+=1;deg[j]+=1
        elif one:opts[i].append(j)
    if any(a>b for a,b in zip(deg,r)):ctx.st['forced_degree']+=1;return False
    lo=[max(0,r[i]-floor(3*H[i][i])) for i in range(q)]
    def rec(i,deg,edges):
        ctx.tick('adj_nodes')
        if i==q:
            if any(deg[j]<lo[j] for j in range(q)):return False
            s=[r[j]-deg[j] for j in range(q)]
            if sum(s)>3*dmax:return False
            M=[row[:] for row in H];E0=[row[:] for row in D0]
            G2=[set(row) for row in G]
            for a,b in edges:
                M[a][b]-=1;M[b][a]-=1;E0[a][b]-=1;E0[b][a]-=1
                G2[front[a]].add(front[b]);G2[front[b]].add(front[a])
            # All short cycles must be checked after multiple new edges.
            for x in range(len(G2)):
                for y,z in combinations(G2[x],2):
                    if z in G2[y] or (G2[y]&G2[z])-{x}:ctx.st['short_cycle']+=1;return False
            ps2=pentagons(G2)
            if ps2 is None:return False
            p,n,z=inertia(M)
            if n or p<q-rv:ctx.st['adj_psd_rank']+=1;return False
            need=p-(q-rv)
            if need>min(dmax,sum(s),sum(x>0 for x in s)):ctx.st['adj_rank_budget']+=1;return False
            sat=[j for j in range(q) if s[j]==0]
            if inertia([[M[a][b] for b in sat] for a in sat])[0]>q-rv:ctx.st['sat_rank']+=1;return False
            T=[row[:] for row in M]
            for j in range(q):T[j][j]-=s[j]
            if inertia(T)[0]>q-rv:ctx.st['adj_upper_inertia']+=1;return False
            ds=possible_n(G2,s,need,ctx,ps2)
            if not ds:ctx.st['degree_girth_budget']+=1;return False
            ctx.st['adj_survive']+=1
            return new_masks(G2,front,s,R,V,E0,M,rv,p,max(ds),ctx)
        # All edges with smaller first endpoint are decided.
        avail=[j for j in opts[i] if deg[j]<r[j]]
        mn=max(0,lo[i]-deg[i]);mx=min(len(avail),r[i]-deg[i])
        if mn>mx:return False
        for k in range(mn,mx+1):
            for js in combinations(avail,k):
                d=deg[:];d[i]+=k
                for j in js:d[j]+=1
                if any(d[j]>r[j] for j in js):continue
                # Optimistic remaining capacities.
                possible=d[:]
                for a in range(i+1,q):
                    for b in opts[a]:
                        if d[a]<r[a] and d[b]<r[b]:
                            possible[a]+=1;possible[b]+=1
                if any(possible[j]<lo[j] for j in range(q)):continue
                if sum(max(0,r[j]-possible[j]) for j in range(q))>3*dmax:continue
                if rec(i+1,d,edges+[(i,j) for j in js]):return True
        return False
    return rec(0,deg,forced)

def run(rows,lo,hi,limit,output):
    total=Counter();unresolved=[];log=[]
    for idx,(m,g,c,reason) in enumerate(rows):
        if not lo<=m<=hi:continue
        ed=tuple((x,y) for x in range(10) for y in g[x] if x<y)
        if m==64 and ed in EARLY64:continue
        st=Counter();S,PP,VP=data((1,)*5,m)
        tag,cert,cuts=find_mask_relax(m,g,S)
        if tag in ('cert','entrywise'):st['mask_'+tag]+=1
        else:
            ms,stat=discrete(m,g,S,cuts,limit=500000)
            if ms is None:unresolved.append([m,ed,None,'initial cap']);st['initial_cap']+=1
            elif not ms:st['empty']+=1
            else:
                autos=list(automorphisms(g));ms=sorted({canonical(a,autos) for a in ms})
                st['orbits']+=len(ms)
                for ns in ms:
                    lp=make_full(m,g,ns,S,PP,VP)
                    if lp is None:st['local']+=1;continue
                    r=lp.solve()
                    if r.status==2 and lp.farkas():st['harmonic']+=1;continue
                    graph,ps=known_graph(g,ns)
                    ctx=Search(m,S,limit)
                    try:
                        found=search(graph,ctx)
                    except Cap:
                        st['recursive_cap']+=1
                        # Fall back to the exact predecessor covariance/integer gates.
                        lp,xp,ei=gram_system(m,g,ns,S,PP,VP)
                        if lp is None:st['gram_local']+=1;continue
                        r=lp.solve()
                        if r.status==2 and lp.farkas():st['gram']+=1;continue
                        ok,why=integer_gate(equalities(lp,len(xp)))
                        if ok:st['integer_'+why]+=1;continue
                        unresolved.append([m,ed,ns,'recursive cap',dict(ctx.st)])
                    else:
                        if found:unresolved.append([m,ed,ns,'WITNESS',ctx.witness]);st['witness']+=1
                        else:st['recursive_exact']+=1
                    st.update(ctx.st)
        total.update(st);log.append([idx,m,ed,dict(st)])
        print('W',idx,m,ed,dict(st),'unresolved',len(unresolved),flush=True)
        if output:
            with open(output,'w') as f:json.dump({'stats':dict(total),'rows':log,'unresolved':unresolved},f,separators=(',',':'))
    print('FINAL',lo,hi,dict(total),'graphs',len(log),'unresolved',len(unresolved),flush=True)
    for x in unresolved:print('RETAIN',x,flush=True)
    if lo==hi==64:assert len(log)==12
    return unresolved,total

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('rows');p.add_argument('lo',type=int);p.add_argument('hi',type=int)
    p.add_argument('--limit',type=int,default=20000);p.add_argument('--output')
    a=p.parse_args()
    run(json.load(open(a.rows)),a.lo,a.hi,a.limit,a.output)
