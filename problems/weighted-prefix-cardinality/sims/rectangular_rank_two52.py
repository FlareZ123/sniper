#!/usr/bin/env python3
"""Finite diagnostics for rectangular-prefix rank-two theorem."""
from itertools import combinations
from collections import Counter
from random import Random
from tight_chain52 import compatible
from one_axis_rank_two52 import construct

def ud(D):
    edges={}
    for (i,j),(u,v) in combinations(D,2):
        edges.setdefault(abs(i-u),set()).add(abs(j-v))
    todo=list(edges.get(0,()));seen=set()
    while todo:
        x=todo.pop()
        if x==0:return False
        if x not in seen:seen.add(x);todo.extend(edges.get(x,()))
    return True

def rectangle(d,q,shift=None):
    return [(i,k*d+int(k==q-1 and i==shift)) for i in range(d) for k in range(q)]

def check_bound(H,t,d):
    assert ud(H),H
    tests=0
    for L in range(d):
        V=[(i,s-i) for s in range(t+1,t+L+1) for i in range(s+1) if ud(H+[(i,s-i)])]
        adj=[{j for j in range(len(V)) if j!=i and ud(H+[v,V[j]])} for i,v in enumerate(V)]
        def dfs(chosen,P):
            if len(chosen)>L+1:raise AssertionError((H,t,L,chosen))
            if len(chosen)+len(P)<=L+1:return
            while P and len(chosen)+len(P)>L+1:
                i=P.pop();w=chosen+[V[i]]
                if ud(H+w):dfs(w,P&adj[i])
        dfs([],set(range(len(V))));tests+=1
    return tests

def check_small():
    total=0
    for d in range(2,7):
        for q in range(1,4):
            B=q*d;H=rectangle(d,q)
            total+=check_bound(H,B,d)
            for a in range(1,d+1):
                total+=check_bound(H+[(i,B) for i in range(a)],B+a,d)
                if a>=2:
                    total+=check_bound(H+[(0,B+1)]+[(i,B) for i in range(1,a)],B+a,d)
                    if q>=2:total+=check_bound(H+[(B,1)]+[(B+i,0) for i in range(1,a)],B+a,d)
                for r in range(1,a-1):
                    total+=check_bound(H+[(i,B+int(i==r)) for i in range(a)],B+a,d)
            if q>=2:
                for r in range(1,d):
                    J=rectangle(d,q,r)
                    total+=check_bound(J,B,d)
                    for a in range(1,r+1):total+=check_bound(J+[(i,B) for i in range(a)],B+a,d)
    return total

def check_construct():
    rng=Random(520322);count=0
    for d in (21,22,26):
        for q in (1,2,3):
            B=d*q
            for mode in ('small','x','y','part','shift','next','boundary'):
                for _ in range(3):
                    H=rectangle(d,q)
                    if mode=='small':
                        r=rng.randrange(1,d);m=B+r;t=m;H += [(i,B) for i in range(r)]
                        S={i*d for i in range(1,q+1)}
                    elif mode=='x':
                        m=B;a=rng.randint(2,d);t=B+a
                        H += [(B,1)]+[(B+i,0) for i in range(1,a)]
                        S={i*d for i in range(1,q)}
                    elif mode=='y':
                        m=B;a=rng.randint(2,d);t=B+a
                        H += [(0,B+1)]+[(i,B) for i in range(1,a)]
                        S={i*d+e for i in range(1,q+1) for e in (0,1)}
                    elif mode=='part':
                        r=rng.randrange(1,d-1);m=B+r;a=rng.randint(r+2,d);t=B+a
                        H += [(i,B+int(i==r)) for i in range(a)]
                        S={i*d+e for i in range(1,q+1) for e in (0,1)}
                    else:
                        r=d-1 if mode=='boundary' else rng.randrange(1,d);m=B+r
                        H += [(i,B+int(i==r)) for i in range(d)]
                        M=B+d
                        if mode=='shift':t=M
                        else:
                            a=rng.randint(1,r);t=M+a;H += [(i,M) for i in range(a)]
                        S={i*d+e for i in range(1,q+1) for e in (0,1)}|({M} if mode!='shift' else set())
                    assert ud(H),(d,q,mode,H)
                    assert all(compatible(v,w,S) for i,v in enumerate(H) for w in H[:i])
                    V=[(i,s-i) for s in range(t+1,t+20) for i in range(s+1)]
                    rng.shuffle(V)
                    for v in V[:500]:
                        if v not in H and all(compatible(v,w,S) for w in H):H.append(v)
                    profile=Counter(i+j for i,j in H)
                    assert all(profile[k]==1 for k in range(m)) and profile[m]==0,(d,q,mode,m,profile)
                    construct(set(H));count+=1
    return count

if __name__=='__main__':
    assert check_small()==1485
    assert check_construct()==189
    print('PASS: 1485 exact rectangular strip cases, 189 literal constructions')
