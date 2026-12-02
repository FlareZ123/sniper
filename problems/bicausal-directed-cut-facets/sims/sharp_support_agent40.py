#!/usr/bin/env python3
"""Exact sixth-scaled cut certificates and transportation splices, stdlib only."""
from collections import Counter
from fractions import Fraction

B4 = {(0,1):3,(1,0):3,(2,3):3,(3,2):3,(0,2):3,(1,3):3,(2,1):3,(3,0):3}
B5 = {(0,1):2,(0,3):4,(1,2):2,(1,3):2,(1,4):2,(2,0):2,(2,4):4,
      (3,0):2,(3,2):4,(4,0):2,(4,1):4}
B6 = {(0,2):2,(0,3):2,(0,5):2,(1,0):2,(1,4):4,(2,1):2,(2,4):2,(2,5):2,
      (3,0):4,(3,1):2,(4,2):4,(4,5):2,(5,1):2,(5,3):4}

def check(g):
    V=sorted(set(v for e in g for v in e)); n=len(V); A=list(g); m=len(A)
    assert m==3*n-4
    assert all(sum(w for (u,v),w in g.items() if u==i)==6 and
               sum(w for (u,v),w in g.items() if v==i)==6 for i in V)
    labels={v:i for i,v in enumerate(V)}
    Aidx=[(labels[u],labels[v]) for u,v in A]
    h=Counter(); tight=[]
    for mask in range(1,(1<<n)-1):
        c=[int(bool(mask>>u&1) and not bool(mask>>v&1)) for u,v in Aidx]
        w=sum(c[i]*g[e] for i,e in enumerate(A));h[w]+=1
        if w==6:tight.append(c)
    assert min(h)==6
    M=[list(map(Fraction,row)) for row in tight]; r=0
    for j in range(m):
        p=next((i for i in range(r,len(M)) if M[i][j]),None)
        if p is None:continue
        M[r],M[p]=M[p],M[r]; u=M[r][j];M[r]=[v/u for v in M[r]]
        for i in range(r+1,len(M)):
            if M[i][j]:
                u=M[i][j];M[i]=[a-u*b for a,b in zip(M[i],M[r])]
        r+=1
    assert r==m
    print(f'n={n} support={m} tight={h[6]} rank={r} PASS')
    return h

def shifted(g,shift):return {(u+shift,v+shift):w for (u,v),w in g.items()}
def splice(g,r,h,s):
    def incoming(g,r):return sorted(((w,u) for (u,v),w in g.items() if v==r))
    def outgoing(g,r):return sorted(((w,v) for (u,v),w in g.items() if u==r))
    z={e:w for e,w in g.items() if r not in e};z.update({e:w for e,w in h.items() if s not in e})
    def add(rows,cols):
        a=tuple(w for w,_ in rows);b=tuple(w for w,_ in cols)
        table={((2,4),(2,4)):((0,2),(2,2)),((2,4),(3,3)):((2,0),(1,3)),
               ((3,3),(2,4)):((2,1),(0,3))}[a,b]
        assert tuple(map(sum,table))==a and tuple(map(sum,zip(*table)))==b
        for i,(_,u) in enumerate(rows):
            for j,(_,v) in enumerate(cols):
                if table[i][j]:assert (u,v) not in z;z[u,v]=table[i][j]
    add(incoming(g,r),outgoing(h,s));add(incoming(h,s),outgoing(g,r))
    return z

def family(k,l):
    g=dict(B5);ports=[3,4]; shift=5
    for _ in range(k):
        g=splice(g,ports.pop(),shifted(B5,shift),shift+3)
        ports.append(shift+4);shift+=5
    for _ in range(l):
        g=splice(g,ports.pop(),shifted(B4,shift),shift);shift+=4
    return g

if __name__=='__main__':
    check(B4);assert check(B5)=={6:14,8:4,10:10,12:2}
    assert check(B6)=={6:18,8:6,10:20,12:16,14:2}
    for n in range(7,15):
        k,l=next((k,l) for k in range(n) for l in range(3) if 5+3*k+2*l==n)
        check(family(k,l))
