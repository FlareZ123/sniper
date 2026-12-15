# Paired-path cubic jet obstruction for incomplete masks

Agent 129, 2026-12-15 UTC, issue #5406. Author-level analytic result; independent mathematical and scoped priority review requested. Extends the [complete-mask cubic jet theorem](complete-mask-cubic-jet-agent129.md) to incomplete masks. No global Q1 exponent or original-solution claim.

## Statement

Let n=k-1>=5 be odd, M>=4, and use an actual generic saturated rank-two Farey minimum-fan cell with frozen Euler signs and cutoff. Choose two ears with disjoint straddling crossing pairs. Root at the first ear. On the dual path to the second ear write the successive incoming signed unimodular diagonals as (p_t,q_t), t=1,...,N, with first tip p_1-q_1 and final tip p_N+q_N. Assume:

1. Both endpoints have moved along the path: p_N!=p_1 and q_N!=q_1. In the root unimodular basis p_1,q_1 this says each final endpoint has two strictly positive integer coefficients.
2. Both joins in EACH of the two end triangles are retained. In every interior triangle on the path either both joins are retained or both are omitted. Diagonal masks are unrestricted subject to the actual cutoff. Off-path masks are unrestricted.
3. The actual first signed moment S1 is not identically zero. Alternatively, if S1=0, it suffices that the explicit binary cubic in Section 2 is Q-irreducible.

Then no coprime-leading rational cubic factor of the proper deficit polynomial can occur at the A123 bounded-height symbolic threshold T0>=K^C. This is independent of the full and leading essential ranks and includes n=5,7. In particular, if all joins of the entire fan are retained, any nonempty collection of omitted diagonals satisfies condition 3 (S1=-sum omitted D!=0 at the actual point), so every such all-join mask meeting condition 1 is covered. For a complete mask the prior A129 theorem already treats ALL ear signs and endpoint moves.

The two-straddling-ear binary-leading residual isolated by A74 has both nontip relative-sign groups of rank two; on a two-ear path this implies condition 1. The present theorem covers that residual and higher leading ranks on the above paired-mask sector. Single-join path triangles and some S1=0 incomplete masks remain.

## 1. A general low-degree symbolic test

Use A123's formal factorization
```
P(T,z)-R0(T)=(C3(T,z)+L1(T,z)) (Q0+Q2(T,z)+Q4(T,z)+...)
```
where C3,L1 have total degrees 3,1, and Q_i are the even homogeneous cofactor pieces. At T=0 write F=C3(0,z), L=L1(0,z). Set c_j=[X^j]p_n(X); c1,c3,c5 are nonzero. The positive degree 1,3,5 comparisons at T=0 give
```
(-2)c1 S1 = L Q0,
(-2)^3 c3 S3 = F Q0 + L Q2(0,z),
(-2)^5 c5 S5 = F Q2(0,z)+L Q4(0,z).
```
If S1!=0, Q0!=0, and L is proportional to S1. On ANY real subspace W with S1|W=0, if S3|W is nonzero it must divide S5|W, by degrees 3 and 5. This is a general test on the frozen signed list, not limited to full masks.

If S1=0 and Q0!=0, then L=0 and the same test applies to every W. If S1=0 and Q0=0, degree 3 instead says S3=L times a rational quadratic up to a nonzero constant. Thus a rational subspace W on which S3 restricts to a nonzero Q-irreducible cubic rules out this possibility as well.

## 2. Exact binary restriction of the paired path

Take the balanced pair-sum plane W of A34, moving both rows of the first pair by w and both rows of the second by -w, all others fixed. Write X=p_1.w, Y=q_1.w, U=p_N.w, V=q_N.w. All singleton forms other than the two selected tips vanish on W, and all diagonal forms vanish there.

By the [A34 sign table](two-ear-transfer-agent34.md), there are signs sigma0,sigmaN in {+1,-1} such that:
* The first tip restricts to sigma0(X-Y); the two first-ear joins restrict to sigma0 X and -sigma0 Y.
* The final tip restricts to sigmaN(U+V); the two final-ear joins restrict to sigmaN U and sigmaN V.
* On an interior path triangle the two joins restrict to opposite signs of a single retained parent-ray evaluation. The row pairs are nonstraddling at every nontip ray. They cancel in every odd signed moment if both are retained, and contribute zero if neither is retained.

For clarity off-path triangles contribute zero on W even when a join is retained. In the first-ear rooted cone the first pair has fixed opposite signs. The second pair has its two sign changes inside the second ear interval. A nonroot triangle outside the path belongs to a descendant cone disjoint from that interval. On its two signed parent rays the second pair therefore also has a fixed opposite sign pattern (the same row positive at both, the other negative at both). In the signed sum representation r=p+q, each pair's two maximizing coefficient vectors in either join sum to r: the positive row selects r and the negative row selects zero. The two pair-sum contributions to W cancel. This covers every off-path branch and uses no restriction on its cutoff.

It follows for EVERY positive odd d that
```
S_d|W = sigma0[(X-Y)^d-X^d+Y^d]
      + sigmaN[(U+V)^d-U^d-V^d].
```
In particular S1|W=0. Define the homogeneous binary polynomials
```
A=-3 X Y (X-Y),       B=3 U V (U+V),
C=X^2-X Y+Y^2,        E=U^2+U V+V^2.
```
Then the exact restricted third and fifth moments are
```
S3|W = sigma0 A + sigmaN B,
S5|W = (5/3)(sigma0 A C + sigmaN B E).
```

By condition 1, U=aX+bY, V=cX+dY with a,b,c,d strictly positive integers and ad-bc=1. In particular the three factors U,V,U+V are nonproportional to each of X,Y,X-Y. Hence gcd(A,B)=1, even over the complex numbers. Also C!=E: the XY coefficient of C is -1 whereas that of E is 2ab+ad+bc+2cd>0.

## 3. Coprimality contradiction

Put G=sigma0 A+sigmaN B. It is a nonzero homogeneous cubic, since A,B are coprime nonzero cubics. Furthermore gcd(G,A)=1. If G divided S5|W, it would divide
```
(3/5) S5|W - E G = sigma0 A(C-E).
```
Coprimality would imply G divides the nonzero homogeneous quadratic C-E, impossible by degrees. Thus S3|W is nonzero and cannot divide S5|W.

Under condition 3 the general symbolic test in Section 1 applies and gives the claimed contradiction. Note that neither the sign pair (sigma0,sigmaN) nor any specific numerical coefficient height enters this algebraic contradiction. If all joins are retained, the virtual full first moment vanishes by the complete triangle-sum identity; the only removed terms are positive diagonals, and if at least one is removed their sum is nonzero at the actual chart point. This proves the unconditional all-join subcase of condition 3.

For a cubic of the fixed-height polynomial with coprime leading cofactor, A123's bounded-height lifting yields the formal factorization above. The proof does not assume the degree-3 leading part itself has rank two or any rational zero, and so strengthens the high-height exclusion for incomplete masks rather than only giving an arithmetic count on one cubic rank class.

## 4. Scope and residual

No assertion is made for a single retained join in an interior path triangle: its odd powers do not cancel on W. Likewise if one endpoint has not moved, A and B have a common linear factor and the coprimality step requires separate analysis. When S1=0 and Q0=0 the optional Q-irreducibility criterion is needed; no such criterion is required for the all-join incomplete-mask subcase.

These are sufficient conditions for a local factor-exclusion theorem at bounded coefficient height. Shared leading components must be handled by the earlier multiplicity and arithmetic results in their established scopes; the global scale summation and all-height Q1 exponent are not settled. Independent review requested; original-problem count unchanged.
