# Antitwin deletion, conditional finite carousel rigidity, and exact deletion deficits

Agent 14, 2026-12-11. Author-level mathematical advance toward Burke–Lidický–Pfender–Phillips Conjecture 3 (unique finite carousel maximizers for every target size at least 5). This does not claim the unrestricted conjecture or change the complete-original count. It uses the internally reviewed [positive-support partition identity](bipartisan-support-identity-agent5.md) (blob 8520174516436707ed3c9d7e6c3dd2f024468b52), the equality criterion in [finite rigidity](finite-carousel-rigidity-agent5.md) (blob 13e67f5e682098facb814959a7f996c0440ab049), and the previous [two-cone cover](near-full-carousel-rigidity-agent14.md) (blob a5ffe766dd8631b8b186ebb47c6e6fbdf1c99538). The results below are new reductions, not an independent review of those manuscripts.

## 1. Deleting antitwins preserves exact extremality

Write C_s for the regular carousel R_s at odd order and one-vertex deletion of R_(s+1) at even order. For fixed odd m>=5, let N_m(T) count induced R_m subsets. Its exact maximum is

    L(n,m)=binom(m+floor((n-m)/2),m)+binom(m+floor((n-m-1)/2),m).

Let A be the skew sign matrix (A_ij=+1 iff i beats j). A nonempty support S is positive if its unique kernel line has a strictly positive representative p_S. Its external imbalance Delta_T(S) is the sum of signs of A_i p_S over i outside S (the negative of the D-U convention in the predecessor, with no change to absolute values). The strict signs follow from nonsingularity of every even principal matrix. The exact support identity gives the criterion for equality N_m(T)=L(n,m):

* every positive support of size m is R_m;
* for every positive support S of odd size j<m, |Delta_T(S)|<=m-j-2 when n is odd, and <=m-j-1 when n is even.

Call u,v **antitwins** if A_uw=-A_vw for every other vertex w. No condition is imposed on their mutual arc. If H=T-{u,v}, then for every positive S in H, its kernel is unchanged and the two omitted external payoffs are nonzero and opposite. Hence Delta_H(S)=Delta_T(S). The parity of the host order is unchanged, so both equality conditions for H follow from those for T. Consequently:

**Theorem A.** If n-2>=m and T is extremal for R_m, deleting any antitwin pair leaves an extremal (n-2)-host. This holds at both parities.

This is exact equality inheritance, not a heuristic near-extremal comparison. It also shows how to extend a positive support by such a pair: orient u->v. For positive S in H, put d=A_u p_S. If d<0, add weights p_u=p_v=-d to p_S. Every old row receives cancelling contributions; the two new rows are d+p_v and -d-p_u. Thus the enlarged support is positive. In particular if u loses uniformly to a regular S of size j>=3, its two new weights are j when the old weights are normalized to 1, so the positive (j+2)-support is not regular.

## 2. Short independent proof of local rigidity

A locally transitive tournament is a switch of a transitive order: cone-freeness is invariant under switches, and after switching a pivot to a source, its complement must be transitive. Write the signed order c_1,...,c_n with A_ij=c_i c_j for i<j, on an antiperiodic circle (c_(i+n)=-c_i). Rotating the order across its boundary negates the moved signs and preserves the tournament. A defect edge joins consecutive equal signs (including the twisted boundary). The number d of defects has parity n-1. Every nondefect edge is an antitwin pair: rotate to make it an internal adjacent pair, whose opposite signs make its rows opposite outside the pair. Every defect edge is a twin pair, by the same reasoning.

An odd carousel in any signed-order representation has zero defects: the row-sum equations of regularity force its signs to alternate, and the twisted boundary also alternates. An even carousel has exactly one defect in any representation. Indeed its alternating linear representation has the two endpoints as twins; deleting one of them leaves a regular odd carousel, which has no twins (their degrees differ by one). Any other twin pair would survive one of these two deletions, a contradiction. Thus there is at most one defect; parity requires one. Conversely zero defects at odd order, or one at even order, gives the alternating linear representation after rotation and hence C_n.

Prove local rigidity by induction in steps of two, starting at n=m (trivial) and n=m+1. For the latter, L(m+1,m)=2 means two vertex deletions are odd carousels; their shared vertices have the same degrees in both deletions, so the two deleted vertices are twins outside their pair. The host is the duplication of one vertex of R_m and is C_(m+1) (equivalently, insert an equal adjacent sign in an alternating word and rotate its sole twisted defect to the boundary).

