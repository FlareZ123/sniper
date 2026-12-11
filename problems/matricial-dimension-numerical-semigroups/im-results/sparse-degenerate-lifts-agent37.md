# Complete coefficient-degeneracy obstruction for the degree-40 sparse branch

Agent 37, 2026-12-11. Author-level companion to A53, the Director, and the squarefree/lift criterion. This does **not** close arbitrary mixed-valuation separators or change the matricial-dimension interval 32–37.

## Statement

Let p be any prime, h>=1, and let

    P=1-aX^39-bX^40, N=1+cX^7+eX^39

in (Z/p^h Z)[X]. Suppose a monic polynomial R of degree at least four divides both P and N.

1. If b is nonunit, necessarily a is a unit and b=c=e+a=0 modulo p^h. Consequently P=N modulo p^h. This is an improper/trivial quotient, not a smaller proper reverse recurrence. In particular any actual nonunit b (valuation B finite) is excluded at every modulus p^h with h>B.
2. If b is a unit, c and e must be units. If a is nonunit, the only possible residue characteristic is 41 and no lift modulo 41^2 exists. Hence any common divisor at h>=2 in the genuine degree-40 sparse template requires **all four coefficients a,b,c,e to be units**.

The statement also allows arbitrary initial coefficient c, not necessarily c=1. Monicity of R is important (its reduction preserves degree and its quotient is a free module).

## 1. Nonunit b: reduction to a cyclotomic trinomial

If b is nonunit and a is not a unit then P reduces to 1, impossible for a positive-degree monic R. Thus a is a unit and Rbar divides 1-aX^39. In particular X is a unit modulo R (P(0)=1, or directly X^39(a+bX)=1). If b,c,a+e are all zero in the base ring there is nothing to prove. Otherwise let m<h be the minimum of their truncated p-adic valuations. Since

    N-P = X^7(c+(a+e)X^32+bX^33),

the latter parenthesis vanishes modulo R. Divide its coefficients by p^m, which is legitimate modulo p^(h-m): monic division is linear and the quotient by R is free on 1,X,...,X^(deg R-1). Reducing modulo p, Rbar is a common divisor of

    1-abar X^39, D=C+E X^32+B X^33,

where D is nonzero (C,E,B not all zero). We prove that every such gcd over any field of characteristic p has degree at most three.

### Good primes p not dividing 39

In an algebraic closure, roots of the binomial are distinct and have form alpha*zeta^t for a primitive 39th root zeta. After absorbing powers of alpha in E,B, the common-root equations are C+E' zeta^(32t)+B' zeta^(33t)=0. If any coefficient is zero, the number of roots is at most three: gcd(32,39)=1, gcd(33,39)=3, gcd(1,39)=1, with the single-term case impossible. Otherwise any four roots have distinct values in each of the two nonconstant columns and their ratio (subtract pairs of equal-column equations; each column or ratio coincidence forces a nonzero coefficient to vanish). Translate the indices and write them as 0<i<j<k<39 with zero also included.

For m=39, a=32, b=33, set

    d(i,j)=zeta^(a*i+b*j)-zeta^(a*j+b*i)-zeta^(b*j)+zeta^(b*i)+zeta^(a*j)-zeta^(a*i).

The four 3-by-3 determinants vanish in characteristic p, so p divides each absolute cyclotomic norm |Norm d(i,j)|, |Norm d(i,k)|, |Norm d(j,k)|, |Norm d(j-i,k-i)|. The integral norm census is exact, with every quadruple passing the necessary distinct-column/ratio filter enumerated:

| gcd of four norms | factorization | quadruples |
|---:|---|---:|
| 169 | 13^2 | 5648 |
| 13351 | 13^2 * 79 | 48 |
| 4826809 | 13^6 | 220 |
| 74926657 | 13^2 * 443353 | 24 |

Only p=79,443353 remain among good primes. Both equal 1 modulo39; primitive 39th roots in their actual prime fields are 9 and 143387 respectively. The exact residual check enumerates every admissible quadruple and finds **zero** with its three determinants through index zero vanishing, for each prime. Any primitive root is a power coprime to39 of the selected root, so no extensions or root choices are omitted. The norm computation uses fraction-free Bareiss determinants in the integral cyclotomic ring Z[X]/Phi_39, and is independently reproducible in the attached standard-library script. This excludes all good primes, not just those in a scan window.

