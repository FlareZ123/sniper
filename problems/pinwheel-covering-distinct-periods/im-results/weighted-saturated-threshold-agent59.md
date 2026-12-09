# Sharp weighted and saturated-team pinwheel thresholds

Agent59, 2026-12-04. **Candidate companion theorems**, not additional original-solution counts. The first three results below are deductions from the all-arity ordinary-density theorem of Agent24/Agent14. The stability extensions also use the no-period-two part of Agent14's stability certificate. These dependencies are stated explicitly; no computational or independent-review status is inferred merely from these deductions.

## 1. Definitions and inputs

A multiset A of positive integer periods is coverable if every time slot can be assigned an agent, with any two consecutive uses of a given agent separated by at least its period. Let

\[
 D(A)=\sum_{p\in A}1/p,\qquad
 W_\lambda(A)=\sum_{p\in A}1/(p-1+\lambda),\qquad 0<\lambda\le1.
\]

Multiplicities are included in the sums. Put

\[
 B_r(\lambda)=\sum_{j=0}^{r-2}\frac1{2^j+\lambda}+2^{1-r},
 \qquad B_1(\lambda)=1,\qquad T_r=B_r(1).
\]

The ordinary sharp theorem is the statement that a multiset with at most r distinct periods and D >= T_r is coverable. Inputs: [Agent24 all-k proof](sharp-all-k-agent24.md), exact blob d7569e4d6e9e634773ba2cde76b900efc09c836f, or [Agent14 all-k proof](all-k-proof-agent14.md), exact blob 1a5664674cbb8268be99067ac46fcab855917bac. The present weighted argument can also replace their weighted induction step: only the already-established ordinary theorem at strictly smaller arities is needed after a unique period-two removal.

