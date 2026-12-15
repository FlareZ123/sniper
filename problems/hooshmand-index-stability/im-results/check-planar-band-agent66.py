"""Exact near-capacity planar witnesses; no optimizer or third-party imports."""
def add(a,b,p):
    return ((a%p+b%p)%p)+p*((a//p+b//p)%p)
def sub(a,b,p):
    return ((a%p-b%p)%p)+p*((a//p-b//p)%p)
def diff(A,p):
    return {sub(a,b,p) for a in A for b in A}
def check(A,p):
    D=diff(A,p)
    assert D & diff({0,4},p)=={0}
    assert D & diff({0,1,p},p)=={0}
    assert D|{add(d,4,p) for d in D}==set(range(p*p))
def build(q):
    p=3*q+2
    H={(a,b) for a in range(-q,q+1) for b in range(-q,q+1) if abs(a+b)<=q}
    R={(-q,b) for b in range(q-2,q+1)}|{(a,q) for a in range(-q,-q+3)}
    R|={(-a,-b) for a,b in R}
    S={(-q-1,1),(-q-1,2),(-2,q+1),(-1,q+1)}
    S|={(-a,-b) for a,b in S}
    assert R<=H and len(R)==10 and len(S)==8 and not H&S
    A={(a+2*b)%p+p*((a-b)%p) for a,b in (H-R)|S}
    assert len(A)==3*q*q+3*q-1
    return A
if __name__=="__main__":
    for q,seedsize in [(5,23),(7,29)]:
        p=3*q+2
        A=build(q)
        check(A,p)
        seed=A.copy()
        for a in sorted(A):
            D=diff(seed-{a},p)
            if D|{add(d,4,p) for d in D}==set(range(p*p)):
                seed.remove(a)
        assert len(seed)==seedsize
        check(seed,p)
        print(f"p={p}: exact packing witnesses for every {len(seed)} <= k <= {len(A)}")
