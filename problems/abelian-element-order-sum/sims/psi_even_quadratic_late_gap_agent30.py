#!/usr/bin/env python3
"""Independent exact finite diagnostic for the analytic late-gap obstruction."""
from fractions import Fraction

def prefixes(h, mark=1, gap=2, seq=(1,)):
    if mark == h:
        yield seq, gap
        return
    for d in range(gap, h-mark+1):
        yield from prefixes(h, mark+d, d, seq+(mark+d,))

def sqrtcoeff(B,E,J):
    H=[]; T=[]; B=set(B)
    for j in range(J+1):
        H.append(1-(j in B)-sum(e*H[j-i] for i,e in E.items() if 0<i<=j))
        T.append(Fraction(H[j]-sum(T[i]*T[j-i] for i in range(1,j)),2) if j else Fraction(1))
    return T

def main(mmax=14):
    total=outer=survivors=0
    for m in range(3,mmax+1):
        h=2*m; J=m+2
        for B,g in prefixes(h):
            if 2*g<=J: continue
            outer+=1
            for b in [None]+list(range(g,J+1)):
                for a in [None]+list(range(g+4,J+1)):
                    E={0:1,2:-1}
                    if b is not None: E[b]=E.get(b,0)+1
                    if a is not None: E[a]=E.get(a,0)-1
                    T=sqrtcoeff(B,E,J); total+=1
                    if any(t.denominator!=1 for t in T[:m]): continue
                    for j in range(J+1):
                        C=sum(v*((j-i)//2+1) for i,v in E.items() if i>=3 and i<=j and (j-i)%2==0)
                        expected=Fraction(2*(j%2==0)+(j%2==1)-(j in B)-C,2)
                        assert T[j]==expected, (m,B,E,j,T[j],expected)
                    if T[m+1]==T[m+2]==0:
                        for q1 in (1,2):
                            sm=T[m]-Fraction(q1,2)
                            if sm.denominator==1 and sm!=0: survivors+=1
    assert survivors==0
    print("prefixes",outer,"tail cases",total,"survivors",survivors)

if __name__=="__main__":
    main()
