#!/usr/bin/env python3
"""Exact marked completion and necessary charged-base tests for E_J=1.
Unrepresented ordinary marked groups may be dropped in this stage. Their
addition has nonnegative defect and cannot repair the tested fixed paths.
"""
from one_search import *
import networkx as nx

@lru_cache(None)
def group_types():
    out=defaultdict(set)
    GG=list(nx.graph_atlas_g())+list(nx.nonisomorphic_trees(8))
    for M in GG:
        v=len(M);m=M.number_of_edges()
        if v<2 or 2*m-v>6 or not nx.is_connected(M):continue
        es=tuple(sorted(tuple(sorted(e)) for e in M.edges()));g=masks(v,es)
        # A four-edge path inside a same-hue marked group makes a C6 with its hub.
        if any(pathmask(g,u,4) for u in range(v)):continue
        for q in range(max(1,2*m-v),min(6,2*m)+1):
            p=2*m-q
            # For each unlabeled marked graph enumerate all leaf subsets.
            # Canonicalize by moving the leaf set to initial positions and
            # taking lexicographically least edge list over all permutations.
            # Tiny v<=8; prune equivalent sets by degree sequence first.
            for ls in combinations(range(v),p):
                fs=tuple(u for u in range(v) if u not in ls)
                # Relabel leaf/free in each chosen original order, then exact
                # canon among color-preserving permutations. Avoid v! large
                # by using networkx WL classes and testing within bucket below.
                perm=ls+fs;inv={u:i for i,u in enumerate(perm)}
                ee=tuple(sorted(tuple(sorted((inv[u],inv[w]))) for u,w in es))
                out[q].add((v,p,ee))
    # Atlas graphs are unlabeled; duplicate leaf subsets may be equivalent.
    # Exact colored isomorphism, used only to reduce duplicate presentations.
    ans={}
    for q,S in out.items():
        keep=[];buckets=defaultdict(list)
        for v,p,es in sorted(S):
            G=nx.Graph();G.add_nodes_from(range(v));G.add_edges_from(es)
            nx.set_node_attributes(G,{i:int(i<p) for i in range(v)},'leaf')
            key=(v,p,nx.weisfeiler_lehman_graph_hash(G,node_attr='leaf'))
            if any(nx.is_isomorphic(G,F,node_match=lambda a,b:a['leaf']==b['leaf']) for F in buckets[key]):continue
            buckets[key].append(G);keep.append((q,v,p,es))
        ans[q]=tuple(keep)
    return tuple(x for q in sorted(ans) for x in ans[q])


def mandatory(T):return tuple(v for v,t in T.items() if t not in ('A','F'))
def free_marks(T):return tuple(v for v,t in T.items() if t in ('A','F'))
def degrees(g):return tuple(x.bit_count() for x in g)
def possible_far(g,T,B,optimistic=False):
    d=degrees(g);free=set(free_marks(T))
    if optimistic:free.update(v for v,t in T.items() if t=='L')
    return tuple(b for b in B if d[b]>=2 and all(d[w]>=3 or w in free for w in bits(g[b])))
