#!/usr/bin/env python3
"""Local integer-verified Farkas gates on the ten-neighbor layer."""
from localW108 import *
from harmonic108 import LP
import json
from time import monotonic

def h_bounds(g,S):
    lb=[[F(0)]*5 for _ in range(10)]
    for p,cyc in components(g):
        G=comp_inverse(len(p),cyc)
        for i,x in enumerate(p):
            for j,y in enumerate(p):lb[x][y//2]+=G[i][j]
    hi=[[S[x//2][j]-lb[x^1][j] for j in range(5)] for x in range(10)]
    if any(lb[x][j]>hi[x][j] for x in range(10) for j in range(5)):return None
    if any(sum(lb[x])>1 or sum(hi[x])<1 for x in range(10)):return None
    return lb,hi

def box_extremum(c,lo,hi):
    v=sum(a*b for a,b in zip(c,lo));rem=1-sum(lo)
    for j in sorted(range(5),key=lambda j:c[j]):
        u=min(rem,hi[j]-lo[j]);v+=c[j]*u;rem-=u
    assert rem==0
    return v

def interval_gate(g,PP,m,lb,hi):
    for x in range(10):
        i=x//2
        for y in g[x]:
            j=y//2;c=[PP[i][k]-PP[j][k] for k in range(5)]
            if box_extremum(c,lb[y],hi[y])>F(1,3):return False
            if -box_extremum([-z for z in c],lb[y],hi[y])<F(1,3)-F(6,m):return False
    return True

def pentagons_known(g):
    A=[set() for _ in range(20)]
    def add(x,y):A[x].add(y);A[y].add(x)
    for i in range(5):add(i,(i+1)%5);add(i,i+5);add(i+5,10+2*i);add(i+5,11+2*i)
    for x in range(10):
        for y in g[x]:add(x+10,y+10)
    ps=[]
    for v in range(20):
        def dfs(path):
            if len(path)==5:
                if v in A[path[-1]] and path[1]<path[-1]:ps.append(tuple(path))
                return
            for u in A[path[-1]]:
                if u>v and u not in path:dfs(path+[u])
        dfs([v])
    if sum(map(len,ps))!=len(set().union(*map(set,ps))):return None
    for p in ps:
        P=set(p);ports=[u for v in p for u in A[v] if u not in P]
        if len(ports)!=len(set(ports)):return None
        if any(v in A[u] for u,v in combinations(ports,2)):return None
        ext=[z for u in ports for z in A[u] if z not in P]
        if len(ext)!=len(set(ext)):return None
    return A,ps

def build_lp(g,S,PP,VP,m,lb,hi,pen):
    # h_{2i} variable; h_{2i+1}=S_i-h_{2i}.
    edges=[(x,y) for x in range(10) for y in g[x] if x<y]
    pidx=[25+x for x in range(10)];eidx={e:35+k for k,e in enumerate(edges)}
    n=35+len(edges);ext=[];inc=[]
    for x in range(10):
        u=[]
        for _ in range(2-len(g[x])):u.append(n);n+=1
        ext.append(u);inc.append([eidx[tuple(sorted((x,y)))] for y in g[x]]+u)
    lp=LP(n)
    def hh(x,j):return (5*(x//2)+j,1 if x%2==0 else -1,F(0) if x%2==0 else S[x//2][j])
    def affine(terms,coefs=None):
        if coefs is None:coefs=[1]*len(terms)
        return [(k,c*s) for (k,s,b),c in zip(terms,coefs)],sum(c*b for (k,s,b),c in zip(terms,coefs))
    for i in range(5):
        lp.eq([(5*i+j,1) for j in range(5)],1)
        for j in range(5):lp.bounds(5*i+j,lb[2*i][j],hi[2*i][j])
    for k in range(25,n):lp.bounds(k,1,2)
    A,ps=pen
    def edgevar(v,w):
        if v>w:v,w=w,v
        if v<5:return None
        if v<10:return pidx[w-10]
        return eidx[v-10,w-10]
    for p in ps:
        if p[0]==0:continue
        P=set(p)
        for j,v in enumerate(p):
            k=edgevar(v,p[(j+1)%5]);assert k is not None
            lp.bounds(k,2,2)
            for w in A[v]:
                if w not in P:
                    k=edgevar(v,w)
                    if k is not None:lp.bounds(k,1,1)
            if v>=10:
                for k in ext[v-10]:lp.bounds(k,1,1)
    maxh=[max(hi[2*j][j],hi[2*j+1][j]) for j in range(5)]
    for x in range(10):
        i=x//2
        for j in range(5):
            ts,c=affine([hh(x,j)]+[hh(y,j) for y in g[x]],[3]+[-1]*len(g[x]))
            r=F(i==j)-c
            lp.le([(k,-v) for k,v in ts],-r)
            lp.le(ts,r+(2-len(g[x]))*maxh[j])
        ts,c=affine([hh(x,j) for j in range(5)],[m*(VP[i][j]-PP[i][j]) for j in range(5)])
        lp.eq(ts+[(pidx[x],1),(pidx[x^1],-1)],F(m,3)-2-c)
        for y in g[x]:
            j=y//2;k=eidx[tuple(sorted((x,y)))];other=next(v for v in inc[x] if v!=k)
            ts,c=affine([hh(y,t) for t in range(5)],[m*(PP[i][t]-PP[j][t]) for t in range(5)])
            lp.eq(ts+[(pidx[x],2),(k,2),(other,-1),(pidx[y],-1)],F(m,3)-c)
    return lp

def main(rows=None,output=None,cert_output=None):
    if rows is None:
        from localW108 import main as generate
        rows=generate()
    st=Counter();out=[];certs=[];t0=monotonic();last=None
    for m,g,c,reason in rows:
        if m!=last:
            if last is not None:print('at m',last,dict(st),'elapsed',round(monotonic()-t0,1),flush=True)
            S,PP,VP=data((1,)*5,m);last=m
        b=h_bounds(g,S)
        if b is None:st['h_bounds']+=1;continue
        lb,up=b
        if not interval_gate(g,PP,m,lb,up):st['interval']+=1;continue
        pen=pentagons_known(g)
        if pen is None:st['pentagon structure']+=1;continue
        lp=build_lp(g,S,PP,VP,m,lb,up,pen)
        r=lp.solve()
        if r.status==2:
            cert=lp.farkas()
            if cert:
                st['exact_farkas']+=1;certs.append([m,g,cert]);continue
            st['unverified']+=1
        elif r.status==0:st['feasible']+=1
        else:st['other']+=1
        out.append((m,g,c,reason))
    print('WLP',dict(st),'survivors',len(out),flush=True)
    print('by m',sorted(Counter(x[0] for x in out).items()),flush=True)
    assert len(rows)==1570 and st['exact_farkas']==971 and len(out)==263
    assert min(x[0] for x in out)==53 and max(x[0] for x in out)==75
    if output:
        with open(output,'w') as f:json.dump(out,f,separators=(',',':'))
    if cert_output:
        with open(cert_output,'w') as f:json.dump(certs,f,separators=(',',':'))
    return out
if __name__=='__main__':
    import sys
    main(output=sys.argv[1] if len(sys.argv)>1 else None,cert_output=sys.argv[2] if len(sys.argv)>2 else None)
