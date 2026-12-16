#!/usr/bin/env python3
"""Finite diagnostics for multi-root matching-kernel compression.

Exact integer orientation CSP, all first/last blocker patterns, direct vertex
-deletion comparator, and structural tests of the synthetic-grid proof.
"""
from collections import defaultdict
from itertools import combinations,product
import argparse,random
from partial_theta_matching_agent23 import INF,subsets,cover_cost,pair
from kernel_two_anchor_matching_agent23 import generate


def compression(w,e):
    n=len(w);rep={0,n-1};pi=list(range(n));syn={}
    def rec(a,b):
        if a>b:return
        z=min(w[a:b+1]);p=w.index(z,a,b+1);q=max(i for i in range(p,b+1) if w[i]==z)
        rep.update((p,q))
        if p<q:
            t=max(range(p,q),key=lambda j:e[j]);syn[p,q]=(e[t],t)
            for i in range(p,q+1):pi[i]=p if i<=t else q
        rec(a,p-1);rec(q+1,b)
    rec(1,n-2)
    assert pi==sorted(pi) and all(pi[u] in rep and w[pi[u]]<=w[u] for u in range(n))
    return sorted(rep),pi,syn


def cut_shores(g,k,reps):
    bags,b,paths,links,A,B,R=g;out={};W=[[len(E) for E in L] for L in links]
    for mask in range(1,1<<b,2):
        if mask==(1<<b)-1:continue
        idx=[z if (mask>>p[0]^mask>>p[-1])&1 else [-1] for z,p in zip(reps,paths)]
        for z in product(*idx):
            if sum(w[t] for w,t in zip(W,z) if t>=0)>=k:continue
            shore=mask
            for p,t in zip(paths,z):
                left=bool(mask>>p[0]&1);right=bool(mask>>p[-1]&1)
                chosen=p[1:-1] if left and right else []
                if left!=right:chosen=p[1:t+1] if left else p[t+1:-1]
                for u in chosen:shore|=1<<u
            out[mask,z]=shore
    return out


def comps(g,active,masks):
    """Idealized component supports, keyed by their kernel bag sets."""
    bags,b,paths,links,A,B,R=g
    unseen=set(range(b));out={}
    while unseen:
        u=next(iter(unseen));seen={u};todo=[u]
        while todo:
            u=todo.pop()
            for p,M in zip(paths,masks):
                if M:continue
                v=p[-1] if p[0]==u else p[0] if p[-1]==u else -1
                if v>=0 and v not in seen:seen.add(v);todo.append(v)
        unseen-=seen
        if not active&seen:continue
        key=sum(1<<u for u in seen);s=key
        for p,M in zip(paths,masks):
            if not M:
                if p[0] in seen:
                    for u in p[1:-1]:s|=1<<u
                continue
            if p[0] in seen:
                for u in p[1:M[0]+1]:s|=1<<u
            if p[-1] in seen:
                for u in p[M[-1]+1:-1]:s|=1<<u
        out[key]=s
    return out


def requirement(s,shores):
    a=b=0
    for i,T in enumerate(shores):
        if not s&~T:a|=1<<i
        elif not s&T:b|=1<<i
    return a,b


def decision(patterns):
    """Exact CSP: pick a consistent orientation requirement per pattern."""
    pats=[]
    for P in set(patterns):
        P=set(P)
        if not P:return False
        if (0,0) in P:continue
        P={x for x in P if not any(y!=x and y[0]&~x[0]==0 and y[1]&~x[1]==0 for y in P)}
        pats.append(tuple(sorted(P)))
    pats=sorted(set(pats),key=len)
    def solve(P,a,b):
        while True:
            nxt=[];aa=a;bb=b
            for p in P:
                z=[(x,y) for x,y in p if not (x&b or y&a)]
                if not z:return False
                if any(x&~a==0 and y&~b==0 for x,y in z):continue
                x,y=z[0]
                for u,v in z[1:]:x&=u;y&=v
                aa|=x;bb|=y;nxt.append(z)
            if aa&bb:return False
            if not nxt:return True
            if (aa,bb)==(a,b):break
            P=nxt;a,b=aa,bb
        p=min(nxt,key=len)
        return any(solve(nxt,a|x,b|y) for x,y in p)
    return solve(pats,0,0)


def masks_and_costs(c,e,reps,syn=None):
    out=[]
    if min(c)>0:out.append(((),0))
    for u in reps:out.append(((u,),c[u]))
    for p,q in combinations(reps,2):
        z=pair(c,e,p,q)
        if syn and (p,q) in syn:z=min(z,syn[p,q][0])
        out.append(((p,q),z))
    return out


def feasible(opts,budget):
    cur=[]
    def rec(i,d):
        if i==len(opts):yield tuple(cur);return
        for M,v in opts[i]:
            if v<=d:
                cur.append(M);yield from rec(i+1,d-v);cur.pop()
    return rec(0,budget)


