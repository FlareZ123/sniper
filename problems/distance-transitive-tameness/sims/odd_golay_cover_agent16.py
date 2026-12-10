#!/usr/bin/env python3
"""Literal exact syndrome graphs of two imprimitive ternary Golay quotients."""
from collections import Counter, deque
from itertools import product

def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def neg(a): return tuple(-x%3 for x in a)
def sub(a,b): return add(a,neg(b))
def mul(c,a): return tuple(c*x%3 for x in a)

def conference_columns():
    C=[[0 if i==j else 1 if i==0 or j==0 or (i-j)%5 in (1,4) else -1 for j in range(6)] for i in range(6)]
    assert all(sum(x*y for x,y in zip(a,b))==(5 if i==j else 0) for i,a in enumerate(C) for j,b in enumerate(C))
    H=[tuple(-C[i][j]%3 for i in range(6)) for j in range(6)]+[tuple(int(i==j) for i in range(6)) for j in range(6)]
    weights=Counter()
    for a in product(range(3),repeat=6):
        b=[sum(a[i]*C[i][j] for i in range(6))%3 for j in range(6)]
        weights[sum(x!=0 for x in a)+sum(x!=0 for x in b)]+=1
    assert weights=={0:1,6:264,9:440,12:24}
    return H

def match(L,R,edge):
    adj={u:[v for v in R if edge(u,v)] for u in L}
    suppL={u for u in L if adj[u]}; suppR={v for u in L for v in adj[u]}
    right={}
    def visit(u,seen):
        for v in adj[u]:
            if v in seen:continue
            seen.add(v)
            if v not in right or visit(right[v],seen):
                right[v]=u;return True
        return False
    for u in suppL:visit(u,set())
    assert len(right)==len(suppL)==len(suppR),(L,R,adj,right)
    assert all(edge(u,v) for v,u in right.items())
    assert len(set(right.values()))==len(right)
    return suppL,suppR,len(right)

def check(H,expected,expected_r):
    n=len(H[0]);zero=(0,)*n; V=list(product(range(3),repeat=n))
    S={mul(c,h) for h in H for c in (1,2)}
    assert len(S)==2*len(H) and zero not in S
    D={zero:0};todo=deque([zero])
    while todo:
        u=todo.popleft()
        for s in S:
            v=add(u,s)
            if v not in D:D[v]=D[u]+1;todo.append(v)
    assert len(D)==len(V)
    diam=max(D.values()); assert diam==len(expected[0])
    K={v for v in V if D[v] in (0,diam)}
    assert len(K)==expected_r and all(add(x,y) in K for x in K for y in K)
    layerhist=Counter();total=Counter()
    for t in V:
        d=D[t]
        if d==0:continue
        cnt=Counter(D[add(t,s)] for s in S)
        assert cnt[d-1]==expected[1][d-1]
        assert cnt[d+1]==(expected[0][d] if d<diam else 0)
        ML=[s for s in S if D[sub(s,t)]==d];MR=[add(t,s) for s in S if D[add(t,s)]==d]
        PL=[s for s in S if D[sub(s,t)]==d+1];PR=[add(t,s) for s in S if D[add(t,s)]==d+1]
        E=lambda u,v:D[sub(u,v)]==d-1
        Z=lambda u,v:D[sub(u,v)]==d
        J=lambda u,v:D[sub(u,v)]==d+1
        el,er,em=match(ML,MR,E);zl,zr,zm=match(PL,PR,Z)
        jl,jr,jm=match([u for u in PL if u not in zl],[v for v in PR if v not in zr],J)
        total.update({"pairs":1,"E":em,"Z":zm,"J":jm})
        layerhist[(d,len(ML),em,len(PL),zm,jm)]+=1
        assert zm==len(PL)==len(PR)
    print('n',len(V),'k',len(S),'diam',diam,'r',len(K),'stats',dict(total))
    print('layers',dict(sorted(layerhist.items())))
    return total,layerhist

def main():
    H=conference_columns()
    H11=H[:-1]
    t,h=check(H11,((22,20,18,2,1),(1,2,9,20,22)),3)
    assert t=={"pairs":728,"E":5302,"Z":5324,"J":0}
    H10=[v[:4]+v[5:] for v in H11[:-1]]
    t,h=check(H10,((20,18,4,1),(1,2,18,20)),3)
    assert t=={"pairs":242,"E":2540,"Z":1120,"J":0}
    print('PASS: all literal witness supports in both Golay antipodal covers')

if __name__=='__main__':main()
