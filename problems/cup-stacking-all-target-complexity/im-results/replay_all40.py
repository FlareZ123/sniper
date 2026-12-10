"""Independent BFS replay of the exact 17/20-label A4 all-target certificates.
No imports of A4 code. Also constructs complete 3DM gadgets and checks each
interface metric for all possible target-aware blocks of random small inputs.
"""
from collections import deque
from itertools import product
import random

ROWS={
's':'h s; w0 b; b s; p1 u1; u1 w1; w1 s; u0 p0; v0 p0; p0 v1; v1 s; r a; a w2; w2 s; u2 p2; v2 p2; p2 s',
'w0':'s h; h w0; v0 u0; u0 w0; p0 w0; b w1; w1 w0; p2 w2; w2 w0; r a; v2 u2; a u2; u2 w0; u1 p1; v1 p1; p1 w0',
'p0':'u0 p0; v0 p0; w0 p0; a r; r p0; s h; h w1; w1 p0; p1 u1; v1 u1; u1 p0; w2 b; b p0; p2 u2; v2 u2; u2 p0',
'u0':'v0 u0; b w0; w0 u0; r a; s h; a h; h u0; p1 w1; v1 u1; w1 u1; u1 u0; p0 u0; p2 w2; v2 u2; w2 u2; u2 u0',
'b':'h b; y s; s b; c z; z b; w0 b; w1 b; w2 b; u0 p0; p0 b; r a; a v0; v0 b; p1 u1; v1 u1; u1 b; p2 u2; v2 u2; u2 b',
'h':'s h; c h; b w0; w0 h; w1 p1; u1 p1; p1 h; p2 w2; v2 u2; w2 u2; u2 h; a y; y r; r v1; v1 h; v0 p0; p0 z; z u0; u0 h',
}

class Graph:
    def __init__(self): self.N={}
    def edge(self,a,b):
        assert a!=b
        self.N.setdefault(a,set()).add(b);self.N.setdefault(b,set()).add(a)
    def dist(self,a):
        d={a:0};q=deque([a])
        while q:
            x=q.popleft()
            for y in self.N[x]:
                if y not in d:d[y]=d[x]+1;q.append(y)
        assert len(d)==len(self.N)
        return d

def local(extra):
    g=Graph()
    for a,b in [('r','a'),('a','b'),('b','h'),('h','s')]:g.edge(a,b)
    for j in range(3):
        w,p,u,v=[f'{x}{j}' for x in 'wpuv']
        for a,b in [('b',w),(w,p),('a',p),(p,u),(p,v),(u,v)]:g.edge(a,b)
    if extra:
        for a,b in [('a','y'),('a','z'),('s','y'),('s','z'),('c','y'),('c','z'),('h','c')]:g.edge(a,b)
    else:
        g.edge('a','virtual');g.edge('virtual','s')
    return g

def check(g,labels,row,t):
    cups={a:1 for a in labels};d={a:g.dist(a) for a in labels}
    moves=[tuple(x.split()) for x in row.split(';')]
    assert len(moves)==len(labels)-1
    for a,b in moves:
        assert a!=t and cups[a]>0 and cups[b]>0
        assert d[a][b]==cups[a],(t,a,b,d[a][b],cups[a])
        cups[b]+=cups[a];cups[a]=0
    assert cups[t]==len(labels) and sum(cups.values())==len(labels)


def global_graph(q,T):
    # Each input triple appears twice under distinct occurrence labels.
    O=[x for x in T for j in range(2)]
    g=Graph();g.edge('r','a');units=[]
    for k in range(3):
        def el(typ,i):return (k,typ,i)
        for typ in 'YZ':
            for i in range(q):g.edge('a',el(typ,i))
        for i,(x,y,z) in enumerate(O):
            s=el('S',i);g.edge(s,el('Y',y));g.edge(s,el('Z',z))
        for x in range(q):
            occ=[i for i,(xx,y,z) in enumerate(O) if xx==x]
            for l in range(len(occ)-1):
                def f(typ,j=-1):return (k,'unit',x,l,typ,j)
                b,h=f('b'),f('h');g.edge('a',b);g.edge(b,h)
                for i in occ:g.edge(h,el('S',i))
                m={'r':'r','a':'a','b':b,'h':h}
                for j in range(3):
                    w,p,u,v=[f(t,j) for t in 'wpuv']
                    for aa,bb in [('a',p),(b,w),(w,p),(p,u),(p,v),(u,v)]:g.edge(aa,bb)
                    m.update({f'{t}{j}':f(t,j) for t in 'wpuv'})
                units.append((k,x,occ,m))
    return g,O,units

def interface_checks(q,T):
    g,O,units=global_graph(q,T); lg=[local(False),local(True)]
    d={a:g.dist(a) for a in g.N};dl=[{a:z.dist(a) for a in z.N if a!='virtual'} for z in lg]
    n=0
    for k,x,occ,m in units:
        for i in occ:
            mm=m|{'s':(k,'S',i)}
            y,z=O[i][1:];other=i^1
            for ex,mp in enumerate([mm,mm|{'y':(k,'Y',y),'z':(k,'Z',z),'c':(k,'S',other)}]):
                assert len(set(mp.values()))==len(mp)
                for a,b in product(mp,repeat=2):assert d[mp[a]][mp[b]]==dl[ex][a][b]
                n+=1
    return n

if __name__=='__main__':
    for t,row in ROWS.items():
        g=local(t in {'b','h'});labels=set(g.N)-{'virtual'};check(g,labels,row,t)
        print('PASS local',t,len(labels),len(row.split(';')))
    rng=random.Random(20261210);count=0
    for q in range(1,5):
        for _ in range(3):
            T={(x,x,x) for x in range(q)}
            T.update(rng.choice(list(product(range(q),repeat=3))) for __ in range(2*q))
            count+=interface_checks(q,sorted(T))
    print('PASS',count,'independent interface instances')
