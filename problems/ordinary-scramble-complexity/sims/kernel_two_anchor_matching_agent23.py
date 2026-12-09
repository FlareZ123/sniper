#!/usr/bin/env python3
"""Two-anchor matching kernel compression, with mixed cut-type hub paths.

Exact tagged implication oracle, independent vertex deletion comparison,
and explicit original restriction path for every strict synthetic arc.
"""
from collections import defaultdict,deque
from itertools import combinations,product
import argparse,random
from partial_theta_matching_agent23 import INF,subsets,costs,pair,compress,reachable


def generate(rng,k,K,A,B,shared,nested=False):
    """K is list (kernel endpoint, endpoint, list of widths)."""
    b=1+max(max(u,v) for u,v,w in K)
    incidence=[[] for _ in range(b)]
    for i,(u,v,w) in enumerate(K):
        incidence[u].append((i,0,w[0]));incidence[v].append((i,1,w[-1]))
    bags=[];nv=0;ports={}
    for u in range(b):
        inc=incidence[u];n=(max if u in shared else sum)(w for i,z,w in inc)
        if u in (A,B):n=max(n,rng.randint((k+1)//2,k-1))
        bags.append(list(range(nv,nv+n)));nv+=n
        off=0
        for i,z,w in inc:
            ports[i,z]=bags[u][:w] if u in shared else bags[u][off:off+w]
            off+=w
    paths=[];links=[]
    for i,(u,v,w) in enumerate(K):
        p=[u];L=len(w)
        for a,z in zip(w,w[1:]):
            n=max(a,z) if nested else rng.randint(max(a,z),a+z);p.append(len(bags));bags.append(list(range(nv,nv+n)));nv+=n
        p.append(v);E=[]
        for j,c in enumerate(w):
            x=list(ports[i,0]) if j==0 else (bags[p[j]][:c] if nested else rng.sample(bags[p[j]],c))
            y=list(ports[i,1]) if j==L-1 else (bags[p[j+1]][:c] if nested else rng.sample(bags[p[j+1]],c))
            rng.shuffle(x);rng.shuffle(y);E.append(list(zip(x,y)))
        paths.append(p);links.append(E)
    rA=set(rng.sample(bags[A],min(k-1,len(bags[A]))))
    rB=set(rng.sample(bags[B],min(k-1,len(bags[B]))))
    assert len(rA)+len(rB)>=k
    return bags,b,paths,links,A,B,rA|rB


def all_cuts(g,k,reps):
    bags,b,paths,links,A,B,R=g;out={};W=[[len(x) for x in L] for L in links]
    for mask in range(1<<b):
        if not (mask>>A&1) or mask>>B&1:continue
        idx=[z if (mask>>p[0]^mask>>p[-1])&1 else [-1] for z,p in zip(reps,paths)]
        for z in product(*idx):
            if sum(w[t] for w,t in zip(W,z) if t>=0)>=k:continue
            shore={v for u in range(b) if mask>>u&1 for v in bags[u]}
            for p,t in zip(paths,z):
                left=bool(mask>>p[0]&1);right=bool(mask>>p[-1]&1)
                chosen=p[1:-1] if left and right else []
                if left!=right:chosen=p[1:t+1] if left else p[t+1:-1]
                for u in chosen:shore.update(bags[u])
            out[(mask,z)]=frozenset(shore)
    return out


def reached(g,F,root):
    _,b,paths,_,_,_,_=g;seen={root};todo=[root]
    while todo:
        u=todo.pop()
        for i,p in enumerate(paths):
            if not F>>i&1:continue
            v=p[-1] if p[0]==u else p[0] if p[-1]==u else -1
            if v>=0 and v not in seen:seen.add(v);todo.append(v)
    return sum(1<<u for u in seen)


def hub(g,k,F,AC,BC):
    bags,b,paths,links,A,B,R=g
    for mask in range(1<<b):
        if mask&AC!=AC or mask&BC:continue
        split=[i for i,p in enumerate(paths) if (mask>>p[0]^mask>>p[-1])&1]
        if any(F>>i&1 for i in split):continue
        if sum(max(map(len,links[i])) for i in split)<k:return mask,'full'
        used=set();ok=True
        for i in split:
            p=paths[i];ps=set(bags[p[0]])|set(bags[p[-1]])
            pv={v for E in links[i] for e in E for v in e if v in ps}
            if used&pv:ok=False;break
            used|=pv
        if ok:return mask,'charge'
    return None


def constraints(g,cut,comp,side):
    """For a component to be contained in side, required break bounds.

    Return None if any reached kernel is on wrong side. Each coordinate
    is (direction, position) where -1 means break <=t, +1 break >=t.
    """
    _,_,paths,_,_,_,_=g;mask,z=cut
    if (comp&mask!=comp if side else bool(comp&mask)):return None
    out=[]
    for p,t in zip(paths,z):
        if t<0:out.append(None);continue
        l=bool(comp>>p[0]&1);r=bool(comp>>p[-1]&1)
        assert not(l and r)
        out.append((-1,t) if l else (1,t) if r else None)
    return out


def local(t,blocked,a,b,rv=None,choose=False):
    """Minimum cover for 0,1 or 2 bounds, and optional real break witness."""
    c,e,L,U,C=t;n=len(c)
    if not blocked:
        assert a is None and b is None
        return (0,None) if choose else 0
    if a is None and b is None:
        j=min(range(n),key=lambda j:c[j]);return (c[j],j) if choose else c[j]
    if a is None or b is None:
        d,z=(a or b);r=range(z+1) if d==-1 else range(z,n)
        j=min(r,key=lambda j:c[j]);return (c[j],j) if choose else c[j]
    assert a[0]!=b[0]
    x,y=(a[1],b[1]) if a[0]==1 else (b[1],a[1]) # right bound, left bound
    if not choose:return C[rv[x,y]+1][rv[x,y]] if rv and (x,y) in rv else C[x][y]
    p,q=min(((p,q) for p in range(y+1) for q in range(x,n)),key=lambda pq:pair(c,e,*pq))
    assert pair(c,e,p,q)==C[x][y]
    return C[x][y],p


def direct(g,k,Q):
    bags,b,paths,links,A,B,R=g;V=set(range(sum(map(len,bags))));G=[set() for _ in V]
    for bag in bags:
        for u,v in combinations(bag,2):G[u].add(v);G[v].add(u)
    for L in links:
        for E in L:
            for u,v in E:G[u].add(v);G[v].add(u)
    pos=set();neg=set();adj={a:{b for b in Q if Q[a]<=Q[b]} for a in Q};ra=R&set(bags[A]);rb=R&set(bags[B]);AB=set(bags[A]);BB=set(bags[B])
    for H in subsets(V,k-1):
        alive=V-H
        def comp(S):
            seen=set(S-H);todo=list(seen)
            while todo:
                u=todo.pop()
                for v in G[u]&alive-seen:seen.add(v);todo.append(v)
            return seen
        ac=comp(ra);bc=comp(rb)
        if ac&BB or bc&AB:continue
        af=[q for q in Q if ac and ac<=Q[q]]
        bf=[q for q in Q if bc and not bc&Q[q]]
        if ac and bc:
            for q in bf:adj[q].update(af)
        elif ac:pos.update(af)
        else:neg.update(bf)
    return pos,neg,adj


def compare(g,k,direct_test=False):
    bags,b,paths,links,A,B,R=g;K=set(v for u in range(b) for v in bags[u]);W=[[len(x) for x in L] for L in links];m=len(W)
    P=R|{v for L in links for E in L for e in E for v in e if v in K};ra=R&set(bags[A]);rb=R&set(bags[B])
    tags=[];stat=defaultdict(int);stat['instances']=1
    for D in subsets(P,k-1):
        active=bool(ra-D),bool(rb-D);assert any(active)
        tags.append((D,active,k-1-len(D),[costs(L,D,K,check=True) for L in links]))
    reps,pi,rev=zip(*(compress(w,[t[3][i] for t in tags]) for i,w in enumerate(W)))
    Q=all_cuts(g,k,[range(len(w)) for w in W]);Qr=all_cuts(g,k,reps)
    def image(a):return a[0],tuple(p[t] if t>=0 else -1 for p,t in zip(pi,a[1]))
    assert all(image(q) in Qr for q in Q)
    F={a:{z for z in Q if Q[a]<=Q[z]} for a in Q};G={a:{z for z in Qr if Qr[a]<=Qr[z]} for a in Qr}
    pF=set();nF=set();pG=set();nG=set()
    hubs={}
    for U in range(1<<m):
        ac=reached(g,U,A);bc=reached(g,U,B)
        if ac&bc:continue
        H=hub(g,k,U,ac,bc);assert H is not None,(W,U,ac,bc)
        hubs[U]=H;stat['hub_patterns_'+H[1]]+=1
    for D,active,budget,rec in tags:
        for U in range(1<<m):
            blk=[not(U>>i&1) for i in range(m)]
            if any(not Bk and min(t[0])==0 for Bk,t in zip(blk,rec)):continue
            base=sum(min(t[0]) for Bk,t in zip(blk,rec) if Bk)
            if base>budget:continue
            ac=reached(g,U,A) if active[0] else 0;bc=reached(g,U,B) if active[1] else 0
            if ac&bc:continue
            def get_lists(points):
                aa=[];bb=[]
                for q in points:
                    if ac:
                        v=constraints(g,q,ac,1)
                        if v is not None and sum(local(t,Bk,z,None) for t,Bk,z in zip(rec,blk,v))<=budget:aa.append((q,v))
                    if bc:
                        v=constraints(g,q,bc,0)
                        if v is not None and sum(local(t,Bk,z,None) for t,Bk,z in zip(rec,blk,v))<=budget:bb.append((q,v))
                return aa,bb
            aa,bb=get_lists(Q);ar,br=get_lists(Qr)
            if not bc:
                pF.update(q for q,v in aa);pG.update(q for q,v in ar);continue
            if not ac:
                nF.update(q for q,v in bb);nG.update(q for q,v in br);continue
            for a,x in bb:
                for z,y in aa:
                    if sum(local(t,Bk,l,r) for t,Bk,l,r in zip(rec,blk,x,y))<=budget:
                        F[a].add(z)
                        rx=constraints(g,image(a),bc,0);ry=constraints(g,image(z),ac,1)
                        assert sum(local(t,Bk,l,r,v) for t,Bk,l,r,v in zip(rec,blk,rx,ry,rev))<=budget
                        stat['lifting_arcs']+=1
            for a,x in br:
                for z,y in ar:
                    vv=[local(t,Bk,l,r,v) for t,Bk,l,r,v in zip(rec,blk,x,y,rev)]
                    if sum(vv)>budget:continue
                    G[a].add(z)
                    orig=[local(t,Bk,l,r) for t,Bk,l,r in zip(rec,blk,x,y)]
                    syn=[i for i in range(m) if vv[i]<orig[i]]
                    if not syn:continue
                    mask,kind=hubs[U];current=[]
                    for i,(p,t,Bk,l,r,v) in enumerate(zip(paths,rec,blk,x,y,vv)):
                        split=bool((mask>>p[0]^mask>>p[-1])&1)
                        if i in syn:
                            assert split and Bk and l and r
                            assert a[1][i]>=0 and z[1][i]>=0
                            current.append(a[1][i]);assert max(W[i][min(a[1][i],z[1][i]):max(a[1][i],z[1][i])+1])<=v
                        elif split:
                            c,j=local(t,Bk,l,r,choose=True);assert c<=v and j is not None
                            current.append(j)
                        else:current.append(-1)
                    def step(a,z):
                        assert a in Q and z in Q,(W,a,z,kind)
                        l=constraints(g,a,bc,0);r=constraints(g,z,ac,1)
                        assert l is not None and r is not None
                        assert sum(local(t,Bk,x,y) for t,Bk,x,y in zip(rec,blk,l,r))<=budget
                        stat['restriction_steps']+=1
                    step(a,(mask,tuple(current)))
                    for i in syn:
                        target=z[1][i]
                        while current[i]!=target:
                            nxt=current.copy();nxt[i]+=1 if current[i]<target else -1
                            step((mask,tuple(current)),(mask,tuple(nxt)));current=nxt
                    step((mask,tuple(current)),z)
                    stat['synthetic_arcs_'+kind]+=1
                    stat['mixed_type_synthetic']+=int(a[0]!=z[0])
    assert pG=={image(q) for q in pF} and nG=={image(q) for q in nF}
    assert all(image(z) in G[image(a)] for a in Q for z in F[a])
    f=reachable(Q,pF,nF,F);q=reachable(Qr,pG,nG,G);assert f==q
    stat['YES']=int(f);stat['NO']=int(not f);stat['full_states']=len(Q);stat['compressed_states']=len(Qr)
    stat['strict_compression']=int(len(Qr)<len(Q))
    if direct_test:assert (pF,nF,F)==direct(g,k,Q);stat['direct']=1
    return stat


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=2301543);ap.add_argument('--cases',type=int,default=50);args=ap.parse_args();rng=random.Random(args.seed);total=defaultdict(int)
    fixtures=[(4,[(0,1,[1]*6),(0,2,[1]*3),(2,1,[1]*3)],0,1,set()),
              (6,[(0,1,[2,2,3,2,2]),(0,2,[1,3,1]),(2,1,[1,3,1])],0,1,set()),
              (4,[(0,2,[1,1]),(2,3,[1]*6),(3,1,[1,1]),(0,1,[1]*4)],2,3,{2,3}),
              (5,[(0,1,[2,2,3,2,2]),(0,1,[2]*5)],0,1,set())]
    for k,K,A,B,shared in fixtures:
        g=generate(rng,k,K,A,B,shared,nested=True);s=compare(g,k,sum(map(len,g[0]))<=20 and k<=4)
        for a,b in s.items():total[a]+=b
    for j in range(args.cases):
        k=rng.choice([3,4,5]);mode=j%3
        if mode==0:
            # Theta with marked interior roots: original endpoints 0,1; roots 2,3.
            # Every original branch interval cheap, shared marked-root ports.
            lim=(k-1)//2
            def word():return [rng.randint(1,lim) for _ in range(rng.randint(1,3))]
            K=[(0,2,word()),(2,3,word()),(3,1,word())]+[(0,1,word()) for _ in range(rng.randint(1,2))]
            A,B=2,3;shared={2,3}
        else:
            A,B=0,1;shared=set();edges=[(0,2),(2,1),(0,1)] if mode==1 else [(0,2),(2,1),(1,3),(3,0),(2,3)]
            K=[(u,v,[rng.randint(1,min(2,k-1)) for _ in range(rng.randint(1,4))]) for u,v in edges]
        g=generate(rng,k,K,A,B,shared,nested=(j%2==0));d=sum(map(len,g[0]))<=18 and k<=4
        s=compare(g,k,d)
        for a,b in s.items():total[a]+=b
    print('seed',args.seed,'cases',args.cases)
    for a in sorted(total):print(a,total[a])
    print('PASS')

if __name__=='__main__':main()
