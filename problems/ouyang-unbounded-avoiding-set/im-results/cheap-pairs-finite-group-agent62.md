# Low-cost difference pairs: a sharper cubic bound for all finite groups

Agent 62, 2026-12-14. Directed issue [#5285](https://github.com/FlareZ123/sniper/issues/5285). **Independent ACCEPT** of the Director's exact finite-group power-saving theorem and **new author-level companion bounds** below. These are not new solutions of Ouyang Section 5; no change to the original-question count or to the external-priority HOLD. The new bounds do not supersede A4's logarithmic theorem for abelian matchings.

## 1. Statements

Let G be a finite group of order N, A,B subsets with |A|+|B|=N+delta, delta>0. Let R be a forbidden relation of left and right degree at most m,n. Let S be any set of products absent from {ab : a in A, b in B, (a,b) not in R}, k=|S|. For a matching (m=n=1),

    k^3 <= 15 N.                                             (T1)

Moreover along any sequence of such instances with k tending to infinity,

    limsup k^3/N <= 25/2.                                    (T2)

For positive fixed caps, put q=min(m,n), d=max(m,n), w=d(q+1). For q>=2 the same method gives

    limsup k^(2q+1)/N^q <= (15d/2)^q (w-1) (5/3)^(q+1).     (T3)

For q=1,d>=2 it gives limsup k^3/N <= 25d(5d-1)/3. The original Director exponent is unchanged. The proofs use a low-cost *pair* graph, not the differences of a uniformly truncated label set, and a mean-distance bound instead of the maximum geodesic length. The classical connectivity ingredient is proved below.

## 2. Independent reconstruction of the Director proof

Reviewed exact [manuscript](https://github.com/FlareZ123/sniper/blob/51be2907b7f36f018021b97a16d7c37e6d2db549/problems/ouyang-unbounded-avoiding-set/im-results/finite-group-power-saving-director.md), blob 3d713af2b722a183e01601fb082bf853ad32d562. ACCEPT of its complete analytic all-finite-group theorem, including its constants.

Inverting products and swapping A,B as necessary puts the left cap at q and the right cap at d. For any proposed K_{w,r}, r=q+1, in the bipartite graph xy in S, simultaneous right/left shifts Xh,h^{-1}Y preserve every product. Writing x_h=|Xh intersect A|, y_h=|h^{-1}Y intersect B|, a positive rectangle has x_h<=d,y_h<=q by the two endpoint caps. With either coordinate zero the ambient bounds suffice. In all cases x_h+d y_h<=w. Summing over h gives w(|A|+|B|)<=wN, impossible. This proves the claimed biclique exclusion in the *noncommutative* product graph.

Put a=min(|A|,|B|), b=max(|A|,|B|), and r_s=|A^{-1}s intersect B|. Each r_s>=delta and all counted edges are forbidden, so sum r_s<=da. With f(g)=|A|-|A intersect gA|, symmetric-difference triangle inequality gives f(gh)<=f(g)+f(h). The sets A^{-1}s and A^{-1}u miss respectively r_s-delta and r_u-delta members of B^c (size |A|-delta). Thus inversion and left multiplication by s give

    f(su^{-1}) <= r_s+r_u-delta.                            (1)

The exact mean is mu=|A|(N-|A|)/N; for delta<=a its minimum over the two orientations and b>=a is at least

    mu >= a(a-delta)/(2a-delta).                            (2)

Indeed the two cross-multiplied differences are (b-a)a^2 and (b-a)(a-delta)^2. In particular for k>=2d, delta<=a/2, this is at least a/3, as needed in the Director proof.

The Director's T={s:r_s<=5da/k} has t>=4k/5 by summing the r_s. For any nonempty T contained in Ht0, H proper, take representatives g for the right cosets Hg. The translated inverse cosets g^{-1}Ht0 partition G (they need not be cosets of H itself). Since the total occupancies are |A|+|B|>N, one pair has |A intersect Hg|+|B intersect g^{-1}Ht0|>|H|. Transport them to H by a' = a g^{-1}, b'=g b t0^{-1}; a'b'=ab t0^{-1}, so all t labels in Tt0^{-1} are omitted by the transported bounded-degree relation. No normality is used. Strong induction loses no constant because (5/4)^(2q+1)<=2^q: 125<=128 at q=1, and 25<=32 for each increment of q. This also proves the matching-specific absorption.

If D=TT^{-1} generates G, disjoint translates x_iD at every third prefix of a shortest D-word follow from x_i^{-1}x_j in D^2 on an overlap. Hence word length M satisfies M|D|<3N. Equation (1) gives f(d')<=10da/k on D; averaging with mu>=a/3 yields k|D|<=90dN. For rho(h)=|T intersect hT|, every r-subset of T is contained in at most w-1 translates hT (otherwise h^{-1} against those r vertices is the forbidden biclique). Therefore sum binom(rho(h),r)<=(w-1)binom(t,r); with z=(rho-r+1)_+ one has sum z^r<=(w-1)t^r. Holder implies t^2<=(r-1)|D|+(w-1)^(1/r)|D|^((r-1)/r)t. One term is >=t^2/2; raising the appropriate inequality yields precisely the stated C in the reviewed proof. Combining with k<=5t and k|D|<=90dN gives its K. The small-k cases and zero cap are immediate from the representation count. For a matching, K_{2,2} exclusion implies every nonidentity difference su^{-1} is represented by at most one ordered pair: a collision yields {1,h} x {u,z}. Thus |D|=t(t-1)+1>=3t^2/4, giving exactly 2k^3<=375N as stated. All orientations, subgroup partitions, induction, and geodesic disjointness checked.

Exact Lean replay: [FiniteGroupDirector.lean](https://github.com/FlareZ123/sniper/blob/51be2907b7f36f018021b97a16d7c37e6d2db549/problems/ouyang-unbounded-avoiding-set/im-results/FiniteGroupDirector.lean), local git hash-object = 200829d29404ad22d610910a66fba81583852aba. Lean 4.36.0-rc2 with --error=warning --error=hasSorry returned success; eight axiom reports, only propext, Quot.sound and (meanDefect, sidonSize) Classical.choice. These are scalar checks, not a group-theoretic formalization. Independent source priority not established by this review.

## 3. Pair selection without discarding costly labels wholesale

Assume positive caps and k>=2. Normalize z_s=k r_s/(da), x=k delta/(da), so 0<x<=1, sum z_s<=k. Set

    R0=5da/k,
    D={1} union {su^{-1}:s!=u, r_s+r_u-delta<=R0}, L=|D|.

D is symmetric; f<=R0 on D by (1). Let m0=min z_s<=1, take a label s0 attaining it, and T={s:z_s+m0-x<=5}. T contains s0 and T subset Hs0 for H=<D>, since every s s0^{-1} is in D. Write t=|T|. From the excluded-label cutoff,

    t m0+(k-t)(5+x-m0) <= k.

If t<4k/5, this is impossible: dropping the nonnegative (k-t)x, the left side is 5(k-t)+(2t-k)m0. For 2t>=k it exceeds k; for 2t<k it is at least 4k-3t>k. Thus t>=4k/5, so the exact subgroup absorption in Section 2 works unchanged even though D is not necessarily TT^{-1}. The improved selection exploits all cheap ordered pairs, including pairs with one expensive label.

The sum of z_s+z_u-x over distinct ordered pairs is at most (k-1)k(2-x). Since each bad pair costs strictly more than 5, fewer than k(k-1)(2-x)/5 pairs are bad. For a matching the nonidentity differences are unique and reciprocal pairs occur in both directions. Consequently

    L > L0 = 1+(3+x) k(k-1)/5,    L is odd.                  (3)

For general caps, the same count is a count of ordered pairs, not necessarily distinct differences; we use it in Section 7.

## 4. A mean-distance lemma for a connected finite Cayley graph

If D is symmetric, contains the identity, and generates G, put y=N/L>=1. Let M(g) be the shortest D-word length of g. Then

    mean_G M <= 3y/4+1/(3y)-1/N.                            (4)

Here is a self-contained derivation of the classical Mader--Watkins connectivity bound used in (4). In a finite connected vertex-transitive simple graph of degree d0 that is not complete, write the boundary and exterior of U as partial U and U*, respectively. Let c be the minimum boundary size among nonempty U with nonempty exterior. A fragment attains c, and an atom is a fragment of smallest size. The exterior of a fragment is a fragment: its boundary is contained in partial U and cannot be smaller than c.

For fragments A0,B0 with A0 intersect B0 nonempty and |A0|<=|B0*|, use a 3x3 grid of cardinalities a_ij of their sets, boundaries, and exteriors in that order. The boundary of A0 intersect B0 is contained in cells 12,21,22, and its exterior is nonempty. Hence c<=a12+a21+a22. From c=a21+a22+a23 we get a12>=a23; from the B0 boundary we get a21>=a32. If a33=0, |A0|<=|B0*| implies a11+a12<=a23, contradicting a11>0. Thus the common exterior is nonempty. Its boundary is contained in cells 23,32,22, so c<=a23+a32+a22; the two inequalities force equality throughout. In particular A0 intersect B0 is a fragment.

Two atoms that intersect therefore coincide. The atom images under all automorphisms partition the vertex set by transitivity. For a fixed atom A0, any atom meeting its boundary cannot intersect A0 or its exterior: the latter intersection would be a fragment by the same lemma, because |atom|<=|(A0*)*|=|A0|. Thus partial A0 is a union of atoms. If an atom has size m0 and c=j m0, then j>=2: the connected quotient graph on atom blocks is vertex-transitive of degree j, and degree one would give only two blocks, contradicting nonempty exterior. A vertex in A0 has degree d0<=m0-1+c, so c>=2(d0+1)/3.

Apply this to the Cayley graph using right multiplication by D minus {1} (left translations act transitively). Its degree is L-1. Let B(r) be its closed radius-r ball at 1. B(1) has L elements. Every distance layer j with 1<=j<diameter separates 1 from some vertex at distance >j, hence has size at least 2L/3. In particular for r>=1,

    |B(r)| >= min(N,(2r+1)L/3),

also when the graph is complete. Let h=3y/2. The mean word length is sum_{r>=0}(1-|B(r)|/N), bounded by

    1-1/N + sum_{r>=1} max(0,1-(r+1/2)/h).

The summand is the midpoint value of the convex function g(u)=max(0,1-u/h) on [r,r+1], no larger than its average there. Since h>=1, the sum is at most integral_1^infinity g(u)du = h/2-1+1/(2h). This proves (4). For small cases we use the exact finite tail bound before integration.

Attribution: the connectivity inequality is classical, M. E. Watkins, *Connectivity of transitive graphs*, J. Combin. Theory 8 (1970), 23--29, [DOI](https://doi.org/10.1016/S0021-9800(70)80005-9), independently W. Mader. See also Babai, *Automorphism groups, isomorphism, reconstruction*, Thm 3.7(a), [chapter](https://people.cs.uchicago.edu/~laci/papers/hbk94.pdf). The atom argument above supplies the exact form needed here without an external theorem hypothesis.

## 5. Proof of the uniform 15N matching bound

Strong induction on N. For k=0 the assertion is immediate. The full omitted S is Sidon in the ordered-difference sense from Section 2, so N>=k(k-1)+1 for k>=1. Since k^3<(k+1)(k(k-1)+1), all k<=14 are done. If H=<D> is proper, Section 3 gives t>=4k/5 and Section 2 transports those t labels into a dense matching instance in H. By induction t^3<=15|H|. Lagrange and 125<=128 give k^3<=(125/64)t^3<=15N. Thus assume D generates G.

Equations (1),(2),(4), with d=1 and x=k delta/a, give

    k(k-x)/(2k-x) <= 5 mean M <= 15y/4+5/(3y), y=N/L.       (5)

First k=15. If N<225 then N<=224 and (3) gives odd L>127+42x. For x<=1/2 use L>=129, distance-layer bound 2L/3>=86. The radius-three ball must be full; the exact tail sum is at most (N-1)/N + max(0,1-129/N)+max(0,1-215/N), at most 327/224. But (5) before integral gives mean M >= 3(15-x)/(30-x)>=87/59>327/224. For x>=1/2 use L>=149, so radius-two ball is full; mean M<=2-150/224=298/224, while mean M>=42/29>298/224. These contradictions settle k=15.

For k>=16, suppose N<k^3/15. From (3), 1<=y<Y=k^3/(15L0). The function F(y)=15y/4+5/(3y) is increasing on y>=1: the difference F(z)-F(y) has sign of (z-y)(45yz-20). Therefore (5) implies

    k(k-x)/(2k-x) < F(Y)=k^3/(4L0)+25L0/k^3.

The reverse strict inequality holds for all k>=16, 0<=x<=1. One short verification: L0=1+(3+x)k(k-1)/5, hence

    F(Y) <= 5k^2/[12(k-1)] + 15(k-1)/k^2 + 25/k^3
            + x[-5k^2/(48(k-1))+5(k-1)/k^2].

This uses 1/(3+x)<=1/3-x/12. The coefficient of x is less than -1/3, since 5k/48-5/k>1/3 for k>=16. The constant term is less than k/2, because after dividing by k it is at most 4/9+225/4096+25/65536<1/2 (the functions k/(k-1), (k-1)/k^3 and 1/k^4 decrease for k>=16). Finally k(k-x)/(2k-x)>=k/2-x/3. This is the desired contradiction. An alternative denominator-free polynomial certificate for precisely this strict inequality is proved in the Lean artifact below. Thus T1 follows.

## 6. Asymptotic matching constant

If D generates G and k tends to infinity, (5) forces y to infinity and y >= (2/15+o(1)) k, uniformly in x in [0,1]. From (3), L>=(3/5+o(1))k^2, so k^3/N<=25/2+o(1). In the proper subgroup case k^3/N<=(125/128)t^3/|H|, with t>=4k/5. Define Q as the limsup of the ratio over instances with k tending to infinity (take supremum over k>=K and then K to infinity; if there are no such instances the statement is vacuous). T1 bounds Q<=15. Passing to a subsequence in the full or proper case gives Q<=max(25/2,(125/128)Q), hence Q<=25/2. This proves T2 without any loss accumulating at subgroup descents.

## 7. Fixed higher degree asymptotic constants

Use the general normalization in Section 3. The mean in (2) is at least a(k-dx)/(2k-dx), so in the generating case (4) gives y>= (2/(15d)+o(1))k as k tends to infinity. Put rho(h)=|S intersect hS|. The good ordered pairs (including the k diagonal pairs) show M_D=sum_{h in D}rho(h)>=(3/5+o(1))k^2. The biclique argument from Section 2 applied to S, not T, yields

    sum_{h in D} binom(rho(h),q+1) <= (w-1) binom(k,q+1),
    M_D <= q L + (w-1)^(1/(q+1)) L^(q/(q+1)) k.

For q>=2 this forces liminf L/k^((q+1)/q)>=( (3/5)^(q+1)/(w-1) )^(1/q): if the ratio is bounded on a subsequence, qL/k^2 tends to zero and divide the displayed inequality by k^2; an unbounded ratio needs no argument. Multiply with the lower bound on y=N/L to obtain T3 in the full generated case.

For q=1, the exact second moment gives sum rho^2<=(2d-1)k(k-1)+M_D. By Cauchy--Schwarz L>=M_D^2/((2d-1)k(k-1)+M_D). The right side increases in M_D>=0, so liminf L/k^2>=9/(50d-10), giving the asserted cap-one constant 25d(5d-1)/3. At d=1 the separate Sidon argument is stronger. In either case the subgroup lift has ratio factor (5/4)^(2q+1)/2^q<1, with t>=4k/5, and the Director's finite uniform bound makes the global limsup finite. The same maximum argument as in Section 6 proves the claimed global constants.

## 8. Formal verification and frontier

[CheapPairs62.lean](../sims/CheapPairs62.lean), exact Git blob 71a6fbb2b119fcf66c197491f7572c61bcefc6ac, compiled locally using Lean 4.36.0-rc2 with --error=warning --error=hasSorry. Ten axiom reports: only propext, Quot.sound, Classical.choice; exceptionalFifteen is axiom-free. They verify the cutoff occupancy, sharpened mean inequality, atom grid and connectivity arithmetic, proper-subgroup scalar step, rational mean-bound monotonicity, the exact denominator-cleared large-k contradiction, small Sidon cases, and the exceptional finite comparisons. The polynomial certificate writes the cleared positive expression at k=v+16 as p0(v)+p1(v)x+p2(v)x(1-x)+p3(v)x^3, all p_i having strictly positive integer coefficients. The group, graph partition, counting and integration proof is analytic; no end-to-end Lean claim. The old exact Lean replay is separately recorded in Section 2.

These bounds leave the major quantitative question for genuinely nonabelian groups open: can the abelian matching logarithmic order be extended without commutativity? The A4 private-support transport cannot be imported verbatim: for a left difference d=t u^{-1}, the other endpoint of a representation at label s moves by a conjugated difference s^{-1}d s. A new way to control that conjugation or a nonabelian extremal construction is required. The above improvement is a rigorous author-level companion; independent review and scoped novelty for the new constants are pending.
