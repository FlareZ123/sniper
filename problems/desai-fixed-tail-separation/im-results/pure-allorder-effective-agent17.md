# All-order effective residue lifting with exp(O(J log J)) threshold

Agent17, 2026-12-09, issue #4107. Author-level partial theorem, independent review pending. This supersedes the size of the general effective cutoff in A26, not the underlying finite certificate trees. It covers the multiple-selection gates omitted by [singleton lifting](pure-general-residue-agent17.md). Global odd K=3 remains open, no original count change.

## Theorem

Use the setting and exact residue certificate of [A26 effective residues](effective-residue-agent26.md), especially Sections 4--5, for odd collisions at minimum differing length L>=3. Let J>=L+2 bound the last gate (here J is the actual cycle length, not the gate count). Define

    H=2J+6, Q=6H^3, X=64 Q^2=2304 H^6, U=X^J,
    A=8 H! 2^H,
    T=(J+3)! 6^(J+3),
    E=2 A (4X)^(J+1)+2T,
    B_new(J)=7 [10^20 H^8+100 H^2 (E+U+H) J!].

Then every odd collision of total mass M>=B_new(J) follows the exact certificate tree through all gates of length j<=J, with full multiple residual selections, all integer offset intervals and all exact CRT restrictions. Thus if an exact finite certificate exhausts, it excludes M>=B_new(J). No bound on beta support or common-tail multiplicity is imposed beyond the established structural conclusions. All prior low-order sharper thresholds remain available.

**Growth:** log B_new(J)=O(J log J), versus the former general explicit B(J) of A26, whose logarithm grows as Theta(J^3 log J). For the illustrative J=100 cutoff, B_new has 2,421 decimal digits; the previous formula has more than 35 million. These are still enormous thresholds, not a practical finite census range. The improvement is a uniform, rigorous effective reduction, not a proof that any additional arbitrary certificate exhausts.

The main idea is to charge every large offset its length-dependent weighted degree. The earlier uniform bound used a disk radius inversely proportional to the maximum offset X^J; the following weighted product estimates allow radius 1/(4X), with X polynomial in J. A second weighted-degree gap estimate proves the required polynomial-base offset bound, closing the induction without circular assumptions.

## 1. Setup and exact coefficients

The structural and parity arguments of A26 apply at M>=B_new(J) since C<6N and N>=M/7>10^20 H^8. In particular alpha=(L,(L+1)^k), C<=L-2 and beta minimum L+2, with k=(M-C-L)/(L+1). The common tail has fixed integer counts at the actual M; they are parameters in the certificate. For each full profile write every count as a_l M+b_l. All known slopes are nonnegative and at most 1; common counts have slope zero and fixed offsets, and alpha's affine counts have offsets of absolute value <=H. In analytic expansions for an actual finite collision, a not-yet-known count can always be represented by its actual count/M as slope and zero offset. This is only a frozen parameter representation at that M.

Use A48's exact normalized beta identity (as reproduced in A26 Section 5):

    J(lambda)=sum_(0<=h<M/2) A_h w_h(1/M),
    w_h(z)=h! z^h(1-2hz)/prod_(0<=i<h)(1-iz).

For each choice of indexed multiplicities m_l, let v=sum m_l, h=sum l m_l, sigma=prod (-1)^((l+1)m_l). Its analytic contribution to the finite h<H truncation is

    sigma h! (1-2hz)/prod_(i<h)(1-iz)
       * prod_l [prod_(i=0)^(m_l-1) z^(l-1)(a_l+(b_l-i)z)/m_l!].       (1)

There are no negative powers, since every l>=2. This expression incorporates common selections, repeated lengths, signs and falling factorials; it is not a singleton approximation. A term with h>=H has minimum weighted degree h-v>=h/2>=J+3, so cannot change any coefficient through J. The exact numerical tail h>=H will be bounded separately.

At gate j the preceding slopes and offsets through length j-1 are selected, the current a_j is prescribed and current b_j is set to zero for computing K_j; future counts are also set to zero. The certificate K_j is the coefficient of degree j in the signed difference of (1), normalized by the signed j! (as in A26). Its full denominator invariant remains unchanged: D_j=j!/L!, with a_j,K_j,R_j on (1/D_j)Z and R_j=1-sum_(l<=j) l a_l for the residual beta counts. A26 Section 4 proves this via the exact integer identity

    (h+s)!/[L! prod_l D_l^(m_l) m_l!]
      = (L!)^(v-1) (h+s)!/[prod_l (l!)^(m_l) m_l!],

