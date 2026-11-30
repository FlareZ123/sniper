#!/usr/bin/env python3
"""Finite differential checks; Python 3 and NetworkX 3.x. Not an MSO implementation."""
import itertools as it
import random
from collections import defaultdict, Counter
from functools import lru_cache
import networkx as nx

def canon(s,n): return min(s, ((1<<n)-1)^s)
def cuts(n,es,k,unit=False):
    for s in range(1,1<<(n-1)):
        cross=tuple(i for i,(u,v,w) in enumerate(es) if ((s>>u)^(s>>v))&1)
        if (len(cross) if unit else sum(es[i][2] for i in cross))<k: yield s,cross

def graph(n,es):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,v) for u,v,w in es);return g

def bonds(n,es,k):
    g=graph(n,es);full=(1<<n)-1
    def conn(s):return nx.is_connected(g.subgraph(v for v in g if s>>v&1))
    return [(s,c) for s,c in cuts(n,es,k) if conn(s) and conn(full^s)]

def collapse(n,es,groups):
    mp={v:i for i,g in enumerate(groups) for v in g}
    return [(mp[u],mp[v],w) for u,v,w in es if mp[u]!=mp[v]],mp

def signature_groups(n,ss):
    d=defaultdict(list)
    for v in range(n):d[tuple((s>>v)&1 for s in ss)].append(v)
    return list(d.values())

def cactus_blocks(n,es):
    out=[]
    for bb in nx.biconnected_components(graph(n,es)):
        ids=[i for i,(u,v,w) in enumerate(es) if u in bb and v in bb]
        if len(ids)==1:out.append((False,ids));continue
        assert len(ids)==len(bb) and all(sum(v in es[i][:2] for i in ids)==2 for v in bb),(bb,ids,es)
        out.append((True,ids))
    return out

def structural_cactus(n,es,k,light):
    lg=nx.Graph();lg.add_nodes_from(range(n));lg.add_edges_from(es[i][:2] for i in light)
    g0=list(nx.connected_components(lg));e0,m0=collapse(n,es,g0)
    g1=signature_groups(len(g0),[s for s,c in cuts(len(g0),e0,3,unit=True)])
    e1,m1=collapse(len(g0),e0,g1);bad=[]
    for cyc,ii in cactus_blocks(len(g1),e1):
        if cyc:
            z=min(ii,key=lambda i:(e1[i][2],i));bad.extend(i for i in ii if i!=z and e1[i][2]+e1[z][2]>=k)
        elif e1[ii[0]][2]>=k:bad+=ii
    bg=nx.Graph();bg.add_nodes_from(range(len(g1)));bg.add_edges_from(e1[i][:2] for i in bad)
    g2=list(nx.connected_components(bg));e2,m2=collapse(len(g1),e1,g2);mp=[m2[m1[m0[v]]] for v in range(n)]
    cb=cactus_blocks(len(g2),e2)
    for s,c in cuts(n,es,k):
        if not (set(c)&light):
            assert all(len({(s>>v)&1 for v in range(n) if mp[v]==z})<=1 for z in range(len(g2)))
            t=sum(1<<z for z in range(len(g2)) if any(mp[v]==z and s>>v&1 for v in range(n)))
            assert sum(w for u,v,w in e2 if ((t>>u)^(t>>v))&1)==sum(es[i][2] for i in c)
    return len(g2),e2,mp,cb

def low_heavy_cuts(n,es,k,light):
    h=nx.Graph();h.add_nodes_from(range(n));h.add_edges_from(es[i][:2] for i in range(len(es)) if i not in light)
    cc=list(nx.connected_components(h));cm=[sum(1<<v for v in c) for c in cc];roots=[min(c) for c in cc]
    result=set();full=(1<<n)-1
    def add(s):
        if s not in (0,full) and sum(w for u,v,w in es if ((s>>u)^(s>>v))&1)<k:result.add(canon(s,n))
    for j in range(1<<len(cm)):add(sum(cm[i] for i in range(len(cm)) if j>>i&1))
    for u,v in list(nx.bridges(h)):
        i=next(i for i,c in enumerate(cc) if u in c);h.remove_edge(u,v);c=nx.node_connected_component(h,u);d=cc[i]-c
        away=d if roots[i] in c else c;a=sum(1<<v for v in away)
        for j in range(1<<len(cm)):
            if not (j>>i&1):add(a+sum(cm[z] for z in range(len(cm)) if j>>z&1))
        h.add_edge(u,v)
    assert result=={s for s,c in cuts(n,es,k) if len(set(c)-light)<=1}
    return result

