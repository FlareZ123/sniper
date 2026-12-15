"""Dependency-free exact finite corroboration of the uniform row-interval theorem."""
def add(a,b,p):
    return ((a%p+b%p)%p)+p*((a//p+b//p)%p)
def sub(a,b,p):
    return ((a%p-b%p)%p)+p*((a//p-b//p)%p)
def diff(A,p):
    return {sub(a,b,p) for a in A for b in A}
def build(q):
    p=3*q+2
    t=(q-1)//2
    H={(a,b) for a in range(-q,q+1) for b in range(-q,q+1) if abs(a+b)<=q}
    R={(q,b) for b in range(-q,1)}|{(-q+2*i,-2*i) for i in range(1,t+1)}|{(2*i,q-2*i) for i in range(t+1)}
    J={(-q-1,b) for b in range(q+1)}
    A0=(H-R)|J
    Z={(z,-z) for z in range(q+3,2*q+1,2)}
    assert len(A0)==3*q*q+2*q+1 and len(Z)==t
    enc=lambda a,b:(a+2*b)%p+p*((a-b)%p)
    A={enc(a,b) for a,b in A0}
    Z={enc(a,b) for a,b in Z}
    assert not A&Z
    lo={a:min(b for x,b in A0 if x==a) for a in range(-q-1,q)}
    hi={a:max(b for x,b in A0 if x==a) for a in lo}
    assert A0=={(a,b) for a in lo for b in range(lo[a],hi[a]+1)}
    for x in range(-2*q,2*q+1):
        m=max(hi[a+x]-lo[a] for a in lo if a+x in hi)
        expected=2*q if x<0 else 2*q-x-(x%2==0) if x<=q else 2*q-x+(x%2==1)
        assert m==expected
    v=1+2*p
    F=(diff({0,1,p},p)|{v,sub(0,v,p)})-{0}
    assert F==set(range(p*p))-diff(A,p)
    for z in Z:
        assert all(sub(z,a,p) not in F for a in A|Z)
    assert not F&{add(f,v,p) for f in F}
    return p,len(A),len(A)+len(Z)
if __name__=="__main__":
    for q in range(3,34,2):
        print("p=%d: unstable sizes %d..%d"%build(q))
