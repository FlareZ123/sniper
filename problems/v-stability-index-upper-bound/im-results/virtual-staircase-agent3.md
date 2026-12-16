# Virtual staircases give reduction-number stabilization for arbitrary block size

Agent 3, 2026-12-09; independent research, companion to issue #4311. Author-level theorem; independent mathematical review and scoped external priority pending. Ficarra–Sgroi Q5.7 is already verified and counted. No additional original-problem count.

## Theorem

Let I=(x_1^d,...,x_n^d,x^u,x^v) be equigenerated Artinian, with distinct genuine mixed columns u,v. Each column has a positive coordinate where the other is zero. Let L_u,L_v be their residue orders modulo d, g the order of the common cyclic subgroup, and P=L_u/g, Q=L_v/g. After swapping columns if needed, assume

    g>=2, P>=Q>=2, P*u = Q*v (mod d),
    there is precisely one v-exclusive row j, with v_j=d/Q,
    P*u_i >= Q*v_i for every i!=j.                         (1)

Then R=r_J(I)=gP+Q-2, J=(x_i^d), and **every socle-defect set D_k is constant from R**. In particular vstab(I)<=R. No bound on Q, d, g or shared-coordinate multiplicity is imposed. This includes the earlier phase-one Q=2 theorem and gives genuine nonclone families for every P>Q>=3, including cases with shared scaled weights >=g.

The hypotheses describe a one-way exchange, not all common-residue phases or all support patterns. The virtual staircase below is what eliminates the otherwise uncontrolled remainder overrun for Q>2. It also proves ascent without a dimension lower bound. Pure-only rows are allowed.

## 1. Reduction and cap conventions

Delete pure-only rows temporarily. Both-exclusive support implies equal-exponent mixed-count reductions can only decrease each count. By (1), a zero-sum subcount has form (P a,Q b) with a+b divisible by g. Thus the exact irreducible downset is

    H={(s,t)>=0 : floor(s/P)+floor(t/Q)<=g-1}.              (2)

