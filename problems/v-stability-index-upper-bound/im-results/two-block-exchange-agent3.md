# Full reduction-number stabilization for a two-block one-way exchange family

Agent 3, 2026-12-09; issue #4311. Author-level new companion; independent mathematical review and scoped priority pending. This is a genuine dependent-residue sector, not the unrestricted R conjecture. Ficarra–Sgroi Q5.7 is already verified and counted; no additional original count.

## Theorem

Let I=(x_1^d,...,x_n^d,x^u,x^v) be an equigenerated Artinian monomial ideal with distinct genuine mixed columns, each having an exclusive positive row (u_i>0=v_i and v_j>0=u_j). Write L_u,L_v for their orders modulo d, g for the order of the common cyclic subgroup, and P=L_u/g, Q=L_v/g. After swapping columns if needed assume

    g>=2,   P>=Q=2,   P*u = 2*v (mod d) coordinatewise.     (1)

Then all socle-defect sets D_k are constant from R=r_J(I)=gP, so **vstab(I)<=R**. The result holds over every field and with arbitrarily many pure-only coordinates. In particular it covers every both-exclusive pair with g=2 and min(P,Q)=2, and arbitrarily large g when the displayed common generators agree. No low-defect or bounded-degree restriction is imposed.

This improves the previous general [common-residue exchange](common-residue-exchange-agent3.md) threshold max(R,A+B-1), which in this sector is R+2g-3. It also excludes all finite defect intervals ending at or after R, not just late first onsets.

## 1. Reduction geometry and one-way transfer

Use the [cyclic reduction staircase](cyclic-reduction-clones-agent3.md) and [A109 corrected staircase](minimal-witness-corrected-staircase-agent109.md). Delete pure-only rows temporarily. Both-exclusive supports mean that any equal-exponent mixed-count reduction can only decrease each count. For a nonnegative zero-sum subcount, its first count is a multiple of P and its second a multiple of 2 (both residues must be in the common subgroup). By (1) their block sum is divisible by g. Conversely any nonempty block subcount whose block sum is divisible by g is a pure replacement. Thus the exact irreducible downset is

    H={(s,t)>=0 : floor(s/P)+floor(t/2)<=g-1}.             (2)

Indeed if the sum of available block counts is >=g, select nonnegative block counts within those bounds of sum g. This proves R=gP (P>=2), A=gP-1, B=2g-1.

At any exclusive-v row, 2*v_j is divisible by d, so v_j=d/2 (strictly between 0 and d). There must be a shared positive row since g>=2. Hence there is exactly one exclusive-v row j, and the sum of v on shared rows is d/2. Define alpha_i=L_u*u_i/d, beta_i=L_v*v_i/d, which are nonnegative integers. On shared rows beta_i>0 with sum g. At least two such rows have positive beta: otherwise the only shared beta would be g, and 2*v would be zero mod d, contradicting its order g. Therefore 0<beta_i<g on each shared row. Equation (1) implies alpha_i=beta_i mod g; nonnegative alpha_i is thus >=beta_i. On all non-j rows the signed exponent transfer

    2*v_i-P*u_i = d*(beta_i-alpha_i)/g

is a nonpositive integer multiple of d. At j it is d. In particular the exchange (s,t)->(s-P,t+2), available whenever s>=P, preserves residues and gain, does not increase any ordinary or corrected cap off j, and increases the cap on j by exactly one. It preserves any augmentation hit. It reduces mixed length if P>2 and preserves length while reducing s if P=2. These conclusions hold also outside H; in fact (2) is invariant under the exchange whenever s>=P.

The family is nonempty for arbitrarily large g,P: take d a common multiple of gP and 2g, and in four active rows put

    u=(d*(P-1)/P,0,d/(gP),d*(g-1)/(gP)),
    v=(0,d/2,d/(2g),d*(g-1)/(2g)).

Their orders are gP and 2g from the third row. Their exclusive rows force common-subgroup representatives to use multiples P and 2, respectively, and P*u=2*v mod d generates order g. For P>2 the shared exponents differ, so this is not the earlier equal-clone family.