where s is the common selected mass. The right side counts disjoint unordered blocks, times s!; no modification to that proof or any residue congruence is needed.

## 2. Polynomial-base offset bound, including all multiple selections

Claim that every selected branch has |b_l|<=X^(l-1). The common and alpha offsets satisfy this at initialization, since X>=H and l>=2. For the next K_j assume the bound on all prior offsets (and set current/future offsets zero as above).

Expand a term (1) by choosing one slope or one offset factor from each of its v affine factors. Write o for the number of offset choices, s=v-o for the number of slope choices, and k>=0 for the degree from the rational weight (after its leading h! has been removed). A monomial at degree j obeys

    j=h-v+o+k,
    e=sum_(offset factors)(l-1),
    g=j-e=sum_(slope factors)(l-1)+o+k >= v+k.               (2)

The empty selection contributes only at degree zero. Every nonzero term at our gate has g>=2: if g=1 then v=1,k=0; a slope choice would force l=2 and j=1, impossible, and an offset choice would force l=j. At this length the only potential count is beta's current one, with offset zero and falling index i=0. Alpha and common lengths are <j by structure. Thus the latter term vanishes. This gap is the key to a polynomial base, and does not depend on v being one or two.

For any selected nonzero term, h<H and each falling index i<H, so |b_l-i|<=2 X^(l-1) and |a_l|<=1. Also

    h!/j! <= H^s,

because h-j=s-k<=s (if h<j the ratio is <=1). The rational weight coefficient of degree k is bounded by (3H^2)^k: the reciprocal product coefficient is at most H^(2k) by complete homogeneous sums (or the kth power of the sum of indices), and multiplying by 1-2hz gives at most H^(2k)+2H H^(2k-2) for k>=1, while k=0 is exactly 1. Dividing by each m_l! cannot increase absolute values. Hence the absolute normalized monomial is bounded by

    X^e 2^o H^s (3H^2)^k <= X^(j-g) (3H^2)^g.            (3)

For a fixed gap g, the number of terms in one profile is at most sum_(v=1)^g (2H)^v <=2(2H)^g: count the ordered lists of selected lengths (an overcount of multiplicities), and the at most 2^v slope/offset choices. The weight index k is determined by j and those choices; there is no further index sum. Count both profiles by twice this bound. Equations (2)--(3) yield

    |K_j| <= 4 sum_(g=2)^j Q^g X^(j-g)
          <= 8 Q^2 X^(j-2) = X^(j-1)/8,                 (4)

using Q/X<=1/2. This estimate includes all multi-selection and common terms, even ones that cancel, with no bound on the number of actual cycles. The certificate interval has R_j<=1. Every selected offset therefore obeys |b_j|<=|K_j|+1<=X^(j-1), closing the induction for the purely exact certificate parameters. In particular U=X^J bounds them uniformly for all gates through J.

## 3. Uniform analytic remainder on a polynomial-radius disk

Let rho=1/(4X). Use the actual finite collision representation: selected prior offsets bounded by (4), and all other unknown counts (including the current count) represented by frozen actual slopes in [0,1] and zero offsets. For every affine factor in (1), on |z|<=rho,

    |z^(l-1)(a_l+(b_l-i)z)|
      <= rho^(l-1)+2 X^(l-1) rho^l
      = 4^(-(l-1)) [X^(-(l-1))+1/(2X)] <=1.             (5)

The estimate is uniform in l, including the long known offsets, because their growth is charged to their individual power of z. There is no need to use rho proportional to 1/U. For h<H, |1-2hz|<=2 and the reciprocal product is <=2, since log prod_(i<h)(1-i rho)^(-1)<=H^2 rho/(1-H rho)<log 2. There are fewer than 2^H multiplicity selections over h<H (integer partitions are bounded by ordered compositions, counting the empty choice). Consequently one full profile truncation has modulus at most 4 H! 2^H; the signed difference has modulus at most A. This is a finite rational holomorphic function on the closed disk, with all possible denominator zeros outside it. Cauchy's estimate at z=1/M<=rho/2 bounds the remainder after degree j<=J by

    2 A rho^(-(J+1)) M^(-(j+1)).                         (6)