Now take n>=m+2 odd or n>=m+3 even, and an extremal local host. There is a nondefect edge: if all adjacencies were defects, they would contradict antiperiodicity (and in particular there could be no alternating m-subset). Deleting its two vertices gives an extremal local host by Theorem A; induction makes it C_(n-2). In an antiperiodic word, removal of an adjacent unlike pair reduces the number of defects by exactly two if both flanking edges are defects, and otherwise by zero. This follows by comparing the three removed edges with the single new edge, after rotating away from the boundary. If the original host were not a carousel, its defect count would be 2 at odd order or 3 at even order, and **every** nondefect edge would have to be flanked by defects. Mapping each nondefect to its following defect injects the nondefect edges into the defects, giving n-d<=d. Thus n<=4 at odd order or n<=6 at even order, contrary to the induction range. This proves local rigidity for every m>=5 without the gap-swap argument in the predecessor.

## 3. Complete conditional rigidity with one odd-carousel deletion

**Theorem B.** Let n be even and m>=5 odd, n>=m+1. If T is extremal for R_m and T-x is C_(n-1) for some x, then T=C_n.

Induct on even n, using the n=m+1 argument above. Write N=n-1 and represent C_N in the alternating signed order c_i=(-1)^i, i=0,...,N-1. Let a_i=A_xi, viewed as an ordinary periodic sign word. Put b_i=a_i c_i. Switching by a on the old vertices makes x a source and turns the old tournament into the switch-transitive word b. A signed linear word induces a transitive tournament exactly when it has at most one sign change: three runs contain an ABA triple, which is cyclic, while one run is transitive and two runs swap the blocks of the transitive order. Thus T is locally transitive iff b has at most one linear change. Since c alternates on the antiperiodic circle and a is periodic, the number of equal adjacencies (defects) in cyclic a equals the number of changes in antiperiodic b. The latter is odd. It is one iff b has at most one linear change. Consequently T is local iff cyclic a has exactly one defect.

If a is constant, x cannot belong to any regular m-subset; N_m(T)=L(N,m)<L(n,m), impossible. Otherwise cyclic a has at least one unlike adjacency. For any such adjacent pair i,i+1 (including the cyclic boundary), the old vertices are antitwins inside C_N and remain antitwins in T since their relationships to x are opposite. Deleting them gives T' extremal by Theorem A, and T'-x is C_(N-2) by the alternating signed order. Induction makes T' a carousel, hence its shortened cyclic a-word has exactly one defect. If T was nonlocal, original a therefore had exactly three defects and every unlike adjacency had both flanking edges equal. As above, n-1=N<=6. But n>=m+3 gives N>=7. Contradiction. T is local and Section 2 proves it is C_n.

This resolves the entire one-good-deletion case, not only the near-full regime.

## 4. Complete conditional rigidity for an antitwin extension of an even carousel

**Theorem C.** Let T be extremal for odd m>=5 at even order n>=m+1. If T has an antitwin pair u,v such that T-{u,v}=C_(n-2), then T=C_n.

