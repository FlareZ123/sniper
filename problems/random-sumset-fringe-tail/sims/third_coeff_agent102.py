from fractions import Fraction as F
from math import comb, factorial

def I(j):
    return F(2, (2**j)*(j+1))

def A(q):
    # 2 int_0^1 min(c,1-c)^(q-3) * signed-triple volume dc
    j=4*sum(F(co,q-2+k)*(F(1,2)**(q-2+k)-F(1,4)**(q-2+k))
            for k,co in enumerate([-1,12,-48,64]))
    return F(20,3)*I(q)-j/6

def B(q): return 4*I(q)-F(8,3)*I(q+1)
def C(q): return I(q)+2*I(q+1)-F(8,3)*I(q+2)

def coeff(q,e):
    center=F(8,3)*comb(q,4)*I(q-1)/factorial(e)
    center+=comb(q,3)*A(q)/factorial(e-1)
    center+=F(comb(q,2),2)*B(q)/factorial(e-2)
    right=F(q,2)*C(q)/factorial(e-3)
    return center/factorial(q), right/factorial(q)

for q in range(5,101):
    e=q*q-3*q+5
    a,b=coeff(q,e)
    assert 0<a<b
    assert 0<A(q)<=8*I(q)
    assert 0<B(q)<=4*I(q)
    assert C(q)>=I(q)
    if q<=10: print(f'q={q}, e={e}, right_lower/center={b/a} ~= {float(b/a):.8f}')
print('PASS exact comparisons for q=5..100')
