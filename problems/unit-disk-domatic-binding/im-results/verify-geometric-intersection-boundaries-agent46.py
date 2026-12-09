from fractions import Fraction
from itertools import product
from bisect import bisect_left, bisect_right, insort
from collections import Counter

def check(d, eta=Fraction(1,1000)):
    V=[()]
    for h in range(1,d): V.extend(product(range(d),repeat=h))
    pre=sorted(V); p={v:i for i,v in enumerate(pre)}
    parents=[v for v in V if len(v)<d-1]
    leaves=[v for v in pre if len(v)==d-1]
    last={v:max(i for i,l in enumerate(leaves) if l[:len(v)]==v) for v in V}
    B=d+1; M=B*(len(parents)+1); N=B*len(leaves)+1
    left={():0}; rows=[]
    for j,v in enumerate(parents,1):
        children=[v+(i,) for i in range(d)]
        for w in children: left[w]=B*j
        for k in range(1,d+1): rows.append((0,B*j+k,2*p[children[0]]-1,2*p[children[-1]]+1,tuple(children)))
    right={v:B*(last[v]+1) for v in V}
    for j,l in enumerate(leaves):
        for k in range(1,d+1): rows.append((1,B*j+k,-1,2*p[l]+1,tuple(l[:h] for h in range(d))))
    def lx(t): return -1-eta+eta*Fraction(t+1,M+2)
    def rx(t): return 1+eta*Fraction(t+1,N+2)
    H={v:(lx(left[v]),rx(right[v]),2*p[v]) for v in V}
    lengths=[b-a for a,b,y in H.values()]
    assert min(lengths)>2 and max(lengths)/min(lengths)<1+eta
    events=[]
    for v,(a,b,y) in H.items(): events.extend([(a,0,y,v),(b,2,y,v)])
    for s,t,lo,hi,E in rows: events.append(((lx if s==0 else rx)(t),1,lo,(hi,E)))
    active=[]; deg=Counter(); seen=set()
    color={():0}
    for v in parents:
        choices=[c for c in range(3) if c!=color[v]]
        for i in range(d): color[v+(i,)]=choices[i%2]
    colors={v:{color[v]} for v in V}; by_edge=Counter()
    for x,kind,y,data in sorted(events):
        if kind==0: insort(active,y)
        elif kind==2: active.pop(bisect_left(active,y))
        else:
            hi,E=data; assert x not in seen; seen.add(x)
            actual={pre[t//2] for t in active[bisect_left(active,y):bisect_right(active,hi)]}
            assert actual==set(E) and len(actual)==d
            C={color[v] for v in E}; assert len(C)>=2
            c=next(iter(set(range(3))-C)) if len(C)==2 else by_edge[E]%3
            by_edge[E]+=1
            assert C|{c}==set(range(3))
            for v in actual: deg[v]+=1; colors[v].add(c)
    assert len(seen)==d*(len(parents)+len(leaves)) and min(deg.values())>=d
    assert all(c==set(range(3)) for c in colors.values())
    if len(V)<=13:
        edges=set(e for _,_,_,_,e in rows)
        for bits in product(range(2),repeat=len(V)):
            col=dict(zip(V,bits)); assert any(len({col[v] for v in E})==1 for E in edges)
    return len(V),len(rows),sum(deg.values())

if __name__=='__main__':
    for d in range(2,7): print(d,check(d),flush=True)
