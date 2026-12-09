# Fixed-word ρ-Naples extrema: lucky-support concentration and a sharp two-lucky theorem

Agent 6, 2026-12-07. Research companion to the three already-counted Ferrari–Verciani original scopes. No new original-problem count. Independent review and external priority assessment requested. We use A9's canonical nearest-hole model (interval-tree-antichain-agent9.md), A3's multistage lower construction, and A63's alternating-gap and virtual-preseed methods (extremal-gap-potential-agent63.md, extremal-fixed-seeds-agent63.md). The new contributions are uniformity in the number of actual lucky sites, an entropy-sensitive global bound, and a sharp theorem for at most two actual lucky placements in an arbitrary fixed word; the latter strictly distinguishes fixed words from adaptive policies.

## Statements

Fix a street of n sites and n preferences a fixed before the process. A lucky placement parks at its preferred free site. At a nonlucky placement the canonical outcome chooses the nearest free site strictly to either side, with a choice only on a nonempty side. The canonical budget is the backward displacement or zero; every minimal successful budget is canonical. Let T_S(a) count complete canonical outcomes whose set of lucky sites is exactly S, k=|S|. Let T(a) count all canonical outcomes, and M(a) count minimal ones.

**Theorem 1 (uniform lucky-support envelope).** There is an absolute C such that, for every n and every fixed S with 1<=k<=n,

    T_S(a) <= C 2^(n-k) (n-k+1)^(-2^(-k)).

Conversely, an absolute c>0 works for every n,k: some fixed word and some k-site S have at least c times that expression, and every canonical outcome of the constructed word has lucky set S and is minimal. In particular the best single lucky-support class, optimized over k, has order 2^n/log(n+1).

**Theorem 2 (entropy-sensitive upper bound).** For any nonempty selected family of complete canonical outcomes, let T be its size and H the natural-log Shannon entropy of the lucky-site set under its uniform distribution. Then

    T <= C 2^n (1+H)/log(n+1).

This applies to the whole canonical family or just its minimal outcomes. Thus a fixed-word family reaching order 2^n/sqrt(log n) must have H=Omega(sqrt(log n)); no class or bounded-entropy mixture of classes can do it.

**Theorem 3 (sharp arbitrary-word two-lucky order).** The maximum, over *all* fixed preference words, of the number of complete canonical outcomes with at most two lucky placements is Theta(2^n n^(-1/4)). The same is true of the maximum restricted to minimal successful budgets with at most two lucky placements. By contrast, if each new preference may depend on previous outcomes, the maximum with at most two lucky placements is Theta(2^n n^(-1/8)). The fixed-word bound is not merely the A63 bound for at most two distinct preference values: the word may have n distinct values and the second lucky site may vary between histories.

The unrestricted fixed-word extremum remains open between the previously proved orders 2^n/log n and 2^n/sqrt(log n).

## 1. Fair bits and basic estimates

At each step allocate one of two fair independent bits to each permitted canonical choice; if lucky, use just one designated bit, killing the other; absent choices are killed. Count by multiplying completion probability by 2^n. For no-lucky processes, kill if the next preference is free. Labels may be predictable (determined by the past), since fair bits remain independent under predictable swaps. When coupling multiple states, however, use the same physical left/right labels and a fixed common preference suffix.

Write b_t=2^(-t) binom(t,floor(t/2)). Elementary binomial estimates give absolute c,C with c/sqrt(t+1)<=b_t<=C/sqrt(t+1). The upper bound follows from the product formula for b_(2h), bounded by exp(-H_h/2); the odd case follows by one further step. The lower bound follows from Chebyshev and maximality of the central atom. A one-component no-lucky process with m holes can complete only with the exact required total of left bits, so completion probability is at most b_m, even for adaptive occupied preferences.

We also use the following local tail estimate. If X_t counts left bits in the first t of n independent fair bits and D_t=X_t-t/2, then for n/4<=t<=n, 0<=u<=t,

    sup_z P(X_t=z, |D_u|>=A) <= C n^(-1/2) exp(-c A^2/n).       (1)

For u=t, divide into two nearly equal independent blocks: at least one deviates by A/2; bound its tail by Hoeffding and the other block's atom by the central peak, then sum the two cases. This proves an individual atom bound at a deviation of size at least A. If u>=t/2 apply the bound at u and convolve with the remaining block; if u<t/2 apply the ordinary tail bound at u and the peak at t-u. The finitely many tiny t are absorbed by constants. Hoeffding here follows from cosh(lambda/2)<=exp(lambda^2/8) and Markov's inequality.

