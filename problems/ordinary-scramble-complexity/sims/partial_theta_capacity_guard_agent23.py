#!/usr/bin/env python3
"""Capacity-witness compression for two-anchor clique-bag theta instances.

Uses the exact local cover and vertex-deletion oracle in the first companion.
All decisions and guard tests are integer exact; no external dependencies.
"""
from collections import defaultdict
from itertools import product
import argparse
import random
from partial_theta_matching_agent23 import (
    INF, subsets, costs, reachable, direct_constraints, generate as disjoint_generate,
)


def generate(rng,h,r,W,mode,root_subset=False):
    """W describes *support* widths; parallel mode doubles capacities.

    Shared anchor ports are deliberate, with extra nonport roots if needed.
    Interior mode 0: nested matching; 1: doubled nested matching;
    2: left-centered simple stars; 3: arbitrary overlapping matchings.
    All branches have at least two links, end capacities at branch minima.
    """
    na=max(max(w[0] for w in W),rng.randint(min(h-1,(h+1)//2),h-1))
    nb=max(max(w[-1] for w in W),rng.randint(max(1,h-na),h-1))
    assert na<h and nb<h
    bags=[list(range(na)),list(range(na,na+nb))]
    nv=na+nb; paths=[];links=[]
    shared=rng.choice([True,False])
    for w in W:
        path=[0]
        for a,b in zip(w,w[1:]):
            size=max(a,b) if mode in (0,1,2) else rng.randint(max(a,b),a+b)
            path.append(len(bags)); bags.append(list(range(nv,nv+size)));nv+=size
        path.append(1)
        branch=[]
        for i,d in enumerate(w):
            left=bags[path[i]];right=bags[path[i+1]]
            if mode==2:
                edges=[(left[0],v) for v in right[:d]]
            else:
                a=left[:d] if mode!=3 or i==0 else rng.sample(left,d)
                b=right[:d] if mode!=3 or i==len(w)-1 else rng.sample(right,d)
                if not shared and i==0:a=rng.sample(left,d)
                if not shared and i==len(w)-1:b=rng.sample(right,d)
                rng.shuffle(a);rng.shuffle(b);edges=list(zip(a,b))
                if mode==1:edges=edges*2
            branch.append(edges)
        paths.append(path);links.append(branch)
    R=set(bags[0]+bags[1]);
    if root_subset:R=set(rng.sample(sorted(R),rng.randint(h,len(R))))
    return bags,paths,links,R


def minimum_promise(w,c):
    # Exact simultaneous-minimum test on every interval.
    for a in range(len(w)):
        mw=mc=INF; aligned=False
        for b in range(a,len(w)):
            if w[b]<mw or c[b]<mc:
                mw=min(mw,w[b]);mc=min(mc,c[b]);aligned=False
            if (w[b],c[b])==(mw,mc):aligned=True
            if not aligned:return False
    return True


def compress(w,records):
    n=len(w);rep={0,n-1};pi=list(range(n));reverse={}
    if not all(minimum_promise(w,t[0]) for t in records):return None
    if n<=2:return sorted(rep),pi,reverse
    c,e,*_=records[0]
    assert all(t[0][1:-1]==c[1:-1] and t[1][1:-1]==e[1:-1] for t in records)
    def key(u):
        return tuple(v for _,_,l,z,_ in records for v in (l[u],l[u+1],z[u],z[u+1]))
    def rec(a,b):
        if a>b:return True
        mw=min(w[a:b+1]);mc=min(c[a:b+1]);pp=[u for u in range(a,b+1) if w[u]==mw and c[u]==mc]
        if not pp:return False
        p,q=pp[0],pp[-1];rep.update((p,q))
        if p<q:
            E=max(e[p:q]);H=max(w[p:q+1]);tt=[u for u in range(p,q) if e[u]==E and max(w[u:u+2])==H]
            if not tt:return False
            t=tt[0];reverse[q,p]=t
            for u in range(p,q+1):pi[u]=p if u<=t else q
        return rec(a,p-1) and rec(q+1,b)
    a=1
    for b in range(2,n):
        if b==n-1 or key(b)!=key(a):
            if not rec(a,b-1):return None
            a=b
    assert pi==sorted(pi)
    assert all(pi[u] in rep and w[pi[u]]<=w[u] and c[pi[u]]<=c[u] for u in range(n))
    return sorted(rep),pi,reverse


def preimages(w,C,pi,budget,r):
    # Table of minimum local costs indexed by rep-pair and two original
    # capacities. Keep original pair as an explicit path-certificate witness.
    d=defaultdict(dict)
    for x in range(len(w)):
        for y in range(len(w)):
            v=C[x][y]
            if v>budget:continue
            cell=d[pi[x],pi[y]];key=(w[x],w[y])
            if key not in cell or v<cell[key][0]:cell[key]=(v,x,y)
    return d


def witness(tables,a,b,budget,r):
    # DP with two capacity sums and minimum total residual deletion cost.
    dp={(0,0):(0,[])}
    for i,tab in enumerate(tables):
        nxt={}
        for (u,v),(z,old) in dp.items():
            for (p,q),(c,x,y) in tab.get((a[i],b[i]),{}).items():
                if u+p>=r or v+q>=r or z+c>budget:continue
                key=(u+p,v+q);cost=z+c
                if key not in nxt or cost<nxt[key][0]:nxt[key]=(cost,old+[(c,x,y)])
        dp=nxt
        if not dp:return None
    return min(dp.values(),key=lambda x:x[0])[1]


def compare(g,h,r,direct=False):
    bags,paths,links,R=g; A=set(bags[0]);B=set(bags[1]);anchors=A|B
    W=[[len(e) for e in branch] for branch in links]
    assert len(R)>=h and len(R&A)<h and len(R&B)<h and sum(map(min,W))<r
    ports=[{v for edge in branch for pair in edge for v in pair if v in anchors} for branch in links]
    P=R|set().union(*ports)
    tags=[]
    for D in subsets(P,h-1):
        active=bool(R&A-D),bool(R&B-D)
        assert any(active)
        tags.append((D,active,h-1-len(D),[costs(branch,D,anchors,check=True) for branch in links]))
    comp=[compress(w,[t[3][i] for t in tags]) for i,w in enumerate(W)]
    if any(x is None for x in comp):return None
    reps,pi,rev=zip(*comp)
    Q=[z for z in product(*(range(len(w)) for w in W)) if sum(w[u] for w,u in zip(W,z))<r]
    qset=set(Q)
    Qr=[z for z in product(*reps) if z in qset];qrset=set(Qr)
    def image(z):return tuple(p[u] for p,u in zip(pi,z))
    assert all(image(z) in qrset for z in Q)
    stat=defaultdict(int);stat['instances']=1
    stat['partial_grid']=int(sum(map(max,W))>=r)
    stat['shared_anchor']=int(sum(map(len,ports))>len(set().union(*ports)))
    stat['asymmetric']=int(h!=r)
    stat['nonmatching']=int(any(len({v for e in E for v in e})!=2*len(E) for branch in links for E in branch))
    stat['full_states']=len(Q);stat['compressed_states']=len(Qr)
    stat['strict_compression']=int(len(Qr)<len(Q))
    F={a:{b for b in Q if all(x<=y for x,y in zip(a,b))} for a in Q};pF=set();nF=set()
    G={a:{b for b in Qr if all(x<=y for x,y in zip(a,b))} for a in Qr};pG=set();nG=set()
    naive={a:set(b) for a,b in G.items()}
    for D,active,budget,rec in tags:
        # Check unit transfer and the local lifting dichotomy independently.
        for i,(c,e,l,z,C) in enumerate(rec):
            w=W[i];m=pi[i];rv=rev[i]
            for x in range(len(w)):
                assert l[x+1]==l[m[x]+1] and z[x]==z[m[x]]
                for y in range(len(w)):
                    a,b=m[x],m[y];v=C[x][y]
                    if C[a][b]>v:
                        assert (a,b) in rv and (x,y)==(rv[a,b]+1,rv[a,b])
                        assert max(w[b:a+1])==max(w[x],w[y])
                    stat['local_pairs']+=1
        if active==(True,False):
            pF.update(z for z in Q if sum(t[2][u+1] for t,u in zip(rec,z))<=budget)
            pG.update(z for z in Qr if sum(t[2][u+1] for t,u in zip(rec,z))<=budget)
        elif active==(False,True):
            nF.update(z for z in Q if sum(t[3][u] for t,u in zip(rec,z))<=budget)
            nG.update(z for z in Qr if sum(t[3][u] for t,u in zip(rec,z))<=budget)
        else:
            # Independently enumerate the original tagged arcs and their images.
            quotient=set()
            for x in Q:
                for y in Q:
                    if sum(t[4][a][b] for t,a,b in zip(rec,x,y))<=budget:
                        F[x].add(y);quotient.add((image(x),image(y)))
            tables=[preimages(w,t[4],m,budget,r) for w,t,m in zip(W,rec,pi)]
            for a in Qr:
                for b in Qr:
                    # Naive synthetic guard drops the original capacity witnesses.
                    c_naive=[t[4][rv[u,v]+1][rv[u,v]] if (u,v) in rv else t[4][u][v]
                             for t,rv,u,v in zip(rec,rev,a,b)]
                    if sum(c_naive)<=budget:naive[a].add(b)
                    wit=witness(tables,a,b,budget,r)
                    assert (wit is not None)==((a,b) in quotient)
                    if wit is None and sum(c_naive)<=budget:stat['naive_extra_tagged_arcs']+=1
                    stat['quotient_tests']+=1
                    if wit is None:continue
                    G[a].add(b)
                    if sum(t[4][u][v] for t,u,v in zip(rec,a,b))<=budget:continue
                    cvec=[u[0] for u in wit]
                    x=[u[1] for u in wit];y=[u[2] for u in wit]
                    assert tuple(x) in qset and tuple(y) in qset
                    synthetic=[i for i,t in enumerate(rec) if t[4][a[i]][b[i]]>cvec[i]]
                    assert synthetic
                    cur=list(a)
                    for i,(c,e,l,z,C) in enumerate(rec):
                        if i in synthetic:
                            t=rev[i][a[i],b[i]]
                            assert (x[i],y[i])==(t+1,t)
                            assert max(W[i][b[i]:a[i]+1])==max(W[i][x[i]],W[i][y[i]])
                            assert all(C[u+1][u]<=cvec[i] for u in range(b[i],a[i]))
                        else:
                            opts=[u for u in range(len(c)) if W[i][u]<=min(W[i][a[i]],W[i][b[i]]) and
                                  max(C[a[i]][u],C[u][u],C[u][b[i]])<=cvec[i]]
                            assert opts,(W[i],a[i],b[i],cvec[i],c)
                            cur[i]=opts[0]
                    def step(v,z):
                        assert tuple(v) in qset and tuple(z) in qset
                        assert sum(t[4][p][q] for t,p,q in zip(rec,v,z))<=budget
                        stat['restriction_steps']+=1
                    step(a,cur)
                    for i in synthetic:
                        while cur[i]>b[i]:
                            nxt=cur.copy();nxt[i]-=1;step(cur,nxt);cur=nxt
                    step(cur,b);stat['synthetic_arcs']+=1
    assert pG=={image(z) for z in pF} and nG=={image(z) for z in nF}
    f=reachable(Q,pF,nF,F);q=reachable(Qr,pG,nG,G)
    assert f==q
    stat['YES']=int(f);stat['NO']=int(not f)
    nv=reachable(Qr,pG,nG,naive)
    stat['naive_disagreement']=int(nv!=f)
    stat['naive_extra_arcs']=sum(len(naive[a]-G[a]) for a in Qr)
    if direct:
        assert (pF,nF,F)==direct_constraints(g,h,Q)
        stat['direct']=1
    return stat


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=2301542);ap.add_argument('--cases',type=int,default=100);args=ap.parse_args()
    rng=random.Random(args.seed);total=defaultdict(int)
    fixtures=[(6,5,[[1,2,1,3,1],[1,1,3,1,1]],0),
              (7,6,[[1,1,3,1,1],[1,3,2,1,1]],0),
              (7,6,[[1,1,2,1,1],[1,2,1,2,1]],1),
              (7,6,[[1,2,1,4,1,1],[1,3,1,3,1]],2),
              (7,5,[[1,1,2,1,1],[1,2,1,2,1],[1,1,2,1,1]],0),
              (6,5,[[1,1,3,1,1],[1,2,1,3,1]],2),
              (8,7,[[2,2,3,2,2]]*3,0),
              (5,5,[[2,2,2,2,2]]*2,0)]
    for h,r,W,mode in fixtures:
        g=generate(rng,h,r,W,mode);s=compare(g,h,r)
        assert s is not None,(h,r,W,mode)
        for k,v in s.items():total[k]+=v
    for k,W in [(5,[[1,2,1],[3,3,3]]),(5,[[2,2,3,2,2],[2]*5]),
                (4,[[1,1,2,1,1],[2,2,2]]),(6,[[2,2,3,2,2],[3,3,3]])]:
        g=disjoint_generate(rng,k,W,True);t=compare(g,k,k)
        assert t is not None
        for key,v in t.items():total[key]+=v
    for j in range(args.cases):
        r=rng.randint(3,5);h=r+rng.randint(0,1);mode=j%4
        scale=2 if mode==1 else 1
        lim=(r-1)//scale
        if lim<1:continue
        s=rng.randint(1,min(3,lim));W=[]
        for i in range(s):
            m=rng.randint(1,max(1,min(lim,(r-1)//(s*scale))))
            n=rng.randint(2,7)
            W.append([m]+[rng.randint(m,lim) for _ in range(n-2)]+[m])
        if j%5==0 and mode==0 and h==r:
            g=disjoint_generate(rng,h,W,True,roots_all=True)
        else:
            g=generate(rng,h,r,W,mode,root_subset=True)
        direct=sum(map(len,g[0]))<=15 and h<=5
        t=compare(g,h,r,direct=direct)
        if t is None:total['promise_rejections']+=1;continue
        for k,v in t.items():total[k]+=v
    print('seed',args.seed,'requested random',args.cases)
    for k in sorted(total):print(k,total[k])
    print('PASS')

if __name__=='__main__':main()
