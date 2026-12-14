#!/usr/bin/env python3
"""Exact diagnostic for the all-parameter imaginary-axis count.
Requires SymPy. All determinant coefficients and Sturm operations are exact.
"""
import itertools
from sympy import Matrix, Poly, Rational, QQ, S, sign, symbols
t = symbols("t")

def det_t(lam,m,n):
    g=[S.One]
    for k in range(1,n+2*m-1):
        g.append(g[-1]*(lam+k-1)/k)
    b=[sum(g[j]*g[k-j]*t**j for j in range(k+1))
       for k in range(n+2*m-1)]
    return Poly(Matrix([[b[n+i+j] for j in range(m)] for i in range(m)])
                .det(method="domain-ge"),t,domain=QQ)

def expected(m,n,lam):
    L=int(lam); w=n+m-1
    if lam==L:
        if m>2*L: return None
        return min(m,2*L-m)//2 if w%2 else 0
    h=min(L,max(m-L,0))
    if m<=2*L:
        B=min(m,2*L-m)//2 if w%2 else 0
    else:
        B=(m-2*L)//2 if n%2 else 0
    return B+(h+(n+L)%2)//2

def peel(p,a):
    f=Poly(t-a,t,domain=QQ); k=0
    while p.degree()>0 and p.eval(a)==0:
        p=p.exquo(f); k+=1
    return p,k

def sturm_open(p,a,b):
    # Positive scalings preserve a Sturm sequence. The pseudo-remainder
    # equals lc(g)**(deg(f)-deg(g)+1) times the rational remainder.
    assert p.eval(a)!=0 and p.eval(b)!=0
    f=p.clear_denoms(convert=True)[1].primitive()[1]
    if f.degree()<=0: return 0
    g=f.diff().primitive()[1]
    sa=[sign(f.eval(a)),sign(g.eval(a))]
    sb=[sign(f.eval(b)),sign(g.eval(b))]
    while not g.is_zero:
        h=f.prem(g)
        if h.is_zero: break
        e=f.degree()-g.degree()+1
        if g.LC()>0 or e%2==0: h=-h
        h=h.primitive()[1]
        sa.append(sign(h.eval(a))); sb.append(sign(h.eval(b)))
        f,g=g,h
    def var(seq):
        seq=[x for x in seq if x]
        return sum(x!=y for x,y in zip(seq,seq[1:]))
    return var(sa)-var(sb)

def check(lam,m,n):
    p=det_t(lam,m,n); want=expected(m,n,lam)
    if want is None:
        assert p.is_zero,(lam,m,n,"zero")
        return "zero"
    assert not p.is_zero,(lam,m,n,"nonzero")
    p,k0=peel(p,0); p,k1=peel(p,-1)
    assert k1==(m*(n+m-1))%2,(lam,m,n,"origin",k1)
    nr=sturm_open(p,-1,0)
    assert nr==want,(lam,m,n,"imaginary count",nr,want)
    return "nonzero"

def main():
    params=[Rational(x) for x in ["1/4","1/2","3/4","99/100","1",
       "101/100","5/4","3/2","7/4","199/100","2","201/100","9/4",
       "5/2","11/4","299/100","3","301/100","7/2","399/100","4",
       "401/100","9/2","5","11/2","6"]]
    cases=list(itertools.product(params,range(2,7),range(4)))
    counts={"zero":0,"nonzero":0}
    for i,(lam,m,n) in enumerate(cases,1):
        counts[check(lam,m,n)]+=1
        if i%100==0: print("PASS prefix",i,"of",len(cases),flush=True)
    print("PASS",len(cases),"exact cases;",counts["zero"],"identically zero;",
          counts["nonzero"],"nonzero with exact imaginary count and origin parity")
if __name__=="__main__": main()
