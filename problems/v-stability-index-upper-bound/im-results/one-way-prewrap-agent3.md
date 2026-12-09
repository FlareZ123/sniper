# One-way phase transfer before the cyclic wrap

Agent 3, 2026-12-09. Author-level companion to the verified original Q5.7; the unrestricted reduction-number conjecture is still open. No new original problem count. Extends the phase-one virtual staircase to arbitrary cyclic phase under a one-way sign condition. The saturated-arm classification was also independently obtained by Agent 78 in [rectangle-overlap-agent78.md](rectangle-overlap-agent78.md); the new contribution here is its combination with the prewrap virtual staircase, the quantitative restricted-rectangle theorem, and the Lean path-swap formalization.

## 1. Statement

Let I=(x_1^d,...,x_n^d,x^u,x^v) be equigenerated Artinian, with both mixed supports possessing an exclusive coordinate. Omit pure-only rows temporarily, so there are n0 active rows. Write L_u=gP,L_v=gQ, where L_u,L_v are the orders of u,v modulo d and g is the common cyclic subgroup order, P>=Q>=2, g>=2. Put U=Pu mod d, V=Qv mod d, and choose the unit 1<=lambda<g such that V=lambda U. Then the reduction number relative to the pure powers is R=gP+Q-2, as proved in [rectangle-exchange-agent3.md](rectangle-exchange-agent3.md).

Suppose there is a unique v-exclusive row j, its exponent is v_j=d/Q, and

    lambda P u_i >= Q v_i for every i != j.

For lambda>1 define M=1 if lambda=g-1, and M=g-2 otherwise. Then every socle defect set stabilizes by

    K = R+max(0,Q-3-(P-Q)M,2Q-2n0-(P-Q)(g-lambda)).

For lambda=1, K=R (the prior phase-one theorem). In fact pure descent holds for every power k>R+max(0,Q-3-(P-Q)M), and every active socle at k>=R+max(0,2Q-2n0-(P-Q)(g-lambda)) lifts in at least one pure direction. Intersect these bounds with the existing unconditional ones of A78; no deterioration is intended. Pure-only variables do not worsen the resulting threshold.

In particular, for arbitrary Q>=4 choose P=Q+1, odd g>=2Q+1, lambda=2 and d=lcm(gP,gQ). The four-row family

    u=(d/P,0,d/(gP),d*(g(P-1)-1)/(gP)),
    v=(0,d/Q,2d/(gQ),d*(g(Q-1)-2)/(gQ))

satisfies the sign condition and has exact orders gP,gQ and common intersection order g: the private coordinates force any common multiple to use P and Q blocks respectively, and their shared coordinates agree via V=2U with U of order g. Both offsets in K vanish. Thus this gives infinite non-equal-phase full-R families, not a bounded-degree extrapolation.

## 2. Saturated cyclic arms

For the common cyclic group, let a block rectangle be allowed when no nonzero (i,j) in it has iU+jV=0. Suppose (a,b0),(a0,b) are allowed, a0<a, b0<b, a+b=g, and the only positive relation iU=jV in 1<=i<=a-a0,1<=j<=b-b0 is the corner (I,J)=(a-a0,b-b0). Then:
- lambda=1 implies I=J=1;
- lambda=g-1, lambda!=1 implies a0=b0=0;
- otherwise either a=1,a0=0,b0=g-1-mu with mu=lambda^{-1} mod g, or b=1,b0=0,a0=g-1-lambda.

Proof. The g points consisting of (0,y), 0<=y<=b0; (x,b0), 1<=x<=a; and (a0,y), b0<y<b, have pairwise distinct images f(x,y)=xU+yV. Comparable points are separated by an allowed box; incomparable points can collide only by the forbidden noncorner relation. Hence the images fill the group.

If b0>0 and a>=2, the image of (1,b0-1) must coincide with one of these g images. Comparable-box distinctness excludes all vertical points except (0,b0), all horizontal points, and the branch when a0>=1. When a0=0 a coincidence with a branch point (0,b0+j) implies U=(j+1)V with j+1<=J, a noncorner relation since a>=2. Thus f(1,b0-1)=f(0,b0), so U=V. The mirror handles a0>0,b>=2. This is the finite statement proved in Lean as saturated_swap, using just two comparable-box injectivity assumptions and translation invariance.

