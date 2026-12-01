"""Exact local S333 exclusion and transfer jets for the paired-cell subcubic family."""
from collections import defaultdict
from itertools import product, combinations

Q=(4,[(0,2),(0,3),(1,2),(1,3)])
A=(9,[(0,7),(0,8),(1,6),(1,8),(2,5),(2,6),(3,5),(3,7),(4,5),(4,8),(6,7)])
B=(8,[(0,5),(0,6),(1,5),(1,6),(2,4),(2,5),(3,4),(4,7),(6,7)])
S=(7,[(4,3),(3,5),(5,6),(5,2),(6,0),(6,1)])

def graph(cells,cycle=False):
    n=sum(c[0] for c in cells); adj=[set() for _ in range(n)]; offs=[]; off=0
    def add(i,j):adj[i].add(j);adj[j].add(i)
    for k,e in cells:
        offs.append(off)
        for i,j in e:add(off+i,off+j)
        off+=k
    for i,j in zip(offs,offs[1:]+([offs[0]] if cycle else [])):
        add(i+2,j);add(i+3,j+1)
    assert max(map(len,adj))<=3
    return adj

def induced_s(adj,t=3):
    checked=0
    for c,N in enumerate(adj):
        if len(N)!=3:continue
        f=sorted(N)
        if any(v in adj[u] for u,v in combinations(f,2)):continue
        arms=[]
        for a in f:
            others=N-{a}
            forbid={c}|others|set().union(*(adj[u] for u in others))
            paths=[(a,)]
            for _ in range(t-1):
                paths=[p+(v,) for p in paths for v in adj[p[-1]]
                       if v not in forbid and v not in p and not (adj[v]&set(p[:-1]))
                       and c not in adj[v]]
            arms.append(paths)
        for aa,bb,cc in product(*arms):
            checked+=1
            ss=[set(x) for x in (aa,bb,cc)]
            if any(u&v or any(adj[x]&v for x in u) for u,v in combinations(ss,2)):continue
            return (c,aa,bb,cc),checked
    return None,checked

def transfer(cell,d):
    n,edges=cell
    m=[[defaultdict(int) for v in range(4)] for u in range(4)]
    for I in range(1<<n):
        if any((I>>i&1) and (I>>j&1) for i,j in edges):continue
        l=I&3;r=(I>>2)&3;k=I.bit_count()
        for u in range(4):
            if l&u:continue
            m[u][r][2*(d-k)+r.bit_count()-u.bit_count()]+=1
    return m

def mul(A,B):
    m=[[defaultdict(int) for v in range(4)] for u in range(4)]
    for i,j,k in product(range(4),repeat=3):
        for a,x in A[i][k].items():
            for b,y in B[k][j].items():m[i][j][a+b]+=x*y
    return m

def power(A,n):
    m=[[{0:1} if i==j else {} for j in range(4)] for i in range(4)]
    for _ in range(n):m=mul(m,A)
    return m

def coef(m,e):return [[a.get(e,0) for a in row] for row in m]
def lead(m):return [[(min(a),a[min(a)]) if a else None for a in row] for row in m]
def minexp(m):return min(k for r in m for p in r for k in p)

if __name__=='__main__':
    for label,cs in [('Q^7',[Q]*7),('Q^3 A Q^3',[Q]*3+[A]+[Q]*3),('Q^3 B Q^3',[Q]*3+[B]+[Q]*3),('Q^3 S Q^3',[Q]*3+[S]+[Q]*3)]:
        h=graph(cs);res,count=induced_s(h)
        print(label,len(h),'witness',res,'triples',count);assert res is None
    q=transfer(Q,2);a=transfer(A,0);b=transfer(B,0);s=transfer(S,4)
    F=mul(mul(mul(a,power(q,3)),b),power(q,3))
    assert minexp(F)==-16
    F=mul(mul(mul(transfer(A,8),power(q,3)),b),power(q,3));H=mul(s,power(q,3))
    assert minexp(F)==0 and minexp(H)==0
    for n,m in [('F',F),('H',H)]:
        print(n,'lead',lead(m))
        for i in range(3):print(n,i,coef(m,i))
    assert coef(F,0)==[[1,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,2]]
    assert coef(F,1)==[[0,0,0,0],[2,0,0,5],[2,0,0,5],[0,2,2,0]]
    assert coef(F,2)==[[25,0,0,28],[0,5,5,0],[0,5,5,0],[36,0,0,41]]
    assert coef(H,0)==[[1,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]
    assert coef(H,1)==[[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,0,0,0]]
    assert coef(H,2)==[[11,0,0,5],[0,0,0,0],[0,0,0,0],[3,0,0,2]]
    print('All exact exclusion and transfer assertions passed.')
