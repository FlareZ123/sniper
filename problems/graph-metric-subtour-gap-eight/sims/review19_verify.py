from collections import deque, Counter
from fractions import Fraction
from math import lcm
import numpy as np
from scipy.optimize import linprog
E=[(i,j) for j in range(1,8) for i in range(j)]
C=np.array([[int(bool(s>>i&1)!=bool(s>>j&1)) for i,j in E] for s in range(2,256,2)],dtype=np.int64)
def tour(adj):
    q=deque([(0,1,0)]); seen={(0,1)}
    while q:
        v,s,d=q.popleft()
        if v==0 and s==255:return d
        for w in adj[v]:
            k=(w,s|1<<w)
            if k not in seen:seen.add(k);q.append((*k,d+1))
    raise AssertionError('disconnected')
def lower(mask):
    ix=[k for k in range(28) if mask>>k&1]
    A=C[:,ix]
    r=linprog(-2*np.ones(len(C)),A_ub=A.T,b_ub=np.ones(len(ix)),bounds=(0,None),method='highs')
    assert r.success
    z=[Fraction(float(v)).limit_denominator(10000) for v in r.x]
    s=lcm(*(v.denominator for v in z)); w=[int(v*s) for v in z]
    assert all(v>=0 for v in w)
    assert all(sum(w[k] for k in range(len(C)) if A[k,j])<=s for j in range(len(ix)))
    return Fraction(2*sum(w),s),s,w
def primal_check(adj):
    D=[]
    for i in range(8):
        d={i:0};q=deque([i])
        while q:
            v=q.popleft()
            for w in adj[v]:
                if w not in d:d[w]=d[v]+1;q.append(w)
        D.append(d)
    x={tuple(sorted(map(int,k))):2 for k in ['23','14','05','46','27']}
    x.update({tuple(sorted(map(int,k))):1 for k in ['01','35','36','56','07','17']})
    assert all(sum(v for e,v in x.items() if i in e)==4 for i in range(8))
    assert all(sum(x.get(e,0)*int(c[k]) for k,e in enumerate(E))>=4 for c in C)
    assert sum(D[i][j]*v for (i,j),v in x.items())==18
def main():
    hist=Counter(); winners=[]; pool=set(); maxden=0
    for line in open('graphs.txt'):
        m=int(line); adj=[[] for _ in range(8)]
        for k,(i,j) in enumerate(E):
            if m>>k&1:adj[i].append(j);adj[j].append(i)
        T=tour(adj)
        if T==8:L=Fraction(8)
        else:
            L,s,w=lower(m);maxden=max(maxden,s)
            pool.add((s,tuple((k,v) for k,v in enumerate(w) if v)))
        assert 10*L>=9*T,(m,T,L)
        hist[T/L]+=1
        if 10*L==9*T:
            assert m in (16516256,150733984)
            primal_check(adj)
            winners.append((m,T,str(L)))
    assert sum(hist.values())==11117
    print('ratio histogram (tour/certified lower)',sorted(hist.items()),flush=True)
    print('winners',winners,'max denominator',maxden,'distinct cut packings',len(pool),flush=True)
    assert len(winners)==2
if __name__=='__main__':main()