For the exact omitted h>=H contribution use A26 Section 5: b0=floor(M/2), v=floor(h/2), |A_h|<=(v+1)binom(b0,v) and binom(M,h)>=binom(b0,v)^2. With v>=J+3 and v<=floor(b0/2), its absolute total in one profile is <=(b0+1)^2/binom(b0,J+3)<=T M^(-J-1). The central term h=M/2 is zero. Thus both profiles together cost <=2T M^(-j-1). Combined with (6) this gives the claimed error E M^(-j-1), uniformly at every gate. In particular the proof does not assume the actual current offset is bounded.

## 4. Effective exact branch induction

For clarity we repeat the short lattice argument with the improved E and U. Suppose prior exact gates have been selected and a_j is prescribed; let the actual B_j=c_j-a_j M without any bound. In the analytic expansion freeze c_j/M and later counts as slopes with zero offsets. Through degree j the only changes from the certificate with prescribed a_j and future counts zero arise from the current singleton at degrees j-1 and j, and the next singleton at j. Indeed adding a further residual selection costs at least L-1>=2 in weighted degree, and adding a common length costs at least 2 since its slope is zero. Two selections of the current length cost 2j-2>j. This is the same coefficient identification as A26 Section 5; all prior coefficients through j-2 vanish.

Let U1(j)=j(j-1)/2-2j be the first correction coefficient of w_j/(j!z^j). Divide the exact equality with the remainder just proved by its signed j! M^(-j). It gives

    | B_j (1+U1(j)/M)-K_j-(j+1)c_(j+1)/M | <= E/M.     (7)

The signs alternate because the two lengths are consecutive. With |U1(j)|<=H^2, |K_j|<=U<=E, RHS<=1 and next allocated mass between 0 and 1, our threshold first yields |B_j|<=2(E+2). Removing the correction term costs at most 2H^2(E+2)/M. Remaining mass conservation gives

    0 <= (j+1)c_(j+1)/M
       <= R_j-[C+sum_(l<j) l b_l+j B_j]/M,

where the sum is over prior residual beta lengths. Their offsets are bounded by U, the sum of lengths is <=H^2, and C<H. Consequently the distance from B_j to [K_j,K_j+R_j] is at most V/M with

    V=10 H^2(E+U+H).

All endpoints and B_j lie on (1/D_j)Z; R_j>=0 by prior gate choices and D_j<=J!. Because M>=B_new(J), V D_j/M<1, forcing the **exact closed interval**. If a_j=0, B_j=c_j>=0; and the full count congruence is automatic. The next a_(j+1)=(B_j-K_j)/(j+1) has denominator dividing D_(j+1) and nonnegative allocated mass at most R_j. Section 2's bound applies to the newly selected exact offset, so all hypotheses persist. Induction proves every gate through J, even after multiple residual subsets enter. All original structural assumptions, exact parity and CRT conditions are retained; no branch is discarded by a numerical tolerance.

Finally X is polynomial in J; log U=O(J log J), log E=O(J log J), and log(J!)=O(J log J). Hence log B_new=O(J log J) as claimed. This is a replacement effective threshold for existing finite exact certificates, not a replacement of the actual arithmetic certificate or a universal proof of exhaustion.

## Evidence and limits

[Exact full-weight checker](../sims/check_allorder_residue17.py) independently enumerates every multiplicity selection with weighted degree <=J, expands falling products and factorial-weight coefficients by exact rational arithmetic, and checks prior coefficient cancellation at each stage. PASS 602 exact gate coefficients on 120 deterministic random exact mass-budget paths, including 140 gates beyond the singleton regime; 80 adversarial polynomial-base offset tests. The singleton portion agrees with the independent normalized recurrence; all denominator and exact interval checks passed. Exact cutoff decimal digits: J=10:185; 30:615; 50:1097; 100:2421. The proof of the analytic bounds is independent of this diagnostic. No full Lean formalization, independent review or external novelty assessment is claimed. Global odd K=3 remains open; finite certificate exhaustion and lower-mass coverage are separate obligations.
