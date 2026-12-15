#!/usr/bin/env python3
"""Exact split-complete C6-free graph encoding. Standard library only."""
import argparse
import itertools as it
import math
from pathlib import Path


def trails(n):
    # Six distinct groups: rotation fixed at min, reversal at second<last.
    for S in it.combinations(range(n),6):
        for r in it.permutations(S[1:]):
            if r[0]<r[-1]:yield (S[0],)+r
    # Five groups: the repeated group is the start of two triangles.
    for i in range(n):
        for S in it.combinations((v for v in range(n) if v!=i),4):
            for a,b,c,d in it.permutations(S):
                t=(a,b,c,d)
                if t==min(t,(c,d,a,b),(d,c,b,a),(b,a,d,c)):
                    yield (i,a,b,i,c,d)


def canonical(v):
    return min(*(v[k:]+v[:k] for k in range(6)),*(v[::-1][k:]+v[::-1][:k] for k in range(6)))


def brute_trails(n):
    # Independent exhaustive projected-walk enumeration, used only in selftest.
    for v in it.product(range(n),repeat=6):
        if any(v[k]==v[(k+1)%6] for k in range(6)):continue
        if any(v.count(i)>2 for i in set(v)):continue
        if len({tuple(sorted((v[k],v[(k+1)%6]))) for k in range(6)})!=6:continue
        if canonical(v)==v:yield v


def encode(n,d,sym=True):
    assert 4<=n<=12 and n//2<=d<n
    nv=0; C=[]
    def var():
        nonlocal nv
        nv+=1;return nv
    p={(i,j):var() for i in range(n) for j in range(n) if i!=j}
    q={(i,j,k):var() for i in range(n) for j,k in it.combinations((v for v in range(n) if v!=i),2)}
    def Q(i,j,k):return q[i,min(j,k),max(j,k)]
    for (i,j,k),v in q.items():
        a,b=p[i,j],p[i,k]
        C.extend([(v,a,b),(v,-a,-b),(-v,a,-b),(-v,-a,b)])
    # Group 0 contains a max-degree port 0, with its d incident groups 1..d.
    # Each other group's port0 is the port attached to group 0.
    for j in range(1,n):
        C += [(p[0,j] if j>d else -p[0,j],),(-p[j,0],)]
    T={};lo=n-1-d;hi=min(d,n-2);L=n-2
    for i in range(1,n):
        row=[p[i,j] for j in range(n) if j not in (i,0)]
        # lo <= number of ones <= hi. Sum of two port degrees is n-1.
        for S in it.combinations(row,hi+1):C.append(tuple(-x for x in S))
        for S in it.combinations(row,L-lo+1):C.append(S)
        if sym:
            # Exact unary thresholds only on the variable part of the range.
            for k in range(lo+1,hi+1):
                t=T[i,k]=var()
                for S in it.combinations(row,k):C.append((t,*(-x for x in S)))
                for S in it.combinations(row,L-k+1):C.append((-t,*S))
    # Safe canonical ordering inside the two blocks preserving group0 row.
    # First compare numbers of ones; if tied compare upper-triangle column
    # entries from preceding groups. A lex-minimal relabeling satisfies this.
    def lex_leq(A,B):
        prefix=None
        for k,(a,b) in enumerate(zip(A,B)):
            g=() if prefix is None else (-prefix,)
            C.append((*g,-a,b))
            if k+1==len(A):break
            r=var()
            if prefix is not None:C.append((-r,prefix))
            C.extend([(-r,-a,b),(-r,a,-b),(r,*g,a,b),(r,*g,-a,-b)])
            prefix=r
    if sym:
        for j in range(1,n-1):
            k=j+1
            if j==d:continue
            A=[T[j,r] for r in range(lo+1,hi+1)]
            B=[T[k,r] for r in range(lo+1,hi+1)]
            for i in range(1,j):
                A.extend([p[i,j],p[j,i]]);B.extend([p[i,k],p[k,i]])
            lex_leq(A,B)
    shape={};cycleclauses=set()
    for v in trails(n):
        cl=[-Q(v[k],v[k-1],v[(k+1)%6]) for k in range(6)]
        for i in set(v):
            pos=[k for k in range(6) if v[k]==i]
            if len(pos)==2:cl.append(Q(i,v[pos[0]-1],v[pos[1]-1]))
        cl=tuple(sorted(set(cl)));assert all(-x not in cl for x in cl)
        cycleclauses.add(cl);shape[len(set(v))]=shape.get(len(set(v)),0)+1
    assert shape.get(5,0)==6*n*math.comb(n-1,4)
    assert shape.get(6,0)==60*math.comb(n,6)
    assert len(cycleclauses)==sum(shape.values())
    C.extend(sorted(cycleclauses))
    return p,nv,C,shape