def direct(g,k,shores):
    bags,b,paths,links,A,B,R=g;V=set(range(sum(map(len,bags))));G=[set() for _ in V];bagof={v:u for u,Bg in enumerate(bags) for v in Bg}
    for Bg in bags:
        for u,v in combinations(Bg,2):G[u].add(v);G[v].add(u)
    for L in links:
        for E in L:
            for u,v in E:G[u].add(v);G[v].add(u)
    out=set()
    for H in subsets(V,k-1):
        alive=V-H;unseen=set(R-H);req=set()
        while unseen:
            u=next(iter(unseen));seen={u};todo=[u]
            while todo:
                u=todo.pop()
                for v in G[u]&alive-seen:seen.add(v);todo.append(v)
            unseen-=seen
            s=sum(1<<u for u in {bagof[v] for v in seen});req.add(requirement(s,shores))
        out.add(tuple(sorted(req)))
    return decision(out),out


def compare(g,k,direct_test=False,proof_checks=True):
    bags,b,paths,links,A,B,R=g;K=set(v for u in range(b) for v in bags[u]);W=[[len(E) for E in L] for L in links];m=len(W)
    assert len(R)>=k and R<=K
    stat=defaultdict(int);stat['instances']=1
    ep=[{v for E in L for e in E for v in e if v in K} for L in links]
    inc=[[i for i,p in enumerate(paths) if u in (p[0],p[-1])] for u in range(b)]
    for u,I in enumerate(inc):
        if len(I)>=3:
            P=[ep[i]&set(bags[u]) for i in I];assert sum(map(len,P))==len(set().union(*P))
    P=R|set().union(*ep)
    base_e=[[cover_cost(L,[u,u+1],set(),K) for u in range(len(L)-1)] for L in links]
    reps,pi,syn=zip(*(compression(w,e) for w,e in zip(W,base_e)))
    Q=cut_shores(g,k,[range(len(w)) for w in W]);Qr=cut_shores(g,k,reps)
    qs=list(Q.values());qrs=list(Qr.values());qkeys=list(Q);qrkeys=list(Qr);qi={q:i for i,q in enumerate(qkeys)};qri={q:i for i,q in enumerate(qrkeys)}
    def image(q):return q[0],tuple(p[t] if t>=0 else -1 for p,t in zip(pi,q[1]))
    assert all(image(q) in Qr for q in Q)
    idx=[qri[image(q)] for q in qkeys];ridx=[qi[q] for q in qrkeys]
    F=set();G=set();cache={};rcache={}
    def req(s,small=False):
        C=rcache if small else cache
        if s not in C:C[s]=requirement(s,qrs if small else qs)
        return C[s]
    def mapped_masks(M):return tuple(tuple(sorted({p[t] for t in z})) for p,z in zip(pi,M))
    def restriction(r):return tuple(sum(1<<j for j,i in enumerate(ridx) if v>>i&1) for v in r)
    for D in subsets(P,k-1):
        budget=k-1-len(D);active={u for u in range(b) if (set(bags[u])&R)-D};assert active
        cs=[[cover_cost(L,[u],D,K) for u in range(len(L))] for L in links]
        es=[[cover_cost(L,[u,u+1],D,K) for u in range(len(L)-1)] for L in links]
        full=[masks_and_costs(c,e,range(len(c))) for c,e in zip(cs,es)]
        small=[masks_and_costs(c,e,r,s) for c,e,r,s in zip(cs,es,reps,syn)]
        smallcost=[dict(x) for x in small];fullcost=[dict(x) for x in full]
        for i in range(m):
            for M,v in full[i]:
                r=tuple(sorted({pi[i][t] for t in M}));assert smallcost[i][r]<=v
                stat['local_down_masks']+=1
        for M in feasible(full,budget):
            C=comps(g,active,M);F.add(tuple(sorted({req(s) for s in C.values()})));stat['full_patterns']+=1
            if proof_checks:
                MM=mapped_masks(M);CC=comps(g,active,MM);assert CC.keys()==C.keys()
                # Every requirement of original component appears on its image.
                for key,s in C.items():
                    a,z=req(s);aa,zz=req(CC[key],True)
                    assert all((aa>>j&1) for i,j in enumerate(idx) if a>>i&1)
                    assert all((zz>>j&1) for i,j in enumerate(idx) if z>>i&1)
                    stat['down_trace_checks']+=1
        for M in feasible(small,budget):
            C=comps(g,active,M);G.add(tuple(sorted({req(s,True) for s in C.values()})));stat['virtual_patterns']+=1
            sy=[i for i,z in enumerate(M) if smallcost[i][z]<fullcost[i][z]]
            if not sy or not proof_checks:continue
            stat['synthetic_patterns']+=1;stat['multisynthetic_patterns']+=int(len(sy)>1)
            # Grid of actual single blockers in each strict synthetic interval.
            grid={};ranges=[range(M[i][0],M[i][-1]+1) for i in sy]
            invariant={key for key in C if all(not(key>>paths[i][0]&1 or key>>paths[i][-1]&1) for i in sy)}
            for z in product(*ranges):
                U=list(M)
                for i,t in zip(sy,z):U[i]=(t,);assert fullcost[i][U[i]]<=smallcost[i][M[i]]
                V=comps(g,active,U);assert V.keys()==C.keys();grid[z]=V
                stat['grid_vertices']+=1
                for a,d in combinations(V,2):
                    ar,an=req(V[a]);dr,dn=req(V[d])
                    if not (ar&dn or an&dr):
                        assert a in invariant or d in invariant,(g,k,D,M,z,a,d,V)
                        stat['nonseparable_invariant_pairs']+=1
                    else:stat['separable_pairs']+=1
                for a in invariant:assert req(C[a],True)==restriction(req(V[a]))
            for z,V in grid.items():
                for j,i in enumerate(sy):
                    if z[j]>=M[i][-1]:continue
                    zz=list(z);zz[j]+=1;ZZ=grid[tuple(zz)];U=list(M)
                    for ii,t in zip(sy,z):U[ii]=(t,)
                    U[i]=(z[j],z[j]+1);assert fullcost[i][U[i]]<=smallcost[i][M[i]]
                    T=comps(g,active,U)
                    assert all(T[a]&~V[a]==0 and T[a]&~ZZ[a]==0 for a in T)
                    stat['grid_edges']+=1
            # A fixed eligible label at all grid vertices transfers to the virtual trace.
            for a,s in C.items():
                corner=tuple(M[i][0] if a>>paths[i][0]&1 else M[i][-1] if a>>paths[i][-1]&1 else M[i][0] for i in sy)
                assert req(s,True)==restriction(req(grid[corner][a]))
                stat['corner_checks']+=1
    f=decision(F);z=decision(G);assert f==z,(g,k,len(F),len(G))
    stat['YES']=int(f);stat['NO']=int(not f);stat['full_cuts']=len(Q);stat['retained_cuts']=len(Qr)
    stat['strict_compression']=int(len(Qr)<len(Q));stat['root_bags']=b
    if direct_test:
        d,_=direct(g,k,qs);assert d==f;stat['direct']=1
    return stat


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=2301544);ap.add_argument('--cases',type=int,default=80);args=ap.parse_args();rng=random.Random(args.seed);total=defaultdict(int)
    fixtures=[(6,[(0,2,[3]),(2,1,[3]),(0,1,[1]*6),(0,1,[1])],{2},True),
              (5,[(0,2,[3]),(2,1,[3]),(0,1,[1]*6)],{2},True),
              (5,[(0,1,[1,2,2,2,2,1]),(1,2,[1]*6),(2,0,[1])],set(),True),
              (5,[(0,1,[1]*6),(1,2,[1]*6),(2,0,[1]*3)],{0,1,2},True),
              (4,[(0,1,[1]*5),(0,2,[1,2,1]),(2,1,[1,2,1])],{2},True),
              (5,[(0,1,[1,1,3,1,1]),(1,2,[1]*5),(2,0,[1]*5)],set(),True)]
    for k,K,shared,nested in fixtures:
        g=generate(rng,k,K,0,1,shared,nested=nested);g=(*g[:-1],set(v for B in g[0][:g[1]] for v in B))
        # For the heavy shared-junction fixture retain a nonport root in C.
        if K[0][2]==[3] and K[1][2]==[3]:
            bags,b,paths,links,A,B,R=g;v=sum(map(len,bags));bags[2].append(v);R.add(v)
        s=compare(g,k,False)
        for a,v in s.items():total[a]+=v
        print('fixture',len(K),k,s['YES'],s['synthetic_patterns'],s['nonseparable_invariant_pairs'],flush=True)
    for j in range(args.cases):
        k=rng.choice([3,4,5]);mode=j%4
        if mode==0:E=[(0,2),(2,1),(0,1)];shared={2}
        elif mode==1:E=[(0,2),(2,1),(0,3),(3,1),(0,1)];shared={2,3}
        elif mode==2:E=[(0,1),(1,2),(2,3),(3,0)];shared={0,1,2,3}
        else:E=[(0,1),(1,2),(2,0)];shared=set()
        K=[(u,v,[rng.randint(1,min(2,k-1)) for _ in range(rng.randint(1,4))]) for u,v in E]
        g=generate(rng,k,K,0,1,shared,nested=bool(j%2));R=set(v for B in g[0][:g[1]] for v in B)
        if j%3==0:R=set(rng.sample(sorted(R),rng.randint(k,len(R))))
        g=(*g[:-1],R);d=sum(map(len,g[0]))<=18 and k<=4
        s=compare(g,k,d)
        for a,v in s.items():total[a]+=v
        if (j+1)%10==0:print('completed',j+1,flush=True)
    print('seed',args.seed,'cases',args.cases)
    for a in sorted(total):print(a,total[a])
    print('PASS')

if __name__=='__main__':main()
