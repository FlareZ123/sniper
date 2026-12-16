"""All-order six-mark four-part projection certificate, characteristics 2,3,5.
Uses the exact local algebra and finite-field row operations of gt6_badprime_edge82.
"""
import itertools as it
import numpy as np
import sys
from gt6_badprime_edge82 import P,N,E,idx,swap,mul,local_basis,BitRows

def add(*v):return tuple(map(sum,zip(*v)))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def le(x,y):return all(a<=b for a,b in zip(x,y))
def cycles(g):
    seen=set();c=[]
    for i in range(6):
        if i not in seen:
            t=[];j=i
            while j not in seen:seen.add(j);t.append(j);j=g[j]
            c.append(tuple(sorted(t)))
    return tuple(c)
SUP={}
for g in P:SUP.setdefault(cycles(g),[]).append(g)
INV={g:tuple(g.index(i) for i in range(6)) for g in P}
CONJ={t:{g:mul(mul(t,g),t) for g in P} for t in (swap(*e) for e in E)}

# a=3+x, b=a+y, c=b+1+z, d=c+w; x,y,z,w are nonnegative.
T=((3,1,0,0,0),(3,1,1,0,0),(4,1,1,1,0),(4,1,1,1,1))
ONE=(1,0,0,0,0)

def earlier(lam,t):
    if len(lam)!=len(t):return len(lam)<len(t)
    # Match distinct output parts to a target prefix componentwise <=, with
    # a strictly smaller constant at one matched part. Sorting the matched
    # parts can only decrease the corresponding initial order statistics.
    def rec(rem,i):
        if not rem:return False
        for j,b in enumerate(rem):
            if le(b,t[i]):
                if b[0]<t[i][0]:return True
                if rec(rem[:j]+rem[j+1:],i+1):return True
        return False
    return rec(list(lam),0)

def groups(j):
    a=list(T);a[0]=sub(a[0],ONE);a[j]=sub(a[j],ONE)
    arcs=tuple(sorted(a+[ONE,ONE]));assert all(v[0]>0 and min(v)>=0 for v in arcs)
    assert add(*arcs)==add(*T)
    out={}
    for s,gs in SUP.items():
        if len(s)==6:continue # identity term cancels under relabeling
        lam=tuple(sorted(add(*(arcs[i] for i in b)) for b in s))
        out.setdefault(lam,[]).extend(gs)
    target=tuple(sorted(T));assert target in out
    later=[(lam,gs) for lam,gs in out.items() if lam!=target and not earlier(lam,T)]
    return [gs for lam,gs in sorted(later)]+[out[target]]

def cert(p):
    A=local_basis(p);R=BitRows(p,76)
    # B[g] is the coefficient matrix of right multiplication by g.
    B={g:A[:,[idx[mul(x,INV[g])] for x in P]].T.astype(np.int16) for g in P}
    def total(gs):return np.sum([B[g] for g in gs],axis=0,dtype=np.int16)
    expected={2:[32,44,64],3:[24,56,64],5:[24,56,64]}[p]
    for j in range(3):
        G=groups(j);n=76*len(G);Q=BitRows(p,n);base=[total(g) for g in G]
        for t,C in CONJ.items():
            M=np.hstack([(total([C[g] for g in gs])-b)%p for gs,b in zip(G,base)])
            for row in M:
                if row.any():Q.insert(Q.encode(row))
        proj=[Q.decode(Q.B[i])[-76:] for i in sorted(Q.B) if i>=n-76]
        assert len(proj)==expected[j],(p,j,len(proj))
        for row in proj:R.insert(R.encode(row))
        print('p=%d split=%d groups=%d projected=%d combined=%d'%(p,j,len(G),len(proj),len(R.B)),flush=True)
    assert len(R.B)==64
    print('PASS p=%d: 64 independent constraints on every (a,b,c,d), a>=3, b<c'%(p,),flush=True)

if __name__=='__main__':
    for p in ([int(sys.argv[1])] if len(sys.argv)>1 else [2,3,5]):cert(p)
