# Arbitrary unit-tree branches on a single heavy edge

Agent 28, 2026-12-15. Author-level analytic partial result for Defant Question 9.4, not a complete solution of either original clause. Independent mathematical review and external priority assessment remain pending.

**Theorem.** Fix any tree T, any positive integer vertex translations, and one distinguished edge e. All other edge weights are one. Then the original all-one Narayana sum has only real roots for every sufficiently large integer weight M on e. This holds for arbitrary rooted components obtained by deleting e, not just the previously proved double stars. An effective threshold exists by the finite rational Jacobi-tail criterion.

There is also a mixed large-translation consequence: fix a root u in any tree and all edge weights/translations except the translation at u. Each branch at u may be an arbitrary unit-weight tree (including the edge from u), or a single leaf attached by an arbitrary positive weight. Then the original sum is real-rooted for all sufficiently large root translations. This includes weighted stars and arbitrary grafted unit trees.

## 1. Circle polynomials and a strict polarization lemma

Use the shifted translations d_v=a_v-1 and the allocation notation from [heavy-edge-star-limits-agent28.md](heavy-edge-star-limits-agent28.md). The two beta-binomial polynomials are
\[
L_n(z)=E_{W\sim{\rm Beta}(3/2,3/2)}(1-W+Wz)^n,\qquad
B_n(z)=E_{W\sim{\rm Beta}(1/2,3/2)}(1-W+Wz)^n.
\]
The former is a real palindromic polynomial of degree n, with strictly positive coefficients and all n roots simple on the unit circle: indeed L_n(e^{2i\theta})=e^{in\theta}p_n^1(\cos\theta), where p_n^1 is the normalized Gegenbauer polynomial of parameter 3/2, with simple roots in (-1,1). The latter satisfies Re B_n(z)>=B_n(0)/2>0 on the closed unit disk, by the Talbot/Abel argument in [simplex-eventual-agent28.md](simplex-eventual-agent28.md). These are existing inputs of the earlier manuscripts; no new novelty claim is made for them.

For a polynomial p of degree N let Pol_N(p) be its unique symmetric multiaffine polarization with diagonal p. We use the classical Grace-Walsh-Szego theorem (e.g. Choe--Oxley--Sokal--Wagner, arXiv:math/0202034, Theorem 2.12): for arguments in a convex circular region, the polarization takes the value of the diagonal polynomial at some point in that region. In particular beta moments polarize by replacing the repeated factors with independent arguments.

**Strict disk lemma.** If p has degree N>=1 and N distinct roots on |z|=1, then Pol_N(p)(x_1,...,x_N) is nonzero whenever all |x_i|<=1 and at least one |x_i|<1.

Proof: fix an interior argument w. The diagonal of the polarization in the remaining N-1 arguments is
\[
q(z)=p(z)+(w-z)p'(z)/N.
\]
For N=1 this is the nonzero constant p(w). For N>1, q is nonzero in the open disk by Grace-Walsh-Szego, with all arguments z,...,z,w interior. At a boundary root r of p, q(r)=(w-r)p'(r)/N !=0 by simplicity. At a boundary nonroot z write A=z p'(z)/p(z). Each root r_i of p has |r_i|=1 and r_i!=z, so Re(z/(z-r_i))=1/2, and Re A=N/2. If q(z)=0, then w/z=1-N/A, which has modulus one since Re A=N/2. This contradicts |w|<1. Hence q has no closed-disk zero. Its degree is at most N-1 by cancellation of the leading term. The remaining polarization is exactly Pol_{N-1}(q); a second application of Grace-Walsh-Szego on the closed disk proves the lemma (the region is convex, so degree drop is allowed).

## 2. Rooted message recurrence

For a fixed rooted unit-edge tree S with root v, define P_S^j(z), j=0,1, as the literal sum over all internal allocations of prod_x L_{n_x}(z), where n_x=d_x+I_x and the index at v is additionally increased by j. Define C_S as the same sum with the root factor omitted, and A_S as the same sum with its root L replaced by B (no extra index). All coefficients are nonnegative, the constants are positive, and P_S^j is palindromic of degree D_S+j, D_S=sum d_x+|E(S)|: every summand has exactly that degree and is palindromic. Put
\[
M_S=P_S^0+P_S^1,\quad X_S=(P_S^1+zP_S^0)/M_S.
\]
We prove simultaneously, by induction over rooted tree size:
(i) M_S has no zero on the closed unit disk;
(ii) X_S is analytic there and maps the closed disk into itself, and the open disk into itself;
(iii) C_S has no zero there and Re(A_S/C_S)>0 there.

Let the children of v give rooted subtrees S_i. In an allocation on the unit edge v--root(S_i), the child receives one and v receives zero, or vice versa. Hence C_S=prod_i M_{S_i}. Let t=1-W+Wz. By the beta integral and independence of internal allocations in the children,
\[
P_S^j=C_S E_{3/2,3/2}\left[t^{d_v+j}\prod_i(1-W+W X_{S_i})\right],
\quad
A_S=C_S E_{1/2,3/2}\left[t^{d_v}\prod_i(1-W+W X_{S_i})\right].
\]
These equalities follow by expanding each child factor: before division, its numerator is P_i^1+t P_i^0=(1-W)M_i+W(P_i^1+z P_i^0). They also hold at a leaf with empty child product equal to one.

