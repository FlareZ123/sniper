"""Literal integer diagnostics for the four-port separation / all-rank theorem.
No external graph or numerical linear algebra package; SymPy exact Smith only.
Vertices are tagged by a global bipartition bit. Edges all orient left -> right.
"""
from itertools import combinations
from random import Random
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

ROWS=(240,204,60,43,23,146,138,97,69)
PORTS=(5,6,7,8)

def edge(u,v):
    assert u[0]!=v[0]
    return (u,v) if u[0]==0 else (v,u)

def block(i,flip):
    vs={(flip,i,u) for u in range(9)}|{(1-flip,i,9+v) for v in range(8)}
    es={edge((flip,i,u),(1-flip,i,9+v)) for u,m in enumerate(ROWS) for v in range(8) if m>>(7-v)&1}
    return vs,es,[(flip,i,u) for u in PORTS]

def regular(r):
    assert r>=1
    left=list(range((r+1)//2)); right=list(range(len(left),r))
    z=(1,r,0)
    if r%2:right.append(r)
    V=set(); E=set(); ports={}
    for i in range(r):
        vs,es,ps=block(i,0 if i in left else 1);V|=vs;E|=es;ports[i]=ps
    if r%2:V.add(z);ports[r]=[z]*4
    # For L>=2 doubled cycle: L_i joined twice to R_i and R_{i-1}.
    # Allocate right-side z incidences first to a cross-pair in each block.
    k=len(left); pairs=[]
    for i in range(k):
        pairs.extend([(left[i],right[i])]*2+[(left[i],right[(i-1)%k])]*2)
    if r%2:pairs.sort(key=lambda t:t[1]!=r)
    for i in range(r):ports[i]=[ports[i][j] for j in (0,2,1,3)]
    for a,b in pairs:E.add(edge(ports[a].pop(0),ports[b].pop(0)))
    assert all(not x for x in ports.values())
    assert len(V)==17*r+r%2
    return V,E

def neighbors(V,E):
    out={u:set() for u in V}
    for u,v in E:out[u].add(v);out[v].add(u)
    return out

def components(V,E):
    n=neighbors(V,E); todo=set(V);c=0
    while todo:
        c+=1; q=[todo.pop()]
        while q:
            u=q.pop()
            for v in n[u]&todo:todo.remove(v);q.append(v)
    return c

def columns(V,E):
    n=neighbors(V,E); es=sorted(E); ix={x:i for i,x in enumerate(es)}
    cols=[]
    for u,v in combinations(sorted(x for x in V if x[0]==0),2):
        for a,b in combinations(sorted(n[u]&n[v]),2):
            c={ix[(u,a)]:1,ix[(v,a)]:-1,ix[(v,b)]:1,ix[(u,b)]:-1};cols.append(c)
    return es,cols

def ranks(V,E,full=False):
    es,cols=columns(V,E);m=len(es)
    def rank(p):
        basis={}
        for c in cols:
            z={i:v%p for i,v in c.items()}
            while z:
                i=min(z); v=z[i]
                if i not in basis:
                    inv=pow(v,-1,p);basis[i]={j:w*inv%p for j,w in z.items()};break
                for j,w in basis[i].items():
                    t=(z.get(j,0)-v*w)%p
                    if t:z[j]=t
                    elif j in z:del z[j]
        return len(basis)
    p,q=rank(2),rank(3)
    free=m-len(V)+components(V,E)-q
    if full:
        M=Matrix(m,len(cols),lambda i,j:cols[j].get(i,0))
        S=smith_normal_form(M,domain=ZZ)
        nz=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
        assert len(nz)==q and sum(x==2 for x in nz)==q-p and all(x in (1,2) for x in nz)
    return free,q-p,len(cols)

def check_isomorphisms():
    rows=[(240,204,60,43,23,146,138,97,69),
          (240,204,60,43,23,162,134,81,73),
          (240,204,139,71,60,162,81,38,25),
          (240,204,163,83,60,138,69,37,26)]
    maps=[(list(range(9)),list(range(8))),
          ([0,1,2,4,3,5,6,7,8],[0,1,3,2,5,4,6,7]),
          ([0,2,4,3,1,5,7,6,8],[3,2,0,1,5,4,6,7]),
          ([2,0,4,3,1,5,7,8,6],[3,2,5,4,0,1,6,7])]
    target={(i,j) for i,m in enumerate(rows[0]) for j in range(8) if m>>(7-j)&1}
    for rr,(p,q) in zip(rows,maps):
        assert {(p[i],q[j]) for i,m in enumerate(rr) for j in range(8) if m>>(7-j)&1}==target

def check_interface():
    rng=Random(70); tests=0
    # Start with P=RP2; random H graphs with terminals leaves and arbitrary
    # edge degrees outside capped at four. Ensure outside torsion may be nonzero
    # by seeding a second RP2 block in every fifth case.
    for k in range(240):
        V,G,ps=block(0,0 if k%2 else 1)
        if k%5==0:W,H,qs=block(1,1 if k%2 else 0)
        else:W={(s,1,j) for s in (0,1) for j in range(5)};H=set();qs=[]
        n=neighbors(W,H)
        possibles=[edge(u,v) for u in W for v in W if u[0]==0 and v[0]==1 and edge(u,v) not in H]
        rng.shuffle(possibles)
        for u,v in possibles:
            if rng.random()<.25 and len(n[u])<4 and len(n[v])<4:H.add((u,v));n[u].add(v);n[v].add(u)
        J=set()
        for p in ps:
            choices=sorted(v for v in W if p[0]!=v[0] and len(n[v])<4)
            if choices and rng.random()<.8:
                v=rng.choice(choices);J.add(edge(p,v));n[v].add(p)
        a=ranks(W,H,full=k<20);b=ranks(V|W,G|H|J,full=k<20)
        assert b[1] in (a[1],a[1]+1)
        tests+=1
    return tests

def main():
    check_isomorphisms()
    V,E,ps=block(0,0); assert ranks(V,E,True)==(0,1,16)
    for r in range(1,41):
        V,E=regular(r); n=neighbors(V,E)
        assert all(len(v)==4 for v in n.values()) and components(V,E)==1
        f,t,sq=ranks(V,E,full=r<=8)
        assert t==r and sq==16*r+(4 if r==1 else 0)
        assert f==(1 if r==1 else r+1+(r%2))
    print('PASS 4 isomorphisms, 17-vertex integral base, 40 connected regular ranks (8 literal Smith)')
    print('PASS',check_interface(),'seeded four-port diagnostics (40 literal Smith matrices)')
if __name__=='__main__':main()
