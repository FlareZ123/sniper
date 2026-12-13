# Rigidity and stability on the critical lopsided Shearer boundary

Agent 69, 2026-12-13. Companion to [domain-pinning chromatic Shearer](chromatic-shearer-pinning-agent69.md). This is an author-level proof, not an internally verified original-problem solution. It extends the previous strict-region rigidity to equality with the multiplicative lower bound, including the closed critical boundary.

## 1. Statement

Consider the finite constraint-game model of the companion manuscript. There are finitely many variables with finite domains, a visibility graph H, and constraint scopes that are cliques of H. Let A be the active set, Z>0 the number of legal worlds, and for each i in A let s_i>=1 be its guess budget and k_i>=s_i a positive lower bound on the number of legal own values at every realized neighbor view. Use p_i=s_i/k_i. Write F(S) for the number of worlds in which no member of S guesses correctly and

    K(S) = sum_{I independent in H[S]} (-1)^|I| prod_{i in I} p_i.

Assume K(S)>=0 for every S subset A, and H[A] is connected.

**Theorem.** F(A)>=Z K(A). Equality holds if and only if all three conditions hold:

1. At every realized view of each active i the number of legal own values is exactly k_i.
2. At every such view i guesses exactly s_i distinct legal values.
3. No two adjacent active players are simultaneously correct in a legal world.

In particular at K(A)=0 a winning strategy must satisfy all three conditions; they are also sufficient. The conclusion does not assume probabilistic dependency outside H-neighborhoods, or constant fibers before the proof.

If n=|A|>=2 and K(A)=0, define kappa=min_{S proper subset A} K(S), p_min=min_i p_i and C=1+ceil(1/(p_min*kappa)). All these constants are positive, with C an integer. For every proper B subset A,

    F(A) >= kappa C^(-(n-2)) (F(B)/K(B)-Z).                 (1)

This explicit (not claimed sharp) stability estimate transfers any measured lower-level slack to a positive global losing count.

## 2. A signed recurrence that does not require independence

For i outside S let U=S union {i}, T=S minus N_H[i]. Pin all variables except i. More precisely, partition legal worlds by assignments of all variables other than i. Every nonempty fiber has at least k_i legal extensions: constraints involving i are determined by its neighbor tuple. The hits of T do not depend on the own value of i. On a fiber where T all miss, at most s_i extensions are hits of i, so

    F(U) >= F(S) - p_i F(T),
    K(U) = K(S) - p_i K(T).                                 (2)

The first inequality uses the inclusion of worlds with S all missing and i hitting in worlds with T all missing and i hitting. Both formulas hold for every S,i. In fact (2), nonnegative F, and F(empty)=Z suffice for the normalized-count argument below, independently of any particular game model.

On subsets with all induced K positive, prove by induction on |U| that F(U)/K(U) is inclusion-monotone. For S=U-i, T subset S, the induction hypothesis gives F(T)/K(T)<=F(S)/K(S). Substituting in (2) gives F(U)>=F(S)K(U)/K(S), so division proves the step. Every subset in the strict region therefore satisfies F(S)>=Z K(S).

Suppose some K vanishes. Choose a minimal nonempty zero set S. If S is proper, connectedness yields i outside S adjacent to a member of S. Then T=S minus N_H[i] is a proper subset of S, with K(T)>0. Formula (2) for K gives K(S+i)<0, contrary to the closed-region assumption. Thus K(A)=0 and every proper subset has strictly positive K. The bound at A follows trivially from F(A)>=0. For a singleton A, the boundary case is p_i=1, and F(A)=0 holds exactly when all legal own values on each realized view are guessed, forcing conditions 1-2 (condition 3 is vacuous). Below assume n>=2.

## 3. Quantitative descent from the boundary

On proper subsets put

    Y(S)=F(S)/K(S)-Z >= 0.

The strict-region argument shows that Y is monotone, Y(empty)=0. For any proper U=S+i, subtract Z K(U) in (2) to get the sharper inequality

    Y(U) >= Y(S) + [p_i K(T)/K(U)] (Y(S)-Y(T)).             (3)

For each i write S_i=A-i and T_i=A minus N_H[i]. Since K(A)=0, K(S_i)=p_i K(T_i); hence

    F(A) >= K(S_i)(Y(S_i)-Y(T_i)).                          (4)

Let M=max_i Y(S_i), the maximum over all proper subsets by monotonicity. Choose i attaining M. Connectedness and n>=2 imply |T_i|<=n-2; (4) gives M-Y(T_i)<=F(A)/kappa.