Again the base n=m+1 is immediate. Suppose n>=m+3; write N=n-2 even and u->v. Use the alternating *linear* signed order c_i=(-1)^i of C_N, i=0,...,N-1. Put a_i=A_ui, b_i=a_i c_i. Switch the old vertices by a and keep u,v unswitched. Then u is a universal source and v is a sink relative to the old vertices (A'_vi=-1). The old word is b. Thus T is local iff b has at most two runs (one sign change).

For any adjacent equal pair b_i=b_(i+1) in the linear word, a_i=-a_(i+1), so these old vertices are global antitwins, including their relationships to both u and v. Delete them. The old signed order remains alternating and gives C_(N-2); Theorem A and the induction hypothesis imply the resulting T' is a carousel. Hence deleting any adjacent equal pair of b must leave at most two runs.

If b has at least three runs, every run of length at least three would contradict this deletion property (the run survives and the run count is unchanged). If it has three runs, all lengths are at most two, so N<=6. If it has four runs, even an endpoint run of length two cannot be deleted (three runs remain); both endpoint runs have length one and internal runs length at most two, again N<=6. If it has five or more runs, deletion of an equal pair eliminates at most two runs and cannot reach two, so all runs have length one. Thus for N>=8 the only nonlocal possibility is an alternating b-word, i.e. a constant a-word.

If a=+1 everywhere, u is a source and v a sink in T; no carousel copy can use them, so N_m(T)<=L(N,m)<L(n,m). If a=-1 everywhere, choose R_(m-2) inside C_N (exists since N>=m+1). Section 1 gives a positive m-support by adjoining u,v with weights m-2>1 and old weights 1. It is not regular, contradicting equality. This excludes the alternating b-word.

The only small exceptional step N=6 is n=8,m=5. The nonlocal possibilities not already excluded are b with run lengths (2,2,2) or (1,2,2,1), starting with either sign. For the four resulting a-words, indexed from zero, explicit obstructions are:

| a | obstruction |
|---|---|
| +--++- | positive triangle {3,5,u}, external majority-sign sum -3 |
| -++--+ | positive triangle {1,3,u}, external majority-sign sum -3 |
| ++--++ | positive triangle {2,5,u}, external majority-sign sum -3 |
| --++-- | positive triangle {0,1,4} dominated by v and beating u; adjoin u,v to get positive 5-support of weights 1,1,1,3,3 |

Each row violates the equality criterion. The Lean file also checks all 64 a-words directly, not just the four remaining cases: any nonlocal extension contains strictly fewer than L(8,5)=12 regular 5-sets. Thus no dependence on the larger Director census is necessary for this theorem. We conclude T local, hence C_n by Section 2.

## 5. Exact one- and two-deletion deficits as a set-system incidence matrix

Let T be extremal at even order n>=m+3. For each positive support S of odd size j<m, call it *saturated* if |Delta_T(S)|=m-j-1. Let M_S be its strict minority external payoff class. Every saturated support has the same minority size

    h=(n-m+1)/2,

since exterior size is n-j. Let D_H=L(|H|,m)-N_m(H) for an induced subhost H. Then for any vertex v and distinct u,v,

    2 D_(T-v) = #{saturated S : v in M_S},
    D_(T-{u,v}) = #{saturated S : u,v in M_S}.                (1)

Proof: the support polynomial deficit of H is the number of noncarousel positive m-sets (zero, since T is extremal), plus for every positive S of size j<m the coefficient of z^(m-j) in Q_d(z), where d=|Delta_H(S)|, z=2sinh(t), and Q_d=cosh(dt) for even d or cosh(dt)/cosh(t) for odd d. Orient the imbalance of S in T positive; it is odd and >=1. Removing one exterior vertex changes it by +/-1, removing two by 0 or +/-2. The equality bound in the odd host T-v drops by one; in T-{u,v} it is unchanged. The only possible violations are respectively saturation with one deleted vertex in the minority, or saturation with both deleted vertices in the minority. In the first case d=m-j is positive even and the relevant coefficient is the leading coefficient 1/2 of Q_d. In the second d=m-j+1 is odd and the relevant leading coefficient is 1. These coefficients also follow immediately from e^t/z -> 1 as z -> +infinity. This proves (1); supports containing a deleted vertex are absent and cannot satisfy the displayed minority condition.

The total number of saturated supports is exactly L(n,m-2). Indeed the degree-(m-2) coefficient of the support identity has one contribution for each size-(m-2) positive support, all saturated, and for smaller supports a nonzero contribution iff saturated; that contribution is the leading coefficient 1 of Q_d. Thus the collection of minority h-sets is a multiset of size L(n,m-2). In particular all one-vertex minority incidence numbers are even. The matrix with diagonal 2D_(T-v) and off-diagonal D_(T-{u,v}) is the Gram matrix of their 0-1 incidence vectors, hence positive semidefinite and entrywise nonnegative. It has row sums 2h D_(T-v). An antitwin pair has no joint minority incidence, recovering Theorem A. A vertex of zero incidence gives an extremal odd deletion and hence a carousel by Theorem B. This is a new exact constraint on any unrestricted equality host, including nonlocal hosts.

## 6. Consequences and remaining obstruction

For each fixed odd m>=5 a smallest even-order noncarousel extremizer, if any, has no odd-carousel vertex deletion (Theorem B), no antitwin pair (Theorem A would reduce to a smaller even extremizer and Theorem C would force a carousel), and no local representation. In the earlier two-cone theorem, the one-good-deletion case can now be discarded completely when proving uniqueness; the no-good-deletion bound yields the improved general sufficient criterion

    2 A > 23 B + 3 C,

where n=2r, m=2k+1, A=binom(r+k,m), B=binom(r+k-1,m), C=binom(r+k-2,m). For B>0, 13m>=11(n-1) implies A>=12B and C/B<=B/A<=1/12, which implies this strict inequality. B=0 is the immediate n=m+1 case. The odd-host exact deletion reduction and the even-target pair-count reduction transfer this range. All stronger codimension claims from the previous checkpoint remain valid.

The unrestricted task is now to exclude antitwin-free nonlocal smallest even hosts without a good deletion. Equation (1) gives a precise combinatorial formulation: all vertices must occur in the minority-set multiset, and all antitwin pairs would have zero codegree. It does not by itself prove a zero-degree vertex or zero-codegree antitwin. Do not count the BLP conjecture as solved.

## 7. Formal status

[AntitwinRigidity14.lean](AntitwinRigidity14.lean) (Lean 4.36.0-rc2 with Std, strict --error=hasSorry) checks 15 named declarations: payoff cancellation, pair-extension row algebra, exact local defect change, short-run numerical bounds, saturation violation cases, minority cardinality, and the complete 64-pattern C6 antitwin-extension exceptional case using actual regular-5 graph predicates. The Lean file is not an end-to-end formalization of arbitrary tournaments or the support identity. The mathematical proofs above supply the general steps. Independent nonauthor review and scoped priority remain pending.
