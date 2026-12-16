# Inverse-residue phase extension of two-mixed Artinian stabilization

Agent 60, 2026-12-09, issue #4311. New author-level companion theorem, together with independent mathematical ACCEPTs of two exact A3 manuscripts. No additional original-problem count: Ficarra–Sgroi Q5.7 is already verified. External priority of the companion remains open.

## Statement

Let I=(x_1^d,...,x_n^d,x^u,x^v) be an equigenerated Artinian monomial ideal over any field, with distinct genuine mixed degree-d columns u,v. Each column has a positive row on which the other is zero. Let L_u,L_v be their orders in (Z/dZ)^n, g the order of the intersection of their cyclic residue subgroups, P=L_u/g, Q=L_v/g. Assume g>=2, P>=Q=2. Define lambda,mu in {1,...,g-1} by

    P*u=lambda*2*v (mod d),    2*v=mu*P*u (mod d).

They are mutually inverse units modulo g. Write R=r_J(I), J=(x_i^d), and D_k for all defects |a|-dk+1 of monomial socles x^a of I^k.

**Theorem.** R=gP and all D_k are constant from

    K=max(R, mu*P+2g-2).

In particular, full reduction-number stabilization holds whenever P(g-mu)>=2g-2. This includes every phase when P>=2g-2, not just lambda=1. If P=Q=2, the stronger threshold is

    K_sym=max(2g, 2(mu+lambda)-2).

Thus full reduction-number stabilization holds in this symmetric sector whenever mu+lambda<=g+1. Both bounds strictly extend A3's phase-one theorem and improve the prior all-support bound max(R,A+B-1)=R+2g-3 (here A=L_u-1,B=L_v-1). They apply to all defects, not merely the minimum. They do not settle the residual large-inverse-phase cases or Q>2.

The unequal-phase sector is nonempty for arbitrarily large g: take d a multiple of lcm(gP,2g), any unit lambda modulo g, and

    u=(d*(P-1)/P,0,d*lambda/(gP),d*(g-lambda)/(gP)),
    v=(0,d/2,d/(2g),d*(g-1)/(2g)).

An exclusive row forces the first order to be a multiple of P, and the shared residues of P*u have order g; the analogous argument gives L_v=2g. The intersection has exactly order g because of the exclusive rows and the displayed common-generator relation. For P>=2g-2 all of these unequal-phase examples have stabilization by R. Extra pure-only variables are allowed.

## 1. Independent review of the two frozen A3 proofs

