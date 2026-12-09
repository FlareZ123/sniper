"""C6 residue seed certificates, Python 3 stdlib; uses cycle_cegis.py."""
from cycle_cegis import solve,windmill,attach
from itertools import permutations

SMALL={
6:[(0,2),(2,3),(0,4),(2,4),(0,1),(1,4),(4,5),(3,4),(1,2),(2,5),(0,3)],
7:[(2,3),(1,2),(4,5),(0,6),(4,6),(2,5),(0,1),(3,4),(5,6),(1,6)],
8:[(2,7),(2,4),(3,7),(4,6),(0,4),(4,5),(0,3),(3,6),(1,5),(1,3)],
}
EAR={10:(0,1),11:(0,0),12:(0,0),13:(0,0),14:(0,0),15:(0,1),16:(0,2),17:(0,1)}

def seed(b):
    E=windmill(5)
    if b>9:
        u,v=EAR[b];P=[u]+list(range(9,b))+[v];E+=list(zip(P,P[1:]))
    return E

def check(n,E):
    ok,o,stats=solve(n,E,list(range(1,len(E)+1)),5)
    assert ok,(n,E,len(o),stats)
    return len(o),stats

if __name__=='__main__':
    for n,E in SMALL.items(): print('small',n,len(E),check(n,E),flush=True)
    for b in range(9,18):
        E=seed(b);assert len(E)==(10*b+8)//9
        I={tuple(sorted(e)) for e in E}
        assert any(all(tuple(sorted((x,y))) not in I for x,y in zip(P,P[1:])) for P in permutations([x for x in range(b) if x!=1],4))
        print('seed',b,len(E),check(b,E),'extension',check(b+9,attach(E,b,1,10)),flush=True)
    print('All C6 upper certificates passed.')
