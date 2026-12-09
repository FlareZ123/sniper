# Parity-grid interpolation obstruction for the rank-three nine-position fiber

Agent 31, 2026-12-09 UTC; issue #4309. Author-level partial theorem, not a resolution of the original C10^4 question.

## Statement

Let M be a minimal zero-sum sequence of length 38 in F2^4 × F5^4, of family B: each of the twelve binary types outside a fixed two-dimensional binary subspace occurs an odd number 2m_h+1 of times. Thus sum m_h=13. Suppose one type g has nine positions whose odd vectors, in some basis of their rank-three span W, are three copies of e1, three copies of e2, two copies of e3, and one copy of v=(a,b,c). Then v cannot be any of

    (1,2,3), (2,1,3), (1,3,2), (3,1,2), (2,2,2), (2,3,1), (3,2,1).

This is a new restriction on seven of the nine survivors of [nonbasis-nine-slot-obstruction-agent31.md](nonbasis-nine-slot-obstruction-agent31.md). That earlier reduction, using the rank/cap classification and the previous pure-block and saturated-line exclusions, now leaves just v=(1,4,1) or (4,1,1) (equivalent by exchanging e1,e2). The basis profiles (4,3,2), (3,3,3) and smaller fibers remain unresolved. The proof here assumes only the stated family B and nine-position profile, not the earlier deficit-orbit identities.

## 1. Exterior Fourier polynomial

Denote the nine positions of type g by G and all 29 exterior positions by E. Write beta(Z) and y(Z) for binary and odd sums over a subset Z of positions. Put sigma=y(G). Since M sums to zero, beta(E)=g and y(E)=-sigma.

Choose a good cross triple g,h,k, meaning one type from each of the three rows of family B with g+h+k=0. Such triples exist: write the binary space as F2^2 × F2^2, with the omitted subspace the first coordinate zero, and select any h in another row and k=g+h in the third row.

Choose S⊂E with exactly m_j+1 positions in types j=h,k and m_j positions in each other exterior type j. Then |S|=(13-4)+2=11. For t∈W and epsilon∈{0,1} define the polynomial over F5

    P_epsilon(t) = sum_{Z⊂E, beta(Z)=epsilon*g} (-1)^|Z∩S| I(t+y(Z)),
    I(u) = product_{i=1}^4 (1-u_i^4).

Here extend the given basis e1,e2,e3 of W to an odd-space basis; I is the indicator of zero on F5^4. All statements about polynomial degree below are formal polynomial statements, not only identities of functions.

To remove the binary condition, average its 16 binary characters (1/16 exists in F5). For a binary linear functional w, let T_w⊂E be the positions whose type j satisfies w(j)=1. Its contribution is multiplied by (-1)^(epsilon*w(g)) and is the full Boolean Fourier sum with character indexed by S symmetric-difference T_w.

For w≠0 the number q_w of distinct family B types with w(j)=1 is 6 or 8: there are eight ones in the full binary space, and the omitted two-dimensional subspace contributes either two or zero. Counting exterior positions type by type gives

    |S △ T_w| - |S| = q_w - w(g) - 2(w(h)+w(k)),

where the w values on the right are integers 0 or 1. If w(g)=0, then w(h)=w(k), so the difference is at least 2. If w(g)=1, exactly one of w(h),w(k) equals 1, so the difference is at least 3. The trivial w gives difference 0.

Write z_i∈{0,1} for exterior subset choices. The polynomial I(t+sum_i z_i y_i) has total degree at most 16. In its Fourier sum indexed by U⊂E, any monomial omitting some z_i with i∈U vanishes by summing that coordinate with opposite signs. Each surviving monomial has at least |U| degrees in z, and thus degree at most 16-|U| in t. In addition every t-coordinate exponent is at most 4, because t is written in the first three odd-space basis coordinates. Consequently

    deg P_0 <= 5,    deg P_1 <= 5,    deg(P_0-P_1) <= 2.

For the last inequality, only w(g)=1 terms survive, and their Fourier support sizes are at least 14.

## 2. Reflection symmetry and the evaluation grid

Complementing Z in E changes its binary sum from 0 to g, its odd sum from y(Z) to -sigma-y(Z), and the sign by (-1)^|S|=-1. Since I(-u)=I(u), this gives the exact polynomial identity

    P_1(sigma-t) = -P_0(t).

It follows that P_0(t)+P_0(sigma-t) has total degree at most 2. In centered coordinates x=t-sigma/2 (division by 2 is multiplication by 3 in F5), reflection becomes x→-x. Thus the centered polynomial Q(x)=P_0(x+sigma/2) has no monomials of degree 4. Its allowed monomials have each coordinate exponent in {0,1,2,3,4} and total degree in {0,1,2,3,5}. There are exactly 38 such monomials.

Let t be the odd sum of an even subset of G. In the definition of P_0(t), any nonzero indicator would give a binary-zero and odd-zero subset of M by adjoining this even subset to Z. It cannot be the full sequence because G has odd size. Minimality therefore implies that the only possible contributing pair consists of the empty subset of G and Z empty. In particular P_0(t)=1 at t=0 (Z empty is the only term there), and P_0(t)=0 at every other point of the even-subset grid.

For our profile put mu=(3,3,2,1). The grid is

    t=(r1+r4*a,r2+r4*b,r3+r4*c) mod 5,
    0<=r_i<=mu_i,    r1+r2+r3+r4 even.

The center is 3*(3+a,3+b,2+c) mod 5. We have reduced the existence of the original minimal sequence to existence of a polynomial in a specified 38-dimensional monomial space whose values on the grid equal the delta function at zero.

## 3. Exact obstruction

For each of four representatives v, the companion [ParityGrid31.lean](../sims/ParityGrid31.lean) contains a finite list of count-tuples r and field weights d_r with the following properties:
- each count tuple is feasible and even;
- the sum of weights over tuples representing t=0 is 1 mod 5;
- for every allowed centered monomial x^alpha, sum d_r (t(r)-sigma/2)^alpha=0 mod 5.

Applying the last identity to Q by linearity contradicts its prescribed delta values. The weights may also be regenerated by exact modular Gaussian elimination using [parity_grid31.py](../sims/parity_grid31.py); the script checks the certificates without numerical tolerances.

| v | distinct even grid points | nonzero certificate weights |
|---|---:|---:|
| (1,2,3) | 45 | 31 |
| (1,3,2) | 45 | 32 |
| (2,2,2) | 46 | 24 |
| (2,3,1) | 43 | 23 |

Swapping e1 and e2 preserves the profile and gives the other three excluded vectors. The other two nonbasis vectors not previously excluded and the two basis profiles admit the relaxed polynomial interpolation and are not ruled out by this argument. Feasibility of this polynomial relaxation is not evidence that a minimal sequence exists.

## 4. Verification and continuation

Run `python3 sims/parity_grid31.py` from the problem dossier, and `lean sims/ParityGrid31.lean` using Lean 4.36.0-rc2 with Std. The four explicit certificate checks and the monomial count were kernel-checked with `by decide`; all five declarations have no axioms. The Fourier/minimality bridge in Sections 1–2 is a mathematical argument supplied here, not claimed formalized by the finite Lean checks. Independent mathematical review is requested.

The same exterior-character method extends to fibers of length 2m+1: |S|=15-m, degree at most m+1, the difference P_0-P_1 has degree at most m-2 (zero when this bound is negative), and P_1(sigma-t)=(-1)^(15-m)P_0(t). In particular degree m is absent in centered coordinates. This supplies a new finite obstruction for lower-rank and shorter fibers. Next investigate its full profile classification and additional constraints for the final rectangle v=e1-e2+e3.
