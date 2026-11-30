#!/usr/bin/env python3
"""Exact checks of local odd prime-power and composite cyclic and large-prime abelian TF templates."""
from sparse_template_prime_check_agent21 import automorphisms, template, expected
from itertools import product


def local(d, connected, dense):
    if d in (3,5):
        diamond={(0,1):{0},(0,2):{0},(0,3):{0},(1,2):{0},(1,3):{1}}
        # For d=5 the intrinsic weighted diamond wins when no sparse
        # connectivity condition, and in the dense case.
        if d==5 and (not connected or dense):
            diamond[(0,2)]={1,d-1}
            return 4,diamond,[0,0,0,0]
        return 4,diamond,[1,0,2,0]
    if d==7:
        sets={(0,1):{0},(0,2):{0,1},(1,2):{0,1,3}}
        return 3,sets,([1,0,0] if connected and not dense else [0,0,0])
    sets={(0,1):{0},(0,2):{0},(1,2):{0,1,3}}
    return 3,sets,[0,1,0]


def check_local(d):
    r,S,C=local(d,False,False)
    for dense in (False,True):
        adj,col=template(d,r,S,C,dense)
        aut,nodes=automorphisms(adj,col)
        assert set(aut)==expected(d,r)
        print('local',d,'dense',int(dense),'group',len(aut),'nodes',nodes)


def combine(ds,connected,dense):
    seen7=False
    groups=[]; n=0; nextcolor=1; marks=0
    for d in ds:
        r,S,C=local(d,connected,dense)
        if d==7:
            if seen7 and (dense or not connected): C=[1,0,0]
            seen7=True
        offset={0:0}
        for c in sorted(set(C)-{0}):
            offset[c]=nextcolor; nextcolor+=1
            marks+=C.count(c)*d-2
        groups.append((d,r,S,[offset[c] for c in C],n)); n+=d*r
    adj=[set() for _ in range(2*n)]; classes=[0]*n
    def edge(a,b):
        adj[a].add(n+b);adj[n+b].add(a);adj[b].add(n+a);adj[n+a].add(b)
    for d,r,S,C,o in groups:
        for i in range(r):
            for x in range(d): classes[o+i*d+x]=C[i]
        for i in range(r):
            for j in range(i+1,r):
                ss=set(S.get((i,j),()))
                if dense:ss=set(range(d))-ss
                for x in range(d):
                    for y in range(d):
                        if (x+y)%d in ss:edge(o+i*d+x,o+j*d+y)
    if dense:
        for k,(d,r,S,C,o) in enumerate(groups):
            for e,t,T,D,u in groups[k+1:]:
                for a in range(o,o+d*r):
                    for b in range(u,u+e*t):edge(a,b)
    col=[side*nextcolor+c for side in range(2) for c in classes]
    ecount=sum(len(adj[a]) for a in range(n))//2
    cost=(n*(n-1)//2-ecount if dense else ecount)+marks
    target=set()
    for shifts in product(*(range(d) for d in ds)):
        f=[]
        for side in range(2):
            for (d,r,S,C,o),a in zip(groups,shifts):
                for i in range(r):
                    for x in range(d):f.append(side*n+o+i*d+(x+(a if side==0 else -a))%d)
        target.add(tuple(f))
    aut,nodes=automorphisms(adj,col)
    assert set(aut)==target,(ds,connected,dense,len(aut),len(target))
    def k(d):
        if d==3:return 29 if dense else 17
        if d==5:return 70 if dense else (31 if connected else 30)
        if d==7:return 105 if dense else (47 if connected else 42)
        return (3*d*d+9*d)//2-2 if dense else 6*d-2
    penalty=5*max(ds.count(7)-1,0) if dense or not connected else 0
    assert cost==sum(map(k,ds))+penalty,(cost,ds,connected,dense)
    print('composite',ds,'connected',int(connected),'dense',int(dense),'group',len(aut),'cost',cost,'nodes',nodes)


if __name__=='__main__':
    for d in (9,25,27):check_local(d)
    for ds in ((3,5),(5,7),(7,9),(3,5,7),(5,9),(7,7),(11,11),(7,7,11)):
        for connected,dense in ((False,False),(True,False),(True,True)):
            combine(ds,connected,dense)
