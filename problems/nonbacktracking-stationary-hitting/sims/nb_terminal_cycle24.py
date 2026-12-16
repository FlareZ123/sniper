#!/usr/bin/env python3
"""Exact diagnostics for shortening a one-bridge terminal cycle.
Uses the independent directed-arc solver in nb_cactus_critic.py.
"""
from fractions import Fraction as Q
from nb_cactus_critic import direct_gaps


def graph(c,d,ell=0):
    # A c-cycle and a d-cycle joined by a path with ell internal vertices.
    adj=[[] for _ in range(c+d+ell)]
    def edge(a,b):
        adj[a].append(b);adj[b].append(a)
    for i in range(c):edge(i,(i+1)%c)
    for i in range(d):edge(c+i,c+(i+1)%d)
    path=[0]+list(range(c+d,c+d+ell))+[c]
    for a,b in zip(path,path[1:]):edge(a,b)
    return adj


def cap(c,m):
    return Q(c,2)-Q(2,3)+Q(2*c,m)-Q(36*c*c+c*(c-1)*(c-2),24*m*m)


def inserted(c,m):
    return sum(Q(2*t*(m-t),m*m) for t in range(4,c+1))


def main():
    checked=0
    for c in range(4,200):
        for m in (c+4,c+17,3*c,1000):
            v=cap(c,m)-cap(3,m)-inserted(c,m)
            assert v==Q((c-3)*(4*(m-c-2)**2+(c-2)**2+18),8*m*m)>0
            checked+=1
    print(f'{checked} exact surgery identities PASS')
    for c,d,ell in ((4,3,0),(5,3,1),(6,4,0),(7,3,0)):
        adj=graph(c,d,ell); m=sum(map(len,adj))//2
        gaps=direct_gaps(adj)
        assert Q(c,2)-sum(gaps[:c])==cap(c,m)
        revised=graph(3,d,ell+c-3);new_gaps=direct_gaps(revised)
        assert sum(new_gaps)-sum(gaps)==cap(c,m)-cap(3,m)-inserted(c,m)
        print(f'c={c},d={d},ell={ell}: exact gap improvement {sum(new_gaps)-sum(gaps)} PASS')

if __name__=='__main__':
    main()
