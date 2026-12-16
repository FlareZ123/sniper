"""Exact three-coefficient polytope, vertex certificates and explicit families."""
from itertools import combinations
from fractions import Fraction as F
from math import lcm
try:
    from joint_grammar_agent30 import certificate
except ModuleNotFoundError:
    from wowii_agent30_universal import certificate

ROWS=[(1,0,1,1),(2,1,5,4),(3,3,7,6),(6,4,9,9),(7,3,8,9),(7,6,12,12)]
EXPECTED={(1,0,0,0):2,(5,0,0,4):2,(4,0,1,3):1,(1,0,2,0):0,
          (3,1,0,2):1,(5,2,1,3):1,(11,6,9,3):1,(7,4,3,3):1,
          (8,6,9,0):1,(5,4,3,1):1,(10,9,9,0):2,(1,1,0,0):1,(3,3,2,0):1}

def vertices(rows):
    planes=[(1,0,0,0),(0,1,0,0),(0,0,1,0)]+list(rows)
    def solve(R):
        M=[list(map(F,r)) for r in R]
        for i in range(3):
            j=next((j for j in range(i,3) if M[j][i]),None)
            if j is None:return
            M[i],M[j]=M[j],M[i];p=M[i][i];M[i]=[x/p for x in M[i]]
            for j in range(3):
                if j!=i:
                    p=M[j][i];M[j]=[x-p*y for x,y in zip(M[j],M[i])]
        return tuple(r[3] for r in M)
    out=set()
    for R in combinations(planes,3):
        v=solve(R)
        if v is not None and min(v)>=0 and all(sum(x*y for x,y in zip(v,r))<=r[3] for r in rows):
            W=lcm(*(x.denominator for x in v));out.add((W,*(int(W*x) for x in v)))
    return out

# A rooted gadget is (selected, tuple of rooted children). A new root can
# attach to an external hub or another gadget. The repeated gadgets are
# built with actual adjacency, not copied from the state grammar.
def node(d,*children):return (d,children)
def leaf():return node(0)
def P():return node(1,leaf(),node(1,leaf()))
def U():return node(0,P(),P())
def A():return node(1,leaf(),node(1,node(1,leaf()),node(1,leaf())))
def Z():return node(1,leaf(),node(1,node(1,leaf()),U()))
def B11():return node(0,node(0,P()),node(0,P()))
def B15():return node(0,node(0,P()),U())
def B20():return node(1,leaf(),node(0,node(0,A(),U())))
def B18():return node(1,leaf(),node(0,node(0,A(),A())))
def B27():return node(1,leaf(),node(0,node(0,U(),Z())))

def check_family(branch,m):
    adj=[];D=set()
    def make(tr,parent=None):
        d,ch=tr;i=len(adj);adj.append(set())
        if d:D.add(i)
        if parent is not None:adj[i].add(parent);adj[parent].add(i)
        for child in ch:make(child,i)
        return i
    make(node(1,*[branch() for _ in range(m)],node(1,*[branch() for _ in range(m)])))
    assert all(v&D for v in adj)
    L={i for i,v in enumerate(adj) if len(v)==1};D2={i for i,v in enumerate(adj) if len(v)==2}
    S=set().union(*(adj[i] for i in L));H=set().union(*(adj[i] for i in D2))
    def c(X):return len(X)-sum(len(adj[i]&X) for i in X)//2
    return c(S|L),c(H|D2),c(H),len(D),len(adj)

if __name__=='__main__':
    vs=vertices(ROWS);assert vs==set(EXPECTED)
    for v in sorted(vs):
        r=certificate(*v);assert r is not None and r[0]==EXPECTED[v]
        print('vertex',v,'min',r[0])
    for i,r in enumerate(ROWS):
        assert any(sum(x*y for x,y in zip(v[1:],r))>v[0]*r[3] for v in vertices(ROWS[:i]+ROWS[i+1:]))
    for f,row,size in zip((B11,B15,B20,B18,B27),ROWS[1:],(11,15,20,18,27)):
        for m in (2,3,10):
            got=check_family(f,m);want=tuple(2*m*x for x in row[:3])+(2*m*row[3]+2,2*m*size+2)
            assert got==want,(f.__name__,m,got,want)
        print('family',f.__name__,row,'size',size)
    # First facet: a hub joined to m degree-two supports, each with a leaf.
    # Use two hubs; their H and B components merge over their edge.
    for m in (2,3,10):
        got=check_family(lambda:node(1,leaf()),m)
        assert got==(2*m,1,2*m+1,2*m+2,4*m+2),got
    print('all exact certificates and six families PASS')
