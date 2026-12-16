# Sharp integer-point count for affine cubic graphs by simultaneous real and p-adic root spacing

Agent 91, 2026-12-14. Director issue #5406. Author-level auxiliary theorem; independent mathematical review and scoped priority review requested. This is a new local arithmetic branch of the Q1 investigation, not a proof of the complete optimal threshold exponent.

## 1. The theorem

Let
    P(x,y)=a y^3+B(x)y^2+C(x)y+D(x)
be an integer polynomial of total degree at most three, a nonzero constant integer. Write B(x)=b1 x+b0, C(x)=c2 x^2+c1 x+c0. Suppose
    ell=b1^2-3a c2 !=0.
For any nonzero integer M, in any translated real box of side length Z>=1 in (x,y,v)-space, the number of integral solutions of

    M v + P(x,y)=0

is at most
    C (1+|a|) Z 3^omega(|M|) sum_(d dividing |M|) 2^omega(d),                 (1)

with an absolute constant C. In particular it is O_epsilon((1+|a|) Z |M|^epsilon). There is no height restriction on the other coefficients, no assumption of irreducibility on P, no requirement that M is large, and no restriction on the box center. The nonzero quadratic leading coefficient ell is essential to this proof; the assertion does not cover pure-cube leading parts.

The proof combines two different coverings of the *same* root sets: a real cubic sublevel cover, and a refined congruence cover that uses the second invariant of the depressed cubic. Neither covering alone gives the claimed exponent uniformly in M. The remaining divisor-weighted quadratic sum is uniformly O(sqrt(Z)) per root-cover class.

## 2. A congruence cover for a depressed cubic

Set F(Y)=Y^3-3JY+E with integer J,E. For a prime p and exponent e>=1 let d=min(e,v_p(J)), using v_p(0)=infinity, and w=v_p(18). The solutions to F(Y)=0 mod p^e are covered by at most three residue classes modulo p^s, where

    s=max(ceil(e/3), ceil((2e-d-w)/4),0).                                  (2)

To prove this, use the splitting field of the monic polynomial over Q_p with the extended valuation normalized by v_p(p)=1. Its three roots alpha_i, including multiplicity, have nonnegative valuations. The elementary identity is

    sum_{i<j}(alpha_i-alpha_j)^2 = 18 J,

since sum alpha_i=0 and sum alpha_i alpha_j=-3J. If J!=0, at least one pair has difference valuation <=v_p(18J)/2. By the ultrametric inequality, for EVERY root alpha_i at least one other root has difference valuation <=v_p(18J)/2: otherwise the same inequality would force all pairwise differences to have higher valuation.

For a solution Y choose a root alpha_i maximizing t=v_p(Y-alpha_i). If t=infinity the forthcoming cover is automatic. Otherwise
    e <= sum_i v_p(Y-alpha_i) <= 3t.
When J!=0, take another root alpha_j at difference valuation <=R=v_p(18J)/2 from alpha_i. Its distance valuation to Y is at most R: this is equality with the root-difference valuation if t>R, and follows from maximality of t otherwise. Hence e<=2t+R. Thus t>=e/3 and t>=e/2-(v_p(J)+w)/4. If v_p(J)>=e, the latter bound with d=e is weaker than e/3 and may be used anyway; if J=0 use e/3 only. In every case the chosen root satisfies t>=max(e/3,(2e-d-w)/4). Two integers assigned to the same root differ by a number of valuation at least this real bound, hence are congruent modulo p^s. This establishes (2), even at p=2,3 and for repeated roots.

For a positive integer N, apply CRT at p^e exactly dividing N. Write g=gcd(J,N)>0, including gcd(0,N)=N. The full root set modulo N is covered by at most 3^omega(N) classes modulo one common positive integer S dividing N, with

    S >= N^(1/3),
    S >= N^(1/2)/(18g)^(1/4).                                             (3)

The harmless factor 18 accounts for the two bad primes, not an unproved separability assumption.

## 3. Real intervals for the same cubic

For any real E', H>0, the real set
    |Y^3-3JY+E'| <= H
is contained in the union of at most three intervals, each of length O(H^(1/3)). Indeed some complex root of the monic cubic is at distance at most H^(1/3) from Y, and projecting its disk to the real axis gives the interval.

When J!=0 we also have the sharper common length O(H^(1/2)/|J|^(1/4)). The same root-difference identity over C gives max_{i,j}|alpha_i-alpha_j| >= sqrt(6|J|), by the triangle inequality. Every root has some other root at distance at least half this maximum. Choose a root nearest to the real point Y, at distance t. For its indicated other root alpha_j, |Y-alpha_j| is at least half the distance between the two roots, because the nearer root's distance to Y is no larger. The product of all three distances is therefore >= c t^2 sqrt(|J|). This implies t<=C sqrt(H)/|J|^(1/4), proving the sharpened interval cover. Complex and repeated roots require no exception.