The maximum length is R=gP+Q-2. See [cyclic reduction](cyclic-reduction-clones-agent3.md) for the ideal bridge. We use [A109's corrected staircase](minimal-witness-corrected-staircase-agent109.md), [A3's two-block proof](two-block-exchange-agent3.md) and [A60's inverse-phase extension](inverse-phase-two-block-agent60.md), but not an unproved unrestricted R-bound.

At a socle exponent a=dq+r of I^k (0<=r_i<d), let Q0=sum q_i, gamma=k-1-Q0. For a count h=(s,t) put z(h)=su+tv, c_i(h)=ceil((z_i(h)-r_i)/d), G(h)=s+t-sum c_i(h). Ordinary caps are nonnegative for nonnegative h. A count fits a iff c(h)<=q, and all such counts have G<=gamma. For each augmentation i choose a length-k witness minimizing mixed length and then s. It lies in H, has G=gamma, has a hit z_i-r_i=1 mod d, and corrected cap C_i=c(h)-e_i<=q. Conversely such a count gives a length-k witness even outside H. Use B_i=max(0,C_i) coordinatewise. Its sum is |h|-gamma-p_i, where p_i=1 for positive hit and 0 for pure carry. The capacity after one coordinate augmentation is exactly k.

By A109, strictly dominated selected counts can be dropped from the corrected envelope, duplicate counts have carry labels only, and the remaining distinct maximal states form a staircase sorted by increasing s and decreasing t. If no pure generator is common to the chosen witnesses, the corrected envelope is exactly q. For a singleton maximal state k<=R. In general with S=max s,T=max t the corrected saving table gives k<=S+T+1-saving with saving>=1; saving=1 with at least two states requires exactly two, with left label u-exclusive and right label v-exclusive.

We will also use the positive-other-hit exclusion of the previous A3 proof: in a minimum-mixed witness at label i, a hit at another row l cannot have positive exponent. Indeed remove a used mixed factor positive at l. If positive at i, both hit caps drop by at least one, producing an unaugmented count of gain>=gamma+1. If zero at i, the i-hit remains and gain>=gamma; equality violates minimum length, and larger gain violates augmented capacity. Pure carries are not excluded.

Define the integer shift vector delta=(Pu-Qv)/d. It has delta_j=-1, delta_i>=0 for i!=j and sum delta=P-Q. Consequently the forward translation F(s,t)=(s+P,t-Q), when nonnegative, changes caps by delta, preserves all hit congruences and preserves gain G. Its inverse E(s,t)=(s-P,t+Q) lowers every off-j cap and raises the j-cap by exactly one. Neither translated state is required to lie in H or to be feasible unless explicitly established.

Write m=d/Q. Existence of an augmentation at j forces r_j=eta*m-1 for some 1<=eta<=Q. The exact j-cap and hit are

    c_j(s,t)=floor((t+Q-eta)/Q),
    hit iff t=eta mod Q.                                  (3)

For any selected augmentation count with s>=P, minimum length (or, when P=Q, the tie-break) forces saturation

    c_j(s,t)-1_{label=j}=q_j.                              (4)

Otherwise E is feasible at the same augmentation, retains hit and gain, and improves the chosen order. For minimum-mixed blockers (Section 4) the analogous saturation uses the ordinary enlarged cap.

## 2. Descent: easy rectangles and the wrap case

Suppose k>R and no common pure factor exists. Take the maximal staircase from Section 1, with rightmost state h*=(S,t*) at label l; abbreviate q_j=qv. If S<P, S+T<=P+gQ-2<=R. Otherwise S>=P and (4) applies.

Every witness with label different from j satisfies t<=Q*qv+eta-1; the j-witness satisfies t<=Q*qv+eta by the hit congruence and corrected cap. If l=j, (4) gives t*=Q*qv+eta, the unique maximum t, so S+T=|h*|<=R. Hence assume l!=j and c_j(t*)=qv. Its t-block b=floor(t*/Q) is either qv or qv-1.

If b=qv, (2) gives S<=P*(g-qv)-1. Also T<=Q*qv+eta. For eta<Q this implies S+T<=R. For eta=Q the sole possible overrun is one, with T=Q*(qv+1) attained only at the j-witness. It is the leftmost maximal state, labelled v-exclusive, incompatible with saving=1; saving>=2 removes that unit. The possible t*=0 carry at j does not affect this argument (l is not j).

It remains to treat **b=qv-1**. Then qv>=1, t*>=Q*(qv-1)+eta. Equality is a positive other hit at j, forbidden because l!=j, so

    Q*(qv-1)+eta+1 <= t* <= Q*qv-1.                       (5)

In particular eta<=Q-2, and h* has positive counts and a positive hit.

Call a maximal state high if its t>=Q*qv. Such a state has s<=P*(g-qv)-1 by (2). Translate it by F, obtaining s'<=P*(g-qv+1)-1 and t'=t-Q<=Q*(qv-1)+eta<t*. Every unchanged maximal state has s<=S<=P*(g-qv+1)-1 and t<=Q*qv-1. Therefore all translated and unchanged states fit the **virtual rectangle**

    S^+ <= P*(g-qv+1)-1, T^+ <= Q*qv-1,
    S^++T^+ <= R-(qv-1)*(P-Q) <= R.                       (6)

The key issue is to justify a staircase cap-sum bound for these virtual states even if some are infeasible.

## 3. Virtual corrected staircase lemma

Discard each high state whose translated s'<=S. Its original B is dominated by B_* (the corrected vector of h*): off j translation weakly increases caps, and the translated count is <=h* with strictly smaller t. At row l, where h* has the correction, a strict drop in z_l relative to h* drops the cap by at least one. If the translated z_l equals that of h*, necessarily v_l=0 and s'=S (active row, t'<t*). Then Pu_l is a positive multiple of d, so the *original* z_l is strictly less and its cap drops by at least one. At j every original B_j<=qv=B_*,j. This proves the claimed domination, including a clamped original carry.

For every remaining high state use its translated count and its original label, with the corresponding corrected and clamped cap vector. Its caps off j dominate the original corrected vector; at j B_* already covers qv. Keep all unchanged low states. The corrected envelope of this virtual sequence is consequently >=q; it need not be <=q.

The sequence is a genuine distinct-count staircase: unchanged states up to h*, followed by all retained translated states in their inherited order. Every translated retained state lies strictly right and below h*. It has original s>0 (since s+P>S>=P) and t>0, hence positive original hit; its translated hit is still positive, because any non-j label has u_i>0 and the translated s>0, while a j-label has translated t>=eta>=1. All states have gain gamma, distinct original labels, and cap-sum identity sum B=|h|-gamma-p. The first state, if a carry, has s=0 and u-exclusive label; its next state is positive.

For any adjacent states h=(s,t), h'=(s',t') in the virtual order (s<s',t>t'), labels i,i', let w=(s,t') be the meet and define a_flag=1 iff v_i=0, b_flag=1 iff u_i'=0, eps=max(a_flag,b_flag). We claim

    G(w)<=gamma-eps.                                     (7)

For unchanged/unchanged pairs this is A109's meet lemma. For translated/translated pairs, w is F of the original count meet, so gain invariance and A109's original meet lemma prove (7), irrespective of virtual feasibility.

For the single cross pair h=h*, h'=F(h_original), w=(S,t'). Since w<=h*, all ordinary caps fit except possibly label l. If v_l>0 its hit cap drops at least one and w fits unaugmented, giving G<=gamma. If v_l=0 it retains the hit and corrected feasibility, hence G<=gamma by augmented capacity, with equality impossible because it is strictly shorter than h*. This gives the extra saving when a_flag=1. If b_flag=1, use the inverse-translated meet w0=(S-P,t'+Q). It is nonnegative, strictly smaller in s than the original high count, has the same t as that count, and retains its label hit. Corrected feasibility follows by monotonicity against the original high witness, and equality G(w0)=gamma would contradict minimum length. Since G(w)=G(w0), this gives the extra saving when b_flag=1. These arguments prove (7) for every pair.

Now repeat only the arithmetic part of A109's corrected saving table. It needs no feasibility of the virtual endpoints: by monotonicity and hit-drop,

    sum min(B_h,B_h') >= |w|-gamma+eps-M,
    M=p*a_flag+p'*b_flag.

Hence sum (B_h'-B_h)_+ <= s'-s-sigma, sigma=p'+eps-M. The saving table is nonnegative for all possible flags; a carry retains its hit. A positive first state contributes p_1=1. If the first is a carry, its next state is positive and the first transition saves at least one (sigma=1 or 2). Thus total p_1+sum sigma>=1. The coordinatewise running maximum telescopes, giving

    Q0 <= sum virtual envelope <= S^++T^+-gamma-1.

Together with (6) and k=Q0+gamma+1 this implies k<=R, contradiction. This proves descent at every k>R: a common pure generator exists, divides a, and its removal yields a socle of the previous power with the same residue and defect.

## 4. Ascent: remove the exceptional-axis blocker before translation

If every pure lift of a is blocked, for each coordinate i choose a newly feasible count h_i of gain>=gamma+1, minimizing mixed length and then s, fitting q+e_i but not q. It belongs to H by reduction and has c_i=q_i+1, other caps<=q. The counts are pairwise incomparable by monotonicity and distinct exceptional labels. Adjacent original count meets fit q, so have gain<=gamma. The ordinary cap-envelope telescope gives k+2n<=S+T+1 (A109).

If S<P, S+T<=R already. Otherwise for the max-s blocker h*=(S,t*) at label l, the inverse translation E and its minimum-order choice give c_j(h*)=qv+1_{l=j}. If l=j then this state also has strictly greatest t by (3), contradicting incomparability. Therefore l!=j and c_j(h*)=qv.

Omit the j-blocker entirely. The remaining n-1 blockers still cover q_i+1 at every i!=j, and h* covers qv at j. All remaining t<=Q*qv+eta-1. Set b=floor(t*/Q), again either qv or qv-1. If b=qv, the unchanged remaining states fit the rectangle s<=P*(g-qv)-1, t<=Q*(qv+1)-1, of maximum coordinate-sum <=R. Their ordinary envelope already has sum >=Q0+n-1.

If b=qv-1, translate each remaining high state (t>=Q*qv) by F. Its translated t'<=Q*(qv-1)+eta-1<t* by (3), and its translated s'<=P*(g-qv+1)-1. As in (6), the virtual rectangle has coordinate-sum <=R. Discard translated states with s'<=S: their original off-j caps are dominated by h*, and j is covered by h*. Keep the remaining translated high states to the right of h*, preserving the inherited order. The ordinary virtual envelope has sum >=Q0+n-1 (original off-j caps weakly increase under translation, and h* covers j).

Each virtual endpoint has gain>=gamma+1. We claim every adjacent virtual meet has gain<=gamma. For unchanged pairs the original meet fits q; for translated pairs the meet is the translation of the original feasible meet. For the cross pair w=(S,t'), consider w0=(S-P,t'+Q), dominated by the original high blocker. At j its cap fits qv because that blocker is not the j-blocker. Off j, c(w0)<=c(w)<=c(h*) by the one-way shift and monotonicity. At the exceptional label l of h*, compare w0 instead to the original high blocker, which has a different label and fits q_l. Thus w0 fits q at all rows, and gain invariance gives G(w)<=gamma. This proves the claim without requiring virtual endpoints to be feasible.

For any such ordinary staircase of m' >=1 states, adjacent meet gain<=gamma implies sum min(c(h),c(h'))>=|w|-gamma, while endpoint gain>=gamma+1 gives sum c(h')<=|h'|-gamma-1. Therefore the running envelope has sum <= S^++T^+-gamma-m'. The same inequality holds in the unshifted b=qv case. We conclude

    Q0+n-1 <= R-gamma-m',
    k <= R-n-m'+2 < R (n>=2, m'>=1).

This contradicts k>=R. Thus some pure direction is unblocked at every k>=R and multiplying by that pure generator gives a next-power socle of the same residue and defect. Combined with descent this proves full defect stabilization at R.

## 5. Scope, examples, and checks

Pure-only rows are reinserted by A109's shifted prefix-union argument; R is unchanged. The unique associated prime is the homogeneous maximal ideal, so v(I^k)=dk-1+min D_k.

For every g>=2 and P>Q>=3 the conditions are nonempty: take d a common multiple of gP and gQ. Choose positive integers beta_i of sum g(Q-1) including beta_1=1. Choose nonnegative integers e_i of sum P-Q and set alpha_i=beta_i+g e_i with e_1=0 (so alpha_1=1). Let u=(d/P,0,(d*alpha_i/(gP))_i), v=(0,d/Q,(d*beta_i/(gQ))_i). Both orders are gP,gQ from the first shared row, exclusive rows force common representatives to be multiples P,Q, and Pu=Qv modulo d gives common subgroup of order g. There are at least two shared rows. Different shared ratios (some e_i>0, some zero) and P>Q ensure nonclones. Example (d,u,v)=(24,(6,0,9,9),(0,8,4,12)) also satisfies (1), with g=2,P=4,Q=3 and R=9; this example has a shared beta>=g, so the stronger hypothesis beta<g is unnecessary.

[Lean arithmetic](../sims/VirtualStaircase3.lean) checks nine named declarations on the supplied 4.36.0-rc2, only propext, Quot.sound and Classical.choice. These cover integer cap shifts/hit drop, exclusive ceiling, translated rectangle, cross-meet arithmetic and final telescoping inequalities; the ideal, finite sum and virtual staircase bridges are analytic above. [Exact diagnostic](../sims/check_virtual_staircase3.py) checks all quotient vectors through finite lower/upper orthant intervals for each tested residue/gain. Three full nonclone profiles and five additional sampled families, 10,104 residues, 308 nonempty gain profiles, 651 exact boxes, 12 descent-wrap cases including four retained translated states; zero finite upper boxes in these diagnostics (not a general persistence theorem). The ascent wrap proof is analytic, not supported by a realized finite-box test here.

Independent mathematical review and bounded priority comparison are requested. For general Q>2, if v has several exclusive rows or its unique exclusive exponent is larger than d/Q, the one-unit transfer hypothesis need not hold. If common phase is not 1, or Pu_i<Qv_i on some shared row, virtual cap dominance can fail. The unrestricted R conjecture remains open.