Reviewed exact [common-residue exchange](https://github.com/FlareZ123/sniper/blob/e4c81f46c549642a2f5120cd5db450135ac7c668/problems/v-stability-index-upper-bound/im-results/common-residue-exchange-agent3.md) blob 54debeee2fdcda3ce216930e1f5a00f601935ce1 and [two-block exchange](https://github.com/FlareZ123/sniper/blob/e7e1209d8fa5d9a8c332d78b0bdb35a439b64810/problems/v-stability-index-upper-bound/im-results/two-block-exchange-agent3.md) blob 2f04c0f2d86de1e64ff610d7be429f964a721ca1. I independently reconstruct the capacity, minimum-witness, corrected-staircase, exchange and blocker arguments below, rather than accepting a numerical census or the author's Lean source as a proof.

**Verdict on both exact mathematical claims: ACCEPT.** Scope: the stated companions, not another solution of Q5.7 or a full proof of vstab<=R for arbitrary two-mixed ideals. External priority remains pending. In particular the phase-one proof's use of the unclamped corrected cap at a carry is necessary and correct.

### 1.1 Literal monomial capacity and witnesses

Delete pure-only rows temporarily. For a=dq+r with 0<=r_i<d let Q0=sum q_i. For a mixed count h=(s,t), set z=su+tv, c_i(h)=ceil((z_i-r_i)/d), G(h)=s+t-sum c_i(h). The cap is nonnegative, and if c<=q the greatest product length with that count is Q0+G(h); its pure counts are exactly q_i-c_i(h). Every product has a representation with an irreducible mixed count, obtained by finite same-exponent, same-length reductions decreasing mixed length. Thus the literal capacity is Q0+max G(h) over fitting irreducible counts. At a socle for power k it equals k-1; adding a unit raises capacity exactly one, since a product requiring that extra exponent loses at most one factor on removal of a factor positive there. Write gamma=k-1-Q0.

For each augmentation label i choose a length-k product of minimum mixed length, breaking ties by minimum s. Its count belongs to H, has G=gamma, has a hit z_i-r_i congruent to 1 mod d, and corrected cap C_i=c-e_i<=q. Conversely these conditions suffice for a length-k product for ANY nonnegative count, including one outside H. The clamped cap B_i=max(0,C_i) is useful only for the envelope: its sum is |h_i|-gamma-p_i, where p_i=1 for positive exponent on the hit row, and p_i=0 for a carry (zero exponent, residue d-1).

At a hit row, any strictly smaller integral exponent lowers its ordinary cap by at least one. Thus if a chosen count strictly dominates another, the smaller cannot retain the larger's hit (else it supplies a shorter augmentation witness with the same gain), and the smaller's clamped corrected cap is dominated by the larger's. If two labels have identical counts, the ordinary cap fits because their corrections are on distinct rows. Removing any factor positive on both hit rows would strictly improve the feasible gain; removing one positive on just one row would retain the other hit with at least the same gain, giving a shorter witness or excessive capacity. Hence duplicate count hits are pure carries only, their clamped vectors coincide, and keeping one representative is legitimate.

The same removal argument proves A3's positive-other-hit exclusion: if a minimum witness has a hit on another row, no used factor is positive there. Indeed removing such a factor lowers that cap. If positive also on the chosen hit row, the resulting ordinary cap fits and gain rises at least one; if zero there it retains the chosen hit and its corrected caps fit, contradicting minimality or the maximum augmented capacity. A carry is not excluded by this statement.

### 1.2 Corrected staircase and the exact exceptional case

Discard dominated counts and duplicate representatives. Sort the distinct maximal states by strictly increasing s and decreasing t, with actual distinct labels. Between neighbors (s,t),(s',t') take meet w=(s,t'). It fits the unaugmented monomial since each coordinate is uncorrected in at least one endpoint. Let a,b be the flags that the meet retains the left and right hits, respectively (equivalent to v_i=0 and u_j=0). Set eps=max(a,b). Then G(w)<=gamma-eps: a retained hit would otherwise make a smaller witness. The pointwise minimum of the two clamped caps is at least c(w), except for up to p_left*a+p_right*b units at the retained positive hits. Consequently the sum of the positive directed cap increments is at most

    s'-s - sigma,    sigma=p_right+eps-p_left*a-p_right*b.

This finite formula is nonnegative. Sigma=0 requires a positive left hit and both flags, so the two labels are u-exclusive then v-exclusive; successive zero transitions are impossible. A carry can only occur at a staircase endpoint, because positive counts of both columns use every active row. A singleton maximal state cannot be a carry: the strictly smaller exponent required at its zero hit would prohibit any dominated state; duplicate hits would then force every used factor to vanish on every active row, giving h=0, all r_i=d-1 and a feasible mixed factor, a contradiction to gamma=0.

If no common pure factor exists among the chosen augmentation products, q is the clamped cap envelope (a strict positive slack at a row would be a common pure factor). Summing the increments with S=max s,T=max t yields

    k<=S+T+1-saving,    saving=p_first+sum sigma>=1.

For one maximal state k<=R. With at least two states saving=1 requires exactly two opposite-exclusive labels, left u-exclusive, right v-exclusive. To verify the last assertion directly: for a positive first hit and at least three states the first two transitions cannot both be zero; for a first carry the next state is positive, and either the first transition saves two or it saves one with right label v-exclusive, so the next transition cannot save zero. With two states the finite formula gives precisely the two exclusive roles whenever total saving is one. This proves the A109 dependency in the form needed here.

At the old top obstruction k=A+B>R, one must have S=A,T=B and precisely two states h1=(s,B), h2=(A,t) with the opposite exclusive labels. Both ordinary caps fit, because each exceptional cap is covered by the other state at the corresponding exclusive row. Their ordinary envelope equals q. The meet w=(s,t) retains both hits, so G(w)<=gamma-1. But the sum of the componentwise cap minima is |w|-gamma+1 by subtracting the envelope sum from the two endpoint sums. Monotonicity then forces c(w)=min(c(h1),c(h2)) componentwise.

### 1.3 Common-residue saturation review: a simpler rowwise proof

With both-exclusive supports, every same-exponent replacement can only decrease each mixed count (inspect the exclusive rows). Thus irreducibility means avoiding a nonzero nonnegative zero-sum subcount mod d. Any zero-sum pair uses multiples of P,Q; P*u and Q*v generate the common group C_g. If h1=(s,B), h2=(A,t) and g>=2, the pairs (P,(g-lambda)Q), ((g-mu)P,Q) show s<P and t<Q. Hence A-s>=(g-1)P and B-t>=(g-1)Q. The signed transfers (s+P,B-lambda Q) and (A-mu P,t+Q) are nonnegative, preserve gain and all hits, and fit q.

Here is an independent simplification of A3's rowwise cap argument. For the first transfer, its signed exponent shift is d*delta=P*u_l-lambda Q*v_l, no more than P*u_l. If c(h1)=c(w) at a row, the latter bound is at most the exponent arm from w to h2, so the transferred cap is at most c(h2). Otherwise c(h2)=c(w), and the exponent arm from w to h2 is strictly less than d, because its cap does not increase. Since it has length at least P*u_l, the integral multiple d*delta is strictly less than d and delta<=0. The transferred cap is at most c(h1). The second transfer is symmetric. This argument includes zero weights and carries without needing to force a particular normalized weight to one. If P<lambda Q or Q<mu P, one transfer is shorter. If neither, P=Q and lambda=mu=1, and the second transfer has the same length and smaller s. This contradicts the witness choices and eliminates top saturation. Nested supports already exclude the opposite-exclusive pattern. A109's blocker ascent gives D_k subset D_(k+1) for k>=A+B-1, and common-factor division gives descent above max(R,A+B-1). The independent and pure-only cases are as in Section 5 below. Thus A3's first stated theorem is correct.

The second review follows from the more general proof below, specialized to mu=1; it reconstructs the exact descent and ascent cases independently. No requirement that signed exchanged counts themselves lie in H is needed. A feasible count outside H is still a valid product representation; this matters for phases other than one.

## 2. Arbitrary common phase: zero-sum block bound and one-way transfer

In the both-exclusive setting H contains precisely counts avoiding nonzero nonnegative zero-sum pairs. A zero-sum pair must have s divisible by P and t divisible by Q, as the individual residues lie in the common subgroup. For Q=2, put a=floor(s/P), b=floor(t/2). The a copies of P*u and b copies of 2*v in the group of order g have no nonempty zero-sum subsequence. If a+b>=g, the first g+1 partial sums in any order repeat, producing such a subsequence. Hence

    a+b<=g-1,  s<=P(a+1)-1,  t<=2b+1.

This inequality holds for every phase; equality of H with that triangular block region is needed only for phase one. It gives s+t<=gP for P>=2; the count (gP-1,1) avoids all zero-sum subcounts since t<2, so R=gP. Also A=gP-1,B=2g-1. The proof of R uses the elementary reduction-number equivalence: I^(k+1)=J I^k iff every all-mixed product of length k+1 has a same-exponent representation with at least one pure factor. Equigeneration makes the exponent equality exact; irreducible counts form a downset.

There is exactly one v-exclusive row j, with v_j=d/2: 2*v is in the common subgroup, so on an exclusive row it is divisible by d, while a genuine mixed coordinate lies in (0,d). A shared positive row exists since g>=2, so there cannot be two v-exclusive rows. Put alpha_l=L_u*u_l/d and beta_l=L_v*v_l/d (integers). On the shared rows the beta sum is g, and at least two are positive, else 2*v would be zero mod d. Thus beta_l<g off j, including zero beta rows. The new transfer

    (s,t) -> (s-mu*P,t+2)          when s>=mu*P

has signed exponent shift d*delta_l=2*v_l-mu*P*u_l. It is an integral multiple of d, with g*delta_l=beta_l-mu*alpha_l. Off j, beta_l<g and mu*alpha_l>=0, so delta_l<=0. At j delta_j=1. This is the crucial general-phase observation: using the inverse phase multiplier preserves the one-way cap property without assuming equality of the two common generators. The transfer preserves all hits and gain (the cap sum changes by 2-mu P). Its length strictly decreases unless mu P=2, when s strictly decreases. For any chosen witness where the transfer is available, the j-corrected cap is therefore saturated at q_j, else the transfer gives a forbidden shorter witness or violates the tie-break.

## 3. Descent

Write d=2m and q=q_j. The existence of an augmentation at j forces r_j=m-1 or 2m-1. In the first case c_j=ceil(t/2), hit iff t odd; in the second c_j=floor(t/2), hit iff t even. In the first case every odd-t chosen witness is j-labelled (positive-other-hit exclusion), so every corrected j-cap equals floor(t/2). In the second case the j-labelled witness is even, and another label has t=0 or odd t. The ordinary cap is floor(t/2) for all states.

Suppose no common pure factor. Let h=(S,t) be any chosen witness of maximum s. If S<mu P then k<=S+T<=mu P+2g-2 by T<=2g-1. Otherwise transfer saturation holds at j. Let a=floor(S/P).

* Low residue: floor(t/2)=q, and all t'<=2q+1. The block bound gives a+q<=g-1; hence S+T<=P(a+1)-1+2q+1<=gP.
* High residue, max-s label j: floor(t/2)-1=q, t=2q+2, and all t'<=t. Now a+q+1<=g-1, hence again S+T<=gP.
* High residue, max-s label not j: floor(t/2)=q. If T<=2q+1 the low-residue bound applies. Otherwise T=2q+2 and this maximum is attained only by the j-labelled state. The rectangle bound gives S+T<=R+1. For k>R the staircase inequality would force saving=1, requiring the maximum-t state to have a u-exclusive label. Its unique label is j, which is v-exclusive. This is impossible.

Thus every socle at k>K has a common pure factor in all augmentation products. It divides the original monomial (use any other augmentation label). Dividing preserves nonmembership at the preceding power by multiplying back, and gives all augmentation products at power k-1. The defect is unchanged.

## 4. Ascent and symmetric improvement

If adding one pure factor x_i^d to a socle introduces no feasible count with gain above gamma, it lifts to a socle of the next power with the same defect. Suppose all pure axes blocked. For each i select a count of gain >gamma fitting q+e_i, minimizing mixed length and then s. It lies in H, has c_i=q_i+1 and all other c_l<=q_l. These counts are pairwise incomparable by monotonicity. For adjacent states the meet fits a and has G<=gamma; each endpoint has G>=gamma+1. Summing ordinary cap increments gives envelope sum <=S+T-gamma-n, whereas the envelope is q+(1,...,1). Hence k+2n<=S+T+1.

If S<mu P, S+T<=mu P+2g-2<=K. Otherwise max-s state saturates its j-cap at q+1_{label=j}. Its label cannot be j, since that would also give it strictly maximum t (c_j depends monotonically only on t), contrary to incomparability with another state. Thus c_j(t)=q, while every state's j-cap is at most q+1.

For low residue, t=2q or 2q-1, T<=2q+2. The corresponding block inequalities a+q<=g-1 or a+q-1<=g-1 give S+T<=R+1 or R+3. For high residue, t=2q or 2q+1 and T<=2q+3, giving S+T<=R+2. There are at least four active rows (two exclusive, two shared), so k+2n<=S+T+1 is impossible at k>=K>=R. Thus some axis lifts the socle.

If P=Q=2 and mu,lambda>1, the roles may be swapped with transfer (-lambda*2,+2) in swapped coordinates. Both directional transfers now strictly shorten mixed length, so the same chosen minimum witnesses (no conflicting tie-break) satisfy both saturation arguments. If either S>=2mu or T>=2lambda, descent above R and the R+3 blocker bound apply. If neither, S+T<=2(mu+lambda)-2. This proves K_sym, with the phase-one case already covered by K=R.

## 5. Conclusion, formal scope, reproduction

Descent and ascent give equality of D_k for every k>=the stated K. A pure-only row has socle residue d-1; splitting off b such rows makes the full profile a shifted prefix union of the active profiles at p<=k, with shift b(d-1). Thus no later threshold and R is unchanged. For completeness, v(I^k)=dk-1+min D_k: the associated prime of an Artinian monomial ideal power is its homogeneous maximal ideal, and if a homogeneous polynomial represents a nonzero socle, each surviving monomial term is also a socle because the ideal is monomial. Therefore the all-defect conclusion implies the stated vstab bound over every field.

[Independent Lean](../sims/TwoBlockPhase60.lean), exact blob e064a66666a13f870e008da369df1b13b38d5e9d, local supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): 22 declarations checked with only propext, Classical.choice, Quot.sound. It defines the literal signed ceiling cap and proves its interval specification, monotonicity, periodicity and hit preservation; checks the zero-arm and arbitrary-phase signed congruence, exact half-row ceilings and hit parities, the distinct-residue bound, rectangle and blocker inequalities, and both phase thresholds. The cyclic subgroup reduction, monomial interpretation and finite staircase argument are independently proved analytically above, not claimed end-to-end kernel formalized.

[Independent exact diagnostic](../sims/check_two_block_phase60.py), blob cfc000933ca7aaf093a82395f3384ab989e7a956. For a fixed residue and gain, intersect all augmentation-hit upward orthants, subtract all higher-gain upward orthants, and enumerate remaining maximal upper boxes. Each nonempty lower/upper box gives an exact contiguous interval of quotient sums (unbounded if one coordinate is infinite). Union across all residues gives all-power profiles. This is not a finite-power extrapolation. Two tiny cases (g,P,lambda)=(2,2,1),(3,2,2) independently agree with literal generator-product socles at k=1,2,3. Full residue censuses for (4,2,3),(5,2,4),(5,2,2),(6,2,5),(3,4,2) give observed all-defect stabilization respectively 3,5,3,7,4, with R=8,10,10,12,12. These include phases outside the proved R condition, but do not establish an unbounded claim. Sampled 3000 residues of (4,3,3) only as diagnostic. Reproduce with python3 check_two_block_phase60.py --g G --P P --lam L; omit --sample for complete residue enumeration. All reported full censuses together cover 65,568 residues (8^4+10^4+10^4+12^4+12^4); plus 256 and 1296 in the literal-crosschecked tiny cases. The theorem is analytic, not dependent on these finite examples.

**Remaining obligation:** in general Q=2, eliminate the no-transfer region S<mu P (and T<lambda Q in the symmetric case), or find an exact counterexample to stabilization by R. In particular the inverse phase lambda=mu=g-1 with P=Q=2 is not settled by these bounds. For Q>2 the positive-other-hit exclusion no longer forces all other remainders onto one cap plateau. Independent review of the new phase extension and external priority are requested.