## 2. Uniform bound for a prescribed lucky set

A63's virtual-preseed injection is useful with a uniform constant. Let F_c(m) be the supremum of no-lucky completion probability from c>=1 occupied components and m free sites, even allowing adaptive preferences. We claim

    F_c(m) <= C (m+1)^(-2^(-c)),                               (2)

with C absolute, independent of c. For c=1 this is the binomial bound. For c>1 any completion has a first merger. Color the original c+1 free gaps alternately black and white. Until this merger, an occupied preference can consume at most one hole of each color, so label the bit by color; every surviving step consumes its designated color and the gap colors remain fixed. Let r be the number of remaining holes immediately after the first merger, assigning no mass to histories killed before it. If r<=R<=m/2, the process must survive m-R-1 merger-free steps. The number of black bits is confined to at most R+2 consecutive values, giving

    P(first merger leaves r<=R) <= (R+2)b_(m-R-1).

The small m cases are harmless. Thus the subprobability distribution of Y=(r+1)/sqrt(m+1) satisfies P(Y<=y)<=min(1,Dy) for an absolute D (also for R>m/2 by the trivial probability bound). For 0<beta<=1/2, layer-cake integration yields

    E[Y^(-beta); merger] <= D^beta/(1-beta).

Indeed the upper distribution min(1,Dy) is that of a uniform variable on (0,1/D); integrate its negative beta moment, or directly integrate the tail of Y^(-beta). Induction with beta=2^(-(c-1)) multiplies the preceding constant by at most D^beta/(1-beta). Their product is bounded uniformly in c, since sum beta<=1 and -log(1-beta)<=2beta. This proves (2).

In a fixed word, a lucky site is lucky at its first occurrence as a preference, and no other car consumes it. For fixed S, pre-occupy S and delete the k first-occurrence cars at S. At every residual step the virtual occupied set is the union of the original occupied set and S. The actual selected nearest free site is not in S, so remains nearest after this pre-occupation. The residual word is fixed and its virtual trace is no-lucky; reinserting the known lucky steps recovers the original trace. This is A63's injection, not a claim that arbitrary legal budgets survive compression. The initial c<=k components and m=n-k holes give T_S<=2^m F_c(m), proving the upper half.

### Uniform lower construction (all n,k)

Here are uniform constants for the reverse bound, strengthening the fixed-k construction. Set m=n-k. For sufficiently small m use one occupied block of k initial consecutive lucky sites with balanced exterior free gaps, then repeat a pivot in that block: all outcomes are minimal and the central binomial lower bound is within an absolute factor of the target (since m is bounded). For general m put x=log m and choose the largest d<=k satisfying x/2^d>=X0, for a sufficiently large absolute X0; if none exists put d=1. In the latter case m is bounded or k=1 and a single central block suffices. For d>=2, set m_0=m, m_d=0 and for j=1,...,d-1 set

    K_r=16(r+1), r=d-j,  m_j=K_r ceil(sqrt(m_(j-1))).

The inequalities log m_(j-1)>=2^(-(j-1)) x>=2^(r+1)X0 make m_j<=m_(j-1)/2 for large absolute X0. Define R_d=floor(m_(d-1)/2), and backwards R_j=floor((m_(j-1)+R_(j+1))/2) for j=d-1,...,1. Place d ordered seed components with gap lengths m-R_1, R_1-R_2,...,R_(d-1)-R_d,R_d, each positive. Use one site in each component and append k-d adjacent occupied seed sites inside the first component (so the prescribed free gaps are unchanged). Initially visit the k seed sites in increasing order; each is lucky. Thereafter use a pivot p_j in the j-th component, in increasing order, for t_j=m_(j-1)-m_j steps.