def D(g,T):return 3*(sum(x.bit_count() for x in g)//2)-4*len(g)+3-len(mandatory(T))


def attach_group(g,H,T,typ,attached,positions,hue):
    q,v,p,es=typ;gg=g.copy();HH=H.copy();TT=T.copy();mp=dict(zip(positions,attached))
    for i in range(v):
        if i not in mp:mp[i]=newmark(gg,HH,TT,hue,'L' if i<p else 'F')
    for u,w in es:
        if not add_edge_safe(gg,mp[u],mp[w]):return None
    return gg,HH,TT


def represented(g,H,T,B,C,qcap):
    """All groups meeting an external port, up to relabeling fresh vertices.
    Isolated anonymous F marks are allowed iff activated by a multiport B.
    No group unrepresented in skeleton is needed in this relaxed pass.
    """
    todo=tuple(v for v,t in T.items() if t in ('F','L'))
    marks=sum(1<<v for v in H)
    activated={v for v in todo if T[v]=='F' and any((g[b]&marks).bit_count()>=2 for b in bits(g[v]) if b in B)}
    types=group_types()
    def rec(g,H,T,todo,cost):
        if not todo:yield g,H,T,cost;return
        # Cost bound q >= number of nonisolatable free marks assigned.
        need=sum(T[v]=='F' and v not in activated for v in todo)
        if cost+need>qcap:return
        v=todo[0];rest=todo[1:];hue=H[v]
        if v in activated:yield from rec(g,H,T,rest,cost)
        same=tuple(w for w in rest if H[w]==hue)
        for q,n,p,es in types:
            if cost+q>qcap:break
            if T[v]=='L' and p==0:continue
            if T[v]=='F' and n==p:continue
            for k in range(min(len(same),n-1)+1):
                for others in combinations(same,k):
                    touched=(v,)+others;lt=tuple(w for w in touched if T[w]=='L');ft=tuple(w for w in touched if T[w]=='F')
                    if len(lt)>p or len(ft)>n-p:continue
                    # Exact injective placements of touched leaf/free marks;
                    # every other group vertex receives a fresh ID.
                    for lp in permutations(range(p),len(lt)):
                        for fp in permutations(range(p,n),len(ft)):
                            z=attach_group(g,H,T,(q,n,p,es),lt+ft,lp+fp,hue)
                            if z is None:continue
                            gg,HH,TT=z
                            # Each represented group increases base D by at
                            # least q; actual D and optimistic far cap stronger.
                            if D(gg,TT)-len(possible_far(gg,TT,B,optimistic=True))>2:continue
                            remain=tuple(w for w in rest if w not in others)
                            yield from rec(gg,HH,TT,remain,cost+q)
    yield from rec(g,H,T,todo,0)


def add_ears(g):
    gg=g.copy()
    for _ in range(2):
        a,b,c=(addv(gg) for _ in range(3));edge(gg,0,a);edge(gg,a,b);edge(gg,b,c);edge(gg,c,1)
    return gg


def free_terminals(g,F,a,maxlen=2):
    """All simple paths of length <=2 from a to a free mark, with masks."""
    out=[[] for _ in range(maxlen+1)]
    def rec(v,mask,d):
        if F>>v&1:out[d].append((v,mask))
        if d<maxlen:
            for w in bits(g[v]&~mask):rec(w,mask|1<<w,d+1)
    rec(a,1<<a,0);return out


def possible_old_paths(g,T,B,C,stat):
    """Necessary old-pair five-path tests. Any missing path involving a B/C
    and a nonhub old vertex can use at most one omitted pure link (L>=3),
    with both endpoints already represented free marks. An unseen marked
    group is attached to one hub only, too far to reach its link endpoint.
    """
    F=sum(1<<v for v in free_marks(T));N=len(g)
    # For C to a nonfree vertex, the five-path is entirely in the base.
    for c in C:
        need=((1<<N)-1)&~(F|g[c]|(1<<c))
        if need & ~pathmask(g,c,5):stat['C_nonfree']+=1;return False
    terms={};allowed={};reach={}
    for a in tuple(C)+tuple(B):
        rr=pathmask(g,a,5);reach[a]=rr
        missing=((1<<N)-1)&~(rr|g[a]|(1<<a)|3) # hubs not checked for B
        if not missing:continue
        if a not in terms:terms[a]=free_terminals(g,F,a)
        for b in bits(missing):
            if b not in terms:terms[b]=free_terminals(g,F,b)
            ok=False
            for d in range(3):
                for e in range(3-d):
                    L=5-d-e
                    for u,um in terms[a][d]:
                        for v,vm in terms[b][e]:
                            if um&vm:continue
                            key=(min(u,v),max(u,v),L)
                            if key not in allowed:allowed[key]=not path(g,u,v,6-L)
                            if allowed[key]:ok=True;break
                        if ok:break
                    if ok:break
                if ok:break
            if not ok:stat['B_C_virtual']+=1;return False
    return True


def precheck(g,H,T,B,C,stat):
    # We may omit all ordinary groups untouched by active connectors. They
    # cannot repair any tested paths and contribute >=0 to D (q-1+rank).
    gg=add_ears(g);N=len(gg);allv=(1<<N)-1;F=sum(1<<v for v in free_marks(T));M=mandatory(T);d=degrees(gg)
    if any(d[u]<2 or any(d[w]<3 and not F>>w&1 for w in bits(gg[u])) for u in M):stat['support_degree']+=1;return None
    if any(not path(gg,u,v,3) for u,v in combinations(M,2)):stat['support_pair']+=1;return None
    for u in M:
        if (allv & ~(F|1<<u)) & ~pathmask(gg,u,4):stat['support_four']+=1;return None
    far=tuple(u for u in possible_far(gg,T,B) if not ((allv&~(F|1<<u)) & ~pathmask(gg,u,4)) and all(path(gg,u,v,3) for v in M))
    maxfar=clique_max(gg,far)
    if D(gg,T)-maxfar>2:stat['defect']+=1;return None
    if not possible_old_paths(gg,T,B,C,stat):return None
    return gg,far,maxfar


def parse(line):
    i,case,g,H,T,B,C,mq=json.loads(line);H={int(k):v for k,v in H.items()};T={int(k):v for k,v in T.items()};return i,case,g,H,T,tuple(B),tuple(C),mq

def main():
    ap=argparse.ArgumentParser();ap.add_argument('input');ap.add_argument('--out',default='marked_survive.jsonl');ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=10**9);ap.add_argument('--limit',type=int,default=10**9);args=ap.parse_args()
    types=group_types();print('group_types',dict(Counter(x[0] for x in types)),flush=True)
    total=Counter();current=None;stat=Counter();t0=time.time();n=0;seen=set()
    with open(args.out,'w') as fout:
        for line in open(args.input):
            i,case,g,H,T,B,C,mq=parse(line)
            if not args.start<=i<args.end:continue
            if current!=i:
                if current is not None:print('case',current,dict(stat),'sec',round(time.time()-t0,2),flush=True);total.update(stat)
                current=i;stat=Counter();seen=set()
            n+=1;stat['skeleton']+=1
            if n>args.limit:break
            qa=case[-1];cap=min(mq-qa,2-D(g,T)+len(possible_far(g,T,B,optimistic=True)))
            if cap<0:stat['skeleton_defect']+=1;continue
            for g1,H1,T1,cost in represented(g,H,T,B,C,cap):
                stat['represented']+=1
                key=(tuple(g1),tuple(sorted(T1.items())),B,C)
                if key in seen:continue
                seen.add(key)
                z=precheck(g1,H1,T1,B,C,stat)
                if z is None:continue
                gg,far,maxfar=z;stat['survive']+=1
                fout.write(json.dumps([i,case,g1,H1,T1,B,C,qa+cost,mq,far,maxfar])+'\n');fout.flush()
        if current is not None:print('case',current,dict(stat),'sec',round(time.time()-t0,2),flush=True);total.update(stat)
    print('TOTAL',dict(total),flush=True)
if __name__=='__main__':main()
