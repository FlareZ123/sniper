"""Smaller matching reduction for exactly one green at E.
Uses prepare()/expanded() of green_factor3.py, no wide E intervals.
"""
from collections import defaultdict, Counter
from itertools import combinations
import networkx as nx
from green_factor3 import *

def component_factor(n,C,edges,bounds):
    C=set(C);E=set(range(n))-C
    incident=defaultdict(list)
    for i,(a,b) in enumerate(edges):
        incident[a].append((b,i));incident[b].append((a,i))
    cgraph=nx.Graph();cgraph.add_nodes_from(C)
    internal=[];cross=[];free={};opts=defaultdict(dict);freeE={}
    for t,bound in bounds.items():
        if isinstance(t,int):continue
        if t[0]=='xor':
            (a,i),(b,j)=incident[t]
            assert a in C or b in C
            if a in C and b in C:
                cgraph.add_edge(a,b);internal.append((a,i,b,j))
            else:
                if a in E:a,b,i,j=b,a,j,i
                cross.append((a,i,b,j))
        else:
            (v,i),=incident[t]
            if v in C:free[v]=i
            else:freeE[v]=i
    comp={};components=[]
    for q,Q in enumerate(nx.connected_components(cgraph)):
        components.append(Q)
        for v in Q:comp[v]=q
    fcomp={comp[v]:v for v in free};par=Counter();chosen=set()
    for a,i,b,j in internal:par[comp[a]]^=1;chosen.add(i)
    for a,i,b,j in cross:par[comp[a]]^=1;chosen.add(i);opts[b][comp[a]]=(j,i)
    for i,(a,b) in enumerate(edges):
        if isinstance(a,int) and isinstance(b,int):
            if a in E:a,b=b,a
            assert a in C and b in E
            opts[b][comp[a]]=(i,None)
    # Assignment to free components is independent; otherwise group into pairs
    # plus a single distinguished token for each component of odd demand.
    candidates=defaultdict(list);optE={}
    for v in E:
        if v in freeE:optE[v]=(freeE[v],None)
        for q,a in opts[v].items():
            if q in fcomp:optE[v]=a
            else:candidates[q].append(v)
    H=nx.Graph();H.add_nodes_from(E);label={}
    force=E-set(optE)
    for q,Q in enumerate(components):
        if q in fcomp:continue
        if par[q]:
            z=('odd',q);force.add(z);H.add_node(z)
            for v in candidates[q]:H.add_edge(z,v);label[frozenset((z,v))]=q
        for v,w in combinations(candidates[q],2):H.add_edge(v,w);label[frozenset((v,w))]=q
    for a,b in H.edges():H[a][b]['weight']=int(a in force)+int(b in force)
    mat=nx.max_weight_matching(H);covered={x for e in mat for x in e}
    if not force<=covered:return None
    action=dict(optE)
    for a,b in mat:
        q=label[frozenset((a,b))]
        if isinstance(a,int):action[a]=opts[a][q]
        if isinstance(b,int):action[b]=opts[b][q]
    for v in E:
        i,j=action[v];chosen.add(i)
        if j is not None:chosen.remove(j)
    cnt=Counter(v for i in chosen for v in edges[i]);tree=defaultdict(list)
    for a,i,b,j in internal:tree[a].append((b,i,j));tree[b].append((a,j,i))
    for q,Q in enumerate(components):
        root=fcomp.get(q,next(iter(Q)));order=[root];prev={root:None}
        for v in order:
            for w,i,j in tree[v]:
                if w not in prev:prev[w]=(v,j,i);order.append(w)
        for v in reversed(order[1:]):
            if cnt[v]%2:
                w,i,j=prev[v]
                if i in chosen:chosen.remove(i);chosen.add(j)
                else:chosen.remove(j);chosen.add(i)
                cnt[v]^=1;cnt[w]^=1
        if cnt[root]%2:
            assert q in fcomp;chosen.add(free[root])
    d=Counter(v for i in chosen for v in edges[i]);assert all(l<=d[v]<=h and (p is None or d[v]%2==p) for v,(l,h,p) in bounds.items())
    return sorted(chosen)

def solvefast(n,pieces,C,decor=()):
    data=prepare(n,pieces,C,decor)
    if data is None:return None
    w,es,pl,bd,deg=data
    sol=component_factor(n,C,es,bd)
    if sol is None:return None
    for i in sol:
        for j,k in pl[i]:assert w[j][k]==R;w[j][k]=G
    return expanded(n,pieces,w,decor,C)

def main():
    rng=Random(395421104);graphs=accepted=literal=0;fail=None
    for _ in range(600):
        n=rng.randrange(3,20);root=(0,1,2);children=[];es=[(0,1),(0,2),(1,2)]
        for v in range(3,n):
            a,b=rng.choice(es);children.append((v,a,b));es.extend((edge(v,a),edge(v,b)))
        C={x for x in range(n) if rng.random()<.5};D=[e for e in es if ((e[0] in C)!=(e[1] in C)) and rng.random()<.5]
        if not D:continue
        root,children=reroot(root,children,rng.choice(D))
        if len(set(root)&C)==2:C=set(range(n))-C
        mm={e:rng.randrange(1,5) for e in es};p=fixed_blue(root,children,mm,D,C)
        a=solvefast(n,p,C);b=solve(n,p,C)
        assert (a is None)==(b is None)
        graphs+=1;accepted+=a is not None
        if a:literal+=len(a)
        elif fail is None:fail=(root,children,mm,D,C)
    print('component comparisons',graphs,'accepted',accepted,'literal',literal,'first failure',fail)
if __name__=='__main__':main()
