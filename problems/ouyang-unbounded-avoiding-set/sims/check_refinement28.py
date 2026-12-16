"""Exact finite checks of the period-16 refinement construction."""
U={1,2,5,9,10,11,13,14,15}
def pairs(A,F,q):
    # Enumerate at most k neighbors per point, not A squared.
    return [(a,(s-a)%q,s) for a in A for s in F if (s-a)%q in A]
def check(A,F,q,d,special):
    assert 2*len(A)-q==d
    P=pairs(A,F,q)
    assert len({a for a,b,s in P})==len(P)==len({b for a,b,s in P})
    assert sum(s==special for a,b,s in P)==d
def refine(A,F,q,s):
    A1={u+16*v for u in U-{2,15} for v in range(q)}
    A1.update(2+16*v for v in A)
    A1.update(15+16*((v-1)%q) for v in A)
    return A1,{2,5}|{1+16*x for x in F},16*q,1+16*s
for A,F,q in [({0},{0},1),({0,1},{0,2},3)]:
    s=0;d=1;k=len(F)
    for t in range(4):
        assert len(F)==k+2*t
        check(A,F,q,d,s)
        if t<3:
            A,F,q,s=refine(A,F,q,s)
            d*=2
print("PASS: both parity families through three refinements")
