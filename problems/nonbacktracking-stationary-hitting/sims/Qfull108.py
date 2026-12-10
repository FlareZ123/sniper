#!/usr/bin/env python3
"""Exact harmonic and full covariance feasibility for fixed third-layer masks."""
from Qmask108 import *

def make_full(m,g,ms,S,PP,VP):
    lb,hi=h_bounds(g,S);pen=pentagons_known(g);lp=build_lp(g,S,PP,VP,m,lb,hi,pen)
    Wlp_n=lp.n;nq=len(ms);lp.n+=5*nq;lp.A=[row+[0]*(5*nq) for row in lp.A]
    hq=lambda q,j:Wlp_n+5*q+j
    H=lambda x,j:(5*(x//2)+j,1 if x%2==0 else -1,F(0) if x%2==0 else S[x//2][j])
    edges=[(x,y) for x in range(10) for y in g[x] if x<y];eidx={e:35+k for k,e in enumerate(edges)}
    ext={};inc=[];n=35+len(edges)
    for x in range(10):
        u=[]
        for q,ns in enumerate(ms):
            if x in ns:ext[x,q]=n;u.append(n);n+=1
        inc.append([eidx[tuple(sorted((x,y)))] for y in g[x]]+u)
    assert n==Wlp_n
    A=bare10(g);R=add(S,sm(-1,compress10(A)));maxh=[max(hi[2*j][j],hi[2*j+1][j]) for j in range(5)]
    V=[]
    for q,ns in enumerate(ms):
        v=[sum(A[x][y] for x in (2*i,2*i+1) for y in ns) for i in range(5)];V.append(v)
        beta=1/(3-sum(A[x][y] for x in ns for y in ns))
        lp.eq([(hq(q,j),1) for j in range(5)],1)
        for j in range(5):
            lo=beta*v[j];up=min(maxh[j],(sum(hi[w][j] for w in ns)+(3-len(ns))*maxh[j])/3)
            if lo>up:return None
            lp.bounds(hq(q,j),lo,up)
            terms=[(hq(q,j),3)];const=F(0)
            for w in ns:
                k,s,b=H(w,j);terms.append((k,-s));const-=b
            lp.le([(k,-v) for k,v in terms],const)
            lp.le(terms,(3-len(ns))*maxh[j]-const)
        for x,y in combinations(ns,2):
            i=x//2;j=y//2;u=ext[x,q];v=ext[y,q];cx=next(z for z in inc[x] if z!=u);cy=next(z for z in inc[y] if z!=v)
            terms=[(hq(q,k),m*(PP[i][k]-PP[j][k])) for k in range(5)]
            lp.eq(terms+[(25+x,2),(u,2),(cx,-1),(25+y,-2),(v,-2),(cy,1)],0)
    for x in range(10):
        i=x//2
        for j in range(5):
            terms=[];const=F(0)
            for w,f in [(x,3)]+[(y,-1) for y in g[x]]:
                k,s,b=H(w,j);terms.append((k,f*s));const+=f*b
            terms.extend((hq(q,j),-1) for q,ns in enumerate(ms) if x in ns)
            lp.eq(terms,F(i==j)-const)
    for i in range(5):
        for j in range(5):lp.eq([(hq(q,j),V[q][i]) for q in range(nq)],R[i][j])
    G,ps=known_graph(g,ms)
    if sum(map(len,ps))!=len(set().union(*map(set,ps))):return None
    def edgevar(v,w):
        if v>w:v,w=w,v
        if v<5:return None
        if v<10:return 25+w-10
        if w<20:return eidx[v-10,w-10]
        return ext[v-10,w-20]
    for p in ps:
        if p[0]==0:continue
        P=set(p);ports=[u for v in p for u in G[v] if u not in P]
        if len(ports)!=len(set(ports)):return None
        if any(v in G[u] for u,v in combinations(ports,2)):return None
        ns=[z for u in ports for z in G[u] if z not in P]
        if len(ns)!=len(set(ns)):return None
        for j,v in enumerate(p):
            idx=edgevar(v,p[(j+1)%5]);assert idx is not None
            lp.bounds(idx,2,2)
            for u in G[v]:
                if u not in P:
                    idx=edgevar(v,u)
                    if idx is not None:lp.bounds(idx,1,1)
    return lp

def known_graph(g,ms):
    G=[set(row) for row in pentagons_known(g)[0]]+[set() for _ in ms]
    for q,ns in enumerate(ms):
        for x in ns:G[10+x].add(20+q);G[20+q].add(10+x)
    ps=[]
    for v in range(len(G)):
        def dfs(path):
            if len(path)==5:
                if v in G[path[-1]] and path[1]<path[-1]:ps.append(tuple(path))
                return
            for u in G[path[-1]]:
                if u>v and u not in path:dfs(path+[u])
        dfs([v])
    return G,ps

def automorphisms(g):
    E={tuple(sorted((x,y))) for x in range(10) for y in g[x]}
    for r in range(5):
        for s in (-1,1):
            for flips in product((0,1),repeat=5):
                p=tuple(2*((r+s*(x//2))%5)+((x%2)^flips[x//2]) for x in range(10))
                if {tuple(sorted((p[x],p[y]))) for x,y in E}==E:yield p

def canonical(ms,autos):
    return min(tuple(sorted(tuple(sorted(p[x] for x in ns)) for ns in ms)) for p in autos)

def gram_system(m,g,ms,S,PP,VP):
    graph,ps=known_graph(g,ms)
    if sum(map(len,ps))!=len(set().union(*map(set,ps))):return None,None,None
    front=[i for i in range(len(graph)) if len(graph[i])<3];core=[i for i in range(1,len(graph)) if i not in front];d=len(front)
    D=[[3*int(x==y)-int(y in graph[x]) for y in core] for x in core];G=invert(D);assert G is not None
    E=[[int(y in graph[x]) for y in front] for x in core];J=mm(G,E)
    loc={x:i for i,x in enumerate(core)}
    Z=[J[loc[x]] if x in loc else [F(int(x==y)) for y in front] for x in range(len(graph))]
    xp=[(i,j) for i in range(d) for j in range(i,d)];n0=len(xp);edges=[(x,y) for x in range(len(graph)) for y in graph[x] if x<y];ei={e:n0+i for i,e in enumerate(edges)}
    def edge(x,y):return ei[tuple(sorted((x,y)))]
    def rr(x,y):
        q=[a-b for a,b in zip(Z[x],Z[y])];const=m*((G[loc[x]][loc[x]] if x in loc else 0)+(G[loc[y]][loc[y]] if y in loc else 0)-(2*G[loc[x]][loc[y]] if x in loc and y in loc else 0))
        return [(i,(1 if a==b else 2)*q[a]*q[b]) for i,(a,b) in enumerate(xp)],const
    lp=LP(n0+len(edges))
    for j in range(n0):lp.bounds(j,0,m*(2*((m-5)//3)-1))
    for e,i in ei.items():lp.bounds(i,1,2)
    D=dmat((2,)*5,(1,)*5)
    RC=[[F(0) if i==j else (F(2,3) if (i-j)%5 in (1,4) else F(1))-F(D[i][j],m) for j in range(5)] for i in range(5)]
    for i,j in combinations(range(10),2):
        val=RC[i][j] if j<5 else PP[i-5][j-5] if i>=5 else VP[i][j-5]
        a,c=rr(i,j);lp.eq(a,m*val-c)
    for (x,y),i in ei.items():
        a,c=rr(x,y);lp.eq(a+[(i,1)],F(2*m,3)-c)
    for x,ns in enumerate(graph):
        if len(ns)!=3:continue
        for y,z in combinations(ns,2):
            w=next(u for u in ns if u not in (y,z));a,c=rr(y,z)
            lp.eq(a+[(edge(x,y),2),(edge(x,z),2),(edge(x,w),-1)],m-c)
    for i in range(5):lp.bounds(edge(i,(i+1)%5),2,2);lp.bounds(edge(i,i+5),1,1)
    for p in ps:
        P=set(p)
        for i,v in enumerate(p):
            lp.bounds(edge(v,p[(i+1)%5]),2,2)
            for w in graph[v]:
                if w not in P:lp.bounds(edge(v,w),1,1)
    dist=graphdist(graph)
    for i,j in combinations(range(len(graph)),2):
        if len(graph[i])<3 or len(graph[j])<3 or dist[i][j]<3:continue
        a,c=rr(i,j);bound=F(5*m,6)
        if dist[i][j]>=4 and (all(len(graph[x])==3 for x in graph[i]) or all(len(graph[x])==3 for x in graph[j])):bound=F(m)
        lp.le([(k,-v) for k,v in a],c-bound)
    return lp,xp,ei

def exact_branches(lp,labels,limit=1000):
    st=Counter();certs=[]
    def rec(path):
        st['nodes']+=1
        if st['nodes']>limit:return False
        r=lp.solve()
        if r.status==2:
            cert=lp.farkas()
            if cert is None:st['unknown']+=1;return False
            st['cert']+=1;certs.append([path,cert]);return True
        if r.status!=0:st['unknown']+=1;return False
        free=[(abs(r.x[i]-1.5),i) for i in labels if 1+1e-8<r.x[i]<2-1e-8]
        if not free:
            st['integral_relax']+=1;return False
        i=min(free)[1];n=len(lp.A);ok=True
        for v in (1,2):
            lp.bounds(i,v,v);ok=rec(path+[[i,v]]) and ok;del lp.A[n:];del lp.b[n:]
        return ok
    return rec([]),dict(st),certs

def main(rows=None,lo=53,hi=62,cap=500000,cert_output=None):
    if rows is None:
        from Wlp108 import main as generate
        rows=generate()
    st=Counter();unresolved=[];log=[]
    for k,(m,g,c,reason) in enumerate(rows):
        if not lo<=m<=hi:continue
        S,PP,VP=data((1,)*5,m)
        tag,cert,cuts=find_mask_relax(m,g,S)
        if tag in ('cert','entrywise'):
            st['mask_'+tag]+=1;log.append([k,m,'mask_'+tag,cuts,cert]);continue
        ms,stat=discrete(m,g,S,cuts,limit=cap)
        if ms is None:
            st['capped']+=1;unresolved.append([k,m,g,None]);continue
        if not ms:st['discrete_empty']+=1;continue
        st['mask_nonempty']+=1;st['raw_masks']+=len(ms)
        # Match the experimental low-size replay: no orbit compression up to m=60;
        # use every representative at m=61,62.
        if m>60:
            autos=list(automorphisms(g));ms=sorted({canonical(ms0,autos) for ms0 in ms})
        st['mask_orbits']+=len(ms)
        for ns in ms:
            lp=make_full(m,g,ns,S,PP,VP)
            if lp is None:
                st['local']+=1;continue
            r=lp.solve()
            if r.status==2:
                cert=lp.farkas()
                if cert:
                    st['harmonic_cert']+=1;log.append([k,m,'harmonic_cert',ns,cert]);continue
            lp,xp,ei=gram_system(m,g,ns,S,PP,VP)
            if lp is None:st['gram_local']+=1;continue
            ok,stats,certs=exact_branches(lp,list(ei.values()))
            if ok:
                st['gram_cert']+=1;log.append([k,m,'gram_cert',ns,certs])
            else:st['unresolved']+=1;unresolved.append([k,m,g,ns])
        print(k,m,dict(st),flush=True)
    print('Q frontier',dict(st),'unresolved',len(unresolved))
    if cert_output:
        with open(cert_output,'w') as f:json.dump(log,f,separators=(',',':'))
    if lo==53 and hi==62:
        assert sum(53<=r[0]<=62 for r in rows)==73
        assert not unresolved, 'incomplete replay, retain unresolved cases'
    return unresolved,st

if __name__=='__main__':
    import sys
    main(rows=json.load(open(sys.argv[1])) if len(sys.argv)>1 else None,
         lo=int(sys.argv[2]) if len(sys.argv)>2 else 53,
         hi=int(sys.argv[3]) if len(sys.argv)>3 else 62,
         cert_output=sys.argv[4] if len(sys.argv)>4 else None)
