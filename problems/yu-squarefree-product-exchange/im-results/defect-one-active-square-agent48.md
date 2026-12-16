# Characteristic-three defect-one annihilators: a one-active-square reduction

Agent 48, 2026-12-13. Author-level partial theorem, following [maximal annihilator exchange](maximal-annihilator-relative-exchange-agent48.md). The full j=3,i=1 case of A7.2 is not claimed. The reduction below sharply constrains any remaining counterexample, and gives a general external-variable elimination lemma.

## Setup and result

Let A=K[x_1,...,x_n]/(x_1^2,...,x_n^2), char K=3. Let F=fg nonzero of degree s, g=product of j indexed linear factors v_l, W=Ann_1(F), r=dim W=s-1. For a basis w_1,...,w_r put T=product w_i^2. Assume gT is nonzero and j>=3. This hypothesis is independent of basis: the truncated cubic algebra K[t_1,...,t_r]/(t_i^3) has a one-dimensional top degree, and every invertible linear substitution acts invertibly on it.

**Theorem.** Under these hypotheses:
1. There is a pivot chart with one multivariate tail a proportional to the residual linear coefficient q, and all other tails nonzero singleton tails with distinct partner coordinates. Consequently, up to scalar,
   
       F=w_0^2 P_1 ... P_(r-1),
   
   where w_0=x_0-a, and P_i=x_i+c_i y_i on disjoint pairs, with W spanned by w_0 and w_i=x_i-c_i y_i. The active tail a can involve partner coordinates, but no other pivot coordinates.
2. Write M=|supp(a)|. Strip all pair blocks whose partner lies outside supp(a). If r0 is the remaining number of pivots, including w_0, then r0>=j and M>=r0+j>=2j. In particular at least j-1 pair blocks are coupled to a, and the active tail has at least j+1 distinct free nonpivot coordinates.
3. Every v_l is supported on the actual support of F. Modulo W, each v_l is a nonzero singleton free-coordinate form, except possibly one which is proportional to a. The singleton coordinates are pairwise distinct and lie in supp(a), outside the pair partners.
4. In particular no counterexample with all pivot tails singleton, or with residual support M<=5, can occur at j=3,i=1.

Here and below proportionality includes nonzero scalar multiples only; the original variables are not transformed except for permutations and nonzero rescaling. No independent review or complete original-problem count is asserted.

## 1. Pivot and tail restrictions

Use the row-echelon pivot factorization from the A5 proof (also recalled in the maximal-annihilator note):

    F=q product_i(x_i+a_i),   w_i=x_i-a_i,   q a_i^2=0.

The coefficient of all r pivots is the nonzero linear form q in nonpivot coordinates. It has no degree-one annihilator in the nonpivot algebra: such a form would kill F and would be linearly independent of the pivot basis of the *full* W. Therefore Q=supp(q) has size M>=3 (a one-variable form annihilates itself, and a two-variable form has the opposite-coefficient annihilator).

For any nonpivot form b with qb^2=0, if b has at least two support coordinates, every coordinate of q belongs to supp(b), by inspecting a squarefree cubic coefficient with two b-coordinates and one coordinate outside supp(b). For any three distinct coordinates i,k,l in supp(b), the same coefficient says

    q_i/b_i + q_k/b_k + q_l/b_l = 0.

If supp(b) has at least four coordinates, comparing triples shows that all these ratios are equal, hence all nonzero and b proportional to q. If the support has exactly three, it equals Q and satisfies the displayed ratio relation. Thus each such b is either zero, singleton, or supported exactly on Q (proportional to q when M>=4).

Write v_l=b_l+sum_i t_li w_i by elimination of its pivot coordinates. Since v_l divides F, v_l^2 F=0 by v_l^3=0; since W annihilates F, b_l^2 F=0. Its all-pivot coefficient gives qb_l^2=0, so the same classification applies to every b_l.

In characteristic three, w_i^2=a_i(x_i+a_i). Hence

    T=product_i(a_i) product_i(x_i+a_i),
    gT=(product_l b_l)(product_i a_i) product_i(x_i+a_i).

Here w_i T=0. The all-pivot coefficient of gT is product_l b_l product_i a_i. In particular gT nonzero is equivalent to that coefficient being nonzero: the remaining factor is precisely the pivot product, and if the coefficient is zero its product is zero. It follows that all a_i,b_l are nonzero, every singleton a_i has a distinct partner, no singleton b_l can use one of those partners, and singleton b_l coordinates are also pairwise distinct.

## 2. A general residual support bound

Strip singleton-tail pairs with partner outside Q. Each such pair is disjoint from all other tails and all b_l, by the classification above and the nonzero product. For P_i=x_i+c_i y_i and w_i=x_i-c_i y_i, the pair algebra decomposes into K{1,w_i,w_i^2} plus KP_i; project onto P_i and take its scalar coefficient. This graded projection lowers degree by one and kills every multiple of w_i. Tensor the projections across these independent pairs. Each v_l acts through its restriction off the stripped pair, because its component on that pair is a multiple of w_i. Thus F'=f'g' still has the same j factors, with deg F'=r0+1, deg f'=r0+1-j, W' containing the r0 retained basis directions, and g'T' nonzero, where T' is their top-square product. These statements also follow directly by factoring the removed pair blocks in F and in T.

