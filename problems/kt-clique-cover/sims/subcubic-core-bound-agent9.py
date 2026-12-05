from fractions import Fraction as F
A=F(5,4); B=F(247,200); z=F(625,1024); R=F(4,3); u=F(7,8)
assert z==A**4/4
assert all(j*z/B**j<=1 for j in (1,2,3))
assert z*(3/B**4+1/B**5)<1
assert F(3,2)/(1-z**3/3)<2
assert R*u**4<1
assert R*u**4<F(19,20)**4
assert R*F(4,5)**4<F(19,20)**4
assert F(3,2)*(1/(1-1/R)+1/(1-R*u**4))<13
base=F(247,250)**50/z
assert base<1
assert 650*301*F(19,20)**300<F(1,2)
assert 2*base**300<F(1,2)
assert F(302,301)*F(19,20)<1
assert 3<F(3,2)**3
assert 3*z>F(3,2)>F(6,5)
print('All weighted branching, geometric sum, and threshold inequalities PASS')
