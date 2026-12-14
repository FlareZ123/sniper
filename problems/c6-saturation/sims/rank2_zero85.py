#!/usr/bin/env python3
"""Exact rank-two peripheral zero-excess connector census."""
import itertools as it
from collections import Counter,defaultdict
import networkx as nx
import time, argparse
MAXF=4

# Role strings: M00/M10 = free mark color 0/1, M01/M11 = charged;
# B0/B1 = no far leaf / far leaf; C = far core vertex.
def role(g,v):return g.nodes[v]['kind'][0]
def mark(g,v):return role(g,v)=='M'
def color(g,v):return int(g.nodes[v]['kind'][1])
def leaf(g,v):return g.nodes[v]['kind'][-1]=='1'
def marks(g):return [v for v in g if mark(g,v)]
def free(g):return [v for v in marks(g) if not leaf(g,v)]
def nfar(g):return sum(role(g,v)=='C' or role(g,v)=='B' and leaf(g,v) for v in g)
def rank(g):return g.number_of_edges()-len(g)+1

def insert(bins,g):
    h=nx.weisfeiler_lehman_graph_hash(g,node_attr='kind')
    for t in bins[h]:
        if nx.is_isomorphic(g,t,node_match=lambda a,b:a['kind']==b['kind']):return False
    bins[h].append(g);return True

def bits(g):
    n=len(g);assert set(g)==set(range(n));return [sum(1<<w for w in g[v]) for v in range(n)]

def endmask(adj,s,L):
    def go(v,seen,d):
        if d==1:return adj[v]&~seen
        ans=0;m=adj[v]&~seen
        while m:
            x=m&-m;m^=x;ans|=go(x.bit_length()-1,seen|x,d-1)
        return ans
    return go(s,1<<s,L)

def path5(g,a,b):return bool(endmask(bits(g),a,5)>>b&1)

def augmented(g,external=True):
    # Include real marked and far leaves, hubs, two ears and dummy 3-path.
    h=nx.convert_node_labels_to_integers(g);x=len(h);y=x+1;h.add_edge(x,y)
    for v in range(x):
        if mark(h,v):h.add_edge(v,x+color(h,v))
        if role(h,v) in ('M','B') and leaf(h,v):h.add_edge(v,len(h))
    E=set(h)
    if external:
        for d in (3,4,4):
            v=x
            for _ in range(d-1):
                u=len(h);h.add_edge(v,u);v=u
                if d==4:E.add(u)
            h.add_edge(v,y)
    return h,E

def has6(h):
    adj=bits(h)
    for a in range(len(adj)):
        if endmask(adj,a,5)&adj[a]:return True
    return False

def admissible(g,final=False):
    if rank(g)>2 or nfar(g)>MAXF:return False
    # Every B has fixed internal degree and ports. No mark with a leaf can
    # touch a core degree-two B. A far leaf requires every core neighbor
    # to have degree at least three, with a mark's degree allowed to grow.
    for v in g:
        if role(g,v)=='B':
            if g.degree(v)<2:return False
            if leaf(g,v):
                for w in g[v]:
                    if mark(g,w):
                        if leaf(g,w) or (final and g.degree(w)+1<3):return False
                    elif g.degree(w)<3:return False
        elif role(g,v)=='C':
            if g.degree(v)<2 or not any(role(g,w)=='B' for w in g[v]):return False
        elif leaf(g,v):
            if g.degree(v)!=1 or any(g.degree(w)<3 for w in g[v]):return False
    # Each charged mark has a unique B neighbor; same-color charged
    # pairs require a length-3 path wholly in P, hence adjacent distinct
    # B neighbors. No future join creates a B-B edge or merges B vertices.
    for c in (0,1):
        A=[v for v in marks(g) if leaf(g,v) and color(g,v)==c]
        if len(A)>2:return False
        for i,a in enumerate(A):
            v=next(iter(g[a]))
            for b in A[i+1:]:
                w=next(iter(g[b]))
                if v==w or not g.has_edge(v,w):return False
    # Short forbidden paths through hub attachments: full augmented C6 test.
    h,_=augmented(g,False)
    if has6(h):return False
    if rank(g)==2:
        if nx.is_bipartite(g):return False
        # All cycle rank spent, no later extension can introduce new simple
        # paths between existing vertices. Marked leaves need support 3-paths.
        adj=bits(g)
        for c in (0,1):
            A=[v for v in marks(g) if leaf(g,v) and color(g,v)==c]
            for i,a in enumerate(A):
                if any(not (endmask(adj,a,3)>>b&1) for b in A[i+1:]):return False
    # Future pieces attach only to free marks. Each new route between two
    # old marks is at least four edges (no neutral distinct-end link).
    # A far vertex has distance at least two to every mark in P, so a
    # missing far-pair 5-path cannot be supplied by a future piece.
    p=g.copy();F=[v for v in g if role(g,v)=='C']
    for v in g:
        if role(g,v)=='B' and leaf(g,v):
            z=len(p);p.add_edge(v,z);F.append(z)
    adj=bits(p)
    for i,a in enumerate(F):
        m=endmask(adj,a,5)|adj[a]
        if any(not (m>>b&1) for b in F[i+1:]):return False
    return True