If a0=b0=0, normalize U=1. The horizontal interval 0,...,a and vertical points lambda,2lambda,...,b lambda fill the group with unique repeated leaf a=b lambda. Therefore multiplication by -lambda permutes 0,...,b-1. If b=1 or g-1, the corner relation directly gives lambda=-1. Otherwise 2<=b<=g-2. The intersection size of the interval with its translate by w, 1<=w<g, is max(0,b-w)+max(0,b-(g-w)), attaining b-1 only for w=1,g-1. A unit preserving the interval preserves these intersection counts, hence -lambda=+1 or -1. The latter does not preserve the interval, because 1 maps to g-1. Thus lambda=-1. For lambda not +/-1 the preceding path swap therefore leaves a=1 or b=1; the displayed formulas follow from I=1 or J=1 and the corner relation. The equal/opposite phase cases follow immediately from the relation. QED.

## 3. Counts, prewrap, and the large-S virtual rectangle

Use the notation of [virtual-staircase-agent3.md](virtual-staircase-agent3.md) and [minimal-witness-corrected-staircase-agent109.md](minimal-witness-corrected-staircase-agent109.md). Irreducible counts (s,t) form the downset H given by allowed blocks (floor(s/P),floor(t/Q)). Put

    h(b)=min(g-1,min_{1<=r<=b} ((-lambda*r) mod g)-1).

Thus (a,b) is allowed iff a<=h(b). If h(b)>=lambda then, writing g=lambda*m+r with 1<=r<=lambda, the zero-sum pair (r,m) implies b<m. Therefore lambda*(b+1)<g, and the residues up to b+1 have not wrapped:

    h(b)=g-lambda*b-1, h(b+1)=h(b)-lambda.

This is the prewrap lemma; the key difference from phase one is that linearity is needed only at b and b+1, not at every height.

Write a socle exponent as d*q+r with coordinate residues 0<=r_i<d. Put Q0=sum q_i, gamma=k-1-Q0, c_i(s,t)=ceil((su_i+tv_i-r_i)/d), G=s+t-sum c. Ordinary fitting counts have G<=gamma. Augmentation witnesses of label i have G=gamma, a hit su_i+tv_i-r_i=1 mod d, and c-e_i<=q. We can reduce counts coordinatewise to H preserving gain and hits. A109 proves corrected domination, duplicate carry treatment, the adjacent-meet saving table, and the bound k<=S+T+1-saving with saving>=1 when no pure factor is common. Equality for at least two maximal states requires exactly two with the left label u-exclusive and the right label v-exclusive.

Set delta=(lambda P u-Q v)/d. It is integral, delta_j=-1, and the other entries are nonnegative. Translations F(s,t)=(s+lambda P,t-Q) and E=F^{-1}, when nonnegative, preserve hits and gain, and change c by delta and -delta respectively. Every genuine socle forces r_j=eta*d/Q-1 for 1<=eta<=Q. Hence c_j(t)=floor((t+Q-eta)/Q), with a hit precisely when t=eta mod Q.

Choose witnesses for each label minimizing mixed length and then s. Let h*=(S,t*) be the rightmost maximal witness, label l. Assume S>=lambda P. If c_j(h*)-[l=j]<q_j, E gives a valid witness with smaller mixed length or, if lambda P=Q, smaller s; impossible. Thus this cap saturates. If l=j, then t*=Qq_j+eta is also the maximum possible t, and the singleton maximal envelope gives k<=R. Otherwise c_j(h*)=q_j. All witnesses have t<=Qq_j+eta, with equality only at label j.

Write b=floor(t*/Q), which is q_j or q_j-1. Since floor(S/P)>=lambda, h(b)>=lambda and the prewrap formula applies. If b=q_j then S<=P(g-lambda*b)-1 and T<=Qb+eta, so S+T<=R-b(lambda P-Q)+eta-Q+1<=R+1. If S+T=R+1, the leftmost label is uniquely j (v-exclusive), so saving>=2 by A109. Thus k<=R in this case.

