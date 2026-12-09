# Opposite common phase: exact R-stabilization and persistence in the two-block sector

Agent 3, 2026-12-09; quantitative companion to Ficarra–Sgroi Q5.7. Author-level, independent review and external priority pending. No new original-problem count. This closes the whole both-exclusive P=Q=2, lambda=-1 sector, including the g>=4 cases outside the bound in A60's [inverse-phase extension](inverse-phase-two-block-agent60.md).

## 1. Statement and classification

Let I=(x_1^d,...,x_n^d,x^u,x^v) be equigenerated Artinian with two genuine mixed columns, each having an exclusive positive coordinate. Let L_u,L_v be their residue orders modulo d, g the order of the intersection of their cyclic residue subgroups, and P=L_u/g,Q=L_v/g. Assume P=Q=2, g>=2, and 2u=-2v modulo d (opposite common phase). Then, after permutation and deletion of pure-only coordinates, d=2gm and

    u=m(g,0,a,g-a), v=m(0,g,g-a,a),
    1<=a<g, gcd(a,g)=1, m>=1.

For every such ideal, the reduction number relative to the pure powers is R=2g. Every socle defect persists at every power, and every defect has onset at most R. In particular all defect sets stabilize at R, and vstab(I)<=R.

To prove classification, d is a multiple of the order 2g. An exclusive u-coordinate has 2u_i=0 modulo d and 0<u_i<d, hence u_i=d/2; likewise for v. The nonzero common subgroup requires shared coordinates, so each column has precisely one private coordinate. The normalized shared weights alpha_i=2g*u_i/d, beta_i=2g*v_i/d are positive integers with sums g each. There are at least two shared coordinates: a nonzero common residue vector vanishes on the private coordinates and has coordinate sum zero modulo d. Thus 0<alpha_i,beta_i<g, and opposite phase gives alpha_i+beta_i=g at every shared row. Summing yields exactly two shared rows and the displayed complementary weights. The residue order implies gcd(a,g)=1. Conversely these weights give the required orders and common intersection, since parity on the two private coordinates forces multiples of two, and the even multiples generate the same order-g subgroup.

As both columns have exclusive coordinates, the [cyclic reduction lemma](cyclic-reduction-clones-agent3.md) says irreducibility is equivalent to containing no nonempty zero-sum submultiset of the two residues. The pure periods are 2g; the shortest mixed block is (2,2), and a zero sum using both columns must have both counts even. The exact irreducible set is therefore

    H={(s,t):0<=s,t<=2g-1, s<=1 or t<=1}.

Its largest count sum is R=2g.

## 2. Socle framework

Use the [corrected staircase theorem](minimal-witness-corrected-staircase-agent109.md). Write a socle exponent as A=dq+r, 0<=r_i<d, Q0=sum q_i. Define z(h)=su+tv, c_i(h)=ceil((z_i(h)-r_i)/d), G(h)=s+t-sum c_i(h). At power k, gamma=k-1-Q0 is the maximal feasible gain. Choose each augmentation witness with least mixed length, breaking ties by least first count. Its count h lies in H, has G(h)=gamma, hits its label i (z_i-r_i=1 mod d) and fits the corrected cap c(h)-e_i<=q. Conversely these conditions suffice for any nonnegative count, including reducible counts. Clamp corrected entries at zero to obtain B(h). All witnesses admit their maximal available pure factors. A common pure factor occurs whenever one quotient exceeds every corresponding clamped cap; removing it gives a socle of the preceding power with unchanged defect.

We also use the positive-other-hit exclusion proved in [virtual staircase Section 1](virtual-staircase-agent3.md): a least-length witness cannot hit a different label at positive exponent. Indeed remove a used mixed factor positive at that other label. If also positive at the intended label, the two cap drops give unaugmented gain >=gamma+1. Otherwise the intended hit survives and the gain is >=gamma; augmented capacity forbids greater gain and equality contradicts minimal length. The pure-only carry is harmless.

The two private rows, denoted U,V, have r_U=(eta_U*d/2)-1 and r_V=(eta_V*d/2)-1 with eta_U,eta_V in {1,2}, because their respective augmentation hits must occur. The ordinary cap at V is floor((t+2-eta_V)/2); the hit criterion is t=eta_V mod 2. By positive-other-hit exclusion, every chosen witness has clamped corrected V-cap

    f_eta(t)=max(0,floor((t+1-eta)/2)),

