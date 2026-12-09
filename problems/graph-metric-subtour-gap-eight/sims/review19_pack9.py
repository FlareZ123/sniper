from collections import Counter, deque
from fractions import Fraction
from math import lcm
import networkx as nx
import numpy as np
from scipy.optimize import linprog
import hashlib

def matrices(n):
    E=[(i,j) for j in range(1,n) for i in range(j)]
    C=np.array([[int(bool(s>>i&1)!=bool(s>>j&1)) for i,j in E] for s in range(2,1<<n,2)],dtype=np.int64)
    return E,C

def lower(E,C,mask):
    ix=[k for k in range(len(E)) if mask>>k&1]; A=C[:,ix]
    r=linprog(-2*np.ones(len(C)),A_ub=A.T,b_ub=np.ones(len(ix)),bounds=(0,None),method='highs')
    assert r.success
    z=[Fraction(float(v)).limit_denominator(10000) for v in r.x]
    s=lcm(*(v.denominator for v in z));w=[int(v*s) for v in z]
    assert all(v>=0 for v in w)
    assert all(sum(w[k] for k in range(len(C)) if A[k,j])<=s for j in range(len(ix)))
    return Fraction(2*sum(w),s)

def small():
    for n in range(2,8):
        h=Counter(); E,C=matrices(n)
        for g in nx.graph_atlas_g():
            if len(g)!=n or not nx.is_connected(g) or (n>2 and not nx.is_biconnected(g)):continue
            q=deque([(0,1,0)]);seen={(0,1)}
            while q:
                v,s,T=q.popleft()
                if v==0 and s==(1<<n)-1:break
                for j in g[v]:
                    k=(j,s|1<<j)
                    if k not in seen:seen.add(k);q.append((*k,T+1))
            m=sum(1<<k for k,e in enumerate(E) if g.has_edge(*e))
            L=Fraction(n) if T==n else lower(E,C,m)
            h[T/L]+=1
        assert max(h)<Fraction(10,9)
        print(n,sorted(h.items()),flush=True)

def primal(E,C,m):
    # Doubled primal weights, listed as two-digit edge labels.
    witnesses={
        6915429024: ('23 14 25 16 07 08','34 56 57 67 38 48'),
        15491027080: ('03 14 25 26 17 08','45 36 37 67 48 58'),
        28425143584: ('23 24 05 16 17 08','45 36 47 57 38 68'),
        41275167392: ('23 14 25 16 07 08','34 56 57 67 38 48'),
    }
    one,half=witnesses[m]
    w={tuple(map(int,e)):2 for e in one.split()}
    w.update({tuple(map(int,e)):1 for e in half.split()})
    assert all(m>>E.index(e)&1 for e in w)
    assert all(sum(v for e,v in w.items() if i in e)==4 for i in range(9))
    assert all(sum(w.get(e,0)*int(c[k]) for k,e in enumerate(E))>=4 for c in C)
    assert sum(w.values())==18

def nine():
    E,C=matrices(9); h=Counter(); winners=[]
    data=open('candidates9.txt','rb').read()
    assert hashlib.sha256(data).hexdigest()=='d2103ac943eb0635459ff451d88c7000e5009884b564acd0fe1a98e1d296bd1e'
    for line in data.splitlines():
        m,T=map(int,line.split())
        L=max(Fraction(9),lower(E,C,m))
        assert 10*L>=9*T
        h[T/L]+=1
        if 10*L==9*T:
            assert T==10 and L==9
            primal(E,C,m)
            winners.append(m)
    assert h=={Fraction(1):15877,Fraction(20,19):1094,Fraction(11,10):8,Fraction(10,9):4}
    assert winners==[6915429024,15491027080,28425143584,41275167392]
    print('non-Hamiltonian two-connected certified ratios',sorted(h.items()))
    print('winners',winners)

if __name__=='__main__':
    small()
    nine()
