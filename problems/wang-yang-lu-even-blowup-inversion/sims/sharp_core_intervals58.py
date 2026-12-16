#!/usr/bin/env python3
"""Replay the three interval macro forms from A58's 21 core rows.
Usage: python3 sharp_core_intervals58.py sharp_two_saving_cores58.tsv
"""
import sys,functools

def span(vs):
    s={0}
    for v in vs:s|={x^v for x in s}
    return s

def canon(w):
    return min(w[i:]+w[:i] for w in (w,w[::-1]) for i in range(len(w))) if w else ()

def orientations(w,start):
    return set(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(v)) if v[i]==start)

def construct(words,db,J,co):
    m=len(set(words));n=len(words)
    occ=[[j for j,x in enumerate(words) if x==chr(65+i)] for i in range(m)]
    ed=[]
    for i,oc in enumerate(occ):
        for l in range(3):
            a,b=oc[l],oc[(l+1)%3]
            u,v=(db>>(3*i+l))&1,(db>>(3*i+(l+1)%3))&1
            ed.append((a+u,b+1-v,i))
    adj=[[] for _ in range(n+1)]
    for i,(u,v,x) in enumerate(ed):
        adj[u].append(i);adj[v].append(i)
    dummy={};N=m
    for a,c in enumerate(co):
        if c==0 or J>>(c-1)&1:
            dummy[a]=N;N+=1
    used=set();paths=[]
    for k in range(max(co)+1):
        a=co.index(k);w=[]
        while True:
            if a in dummy:w.append(dummy[a])
            ee=[i for i in adj[a] if i not in used]
            if not ee:break
            i=ee[0];used.add(i);u,v,x=ed[i];w.append(x);a=v if u==a else u
            if k and a==co.index(k):break
        paths.append(tuple(w))
    assert len(used)==len(ed)
    Z=[]
    for w in paths[1:]:
        z=0
        for i in w:z^=1<<i
        Z.append(z)
    assert len(span(Z))==16
    return tuple(paths),Z,N

def replace(w,i,z):
    a=w.index(i);return w[:a]+z+w[a+1:]

def merges(path,cycles,i):
    allw=[path,*cycles];cont=[a for a,w in enumerate(allw) if i in w]
    if len(cont)<2:return
    if len(cont)==3:
        targets=[0] if 0 in cont else cont
        for z in targets:
            C=allw[z];a,b=[x for x in cont if x!=z]
            for a,b in [(a,b),(b,a)]:
                for X in sorted(orientations(allw[a],i)):
                    for Y in sorted(orientations(allw[b],i)):
                        D=replace(C,i,X[1:]+Y[1:]+(i,))
                        nc=[w for j,w in enumerate(allw) if j not in cont and j!=0]
                        if z==0:yield D,tuple(sorted(map(canon,nc)))
                        else:yield path,tuple(sorted(map(canon,[D,*nc])))
    else:
        a,b=cont
        C,D=(a,b) if allw[a].count(i)==2 else (b,a)
        cw,dw=allw[C],allw[D];assert cw.count(i)==2 and dw.count(i)==1
        nc=[w for j,w in enumerate(allw) if j not in cont and j!=0]
        if C==0:
            a=cw.index(i);b=cw.index(i,a+1)
            for X in sorted(orientations(dw,i)):
                W=cw[:a]+X[1:]+cw[a+1:b]+(i,)+cw[b+1:]
                yield W,tuple(sorted(map(canon,nc)))
        else:
            for W in sorted(orientations(cw,i)):
                z=W[1:].index(i)+1;X,Y=W[1:z],W[z+1:]
                nw=replace(dw,i,X+(i,)+Y)
                if D==0:yield nw,tuple(sorted(map(canon,nc)))
                else:yield path,tuple(sorted(map(canon,[nw,*nc])))

PATTERNS=[((1,3),(2,4),(5,7),(6,8)),((1,7),(2,8),(3,5),(4,6)),((1,7),(2,4),(3,5),(6,8))]
EXPECTED=[
(0,(3,7)),(1,(5,7)),(2,(4,7)),(0,(3,6,7)),(0,(3,6,7)),
(1,(4,5,7)),(1,(4,5,7)),(0,(2,3,7)),(2,(4,6,7)),(0,(2,3,7)),
(2,(3,4,7)),(2,(3,4,7)),(2,(4,6,7)),(0,(2,3,6,7)),(0,(2,3,6,7)),
(2,(3,4,6,7)),(2,(3,4,6,7)),(0,(2,3,6,7)),(0,(2,3,6,7)),
(2,(3,4,6,7)),(2,(3,4,6,7))]
def check(order,Z,m,expected):
    S=span(Z);t,sp=expected
    if len(order)!=9 or tuple(i for i,x in enumerate(order) if x<m)!=sp:return False
    rows=[]
    for a,b in PATTERNS[t]:
        rows.append(sum(1<<order[i] for i in range(a,b)))
    return span(rows)==S

def main():
    lines=open(sys.argv[1]).read().splitlines();assert len(lines)==21
    for j,line in enumerate(lines):
        m,w,db,J,co,hs=line.split();m=int(m);db=int(db);J=int(J);co=list(map(int,co))
        ps,Z,N=construct(w,db,J,co);assert N==9
        @functools.lru_cache(None)
        def go(path,cycles,remaining):
            if not remaining:
                assert not cycles and len(path)==N and len(set(path))==N
                return path if check(path,Z,m,EXPECTED[j]) else None
            for i in remaining:
                for p,c in merges(path,cycles,i):
                    r=go(p,c,tuple(x for x in remaining if x!=i))
                    if r is not None:return r
            return None
        p=go(ps[0],tuple(sorted(map(canon,ps[1:]))),tuple(range(m)))
        assert p is not None,(j,w)
        print(j,w,EXPECTED[j],p)
    print("PASS 21/21, three interval forms, ten special-position specifications")
if __name__=="__main__":main()
