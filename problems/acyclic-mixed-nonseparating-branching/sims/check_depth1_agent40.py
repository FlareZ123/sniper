"""Depth-one, short-path gadget; no finite test is a proof premise."""
from itertools import product
from check_arc_gadget_agent40 import reachable, dag, original, solve_dag

def gadget(n, E):
    F, L, P, canonical = [], [], {}, []
    N = n
    for i, (u, v) in enumerate(E):
        a, z, b, c, x = range(N, N+5); N += 5
        F.extend([(u,a),(u,b),(u,c),(u,x),(z,b),(z,c),(z,x)])
        L.extend([(a,z),(a,b),(b,c),(x,v)])
        P[x,v] = i
        canonical.extend([(u,a),(a,z),(z,b),(u,c),(z,x)])
    return N, F, L, P, canonical

def check(n, E, r, all_internal=False):
    old = original(n,E,r)
    N,F,L,P,canonical = gadget(n,E)
    assert not ({u for u,v in F} & {v for u,v in F})
    # a->z is forced, since z is not the root and has no other incoming arc.
    modes = [(True,True,True,False),(True,True,True,True)]
    if all_internal:
        modes = [(True,b,c,d) for b,c,d in product((False,True),repeat=3)]
    found = False
    for groups in product(modes,repeat=len(E)):
        flags = [bit for group in groups for bit in group]
        A = F+[e if bit else e[::-1] for bit,e in zip(flags,L)]
        if not dag(N,A): continue
        I = solve_dag(N,A,r)
        if I is not None:
            J = {P[A[i]] for i in I if A[i] in P}
            assert len(J)==n-1
            assert reachable(n,[E[j] for j in J],r)
            assert reachable(n,[e for j,e in enumerate(E) if j not in J],r,True)
            found = True; break
    assert found == (old is not None),(n,E,r,all_internal)
    if old is not None:
        A=F+[e if (k%4<3 or k//4 in old) else e[::-1] for k,e in enumerate(L)]
        T=canonical+[L[4*i+3] for i in old]
        assert len(T)==N-1 and dag(N,A) and reachable(N,T,r)
        assert reachable(N,[e for e in A if e not in set(T)],r,True)

def main():
    total=full=0
    for n in range(1,4):
        edges=[(u,v) for u in range(n) for v in range(n) if u!=v]
        for mask in range(1<<len(edges)):
            E=[e for i,e in enumerate(edges) if mask>>i&1]
            for r in range(n):
                is_source=all(v!=r for u,v in E)
                check(n,E,r,is_source)
                total+=1; full+=is_source
    print('PASS',total,'rooted instances;',full,'source-root cases with all potentially feasible internal orientations')

if __name__=='__main__': main()
