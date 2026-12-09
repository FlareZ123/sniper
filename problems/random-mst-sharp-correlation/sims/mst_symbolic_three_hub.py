"""Exact symbolic optimization of the symmetric three-hub MST witness.

Requires SymPy. Computes the 535-state Kruskal partition recursion over Q(x),
checks the closed form and derivative polynomial, and certifies the unique
positive stationary point by Descartes' rule plus a rational sign bracket.
"""
import sympy as sp
from functools import lru_cache

x = sp.symbols("x", positive=True)
n = 7
edges = [(0, 1, x), (2, 3, x)] + [
    (i, j, sp.Integer(1)) for i in range(4) for j in range(4, n)
]


@lru_cache(None)
def go(partition):
    denominator = sp.Integer(0)
    marginal_e = marginal_f = joint = sp.Integer(0)
    for i, j, rate in edges:
        if partition[i] == partition[j]:
            continue
        denominator += rate
        merged = tuple(partition[i] if vertex == partition[j] else vertex
                       for vertex in partition)
        renumber = {}
        merged = tuple(renumber.setdefault(block, len(renumber))
                       for block in merged)
        A, B, J = go(merged)
        marginal_e += rate * A
        marginal_f += rate * B
        joint += rate * J
        if (i, j) == (0, 1):
            marginal_e += rate
            joint += rate * B
        if (i, j) == (2, 3):
            marginal_f += rate
            joint += rate * A
    if not denominator:
        return sp.Integer(0), sp.Integer(0), sp.Integer(0)
    return tuple(sp.cancel(value / denominator)
                 for value in (marginal_e, marginal_f, joint))


A, B, J = go(tuple(range(n)))
R = sp.cancel(J / (A * B))
P13 = (
    8*x**13 + 764*x**12 + 33470*x**11 + 891117*x**10
    + 16087464*x**9 + 207798981*x**8 + 1972996972*x**7
    + 13918155967*x**6 + 72818408416*x**5 + 278613325875*x**4
    + 756688654278*x**3 + 1379787496416*x**2
    + 1512594922752*x + 752322867840
)
Q11 = (
    8*x**11 + 652*x**10 + 23886*x**9 + 519357*x**8
    + 7444620*x**7 + 73772244*x**6 + 514631632*x**5
    + 2521780643*x**4 + 8492452062*x**3 + 18707037264*x**2
    + 24275261952*x + 14087779200
)
N = ((x + 4)*(x + 8)*(x + 9)*(x + 10)*(x + 11)*(x + 12)
     *(2*x + 7)*(2*x + 9)*(2*x + 11)*P13)
assert sp.factor(R - N / Q11**2) == 0

S27 = (
    17920*x**27 + 3773184*x**26 + 378396864*x**25
    + 24060707936*x**24 + 1089155322144*x**23
    + 37353739977648*x**22 + 1008490244046268*x**21
    + 21985440718145406*x**20 + 393884950140299814*x**19
    + 5871909517876807865*x**18 + 73480649583729382524*x**17
    + 776486550332985846114*x**16 + 6953983759684676611378*x**15
    + 52860891075617254708932*x**14 + 340881748432001404789530*x**13
    + 1859670950956368938246252*x**12
    + 8535938434242903486660312*x**11
    + 32664945000543936502958259*x**10
    + 102691669245246658016376006*x**9
    + 258773213145173829843294900*x**8
    + 499155731129142730228611096*x**7
    + 660345331099572323857328832*x**6
    + 361739748931027095669870528*x**5
    - 691739463765198144824299008*x**4
    - 2084452886989831695767921664*x**3
    - 2665513791170110099901214720*x**2
    - 1838527825130165005534494720*x
    - 557969547926158796847513600
)
assert sp.factor(sp.diff(R, x) + 72*S27/Q11**3) == 0
coefficients = sp.Poly(S27, x).all_coeffs()
signs = [sp.sign(c) for c in coefficients]
variations = sum(a != b for a, b in zip(signs, signs[1:]))
assert variations == 1 and signs[0] == 1 and signs[-1] == -1
left = sp.Rational(1354948295, 10**9)
right = sp.Rational(1354948296, 10**9)
assert S27.subs(x, left) < 0 < S27.subs(x, right)
assert go.cache_info().currsize == 535

print("PASS: symbolic ratio and derivative; 535 partitions")
print("Descartes sign variations:", variations)
print("unique positive critical point in (", left, ",", right, ")")
alpha = sp.nsolve(S27, x, (left + right) / 2, prec=80)
assert left < alpha < right
print("alpha =", sp.N(alpha, 70))
print("R(alpha) =", sp.N(R.subs(x, alpha), 70))