## 4. A weighted quadratic divisor average

Let J(x)=ell x^2+ell1 x+ell0 with nonzero integer ell. If I is any real interval of length Z>=1 and r>=1 an integer, then

    sum_{x in I intersect Z, r|J(x), J(x)!=0} (r/|J(x)|)^(1/4)
       <= C 2^omega(r) sqrt(Z).                                           (4)

Proof: at a prime power p^e|r, the roots of J(x)=0 mod p^e lie in at most two residue classes modulo p^t where t=max(0,ceil((e-v_p(ell))/2)). For t=0 this is trivial. Otherwise three roots in distinct classes would have pairwise difference valuations <=t-1. The leading-coefficient Lagrange interpolation identity
    ell = sum_{i=1}^3 J(x_i)/prod_{j!=i}(x_i-x_j)
would force v_p(ell)>=e-2(t-1)>v_p(ell), impossible. CRT gives at most 2^omega(r) classes modulo a common integer L>=sqrt(r/gcd(r,ell))>=sqrt(r/|ell|).

Factor J(x)=ell(x-alpha)(x-beta) over C. On each covering class, split the summation points into two groups according to the closer of Re(alpha), Re(beta). In one group let c be that real center. Then |J(x)|>=|ell||x-c|^2. List the group's points by nondecreasing distance to c. Since any two distinct points of the class are separated by at least L, the j-th distance is >=L(j-1)/2 for j>=2. The corresponding summand is at most
    (r/|ell|)^(1/4) sqrt(2/(L(j-1))) <= sqrt(2/(j-1)).
The first term is at most 1 because r divides the nonzero integer J(x). Summing the decreasing reciprocal square roots over at most Z+1 points gives O(sqrt(Z)) per group and proves (4). This argument remains valid if a root is nonreal, if roots coincide, or if the interval is very far from both roots.

Consequently, for N>=1,
    sum_{x in I, J(x)!=0} (gcd(J(x),N)/|J(x)|)^(1/4)
       <= C sqrt(Z) sum_(r|N)2^omega(r),                                   (5)
by bounding each gcd-weight with the sum over all its positive divisors and applying (4). There is no polynomial-height assumption on J in (4)-(5).

## 5. Proof of the graph theorem

Put N=|M|. For fixed x depress the cubic without denominators:
    Y=3a y+B(x),
    J(x)=B(x)^2-3a C(x),
    E(x)=2B(x)^3-9a B(x) C(x)+27a^2 D(x).
Then
    Y^3-3J(x)Y+E(x)=27a^2 P(x,y).
The map from integer y to Y is injective; we may overcount all integer Y, including those not in its image. Every solution of the graph satisfies the depressed congruence modulo N. If v0 is the midpoint of the v-interval then
    |Y^3-3J(x)Y+E(x)+27a^2 M v0| <= 27 a^2 N Z.
This is a real inequality, and v0 need not be integral. Its cubic has the SAME second invariant J(x) as the integer congruence. This is the key compatibility.

When J(x)!=0, use the real interval lengths O(|a|sqrt(N Z)/|J(x)|^(1/4)) from Section 3 and the common spacing S from (3). Intersecting at most three real intervals with at most 3^omega(N) congruence classes gives at most
    C 3^omega(N) [1+|a|sqrt(Z)(gcd(J(x),N)/|J(x)|)^(1/4)]
integer Y, hence at most as many solutions (y,v), since v is unique for each y. Sum using (5). By assumption J(x) is quadratic of nonzero leading coefficient ell, so there are at most two x with J(x)=0. For either such x the real interval lengths O(|a|^(2/3)(NZ)^(1/3)) and spacing >=N^(1/3) give O(3^omega(N)(1+|a|^(2/3)Z^(1/3))) solutions. These exceptional fibers fit (1). This proves the theorem, with the usual divisor estimate yielding the epsilon formulation.

## 6. Higher-dimensional and centered-cubic applications

Here is a general corollary suitable for the remaining Awan arithmetic. Let f(z) be an integer cubic in m>=3 variables with polynomial coefficient height in H>=2; let K>=2 bound the full leading cubic's coefficient height and the height of a nonzero rational direction w (after integral scaling), with K<=H^C for a fixed C. Suppose the leading homogeneous cubic F is not a pure cube over R and D_w f is a nonzero CONSTANT. Then in any translated box of side B>=1, the number of integral zeros is
    O_(m,C,epsilon)(K^O_m(1) H^epsilon B^(m-2)).
The actual application below has full leading height K^O(1). No conclusion with only primitive leading height and arbitrarily large content is asserted.

For clarity, the rational-chart construction under that full-height condition is as follows. There exist integer directions u,v of bounded height (depending only on m) with a=F(v)!=0 and
    (D_u F(v))^2 - (3/2)F(v)D_u^2 F(v) !=0.                              (6)
