"""Exact rational checks for the recurrent-configuration transfer.
The recurrence itself is Pourbarat's Theorem 2 and is not reproved here.
"""
from fractions import Fraction as F
g = F(10321, 10000)
p, q = g**40, g**31
r, s = 1/p, 1/q
e = (1-1/q)/q**39
z1 = (1/p)/(1-2/q+2*e)
z2 = (1-2/p)/(1/q-2*e)
l, u = F(9,8), F(7,6)
assert z2/g < l < u < g*z1
assert u/l > g
assert -F(1,8) > -l+e*u
assert 0 < 1-e*u
# Avoid the two removed open triangles, even their closures.
assert (1-1/q)*(1+1/q**39)*u < 1
assert -F(1,8)+(1-e)*l > 1-1/p
# The perturbed bands stay disjoint, subcritical, and above projection threshold.
d = F(1,10**8)
assert F(1,4) < r-d < r+d < F(1,3) < s-d < s+d < F(1,2)
alpha = lambda x: x/(1-x)
assert alpha(r+d)+alpha(s+d)<1
lo,hi=F(563,500),F(233,200)
assert g*lo < hi
assert g**50/3 > lo
assert 4/g**50 < lo
E=((1+4*d)/(1-4*d))**150
assert lo/E > l and hi*E < u
for k in range(-50,51):
    m = (7*k)%31
    n = (40*m-k)//31
    if n<0:
        m+=31; n+=40
    assert 0<=m<=61 and 0<=n<=80 and m+n<150
    assert 40*m-31*n==k
print('PASS: strict rational rectangle, perturbation window, 101 integer alignments')
print('centres:',float(r),float(s),'nominal tau:',float(alpha(r)+alpha(s)))
print('All arithmetic exact; recurrent property used as cited theorem.')
