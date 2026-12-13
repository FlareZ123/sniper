#!/usr/bin/env python3
"""Exact diagnostics for single-separator coupled transfer theorem, Agent 43."""
from collections import Counter
from itertools import product
from math import lcm
from random import Random


def mul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def ident(n):
    return [[int(i==j) for j in range(n)] for i in range(n)]


def power(A,k):
    R=ident(len(A))
    while k:
        if k&1: R=mul(R,A)
        k//=2
        if k: A=mul(A,A)
    return R


def reachable(P, seed, reverse=False):
    if reverse: P=list(map(list,zip(*P)))
    seen=set(seed); todo=list(seen)
    while todo:
        i=todo.pop()
        for j,v in enumerate(P[i]):
            if v and j not in seen: seen.add(j);todo.append(j)
    return seen


def trim(P,B,E):
    active=sorted(reachable(P,[j for j in range(len(P)) if any(row[j] for row in B)]) &
                  reachable(P,[i for i,row in enumerate(E) if any(row)],True))
    return [[P[i][j] for j in active] for i in active],[[row[j] for j in active] for row in B],[E[i][:] for i in active]


def cycle_period(P):
    """Return lcm of cycle lengths; reject an SCC with exponential growth."""
    todo=set(range(len(P))); p=1
    while todo:
        i=min(todo); C=reachable(P,[i]) & reachable(P,[i],True)
        todo-=C
        if len(C)==1 and P[i][i]==0: continue
        if any(sum(P[u][v] for v in C)!=1 for u in C): return None
        p=lcm(p,len(C))
    return p


def classify(P,B,E):
    """Finite exact tests. Return (growth, BI, rectangular, CFP, p, D, G, C)."""
    m=len(B); P,B,E=trim(P,B,E); n=len(P)
    zero=[[0]*m for _ in range(m)]
    if not n: return (True,True,True,True,1,0,[zero],[])
    p=cycle_period(P)
    if p is None: return (False,None,False,False,None,None,None,None)
    H=lambda d:mul(mul(B,power(P,d)),E)
    H0=H(0)
    if any(H0[s][t]!=H0[t][s] for s,t in product(range(m),repeat=2)):
        return (True,False,False,False,p,n,None,None)
    # n consecutive zeros of difference suffice by Cayley-Hamilton.
    if any(H(d+p)!=H(d) for d in range(n,2*n)):
        return (True,False,False,False,p,n,None,None)
    G=[H(n+(r-n)%p) for r in range(p)]
    if any(G[r][s][t]!=G[-r%p][t][s] for r in range(p) for s,t in product(range(m),repeat=2)):
        return (True,False,False,False,p,n,G,None)
    C=[[[H(d)[s][t]-G[d%p][s][t] for t in range(m)] for s in range(m)] for d in range(n)]
    rect=all(x>=0 for M in C for row in M for x in row)
    cfp=rect and all(x==0 for M in C for row in M for x in row)
    return (True,True,rect,cfp,p,n,G,C)


def H_table(P,B,E,maxd):
    out=[]; R=B
    for _ in range(maxd+1):
        out.append(mul(R,E));R=mul(R,P)
    return out


def by_pairs(w,H):
    data=[]; r=0
    for s in w:
        if s==-1:r+=1
        else:data.append((r,s))
    return sum(H[b-a][s][t] for j,(b,t) in enumerate(data) for a,s in data[:j])


def by_matrix(w,P,B,E):
    n=len(P); state=[0]*n; out=0
    for s in w:
        if s==-1: state=mul([state],P)[0]
        else:
            out+=sum(state[i]*E[i][s] for i in range(n))
            state=[x+y for x,y in zip(state,B[s])]
    return out


def baseline_and_corrections(w,p,G,C):
    blocks=[Counter()]
    for s in w:
        if s==-1:blocks.append(Counter())
        else:blocks[-1][s]+=1
    phase=Counter()
    for i,counts in enumerate(blocks):
        for s,v in counts.items():phase[i%p,s]+=v
    pairs=sorted(phase)
    F=0
    for i,(r,s) in enumerate(pairs):
        a=phase[r,s]
        F+=G[0][s][s]*a*(a-1)//2
        for q,t in pairs[i+1:]:F+=G[(q-r)%p][s][t]*a*phase[q,t]
    if C:
        for block in blocks:
            for i,s in enumerate(sorted(block)):
                a=block[s];F+=C[0][s][s]*a*(a-1)//2
                for t in sorted(block)[i+1:]:F+=C[0][s][t]*a*block[t]
    for d in range(1,len(C)):
        for i in range(len(blocks)-d):
            F+=sum(C[d][s][t]*a*b for s,a in blocks[i].items() for t,b in blocks[i+d].items())
    return F


def run_mixed_swap(H,s,t,D,M,q,r,h):
    """Literal words, change first logical data runs of two different factors."""
    def W(a=0,b=0):
        first=[s]*(h*(1+a))+[-1]*D+[t]*(h*(1+b))+[-1]*(M-D)
        unit=[s]*h+[-1]*D+[t]*h+[-1]*(M-D)
        return first+unit*(q-1)
    w=W(); delta=[]
    for a,b in [(0,0),(1,0),(0,1),(1,1)]:
        u,v=W(a,0),W(0,b)
        delta.append(by_pairs(w*r+u+w*r+v+w*r,H)-by_pairs(w*r+v+w*r+u+w*r,H))
    assert delta[3]-delta[2]-delta[1]+delta[0]==h*h*(H[(r+1)*M*q+D][s][t]-H[(r+1)*M*q-D][t][s])


