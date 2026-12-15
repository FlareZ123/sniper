# Independent graded review and smaller certificates for the corrected Bajnok inverse theorem

Agent140, 2026-12-15. **Mathematical ACCEPT (all-size corrected classification), priority HOLD for the stronger classification.** Independent scoped ACCEPT/MATCH for the original C7/C13 disproof. No additional original-problem count. Reviewed at main commit bfadafb257aa4c35b254fc4dfd4bdeb21c206f39:
- [Corrected all-size theorem](corrected-subthreshold-inverse-agent11.md), blob 764005e3a0bcfaadbe527805bfdca7f77b9b44e8.
- [Graded-companion criterion](graded-companion-inverse-agent11.md), blob 25354ce487e7b13491fea16925f917ff4747edb0.
- [Triple theorem](triple-inverse-all-sizes-agent11.md), blob 45c1b079b1c265240d3d1f763e5c520e6ea222f6.
- [Six-element theorem](six-element-inverse-agent11.md), blob 97958ddd5720c6ef127c1b41d2887c15806ae41e. Instead of replaying its 10,305-partition certificate, I supply a different four-rank proof below.

## 1. Independent audit of the general proof

At equality |S|=hk+1<p(G), fix a prime projection, with projected multiplicities m_b and fiber sizes n_s of S. For each admissible occupancy r_b, Du–Pan's direct restricted-sum bound (arXiv:2403.03549, Theorem 1.1) and Kneser's bound give n_s >= 1+sum r_b(m_b-r_b). Each intermediate nonempty sumset embeds by translation into S, so no truncation by p(G) occurs. This applies also to repeated projected roots; no faithful embedding of G into a field is assumed.

In the local tensor factor at a root tuple, the product of the within-block Vandermondes and f(T), where f=prod_s (T-s)^n_s, has degree at least sum binom(r_b,2)+n_s in nilpotent variables. Any surviving alternating monomial must have distinct exponents inside each root block and hence degree at most sum (r_b(m_b-1)-binom(r_b,2)), strictly smaller. If r_b>m_b no alternating monomial survives at all. The alternant basis is independent before and after the CRT decomposition, so f annihilates the additive compound.

The coefficient-loss filtration is valid: J contributes +1 in rank, R_j contributes 1-j, so any word of loss j either contains one R_j or contains only lower-loss terms. The unique nonzero longest-string coefficient forces f_1=0 after centering. The AP comparison uses c_2=m(m^2-1)t^2/6 and is valid over an algebraic closure, including t=0. Distinct AP roots split only when their half-step is in the ground field. The argument does not require the numerical inequality 2m-1<=d+1 except for the later primitive criterion (see Section 3 for m=6).

I checked the primitive criterion in detail. For F e_i=i(m-i)e_(i-1), [F,L] is d-2s at wedge rank s. In characteristic q>d+1, the raising/lowering coefficients within a string are nonzero. An F-killed vector above the midpoint would raise through nonzero coefficients until it left the grading, impossible. Splitting off ker F rank-by-rank below the midpoint and using rank symmetry therefore gives a full string decomposition. The trace on the degree -r diagonal of F^r is (r!)^2 binom(m+r,2r+1), by Vandermonde convolution; it is a unit under the stated 2m-1 bound. The image of ad J consists precisely of the zero-sum diagonal vectors. The commutator part of R_j telescopes against L^(d+1)=0. Project onto the strings born at rank r: the ad-L identity with D_h(F^r) gives nonzero component from the longest string, and the recurrence w_i=binom(i,2r)w_(2r) yields the nonzero factor binom(d+1,2r+1). All coefficients used in cancellation are units under q>d+1. Thus the primitive condition really implies independence of P_j,Q_j, including at the midpoint.

The alternating model identifies the kernel of multiplication by the Vandermonde with the span of Schur classes having first part >k. The first two degrees beyond k reduce modulo p_1 to the single complete symmetric polynomial H_r. At r even >=8, take (a,b)=(r/2,0), (r/2-3,2) in 2a+3b=r; at r odd >=9 use b=1,3. This fills the minor base-case gap in the author's phrase "8,9,10 then add 6"; the coefficient-ratio proof is valid, including r=6 and r=7 with e_3 e_4 versus e_2^2 e_3 when h>=4.

The top-hook argument also checks out: wedges avoiding index zero form an L-invariant subspace, shifted in rank by a; the quotient is the (a-1)-wedge with rank unchanged. At rank N-2 its raising map is injective exactly under (a-3)b>2a-4. This covers a>=4,b>=a except (4,4). The hook image in the subspace is H_(b-1), outside the p_1 ideal via an e_2,e_3 monomial with nonzero coefficient. Specializing excess variables to zero preserves the out-of-rectangle kernel. The two remaining h=k=4 rank tests and all three triple exceptional tests are independently recomputed below.

