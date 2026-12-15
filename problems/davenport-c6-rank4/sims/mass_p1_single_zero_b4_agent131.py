"""Exact residual pure mass-p, two-minority-pair obstruction.
For use after deleting a zero pair from the mass-p+1 B=4 frontier.
All primes >=13 covered by rational root-arrangement transfer; F_11
checked explicitly, with exact finite-field annihilator checks.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations
from math import lcm
from mass_p1_two_actual_exceptions_agent131 import ES, profiles, dot, K, exact_dual

def grid(E, ns):
    counts=list(product(*(range(n+1) for n in ns)))
    rows=[x for x in counts if x<=tuple(n-i for n,i in zip(ns,x))]
    assert rows[0]==(0,0,0,0)
    mats=[]
    for Q,G in profiles(E):
        js=[j for j in counts if sum(j)%2==0 and
            all(G[w]+sum(n-i if dot(w,t) else i
                         for n,t,i in zip(ns,E,j))>2
                for w in range(16))]
        def weight(x,j):
            out=1
            for n,a,b in zip(ns,x,j):out*=K(n,a,b)
            return out
        if js:mats.append(tuple(tuple(weight(x,j) for x in rows) for j in js))
    return rows,mats

def mod_dual(M,p):
    piv={}
    for i,row in enumerate(M):
        v=[x%p for x in row];z=1;cert={i:1}
        for j in range(len(v)):
            if not v[j]:continue
            if j not in piv:
                a=pow(v[j],-1,p)
                piv[j]=([x*a%p for x in v],z*a%p,
                         {k:x*a%p for k,x in cert.items()})
                break
            a=v[j];w,b,c=piv[j]
            v=[(x-a*y)%p for x,y in zip(v,w)];z=(z-a*b)%p
            for k,x in c.items():cert[k]=(cert.get(k,0)-a*x)%p
        else:
            if z:
                assert all(sum(x*M[k][j] for k,x in cert.items())%p==0
                           for j in range(len(row)))
                assert sum(cert.values())%p==z
                return True
    return False

def small_prime_factors(n):
    n=abs(n)
    assert n
    for p in (2,3,5,7,11):
        while n%p==0:n//=p
    assert n==1, ("uncovered prime",n)

def certificate(mats,missing,p=0):
    assert 0 not in missing
    for A in mats:
        M=[tuple(row[i] for i in missing) for row in A]
        if p:
            if mod_dual(M,p):return True
        else:
            d=exact_dual(M)
            if d:
                rhs,_=d
                small_prime_factors(rhs)
                return abs(rhs)
    return None

def check(E,ms):
    B=[i for i,m in enumerate(ms) if m<0]
    N=[i for i,m in enumerate(ms) if m>=0]
    ns=tuple(1 if m<0 else 2*m+1 for m in ms)
    assert sum(ns)==8
    last=N[-1];D=2*ms[last]+1
    forms=[]
    for i,m in enumerate(ms):
        if m<0:forms.append((F(1),F(0)))
        elif i==last:
            forms.append((F(4-len(B),D),F(-(2*ms[N[0]]+1),D) if len(N)>1 else F(0)))
        else:forms.append((F(0),F(1)))
    assert sum(n*a for n,(a,b) in zip(ns,forms))==4
    assert sum(n*b for n,(a,b) in zip(ns,forms))==0
    rows,mats=grid(E,ns)
    den=lcm(*(q.denominator for f in forms for q in f))
    small_prime_factors(den)
    L=[(int(den*(sum(x*a for x,(a,b) in zip(row,forms))-2)),
        int(den*sum(x*b for x,(a,b) in zip(row,forms)))) for row in rows]
    roots=set()
    for a,b in L:
        if b:
            small_prime_factors(b);roots.add(F(-a,b))
        elif a:small_prime_factors(a)
    for x,y in combinations(roots,2):
        small_prime_factors((x-y).numerator)
        small_prime_factors((x-y).denominator)
    # A noncommon singleton is permitted to have scalar zero.
    forbid=[(i,1) for i in N]+[(i,0) for i in N if ms[i]>0]
    stats=Counter()
    for x in [None]+sorted(roots):
        if x is not None and any(forms[i][0]+x*forms[i][1]==v for i,v in forbid):
            stats["forbidden"]+=1;continue
        missing=[i for i,(a,b) in enumerate(L)
                 if (a==0 and b==0 if x is None else a+b*x==0)]
        rhs=certificate(mats,missing)
        assert rhs,(E,ms,x)
        stats["rational_dual"]+=1
        stats["rhs_"+str(rhs)]+=1
    # Recheck every admissible F_11 parameter, including generic residues.
    p=11
    f=[tuple(q.numerator*pow(q.denominator,-1,p)%p for q in ab) for ab in forms]
    for x in range(p):
        if any((f[i][0]+x*f[i][1])%p==v for i,v in forbid):continue
        missing=[i for i,(a,b) in enumerate(L) if (a+b*x)%p==0]
        assert certificate(mats,missing,p),(E,ms,p,x)
        stats["F11_dual"]+=1
    return stats

def main():
    stats=Counter();count=0
    for E in ES:
        for ms in product(range(-1,3),repeat=4):
            if sum(max(0,m) for m in ms)!=2 or sum(m<0 for m in ms)<2:continue
            stats.update(check(E,ms));count+=1
    assert count==88
    print("PASS",count,"ordered support/mass patterns",dict(sorted(stats.items())))
    print("all primes >= 11; all zero singleton scalars included")
if __name__=="__main__":main()