def bundle_coefficient(H,s,t,d,M):
    """Cross-role finite differences in same vs two different bundles."""
    def val(a,b,c,f):
        return by_pairs([s]*a+[-1]*d+[t]*b+[-1]*(M-d)+[s]*c+[-1]*d+[t]*f,H)
    def diff(roles):
        X=[2]*4
        base=val(*X); X[roles[0]]+=1; a=val(*X)
        X[roles[0]]-=1; X[roles[1]]+=1; b=val(*X)
        X[roles[0]]+=1
        return val(*X)-a-b+base
    return diff((0,1)),diff((0,3))


def random_polynomial_matrix(rng,n):
    P=[[0]*n for _ in range(n)];start=0;components=[]
    while start<n:
        k=rng.randrange(1,min(3,n-start)+1)
        C=list(range(start,start+k));start+=k;components.append(C)
        if k>1 or rng.randrange(3):
            for i,u in enumerate(C): P[u][C[(i+1)%k]]=1
    for i,C in enumerate(components):
        for D in components[i+1:]:
            for u,v in product(C,D):
                if rng.randrange(5)==0:P[u][v]=rng.randrange(1,3)
    return P


def main():
    # Exact examples: (P, B, E, expected (growth, BI, rectangular, CFP))
    cases=[
        ([[1]],[[1]],[[1]],(True,True,True,True)),
        ([[0]],[[1]],[[1]],(True,True,True,False)),
        ([[0,1],[0,1]],[[1,0]],[[0],[1]],(True,True,False,False)),
        ([[0,1],[0,0]],[[1,0],[0,0]],[[0,0],[0,1]],(True,True,True,False)),
        ([[0,1],[1,0]],[[1,0]],[[1],[0]],(True,True,True,True)),
        ([[0,1,0],[0,0,1],[0,0,1]],[[1,0,0]],[[1],[0],[1]],(True,True,False,False)),
        ([[1,1],[0,1]],[[1,0]],[[0],[1]],(True,False,False,False)),
        ([[0,1,0],[0,0,1],[1,0,0]],[[1,0,0]],[[0],[1],[0]],(True,False,False,False)),
        ([[0,1,0],[0,0,1],[1,0,0]],ident(3),ident(3),(True,True,True,True)),
        ([[2]],[[1]],[[1]],(False,None,False,False)),
        ([[2,0],[0,1]],[[0,1]],[[0],[1]],(True,True,True,True)),
    ]
    rng=Random(43); matrix_trials=decomp_trials=swap_trials=cone_trials=0
    for P,B,E,want in cases:
        got=classify(P,B,E);assert got[:4]==want,(got,want)
        H=H_table(P,B,E,240)
        for _ in range(300):
            w=[rng.randrange(-1,len(B)) for _ in range(rng.randrange(30))]
            assert by_pairs(w,H)==by_matrix(w,P,B,E); matrix_trials+=1
            if got[1]:
                assert by_pairs(w,H)==baseline_and_corrections(w,got[4],got[6],got[7]);decomp_trials+=1
        if got[0]:
            for _ in range(80):
                M=rng.randrange(1,7);D=rng.randrange(M);q=rng.randrange(1,4);r=rng.randrange(1,4);h=rng.randrange(1,3)
                s,t=rng.randrange(len(B)),rng.randrange(len(B))
                run_mixed_swap(H,s,t,D,M,q,r,h);swap_trials+=1
        if got[1]:
            p,n,G,C=got[4:];
            for d in range(n):
                M=((n+d+1+p-1)//p)*p
                for s,t in product(range(len(B)),repeat=2):
                    local,far=bundle_coefficient(H,s,t,d,M)
                    assert local==H[d][s][t] and far==G[d%p][s][t] and local-far==C[d][s][t]
                    cone_trials+=1
    poly_trials=bounded_trials=0
    for _ in range(400):
        n=rng.randrange(1,8);m=rng.randrange(1,4);P=random_polynomial_matrix(rng,n)
        B=[[rng.randrange(2) for _ in range(n)] for _ in range(m)]
        E=[[rng.randrange(2) for _ in range(m)] for _ in range(n)]
        got=classify(P,B,E);assert got[0]
        p=cycle_period(P);H=H_table(P,B,E,n+(n+4)*p)
        # Verify exact nth forward differences on each residue.
        for r in range(p):
            seq=[H[n+r+k*p] for k in range(n+3)]
            for _j in range(n):
                seq=[[[Y[s][t]-X[s][t] for t in range(m)] for s in range(m)] for X,Y in zip(seq,seq[1:])]
            assert all(x==0 for M in seq for row in M for x in row);poly_trials+=1
        if got[1]:
            for _ in range(30):
                w=[rng.randrange(-1,m) for _ in range(rng.randrange(40))]
                H2=H_table(P,B,E,len(w))
                assert by_pairs(w,H2)==baseline_and_corrections(w,got[4],got[6],got[7]);bounded_trials+=1
    print('examples',len(cases),'matrix/pairs',matrix_trials,'signed decomposition',decomp_trials,'mixed swap',swap_trials,'local/far cone',cone_trials,'quasipolynomial',poly_trials,'random bounded decomposition',bounded_trials)

if __name__=='__main__':main()