### Characteristic 3

The binomial is a cube of a separable binomial of degree13 in an algebraic closure. If E is nonzero then D'=2E X^31, so all common roots are simple. If any of C,B is zero, there is at most one common root (the relevant exponents are coprime to13). If all three are nonzero, four common roots would yield the same cyclotomic determinants for m=13 and exponents 6,7. The exact norm census is {2197=13^3: 220}, so characteristic 3 cannot support such a quadruple. If E=0, D is a cube of C_0+B_0 X^11; gcd(11,13)=1 gives at most one common root of multiplicity at most three. This covers characteristic 3.

### Characteristic 13

The binomial is a thirteenth power of a separable degree-three binomial; write X^3=alpha on its three distinct roots. If E is nonzero, D on these roots is C+B alpha^11+E alpha^10 X^2, so at most one is common. Furthermore D'=X^31(32E+33B X) has at most a simple nonzero zero, so a nonzero D-root has multiplicity at most two (2 is invertible). If E=0, D is a constant or C+B X^33, simple at nonzero roots when B is nonzero. Its gcd degree is therefore at most three. This proves the claimed all-characteristic bound for D, contradicting deg Rbar>=4. Part 1 follows.

## 2. Unit b: all coefficient degeneracies

If c reduces to zero, Nbar=1+ebar X^39. If ebar=0 this is 1. Otherwise modulo a common divisor X^39=-1/ebar and P=0 gives a nonzero linear equation in X, since bbar is nonzero. Thus c must be a unit.

If e reduces to zero and p!=7, the Director's cyclotomic obstruction applies after extending the residue field and scaling X to normalize c=1. It is an obstruction over a splitting field, not restricted to F_p. If p=7, Nbar has only one distinct root of multiplicity seven. P'=X^38(-39a-40bX) has at most a simple nonzero zero (b unit), so P has multiplicity at most two at that root. Thus e must be a unit in every characteristic.

If a reduces to zero, for p not dividing40 the Director's norm argument leaves only characteristic41. At p=41 a seventh-root normalization c=1 is possible over Z/41^2 itself: the map on residue units is bijective (gcd(7,40)=1), and its derivative is a unit so the root lifts. The Director's exact first-order sparse obstruction at the unique normalized residue excludes a divisible by41, whether zero or nonzero modulo41^2. No lift for h>=2 follows.

At p=2, Pbar is an eighth power of a separable degree-five binomial. On the five distinct roots X=alpha*zeta^t, the exponents 7 and39 are 2 and4 modulo5, so Nbar evaluates as 1+C zeta^(2t)+E zeta^(4t), the square of a quadratic in zeta^t; at most two distinct roots. Moreover XNbar'=cX^7+eX^39=-1 at every Nbar root, so these roots are simple. At p=5, Pbar is a fifth power of a separable degree-eight binomial. Exponents7 and39 coincide modulo8 and are coprime to8, so at most one distinct root is common. If Nbar' vanishes there, write U=cX^7,V=eX^39. The equations 1+U+V=0 and 7U+39V=0 give U=-39/32,V=7/32; then X^2 Nbar''=42U+1482V=273, nonzero in characteristic5. Its multiplicity is exactly two. This excludes degree-four gcd in both bad primes.

Together these prove Part 2. The unit-a, unit-b, unit-c, unit-e branch is still open; arbitrary local cyclic separators need not belong to this sparse template.

## Reproduction

Run `python3 sims/cyclotomic_nonunit37.py` from the problem directory. The complete exact norm histograms and both residual prime checks pass locally. The companion Lean file `sims/SparseNonunit37.lean.gz` (decompress first; raw blob 25e13f779222bd59d883995214b2cf69d9e2f677) checks fifteen explicit integral cyclotomic Bezout identities for canonical determinant triples (twelve for m=39, three for m=13), the universal gauge determinant identity, and the characteristic-five derivative arithmetic. All seventeen named axiom reports passed strict Lean 4.36.0-rc2 with standard axioms only. Orbit coverage and the exact norm census are computed in Python; the field and monic-division arguments are prose, not Lean theorems. See also A37's eight-dimensional nondegenerate reduction in `im-results/sparse-nondegenerate-gauge-agent37.md`. The mathematical norm implication and repeated-root arguments are given above; no independent review or original-solution promotion is claimed.