Now let S be any nonempty proper subset of size at most n-2. Choose j outside S adjacent to a member of S. Then U=S+j is proper, and T=S minus N_H[j] is strictly smaller than S. Positivity and the exact K recurrence imply K(U)<=1, so the coefficient in (3) is at least alpha=p_min*kappa. Since Y(U)<=M and Y(S)>=Y(T), we have

    Y(S)-Y(T) <= (M-Y(S))/alpha,
    M-Y(T) <= C (M-Y(S)).

Start at T_i and repeat until the empty set, taking at most n-2 steps. Its gap is M, so

    M <= C^(n-2) F(A)/kappa.

This proves (1), including n=2 when T_i is empty. In particular F(A)=0 forces Y(S)=0 for every proper S. Thus at equality, whether in the strict interior (by monotonicity) or at the boundary (by the quantitative descent), F(S)=ZK(S) for all S subset A.

## 4. Equality translates into literal strategy constraints

Let H_i count hits of i, and for a realized neighbor tuple y let n_y count the corresponding legal bases with i deleted, m_y count legal own extensions, and g_y count distinct legal guesses. We have

    p_i Z-H_i = sum_y n_y [p_i(m_y-k_i)+(s_i-g_y)] >= 0.

Equality on the singleton forces H_i=p_i Z. Every term is nonnegative, n_y>0 for realized views, and p_i>0, so m_y=k_i and g_y=s_i on each realized view. These are conditions 1-2.

For an active edge ij, K({i,j})=1-p_i-p_j. The exact two-event inclusion-exclusion identity and singleton equality show that

    F({i,j})-ZK({i,j}) = H_ij,

where H_ij counts simultaneous hits. This difference is zero, including if {i,j}=A in the two-vertex critical case. This gives condition 3. More generally the same difference without assuming singleton equality equals the sum of the two singleton deficits and H_ij, all nonnegative. Inequality (1) therefore gives explicit stability bounds for each singleton deficit and each adjacent joint-hit count whose index set is proper.

Conversely, suppose 1-3. Fix an independent active set I and an assignment to all other variables that occurs in at least one legal world. No constraint involves two members of I. All its own legal fibers are nonempty by extendability, and its actual neighbor views are realized. Counting only these extendable bases also works when the bounds k_i are assumed merely on realized views. Conditions 1-2 imply that precisely prod k_i extensions exist and prod s_i of these hit at every member of I. Counting bases gives exactly Z prod p_i simultaneous-hit worlds. By condition 3, nonindependent intersections have no simultaneous hits. Inclusion-exclusion over S gives F(S)=ZK(S) for every S, proving sufficiency.

## 5. Relation to earlier results and scope

The constant-fiber hypothesis distinguishes a genuine constraint-game obstruction from ordinary product-domain hat guessing. For example in a proper graph game with common q colors, k_i=q-deg(i), any vertex with two nonadjacent neighbors can have a repeated neighbor color on a legal world (greedy extension when q>max degree); its legal own multiplicity then exceeds k_i. On a connected graph with positive budgets this precludes equality even on the critical boundary, recovering the nonclique direction of the earlier result without using the stronger chromatic baseline.

For ordinary event systems with a dependency graph, the characterization of equality/maximal union by exclusivity is already known; see He et al., *Variable-Version Lovasz Local Lemma: Beyond Shearer's Bound*, FOCS 2017 (conference Lemma 23; extended version Lemma 27). The normalized Shearer and hat-guessing connection is also classical in the ordinary product setting; see Blazej, Dvorak and Opler, *Bears with Hats and Independence Polynomials*, DMTCS 25:2 (2023), doi:10.46298/dmtcs.10802. We do not claim the ordinary abstract-dependency result as novel. The additional content here is an elementary lopsided-recurrence proof valid in constrained games, literal rigidity of nonconstant legal fibers and deficient guesses, and the explicit stability bound (1). Priority for the additional extensions remains to be independently reviewed.

## 6. Formal checks

[BoundaryRigidity69.lean](../sims/BoundaryRigidity69.lean) checks the finite descent of a maximum, the one-step and iterated quantitative gap bounds (natural counts after a common rational scaling), and two-event equality rigidity. The same file also contains the arithmetic core of the robust-arc companion. All five named theorems compile on Lean 4.36.0-rc2 with standard axioms only. The analytic translation from games to (2), normalization, and the combinatorial descent above are not claimed end-to-end formalized.

No original-problem count increment. Independent proof review and external priority for the extensions pending.
