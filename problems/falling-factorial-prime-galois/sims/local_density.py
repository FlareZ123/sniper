"""Exact congruence certificate. Python 3 + SymPy, no floating point."""
import sympy as s
from math import lcm, gcd
from collections import Counter
x=s.symbols('x')

def poly(expr,q): return s.Poly(expr,x,modulus=q)
def powmod(a,m,f):
    z=poly(1,f.get_modulus())
    while m:
        if m&1: z=(z*a).rem(f)
        a=(a*a).rem(f); m//=2
    return z

def order(a,f,q):
    if a.rem(f).is_zero: return 1
    n=q**f.degree()-1
    for ell in s.factorint(n):
        while n%ell==0 and powmod(a,n//ell,f).is_one: n//=ell
    assert powmod(a,n,f).is_one
    assert all(not powmod(a,n//ell,f).is_one for ell in s.factorint(n))
    return n

def irreducible(f,q):
    d=f.degree()
    X=poly(x,q)
    assert d>0 and f.LC()==1
    return (powmod(X,q**d,f)-X).rem(f).is_zero and all(
        s.gcd(f,(powmod(X,q**(d//ell),f)-X).rem(f)).degree()==0
        for ell in s.factorint(d))

def data(q):
    g=poly(x**q-x,q); entries={}; period=1
    for r in range(1,q):
        B=poly(s.prod(x-j for j in range(r)),q)
        for k in range(q):
            H=g*B.diff()-k*B
            lc,factors=H.factor_list()
            product=poly(lc,q)
            for f,e in factors:
                assert irreducible(f,q)
                product*=f**e
            assert H==product
            orders=[order(g,f,q) for f,e in factors]
            for o in orders: period=lcm(period,o)
            entries[r,k]=(B,H,list(zip(factors,orders)))
    return g,entries,period

def char(v,q):
    z=pow(int(v)%q,(q-1)//2,q)
    return -1 if z==q-1 else z

def table(q):
    g,entries,L=data(q); P=lcm(4,q*q*L)
    lookup={}
    for (r,k),(B,H,factors) in entries.items():
        seqs=[]
        for (f,e),o in factors:
            b=B.rem(f); a=g.rem(f); z=poly(1,q); seq=[]
            if a.is_zero: seq=[1]
            else:
                for j in range(o):
                    v=(z*b+poly(1,q)).rem(f)
                    u=powmod(v,(q**f.degree()-1)//2,f)
                    assert u.is_zero or u.is_one or u==poly(-1,q)
                    c=1 if u.is_one else 0 if u.is_zero else -1
                    seq.append(c**e)
                    z=(z*a).rem(f)
                assert z.is_one
            seqs.append(seq)
        lookup[r,k]=seqs
    def sign(n):
        r=n%q; m=n//q
        c=char((-1)**((n-1)//2)*r,q)
        for seq in lookup[r,m%q]: c*=seq[m%len(seq)]
        return c
    out={n for n in range(1,P,2) if gcd(n,P)==1 and sign(n)==-1}
    print('q',q,'order lcm',L,'period',P,'negative',len(out),'/',s.totient(P))
    # independent small-degree direct discriminants over the field
    for n in range(q+2,50,2):
        if n%q:
            F=poly(s.prod(x-j for j in range(n))+1,q)
            assert sign(n)==char(F.discriminant(),q)
    return P,out

def combine(a,b,make_set=True):
    P,A=a;Q,B=b;h=gcd(P,Q)
    badA=Counter(i%h for i in range(1,P) if gcd(i,P)==1 and i not in A)
    badB=Counter(i%h for i in range(1,Q) if gcd(i,Q)==1 and i not in B)
    L=lcm(P,Q); d=int(s.totient(L))
    bad=sum(c*badB[r] for r,c in badA.items())
    print('union period',L,'common',h,'success',d-bad,'/',d,s.Rational(d-bad,d))
    return (L,{i for i in range(1,L) if gcd(i,L)==1 and (i%P in A or i%Q in B)}) if make_set else (L,d-bad,d)

if __name__=='__main__':
    t2=(8,{3,5}); t3=table(3); t5=table(5); t7=table(7)
    assert t3==(36,{7,13,17,19,23,29})
    assert (t5[0],len(t5[1]))==(1200,176)
    assert (t7[0],len(t7[1]))==(268128,36176)
    assert combine(t3,t5,False)==(3600,744,960)
    t=combine(combine(t2,t3),t5)
    assert (t[0],len(t[1]))==(3600,852)
    assert combine(t,t7,False)==(6703200,1365960,1451520)
    print('PASS')