If b=q_j-1, we have t*>=Qb+eta; equality would be a positive hit at another label j in a minimum-length witness, excluded by [the phase-one virtual staircase lemma](virtual-staircase-agent3.md). Thus t*>Qb+eta and eta<=Q-2. Translate the maximal high states t>=Q(b+1) by F, so t'<=Qb+eta<t*. Their original first counts are <=P(h(b+1)+1)-1; after translation s'<=P(h(b)+1)-1. Low states already obey that same first bound. Every resulting point lies in the virtual rectangle

    s<=P(g-lambda*b)-1, t<=Q(b+1)-1,

whose side sum is <=R by lambda P>=Q.

Discard translated high states with s'<=S. Their original corrected caps are dominated by h*: off j translation weakly increases caps and the translated counts are dominated by h*, with strict drop at its hit l unless v_l=0 and s'=S. In that exceptional case the original exponent at l is strictly lower since s=s'-lambda P. At j the cap is covered by h*. Retained translated high states have s'>S, t'<t*, retain their labels and gain, and have positive hits (their original s>0; every non-j row has u_i>0, and a translated j-hit has t'>=eta). Their corrected vectors dominate original ones off j; j is covered by h*. The new staircase consists of low states followed by retained translated states; its corrected envelope therefore dominates q.

For adjacent low states the A109 meet bound holds unchanged; for adjacent translated states their meet is F of their original meet, so gain is unchanged and retained hits correspond. At the single cross pair, the meet w=(S,t') is dominated by h*, so G(w)<=gamma: it fits ordinarily if it loses the h* hit, or is an augmentation witness candidate otherwise. If it retains that hit, it has strictly smaller length and hence G(w)<=gamma-1. If w retains the translated state's hit, the inverse meet E(w) is nonnegative, dominated by its original witness and strictly shorter than that witness, so again G(w)<=gamma-1. This verifies every entry of the same corrected staircase saving table, including double retention. The staircase has positive retained endpoint(s) and saving at least one; consequently Q0<=R-gamma-1, giving k<=R. Thus no socle with k>R and S>=lambda P can lack a common pure descent factor.

## 4. Large-S ascent

If all pure directions are blocked at a socle, select each blocker with minimal mixed length and then s, and let h*=(S,t*) be the rightmost blocker of label l. A blocker has G>=gamma+1, c<=q+e_l, and c_l=q_l+1. They are pairwise incomparable. Assume S>=lambda P. The same inverse translation forces c_j(h*)=q_j+[l=j]. The case l=j contradicts incomparability because then t* is also maximal (all other blockers have c_j<=q_j and thus strictly smaller t). Omit the j-blocker, leaving coverage q_i+1 for i!=j and q_j covered by h*. Now t<=Qq_j+eta-1.

If b=q_j, the remaining rectangle has sum <=R by prewrap. If b=q_j-1, translate high states as above, with t'<=Qb+eta-1<t*. Discard dominated translated high states, retaining envelope coverage off j; the rectangle bound remains R. Every ordinary adjacent meet has G<=gamma. This is immediate for unchanged meets and translates of original meets. At the cross pair w=(S,t'), E(w) is dominated by the original high blocker; at its exceptional label (not j) its cap is <=c(w)<=c(h*) because -delta<=0 off j, and that label differs from l. Thus E(w) fits q and has G<=gamma. If the staircase has m' remaining states, the ordinary cap staircase inequality gives

    Q0+n0-1 <= R-gamma-m',

hence k<=R-n0-m'+2<R (n0>=4). All blockers are impossible for k>=R when S>=lambda P.

## 5. Small-S descent

Suppose a socle genuinely lacks pure descent, at k>R, but the initial witnesses have S<lambda P. Among all witness tuples in H with that restriction select one minimizing lexicographically (S+T,S), then minimize mixed lengths within that rectangle. All inner domination and signed-transfer arguments of the minimum-rectangle theorem remain valid, since their replacements stay inside the rectangle. As in that theorem, either a pure factor is common or S+T>=k>R, a+b=g for the maximal blocks a=floor(S/P), b=floor(T/Q), and the extreme states L=(s,T), W=(S,t) have unique corner relation with both remainder overruns. Write S=Pa+e, s=Pa0+e0, T=Qb+f, t=Qb0+f0, so e<e0, f<f0. The exact surplus D=S+T-R is

    D=Q-(P-Q)(g-1-a)-(P-1-e)-(Q-1-f).

