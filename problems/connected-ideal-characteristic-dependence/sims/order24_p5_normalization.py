"""Order-24 char-5 normalization filter and exact signed-matrix recovery.
Input: /tmp/order24_bad.json produced by the pinned order24.py.
No repeat of its graph or cycle-lattice census. Python 3 + NetworkX/SymPy.
"""
import collections as C
import itertools as I
import json
import networkx as nx
from sympy import Matrix


def sign(v):
    v = tuple(v)
    return v if next(x for x in v if x) > 0 else tuple(-x for x in v)


def classify(record):
    E = set(map(tuple, record['E'])); F = set(map(tuple, record['F']))
    Z = nx.Graph(); Z.add_edges_from(E | F)
    ranks = tuple(sorted(Z.subgraph(c).number_of_edges()-len(c)+1
                         for c in nx.connected_components(Z)))
    q3 = C.Counter(v for e in E for v in e)
    q4 = C.Counter(v for e in F for v in e)
    P = {(0,0):0,(2,0):0,(4,0):1,(6,0):3,
         (0,1):3,(2,1):3,(4,1):6,(0,2):3,(2,2):6,(0,3):6}
    budget = 7*len(E)+13*len(F)+sum(P[q3[v],q4[v]] for v in Z)
    if max(ranks) <= 1:
        return 'rank-one', budget, sum(ranks)
    G = nx.Graph(); G.add_edges_from(E)
    if (len(E),len(F),len(G)) == (10,1,9) and nx.is_connected(G):
        if sorted(dict(G.degree()).values()) == [2]*8+[4]:
            v = next(v for v in G if G.degree(v)==4)
            C0 = list(nx.connected_components(G.subgraph(set(G)-{v})))
            if sorted(map(len,C0))==[4,4] and any(x not in G for e in F for x in e):
                return 'fourfold-leaf', budget, sum(ranks)
    assert nx.is_connected(Z)
    return 'remaining',budget,sum(ranks)


def exact_matrices(r, rank):
    E = list(map(tuple,r['edges'])); marked3 = set(map(tuple,r['E']))
    short = [tuple(x) for x in r['short']]
    cap = [int(e not in marked3)+3-sum(abs(x[i]) for x in short)
           for i,e in enumerate(E)]
    s = len(short); R = rank-s
    if s:
        A = Matrix([[x[i] for x in short] for i in range(len(E))])
        rows = next(ids for ids in I.combinations(range(len(E)),s)
                    if abs(A[list(ids),:].det())==1)
        inv = A[list(rows),:].inv()
    else:
        rows=(); inv=None
    @__import__('functools').lru_cache(None)
    def lifts(z):
        if not s: return [z]
        ans=[]
        for vals in I.product(*(range(-cap[i],cap[i]+1) for i in rows)):
            a = inv*Matrix([v-z[i] for v,i in zip(vals,rows)])
            assert all(x.q==1 for x in a)
            w=tuple(z[i]+sum(int(a[j])*short[j][i] for j in range(s))
                    for i in range(len(E)))
            if all(abs(wi)<=ci for wi,ci in zip(w,cap)):ans.append(w)
        return ans
    mats=set(); full=0
    for g,qs,cols in r['bad']:
        if g%5 or len(cols)!=R:continue
        full+=1
        for ws in I.product(*(lifts(tuple(x[2])) for x in cols)):
            if any(sum(abs(w[i]) for w in ws)>c for i,c in enumerate(cap)):continue
            mats.add(tuple(sorted(sign(w) for w in ws)))
    assert full and mats
    G=nx.Graph();G.add_edges_from((u,v,{'t':3 if (u,v) in marked3 else 4}) for u,v in E)
    ix={e:i for i,e in enumerate(E)}
    auts=list(nx.algorithms.isomorphism.GraphMatcher(G,G,edge_match=lambda a,b:a==b).isomorphisms_iter())
    def transform(A,m):
        out=[]
        for z in A:
            w=[0]*len(E)
            for (u,v),x in zip(E,z):
                a,b=m[u],m[v]
                w[ix[tuple(sorted((a,b)))]]=x*(1 if a<b else -1)
            out.append(sign(w))
        return tuple(sorted(out))
    seen={min(transform(A,m) for m in auts) for A in mats}
    return full,len(mats),sorted(seen)


def main():
    J=json.load(open('/tmp/order24_bad.json'))
    stats=C.Counter();out=[];budgets=[]
    for i,r in enumerate(J):
        if not any(x[0]%5==0 for x in r['bad']):continue
        c,b,rank=classify(r); stats[c]+=1;budgets.append(b)
        if c!='remaining':continue
        E=list(map(tuple,r['edges'])); caps=[3 if list(e) in r['E'] else 4 for e in E]
        fixed=[sign(w) for w in r['short']]
        full,exact,orbs=exact_matrices(r,rank)
        sat=0
        for j,cols in enumerate(orbs):
            spare=[t-sum(abs(w[k]) for w in fixed+list(cols)) for k,t in enumerate(caps)]
            assert min(spare)>=0
            sat+=not any(spare)
            out.append({'i':i,'j':j,'fixed':fixed,'cols':cols,'spare':spare})
        stats['full Pareto records']+=full;stats['exact signed matrices']+=exact
        stats['matrix orbits']+=len(orbs);stats['saturated orbits']+=sat
        stats['all-saturated types']+=sat==len(orbs)
        print('type',i,'rank',rank,'fixed',len(fixed),'full',full,'exact',exact,'orbits',len(orbs),'saturated',sat)
    print('minimum budget',min(budgets),'statistics',dict(stats))
    assert min(budgets)==70
    assert stats=={'remaining':33,'full Pareto records':196,'exact signed matrices':196,
                   'matrix orbits':85,'saturated orbits':77,'all-saturated types':29,
                   'rank-one':6,'fourfold-leaf':3}
    json.dump(out,open('/tmp/order24_p5_exact.json','w'))
    print('PASS: normalization and exact signed-matrix frontier')

if __name__=='__main__':main()
