#!/usr/bin/env python3
"""Exact certificate for the 27-vertex all-fields DRS C1.3 companion.
No graph libraries; every intermediate graph is K4- and induced-C4-free.
"""
from itertools import combinations

SEQ = [[14,131],[3,115],[13,158],[0,69],[5,138],[4,135],[2,115],[48,137],[10,138],[4,82],[50,135],[8,105],[2,118],[47,133],[59,133],[32,111],[5,48],[7,83],[33,110],[3,72],[13,139],[61,140],[11,103],[9,120],[40,107],[48,81],[2,76],[16,75],[51,98],[9,80],[28,96],[55,111],[79,80],[32,40],[36,74],[53,126],[56,109],[1,81],[1,94],[53,60],[24,80],[41,104],[0,70],[33,79],[43,105],[19,74],[29,87],[59,114],[31,89],[22,74],[17,68],[44,100],[8,54],[58,85],[45,85],[6,100],[27,50],[22,53],[26,33],[23,63],[4,90],[16,21],[9,21],[3,87],[30,32],[44,91],[47,95],[46,47],[41,44],[29,50],[34,79],[49,87],[16,58],[36,37],[3,8],[10,71],[24,25],[13,43],[12,83],[11,26],[25,51],[36,75],[28,52],[9,38],[30,68],[0,15],[10,42],[11,25],[72,73],[17,18],[12,57],[3,70],[5,39],[11,23],[1,55],[30,63],[26,27],[23,43],[15,23],[52,53],[17,23],[24,50],[12,33],[25,41],[16,40],[12,13],[10,31],[20,45],[3,48],[6,29],[3,42],[20,26],[14,40],[21,39],[7,35],[25,43],[11,45],[0,22],[23,41],[12,42],[9,26],[11,17],[2,36],[23,26],[7,25],[3,22],[9,23],[10,34],[18,19],[20,32],[4,24],[10,28],[26,27],[15,22],[16,23]]
EXPECTED = [[2,8,11,13,14,15,16,24,26],[11,13,17,18,19,22,23,25],[0,6,14,16,17,18,20,26],[4,7,9,12,14,15,19,21],[3,9,15,18,22],[6,9,10,18,24],[2,5,7,10,16,18],[3,6,10,12,16,19,23],[0,9,21,24,26],[3,4,5,8,18,21,24],[5,6,7,11,12,24],[0,1,10,12,13,24,25],[3,7,10,11,20,21,25],[0,1,11,15,16,22,23],[0,2,3,15,17,19],[0,3,4,13,14,22],[0,2,6,7,13,23],[1,2,14,18,19,20,25],[1,2,4,5,6,9,17,22],[1,3,7,14,17,23],[2,12,17,21,25,26],[3,8,9,12,20,26],[1,4,13,15,18],[1,7,13,16,19],[0,5,8,9,10,11],[1,11,12,17,20],[0,2,8,20,21]]

def base():
    fs = []
    for i in range(6):
        j, k = i % 3, (i+1) % 6
        fs += [(3+i,3+k,j),(3+k,j,(j+1)%3),
               (3+i,3+k,9+i),(3+k,9+i,9+k)]
    for j in range(3):
        i, k = 2*j, (2*j+2)%6
        fs += [(9+i,9+i+1,j),(9+i+1,9+k,j),(9+k,j,(j+1)%3)]
    return sorted(tuple(sorted(t)) for t in fs)

def edges(fs):
    return sorted({e for t in fs for e in combinations(t, 2)})

def subdivision():
    f=base()
    e=edges(f)
    assert (len(e),len(f))==(48,33)
    mid={e:15+i for i,e in enumerate(e)}
    F=[]
    for i,(a,b,c) in enumerate(f):
        outer=[mid[a,c],a,mid[a,b],b,mid[b,c],c]
        inner=[63+3*i+j for j in range(3)]
        F.append(tuple(inner))
        for j in range(3):
            p,q,r=outer[2*j],outer[2*j+1],outer[(2*j+2)%6]
            F += [tuple(sorted(t)) for t in ((p,q,inner[j]),
                  (q,r,inner[j]),(r,inner[j],inner[(j+1)%3]))]
    G=[set() for _ in range(162)]
    for u,v in edges(F):
        G[u].add(v); G[v].add(u)
    return G

def check(G):
    for u,A in enumerate(G):
        assert u not in A
        for v in range(u+1,len(G)):
            assert (v in A)==(u in G[v])
            for a,b in combinations(A&G[v],2):
                assert (b in G[a]) != (v in A)
                # For adjacent u,v the common neighborhood is independent
                # (no K4); for nonadjacent u,v it is a clique (no induced C4).

def contract(G,u,v):
    assert u<v and v in G[u]
    def f(x): return u if x==v else x-1 if x>v else x
    H=[set() for _ in range(len(G)-1)]
    for a,A in enumerate(G):
        for b in A:
            if f(a)!=f(b):
                H[f(a)].add(f(b))
    return H

def unit_rank(E,T):
    M=[[int((u,v)==(b,c))-int((u,v)==(a,c))+int((u,v)==(a,b))
        for a,b,c in T] for u,v in E]
    r=0
    for j in range(len(T)):
        i=next((k for k in range(r,len(E)) if abs(M[k][j])==1),None)
        assert i is not None
        M[r],M[i]=M[i],M[r]
        p=M[r][j]
        for k in range(r+1,len(E)):
            m=p*M[k][j]
            if m:
                M[k]=[x-m*y for x,y in zip(M[k],M[r])]
        r+=1
    return r

def main():
    G=subdivision()
    check(G)
    for u,v in SEQ:
        G=contract(G,u,v)
        check(G)
    assert [sorted(A) for A in G]==EXPECTED
    E=sorted((u,v) for u,A in enumerate(G) for v in A if u<v)
    T=sorted((a,b,c) for a,b in E for c in G[a]&G[b] if b<c)
    assert (len(G),len(E),len(T))==(27,86,59)
    assert unit_rank(E,T)==59
    print("PASS:",len(SEQ),"edge contractions; 27 vertices, 86 edges, 59 triangles; unit rank 59")

if __name__=="__main__":
    main()
