"""Independent reconstruction of Agent 1's exact graph certificates.
Only standard library. The unbounded arguments are proved in the review;
finite range checks below are diagnostic, not used as premises.
"""
from itertools import combinations
from collections import Counter, defaultdict

def edge(u,v):
    assert u != v
    return tuple(sorted((u,v)))

def cyc(n,s):
    return {edge(j,(j+s)%n) for j in range(n)}

def lobe(n,d):
    M = cyc(n,2)
    for i in range((n-d)//2):
        M.remove(edge((4*i+2)%n,(4*i+4)%n))
    counts = Counter(v for e in M for v in e)
    ports = sorted(v for v in range(n) if counts[v]==2)
    assert len(ports)==d and ports[0]==0
    E=set(combinations(range(n),2))-M
    H=cyc(n,1)|{edge(j,j+n//2) for j in range(1,n//2+1)}
    assert H<=E
    return E,H,ports

def build(r,kind):
    n=r+2
    if kind=='cyclic':
        s=1; ds=[r-2,1,1]
    elif kind=='all' and r>=9:
        s=1; ds=[r-6,3,3]
    elif kind=='all' and r==7:
        s=2; ds=[3]*4
    elif kind=='all' and r==5:
        s=3; ds=[3]*5
    else: raise ValueError
    E={(0,1)} if s==2 else set()
    H=set(E)
    for i,d in enumerate(ds):
        a=s+i*n; e,h,ps=lobe(n,d)
        if s==1: owners=[0]*d; hports=[0]
        elif s==2: owners=[i//2,0,1]; hports=[0]
        elif i<2:
            owners=[0,1,2]; hports=ps
            h=cyc(n,1)|{(1,4),(2,6)}
        else: owners=[(i-2)%3,(i-1)%3,i%3]; hports=[0]
        E|={(u+a,v+a) for u,v in e}
        H|={(u+a,v+a) for u,v in h}
        E|={edge(a+v,w) for v,w in zip(ps,owners)}
        H|={edge(a+v,w) for v,w in zip(ps,owners) if v in hports}
    N=s+len(ds)*n
    return N,E,H,s

def deg(N,E):
    d=Counter(v for e in E for v in e)
    return [d[v] for v in range(N)]

def comps(V,E):
    V=set(V); adj=defaultdict(set)
    for u,v in E:
        if u in V and v in V:adj[u].add(v);adj[v].add(u)
    cs=[]
    while V:
        stack=[V.pop()];c=[]
        while stack:
            u=stack.pop();c.append(u)
            nxt=adj[u]&V;V-=nxt;stack.extend(nxt)
        cs.append(c)
    return cs

def check(r,kind):
    N,E,H,s=build(r,kind)
    assert H<=E and deg(N,E)==[r]*N and deg(N,H)==[3]*N
    assert len(comps(range(N),E))==1
    assert len(comps(range(s,N),E))>s
    assert all(len(c)%2 for c in comps(range(s,N),E))
    F=E-H
    assert deg(N,F)==[r-3]*N
    if kind=='all' and r>=7:assert len(comps(range(N),F))==1
    return N,E,H

for r in range(5,102,2):
    for kind in ('cyclic','all'):
        check(r,kind)
print('PASS: independent graph/factor/obstruction/connected-complement checks, 98 cases')

neg5={(0,15),(1,5),(2,7),(3,7),(4,7),(6,7),(8,9),(9,10),(9,12),(9,13),(11,14),(15,16),(15,18),(15,19),(16,17),(16,20),(16,21)}
N,E,H=check(5,'cyclic')
assert neg5<=E and all((5-2*d)%3==0 for d in deg(N,neg5))
negall={(0,34),(1,24),(2,8),(3,4),(5,9),(6,7),(10,14),(11,14),(12,14),(13,16),(14,15),(17,18),(18,21),(18,22),(18,23),(19,20),(25,28),(26,29),(27,30),(31,35),(32,37),(33,36)}
N,E,H=check(5,'all')
assert negall<=E and all((5-2*d)%3==0 for d in deg(N,negall))
s='11132223213321321132123333122131312113212131132321121331223331223123122133221133231332132131231'
assert len(s)==len(E)==95
sums=[0]*N
for (u,v),a in zip(sorted(E),map(int,s)):
    assert 1<=a<=3
    sums[u]^=a;sums[v]^=a
assert sums==[0]*N
print('PASS: all three exceptional label certificates reconstructed exactly')
