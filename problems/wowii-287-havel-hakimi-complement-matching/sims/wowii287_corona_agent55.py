"""Exact diagnostic for Agent55 sharp two-parameter HH 2-corona bound."""
import networkx as nx
import random

def hh(d,stop):
    d=sorted(d,reverse=True);i=0
    while d and d[0]:
        a=d.pop(0);assert a<=len(d)
        for j in range(a):d[j]-=1
        assert min(d,default=0)>=0
        i+=1
        if stop and 0 in d:return i
        d.sort(reverse=True)
    if stop:raise AssertionError(d)
    return i

def chk(g):
    p=len(g); d=[v for _,v in g.degree()]
    t=hh(d,False);k=hh([x+1 for x in d]+[2]*p+[1]*p,True)
    k0=(p-1)//3+2
    c4=p==4 and set(d)=={2}
    assert k>=(p+2*t)//3+1,(p,t,k,d)
    assert (k==k0)==(t==1 or (p%3==1 and t==2 and not c4)),(p,t,k,k0,d)
    if t==2:assert k==(4 if c4 else (p-2)//3+3),(p,t,k,d)
    return t,k

atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
for g in atlas:chk(g)
r=random.Random(551287);n=0
for p in range(2,61):
    for i in range(50):
        g=nx.Graph();g.add_nodes_from(range(p))
        for j in range(1,p):g.add_edge(j,r.randrange(j))
        prob=r.random()
        for j in range(p):
            for k in range(j):
                if r.random()<prob:g.add_edge(j,k)
        chk(g);n+=1
print('PASS',len(atlas),'connected atlas bases,',n,'seeded random connected bases')
for p in range(2,101):
    for t in range(1,p):
        d=[p-1]*t+[t]*(p-t)
        assert hh(d,False)==t
        assert hh([x+1 for x in d]+[2]*p+[1]*p,True)==(p+2*t)//3+1
print('PASS 4950 split parameters')
