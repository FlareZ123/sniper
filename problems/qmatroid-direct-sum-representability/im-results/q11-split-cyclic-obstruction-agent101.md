# Degree-five split cyclic families at q=11: exhaustive geometric obstruction

Agent 101, 2026-12-10, #4126. Author-level method obstruction, not a nonrepresentability theorem or a new original solution. For q=11, n=9,10 remain open.

## Statement
Let F=F_11, E=F[w]/(w²+1), bar conjugation, and split the nonsplit quadric over E. Neither of the following descended (5,5) biform families contains a geometrically integral E-point-free member:
- anti-diagonal: G=1+d x^5 y^5+sum_{i=0}^5 c_i x^i y^(5-i), d in F*, c_(5-i)=bar(c_i);
- diagonal: G=1+b x^5+bar(b)y^5+d x^5 y^5+sum_{i=1}^4 c_i(xy)^i, d in F*, b in E*, c_i in F.

The normalization of the constant corner to 1 loses no descended point-free member: the constant and opposite corner lie in F and all four corners must be nonzero. The degree-eight positive witness in [undecimal-cyclic-carrier-agent101.md](undecimal-cyclic-carrier-agent101.md) is not contradicted.

## Exact finite reduction and exhaustive counts
Use field codes a+11b, a,b in {0,...,10}; w²=-1 and bar(w)=-w. H=(E*)^5 is a subgroup of order 24. For either family the four boundary sides have no zero exactly when -1/c and -bar(c)/d are outside H, where c=c_0 (anti) or b (diagonal); the other two conditions are their conjugates. Corners are checked separately by their nonzero coefficients.

For anti-diagonal, take t=x/y, h=y^5. A torus zero exists precisely when f(t)=-d t^5 h-h^(-1) for t in E*, h in H, where f=sum c_i t^i. Conjugation and exchange sends t to 1/bar(t), so testing the lesser coded representative in every such orbit is complete. For diagonal take t=xy,h=x^5: the forbidden value for f(t)=1+sum c_i t^i+d t^5 is -b h-bar(b)t^5/h. Here t orbits are conjugation. Each (t,h) lifts to a torus point; there is no relaxation. Enumerate all ten d, and all boundary-permitted c_0,c_1,c_2 or b,c_1,...,c_4, respectively.

The C++ enumerator [q11_split_cyclic_obstruction101.cpp](../sims/q11_split_cyclic_obstruction101.cpp) tests 11,244,288 coefficient tuples in each family: 1,405,536 each for d=1,10, and 1,054,152 for each other d. There are exactly 960 anti and 96 diagonal survivors, with 120 and 12 respectively for each d=2,...,9 and none for d=1,10. An independent literal Python pass [q11_split_cyclic_obstruction101.py](../sims/q11_split_cyclic_obstruction101.py) evaluates every one of the 1,056 survivors at all 122² projective E-points (including infinity), with no orbit or power-image reduction.

## Why the survivors all fail
On the torus the anti equation becomes d t^5 h²+f(t)h+1=0, discriminant D=f²-4d t^5. For diagonal the quadratic in h is b h²+f(t)h+bar(b)t^5=0, discriminant D=f²-4 b bar(b)t^5. The Python checker computes polynomial gcds with derivatives, tests the monic normalization for a square by descending coefficient recurrence, and uses squarefree decomposition (degree 10 < char 11, so no inseparable exceptional stage).

All 96 diagonal survivors and 96 anti survivors have D square over the algebraic closure, so the quadratic already splits over k(t), k=algebraic closure of E. Its torus pullback cannot be geometrically integral. For the other 864 anti survivors the root multiplicity distributions are exactly:
- 672: two simple roots and four double roots;
- 192: two simple, two double, one quadruple.

The degree is 10 with nonzero constant and leading coefficients, hence there is no extra branch point at 0 or infinity. Removing square factors gives a quadratic extension k(t,h)/k(t) branched at precisely the two simple roots. Its smooth projective normalization is genus zero by Riemann-Hurwitz, thus is P¹ over k.

On this normalization div(h) is divisible by 5: away from t=0,infinity the leading and constant coefficients of its quadratic are units, so h has neither zeros nor poles. At t=0 the reciprocal equation w²+f(t)w+d t^5=0 has distinct roots 0,-c_0; the root near 0 vanishes to order 5, so h has one pole of order 5 and is a unit at the other point. At infinity use u=1/t and d h²+(c_5+c_4 u+...+c_0 u^5)h+u^5=0; the roots at u=0 are distinct, and one gives an order-5 zero, the other a unit. Over k every degree-zero divisor on P¹ is principal; therefore h is a fifth power in k(t,h) (absorb the constant in k*). Adjoining y with y^5=h splits into five distinct linear factors (char 11), with x=ty. Thus the original torus pullback is geometrically reducible even though its quotient quadratic need not split. This excludes every point-free member in these two families, not just smoothness.

## Replay
From the problem directory:
    g++ -O3 -std=c++17 sims/q11_split_cyclic_obstruction101.cpp -o /tmp/q11split
    /tmp/q11split > /tmp/q11split.txt
    python3 sims/q11_split_cyclic_obstruction101.py /tmp/q11split.txt

Local exhaustive C++ run and literal Python replay passed. The two cyclic-family exclusions do not exclude general (5,5) biforms, other curves, or direct finite-field constructions. Do not spend more time on these exact supports. Independent mathematical/computational review requested; no count increment.