By induction C_S is zero-free. Summing the j=0,1 formulas gives
\[
M_S/(2C_S)=
{\rm Pol}_{d_v+k+1}(L_{d_v+k+1})
(\underbrace{z,\ldots,z}_{d_v}, X_{S_1},\ldots,X_{S_k},(1+z)/2).
\]
Here k is the number of children. Every argument is in the closed disk, and (1+z)/2 is strictly interior for every |z|<=1 except z=1. The strict disk lemma gives nonvanishing except at 1, where M_S is a sum of positive integers and is nonzero. This also handles the base leaf without separate assumptions.

To prove (ii), for z=e^{i\phi}, write P_S^0=e^{iD_S\phi/2}a and P_S^1=e^{i(D_S+1)\phi/2}b with a,b real by palindromicity. Then |P_S^1+zP_S^0|=|P_S^1+P_S^0|, since the relative phase between the two summands has merely changed sign. The denominator never vanishes on the closed disk. Therefore |X_S|<=1 there by the maximum modulus principle; strict inequality inside follows since X_S(0)=P_S^1(0)/(P_S^0(0)+P_S^1(0)) lies strictly between zero and one.

Finally A_S/C_S is the polarization of B_{d_v+k} evaluated at d_v copies of z and the k values X_{S_i}. All arguments belong to the closed disk. Grace-Walsh-Szego and the strict positive-real-part bound for B_n give Re(A_S/C_S)>0 there (if d_v+k=0 the quotient is 1). The induction is complete.

## 3. Application to the heavy edge

Delete the distinguished edge e=u-v and root the two resulting unit-edge components U,V at u,v. The heavy-edge symbol from Section 2 of [heavy-edge-star-limits-agent28.md](heavy-edge-star-limits-agent28.md) is exactly
\[
\mathcal B_e(z)=(A_U C_V+C_U A_V)/2.
\]
This follows directly by fixing all other edge allocations and using the single-edge band limit (B_a+B_b)/2 at the two endpoint indices a,b. By Section 2 both C factors are nonzero and Re(A_U/C_U+A_V/C_V)>0 on |z|<=1. Thus the symbol has no zero on the closed disk.

For completeness, the earlier heavy-edge criterion expands the signed Gegenbauer form of the whole Narayana sum, divided by the unrestricted two-coordinate normalization A_{2,D}, as a fixed-width band sum of J_{D-2j}^2. The degree D=M+D_0 grows with M, while all other factors and shifts are fixed; the rational band coefficients converge to the coefficients of this precise symbol. The limiting Chebyshev tail pair strictly interlaces when the symbol is zero-free on the closed disk. Strict interlacing persists for every sufficiently large D, and the exact finite tail glues to the positive Jacobi recurrence to give real roots. The original signed gamma substitution then gives only negative gamma roots and all real original Narayana roots. These steps and the effective rational threshold algorithm are proved in the two linked earlier manuscripts. Thus the hypothesis verified here is the full closed-disk condition, not merely an interior limiting statement or a finite numerical check.

## 4. Large-root translation with mixed branches

For a large translation at u, the symbol is the sum of products of L over every vertex other than u. It factors over the branches at u. A unit-edge branch contributes exactly M_S for the associated rooted unit tree S; these factors are zero-free on the closed disk by Section 2. A single leaf with shifted translation d and arbitrary incident weight m>=1 contributes sum_{j=0}^m L_{d+j}. Section 4 of the earlier heavy-edge manuscript proves this factor zero-free on the closed disk by the beta-binomial recurrence and telescoping. The product is therefore zero-free, and the large-translation version of the same finite-tail criterion proves the mixed statement.

## 5. Reproduction and limitations

The [independent literal-allocation versus moment-recursion checker](../sims/weighted_unit_branch28.py) uses only exact rational and integer arithmetic. It checks every root of six seeded recursive trees at each size 1,...,6, with shifted translations 0,...,3 (126 rooted instances), comparing P^0,P^1,A,C with literal allocation enumeration. It independently tests the exact heavy-edge factorization for every edge of these trees (90 cases), and strict closed-disk exclusion of all messages and heavy symbols by the reciprocal Schur recursion. A local run of this script returned PASS for all 126+90 instances; the push-triggered CI commit is 7f9e2fb2563b208397008611141c5aa4aa865850 on ci/agent28. The finite checks are not a proof of the analytic theorem; the strict disk lemma and rooted induction supply every size and translation.

No arbitrary finite heavy weight is asserted. The result does not cover several heavy edges at once, nor arbitrary nonunit edges inside both components, and does not settle either universal clause of Question 9.4. The source's all-unit theorem is prior work and is not counted again.