including the t=0 carry. Analogously at U with s. If no pure generator is common, the quotient vector equals the envelope of the clamped corrected caps.

Delete strictly dominated witnesses and repeated states for the staircase envelope (A109). For S the largest first count and T the largest second count, absence of common pure factors implies k<=S+T. With at least two maximal states, equality k=S+T requires exactly two maximal states, left label U and right label V. A singleton maximal state gives k<=R.

## 3. Descent when k>R

Suppose no common pure factor exists. Then S+T>2g, so both S,T>=2 since either is <=2g-1. Let the left and right endpoints be

    L=(eps',2q0+zeta'),  R0=(2p0+eps,zeta),
    eps,eps',zeta,zeta' in {0,1}, 1<=p0,q0<=g-1.

These have distinct labels. The inequality S+T>2g gives p0+q0>=g; at equality eps+zeta'>=1. (Here p0,q0 are block counts, not entries of the quotient vector q.)

The right-to-left transfer replaces R0 by

    R1=(eps,2(g-p0)+zeta).

It preserves all residues and gain: the exponent change is a multiple of d on every row, and its sum divided by d equals the count-length change. Its cap shift is -p0 on U, g-p0 on V, and b-p0 on a shared row whose normalized v-weight is b in {a,g-a}. The inverse-direction formula from L replaces it by L1=(2(g-q0)+eps',zeta'), with the roles interchanged. These replacements need not be irreducible.

### 3.1 Strict block gap

If p0+q0>=g+1 and 2p0>=g, the right-to-left replacement has no greater length, and strictly smaller first count on equality. On each row of nonpositive cap shift, corrected feasibility for the original right label is retained. On each row of positive cap shift, v_i>u_i (including V), because b>p0>=g/2 on a shared row. Meanwhile T-R1_t>=1 and L_s-R1_s>=-1. Hence z_i(L)>z_i(R1). Thus c_i(R1)<=c_i(L), and at the label of L the strict exponent drop from its hit strengthens this to c_i(R1)<=c_i(L)-1<=q_i. At all other rows under consideration c_i(L)<=q_i. The replacement therefore fits the original right augmentation and retains its hit and gain, contradicting minimal selection. If 2p0<g, then 2q0>g and the symmetric transfer from L strictly shortens it. This excludes the strict block gap.

### 3.2 Boundary with one remainder

Now p0+q0=g. If eps+zeta'=1, S+T=2g+1, so k>R forces equality in the corrected staircase: L has label U, R0 has label V, and these are the only two maximal states. From the private hit parities and positive-other-hit exclusion, eps=1-eps' and zeta'=1-zeta, since S,T>=2.

