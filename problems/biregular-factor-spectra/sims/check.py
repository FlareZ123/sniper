#!/usr/bin/env python3
"""Exact finite diagnostics for the analytic regular-factor spectrum proof."""
from collections import Counter, defaultdict

def core_partite(d,k):
    assert d>=2 and k>=3
    t=[1]; pair=[]
    for b in bin(d)[3:]:
        i=len(t)-1
        pair.append((i,i));t.append(t[i]+t[i])
        if b=='1':
            i=len(t)-1
            pair.append((i,0));t.append(t[i]+1)
    L=len(pair)
    weights={('x',j):t[j] for j in range(L)}
    weights.update({('y',j):d-t[j] for j in range(1,L)})
    rows=[]
    for j,(a,b) in enumerate(pair,1):
        if j<L:
            rows += [[('x',j),('y',j)],[('x',a),('x',b),('y',j)]]
        else:
            rows += [[('x',a),('x',b)]]
    used=Counter();newrows=[];num={}
    for row in rows:
        rr=[]
        for v in row:
            q=('copy',v,used[v]);used[v]+=1
            rr.append(q);num[q]=weights[v]
        newrows.append((0,rr))
    for v,c in used.items():
        for i in range(c-1):
            z=('aux',v,i); num[z]=d-weights[v]
            newrows += [(1,[('copy',v,i),z]),(2,[('copy',v,i+1),z])]
    seen={v:set() for v in num}
    for c,row in newrows:
        for v in row:
            assert c not in seen[v]
            seen[v].add(c)
    rows=[((c+j)%3,[(v,j) for v in row]) for j in range(3) for c,row in newrows]
    w={(v,j):a for v,a in num.items() for j in range(3)}
    for v,a in num.items():
        for c in set(range(3))-seen[v]:
            y=('fill',v,c);w[y]=d-a
            rows += [((c+j)%3,[(v,j),y]) for j in range(3)]
    classes=Counter(c for c,row in rows)
    assert set(classes.values())=={15*L-9}
    for c in range(3,k):
        rows += [(c,row[:]) for a,row in rows[:] if a==0]
    seen={v:set() for v in w}
    for c,row in rows:
        assert sum(w[v] for v in row)==d and len(row)==len(set(row))
        for v in row:
            assert c not in seen[v]
            seen[v].add(c)
    assert all(v==set(range(k)) for v in seen.values())
    assert len(rows)==k*(15*L-9)
    assert all(0<a<d for a in w.values())
    return rows,w

def linear(d,k):
    rows=[(0,[('x',i),('y',i)]) for i in range(d)]
    rows += [(1,[('x',(i+1)%d),('y',i)]) for i in range(d)]
    rows += [(2,[('z',i),('y',i)]) for i in range(d)]
    rows += [(0,[('z',i) for i in range(d)]),
             (1,[('z',i) for i in range(d)]),
             (2,[('x',i) for i in range(d)])]
    for c in range(3,k):
        rows += [(c,row[:]) for a,row in rows[:] if a==0]
    w={(v,i):(d-1 if v=='y' else 1) for v in 'xyz' for i in range(d)}
    assert len(rows)==k*(d+1)
    return rows,w

def supports(rows,w,k,d):
    e=defaultdict(list)
    for i,(c,row) in enumerate(rows):
        assert len(row)==len(set(row))
        assert sum(w[v] for v in row)==d
        for v in row:
            e[v].append((c,i))
    assert set(e)==set(w)
    assert all(sorted(c for c,_ in v)==list(range(k)) for v in e.values())
    return {v:tuple(i for c,i in sorted(a)) for v,a in e.items()}

def connected(n,edges):
    adj=[[] for _ in range(n)]
    for e in edges:
        for v in e[1:]:
            adj[e[0]].append(v);adj[v].append(e[0])
    seen={0}; todo=[0]
    while todo:
        for u in adj[todo.pop()]:
            if u not in seen:
                seen.add(u);todo.append(u)
    return len(seen)==n

def simple_lift(rows,w,k,d,D):
    assert D%d==0
    e=supports(rows,w,k,d)
    groups=Counter()
    for v,a in w.items():
        groups[e[v]] += a*(D//d)
    if max(groups.values())==1:
        return
    q=D+1; n=len(rows)
    edges=set()
    for base,M in groups.items():
        assert M<=D
        for j in range(M):
            for i in range(q):
                edge=tuple(v*q+(i+j if c==1 else i)%q for c,v in enumerate(base))
                assert edge not in edges
                edges.add(edge)
    deg=Counter(v for e in edges for v in e)
    assert len(deg)==n*q and set(deg.values())=={D}
    assert connected(n*q,edges)

def sharp(k,m,n,d):
    D=k*m
    assert D%d==0 and k%d!=0 and 2<=d<=k-1 and n>=2*k
    U=d+1; V=n-U
    es=[]
    for i in range(U):
        es.extend([tuple(j for j in range(U) if j!=i)]*(D//d))
    es += [()]*(m*n-len(es))
    pos=0; edges=[]
    for e in es:
        q=k-len(e)
        edges.append(e+tuple(U+(pos+j)%V for j in range(q)))
        pos+=q
    assert pos==D*V and len(edges)==m*n
    assert all(len(e)==len(set(e))==k for e in edges)
    assert Counter(v for e in edges for v in e)==Counter({v:D for v in range(n)})
    assert all(sum(v<U for v in e) in (0,d) for e in edges)
    assert k*U%d!=0

def main():
    count=0; lifts=0; small=0
    for d in range(2,101):
        for k in range(3,10):
            for make in [linear,core_partite]:
                rows,w=make(d,k)
                e=supports(rows,w,k,d)
                assert connected(len(rows),e.values())
                count+=1
                if d<=8 and k<=5:
                    simple_lift(rows,w,k,d,2*d);lifts+=1
    for k in range(3,12):
        for m in range(2,8):
            for d in range(2,k):
                if k*m%d==0 and k%d:
                    for n in range(2*k,2*k+3):
                        sharp(k,m,n,d);small+=1
    print(f'PASS: {count} base constructions, {lifts} lift cases, {small} small-order obstructions')

if __name__=='__main__':
    main()
