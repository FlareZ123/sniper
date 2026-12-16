#!/usr/bin/env python3
"""Independent exact universal-order checks; no sampled color assignments."""
from itertools import combinations, permutations
from collections import Counter

def edge(x,y): return tuple(sorted((x,y)))
def es(s): return [tuple(map(int,t)) for t in s.split()]
def colors(s): return {tuple(map(int,t[:2])):int(t[3:]) for t in s.split()}
def graph(n, initial, order, proper=False):
    all_edges=set(combinations(range(n),2)); init=set(initial); added=set()
    assert init <= all_edges and set(order)==all_edges-init and len(order)==len(set(order))
    if proper:
        for v in range(n):
            cc=[c for e,c in initial.items() if v in e]
            assert len(cc)==len(set(cc))
    for x,y in order:
        paths=[(edge(x,z),edge(y,z)) for z in range(n) if z not in (x,y) and edge(x,z) in init|added and edge(y,z) in init|added]
        for c in set(initial.values())|{max(initial.values(),default=0)+1}:
            demands={}; impossible=False
            for a,b in paths:
                if a in added and b in added:
                    impossible=True;break
                if a in init and b in init:
                    if len({c,initial[a],initial[b]})==3:
                        impossible=True;break
                    continue
                if b in init: a,b=b,a
                d=initial[a]
                if d!=c:
                    if d in demands or b in demands.values():
                        impossible=True;break
                    demands[d]=b
            assert impossible, (n,(x,y),c,demands)
        added.add((x,y))
    return True

def traverse(n,init,omit,root):
    seen={root}; tree=[]; todo=[root]
    for v in todo:
        for w in range(n):
            if w!=omit and w not in seen and edge(v,w) not in init:
                seen.add(w);tree.append((v,w));todo.append(w)
    assert len(seen)==n-(omit is not None)
    return tree

def ear(n,init,order,uv,cols):
    u,v=uv; a,b=n,n+1
    assert len(set(cols+(init[uv],)))==4
    I=init|{edge(u,a):cols[0],edge(a,b):cols[1],edge(b,v):cols[2]}
    O=order+[edge(a,v),edge(b,u)]+[edge(a,w) for _,w in traverse(n,init,u,v)]+[edge(b,w) for _,w in traverse(n,init,v,u)]
    return I,O

def four_ear(n,I,O):
    for uv,c in sorted(I.items()):
        u,v=uv
        try:
            traverse(n,I,u,v);traverse(n,I,v,u)
        except AssertionError: continue
        for cc in permutations(set(range(1,5))-{c}):
            if cc[0] in {d for e,d in I.items() if u in e}: continue
            if cc[2] in {d for e,d in I.items() if v in e}: continue
            J,P=ear(n,I,O,uv,cc)
            if min(Counter(v for e in J for v in e).values())>2:continue
            graph(n+2,J,P,proper=True)
            return J,P,uv,cc
    raise AssertionError('no ear')

def glued(n,I,O,m,J,P,h,k,proper):
    mp={k:h}; mp.update({v:n+i for i,v in enumerate(v for v in range(m) if v!=k)})
    if proper:
        p={c for e,c in I.items() if h in e};q={c for e,c in J.items() if k in e}
        pmap=next(dict(zip(range(1,5),t)) for t in permutations(range(1,5)) if not p.intersection(t[c-1] for c in q))
    else: pmap={c:c for c in set(J.values())}
    K=I|{edge(*map(mp.get,e)):pmap[c] for e,c in J.items()}
    Q=O+[edge(*map(mp.get,e)) for e in P]
    added=set(Q); remaining=set(combinations(range(n+m-1),2))-set(K)-added
    while remaining:
        new={e for e in remaining if any(edge(e[0],z) in added and edge(e[1],z) in added for z in range(n+m-1) if z not in e)}
        assert new
        Q+=sorted(new);added|=new;remaining-=new
    return K,Q,mp

original={
6:(colors('01:1 03:2 05:3 12:4 23:3 34:1 45:4'),es('02 04 13 35 15 24 14 25')),
7:(colors('45:5 35:4 12:2 15:1 23:5 26:3 04:2 56:2 01:3'),es('05 13 14 25 36 02 16 34 24 46 06 03')),
8:(colors('12:5 67:5 57:7 36:2 04:6 14:2 02:7 35:3 15:5 34:1'),es('01 13 24 37 45 56 03 17 25 46 07 16 26 06 27 05 23 47'))}
proper={
4:(colors('01:1 12:2 23:3 03:4'),es('02 13')),
5:(colors('02:1 12:2 03:2 13:1 04:3 14:4'),es('01 24 34 23')),
6:original[6],
7:(colors('45:1 35:2 12:1 15:3 23:4 26:2 04:2 56:4 01:4'),es('05 13 14 16 25 34 36 46 02 03 06 24')),
8:(colors('12:1 67:1 57:2 36:3 04:3 14:2 02:4 35:4 15:3 34:1'),es('01 13 24 37 45 56 03 07 17 25 26 46 47 05 06 16 23 27'))}
rainbow={8:('03 04 06 07 12 14 17 23 26 34 35 45','01 02 05 13 15 24 25 36 47 16 27 56 57 67 37 46'),9:('03 05 07 08 12 15 16 18 23 24 27 36 45','01 02 13 14 25 26 34 37 47 56 58 68 04 06 17 28 46 48 67 78 38 57 35')}

def main():
    for n,(I,O) in original.items():
        graph(n,I,O);traverse(n,I,None,0)
        u,v=min(I);traverse(n,I,u,v);traverse(n,I,v,u)
    for n,(I,O) in list(proper.items()):
        graph(n,I,O,proper=True)
        assert len(I)==(7*(n-1)+4)//5 if n>=5 else len(I)==4
        if n>=6:traverse(n,I,None,0)
    for n in (7,8):
        I,O=proper[n];J,P,uv,cc=four_ear(n,I,O);proper[n+2]=(J,P)
        print('four-color ear',n,uv,cc,'new degrees',dict(Counter(v for e in J for v in e)))
    D,U=proper[6]
    for b in range(6,11):
        I,O=proper[b];n=b;root=next(v for v,c in Counter(v for e in I for v in e).items() if c==2)
        for _ in range(3):
            I,O,mp=glued(n,I,O,6,D,U,root,1,True);n+=5;root=mp[2]
            graph(n,I,O,proper=True);assert len(I)==(7*(n-1)+4)//5
    for n,(is_,os) in rainbow.items():
        I={e:i+1 for i,e in enumerate(es(is_))};O=es(os);graph(n,I,O)
        assert len(I)==(3*n)//2
        for j in range(4):
            k=max(I.values());I,O=ear(n,I,O,(0,3),(k+1,k+2,k+3));n+=2
            graph(n,I,O,proper=True);assert len(I)==(3*n)//2
            traverse(n,I,0,3);traverse(n,I,3,0)
    print('All independent universal-order, proper four-color, chain and rainbow-ear certificates passed.')
if __name__=='__main__':main()