def cactus_options(n,es,cb,k,mp,expand):
    cut_bonds=bonds(n,es,k);smallfull=(1<<len(mp))-1
    expected={tuple(ii) for cyc,ii in cb if not cyc and es[ii[0]][2]<k}
    expected|={tuple(sorted((i,j))) for cyc,ii in cb if cyc for i,j in it.combinations(ii,2) if es[i][2]+es[j][2]<k}
    assert expected=={tuple(sorted(c)) for s,c in cut_bonds}
    omitted={min(ii,key=lambda i:(es[i][2],i)) for cyc,ii in cb if cyc}
    T=nx.Graph();T.add_nodes_from(range(n));T.add_edges_from(es[i][:2] for i in range(len(es)) if i not in omitted);assert nx.is_tree(T)
    for i,(u,v,w) in enumerate(es):
        if i not in omitted:
            T.remove_edge(u,v);s=sum(1<<x for x in nx.node_connected_component(T,u));T.add_edge(u,v)
            assert sum(ww for a,b,ww in es if ((s>>a)^(s>>b))&1)<k
    opts=[]
    for t in range(n):
        groups=[]
        for cyc,ii in cb:
            if not cyc:continue
            z=min(ii,key=lambda i:(es[i][2],i));u,v,_=es[z]
            if t not in {x for i in ii for x in es[i][:2]} or t in (u,v):continue
            def ids(path):return [next(i for i in ii if i!=z and set(es[i][:2])=={a,b}) for a,b in zip(path,path[1:])]
            a,b=ids(nx.shortest_path(T,t,u)),ids(nx.shortest_path(T,t,v));table={tuple(sorted((i,j))):(i,j) for i,j in it.product(a,b) if es[i][2]+es[j][2]<k};local=[]
            for pos in it.combinations(range(len(a)+len(b)),len(a)):
                pp=set(pos);word=[];ia=ib=0;br=b[::-1]
                for p in range(len(a)+len(b)):
                    if p in pp:word.append(a[ia]);ia+=1
                    else:word.append(br[ib]);ib+=1
                rank={e:p for p,e in enumerate(word)};local.append({c:rank[j]<rank[i] for c,(i,j) in table.items()})
            groups.append(local)
        for choices in it.product(*groups):
            dd={c:x for q in choices for c,x in q.items()};d={}
            for s,c in cut_bonds:
                yes=bool(s>>t&1)
                if c in dd and not dd[c]:yes=not yes
                ls=sum(1<<v for v in range(len(mp)) if s>>mp[v]&1);global_s=expand(ls);key=min(global_s,expand(smallfull)^global_s)
                d[key]=yes if global_s==key else not yes
            opts.append(d)
    return list({tuple(sorted(d.items())):d for d in opts}.values())

def exact(n,es,k,cut_list=None,preset=None):
    if n<k:return False
    if k<=1:return bool(n)
    ss=sorted(set(s for s,c in cuts(n,es,k)) if cut_list is None else set(cut_list));g=graph(n,es)
    @lru_cache(None)
    def lit(e):
        p=q=0
        for i,s in enumerate(ss):
            if not(e&~s):p|=1<<i
            elif not(e&s):q|=1<<i
        return p,q
    constraints=set()
    for hh in it.combinations(range(n),k-1):
        cs=nx.connected_components(g.subgraph(set(range(n))-set(hh)))
        constraints.add(tuple(sorted(set(lit(sum(1<<v for v in cc)) for cc in cs))))
    @lru_cache(None)
    def solve(p,q):
        best=None
        for row in constraints:
            feasible=[];sat=False
            for a,b in row:
                if a&q or b&p:continue
                if not(a&~p or b&~q):sat=True;break
                feasible.append((a,b))
            if sat:continue
            if not feasible:return False
            if best is None or len(feasible)<len(best):best=feasible
            if len(best)==1:break
        if best is None:return True
        return any(solve(p|a,q|b) for a,b in best)
    p=q=0
    for s,yes in (preset or {}).items():
        i=ss.index(s)
        if yes:p|=1<<i
        else:q|=1<<i
    return not(p&q) and solve(p,q)