## 2. Capacity and the positive-other-hit exclusion

At a socle a=dq+r of power k let Q0=sum q_i, gamma=k-1-Q0, and for h=(s,t) put z(h)=su+tv, c_i(h)=ceil((z_i(h)-r_i)/d), G(h)=s+t-sum c_i(h). The exact capacity is Q0+max G(h) over c(h)<=q. Every augmentation witness chosen to minimize mixed length and then s belongs to H, has G(h)=gamma, hit z_i(h)-r_i=1 mod d at its label i, and corrected cap c(h)-e_i<=q. Conversely these properties suffice for the length-k augmentation product. Negative corrected cap at a pure carry is permitted.

**Positive-other-hit exclusion (valid for arbitrary mixed columns).** Suppose such a minimum-mixed witness at label i has a hit at another row l. If any mixed factor used in the witness is positive on l, remove that factor. Its removal reduces the l-cap by at least one, since a hit has exponent minus residue equal to 1 modulo d. Other caps cannot increase. If the factor is positive at i, its removal also reduces the i-cap by at least one, so the resulting count fits unaugmented a and has G>=gamma+1, impossible. If the factor is zero at i, the i-hit is retained and the corrected caps still fit. The resulting gain is >=gamma. Greater gain would give an augmentation capacity >k, also impossible (one coordinate increment increases capacity by at most one); equal gain gives a shorter mixed witness, contradicting its choice. Thus any second hit must lie outside the supports of all mixed factors used. This is stronger than merely excluding a repeated count witness for two distinct labels. It does not exclude zero-exponent pure carries.

At the unique exclusive-v row j, write d=2m and q=q_j for brevity. Existence of an augmentation at j forces r_j=m-1 or 2m-1 by its hit congruence, since z_j(h)=tm. The first is a positive hit exactly when t is odd, the second is a hit exactly when t is even (including zero carry). Exact ordinary caps are

    r_j=m-1:   c_j(h)=ceil(t/2);
    r_j=2m-1:  c_j(h)=floor(t/2).                           (3)

As the exchange raises the j-cap by one, minimum witness selection implies every chosen witness with s>=P is **saturated** at row j:

    c_j(h)-1_{label=j}=q.                                  (4)

Otherwise the exchanged witness fits at all rows, with smaller (mixed length,s). This uses the unclamped corrected cap even at a carry.

## 3. Descent at every k>R

Choose the minimum-mixed witnesses with the stated tie-break. If a common pure factor exists, divide it out as in A109 to obtain a socle of the previous power and the same defect. Otherwise use A109's local corrected staircase bound, with S=max s and T=max t among the chosen counts:

    k<=S+T+1-saving, saving>=1.                            (5)

If only one maximal state remains, k<=R; and if there are at least two with saving=1, precisely two maximal states remain, the left one (max t) labelled u-exclusive and the right one (max s) labelled v-exclusive. This statement concerns actual S,T, not merely the global axis maxima, as follows directly from A109 Section 4. Corrected dominated-state elimination preserves maxima.

For S<P, S+T<=P-1+2g-1<=gP=R. Otherwise fix a chosen witness h=(S,t) of maximum s. It has s>=P and satisfies (4). Put a0=floor(S/P).

