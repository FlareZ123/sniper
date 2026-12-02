"""Diagnostics for the improved two-occupied-lane base of the cell recurrence.
Imports the chronological-lane generator and components helper from the
five- and four-seed diagnostics. Uses exact integer interval comparisons.
"""
import argparse
import random
from collections import Counter
from psd_five_seed_linear_agent13 import instance
from psd_four_seed_linear_agent13 import components


def check_instance(data,k,counts,rng):
    lanes,label,index,birth,end,adj,_=data
    if len(label)<k: return
    p=len(lanes); seeds=set(rng.sample(sorted(label),k))
    # Frequently select endpoint blocks so successful schedules have many cells.
    if p<=k and rng.random()<.5:
        orient=[L if rng.randrange(2) else L[::-1] for L in lanes]
        seeds={L[0] for L in orient}
        seeds.update(rng.sample(sorted(set(label)-seeds),k-len(seeds)))
    T=max(end.values()); nodes=[]
    def visit(C,P,depth):
        i=len(nodes); nodes.append(None); chosen={}
        assert set().union(*(adj[v]-C for v in C))<=P
        for u in sorted(P):
            N=adj[u]&C
            if len(N)==1:
                v=next(iter(N))
                if v not in chosen or label[u]!=label[v]: chosen[v]=u
        chosen=sorted((v,u) for v,u in chosen.items())
        Q=(P-{u for v,u in chosen})|{v for v,u in chosen}
        children=[]; ok=bool(chosen)
        if chosen:
            for D in components(adj,C-{v for v,u in chosen}):
                j,success=visit(D,frozenset(Q),depth+1); children.append(j); ok &=success
        nodes[i]=(C,P,depth,chosen,children)
        return i,ok
    roots=[]; success=True
    for C in components(adj,set(label)-seeds):
        i,ok=visit(C,frozenset(seeds),1); roots.append(i); success &=ok
    counts['graphs']+=1; counts['successful_graphs']+=int(success)
    t=max((n[2] for n in nodes),default=0)
    endpoints={L[0] for L in lanes}|{L[-1] for L in lanes}
    M=[i for i in roots if not (nodes[i][0]&endpoints)]
    for i,(C,P,d,chosen,ch) in enumerate(nodes):
        if C&endpoints: M.extend(j for j in ch if not nodes[j][0]&endpoints)
    counts['local_roots']+=len(M)
    Ck=4+(k+4)*(1<<(2*k+10))
    A=[[0]*(k+p+1) for _ in range(t+1)]
    for r in range(1,t+1):
        A[r][1]=A[r][2]=Ck*r
        for w in range(3,k+p+1): A[r][w]=Ck+A[r-1][w]+2*sum(A[r-1][1:w])
        assert A[r][1:]==sorted(A[r][1:])
    def fcount(R,L):
        return sum(v in R and (index[v]==0 or lanes[i][index[v]-1] not in R) for i in L for v in lanes[i])
    def interior(v,R):
        i=label[v]; j=index[v]; L=lanes[i]
        return 0<j<len(L)-1 and L[j-1] in R and L[j+1] in R
    def meet(v,J): return birth[v]<J[1] and end[v]>J[0]
    def cover(v,J): return birth[v]<=J[0] and end[v]>=J[1]
    def descendants(i):
        out=[i]
        for j in nodes[i][4]: out.extend(descendants(j))
        return out
    def base(i,P,J,L,S):
        C=nodes[i][0]; Q={v for a in S.values() for v in (a[0],a[-1])}
        U=set().union(*(set(a) for a in S.values()))-Q
        white=set(U); blue=set(P)|Q; H=white|blue; K=len(blue)
        assert K<=k+4 and not U&endpoints
        assert all(adj[v]<=H for v in U)
        def stats(R):
            B=set().union(*(adj[v]&blue for v in R)); F=fcount(R,L)
            b=len(B); x=sum(label[u] not in L for u in B); W=len({label[v] for v in R})
            assert b<=K and F+W<=b and x<=b-2*W
            return F,b+x
        def weight(st): F,z=st; return F*((1<<(z+1))-1)
        budget=sum(weight(stats(R)) for R in components(adj,white))
        assert budget<=2*((1<<(2*K+1))-1)
        ds=sorted(descendants(i),key=lambda j:nodes[j][2]); events=0
        for j in ds:
            R0,_,depth,chosen,_=nodes[j]
            for v,u in chosen:
                if v not in U: continue
                assert u in blue and v in white
                R=next(R for R in components(adj,white) if v in R)
                assert R<=R0 and adj[u]&R=={v}
                st=stats(R); event=interior(v,R)
                white.remove(v); blue.add(v)
                ch=[stats(D) for D in components(adj,R-{v})]
                assert all(z<=st[1]-event for F,z in ch)
                assert sum(F for F,z in ch)<=st[0]+event
                assert weight(st)-sum(weight(s) for s in ch)>=event
                events+=event
                counts['restricted_targets']+=1
        assert events<=budget
        if success: assert not white
        counts['restricted_interior_events']+=events
        counts['base_cells']+=1; counts[f'base_w{len(L)}']+=1
        counts['max_base_cell_vertices']=max(counts['max_base_cell_vertices'],len(U|Q))
    def traverse(i,P,E):
        C,_,depth,chosen,ch=nodes[i]; r=t-depth+1
        points=sorted({0,T}|{z for v in E for z in (birth[v],end[v])})
        for J in zip(points,points[1:]):
            S={i:[v for v in lanes[i] if meet(v,J)] for i in {label[v] for v in C if meet(v,J)}}
            if not S: continue
            assert all(set(a)<=C for a in S.values())
            L=set(S); w=len(L); q=sum(cover(v,J) for v in P)
            counts['occupied_cells']+=1
            if w<=2: base(i,P,J,L,S)
            if success:
                assert all(len(a)<=(1<<(q+w-1))*A[r][w] for a in S.values())
            internal=[(v,u) for v,u in chosen if J[0]<birth[v]<end[v]<J[1]]
            h=len(internal); assert h<=q and all(cover(u,J) for v,u in internal)
            Q=(P-{u for v,u in chosen})|{v for v,u in chosen}
            pts=sorted(set(J)|{z for v,u in chosen for z in (birth[v],end[v]) if J[0]<z<J[1]})
            if w>=3:
                def f(a): return A[r-1][w-a] if 0<=a<w else 0
                total=0
                for JJ in zip(pts,pts[1:]):
                    a=sum(cover(v,JJ) for v,u in chosen); total+=f(a)
                    q2=sum(cover(v,JJ) for v in Q); assert q2<=q-h+a
                    ws=[len({label[v] for v in nodes[j][0] if meet(v,JJ)}) for j in ch]
                    if chosen: assert sum(ws)==w-a
                E0=f(0)+2*sum(f(a) for a in range(1,w))
                assert total<=E0+h*(f(0)+f(1))<=(1<<h)*E0
                counts['recurrence_cells']+=1
        Q=(P-{u for v,u in chosen})|{v for v,u in chosen}
        EE=E|{v for v,u in chosen}
        for j in ch: traverse(j,frozenset(Q),frozenset(EE))
    for i in M:
        C=nodes[i][0]; B=frozenset(set().union(*(adj[v]-C for v in C)))
        traverse(i,B,B)


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=2000); ap.add_argument('--seed',type=int,default=180916); args=ap.parse_args()
    rng=random.Random(args.seed); counts=Counter()
    for p in (3,4,5,6,8,10):
        for _ in range(args.trials):
            d=instance(rng,p); k=rng.randint(4,min(10,len(d[1])))
            check_instance(d,k,counts,rng)
    print('PASS',dict(counts))

if __name__=='__main__': main()