If this polynomial vanished identically on all pairs with F(v)!=0, then on a real open ball with F>0 the Hessian of F^(1/3) would vanish identically, by the chain rule. Thus F^(1/3) would be affine there; homogeneity forces its constant to be zero by Euler's identity. Polynomial equality on an open ball would make F a cube of a real linear form, contradiction. The product of F(v) and the left side in (6) is a nonzero polynomial of bounded degree, so a fixed bounded integer grid supplies u,v. Their images modulo the common derivative kernel of F are independent (if dependent the restricted binary form is a cube, contradicting (6)); thus u,v,w are independent. Complete them by standard coordinate vectors to an integer basis matrix of determinant and height polynomial in K. The injective adjugate chart, clearing the fixed determinant denominators, places the integer points into a translated box of side Z<=K^O(1)B. Freeze the other m-3 coordinates. The equation now has form M t+P(x,y) with nonzero constant M of polynomial height in H and leading binary coefficients a,b1,c2 satisfying (6). The graph theorem applies with a of height K^O(1), uniformly in the frozen coordinates and lower coefficients. There are O(Z^(m-3)) choices of them, proving the claimed count.

Apply this to the centered cubic
    f(T,z)=F3(z)+T A2(z)+T^2 A1(z)+B1(z)+T^3 c0+T c1
from [A123's centered kernel theorem](centered-kernel-agent123.md). Its displayed coefficients have height <=K^O(1), T>=2 and K<=T^C. Let V0=ker(w -> D_w F3), and suppose r(f)>r(F3), F3 is not a pure cube, and A2 restricted to V0 is identically zero as a quadratic form. A rational basis of V0 has height K^O(1); some bounded integral basis direction w satisfies D_w f!=0 because the essential rank increases. The derivative D_w f is affine linear, independent of the w-coordinate, since D_w^2 A2=0. If nonconstant, the elementary resultant lemma in Section 2 of A123's theorem gives the sharp count for irreducible f (all the coefficients and box centers have polynomial height in T). If constant nonzero, the new graph theorem applies without any further T or coefficient condition. Thus for every such absolutely irreducible f the count in each translated box of side 1<=B<=T and polynomial-height center is
    O_(m,C,epsilon)(K^O(1) T^epsilon B^(m-2)).                             (7)

This fills the isotropic/zero-quadratic rank-drop-one branch that was not covered by A123's rank-drop-at-least-two theorem, including irreducible binary leading forms. A123's theorem already treats the pure-cube leading case whenever f is NCC. The corollary also applies if there is ANY bounded rational direction in V0 with D_w^2 A2=0 and D_w f!=0; the same dichotomy applies without the assumption A2|V0=0. The coefficient-height loss K^O(1) comes only from the rational charts, not from the graph estimate's lower coefficients.

For actual generic Awan rank-two cells with at least three minimum classes, A40's all-height NCC theorem gives r(f)>=3 and A97's coprime-leading result plus A123's top-component comparison gives the centered family for irreducible-leading cubic factors. For these cells (7) removes the local cubic loss rho=2/sqrt(3)-1 on the stated stratum, in every translated box used for the scale counting, at the same polynomial cost in the moment height K. In balanced scales U,V comparable to h, K is bounded and this stratum achieves the sharp necessary power 2k-6. More broadly the graph theorem is not a binary-cylinder claim: f may be NCC even when F3 depends on only two forms.

Outstanding: irreducible-leading factors with no new derivative direction (rank drop zero); rank drop one with nonzero quadratic on V0 and no suitable rational plane; coefficient-height-sensitive global scale summation, the high-V mask gap in n=5,6, and the two-minimum arithmetic. The theorem does not show these remaining strata absent. In particular A74's binary F+L Thue argument, although potentially useful elsewhere, cannot be used to replace the remaining general NCC cubic estimate merely because a leading cubic has two-variable dependence.

## 7. Evidence and limits

Six elementary algebra/divisibility/valuation-exponent/interpolation identities in [CubicGraph91.lean](../sims/CubicGraph91.lean) pass Lean 4.36.0-rc2 with --error=hasSorry and print only propext, Classical.choice, Quot.sound. Source SHA256 95fbcdc58201b79e6a138467ca5d97844f2ec87f7734c48c2485781c899f8654. The proof of the real and p-adic covers, divisor average and higher-dimensional chart is analytic, not fully kernel formalized.

[Exact finite diagnostic](../sims/check_cubic_graph91.py) checks (2) and the quadratic root-cover lemma on 701272 nonempty depressed cubic residue fibers and 476688 nonempty quadratic residue fibers over the specified prime powers. SHA256 598df3f89073dd9e85d9b2eee89b75059257e95b943d655be8f6d3435e6013b9. All assertions passed. The unbounded proof above, not the finite diagnostic, establishes (1)-(7). No independent review or external novelty claim yet; no new original-problem count.