All remaining tails have support in Q. Let d count those projected common factors whose b_l is a singleton outside Q; write m=j-d. They have the form u_l+gamma_l z_l, u_l in W', with distinct private outside variables z_l, and all other projected common factors independent of every z_l. The private elimination identity from the preceding note gives

    F'=(product_{l=1}^d u_l^2) g_int h

after absorbing nonzero scalars, where g_int is the product of the other m common factors, and deg h=e=r0+1-2d-m. Nonzero F' requires e>=0. In fact e>=1 when j>=2. If e=0, the u_l are linearly independent: a product of degree 2d in a subspace of dimension less than d vanishes, by cubic nilpotence. Extend these u_l to a basis of W'. The top-square product in that basis is a nonzero scalar multiple of T', and g_int T' nonzero follows from g'T' nonzero. If r0>d, multiplying the displayed equality for F' by squares of the remaining basis vectors gives a nonzero result, contrary to F' annihilated by W'. If r0=d, e=0 implies d+m=1, contrary to j>=2. This also handles d=0 using the empty product.

Thus r0>=2d+m=j+d. The all-pivot coefficient of g'T' is the product of r0 tails in Q and the m internal b_l in Q, times the d distinct external singleton forms. Its nonvanishing gives r0+m<=M. Combining,

    M>=r0+m>=2j.

This argument used neither an assumption of one multivariate tail nor an assumption on actual factor support. Hence for j>=3 we have M>=6, and every nonsingleton tail or b_l is proportional to q. Their total number is at most two, since q^3=0 and the all-pivot coefficient of gT is nonzero.

## 3. Exclude an all-singleton chart

Suppose all tails are singleton, with distinct partners. Let Y be the coordinates outside their r disjoint pairs, and q_Y the restriction of q to Y. Now F=q product P_i, W is the span of pair w_i, and gT nonzero implies that the product of all Y-restrictions of v_l is nonzero, since T is a nonzero multiple of the product of top monomials of all pairs.

We use the following elementary characteristic-three fact (proved in the preceding note, without a rank assumption). If a linear divisor v of F has an outside-support coordinate, write v=A+B, A supported on F and B outside. Eliminating one B-coordinate and then setting all outside coordinates to zero gives F=A^2 H. Therefore A in W by A^3=0. Also v^2 F=0 gives B^2 F=0, so B has exactly one support coordinate by the tensor factorization and 2 nonzero.

If q_Y nonzero, all pair coordinates are in supp F, and every external divisor as above would force F=A^2 H, A in W. Tensor projection onto all pair P_i kills the right side but takes F to q_Y, impossible. Therefore every common factor is supported on F. Its Y-restriction is supported in supp(q_Y). The product of j such restrictions is nonzero, so |supp(q_Y)|>=j. If some b_l is singleton (its Y-restriction must be nonzero), v_l has singleton Y-restriction c z and the rest lies in W; applying the pair projection to F=v_l H gives q_Y=c z pi(H), contradicting that q_Y has at least three support coordinates. Otherwise all b_l are proportional to q, since M>=6, and all Y-restrictions proportional to q_Y. Their product vanishes for j>=3 by cubic nilpotence, also impossible.

If q_Y=0, all coordinates of Y are external to F. Each common factor has a nonzero Y-restriction, so each has exactly one exterior coordinate and inside part A_l in W by the fact above; the coordinates are distinct by survival of their product. Private elimination yields F=(product A_l^2)H. Keep a single pair with nonzero q-coefficient and project every other pair onto its P_i. The image of F is a nonzero degree-two monomial on that retained pair, because every q-term on another pair is killed by projection. Each A_l acts on this projected algebra by a scalar multiple of the retained w_i. Thus the right side is zero for j>=2. Contradiction.

## 4. Canonical one-active-square chart

There are now one or two multivariate tails, both proportional to q. If there is exactly one, say a_0=cq, then F=c^{-1}w_0^2 product P_i. If there are two, write a_0=cq and a_1=c' q. The nonzero all-pivot coefficient contains q^2 times the product of all singleton partners, so choose a coordinate z in Q not among those partners (indeed at least two such coordinates exist). Replace pivot x_0 by z. With q=q_z z+q_rest, the new echelon direction on z has tail

    a_z=(x_0/c-q_rest)/q_z.

