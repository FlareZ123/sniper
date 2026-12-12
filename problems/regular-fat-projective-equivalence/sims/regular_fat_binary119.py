"""Exact rank-six one-block dihedral obstructions, using polynomial fields.
No external libraries. All computations are in F2[x]/(f).
"""
from itertools import combinations

def mul_raw(a,b,f,n):
    z=0
    while b:
        if b&1:z^=a
        b>>=1; a<<=1
        if a>>n:a^=f
    return z

def field(n,f):
    q=1<<n
    # A primitive element enumerating every nonzero vector certifies the field.
    for g in range(2,q):
        vals=[1];a=g
        while a!=1 and a!=0 and len(vals)<q-1:
            vals.append(a);a=mul_raw(a,g,f,n)
        if a==1 and len(vals)==q-1 and len(set(vals))==q-1:break
    else:raise AssertionError('no primitive generator')
    log={a:k for k,a in enumerate(vals)}
    def mul(a,b):return vals[(log[a]+log[b])%(q-1)] if a and b else 0
    def div(a,b):assert b;return vals[(log[a]-log[b])%(q-1)] if a else 0
    def mu(d):assert (q-1)%d==0;return {vals[k*((q-1)//d)] for k in range(d)}
    print('field',n,hex(f),'primitive generator',g)
    return mul,div,mu

def span(*xs):
    s={0}
    for x in xs:s|={x^a for a in s}
    return s

INF=-1

def support(T,div):
    t=T-{0}
    return {0,INF}|{div(a,b) for a in t for b in t}

def cayley(mul,div,mu):
    w=next(a for a in sorted(mu(3)) if a!=1);w2=mul(w,w)
    def toz(t):
        if t==INF:return 1
        if t==w2:return INF
        return div(t^w,t^w2)
    def tot(z):
        if z==1:return INF
        return div(w^mul(w2,z),z^1)
    return toz,tot

def m9():
    mul,div,mu=field(6,0x43)
    E={0}|mu(7); z,t=cayley(mul,div,mu)
    omega={t(x) for x in mu(9)}
    assert omega==E|{INF}
    Aset={tuple(sorted(span(1,a))) for a in E-{0,1}}
    assert len(Aset)==3
    checked=set(); admissible=0; invariant=0
    for a0 in Aset:
        A=set(a0)
        for b in set(range(64))-E:
            T=span(*A,b); key=tuple(sorted(T))
            if key in checked:continue
            checked.add(key)
            S=support(T,div)
            if len(S)!=45:continue
            admissible+=1
            Z={z(x) for x in S};assert not ({0,INF}&Z)
            root=min(mu(9)-mu(3))
            if {mul(root,x) for x in Z}==Z:invariant+=1
    print('m9 distinct spaces',len(checked),'admissible',admissible,'invariant',invariant)
    assert invariant==0

def m45():
    mul,div,mu=field(12,0x1053)
    z,t=cayley(mul,div,mu)
    S={t(x) for x in mu(45)}
    assert len(S)==45 and {0,1,INF}<=S
    candidates=S-{0,1,INF}; assert len(candidates)==42
    spaces=set();contained=0; exact=0
    for a,b in combinations(sorted(candidates),2):
        T=span(1,a,b)
        if len(T)!=8:continue
        key=tuple(sorted(T))
        if key in spaces:continue
        spaces.add(key)
        if not T<=S:continue
        contained+=1
        if support(T,div)==S:exact+=1
    print('m45 distinct spaces',len(spaces),'contained',contained,'exact',exact)
    assert exact==0

if __name__=='__main__':m9();m45()