def graph_from_model(n,p,model):
    g=[set() for _ in range(2*n)]
    for i,j in it.combinations(range(n),2):
        a=2*i+(p[i,j] in model);b=2*j+(p[j,i] in model)
        g[a].add(b);g[b].add(a)
    return g


def literal_cycle(g):
    def dfs(s,v,path):
        if len(path)==6:return tuple(path) if s in g[v] else None
        for w in sorted(g[v]):
            if w<=s or w in path:continue
            ans=dfs(s,w,path+[w])
            if ans is not None:return ans
        return None
    for s in range(len(g)):
        ans=dfs(s,s,[s])
        if ans is not None:return ans
    return None


W9=[(0,2),(0,4),(0,6),(0,8),(0,10),(1,12),(1,14),(1,16),(2,4),(2,6),(2,9),(3,11),(3,12),(3,15),(3,17),(4,6),(4,9),(5,11),(5,12),(5,15),(5,17),(6,14),(6,16),(7,8),(7,10),(7,13),(8,10),(8,13),(8,15),(9,17),(10,13),(10,15),(11,17),(12,14),(12,16),(14,16)]

def check_graph(n,edges):
    assert len(edges)==math.comb(n,2)
    assert {tuple(sorted((u//2,v//2))) for u,v in edges}==set(it.combinations(range(n),2))
    g=[set() for _ in range(2*n)]
    for u,v in edges:
        assert 0<=u<v<2*n
        g[u].add(v);g[v].add(u)
    assert literal_cycle(g) is None
    return g


def selftest():
    for n in range(4,8):
        a={canonical(v) for v in trails(n)};b=set(brute_trails(n));assert a==b,(n,len(a),len(b))
        print('independent trail cover',n,len(a))
    g=check_graph(9,W9);assert max(map(len,g))==5
    print('SAT_LITERAL_GRAPH t=9',W9)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('n',type=int,nargs='?');ap.add_argument('d',type=int,nargs='?');ap.add_argument('cnf',type=Path,nargs='?');ap.add_argument('--model',type=Path);ap.add_argument('--no-sym',action='store_true');ap.add_argument('--selftest',action='store_true');a=ap.parse_args()
    if a.selftest:selftest();return
    p,nv,C,shape=encode(a.n,a.d,not a.no_sym)
    print('n,d',a.n,a.d,'vars',nv,'clauses',len(C),'trail counts',shape,flush=True)
    if a.model:
        vals={int(t) for line in a.model.read_text().splitlines() if line.startswith('v ') for t in line.split()[1:] if int(t)}
        assert all((v in vals)^(-v in vals) for v in range(1,nv+1))
        assert all(any(v in vals for v in c) for c in C)
        g=graph_from_model(a.n,p,vals)
        assert max(map(len,g))==a.d
        E=[(i,j) for i in range(2*a.n) for j in sorted(g[i]) if i<j];check_graph(a.n,E)
        print('SAT_LITERAL_GRAPH',E)
    else:
        with a.cnf.open('w') as f:
            f.write(f'p cnf {nv} {len(C)}\n')
            for c in C:f.write(' '.join(map(str,c))+' 0\n')

if __name__=='__main__':main()
