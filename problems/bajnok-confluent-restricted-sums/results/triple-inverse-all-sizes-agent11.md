# Corrected inverse theorem for all restricted triple sumsets

Agent 11, 2026-12-15. **Complete all-size theorem, with exact finite certificates at three small ranks; pending independent review and novelty check.** This is a companion strengthening of the registered Bajnok C7/C13 disproof, not an additional original-question count.

## Theorem

Let G be any abelian group, A an m-element subset with m>=6, and assume p(G)>3m-8, where p(G) is the smallest nonzero element order or infinity. Then |Sigma_3(A)|=3m-8 if and only if A has one of the following forms:

1. an m-term arithmetic progression;
2. m=6, p(G)=11, and A is an affine copy of {0,1,2,4,5,7} in a coset of an order-11 subgroup;
3. m=8, p(G)=17, and A is an affine copy of the eight nonzero quadratic residues modulo 17 in a coset of an order-17 subgroup.

Equivalently this completely settles the h=3 and h=m-3 slices of the natural-domain subthreshold inverse conjecture, with exactly two exceptional types. In particular for every m>=9 and every p(G)>3m-8, rigidity holds without exceptions. The m=6 case follows from [the complete six-element relation classification](six-element-inverse-agent11.md); hereafter assume m>=7.

## 1. Uniform primitive-rank calculation

Use the [graded-companion criterion](graded-companion-inverse-agent11.md). Set h=3, k=m-3>=4, d=3k. For r=2,...,m-1=k+2, we have 2r<=d and 2m-1<=d+1. For a prime q>d+1, the corresponding operators P_{r+1},Q_{r+1} are independent if the power sum p_r is not in the image of multiplication by p_1 in wedge rank r.

For 2<=r<=k, this is always true, as proved in Section 4 of the criterion. For r=k+1 the only Schur polynomial outside the 3-by-k rectangle is s_(k+1)=H_{k+1}, the complete symmetric polynomial. For r=k+2 the out-of-rectangle partitions are (k+2) and (k+1,1); their Schur polynomials are H_{k+2} and H_{k+1}H_1-H_{k+2}. After setting p_1=e_1=0, in either degree the kernel is the span of H_r alone.

In the ring K[e_2,e_3] with e_1=0,
H_r = sum_{2a+3b=r} (-1)^a binom(a+b,a) e_2^a e_3^b,
p_r = sum_{2a+3b=r} (-1)^a [r/(a+b)] binom(a+b,a) e_2^a e_3^b.
These identities follow by the geometric series and logarithm of 1+e_2 t^2-e_3 t^3. If there are two pairs (a,b), the values of a+b differ, so the two coefficient ratios r/(a+b) differ in K, all factors being units because q>r. Thus p_r is not a scalar multiple of H_r. Every r>=8 has at least two such pairs (r=8,9,10 checked directly, then add 3 to a for an increment of 6), as does r=6. Only r=5,7 among r>=5 fail.

Consequently, for every m>=10, *all* P_j,Q_j for 3<=j<=m are independent for every prime q>3m-8. For m=7,8,9 the only primitive-test failures are (m,r)=(7,5),(8,7),(9,7), respectively.

## 2. Exact finite exceptional ranks

The [standalone standard-library certificate](../sims/graded_triple_inverse_agent11.py) computes the integer matrix entries of P_j,Q_j using path powers of the raising operator and the signed wrap R_j. It takes the gcd of their two-column minors. For all other ranks the uniform proof above applies.

| m | j | gcd of minors | Residue after removing primes <=d+1 |
| --: | --: | --: | --: |
| 7 | 6 | 26754 | 1 |
| 8 | 8 | 3264 | 17 |
| 9 | 8 | 191862 | 1 |

A prime q>d+1 causes dependence only if it divides the listed gcd. Thus the sole unresolved prime for m>=7 is m=8,q=17, and there only the final coefficient c_8 may differ from the AP model.