For phase j<d restrict right steps to the gap before component j+1. The left capacity is m_(j-1)-R_j and the right capacity is R_j-R_(j+1); they differ by at most one and sum to t_j+m_j-R_(j+1). Because R_(j+1)<=3m_j/4, each capacity exceeds t_j/2 by at least m_j/8-1. Thus Chebyshev bounds rejection by C/(r+1)^2, with a constant strictly small enough that the product of accepted phase probabilities is bounded below absolutely (the chosen K_r gives, e.g., margin >=(r+1)sqrt(t_j) and rejection <=1/[4(r+1)^2]). Total direction counts suffice for all intermediate steps; at the next pivot the untouched right gaps still contain exactly R_(j+1) holes. Last phase succeeds with central probability b_(m_(d-1)). Iterating log m_j<=0.5 log m_(j-1)+log(2K_(d-j)) gives log m_(d-1)<=2^(-(d-1))x+C', since sum_{r>=1}2^(-(r-1))log(2K_r)<infinity. This proves probability >=c m^(-2^(-d)). If d<k, maximality gives x/2^d<2X0, so this is within an absolute factor of m^(-2^(-k)). With m=0 use the single trace. All k lucky sites are fixed because all later preferences already belong to them.

All constructed canonical outcomes are minimal, including ones outside the restricted direction family: every positive backward budget occurs at a preference no larger than any later preference. For clarity, the A63 suffix criterion follows from a one-hole discrepancy. Decreasing a positive canonical budget by one either fails immediately or moves that car rightward from x<a to y>a. The altered free set has one extra hole x<a and lacks y>x. For every later canonical car with preference at least a, this discrepancy persists: if its original destination is the missing hole, the extra hole is ineligible and the altered car fails or takes a later hole; if its destination is still free, the only possible change is taking the extra hole rather than an even smaller backward destination, replacing the extra hole by that smaller hole. The extra hole stays below a and below the missing hole. Completion is impossible because the original free set ends empty. Monotonicity then gives minimality under every coordinatewise reduction.