def quotient(n,es,k):
    classes=signature_groups(n,[s for s,c in cuts(n,es,k)]);raw,mp=collapse(n,es,classes);weights=Counter()
    for u,v,w in raw:weights[tuple(sorted((u,v)))]+=w
    return classes,[(u,v,w) for (u,v),w in sorted(weights.items())]

def encoded(n,es,k,stats):
    if n<k:return False
    if k<=1:return True
    classes,qe=quotient(n,es,k)
    if max(map(len,classes))>=k:return True
    nq=len(classes);Q=graph(nq,qe);all_ss=set();options=[];stats['quotient_vertices']+=nq;L=k//2
    for bb in nx.biconnected_components(Q):
        vlist=sorted(bb);N=len(vlist);vm={v:i for i,v in enumerate(vlist)};be=[(vm[u],vm[v],w) for u,v,w in qe if u in bb and v in bb];B=graph(N,be)
        ext=Q.copy();ext.remove_edges_from((vlist[u],vlist[v]) for u,v,w in be)
        masks=[sum(1<<x for c in nx.node_connected_component(ext,v) for x in classes[c]) for v in vlist];assert sum(masks)==(1<<n)-1 and sum(m.bit_count() for m in masks)==n
        def expand(s):return sum(m for i,m in enumerate(masks) if s>>i&1)
        direct=len(be)==1 or (len(be)==N and all(d==2 for v,d in B.degree()))
        if direct:nc,ce,mp=N,be,list(range(N));cb=cactus_blocks(nc,ce);low=set()
        else:
            light={i for i,(u,v,w) in enumerate(be) if w<L};stats['noncycle_blocks']+=1;stats['light_links']+=len(light)
            low=low_heavy_cuts(N,be,k,light);nc,ce,mp,cb=structural_cactus(N,be,k,light);stats['contracted_vertices']+=N-nc
            cg=graph(nc,ce)
            for t in range(nc):
                for comp in nx.connected_components(cg.subgraph(set(range(nc))-{t})):
                    orig={v for v in range(N) if mp[v] in comp};assert nx.is_connected(B.subgraph(orig))
                    assert len({v for v in range(N) if mp[v]==t and any(u in orig for u in B[v])})<=2
        for s in low:all_ss.add(canon(expand(s),n))
        opts=cactus_options(nc,ce,cb,k,mp,expand);assert opts
        for d in opts:all_ss.update(d)
        options.append(opts)
    assert set(s for s,c in bonds(n,es,k))<=all_ss;assert all_ss<=set(s for s,c in cuts(n,es,k))
    stats['orientation_options']+=sum(map(len,options));stats['encoded_cuts']+=len(all_ss)
    for choice in it.product(*options):
        preset={s:x for d in choice for s,x in d.items()}
        if exact(n,es,k,all_ss,preset):return True
    return False

def branch_parameter(n,es,k=5):
    cc,qe=quotient(n,es,k);Q=graph(len(cc),qe)
    return max((sum(d>=3 for _,d in Q.subgraph(bb).degree()) for bb in nx.biconnected_components(Q)),default=0)