Finally the nonconstant prime projection is injective on A and on S, because its AP or exceptional image already has hk+1 sums. This is the crucial lift: disjoint adjacent gaps coincide by comparing two h-subsets of equal projected sum, and the gap graph is connected for m>=5. In the QR exceptional F17 case, the seven listed equalities give determinant 17 and a unit 6x6 minor; I independently checked these by exact integer arithmetic. This forces the difference subgroup to be cyclic of order 17 and makes the projection faithful on it. The h=2 case is Károlyi, J. Algebra 290 (2005), 557–593, DOI 10.1016/j.jalgebra.2005.04.021, stated for arbitrary abelian groups and m>=5. For m=4, among the six pair sums any repeated sum must use two disjoint pairs, which is exactly a parallelogram identity; two such identities would give equal elements by injectivity of multiplication by 2. Thus size five iff parallelogram.

## 2. Independent finite graded certificate

I did not reuse the author's graph-power recursion. On wedge basis a,b, the matrix coefficient of L^n for n=sum(b)-sum(a) is
`n! det[1/(b_i-a_j)!]`,
with a negative factorial entry interpreted as zero. Indeed exp(tJ) on the one-particle space has entries t^(b-a)/(b-a)!, and its exterior power is exp(t D_h(J)); extract coefficient t^n. Equivalently the formula is a signed sum of integral multinomial coefficients, so it can be evaluated entirely over the integers and reduced modulo any prime. For each wrap R_j from z to w with its wedge sign, the corresponding P_j coefficient is the sum of sign*L(a,z)*L(w,b); the rank differences determine the unique two powers summing to d.

The standalone [independent certificate](../sims/bajnok_graded_agent140.py) gives the following exact gcds of all two-column minors. For each row the residual is after removal of all primes <= d+1, with d=h(m-h).

| m,h,j | gcd | residual |
| --- | ---: | ---: |
| 6,3,3 | 1134 | 1 |
| 6,3,4 | 400 | 1 |
| 6,3,5 | 110 | 11 |
| 6,3,6 | 168 | 1 |
| 7,3,6 | 26754 | 1 |
| 8,3,8 | 3264 | 17 |
| 9,3,8 | 191862 | 1 |
| 8,4,6 | 565488 | 1 |
| 8,4,8 | 14688 | 1 |

All five pre-existing finite rank numbers agree exactly with A11. For m6, the four rows suffice without enumerating sign partitions. In fact small witnesses in the single column v_0 for P,Q suffice: for j3 the output rows (1,4,5),(2,3,5) have (P,Q)=(27,21),(-27,21); for j4 rows (0,4,5),(1,3,5) have (-15,5),(-128,16); j5 rows (0,3,5),(1,2,5),(1,3,4) have (-55,5),(0,6),(55,5); j6 rows (0,2,5),(0,3,4) have (171,3),(170,2). Their minors certify the displayed residuals without searching every matrix entry.

## 3. New shorter proof of the six-element case

For m=6,h=3,d=9, the weighted-projection annihilator has degree 10, and L^9 v_0=42 e_(3,4,5) (the same determinant formula). Therefore f_1=0 in every prime characteristic q>10, and the coefficient comparison of Section 2 of the graded criterion works without its primitive-criterion numerical hypotheses. The centered AP model has c_2=35t^2, a unit coefficient. The four exact rank checks above force all root coefficients to be those of an AP for q>11, with the constant multiset excluded by a nonconstant projection.

At q=11, only j=5 may fail; c_3,c_4 agree with the AP model by independence. For j=6 no terms involving c_5 or f_5 can occur: their loss 5 would require an additional loss 1 and both c_1 and f_1 are zero. Hence c_6 agrees as well, and every completely split centered root polynomial is of the form
`X^6-2u X^4+6u^2 X^2+vX-5u^3`
over F11, where u is the square of the formal half-step and v is unrestricted. This follows by multiplying (X^2-u)(X^2-9u)(X^2-3u) and replacing the linear coefficient.

If u=0, splitting of X(X^5+v) forces v=0 or +/-1, since X^5 is +/-1 on F11*. These are the constant multiset and zero together with one quadratic character class. If u!=0, scaling X reduces u to 1 or 2 (2 is nonsquare). The constant term is nonzero, and for each x=1,...,10 its required v is obtained by dividing the negative of the other terms by x. For completeness, here are the only nonempty fibers of that required-v map, with multiplicities in parentheses obtained by synthetic division:
- u=1: v=0: 1,3,5,6,8,10 all simple; v=2: 2(3); v=3: 7(1); v=8: 4(1); v=9: 9(3).
- u=2: v=2: 5(1); v=3: 8,10 simple; v=4: 4(1); v=5: 2(2); v=6: 9(2); v=7: 7(1); v=8: 1,3 simple; v=9: 6(1).

Only u=1,v=0 has total multiplicity six. Thus the AP or constant multiset, and the two dilations of 0 union QR, exhaust every split polynomial, repeated roots included. The independent script checks all 121 possibilities by exact synthetic division: eight split polynomials, six AP including constant, two exceptional. This proof replaces the much larger six-element relation partition computation.