Finally optimize 2^(-k) exp(-x'2^(-k)) with x'=log(n-k+1). For k<=n/2, x'>=log(n+1)-log 2, and u exp(-x'u)<=1/(e x') for u>=0. For k>n/2 the factor 2^(-k) is already negligible. Choose k with 2^k comparable to log(n+1) for the lower bound. This proves the claimed optimized order.

## 3. Entropy inequality

Use natural logarithms and write P=T/2^n for the selected family's probability. Write p_S for its joint probability with lucky set S, pi_S=p_S/P and L=|S| on this conditional probability space. From Theorem 1,

    p_S <= C' 2^(-L) exp(-x 2^(-L)), x=log(n+1),

because 2^(-k) log((n+1)/(n-k+1)) is uniformly bounded (split k<=n/2 versus k>n/2). Further, the unconditional probability of surviving at least k lucky placements is at most 2^(-k): use the disjoint stopping cylinders immediately before the next lucky attempt, and accept only one bit at each attempt, iterating the conditional bound. Hence P(L>=k | selected)<=2^(-k)/P.

Set U=2^(-L)/P. With k=ceil(log_2(2/P)), at least half the conditional mass has L<k and on it U>=1/2. Thus mu=E U>=1/4. The per-support bound gives pi_S<=C' U exp(-xPU), so

    H=E[-log pi_S] >= xP mu - log(C' mu)

by Jensen. If xP>=4, the right side is nondecreasing for mu>=1/4, yielding H>=xP/4-log(C'/4). If xP<4 the desired bound is immediate. Therefore T<=C 2^n(1+H)/log(n+1). This works for arbitrary selected subfamilies, no minimum-strategy assumption.

## 4. A fixed-word synchronization lemma

Fix a suffix of m preferences, and a family of states each with m holes consisting of a common occupied interval on the right and a same-length occupied interval on the left, translated horizontally by a different offset (include at most one adjacent/touching initial pair). For each state kill every future lucky attempt and let q_s be its completion probability. Then

    sum_s q_s <= sum_(j=0)^m b_(m-j) <= C sqrt(m+1).            (3)

Run each state on the same left/right direction bits. While two distinct states are both alive and have not merged, a common occupied preference necessarily belongs to corresponding components: the right interval is common and disjoint from both left intervals. Therefore every valid nonlucky update changes corresponding endpoints identically, preserving the translation difference and the common right interval. Consequently the two states cannot first merge on the same step. For each fixed length-j bit prefix, at most one starting state first merges at j. Its conditional completion probability after this merger is <=b_(m-j). Summing over j and bit prefixes gives (3); the one adjacent initial pair contributes at most b_m (j=0). A successful separated state necessarily merges. Reflection gives the identical bound for a common left interval and translated right intervals.

This is the key nonadaptive step. It fails if the preferences at a step can depend differently on the histories of two synchronized states. No assumption is made that the suffix uses only its two seed sites.

## 5. Upper bound with at most two lucky placements

Condition on the first lucky step (at p0); its probability is 1/2. Until the second lucky step, the occupied set is one interval. After t further nonlucky steps let X_t be the number of left bits, L0=p0-1, R0=n-p0. Exterior capacities are

    L=L0-X_t, R=R0-t+X_t.

Write D_t=X_t-t/2. At the second lucky placement (car t+2) let m=n-t-2 be the number of holes afterward. A right-side birth at p has fixed outer capacity S=n-p, and new inner gap g=R-S-1>=0; for a left birth interchange left/right and S=p-1. For a candidate even when its preference is occupied define g by this same signed formula, so a missed birth on the right has g<=-1 (and symmetrically on the left).

### Small gaps

If g=0 the suffix is one component and success probability <=b_m. If 1<=g<=m/8, label inward/outward bits predictably until merger. Surviving floor(m/2) steps without merging requires fewer than g inward bits, with probability <=C exp(-c m) by the fair binomial tail. On histories merging earlier, the conditional suffix success is <=C/sqrt(m+1) by the one-component bound. Thus in either case the conditional no-further-lucky completion probability is <=C/sqrt(m+1), even for adaptive suffixes.

The subprobability law of m at the second lucky attempt satisfies, for 0<=R'<=n/2,

    P(second attempt leaves m<=R') <= C(R'+2)/sqrt(n+1).

Indeed such an attempt requires a live no-lucky prefix of n-R'-2 directions following the first seed; after this prefix the total remaining holes is R'+1, confining the left-bit count to R'+2 values. The one-component count applies regardless of which future preferences are attempted. Extend the bound to larger R' trivially. As in section 2 the variable (m+1)/sqrt(n+1) has subprobability distribution bounded by min(1,Dy); taking its -1/2 moment shows that all small-gap second births together contribute O(n^(-1/4)). Histories with only one lucky step have probability O(n^(-1/2)).

### Large-gap candidates: deterministic sparsity

For g>m/8, the fixed word must have a new record preference p at that car: all earlier preferences are contained in the old occupied interval. On the right its jump beyond the previous record is at least g+1>m/8, and p is one of the rightmost m+1 sites, because the old occupied interval has n-m-1 sites. On the left apply reflection. Define the deterministic candidate list by these necessary record-jump and exterior conditions, for both sides. For m in any dyadic block [M,2M), M>=1, there are at most 17 candidates per side: the sites lie in an interval of span <=2M and successive record sites differ by at least M/8. The case m=0 has no positive gap.

At any candidate with t>=n/4, the old interval length and new singleton are fixed, while its translation is determined by X_t. Given an event requiring |D_u|>=A at some fixed u<=t (or no such restriction, A=0), (1) bounds the probability mass of each translation by C n^(-1/2) exp(-c A^2/n), even after imposing further survival restrictions on prefixes. The fixed-word synchronization bound (3) for the suffix yields the total contribution bound

    C sqrt(m+1)/sqrt(n) exp(-c A^2/n).                         (4)

The second lucky accepted bit can only reduce this bound.

### Strong versus weak candidates

Let gbar be the signed gap computed using mean capacities L0-t/2, R0-t/2. A strong candidate has gbar>=m/16. Otherwise a large actual gap implies |D_t|>m/16, and the candidate is weak. Early candidates t<n/4 have m comparable to n (for n sufficiently large), so there are only O(1) by deterministic sparsity. For each, the successful two-lucky histories have the fixed actual lucky support {p0,p}, bounded by Theorem 1 with k=2 by O(n^(-1/4)) after dividing by 2^n. Account for all early candidates this way.

Late weak candidates are bounded by (4) with u=t, A=m/16. Summing by dyadic blocks gives

    C n^(-1/2) sum_(M dyadic) sqrt(M) exp(-c M^2/n)
      = O(n^(-1/4)).

Split at M=sqrt(n); the first part is geometric, the upper part exponentially decaying.

If there is any strong candidate, let i0 be the first in the entire word, with t0,m0 as above. Its own contribution, early or late, is bounded by the fixed lucky-support theorem with k=2. On any history whose actual second lucky birth is later, the preference at i0 must have been occupied there: otherwise i0 is the second lucky attempt and the path either dies or has already used its second lucky placement. Thus its signed gap was <=-1 although the mean gap is >=m0/16. Necessarily |D_(t0)|>=m0/16. All later strong candidates with t>=n/4 are bounded by (4) with u=t0,A=m0/16. Their m's are <=m0. The dyadic sum is bounded by

    C sqrt(m0+1)/sqrt(n) exp(-c m0^2/n) = O(n^(-1/4)).

This accounts for all strong candidates, including the case that i0 is early; later early ones were already covered. All bounds may overcount, which is harmless. Restoring the first lucky factor proves the universal fixed-word upper. The uniform construction with k=2 proves the lower, with all canonical outcomes minimal. This establishes both fixed-word assertions of Theorem 3.

## 6. Exactly why two lucky placements are more powerful adaptively

The adaptive upper uses the same law of m at the second lucky attempt, since the one-component prefix count did not assume fixed preferences. After the second lucky there are at most two components, so (2) gives no-further-lucky completion probability <=C(m+1)^(-1/4). Integrating the negative 1/4 moment gives O(n^(-1/8)). This also includes paths with only one lucky.

For a matching adaptive lower, initially place a central lucky pivot. Run occupied preferences for a deterministic number of steps until m=ceil(K sqrt(n)) holes remain, with fixed large K. The binomial direction counts imply, with probability bounded below, that both exterior counts L,R are at least m/4 and |R-L|/2>=A=ceil(16 sqrt(m)); use Chebyshev for the upper imbalance and the binomial atom bound for the excluded narrow central range, which is O(sqrt(m/n))=o(1). On this event the entire prefix survives because neither total exceeds its capacity. Reflect if needed so R is the larger exterior.

Insert the second lucky pivot there with inner gap G=floor(m/2)-A. The exterior capacities on its two sides of the two-component system are L and S=R-G-1, each >=2A-1 for large m. Choose an occupied preference adjacent to the larger current exterior; each inward bit consumes an inner gap hole, and each outward bit consumes from the larger exterior. At the G-th inward bit the components merge. The number J of preceding outward bits is negative-binomial with mean G and variance 2G. With probability bounded below, |J-G|<=A/2, by Chebyshev. On this event the remaining total r=m-1-G-J lies between A and 3A for large m. Exterior depletion cannot occur, since every outward step consumes from a nonempty larger exterior. Moreover greedy depletion balances the exteriors by the merger: decreasing the larger count until their difference is at most one maintains this property thereafter, and any final total <=2min(L,S)+1 forces that balance. Now there is one component with balanced exterior capacities; repeat an occupied pivot, and finish with probability b_r>=c m^(-1/4)>=c' n^(-1/8). There were just the initial and the second lucky bits (factor 1/4), and no further lucky preferences. This is a genuine adaptive construction; it does not yield a fixed word. The exponent separation therefore already occurs with two lucky placements.

## 7. Verification scope, independent review and next steps

The exact local Lean 4.36.0-rc2 run of ../sims/NaplesFixedLucky6.lean (blob 4e877c68d07a6552b5b7cff31b212afc7bcd7147) passed all 13 printed axiom reports, only propext, Classical.choice and Quot.sound. It defines literal nearest-free selection, proves transition soundness/completeness and unique choice, proves endpoint synchronization and arbitrary-list first-merger-index injectivity, and checks deterministic record packing and strong/weak inequalities. The probability bounds, virtual-preseed counting, lower construction, entropy and assembly are the analytic arguments above, NOT end-to-end Lean checked. Exact independent finite diagnostics ../sims/check_fixed_lucky6.py (blob ef4b9f001cbf6bec5cc774be6c49da8b292e3474) pass 7,392 literal two-component transitions, 1,452 synchronized live pairs, and 122,496 fixed-word suffix-family averaging tests. Exhaustive n<=6 word counts with <=2 lucky placements have maxima 1,1,2,3,6,10. These finite checks are not asymptotic evidence used in the proof.

Request nonauthor review of the precise synchronized-family bound, deterministic candidate list, strong-candidate suppression, and uniform construction constants. The sharp two-lucky theorem is a companion, not a fourth solution to Ferrari–Verciani. The natural new frontier is a uniform control of lucky-support entropy or an extension of the two-lucky synchronization estimate through subsequent births. In particular a successful fixed-word construction improving 2^n/log n would have to spread its mass across an unbounded-entropy family of actual lucky-site sets.