def two_replacement(n,es,s):
    aa=[v for v in range(n) if s>>v&1];bb=[v for v in range(n) if not(s>>v&1)];cross=[]
    for u,v,w in es:
        if (u in aa)!=(v in aa):cross.extend([(u,v) if u in aa else (v,u)]*w)
    assert len(cross)==2
    def side(aa,bb,cross):
        vm={v:i for i,v in enumerate(aa)};a=[vm[u] for u,v in cross];b=[v for u,v in cross];ee=[(vm[u],vm[v],w) for u,v,w in es if u in vm and v in vm];nn=len(aa)
        if a[0]==a[1]:return nn,ee
        bg=nx.Graph();bg.add_nodes_from(bb);bg.add_edges_from((u,v) for u,v,w in es if u in bb and v in bb)
        P=nx.shortest_path(bg,*b);weights={tuple(sorted((u,v))):w for u,v,w in es};br={tuple(sorted(e)) for e in nx.bridges(bg)}
        unique=all(tuple(sorted((u,v))) in br and weights[tuple(sorted((u,v)))]==1 for u,v in zip(P,P[1:]))
        if unique:ee.extend([(a[0],nn,1),(a[1],nn,1)]);return nn+1,ee
        ee.extend([(a[0],nn,1),(nn,nn+1,2),(nn+1,a[1],1)]);return nn+2,ee
    return side(aa,bb,cross),side(bb,aa,[(v,u) for u,v in cross])

def test_replacement(n,es,stats):
    for s,c in bonds(n,es,3):
        if sum(es[i][2] for i in c)!=2 or min(s.bit_count(),n-s.bit_count())<3:continue
        b=branch_parameter(n,es);children=two_replacement(n,es,s);assert all(branch_parameter(nn,ee)<=b for nn,ee in children)
        for k in (4,5):
            assert exact(n,es,k)==any(exact(nn,ee,k) for nn,ee in children),(n,es,s,k,children)
            stats['replacement_comparisons']+=1
        return

def run():
    rng=random.Random(471130);stats=Counter()
    for n in range(2,6):
        all_e=list(it.combinations(range(n),2))
        for mask in range(1<<len(all_e)):
            es=[(u,v,1) for i,(u,v) in enumerate(all_e) if mask>>i&1]
            if not nx.is_connected(graph(n,es)):continue
            for k in range(2,n+1):
                x=exact(n,es,k);y=encoded(n,es,k,stats);assert x==y,(n,es,k,x,y)
                stats['exact_comparisons']+=1;stats['yes']+=x
    for trial in range(1000):
        n=rng.randrange(4,10);g=nx.random_labeled_tree(n,seed=rng.randrange(1<<32));p=rng.uniform(0,0.65)
        for u,v in it.combinations(range(n),2):
            if rng.random()<p:g.add_edge(u,v)
        es=[(u,v,rng.choices([1,2,3,4,5],[6,5,3,2,1])[0]) for u,v in g.edges()];k=rng.randrange(2,min(n,7)+1)
        x=exact(n,es,k);y=encoded(n,es,k,stats);assert x==y,(n,es,k,x,y)
        stats['exact_comparisons']+=1;stats['yes']+=x;test_replacement(n,es,stats)
    for length in range(2,8):
        es=[(0,2,1),(2,1,2),(0,3,1),(3,1,2)];path=[0]+list(range(4,length+3))+[1]
        es += [(u,v,2) for u,v in zip(path,path[1:])];n=length+3
        assert len(quotient(n,es,5)[0])==n and branch_parameter(n,es)==2
        x=exact(n,es,5);y=encoded(n,es,5,stats);assert x==y
        stats['exact_comparisons']+=1;stats['yes']+=x;stats['theta_cases']+=1
    for trial in range(150):
        a=rng.randrange(3,5);b=rng.randrange(3,5);n=a+b;es=[]
        for start,count in [(0,a),(a,b)]:
            g=nx.random_labeled_tree(count,seed=rng.randrange(1<<32))
            for u,v in it.combinations(range(count),2):
                if rng.random()<.25:g.add_edge(u,v)
            es.extend((start+u,start+v,rng.randrange(1,4)) for u,v in g.edges())
        ab=Counter((rng.randrange(a),rng.randrange(a,n)) for _ in range(2));es.extend((u,v,w) for (u,v),w in ab.items());test_replacement(n,es,stats)
    print(dict(sorted(stats.items())));print('PASS')
if __name__=='__main__':run()