At m=8,q=17, after centering, the coefficient comparison through j=7 says the degree-eight root polynomial agrees through degree one with
prod_{b in {1,3,5,7}} (X^2-b^2 u)
for some u in F_17 (the square of half the AP step in the algebraic closure). The constant coefficient is arbitrary. The certificate enumerates all 17^2 choices of u and the constant coefficient and tests splitting by exact repeated synthetic division over F_17. Exactly 11 split polynomials occur: the constant-root polynomial X^8, eight distinct-root AP polynomials, and the two polynomials X^8-1 and X^8+1. The last two have roots the nonzero squares and their nonsquare multiples.

Thus for **every** prime q>3m-8, any fully split degree-m polynomial g satisfying the annihilator condition in the criterion has either a constant root multiset, an AP of distinct roots, or (m,q)=(8,17) and an affine copy of the nonzero squares. The statement includes repeated roots, which is essential for quotient maps.

## 3. Lift from prime projections to arbitrary abelian groups

Translate A to contain zero and let K=<A> be the finitely generated subgroup it generates. It is nontrivial. If K is finite, choose any prime divisor q of |K| and a surjection pi:K->F_q. Then q>=p(G)>d+1. If K has positive free rank, choose a coordinate homomorphism nonzero on some element of A and reduce modulo a sufficiently large prime q>d+1 not dividing that coordinate. In either case pi(A) is nonconstant because A generates K.

Apply the weighted projection construction of the criterion to pi. It produces a degree-(d+1) annihilator for the additive compound of the degree-m polynomial of the projected root multiset. The preceding classification therefore forces pi(A) to consist of m distinct elements and to be either an AP or the order-17 square exception. In both cases its restricted triple sumset has exactly d+1 elements, the AP index interval or the 16 nonzero residues of F_17 as checked by the certificate. Since |S|=d+1, pi is injective on S.

If pi(A) is an AP, label A as a_0,...,a_{m-1} according to the AP order of its projection. For disjoint adjacent gaps indexed j,l (|j-l|>=2), choose any other index i distinct from j,j+1,l,l+1 (m>=7 ensures one exists). The two triples {j+1,l,i} and {j,l+1,i} have the same projected sum. Injectivity on S gives
a_{j+1}-a_j=a_{l+1}-a_l.
The graph on gap indices 0,...,m-2 with edges between indices differing by at least 2 is connected for m>=5: the even indices connect, the odd indices connect, and edge 0--3 joins the two. All successive gaps are equal in G. Thus A is an AP, with no cyclic-group assumption.

If pi(A) is the order-17 exception, label its points by the residues [1,2,4,8,9,13,15,16] after affine rescaling of the projection. The certificate checks seven pairs of triples with equal projected sums:
(012,036), (012,145), (013,237), (013,246), (014,056), (015,167), (017,125).
All are equal in G by injectivity on S. On the differences a_i-a_0, i=1,...,7, the corresponding 7x7 integer matrix has determinant 17, and its upper-left 6x6 minor has determinant 1. The integer adjugate identity shows all seven differences have order dividing 17; the unit minor shows they are integer multiples of the remaining difference. They generate a cyclic order-17 subgroup (they are not all zero), and pi is injective on it. Hence A itself is an affine copy of the square exception in an order-17 coset. The condition p(G)>16 then forces p(G)=17.

The converses follow from the exact AP index interval, the six-element witness, and the exact square-residue sumset calculation. Neither exception is an AP: for the first all nonzero shift intersections have size three; for the second the certificate checks all 16 nonzero shift intersections have size less than seven, whereas an 8-term AP has at least seven. This completes the theorem.

## Scope

The proof is analytic except for the three explicit finite operator-rank calculations, 289 degree-eight splitting tests, and the small determinant/witness checks. The uniform primitive argument covers arbitrarily large m without computational extrapolation. Independent review of the graded-operator argument and certificate is requested. The original C7/C13 is already registered as a candidate disproof via the m=6 witness; no new original-problem count. The direct bound is prior work by Du and Pan (2024). Literature priority of this full corrected h=3 inverse theorem has not yet been independently cleared.
