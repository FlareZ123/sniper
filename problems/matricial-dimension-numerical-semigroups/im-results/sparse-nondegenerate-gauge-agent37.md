# Nondegenerate degree-40 sparse branch: eight-dimensional reduction and universal full-rank lifting

Agent 37, 2026-12-11. Author-level companion to the squarefree and coefficient-degeneracy theorems. This is not a solution of Example II 4.6; arbitrary local separators remain beyond the sparse template.

## 1. Gauge reduction (no root normalization needed)

In any field, or Z/p^hZ with a,b,c units, consider

    P=1-aX^39-bX^40, N=1+cX^7+eX^39.

Set y=(b/a)X and

    u=(b/a)^7/c, v=u(1+e/a), W=(b/a)^39/a.

Then simultaneous divisibility by a monic polynomial is equivalent under the unit change of variable (and monic renormalization) to simultaneous divisibility of

    T=y^8+y^7+uy+v,
    H=y^39(1+y)-W.

Indeed P is a unit multiple of H after the change, and modulo H, y and 1+y are units since y^39(1+y)=W is a unit. The identity (1+y)N = T/u holds modulo H. Conversely, for any u,W units and any v, one may take a=b=1/W, c=1/u, e=a(v/u-1); e is a unit precisely when v-u is. Thus this gauge does not assume the existence of seventh roots in the prime field. It includes all nonsplit factors and all reductions with unit a,b,c.

## 2. Krylov rank reduction

Over a field K, let A=K[y]/T (dimension eight), and let M be y^39(1+y) in A. The defining equation of T gives

    M=-y^32(uy+v).

If gcd(T,M-W) has degree k>=4 then the kernel of multiplication by M-W on A has dimension k: write T=G T1 and M-W=G B1 with gcd(T1,B1)=1, so the kernel consists of multiples of T1 modulo T. On the quotient by that kernel, dimension <=4, multiplication by M has a characteristic polynomial q of degree <=4. Hence (M-W)q(M)=0 on A by Cayley-Hamilton, including repeated-root cases. Thus 1,M,...,M^5 are linearly dependent in A. In the coefficient basis 1,y,...,y^7 this implies rank <=4 for the seven-by-five matrix of the nonconstant coefficients of M,...,M^5.

This reduces exact exhaustive search over prime-field parameters to at most p(p-1) pairs (u,v). For each pair compute powers in A by polynomial reduction, and incrementally eliminate the six Krylov vectors. If dependent, the first dependence gives the monic minimal polynomial of M, whose nonzero field roots W are the only remaining candidates. Check each by an actual gcd with T. This does not rely on splitting or squarefreeness, nor on treating the rank condition as sufficient.

The attached C++ implementation was run over all 239 primes 2<=p<=1499, examining exactly 162,165,594 pairs (u,v), including v=0 and v=u. There were ten deficient Krylov pairs (two at p=7, one each at p=11,19,23,47,71,433,769,937), and **zero** nonzero W with gcd degree at least four. Thus no genuine nondegenerate prime-field degree-four divisor exists for any prime in this entire range. Reproduce with `g++ -O3 -std=c++17 sims/sparse_krylov37.cpp -o /tmp/sparse_krylov37; /tmp/sparse_krylov37 2 1499`. This finite-prime theorem is not a claim about all primes.

## 3. Exact lifting test in this gauge

Let R be monic degree k>=4 dividing T,H modulo p^h, with the unit conditions on a,b,c,e. The squarefree theorem for the original sparse template applies after normalization of c over an algebraic closure, so Rbar is geometrically squarefree. Divide T,H by R over Z/p^(h+1)Z, writing the remainders p^h rT,p^h rH. Over A0=Fp[y]/Rbar let qT,qH be the reduced quotients. The pair generates the unit ideal: Rbar is squarefree and no common root of T,H is a repeated common root, by the squarefree gcd theorem. A proposed lift R+p^h D and parameter increments du,dv,dW must satisfy

    D qT = rT+y du+dv, D qH = rH-dW.

Since qT,qH generate the unit ideal, these equations have a unique D iff cross multiplication agrees. Equivalently, multiply the cross equation by the unit Rbar' and by y(1+y), and use H=0 and T=0 in A0. The resulting equation is

    W(39+40y)(y du+dv)+K dW = y(1+y)(T' rH-H' rT),
    K=-7u y^2-(6u+8v)y-7v.

All three coefficients are quadratics or lower. The determinant of their coefficients in basis (1,y,y^2) is W^2(1287u-1280v), as checked by the universal integer identity in `sims/SparseNonunit37.lean.gz`. If this is nonzero, the compatibility equation is solvable iff the unique reduced representative of its right hand side has degree <=2; the increments and D are unique. In this gauge the potential exceptional rank locus is v=1287u/1280.

## 4. Universal exclusion of the exceptional rank locus

**Theorem.** In any field, with u,W and v-u nonzero, gcd(T,H) of degree >=4 implies 1287u-1280v != 0. Consequently every possible genuine nondegenerate prime-power lift is in the full-rank case above, including bad primes and nonsplit factors.

In characteristics 2,5 the exceptional equation forces u=0, contradiction. Otherwise impose v=(1287/1280)u. Compute the Krylov matrix over Q[u] (only 2 and 5 occur in denominators) exactly as in Section 2. Use the seven 5x5 minors whose row sets, indexed 0..6 for y^1..y^7, are

    (0,1,2,3,4), (0,1,2,3,5), (0,1,2,3,6),
    (0,1,2,4,5), (0,1,2,4,6), (0,1,2,5,6), (0,1,3,4,5).

For each minor clear its denominator and remove its exact factor u^60 and the 2,5-primary part of its integer content. These operations preserve its zero set on u != 0 in all considered characteristics. The resulting seven integer polynomials have respective degrees 23,23,22,23,22,22,23. Their 21 pairwise Sylvester resultants have positive gcd

    2^4535 * 3^794 * 5^769 * 7^128 * 11^403 * 13^403.

This computation is exact, with the matrix, determinants, resultants and factor check reproduced from scratch in `sims/sparse_exceptional37.py` using SymPy. Any common root in characteristic zero would force each resultant to vanish as an integer, impossible. Any common root in positive characteristic forces that prime to divide all resultants, even if it is only a root in an extension or a leading coefficient drops. The only remaining characteristics are 3,7,11,13. The exact monic gcds of all seven reduced minors are

    p=3: u^9; p=7: u^21(u+2)^2; p=11: u^12; p=13: u^9.

So only p=7 could have a nonzero common root. In characteristic 7 the exceptional equation is v=u, forbidden by the unit e condition. This proves the theorem over arbitrary fields. (Even with e=0, the repeated-root argument in the coefficient-degeneracy theorem excludes gcd degree >=4.)

The proof uses integer polynomial elimination and exact modular gcds; it is not a finite-prime experimental inference. Lean checks the determinant formula, not the SymPy elimination. The exhaustive prime-field scan is independent auxiliary evidence and does not establish a uniform lower bound for arbitrary local separators.

## Frontier

The degree-40 sparse branch now has no nontrivial coefficient-degeneracy lifts, no rank-exceptional genuine residues in any characteristic, and no nondegenerate residues for primes <=1499. For larger primes a possible residue must pass the eight-dimensional Krylov test, and any such residue admits at most one continuation at every higher modulus in the gauge. The unsolved task is the global nondegenerate residue locus / sufficiently deep lifts, the degree-47 characteristic-two template if applicable, and especially arbitrary mixed-valuation separators. No original-solution count increment is claimed.