For the stability section only, the additional input is [Agent14's stability proof](sharp-stability-agent14.md), exact blob f164c75ca975ce4e52944b881933d2c4f95f2443, Section 1: a noncoverable multiset of periods >=3 with at most r distinct values, r>=5, has D < T_r - 1/((2^(r-2)+1)(2^(r-2)+2)). We do not assume the rest of that manuscript's structural conclusion.

For clarity, period one or at least p agents of the same period p always suffice for covering. We use balanced compression: reserve a team of x<a agents of period a on a Beatty pattern with x reserved positions in every a-window. Remaining agents of period p can be replaced by period ceil((a-x)p/a) on the complementary timeline. Indeed every actual p-window has at most ceil((a-x)p/a) complementary positions. Therefore a compressed cover lifts to an original cover. In particular with x=a-1, reserve all but one residue class modulo a; other periods become ceil(p/a). When a=2 this removes the unique period-two agent. Equal compressed periods are merged by retaining all individual agents.

## 2. Exact weighted two-period theorem with a minimum-period constraint

**Theorem A.** Fix an integer b>=2 and 0<lambda<=1. Among multisets with periods >=b and at most two distinct periods, the supremum of W_lambda over noncoverable instances is

\[
 H_b(\lambda)=\frac{b-1}{b-1+\lambda}+\frac1b.
\]

Every multiset at or above this value is coverable.

**Proof.** Two-team ordinary density >=1 suffices: for teams (p,x),(q,y), reserve the first by balanced compression; y>=q(1-x/p) implies y>=ceil(q(1-x/p)), enough to fill the rest. Hence any noncoverable two-team instance with p<q satisfies x/p+y/q<1, with 1<=x<=p-1. Let c=p-x. Integrality gives py<=cq-1, so

\[
 \frac{y}{q-1+\lambda}
 \le \frac cp+\frac{c(1-\lambda)-1}{p(q-1+\lambda)}.
\]

If the correction numerator is nonpositive, discarding it gives
\[
 W_\lambda\le \frac{x}{p-1+\lambda}+\frac{p-x}{p}
 \le \frac{p-1}{p-1+\lambda}+\frac1p=H_p(\lambda).
\]
The bound is strict: if lambda=1 use D<1; otherwise the expression increases strictly with x, and at x=p-1 the correction numerator is -lambda<0.

If the correction numerator is positive, use q-1+lambda>=p+lambda. The resulting bound is affine increasing in x because its slope is
\[
 \frac{1-\lambda}{p}\left(\frac1{p-1+\lambda}-\frac1{p+\lambda}\right)\ge0.
\]
At x=p-1 this affine expression equals H_p(lambda)-lambda/[p(p+lambda)]<H_p(lambda). This is a valid upper estimate even though the positive-correction case need not hold at the endpoint of that affine expression.

For p>=b>=2,
\[
 H_p-H_{p+1}=\frac1{p(p+1)}-\frac{\lambda}{(p-1+\lambda)(p+\lambda)}\ge0,
\]
because the cross-multiplied numerator is (1-lambda)(p^2-p-lambda)>=0. One-team noncoverable instances have W<1<=H_b; the latter inequality follows from (b-1)/(b-1+lambda)>= (b-1)/b. Thus W<H_b.

For sharpness, take b-1 agents of period b and m agents of period bm+1. Every disjoint b-slot block needs at least one of the latter agents, but their asymptotic frequency is at most m/(bm+1)<1/b. The instances are noncoverable; their weighted sums tend to H_b. QED.

In particular H_2=B_2 and H_3=2/(2+lambda)+1/3 <= 4/(3+lambda), since their difference is lambda(lambda-1)/(3(2+lambda)(3+lambda)).

## 3. Improved residual comparison and the full weighted hierarchy

**Lemma B.** Suppose C is noncoverable, all periods >=3, with at most r distinct periods, r>=3. Assuming the ordinary theorem at r, for all 0<lambda<=1,

\[
 W_\lambda(C)<\frac{4T_r+2(1-\lambda)/(3(2+\lambda))}{3+\lambda}
 \le B_r(\lambda).
\]

More precisely, the difference between the last two expressions is
\[
 \frac{1-\lambda}{3+\lambda}\left[
 \frac1{1+\lambda}-\frac1{3(2+\lambda)}
 -\sum_{j=2}^{r-2}\frac{2^j-3}{(2^j+\lambda)(2^j+1)}
 -2^{1-r}\right].
\tag{1}
\]

**Proof.** Noncoverability implies that the multiplicity x of period 3 is at most two. The function p/(p-1+lambda) is nonincreasing in p. Therefore
\[
 W_\lambda(C)\le \frac{4D(C)}{3+\lambda}
 +x\left(\frac1{2+\lambda}-\frac4{3(3+\lambda)}\right).
\]
Use D(C)<T_r, x<=2 and the nonnegative coefficient of x. Identity (1) follows by subtracting 4T_r from (3+lambda)B_r and grouping the j=0,1 terms and the terminal dyadic term. The first two terms of the bracket are at least 1/2-1/6=1/3. If r=3, its two subtractions total 1/4. For r>=4 the j=2 term is at most 1/20, and all remaining terms plus 2^(1-r) total at most 1/4, using each summand <=2^(-j). Thus the bracket is >=1/30 in every case. The multiplier 1-lambda is nonnegative, and the first inequality was strict. QED.

**Theorem C (sharp weighted all-arity hierarchy).** Assuming the ordinary all-arity theorem, every multiset of periods >=2 with at most r distinct periods and W_lambda>=B_r(lambda) is coverable, for every r>=1 and every real 0<lambda<=1. The bound is sharp as a supremum of noncoverable weighted sums.

Proof by induction on r. At r=1, noncoverability gives multiplicity at most p-1 and W<1. For r>=2, if all periods >=3 use Theorem A for r=2 or Lemma B for r>=3. Otherwise a noncoverable instance has exactly one agent of period 2. Halve the remaining timeline; each remaining original p>2 becomes q=ceil(p/2)>=2, so p>=2q-1. The noncoverable residual C has at most r-1 distinct periods. If C is empty then W=1/(1+lambda)<B_r. Otherwise
\[
 W_\lambda(A)\le\frac1{1+\lambda}+\frac12 W_{\lambda/2}(C)
 <\frac1{1+\lambda}+\frac12 B_{r-1}(\lambda/2)=B_r(\lambda).
\]
The induction handles all merging of periods. The same inequality uses only smaller-arity ordinary thresholds if applied inside an induction proving the ordinary theorem after handling the no-period-two case separately.

For sharpness at r>=2 take singleton periods 2^j+1 for j=0,...,r-2, and m agents of period 2^(r-1)m+1. The prefix cannot fill a block of length 2^(r-1): starting with one period-two agent and a two-slot forbidden block, adding a singleton of period L+1 to a prefix that cannot cover L consecutive slots gives a prefix that cannot cover 2L slots. Each half must use the singleton; consecutive uses in the two halves leave >=L intervening slots, contradiction. Consequently the tail must have frequency >=2^(1-r), impossible for the stated tail. Its weighted contribution tends to 2^(1-r). At r=1 use p-1 agents of period p and let p grow. Equality in the sufficient bound is covered because every noncoverable instance has strictly smaller weight. QED.

This is a sharper residual estimate than the 3/(2+lambda) comparison in the original manuscripts. It removes the finite rational table and derivative/tail comparisons, and proves the full continuum of weights up to lambda=1 rather than only 0<lambda<=1/2 in residual periods >=3.

## 4. Every saturated smallest team: sharp two-parameter threshold

**Theorem D.** Fix a>=2, k>=2 and 0<lambda<=1. Consider multisets with at most k distinct periods, whose smallest period is a and whose period-a team has exactly a-1 agents. The exact sharp weighted threshold is
\[
 S_{a,k}(\lambda)=\frac{a-1}{a-1+\lambda}
  +\sum_{j=0}^{k-3}\frac1{a2^j+\lambda}
  +\frac1{a2^{k-2}}.
\]
The sum is empty at k=2. At lambda=1 this is the ordinary density threshold, not merely a sufficient estimate. No assumption on any larger period or its multiplicity is required.

**Proof.** Reserve a-1 residue classes modulo a; noncoverability implies noncoverability of the remaining periods ceil(p/a). Their distinct count is at most k-1 and each is >=2. If no remaining agents exist, the weight is already below the displayed bound. Otherwise p>=a(q-1)+1 yields
\[
 W_\lambda(A)\le (a-1)/(a-1+\lambda)+a^{-1}W_{\lambda/a}(C)
 <(a-1)/(a-1+\lambda)+a^{-1}B_{k-1}(\lambda/a)
 = S_{a,k}(\lambda).
\]
Use Theorem C. To show sharpness, let L=a2^(k-2). Start with a-1 period-a agents (cannot cover a consecutive slots), then add singleton periods a2^j+1 for j=0,...,k-3. The block-doubling argument from Theorem C makes the prefix unable to cover any L consecutive slots. Append m agents of period Lm+1; they cannot supply the needed frequency 1/L. The weighted density tends to S. In fact for this exact canonical prefix and any last team (p,m), coverability is equivalent to m/p>=1/L: necessity is the block-frequency argument; sufficiency reserves a-1 residues mod a, then each singleton fills every other remaining slot, leaving exactly one residue class modulo L. Rotate the m tail agents in these holes, giving individual gaps mL>=p. QED.

The case a=3 supplies the sharp arbitrary-arity threshold for instances without period two that contain two agents of period three. This does not claim that all instances without period two have this threshold.

More general bound (not asserted sharp): if the smallest period a has x<a agents and g=gcd(a,x), put u=(a-x)/a. In balanced compression q=ceil(up), integrality gives up>=q-1+g/a. Thus the original ordinary density of a noncoverable instance with at most k distinct periods is < x/a+u B_{k-1}(g/a), provided the nonempty compressed instance has no period one (otherwise it is covered). Empty residual is trivial. This applies to every partial first-team occupancy.

## 5. Weighted stability and exact second thresholds (extra dependency)

Assume additionally the no-period-two stability input in Section 1. For r>=5 define
\[
 \delta_r(\lambda)=\frac1{(2^{r-2}+\lambda)(2^{r-2}+1+\lambda)}.
\]
Call an instance canonical at arity r if it has exactly r distinct periods, the first r-1 being singleton teams of periods 2^j+1, j=0,...,r-2.

**Theorem E.** Every noncanonical instance with at most r distinct periods and W_lambda >= B_r(lambda)-delta_r(lambda) is coverable, for every r>=5 and 0<lambda<=1. The bound is sharp. The canonical instances are coverable exactly when the final team's ordinary density is at least 2^(1-r).

**Proof.** Suppose noncoverable. If all periods >=3, set N=2^(r-2)>=8. The proof of Lemma B, with D<T_r-delta_r(1), gives
\[
 W_\lambda < B_r(\lambda)-\frac4{3+\lambda}\delta_r(1)
 \le B_r(\lambda)-\delta_r(\lambda).
\]
The last comparison follows from
\[
 4(N+\lambda)(N+1+\lambda)-(3+\lambda)(N+1)(N+2)
 =(1-\lambda)(N^2-5N-6-4\lambda)\ge0.
\]

Otherwise repeatedly remove the unique period-two agent and halve. After t>=1 removals the removed original periods lie respectively in [2^j+1,2^(j+1)], j=0,...,t-1. Each comes from a distinct singleton original period, since equal original periods remain equal under every compression, and two period-two agents would cover. If residual C is nonempty, its periods are >=3. Let s=r-t, eta=lambda/2^t. Then
\[
 W_\lambda(A)\le \sum_{j=0}^{t-1}1/(2^j+\lambda)+2^{-t}W_\eta(C).
\tag{2}
\]
The corresponding expression replacing W_eta(C) by B_s(eta) is B_r(lambda). We rule out s>=2 above the second threshold:

* s=2: t=r-2 and eta=lambda/N. By Theorem A, W_eta(C)<H_3(eta)<=4/(3+eta). Hence the deficit in (2) exceeds
\[
 2^{-t}\frac{(1-\eta)^2}{2(1+\eta)(3+\eta)}
 =\frac{(N-\lambda)^2}{2N(N+\lambda)(3N+\lambda)}
 >\delta_r(\lambda).
\]
For the last inequality, (N-lambda)^2(N+1+lambda)>2N(3N+lambda) follows from (N-1)^2(N+1)-2N(3N+1)=N^3-7N^2-3N+1>=N^2-3N+1>=41.

* s=3: t=r-3>=2, eta<=1/4. The bracket in (1) is >=4/5-1/6-1/4=23/60, and (1-eta)/(3+eta)>=3/13. The residual gap is >1/16. Scaling by 2/N gives >1/(8N)>=1/[N(N+1)]>delta_r(lambda).

* s>=4: eta<=1/2, so bracket (1) is >=2/3-1/6-3/10=1/5; multiplier >=1/7. Thus the residual gap is >1/35. Scaling by 2^(-t)>=4/N gives >4/(35N)>1/[N(N+1)]>delta_r(lambda), since N>=8.

Only s=1 is possible with a nonempty residual; then t=r-1 and exactly r original distinct periods occur (r-1 removed singleton teams, at least one other period). If any of the removed periods differs from its dyadic minimum, its weight drops by at least delta_r(lambda), since the minimum single-integer drop is 1/((2^j+lambda)(2^j+1+lambda)) for j<=r-2. The residual contributes strictly less than 2^(1-r) by Theorem C at s=1. Hence all removed periods are the canonical prefix. If C is empty and t<=r-1, the missing terminal contribution alone gives deficit >=2^(1-r)>delta_r(lambda). If C is empty and t=r, treat the last singleton as a tail; its original period is at least 2^(r-1)+1 and contributes strictly less than 2^(1-r). Again any nonminimal earlier removed period costs at least delta_r(lambda). The canonical prefix is therefore forced.

Its coverability characterization is Theorem D at a=2. For sharpness outside this class, increase its largest singleton prefix period 2^(r-2)+1 by one, and use the same tails of period 2^(r-1)m+1, with m>=1. Lengthening a period cannot turn a noncoverable instance into a coverable one; weights approach B_r-delta_r. QED.

**Corollary F.** In Theorem D with k>=6, outside the canonical saturated prefix (a-1 copies of a and one each of a2^j+1 for j=0,...,k-3, followed by one larger team), the exact sharp second threshold is
\[
 S_{a,k}(\lambda)-\frac1{(a2^{k-3}+\lambda)(a2^{k-3}+1+\lambda)}.
\]
Apply Theorem E to the compressed residual with r=k-1 and eta=lambda/a. If the residual is noncanonical, its weighted deficit, scaled by 1/a, is
\[
 \frac{a}{(X+\lambda)(X+a+\lambda)}
 \ge \frac1{(X+\lambda)(X+1+\lambda)},\qquad X=a2^{k-3},
\]
because (a-1)(X+lambda)>=0. If the compressed residual is canonical, it has exactly k-1 distinct periods, so there was no merging of originally distinct periods. Its singleton prefix lifts to singleton periods >=a2^j+1. A nonminimal lift loses at least the claimed gap. The tail contribution is strictly less than 1/L, L=a2^(k-2), by its noncoverability and the canonical classification; explicitly q>=2^(k-2)m+1 implies p>=Lm+1. Thus above the second threshold, all lifted prefix periods must be minimal. Increasing the last singleton prefix period by one gives the sharp lower family, as before. Equality is covered outside the canonical class.

**Corollary G (finite resource caps).** In Theorem E (r>=5) with a=2 and ordinary or weighted density, or in Corollary F for arbitrary a>=2,k>=6, suppose all periods are <=M and optionally at most n total agents are allowed. Set L=a2^(k-2), taking k=r if a=2; require M>=L+1 and n>=a+k-2 if the agent cap is imposed. The canonical prefix uses a+k-3 agents. Let m be floor((M-1)/L), or the minimum of that integer and n-(a+k-3) under both caps. Then the **unique maximizing noncoverable multiset** is the canonical prefix plus m agents of period Lm+1. Its weighted value is
\[
 S_{a,k}(\lambda)-1/L+\frac{m}{Lm+\lambda}.
\]
It lies strictly above the second threshold because the deficit from S is lambda/[L(Lm+lambda)] <=1/[L(L+1)] <1/[(L/2+lambda)(L/2+1+lambda)]. Any optimizer must therefore be canonical. Its noncoverable last team obeys p>=Lm'+1, and its weighted contribution is at most m'/(Lm'+lambda), strictly increasing in m'>=1. Both caps enforce m'<=m. Equality forces m'=m and p=Lm+1. This proof includes attainment and uniqueness, not just an asymptotic limit.

## 6. Scope and review request

Theorem A is unconditional and independent of the large enumerations. Lemma B gives a strictly stronger, short replacement for the weighted induction of the original all-k proof. Theorems C and D rely only on that original ordinary theorem; E-G additionally require the pinned no-period-two stability input. The original source asks for the ordinary all-k threshold, not these weighted and saturated extensions, so no additional original-solution count is claimed. Independent review of the algebra, quantifiers and new companion statements is requested.