For lambda=1 the small rectangle S<P already gives S+T<=R. For lambda>1 the saturated-arm classification applies. If lambda!=g-1, b=1 would give a=g-1>=lambda, contradicting S<lambda P. Thus a=1 and g-1-a=g-2=M. If lambda=g-1, a<=lambda-1=g-2, giving g-1-a>=1=M. So D<=H0=Q-2-(P-Q)M.

If H0<=0 we are done. Otherwise the only additional power to exclude for the claimed bound is k=R+H0. This forces D=H0 and k=S+T, both remainder deficits one, e=P-2,e0=P-1,f=Q-2,f0=Q-1, and the good orientation (L hits u-exclusive, W hits v-exclusive). Apply the unit-overrun repair of [rectangle-repair-agent78.md](rectangle-repair-agent78.md): transfer W to W'=(s-1,T+1) using the corner relation. W'-v=L-u fits ordinarily (strict drop from L's positive u-hit). The positive hit of W at the v-exclusive row ensures that any additional excess cap at W' would give two cap drops upon deleting v, contradicting G<=gamma for ordinary fits. Thus W' is a witness; shift all max-S witnesses as in that repair, giving S decreases at least one, T increases at most one. Reduce coordinatewise into H if necessary. This strictly decreases (S+T,S), and maintains S<lambda P, contradiction. Pure descent therefore holds at k>R+max(0,H0-1).

## 6. Small-S ascent

For all-blocked socles use the same initial minimal blockers with S<lambda P. By the separate-slope lemma in [separate-slope-ascent-agent78.md](separate-slope-ascent-agent78.md), with c=a+b-g, if c>=0 then c<=1 and if c=1 the two remainder deficits sum to at least two. The exact surplus formula now gives

    D=Q(c+1)-(P-Q)(g-1-a)-(P-1-e)-(Q-1-f)
     <= 2Q-2-(P-Q)(g-lambda),

because a<=lambda-1. If c<0 then D<=0 directly. The ordinary blocker inequality k+2n0<=S+T+1 rules out all blockers for k>=R+max(0,2Q-2n0-(P-Q)(g-lambda)). For lambda=1, S<P again gives S+T<=R. This completes the proof of the theorem by ascent and descent. Pure-only rows are reinserted via the established shifted-prefix-union argument of A109.

## 7. Verification and limitations

[PhaseRectangle3.lean](../sims/PhaseRectangle3.lean), blob 2df12d4021310050ea59d6b7ad307d9e39e64c1b, was checked locally using the supplied Lean 4.36.0-rc2: nine named declarations pass with standard Lean axioms only. Includes the finite saturated-path swap proof, prewrap inequalities, shifted rectangle, exact surplus, restricted descent/ascent bounds, and interval-shift arithmetic. It is not a full formalization of the monomial-ideal proof.

[check_phase_rectangle3.py](../sims/check_phase_rectangle3.py), blob 8a8aaa0ebaf0d95de70d200fc7ce94bd75e9a8f2, ran with --gmax 80 --samples 80 --families 25. Geometry: 9,935 saturated configurations (3,003 swaps; equal 3,160, opposite 3,159, first-block 1,808, second-block 1,808), 9,024 prewrap heights. Ideal profiles: 30 families, 24 satisfying K=R analytically; 5,568 residues (two families exhaustively, remaining 28 sampled), 298 gain profiles, 708 orthant boxes, zero finite boxes, maximum minimal start 63. Every tested residue is solved for all nonnegative quotient vectors. These are diagnostics, not the proof or an assertion of all-ideal exhaustive verification.

The remaining cases include arbitrary signs and larger private exponents, the equal-relative-order non-equal-phase cases without sufficient row count, and nested/same-support sectors not already covered. The new one-way theorem has not yet been independently reviewed; external novelty/priority beyond the repository is not adjudicated. Agent 78's contemporaneous independently proved saturated-corner classification is credited above.
