#!/usr/bin/env python3
"""Exact direct pair-component replay for alternating 3/4-palette strips.
The all-length proof is analytic; this is an independent finite regression.
"""
from itertools import product

PHI=(0,1,0,-1,0,1,0)

def squarefree_words(n):
    if n==0:
        yield ()
        return
    for w in squarefree_words(n-1):
        for a in range(3):
            v=w+(a,)
            if all(v[-j:]!=v[-2*j:-j] for j in range(1,len(v)//2+1)):
                yield v

def components(colors,adj):
    groups={}
    for i,c in enumerate(colors):groups.setdefault(c,[]).append(i)
    S={(u,v) for group in groups.values() for u in group for v in group if u!=v}
    count=0
    while S:
        Q=[S.pop()];A=set();B=set()
        for u,v in Q:
            A.add(u);B.add(v)
            for x in adj[u]:
                for y in adj[v]:
                    if (x,y) in S:
                        S.remove((x,y));Q.append((x,y))
        assert not any(set(adj[u])&B for u in A),(Q,A,B)
        count+=1
    return count

def row_components(phi):
    S={(r,s) for r in range(len(phi)) for s in range(r+1,len(phi)) if phi[r]==phi[s]}
    out=[]
    while S:
        Q=[S.pop()]
        for r,s in Q:
            for a,b in product((r-1,r+1),(s-1,s+1)):
                if (a,b) in S:S.remove((a,b));Q.append((a,b))
        assert max(r for r,s in Q)+1<min(s for r,s in Q)
        out.append(tuple(sorted(Q)))
    return sorted(out)

def check_strip(word,phase=0,cyclic=False):
    n=2*len(word);m=len(PHI);colors=[];adj=[[] for _ in range(m*n)]
    for c in range(n):
        for r,f in enumerate(PHI):
            colors.append(4+(f+word[c//2])%3 if c%2 else (f+2*((c//2+phase)%2))%4)
            for d,e in [(c-1,r),(c+1,r),(c,r-1),(c,r+1)]:
                if cyclic:d%=n
                if 0<=d<n and 0<=e<m:adj[c*m+r].append(d*m+e)
    return components(colors,adj)

def main():
    print('row components (r<s):',row_components(PHI))
    ncases=nc=cycases=cyc=0
    for l in range(1,11):
        for w in squarefree_words(l):
            for phase in (0,1):nc+=check_strip(w,phase);ncases+=1
            if l>=2 and l%2==0 and all((w+w)[i:i+j]!=(w+w)[i+j:i+2*j] for i in range(l) for j in range(1,l//2+1)):
                cyc+=check_strip(w,0,True);cycases+=1
    print('PASS:',ncases,'linear strips,',nc,'pair components;',cycases,'cyclic strips,',cyc,'pair components')
    w='0';M={'0':'012','1':'02','2':'1'}
    for _ in range(7):w=''.join(M[c] for c in w)
    assert all(w[i:i+j]!=w[i+j:i+2*j] for i in range(len(w)) for j in range(1,(len(w)-i)//2+1))
    w=tuple(map(int,w));print('Thue long strip:',len(w),'letters,',check_strip(w),'pair components')
if __name__=='__main__':main()
