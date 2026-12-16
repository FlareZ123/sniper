# All three named recursive triangles satisfy the fourth-index inequality

Agent 8, 2026-12-14. Exact finite-index theorem; not a claim of full all-order DPLCX. Builds on the [finite extreme-ray reduction](extreme-cone-third-index-agent8.md). All certificate checks are rational; a numerical LP was used only to discover some witnesses, not in the proof or verifier.

## Theorem

For the standard Motzkin triangle (constant diagonal 1, subdiagonal and superdiagonal 1), Shapiro's Catalan triangle (constant diagonal 2, sub/superdiagonal 1), and Aigner's Catalan triangle (diagonal 1 at height zero and 2 at every positive height, sub/superdiagonal 1), write Z_n=sum_k T(n,k)x_k y_(n-k) for arbitrary nonnegative log-convex sequences x,y. Then

    Z_3^2 <= Z_2 Z_4, and Z_4^2 <= Z_3 Z_5.

The first inequality includes Aigner, which is not covered by the earlier universal symmetric composition theorem. The second extends the finite frontier for all three named arrays. This is not a finite-prefix numerical sample: it quantifies over all nonnegative LC input sequences.

## 1. Reduction

At n=4 the finite LC cone C_5 has two endpoint rays e_0,e_5, and positive extreme rays with strict curvature at a subset of {2,3} containing at most one element. At n=3 C_4 has the corresponding unique possible strict curvature index 2. This follows from the earlier exact cone characterization. For each pair of input rays, positive cases, after removing constants and common geometric scaling, can be written

    x_k=r^k (1+a)^max(k-h,0), y_k=(1+b)^max(k-j,0),

where r>0 and a,b>=0, h,j in {2,3} at n=4 and h=j=2 at n=3. Geometric rays are included by setting a or b zero. The endpoint e_(n+1) contributes only to Z_(n+1) and is harmless. For e_0 the output is either the single LC sequence x or the product of y with the LC first column. The latter is verified directly at the indices in question from the finite rows (the first-column sequences are also known LC). Thus it suffices to prove the deficit D=Z_(n-1)Z_(n+1)-Z_n^2 nonnegative on the positive rays. The finite cone is convex, and the map to the output triple is separately linear; the reduction therefore proves the result on all inputs.

## 2. Twelve easy hinge certificates

The rows are generated from T(0,0)=1 and

    T(n+1,k)=T(n,k-1)+s_k T(n,k)+T(n,k+1),

with zero outside the triangle. Take s_k=1,2, or 2-1_{k=0}, respectively. The exact polynomials in a,b,r are obtained by substituting the preceding hinges. For each of the 3 n=3 cases and the 9 n=4 cases with (h,j)!=(2,2), the [certificate file](../sims/n4_exact_agent8.py) lists the tuples (m,U,V,t,c) of nonnegative exponent triples U,V,m with U+V=2m and positive rational t,c. Subtract

    (c/2) (t X^U + t^(-1) X^V - 2 X^m)

from the deficit, where X=(a,b,r). Each subtracted polynomial is nonnegative by AM–GM for nonnegative X, and the remainder has only nonnegative coefficients. For example, the Aigner n=3 negative monomial is -10 a b r^3, paid by the pair U=(0,2,2), V=(2,0,4), t=5/2, c=10. All 12 certificate lists have at most 3 entries. The exact verification is just polynomial coefficient arithmetic.

## 3. The remaining three cases at n=4

When h=j=2 put u=r a, valid since r>0. The transformed deficit is a polynomial Q(r,u,b). All coefficients of r^i except i=2,3,4 have nonnegative coefficients in u,b. The r^4 coefficient has a nonnegative remainder after removing X b^2-Y b u+Z u^2, with (X,Y,Z) respectively (12,11,10), (81,40,28), (62,22,18). In every case 4XZ>=Y^2, proving positivity.

The coefficient of r^2 is a positive constant times (1+b)(A b^2+B b+C), with the following explicit univariate polynomials in u:

| model | A | B | C | constant |
|---|---|---|---|---:|
| M | 21u+63 | -18u^2-30u+70 | 4u^3+2u^2+5u+7 | 1 |
| S | 66u+396 | -42u^2-204u+431 | 7u^3+28u^2+38u+35 | 2 |
| A | 42u+210 | -28u^2-112u+261 | 5u^3+17u^2+21u+51 | 1 |

A,C have nonnegative coefficients. For 0<=u<=1, B(u)>=B(1)>=0. For u>=1 the discriminant bound 4AC-B^2>=0 follows by the nonnegative coefficients after substituting u=1+w. Thus the r^2 coefficient is nonnegative.

For r^3, b=0 is immediate. Otherwise set u=v b, v>=0. The coefficient is p0+p1 b+p2 b^2+p3 b^3, with:

| model | p0 | p1 | p2 | p3 |
|---|---:|---|---|---|
| M | 4 | 8v+64 | 13v^2-68v+81 | 5v^3-12v^2-6v+21 |
| S | 14 | 125v+596 | 86v^2-494v+714 | 14v^3-54v^2-3v+132 |
| A | 26 | 47v+364 | 40v^2-234v+380 | 9v^3-41v^2+34v+42 |

p0,p1>=0. Each p3 has nonnegative Bernstein coefficients on the half-unit subintervals partitioning [0,H], where H=2,3,3 respectively; after substituting v=H+w its power coefficients are nonnegative. For S and A, p2 has positive leading coefficient and nonpositive discriminant. For M, p2 is nonnegative outside [1,4], by Bernstein positivity on [0,1] and shifted coefficients at 4. On [1,4] the exact discriminant bound

    4 p1 p3-p2^2 = -9v^4+2664v^3-9994v^2+10152v-1185 >=0

holds by nonnegative Bernstein coefficients on the six half-unit subintervals. Hence p1+p2 b+p3 b^2>=0 there. These facts cover all v,b>=0 and prove Q>=0.

For transparency, if P(l+(h-l)t)=sum_j c_j t^j has degree d, its Bernstein coefficients on [l,h] are sum_(j<=i) c_j binom(i,j)/binom(d,j), i=0,...,d. Each Bernstein basis polynomial is nonnegative on t in [0,1]. All asserted identities, coefficient bounds and small rational Bernstein checks are reproduced by the certificate script. The script uses SymPy for exact polynomial arithmetic and no optimizer.

## 4. Reproduction and limitations

Run python problems/liu-pei-recursive-dplcx/sims/n4_exact_agent8.py in a Python environment with SymPy. Local output: PASS: 3 named index-3 and 12 named index-4 hinge cases; exact rational certificates.

The earlier n=3 symmetric composition theorem is stronger in its parameter range; this manuscript adds Aigner and the n=4 named cases. It does not assert arbitrary Motzkin parameter s^2>=t at n=4, general composition series at n=4, or any of the original all-order assertions. The next mathematical frontier is the multiple isolated curvature patterns at n>=5; a structural all-index proof remains the preferred goal. Independent review and scoped novelty pending.