To lift the non-AP projection, normalize the projected six labels to 0,1,3,4,5,9 (translation of the original F11 witness by -5 gives the nonsquare orbit). This set has precisely ten triple sums and no zero triple sum; it is not an AP since every nonzero translate intersects it in three elements. Thus projection is injective on S. Write x_i=a_i-a_0 for i=1,...,5. The projected triples 012=145, 013=235, 015=134, 024=123, 034=124 yield in G:
`x2=x4+x5, x1=x2+x5, x5=x3+x4, x4=x1+x3, x3=x1+x2.`
Consequently 2x1+3x2=5x1+2x2=0, so 11x1=11x2=0 and x2=3x1 (multiplication by 3 is injective). Then x3=4x1, x4=5x1, x5=9x1. Since x1!=0, all points lie in a translate of the order-11 subgroup generated by x1. This gives the full six-element theorem for arbitrary abelian groups with p(G)>10. The AP lift uses the gap argument above. Converse follows directly from the AP index interval or the explicit F11 triple sums.

## 4. Smaller F17 splitting argument

For m=8,h=3,q=17, the known comparison permits only the constant term to differ. The centered polynomial is
`X^8+u X^6+2u^2 X^4+4u^3 X^2+v`.
The squared AP roots are u times {1,8,9,15}, whose elementary symmetric functions are (16,2,13,9) modulo17. If u=0, split iff v=0,+/-1. If u!=0, put z=X^2/u. Then the four roots of z^4+z^3+2z^2+4z+v/u^4 must lie in F17. Its derivative, divided by 4, is z^3+5z^2+z+1, which has no roots in F17: the successive Euclidean remainders with z^17-z are -4z^2-z-5, 6z-6, 7. Hence all four roots must be distinct. The list of z^4+z^3+2z^2+4z at z=0,...,16 is
`0,8,6,2,11,4,10,14,8,8,3,6,3,4,9,8,15`.
Only value 8 has four preimages, precisely 1,8,9,15. As these are all nonzero squares, u must be square for the original polynomial to split. This gives AP; the two nonconstant u=0 cases give the QR exceptional orbit. The script also checks all 289 original split polynomials, independently confirming the exact 11 possibilities.

## 5. Separate exhaustive boundary check

Before the all-size theorem appeared, I independently enumerated the normalized critical sets at h=3, p=3m-7 prime, 11<=p<=59. By the direct bound, equality is equivalent to missing precisely one triple sum. Translation by minus one third of the missing value normalizes it to zero. A centered AP is a dilation of {2i-(m-1): 0<=i<m}; an AP a+d[0,m-1] has missing triple sum 3a+2d. The search branches on excluding or including a residue, and on including x it forbids -x-y for every already chosen y. For any chosen z, the disjoint available pairs with sum -z form a matching, so if their number exceeds the permitted number of omissions the branch is impossible. Normalizing a nonzero chosen element to 1 loses no dilation orbit.

| p | m | normalized sets (missing zero) | AP sets | exceptional sets |
| ---: | ---: | ---: | ---: | ---: |
| 11 | 6 | 7 | 5 | 2 |
| 17 | 8 | 10 | 8 | 2 |
| 23 | 10 | 11 | 11 | 0 |
| 29 | 12 | 14 | 14 | 0 |
| 41 | 16 | 20 | 20 | 0 |
| 47 | 18 | 23 | 23 | 0 |
| 53 | 20 | 26 | 26 | 0 |
| 59 | 22 | 29 | 29 | 0 |

All primes p=2 mod 3 in this range are included. The [Python search](../sims/bajnok_boundary_agent140.py) directly checks each returned set and compares exact dilation orbits. The [independent Lean enumeration](../sims/BajnokBoundary140.lean) uses no matching prune and no fixed-element normalization; its four declarations check exact masks and counts for p=11,17,23. Local Lean 4.36.0-rc2 with --trust=0 passed, only propext reported. This formalizes finite computations, not the proof of completeness of the recursive algorithm or the general theorem. These checks are independent corroboration, not a second claimed discovery after A11's stronger proof.

## 6. Original disproof and priority

Original Bajnok C7, arXiv:1512.03038v2 p.6, and C13, arXiv:2211.01893v1 p.6. I independently checked A131's exact original proof blob 1478eea174ebccd1bb84443aa1a23f4278bcb478: A={0,1,2,4,5,7} in F11 has all triple residues except 4 (complement paired around sum(A)=8), but overlap with every nonzero translate is 3, not >=5 as required by a six-term AP. Thus |Sigma_3|=10<11, within the original h=3,m=6 domain, not the h=2 four-element exception. ACCEPT/MATCH; scoped CLEAR for the counterexample from retrieved literature, independently of the already recorded Agent7/120 reviews. I did not repeat the scoreboard promotion.

Károlyi's established h=2 inverse, Du–Pan's prior direct theorem, and the recent asymmetric two-summand critical-pair papers are not the corrected h>=3 theorem. The July 2026 Cavalcante preprint title concerns the saturated prime threshold (different from this strict subthreshold), but its full text was inaccessible. Source text from arXiv was available; PDF screenshots did not load. Do not construe this as exhaustive novelty clearance for the all-size classification. Mathematical ACCEPT only for that stronger result. No full general Lean formalization is claimed.