def library():
    bins=defaultdict(list);counts=Counter()
    for c in range(MAXF+1):
      for b in range(2,(3 if c==0 else 2*(c+1))+1):
       n=b+c
       for cs in it.combinations(range(1,n-1),c):
        C=set(cs);B=[v for v in range(n) if v not in C]
        if c and any(all(w not in C for w in (i,i+1,i+2)) for i in range(n-2)):continue
        if any(not any(w in B for w in (v-1,v+1)) for v in C):continue
        for expanded in it.product((0,1),repeat=2):
            if not c and any(expanded):continue
            # The two ends may carry a second charged port, opposite colors.
            if expanded[0] and 1 not in C:continue
            if expanded[1] and n-2 not in C:continue
            ports=[(v,not (v in (0,n-1) and not expanded[0 if v==0 else 1])) for v in B]
            for v,e in zip((0,n-1),expanded):
                if e:ports.append((v,True))
            groups=[]
            for run in nx.connected_components(nx.path_graph(n).subgraph(B)):
                ix=[i for i,(v,ch) in enumerate(ports) if v in run]
                if len(run)>1:groups.append(ix)
                else:groups.extend([[i] for i in ix])
            for cc in it.product((0,1),repeat=len(groups)):
                cols=[None]*len(ports)
                for grp,col in zip(groups,cc):
                    for i in grp:cols[i]=col
                # Each B-B edge is monochromatic; same-B charged pairs opposite.
                if any((v==w and cols[i]==cols[j]) or (abs(v-w)==1 and cols[i]!=cols[j]) for i,(v,ch) in enumerate(ports) for j,(w,ch2) in enumerate(ports) if i<j):continue
                ends=[i for i,(v,ch) in enumerate(ports) if not ch]
                repeat_opts=[False]
                if len(ends)==2 and cols[ends[0]]==cols[ends[1]]:repeat_opts.append(True)
                for repeat in repeat_opts:
                    # No pure neutral distinct-end link; a 3-B run needs repeated ends.
                    if c==0 and not repeat:continue
                    h=nx.path_graph(n);nx.set_node_attributes(h,{v:'C' if v in C else 'B0' for v in h},'kind')
                    ids=list(range(n,n+len(ports)))
                    if repeat:ids[ends[1]]=ids[ends[0]]
                    for i,(v,ch) in enumerate(ports):
                        h.add_node(ids[i],kind=f'M{cols[i]}{int(ch)}');h.add_edge(v,ids[i])
                    h=nx.convert_node_labels_to_integers(h)
                    unexpanded=[v for v,e in zip((0,n-1),expanded) if not e]
                    for fextra in range(MAXF+1-c):
                        for fs in it.combinations(unexpanded,fextra):
                            g=h.copy()
                            for v in fs:g.nodes[v]['kind']='B1'
                            if nfar(g)==0 and rank(g)==0:continue
                            if admissible(g) and insert(bins,g):counts[(nfar(g),rank(g))]+=1
    lib=[g for b in bins.values() for g in b]
    print('LIB',len(lib),dict(counts),flush=True);return lib

def joins(g,p):
    if nfar(g)+nfar(p)>MAXF or rank(g)+rank(p)>2:return
    aa=free(g);bb=free(p)
    # All shared marks must be free, and every new piece has <=2 free marks.
    for s in range(1,min(len(aa),len(bb),3-rank(g)-rank(p))+1):
        for new in it.combinations(bb,s):
            for old in it.permutations(aa,s):
                if any(color(p,x)!=color(g,y) for x,y in zip(new,old)):continue
                mp=dict(zip(new,old));n=len(g);h=g.copy()
                for v in p:
                    if v not in mp:mp[v]=n;n+=1;h.add_node(mp[v],**p.nodes[v])
                for a,b in p.edges:h.add_edge(mp[a],mp[b])
                yield h

def final_check(g):
    h,E=augmented(g,True)
    if has6(h):return 'six'
    adj=bits(h);es=sorted(E)
    for i,a in enumerate(es):
        m=endmask(adj,a,5)|adj[a]
        if any(not (m>>b&1) for b in es[i+1:]):return 'missing'
    return 'survivor'

def run():
    lib=library();bins=defaultdict(list);queue=[];counts=Counter();t=time.time()
    def push(g):
        if insert(bins,g) and admissible(g):queue.append(g)
    for g in lib:push(g)
    i=0
    while i<len(queue):
        g=queue[i];i+=1
        if nfar(g)>=2 and rank(g)==2 and admissible(g,True):
            reason=final_check(g);counts[(nfar(g),reason)]+=1
            if reason=='survivor':raise RuntimeError(('SURVIVOR',list(g.edges),list(g.nodes(data=True))))
        for p in lib:
            for h in joins(g,p):counts['join_attempt']+=1;push(h)
    print('DONE states',len(queue),'counts',dict(counts),'sec',round(time.time()-t,3))
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--far',type=int,default=4);MAXF=ap.parse_args().far;run()
