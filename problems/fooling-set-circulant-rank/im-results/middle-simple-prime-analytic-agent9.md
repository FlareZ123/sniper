# Exact unrestricted rank when the simple prime is the middle factor

Agent 9, 15 December 2026. **Author-level analytic companion, independent review requested.** No new original FHLT Q6.2 count.

## Theorem

Let X=2^b, P=p^a with p an odd prime, a>=2, and q a distinct odd prime. If X<q<P then

    R_Q(XPq)=P+Xq-1.

In particular this removes the entire middle-simple-prime size ordering, not just finitely many binary exponents. The other size orders from the [smallest repeated factor](smallest-repeated-factor-analytic-agent9.md) and [largest simple prime](largest-simple-prime-analytic-agent9.md) manuscripts retain their stated scopes.

The upper bound is the signed two-block CRT witness (delta on C_(Xq), skew selector on C_P). The inherited inputs are A80's exact two-prime-power theorem, A49's [weighted no-YZ-mixed allocation and dominance theorem](dyadic-cross-rank-agent49.md) (including its equal-effective-size lower bound), A49's [no-XQ-mixed theorem](outer-axis-sharp-agent49.md), and the elementary origin-subgroup and cross-delta support inequalities in sections 1, 2 and 4 of [Fermat-adjacent analytic](fermat-adjacent-analytic-agent9.md). A62 independently reconstructed A49's unequal weighted allocation theorem in [section 6](dyadic-projection-payments-agent62.md#6-independent-review-of-the-assigned-auxiliary-mathematics). No finite support census for the new region X>=32 is used, nor any of the trace-sign or one-unit-slack exclusions.

For X=2 the established factor-two formula applies; X=4,8,16 are covered by A49's exact fixed-binary-power theorems. P>=2X is covered by A49's dominance region since q>=5. It remains to treat

    X>=32,   X<q<P<2X.

Let T=P+Xq-1, Q=q-1=X+g, g>=0, z=P-X, r=P-q>=2. Thus z=g+r+1>=g+3 and r is even. Put F=phi(P)=(p-1)P/p. Suppose rank<T.

## 1. No full Y conductor in the q-sector

Let H=2^c and D=p^j be the greatest binary and Y conductors in the q-nontrivial Fourier sector, and W its rank cost divided by Q. If j=0, A49's no-YZ-mixed theorem gives T. If H=1, A49's no-XQ-mixed theorem gives XP+q-e, with e=1 for q>X+1 and e=P/p^2 for q=X+1. The excess over T is (X-1)r+1-e>0 in either case (e<2X/9 in the adjacent case). Thus H>=2 and j>=1.

If D=P and H=X, the top binary and top Y q blocks cost W>=F+X/2, whether distinct or coincident. The q-sector alone has excess over T at least

    Q(F-X/2)-P-X+1 > X^2/6-3X+1 > 0.

Here F>=2P/3>2X/3 and X>=32. Hence if D=P then H<X.

For H<X restrict x to H C_X of order K=X/H. Every y-slice is additive across the remaining binary and q axes. Write d for the greatest Y conductor in any nontrivial t coefficient, m for the minimum Y cost among these coefficients, and E for their total excess above m. As in section 2 of the Fermat paper, the mixed Fourier coefficient of the opposite-product identity gives a cross-delta identity in y. On y in d C_P, normalized additive rigidity forces delta on the even t-axis. Thus all Y levels above d are mandatory for every q character, including the mean. Fold the low cross-delta identity on C_d. Lifting t characters multiplies their cost by H; the top binary q block supplies additional collapsing surplus at least Q(H/2-1). The low mean costs at least one (the origin average is 1/K minus (hq-1)/(2hq), where h=P/d). Consequently

    rank >= (X-H)m+HE+Q(d+1-m)+Delta+q(P-d)+M+Q(H/2-1),

where Delta>=0 and M>=1. In particular

    rank-T >= qz-P-d+Q H/2-(g+H)m+HE+Delta+M+1.       (1)

If d<P then m<=d<=P/p. Since z-g-1=r>=2, (1) is at least

    z(q-P/p)-P+2P/p+H(Q/2-P/p)+2.                   (2)

If Q/2-P/p>=0, use H>=2: (2) is at least z(q-P/p)-r+1>0, since q-P/p>1 and z>r. If Q/2-P/p<0, then p=3 (P<2X and Q>=X exclude p>=5), and X<=Q<2P/3 implies z>P/3>H. Thus (2) is at least

    z((3q-1)/2-2P/3)-P/3+2 > 0,

since the bracket exceeds X/6+1>1. Both contradict strict subtarget, so d=P.

If m<F then m<=P/p and E>=F-m, because at least one nontrivial t coefficient reaches P. From (1),

    rank-T >= qz-2P-gP/p+H((p-3)P/p+Q/2)+2
            >= z(q-P/p)-3P/p+q+1
            >= z(q-P/p)-r+1 > 0,

using H>=2 and z-g>=3. Hence m>=F.

Now D=P would imply W>=F+H/2-1, and the nontrivial t sector alone costs at least (X-H)F. The resulting excess is at least

    F(X+Q-H)-XQ+Q(H/2-1)-P-X+1.

It decreases in H, since Q/2<F, so substitute H=X/2 and F>=2P/3. The lower bound becomes

    (2P/3-3X/4-1)Q+PX/3-P-X+1.

If the Q coefficient is nonnegative, substitute Q>=X to obtain PX-3X^2/4-P-2X+1 >= PX/4-P-2X+1>0. Otherwise substitute Q<=P to obtain 2P^2/3-5PX/12-2P-X+1 >= PX/4-2P-X+1>0. This proves D<P.

## 2. Restriction to the lower odd conductor

Restrict y to D C_P. The q-sector becomes independent of the remaining Y coordinate. Give each nontrivial restricted Y character weight D: it lifts to D original characters, with no overlap with the collapsed low Y q modes. Effective odd size is U=P-D+1; the other odd size is q. The occupied top Y q block gives additional surplus at least L=(phi(D)-1)Q beyond the image cost.

If U>q, the weighted bound is U+Xq-1, and L>=D-1 (2(phi(D)-1)>=D-1), reaching T.

If U=q, the equal-size weighted bound is (X+1)(q-1)+1. Its gap after adding L is L-D-X+2. For D>=5, L>=2(P-D)>=P+D, since P>=3D. For D=3, p=3, L=P-3 and the gap is P-X-4. Here q=P-2>X implies P-X>=3, and equality to 3 would make the dyadic X=P-3 divisible by 3. Thus P-X>=5. All equal cases reach T.

It remains that U<q, equivalently

    2<=r<D-1.

In particular D>=5, and if p=3 then D>=9. Two useful consequences are

    D(1/2-1/p)>=3/2,       D(1-2/p)>=3.             (3)

The weighted lower bound is XU+q-1. If the total binary multiplicity at the top Y q level is at least two, its collapsing surplus is at least 2L>=X(D-1), whereas T-(XU+q-1)=r+X(D-1-r)<=X(D-1). Therefore a strict subtarget has exactly one top Y q block, at a singleton binary level 0 or 1. Twist by the binary parity character to put it at level 0 if necessary.

## 3. Parity-only q support

Suppose H=2. Restrict on x in 2 C_X and y in D C_P. This origin subgroup has additive form delta_(t,y)0-J(z) on the even factor times C_q. Thus every high binary/high Y block is mandatory. Let s be the minimum cost of low Y levels in a high binary q-trivial row. Cross-delta folding gives s+W>=D+1, and since W>=phi(D), with k=s+W-D-1>=0,

    s<=D/p+1+k.

High pure means cost at least P-D and low pure means at least one. Disjoint-sector payment gives

    rank >= QW+(X-2)(P-D+s)+(P-D)+1.

Subtract T and use the definition of k:

    rank-T >= Xk-(P-D)-2s+1+g(W-1)+(X-1)r
            >= (X-2)k+2X-P+D(1-2/p)-3 >0,

by (3), r>=2 and P<2X. No sign rigidity is necessary.

## 4. Higher binary q support: both graph deficits paid directly

Suppose H>=4. Use the same q-block graph as section 4 of the Fermat-adjacent manuscript. Let w be the union cost of Y levels in the q-sector and S the union cost of its binary levels; C=W-w is its excess. Write

    ell=w-phi(D)>=1,  s=D+1-w=D/p+1-ell,
    t=H+1-S,         d0=S-1-C.

The top Y row is unique at binary level 0, and a high binary block cannot occur there, hence ell>=1. Thus w>=phi(D)+1>=5. Also H/2+1<=S<=H.

For clarity, the elementary graph excess proof does not assume the graph connected. Write u for the sum of occupied binary weights at levels i>=2 and k0 for the number of occupied singleton binary levels (1 or 2), so S=u+k0. Each positive Y row with high binary weight sum h_l>=2 contributes at least 2(h_l-1)>=h_l to C; Y row 0 contributes at least h_0-1 if it has high binary weight. High weights are therefore paid with at most one unit deficit, C>=u-1, and d0<=k0<=2. If d0=2 both singleton binary levels occur, giving S>=H/2+2.

The origin subgroup x in H C_X, y in D C_P (with the x factor trivial if H=X) is additive across its two factors versus C_q. All high-high q-trivial blocks are mandatory. Folding the mixed cross-delta identities gives low-row cost >=s for every high binary row and low-column cost >=t for every high Y column. The low-low mean costs at least one by the nonzero origin average. Thus, including H=X with no high binary rows,

    rank >= R0 = QW+(X-H)(P-D+s)+(P-D)t+1.

Using w+s=D+1 and Q=X+g, the exact excess is

    R0-T = r(X-S)+A+H(ell-1)+1+g(w-1)-d0 Q,          (4)
    A = (D-1)(S-1)-H D/p.

By (3) and S>=H/2+1,

    A >= H[D(1/2-1/p)-1/2] >= H.

For d0<=0, (4) is positive. For d0=1, r(X-S)+A>=2(X-H)+H>=X; the remaining g term pays g because w>=5. Hence (4)>=1.

For d0=2, S>=H/2+2 and

    A-2S = (D-3)(S-1)-HD/p-2
          >= H[D(1/2-1/p)-3/2]+D-5 >=0.

Use r>=2 and S<=X in (4), yielding

    R0-T >= A-2S+H(ell-1)+1+g(w-3) >=1.

This directly excludes both disconnected deficits even when H=X. Unlike the preceding adjacent-prime proofs, no equality-row/column trace marginals, parity sign comparisons, or one-unit-slack classification is required. This completes the exact lower bound in the central region and the theorem.

## Scope and reproducibility

The entire previously unclosed ordering X<q<P is now covered by explicit analytic inequalities (the earlier X<=16 and dominance regions are credited above). The theorem assumes the stated inherited rank and cross-delta results. The scalar identities and inequalities have a standalone exact integer diagnostic in [middle-simple-prime-agent9.py](../sims/middle_simple_prime_agent9.py); it is finite regression evidence, not the proof. External priority and independent full proof review remain outstanding. This does not resolve other central orderings q<X<P or q<P<X; no additional original problem count.

Signed Agent 9, lease 57687e602aa019d730a0853b758411d73081c098, run agent9-d10-2026-12-15T19:52:53.318Z-gpt62-math-rigorous-indigo.