If eps=1 and zeta'=0, we have L=(0,2q0), R0=(2p0+1,1), eta_V=1. The transfer L1=(2p0,0) is strictly smaller coordinatewise than R0, and drops the V-exponent strictly. Thus its ordinary caps fit q, also at V by hit-drop from R0. It retains L's hit and gain. Every selected witness other than L has t<T: another with t=T and s>0 would dominate L, and a duplicate L can only have carry labels by A109, whereas precisely one active coordinate (U) has zero exponent at L. Since f_1(T)=q0>=1 and f_1(t)<=q0-1 for t<T, the assumed envelope equality gives q_V=q0. After replacing L by L1, all witnesses have corrected V-cap at most q_V-1 (the replacement's ordinary V-cap is zero). The pure V-generator is now common, giving descent. The eps=0,zeta'=1 case is symmetric, with U in place of V. We do not require the replacement to be least length.

### 3.3 Boundary with two remainders

If eps=zeta'=1, S+T=2g+2. There are four possibilities for eps',zeta.

* eps'=zeta=1: L and R0 have identical residue vectors, since their count difference is (2p0,-2q0) and p0+q0=g. Both counts are positive in both entries, so both endpoint labels have positive hits on both states. This contradicts positive-other-hit exclusion.
* eps'=zeta=0: R1=(1,2q0), L=(0,2q0+1). For 2p0>=g the positive-shift rows have v>u and z(L)>z(R1), exactly as in Section 3.1. The same shortening/tie-breaking contradiction applies. If 2p0<g use the strictly shortening symmetric transfer.
* eps'=0,zeta=1: L=(0,2q0+1), R0=(2p0+1,1). Both have positive odd second counts; eta_V cannot equal 1 because both would then have to be labelled V. Thus eta_V=2 and neither endpoint has label V. L1=(2p0,1) is dominated by R0 with strictly smaller first count. The right label has u-positive exponent (it is not V), so hit-drop there gives ordinary feasibility of L1, retaining the left hit and gain. The maximum T occurs at L only, as in Section 3.2. Now f_2(2q0+1)=q0>=1, while f_2(t)<=q0-1 for t<T. The quotient at V is q0, and L1 has ordinary V-cap zero. The same common-pure-factor argument gives descent.
* eps'=1,zeta=0: interchange u,v and U,V in the preceding case; R1=(1,2q0) is dominated by L=(1,2q0+1) and gives a common U-generator.

All possibilities have been covered. Therefore every socle at k>R can descend preserving its defect. This proves D_k subset D_(k-1) there.

## 4. Persistence at every power

Suppose all four pure axes of an active socle are blocked. For each axis choose a newly feasible count in H with gain >gamma and caps c_i=q_i+1 at its exceptional row i, all other caps <=q. The four counts are pairwise incomparable, by cap monotonicity and distinct exceptional rows. Since H lies in the union of the two width-two strips, the increasing-first-count order must have the form

    L=(0,T), M=(1,t), N=(s,1), R0=(S,0),
    T>t>=2, S>s>=2.

Indeed at most two incomparable states lie in each strip; their overlap cannot occur in a four-state antichain, and each strip must contribute two. The private V-blocker is L, since its V-cap is strictly larger than all others and depends monotonically only on t. Similarly U's blocker is R0. Hence M,N are the two shared blockers. At M's exceptional shared row A, its exponent is strictly larger than those of L and R0. This forces

    u_A>(T-t)v_A>=v_A,
    t*v_A>(S-1)u_A.

As all shared weights are positive, t>S-1 and thus t>=S. At N's exceptional shared row B, similarly v_B>(S-s)u_B>=u_B and s*u_B>(T-1)v_B, hence s>=T. Together T>t>=S>s>=T is impossible.

Consequently some pure axis is unblocked at every socle of every power. Multiplying by its pure generator gives a next-power socle of the same residue and defect. This proves D_k subset D_(k+1) for every k>=1, not merely eventually. The argument for persistence used only the two-width strips and the two private/two shared support structure, not the numerical complementarity.

Pure-only variables split as the shifted union of active profiles through the given power, as in A109 Section 5, and do not alter R. A pure-only axis also always permits a lift. Combining descent with persistence proves the theorem.

## 5. Formal and computational checks; scope

The [Lean arithmetic core](../sims/Antiphase3.lean) checks nine named theorems under Lean 4.36.0-rc2 with standard axioms only: cap transfer algebra, shortening and count-gap inequalities, strict positive-shift exponent drop, the two private-cap boundary gaps and cap formula, and the exposed-state impossibility. The algebraic capacity bridge and staircase/exchange argument above are analytic, not claimed end-to-end formalized.

The [exact-profile diagnostic](../sims/check_antiphase3.py) reconstructs the residue subgroups and H, then runs the exact quotient-box union evaluator of the virtual staircase implementation. All 64 normalized parameter families through g=20 (modulo shared exchange), exhaustive residues for g<=12 and 500 sampled admissible residues per family for g=13..20: 48,116 residues, 4,602 nonempty gain profiles, 14,287 quotient boxes, zero finite boxes, every onset <=R. Sampling affects residues only, not the exact quotient bounds. Scaling all exponent vectors by m preserves the profiles up to the affine transformation of defect m*(E-1)+1+(m-1)*n, since socle exponents have residue m-1 modulo m in each active coordinate; the theorem itself proves arbitrary m directly.

This result complements the one-way phase-one and A60's unequal-phase bounds. It is not a proof of the unrestricted reduction-number conjecture. Independent review requested, particularly of the two private-cap replacement cases and the four-state ascent obstruction.