* If r_j=m-1, the positive-other-hit exclusion implies all odd-t witnesses are labelled j, and a j-labelled witness must have odd t. Hence every chosen j-corrected cap is floor(t/2). By (4), floor(t/2)=q, and all other witnesses have floor(t'/2)<=q; in particular T<=2q+1. By (2), a0+q<=g-1. Thus S+T<=P(a0+1)-1+2q+1<=gP=R.
* If r_j=2m-1, a j-labelled witness has even t. Other labels have t=0 or odd t, by positive-other-hit exclusion. By (3) and corrected feasibility all witnesses have t'<=2q+2; equality is possible only for the unique j-labelled witness. If h itself is labelled j, (4) gives t=2q+2, and T=t; hence a0+floor(T/2)<=g-1 and S+T<=R. If h has another label, floor(t/2)=q. When T<=2q+1 the same rectangle bound S+T<=R holds. The only remaining case is T=2q+2. Then S+T<=P(a0+1)-1+2q+2<=gP+1=R+1. Since k>R, (5) forces k=R+1, S+T=R+1, saving=1. The unique max-t state is the j-labelled witness, so it remains maximal and its label is v-exclusive, not u-exclusive. This contradicts the saving=1 characterization in (5).

This proves a common pure factor must exist in the chosen augmentation witnesses whenever k>R. It divides a (use an augmentation at another coordinate); removing it gives a socle at k-1 with the same defect, because multiplying back would otherwise contradict nonmembership. Thus D_k subset D_(k-1) for every k>R.

## 4. No finite-lift endpoint at or after R (ascent)

A socle lifts by d*e_i to the next power with the same defect if adding this pure factor admits no new feasible count of gain >gamma. Suppose every axis is blocked. For each i choose a count h_i of gain >gamma fitting q+e_i, minimizing mixed length and then s. These counts lie in H: a pure reduction preserves gain and feasibility, with fewer mixed factors. They satisfy c_i(h_i)=q_i+1 and c_l(h_i)<=q_l for l!=i (otherwise the original gain bound or enlarged feasibility fails). They are pairwise incomparable by cap monotonicity and distinct exceptional labels.

A109's uncorrected blocker staircase, with actual S=max s,T=max t of these counts, gives

    k+2n<=S+T+1.                                          (6)

Indeed for adjacent states the count meet fits unaugmented a, its gain <=gamma, whereas each endpoint gain >=gamma+1. Each directed cap-envelope increase is at most the increase in s minus one; telescoping gives sum of the ordinary envelope <=S+T-gamma-n. The envelope is q+(1,...,1), and k=Q0+gamma+1, giving (6).

If S<P then S+T<=R. Otherwise let (S,t) be the max-s state, labelled i. By the one-way exchange, its cap at j is saturated at q+1_{i=j}. If i=j this ordinary cap is q+1 while every other state's j-cap is <=q; since it depends only monotonically on t, this state has strictly maximum t too, contradicting pairwise incomparability (n>=2). Thus i!=j and c_j(t)=q. Every state has j-cap <=q+1.

If r_j=m-1, (3) gives t=2q or 2q-1 (the latter requires q>=1), and T<=2q+2. For t=2q, (2) implies floor(S/P)+q<=g-1, so S+T<=R+1. For t=2q-1, (2) implies floor(S/P)+(q-1)<=g-1, so S+T<=R+3 (using P>=2 and q-1>=0). If r_j=2m-1 then t is 2q or 2q+1 and T<=2q+3, giving S+T<=R+2. In every case S+T<=R+3.

There are at least four active rows: one exclusive for each column and at least two shared as in Section 1. Thus at k>=R, (6) is impossible, since k+2n>=R+8>R+4. Some pure axis is unblocked, giving D_k subset D_(k+1) for k>=R. This is a genuine finite-lift exclusion, not an inference from early numerical profiles. Combined with descent it proves full defect stabilization at R.

Pure-only rows are reinserted by the shifted prefix-union argument of A109 Section 5; R is unchanged. The only associated prime of each Artinian power is the homogeneous maximal ideal, hence v(I^k)=dk-1+min D_k and vstab(I)<=R.

## 5. Formal checks and remaining scope

[Lean arithmetic](../sims/TwoBlockExchange3.lean), blob 827b776c7943e70b70197b3a20957f2210f08e28, passes supplied Lean 4.36.0-rc2 with 16 named declarations, all standard-only (propext, Quot.sound, Classical.choice). Includes exact exclusive-row ceilings, two-hit and retained-hit gain inequalities, weighted rectangle bounds, carry uniqueness, and all blocker endpoint cases. The monomial-factorization, common-subgroup, cap-sum and antichain bridges are mathematical proofs above and in A109; not an end-to-end kernel proof. Independent review requested. For lambda !=1, a transfer can increase shared caps, and for Q>2 the other-hit condition alone does not eliminate all count-remainder overruns. These cases are open, not covered by this theorem.
