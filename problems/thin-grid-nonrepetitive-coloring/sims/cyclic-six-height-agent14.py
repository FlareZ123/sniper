#!/usr/bin/env python3
"""Finite morphism certificate and independent direct pair-component replay."""
from itertools import product

W=('0240315240253153','0240253152403153','0241531524024153')
PHI=(0,1,0,-1,0,1,0)

def sf(s):
    return all(s[i:i+p]!=s[i+p:i+2*p] for p in range(1,len(s)//2+1) for i in range(len(s)-2*p+1))

def words(n):
    if n==0:yield ();return
    for w in words(n-1):
        for a in range(3):
            v=w+(a,)
            if all(v[-j:]!=v[-2*j:-j] for j in range(1,len(v)//2+1)):yield v

def morphism_certificate():
    L=len(W[0]); assert all(len(w)==L for w in W)
    P=S=0
    for i,j in product(range(3),repeat=2):
        if i==j:continue
        P=max(P,next(k for k in range(L) if W[i][k]!=W[j][k]))
        S=max(S,next(k for k in range(L) if W[i][-1-k]!=W[j][-1-k]))
        for w in W:
            assert all((W[i]+W[j])[k:k+L]!=w for k in range(1,L))
    assert P==S==4 and P+S<L
    counts=[]
    for n in range(1,6):
        ws=list(words(n));counts.append(len(ws))
        assert all(sf(''.join(W[c] for c in w)) for w in ws)
    assert counts==[3,6,12,18,30]
    for w in W:
        d=[(int(y)-int(x))%6 for x,y in zip(w,w[1:]+w[:1])]
        assert w[0]=='0' and w[-1]=='3' and d[-1]==3
        runs=d[:-1];runs=''.join(map(str,runs)).split('3')
        assert len(runs)==4
        assert all(2<=len(r)<=4 and set(r)=={str(2 if i%2==0 else 4)} for i,r in enumerate(runs))
    print('morphism: PASS',sum(counts),'squarefree words through length 5; maximum common prefix/suffix',P,S)

def component_check(s,phi=PHI):
    m=len(phi);n=len(s);N=m*n
    colors=[(int(c)+r)%6 for c in s for r in phi]
    adj=[[] for _ in range(N)]
    for c in range(n):
        for r in range(m):
            for d,e in [(c-1,r),(c+1,r),(c,r-1),(c,r+1)]:
                if 0<=d<n and 0<=e<m:adj[c*m+r].append(d*m+e)
    groups=[[] for _ in range(6)]
    for v,c in enumerate(colors):groups[c].append(v)
    # Full ordered-pair graph; independent of the run argument.
    todo={(u,v) for g in groups for u in g for v in g if u!=v}
    count=0
    while todo:
        Q=[todo.pop()];A=set();B=set()
        for u,v in Q:
            A.add(u);B.add(v)
            for x in adj[u]:
                for y in adj[v]:
                    if (x,y) in todo:todo.remove((x,y));Q.append((x,y))
        assert not any(set(adj[u])&B for u in A),(s,Q)
        count+=1
    if m==3 and len(set(phi))==3:
        for v in range(N):
            ns={v}|set(adj[v]);assert len({colors[x] for x in ns})==len(ns)
    return count

def main():
    morphism_certificate()
    count=components=0
    for n in range(1,6):
        for w in words(n):
            s=''.join(W[c] for c in w)
            components+=component_check(s);count+=1
    print('full width-7 strips: PASS',count,components,'ordered components')
    w='0';M={'0':'012','1':'02','2':'1'}
    for _ in range(5):w=''.join(M[c] for c in w)
    assert sf(w)
    s=''.join(W[int(c)] for c in w)
    assert sf(s)
    print('long strip:',len(s),'columns',component_check(s),'components')
    print('3-row walk variant:',component_check(s,(-1,0,1)),'components and square properness')
if __name__=='__main__':main()
