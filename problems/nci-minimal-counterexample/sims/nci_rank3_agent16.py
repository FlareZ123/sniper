"""Exact replay of constructive rank-three NCI theorem, not a census of all lattices."""
from itertools import combinations_with_replacement

def solve(v, profiles, private=True):
    # Finite bounded poset: 0, shared atoms, optional private atom per coatom,
    # coatoms, top. All profiles have >=2 incidences; duplicates are allowed.
    e=len(profiles); C=range(e+1,e+1+v); P=range(e+1+v,e+1+2*v) if private else ()
    shared=[1<<(i+1) for i in range(e)]
    D=[sum(shared[i] for i,p in enumerate(profiles) if p>>j&1) for j in range(v)]
    deg=[x.bit_count() for x in D]
    mu0=v-1-sum(p.bit_count()-1 for p in profiles)
    coat=[1|D[j]|(1<<C[j])|((1<<P[j]) if private else 0) for j in range(v)]
    target=(1<<(1+e+v+len(P)))-1
    allowed=set(coat)|{1|x for x in shared}|({1} if mu0 else set())
    state=0; moves=[]
    def toggle(x):
        nonlocal state
        assert x in allowed and (state&x in (0,x))
        state^=x; moves.append(x)
    if mu0:
        for j in range(v):
            for x in shared:
                if state&x&D[j]:
                    toggle(1); toggle(1|x)
            toggle(coat[j]); toggle(1)
        for x in shared:
            if not state&x:
                toggle(1|x); toggle(1)
        toggle(1)
    elif e==0:
        assert v==1
        toggle(coat[0])
    else:
        last=next(j for j in range(v) if deg[j]>=1)
        todo=[j for j in range(v) if j!=last]; t=0; order=[]
        while todo:
            feasible=[j for j in todo if 0<=t+deg[j]-1<=e-1]
            assert feasible
            j=next((j for j in feasible if deg[j]>=1),feasible[0]); todo.remove(j)
            order.append(j); t+=deg[j]-1
        assert t==e-deg[last]
        for j in order+[last]:
            # Swap each present conflicting atom for an absent nonconflicting atom.
            for x in shared:
                if state&x&D[j]:
                    y=next(y for y in shared if not (state|D[j])&y)
                    toggle(1|y); toggle(1|x)
            toggle(coat[j])
            if j!=last:
                x=next(x for x in shared if state&x)
                toggle(1|x)
        assert len(moves)<=2*v-1+2*sum(deg)
    assert state==target
    return len(moves),bool(mu0)

if __name__=='__main__':
    n=zero=longest=0
    for v in range(1,6):
        masks=[s for s in range(1<<v) if s.bit_count()>=2]
        for e in range(6):
            for profiles in combinations_with_replacement(masks,e):
                for private in (False,True):
                    steps,nz=solve(v,profiles,private)
                    n+=1; zero+=not nz; longest=max(longest,steps)
    print(f'{n} incidence presentations PASS; {zero} zero-bottom cases; longest {longest} moves')