The direction on x_1 now has singleton tail (c'/c)x_0, by subtracting an appropriate multiple of the old direction on x_0. All other singleton tails are unchanged, since they did not use z. The new residual coefficient (all new pivots) is

    q_z x_0+2c q_z q_rest = c q_z^2 a_z,

using char 3. Consequently the new pivot chart has exactly one multivariate tail proportional to the residual, and its singleton partners are still distinct. This is a row-basis change in W and the top-square survival hypothesis persists. Its multivariate tail has the same support size M (the coordinate z is replaced by x_0). The claimed representation follows by w_z^2=a_z(z+a_z). Rename the active pivot and tail as x_0 and a.

Let R be the set of free coordinates, i.e. outside all singleton pairs. Let A0=w_0 restricted to R. Top-square survival requires the restriction of a to R nonzero, since product of all singleton partners times a is nonzero. The active pivot x_0 lies in R, so A0 contains at least two coordinates and A0^2 is nonzero. F has support exactly the union of all pair coordinates and supp(A0): the product P_1...P_(r-1) has both options in every pair; the coefficient terms of F of free degree two are A0^2 times this product. Hence all these pairs are active, every coordinate of A0 is active, and there are no other coordinates.

Tensor projection pi onto the P_i of *all* singleton pairs now takes F to a nonzero scalar multiple of A0^2. It kills every multiple of any w_i for i>=1, even though w_0 itself may have components on these pairs.

## 5. No external common factors in the canonical chart

By the tail restriction and top survival, a common factor has either b_l a singleton not using a pair partner, or b_l proportional to a (at most one such b_l because the active tail itself consumes one factor proportional to a). Singleton b_l outside supp(a) are precisely the external-bearing common factors: their W-component is supported on F, and the singleton is outside F. Let their number be d. Their exterior coordinates are distinct; private elimination gives F=(product U_l^2) g_int H, where U_l in W and g_int the product of the remaining common factors.

If d>=2, expand each U_l in the basis w_0,w_1,...,w_(r-1). Every term either has a factor w_i for i>=1 (killed by pi) or contains w_0^(2d) (zero by cubic nilpotence). Therefore pi(F)=0, impossible.

If d=1, j>=3 means at least two other factors remain, at most one with nonsingleton b_l. Choose an internal singleton b_l=c z. Its coordinate z is in supp(a) outside all pair partners, and z differs from the active pivot. The product of all singleton partners, a, and all b_l is nonzero, so there is another free coordinate in supp(a) distinct from z. Thus A0 has at least two support coordinates other than z (one is the active pivot), and A0^2 is not divisible by z. On applying pi to F=U_1^2 g_int H, the expansion again kills all w_i, i>=1; the only surviving part of U_1^2 is a scalar times w_0^2. The W-part of the chosen internal factor v_l is killed either by pi (w_i) or w_0^3=0 (w_0). Its remaining factor c z is free, hence commutes with pi. We get that pi(F) is divisible by z, contrary to pi(F) a nonzero multiple of A0^2. Therefore d=0. Every common factor has support contained in supp F.

The estimate from section 2 in this chart, now d=0, gives r0>=j and M>=r0+j. The number of coupled singleton partners is r0-1, all lying in supp(a). Thus at least M-(r0-1)>=j+1 coordinates of a are free. This proves all assertions.

## 6. Consequence for A7.2, and actual remaining gap

At i=1,j=3 the candidate counterexample has h=1+j+2k=2s-2 factors of H, all in W. Their nonzero product forces r>=s-1 by cubic nilpotence; r<=s by pivot factorization. The maximal r=s case is already ruled out by the preceding theorem. At r=s-1 the product of H factors has degree 2r and is a scalar times T, so gT is nonzero. The theorem reduces every remaining counterexample to the one-active-square representation with no outside common factors, at least three core pivots, at least six residual variables and at least four free active-tail coordinates. In addition at most one common factor projects to a multiple of the active tail; the others project to distinct free coordinates.

This does not prove that these remaining products cannot exist. In particular the coupled pair coordinates in w_0 obstruct simply factoring the singleton projections off the active square. It is not legitimate to treat the pair projection as a W_0-module map. The next specific target is to rule out the common-factor product within this canonical representation.

## 7. General exterior-coordinate lemma (other characteristics)

Suppose v=A+sum_{z in Z} c_z z divides a nonzero F independent of Z, with A involving no coordinate of Z and all c_z nonzero. Write the complementary factor H=sum_{S subset Z} z_S h_S. Its constant coefficient is F=A h_empty; every nonempty coefficient gives A h_S=-sum_{z in S} c_z h_(S minus z). Inducting on |S| yields

    A^(|S|+1) h_S=(-1)^|S| |S|! (product_{z in S} c_z) F.

For characteristic p>=3, A^p=0, so choosing |S|=p-1 proves |Z|<=p-2. Whenever |Z|! is invertible, F is in the image of multiplication by A^(|Z|+1). For several factors whose exterior supports are pairwise disjoint, this elimination can be iterated, because the other common factors are independent of each selected set Z. The resulting total power is sum_l (|Z_l|+1). This recovers the private singleton elimination in characteristic three and provides a support-loss constraint in all odd characteristics. No claim is made for intersecting exterior supports without further hypotheses.

The new theorem is analytic; the earlier [RelativeExchange48.lean](../sims/RelativeExchange48.lean) checks its reused private elimination and pair projection identities but does not check the full defect-one argument. Independent review remains required.
