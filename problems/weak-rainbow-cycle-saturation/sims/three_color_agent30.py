#!/usr/bin/env python3
from itertools import combinations
from triangle_agent30 import graph, edge, traverse, glued, colors, es

def core7():
    I=colors('16:2 46:1 12:1 36:3 45:2 25:3 26:2 04:3 35:1 03:2 02:1 01:2')
    O=es('05 06 23 24 34 56 15 13 14')
    graph(7,I,O);return I,O

def petals(p,q):
    C,P=core7();n=7
    for _ in range(p):
        I,O=core7();C,P,_=glued(n,C,P,7,I,O,1,1,False);n+=6
    core=n;I=dict(C);O=list(P);h=0
    T=traverse(core,C,None,h)
    modules=[]
    for _ in range(q):
        a,b,c,d,e=range(n,n+5);n+=5;modules.append((a,b,c,d,e))
        for i,v in enumerate((c,d,e),1):
            I[edge(h,v)]=i;I[edge(a,v)]=I[edge(b,v)]=i%3+1
    for a,b,c,d,e in modules:
        O += [edge(h,a),edge(h,b),edge(a,b)]
        for u in (a,b):O += [edge(u,w) for _,w in T]
        for i,v in enumerate((c,d,e),1):
            third=(i+1)%3+1
            x=next(w for w in range(core) if C.get(edge(h,w))==third)
            O += [edge(v,x)] + [edge(v,w) for _,w in traverse(core,C,h,x)]
        O += [edge(c,d),edge(c,e),edge(d,e)]
    for M,L in combinations(modules,2):O += [edge(x,y) for x in M for y in L]
    assert len(I)==12*(p+1)+9*q and n==7+6*p+5*q
    graph(n,I,O);return n,len(I)

if __name__=='__main__':
    graph(5,colors('01:1 03:2 04:1 12:2 14:1 23:3 24:3 34:3'),es('02 13'))
    I={edge(i,j+3):(i+j)%3+1 for i in range(3) for j in range(3)}
    graph(6,I,list(combinations(range(3),2))+list(combinations(range(3,6),2)),True)
    for p in range(5):
        for q in range(4):print(p,q,petals(p,q))
