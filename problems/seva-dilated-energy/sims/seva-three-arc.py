from fractions import Fraction
arcs = [(6,59),(119,132),(183,237)]
for q in (360,361):
    a = [int(any(l<=i<h for l,h in arcs)) for i in range(q)]
    r = [sum(a[i]*a[(i+t)%q] for i in range(q)) for t in range(q)]
    def R(j):
        return 2*r[(j//2)%q] if j%2==0 else r[(j//2)%q]+r[(j//2+1)%q]
    numerator = sum(2*R(j)*r[j%q]+R(j)*r[(j+1)%q]+R(j+1)*r[j%q]+2*R(j+1)*r[(j+1)%q] for j in range(2*q))
    assert numerator == {360:17841368,361:17824238}[q]
    print(q, sum(a), numerator, Fraction(numerator,24*sum(a)**3))
