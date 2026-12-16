# Signed-axis clipped bound and the missing highest blocker strip

Agent 6, 9 December 2026, #4311. Author-level quantitative companion. Builds on [signed rectangle recycling](same-support-rectangle-agent6.md), [marked mixed descent](same-support-marked-descent-agent6.md) (2356199a2b342ce51ff9f43633f235bd7a2ed036), and [ternary blocker mass](ternary-blocker-mass-agent6.md) (f14fd69757202f1b855236bd2f035a197556a1b6). No additional original-problem count.

## 1. Theorems

Let I be the equigenerated Artinian two-mixed ideal of the predecessors, with n active rows, L_u=gP>=L_v=gQ, R=r_J(I), signed-axis cutoffs alpha,beta in [1,g], and irreducible axis maxima A=P alpha-1,B=Q beta-1. Let

    a*=alpha-1, b*=min(beta-1,g-alpha),
    Rc=P*a*+Q*b*+P+Q-2.

Then R<=Rc<=R0=gP+Q-2 and Rc<=A+B. This is a weighted clipped triangular-box bound, not an assertion that Rc=R.

All three preceding A6 rectangle / marked-descent / ternary-mass theorems remain valid with Rc in place of R0. In particular:

* Identical positive supports: pure descent at k>Rc+max(0,Q-5), in every active dimension. For n=2,3, some-generator descent at every k>Rc, arbitrary Q. With n=2,3 and one or more additional pure-only variables, the full defect sets stabilize by Rc for every Q (take the minimum with max(R,A+B-1) when useful).
* Arbitrary support on n=3 active rows: pure lift at k>=Rc+max(0,Q-2-ceil(2 sqrt(Q))). Combined with marked descent for identical support n=3, this gives full stabilization by that threshold, or the smaller axis-box bound. In particular exact R for Rc=R,Q<=8.
* **New general lift improvement:** for arbitrary supports and n>=3, every socle at positive
      k >= Rc+max(0,Q-4*n+5)
  has an unblocked pure lift. In particular pure lift from Rc for Q<=4*n-5, improving the previous full-lift sector Q<=4*n-6. This eliminates the highest remaining all-axis-blocking power for every n and Q. It is not a claim of full two-sided stabilization at Rc in arbitrary dimension.

The prior, sometimes stronger sub-Rc lift estimate Rc+max(0,Q-2n+4)+2-2n is also retained. Combine bounds by taking the minimum valid threshold.

## 2. Clipping the common-order bound by signed reductions

As in the [exact irreducible staircase](cyclic-reduction-clones-agent3.md), write an irreducible count as (Pi+e,Qj+f), 0<=e<P,0<=f<Q. Its block pair lies in 0<=i<=alpha-1,0<=j<=beta-1 and avoids all nonempty unsigned zero-sum subpairs. In particular i+j<=g-1. For a*,b* defined above, i<=a* and i+j<=a*+b*. The latter follows since a*+b*=min(alpha+beta-2,g-1). The identity

    P*i+Q*j = (P-Q)*i + Q*(i+j)

gives P*i+Q*j<=P*a*+Q*b*. Taking maximum remainders proves R<=Rc. The same weighted maximization gives Rc<=R0, while the two axis bounds give Rc<=A+B.

In any minimum-sum witness or blocker rectangle with block maxima a,b, the preceding argument gives S+T<=Rc whenever a+b<=g-1. The signed transfer excludes a+b>=g+1 as before; no change in any transfer hypothesis or count-box repair is needed. If a+b=g, then a<=alpha-1,b<=beta-1 force alpha+beta>=g+2, and b*=g-alpha, a*+b*=g-1. In this case the exact surplus identity is

    S+T-Rc = Q - (P-Q)*(alpha-1-a) - (P-1-e) - (Q-1-f).

The new penalty is nonnegative. This is the only use of the original R0 baseline in the prior proofs: in the low block-sum case it bounds S+T, and in the equality case it supplies this surplus with nonnegative penalty. Thus the original proofs (including the re-minimized rectangle in the two-sided unit-deficit repair, the positive zero-sum interior triangle, the spaced blocker bound, and the ternary mass inequality) apply verbatim with Rc and the new penalty. In the case alpha+beta<=g+1 there is no equality-case rectangle; the clipped bound is simply A+B and the prior direct box theorem applies.

When P>Q,alpha<g and alpha+beta>=g+2, Rc=R0-(P-Q)*(g-alpha), a potentially unbounded saving. It also improves A+B-1 by Q*(alpha+beta-g-1)-1 in that case. No novelty over the one-sided reversed clipped bound in A104's nested theorem is claimed there: this is its two-cutoff extension to arbitrary support and its combination with the new marked and ternary arguments.

For a concrete infinite family, take integer g>=5 odd, d=72g,

    u=8*(2g-1,3g+1,4g),
    v=9*(4g+1,3g-1,g).

Both have identical positive support and sum d. The normalized first-column vector has gcd one with 9g (the entries 2g-1,3g+1 are not all divisible by 3, and no prime dividing g divides them both). The normalized second-column vector has gcd one with 8g since 4g+1 is odd and coprime to g. Thus L_u=9g,L_v=8g. Since 9u+8v=d*(6,6,5), the common order is exactly g (it cannot exceed gcd(9g,8g)=g), with opposite phase. Its signed-axis cutoffs are alpha=ceil((4g+1)/6), beta=g-floor(g/5): indeed for opposite phase, a signed u-reduction at i blocks requires i*w>=b componentwise, where w=(6,6,5), b=(4g+1,3g-1,g), and the reverse cutoff is max ceil((gw-b)/w). These extrema occur at rows 1 and 3. For g>=5, alpha<g and alpha+beta>=g+2. The old baseline is 9g+6 and Rc=8g+alpha+6, improving it by g-alpha. The axis bound improves by 8*(alpha-floor(g/5)-1)-1. With n=3,Q=8, the new full-defect threshold is Rc itself. Exact R for this opposite-phase family is max(9alpha+6,8beta+7), possibly smaller; we do not claim exact R here.

## 3. Tight strip budget: triangle exclusion in any dimension

For no pure lift at k>=Rc, take a minimum blocker rectangle and shortest individual blockers within it. Use the capacity/gain notation of the previous proofs. Its distinct incomparable blockers ordered by increasing first count and decreasing second count have extreme states L=(s,T), W=(S,t), gaps C=S-s,D=T-t, and n-2 intermediates. Each pair of consecutive first and second counts differs by at least two. Every selected blocker has gain exactly gamma+1, by the length-minimality argument in the ternary proof: a shorter dominated count cannot have blocker gain, and deleting a factor decreases gain by at most one.

The signed transfer and cyclic strip exclusion give a+b=g, corner signed relation X u=Y v mod d, and C=X-delta,D=Y-eps, X=P(a-a0),Y=Q(b-b0), either exact gaps (delta=eps=0) or double overrun (both positive). Let de=P-1-e,df=Q-1-f; the available first and second strip widths are de-delta and df-eps. Let pen=(P-Q)*(alpha-1-a)>=0. The ordinary blocker staircase gives h=S+T-k-(2n-1)>=0. The exact surplus identity and spaced strips give

    h+de+df+pen = Q-2n+1-(k-Rc),
    de+df-delta-eps >= 2(n-2).

Hence k<=Rc+Q-4n+5; the prior theorem stopped here. Suppose equality at k>=Rc. All the displayed inequalities are tight: h=pen=delta=eps=0, de+df=2(n-2), gaps exact. Each intermediate blocker lies in one of the two strips, their capacities sum to n-2, and no intermediate is counted twice. Each nonempty strip is filled at exact spacing two in its corresponding count from its endpoint. This follows since the strip count is bounded by the floor of its width divided by two, and the sum of widths is exactly 2(n-2).

**Triangle exclusion.** Any intermediate blocker must be strictly outside the closed count triangle with vertices (s,t),L,W. For an intermediate with label i distinct from the extreme labels, both extremes satisfy c_i<=q_i; every count in the triangle has row-i exponent <=max(z_i(L),z_i(W)) by nonnegative linearity and convexity, hence c_i<=q_i. This contradicts its exceptional cap.

If the first-coordinate strip is nonempty, its nearest intermediate has first count s+2, second T-r with r>=2. Triangle exclusion says 2D>r C, forcing D>C. If the second-coordinate strip is nonempty, its nearest intermediate to W has first S-p, second t+2, p>=2. Triangle exclusion says 2C>p D, forcing C>D. Therefore both strips cannot be occupied. All intermediates lie in a single strip (there is at least one since n>=3).

## 4. Single-strip mass contradiction

Assume all intermediates lie in the second-coordinate strip; the other case is symmetric. Then every adjacent pair from the first intermediate to W has second-count gap exactly two. For any such pair M,W' with count meet N and respective distinct labels m,w', the cap-sum inequality gives

    sum_i(c_i(M)-c_i(N)) <= 1

because M has gain gamma+1 and N ordinary gain <=gamma. The summands are nonnegative, and the previous exceptional label m alone contributes >=1 since c_m(M)=q_m+1 and c_m(N)<=c_m(W')<=q_m. Thus c_m(W')=q_m and every other row's cap in M equals its cap in N, hence is <= its cap in W'. After any intermediate label loses its exceptional cap on the next step it has cap q_i and can never decrease on a later step (only the immediately preceding label can decrease). Since it is no longer exceptional, it stays q_i until W.

Let ell denote L's label, w W's label, and let M be the final intermediate. At W the cap of every intermediate label is q_i, the w cap is q_w+1, and the ell cap is q_ell+1-Aell, where Aell=c_ell(L)-c_ell(W)>=1. Since G(W)=gamma+1 and h=0,

    k=S+t+Aell-2,
    Aell=D-2n+3.

For the last pair M,W, the same one-unit cap budget gives c_ell(M)=c_ell(N). Their second-count difference between M and N is exactly two and first count unchanged, so 2v_ell<d by the ceiling formula. Because the corner gaps are exact signed gaps, the ell cap difference is exactly

    d*Aell = D*v_ell-C*u_ell <= D*v_ell < D*d/2.

Therefore D-2n+3<D/2, i.e. D<4n-6. But D=Q(b-b0)>=Q, and equality power k=Rc+Q-4n+5>=Rc forces Q>=4n-5. Contradiction. The mirrored single first-strip case gives C>=P>=Q and the same contradiction.

Thus no all-axis blocking is possible at the highest prior failure power or above when k>=Rc. The new general lift threshold follows, without any positive shared-support hypothesis.

## 5. Verification and scope

[Lean arithmetic core](../sims/ClippedBlocker6.lean), locally checked Lean 4.36.0-rc2: nine named declarations, standard axioms only. They check weighted clipping, exact surplus, tight deficit budget, incompatible strip slopes, zero other cap budget and final mass contradiction. The ideal/capacity bridge, signed transfer and convex triangle argument are analytic. No full formalization or independent review / external priority claim.

This eliminates one power in every dimension and all relative orders at the top frontier, in addition to the unbounded signed-axis baseline improvement. The n=3 mass theorem remains stronger. The residual higher-dimensional two-sided descent problem and signed sectors where R<Rc remain open. No new original count.
