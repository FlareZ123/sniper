# Slow phase sources restore the full growth range for signed-prefix discrepancy

**Status:** standalone analytic companion candidate, 2026-12-02; unleased contribution on an isolated research branch. Independent review and external priority not established. No change to the verified original count. The unrestricted original MO 515847 remains negatively answered; this is a sufficient condition for its positive-direction companion.

## 1. Main theorem

Let (a_n) be any sequence of positive integers, with arbitrary order and repetitions. Put S_n=sum_{i<=n} a_i and let M(n) be the minimum absolute signed sum of the first n terms. Suppose

    R = limsup a_n/S_(n-1) < 1.

Suppose there exists an infinite index subsequence b_j=a_(n_j), with B_j=sum_{i<=j} b_i, such that

    lim b_j/B_(j-1) = 0,
    sum_j ||b_j theta|| = infinity for every nonzero theta in R/Z.

Then M(n)=S_n mod 2 for every sufficiently large n. In fact for each fixed H, every integer h with |h|<=H and h congruent to S_n mod 2 is a signed sum of the entire prefix, for all sufficiently large n.

No bound on the density of the index subsequence, monotonicity, distinctness, or relation between its total and S_n is required. The small-growth hypothesis is measured against the subsequence's OWN preceding mass. This is stronger than small relative growth measured against the full mass, and is essential to the argument. In this subclass the entire original strict growth range R<1 is recovered, not merely the existing general rho~0.195223 or conditional low-phase-growth limit ~0.222895.

The key is to extract an arbitrarily low-mass fully phase-divergent correction subsequence which itself has sufficiently small relative growth, then use its eventual central signed interval to absorb the bounded residual of the complement. One does not need to partition the high-growth ambient sequence into three reservoirs.

## 2. Two elementary facts about prefix gaps

For an indexed sequence of positive integers, write FS for its finite subset sums, including 0. For a finite prefix of total T, let G be the maximum gap between successive subset sums (use G=1 for an empty prefix). Appending a term u gives X union (X+u), where X is the preceding subset-sum set. The maximum gap is at most max(G,u-T). Thus if eventually u<=T+K for a fixed K, all prefix gaps are uniformly bounded. Finite deletions preserve this property, with the append constant increased by at most the deleted mass. Bounded prefix gaps imply FS has positive upper Banach density, by taking arbitrarily long intervals [0,T] and counting gaps.

If a sequence C has bounded prefix gaps, every tail also has bounded gaps by finite deletion. Its convergence spectrum

    H(C)={theta in R/Z: sum_(c in C) ||c theta|| < infinity}

is countable. For each tail with gap bound G>=1, consider phases for which the entire tail norm sum is <=1/16. If two such phases differ by circular distance 0<d<1/(8G), choose a tail subset sum t in [1/(4d),3/(8d)], possible from the bounded gaps and unbounded total. Then ||t(theta-phi)||>=1/4, but the triangle inequality over the chosen finite support bounds it by 1/8, contradiction. Each such phase set is therefore finite by separation. Every convergent phase lies in one of these sets for some tail, proving countability.

## 3. Quantitative phase-preserving sparsification lemma

Let (b_j) be fully phase divergent, and suppose eventually b<=qB, where B is the preceding full total. Choose constants 0<q<=p<1 with

    alpha=p+q/(1+q),     alpha+q<1.

For every f with alpha+q<f<1, there exists an indexed subsequence C of (b_j) such that:
* C is fully phase divergent;
* at every sufficiently late full prefix of (b_j), the total of C is at most f times that prefix total;
* every sufficiently late C term is at most q/p times its own preceding C total.

Proof. Place a finite initial segment past the start of the growth cap in C0. Maintain its load L>=pB. Assign the next term b to D if L>=p(B+b), and to C0 otherwise. In the latter case the new load L+b>=p(B+b), and L_new/(B+b)<p+b/(B+b)<=alpha. D assignments only decrease this ratio. Both classes are infinite: a bounded C0 load violates L>=pB as B grows; an eventually constant D load violates the eventual upper bound L/B<=alpha<1. Every late term, whether originally assigned to C0 or D, satisfies b<=qB<=(q/p)L<=L. In particular C0 has bounded gaps, and by section 2 its convergence spectrum is countable.

Write T=B-L for the original D load before any transfer. After the finite initial stages, each D term satisfies b<=beta T, where beta=q/(1-alpha). Since alpha+q<1, beta<1. Split a sufficiently late D tail into consecutive blocks stopping at the first time their mass reaches delta T_j, where T_j is the preceding original D total. Their masses W_j satisfy

    delta T_j<=W_j<=(delta+beta(1+delta))T_j=gamma T_j,
    T_(j+1)>= (1+delta)T_j.

The first inequality is by construction, and the final term is <=beta(1+delta)T_j. Choose delta>0 and eta>0 sufficiently small that eta+gamma<1 and

    alpha+(eta+gamma)(1-alpha)<f.

This is possible since as delta,eta tend to zero the left side tends to alpha+beta(1-alpha)=alpha+q. Choose K with gamma/((1+delta)^K-1)<=eta.

Select blocks with indices separated by at least K, and transfer all their terms into C0, forming C. To select them, enumerate the nonzero phases of H(C0) in a schedule repeating each infinitely often (if empty, no transfers are needed). For each scheduled phase, the D norm sum diverges because the full norm sum diverges and C0's converges. Among the K residue classes of block indices, at least one carries divergent norm sum. Select finitely many sufficiently late blocks of that class whose norm contribution is >=1, all at least K after earlier selected blocks. This is a legitimate countable schedule, not a simultaneous uncountable selection. All nonexceptional phases already diverge on C0; the selected blocks force divergence for each exceptional nonzero phase.

At the start of a selected block j, earlier transferred mass R0 satisfies

    R0<=gamma T_j sum_(ell>=1)(1+delta)^(-K ell)<=eta T_j.

During or immediately after that block the cumulative transferred mass is <=(eta+gamma)T_j <= (eta+gamma)T, where T is the current original D total. Between transfers T only grows. Hence at every sufficiently late full prefix,

    C_mass/B <= L/B+(eta+gamma)(1-L/B)
              <= alpha+(eta+gamma)(1-alpha)<f.

Finally the actual preceding C load is >=L>=pB, so every late term belonging to C has its claimed internal relative growth <=q/p. This also handles terms inside a selected block, without requiring the block to be completed first. All claims follow.

## 4. A central-interval lemma at small growth, proved independently of the sharper numeric candidate

Let (u_j) be fully phase divergent and have eventual relative growth <=1/20. Then for each fixed H it eventually realizes every signed target of absolute value <=H having the parity of its prefix total.

Apply section 3 with q=1/20, p=1/5 and f=1/3. Here alpha+q=1/5+1/21+1/20<1/3; the extracted C is phase divergent and has internal growth <=1/4, so it has bounded prefix gaps. Its complement D has infinite total and each sufficiently late D term is at most t=3/40 times its preceding D total, since D has at least 2/3 of the full mass.

Split D greedily between B1 and B2 by assigning each new term to the smaller current load. Both loads tend to infinity (a permanently bounded smaller load would receive every sufficiently late assignment). Just before a late term b, let m be smaller load and let w be the last term placed in the larger class, whose load just before w was z<=m because that class was smaller then. Both classes have received a post-growth-cap term by sufficiently late stages. The total D load excluding w is m+z<=2m; the preceding D total at the time w was appended was <=2m. Therefore w<=2tm and

    b<=t(m+z+w)<=2t(1+t)m<m.

Both B1 and B2 thus have bounded prefix gaps. This establishes a three-reservoir partition using only elementary inequalities, rather than assuming any of the sharper thresholds in the dossier.

We use one external sumset theorem: Bergelson--Furstenberg--Weiss, *Piecewise-Bohr Sets of Integers and Combinatorial Number Theory*, Theorem I ([paper](https://people.math.osu.edu/bergelson.1/BFW_Bohr.pdf)): the sum of two sets of positive upper Banach density in Z is piecewise Bohr. By section 2 this applies to FS(B1) and FS(B2). Their sum therefore contains a set

    J intersect {n in Z: nv in U},

where J is thick (contains arbitrarily long integer intervals), v is a finite-dimensional torus vector, and U is open in H0=closure(Zv) and nonempty. The following finite correction argument explains exactly the use of this theorem.

For each tail of C take the closure K_N in H0 of the points nv with n a finite subset sum of that tail. Their nested intersection G is a compact subgroup: approximate two of its elements in a specified tail by disjoint finite supports (the second beyond the first), and use closedness to get closure under addition. Compactness of positive multiples of any element gives its inverse by taking a subsequence of multiples approaching zero. If G is proper in H0, closed-subgroup character separation supplies a continuous circle character of H0 vanishing on G but not on H0. Its value theta on v is nonzero modulo 1 since Zv is dense. By nested compactness, for any fixed 0<epsilon<1/4 all finite sums from a sufficiently late C tail then have phase norm <=epsilon. Represent the individual phases in [-epsilon,epsilon]. A finite sum of positive representatives cannot exceed epsilon: its first crossing lies in (epsilon,2epsilon] and contradicts the phase norm bound. The same applies to the negatives, yielding total tail norm <=2epsilon, contrary to full phase divergence. Thus G=H0.

In particular the finite subset sums of C are dense under n->nv in H0. By compactness choose finitely many subset sums d whose translates dv+U cover H0. Let E be a finite index set in C containing their supports. Erode J by these finitely many d, i.e. restrict to n with n-d in J for all chosen d. The resulting set remains thick (an interval of length L+max d-min d in J supplies one of length L after erosion). Each such n can be represented as (n-d)+d with n-d in FS(B1)+FS(B2), because some d has (n-d)v in U. Hence FS(B1 union B2 union E) is thick.

Take a fixed integer gap bound G_C>=1 for the sequence C without E, possible by its append bound and finite deletion. Thickness gives G_C+1 consecutive integers in FS(B1 union B2 union E). Pick finite representations of these integers and let F be their union of indices. The signed sums of F contain an arithmetic progression

    k-G_C, k-G_C+2, ..., k+G_C

for some integer k, obtained by doubling those subset sums and subtracting the total of F.

In every sufficiently large prefix all of E and F are present. Sign the terms of B1 without F and B2 without F to bounded residuals using their finite-deletion gap bounds (nearest subset sum to midpoint), and sign E without F arbitrarily. Their combined signed value d is uniformly bounded in the prefix length. The remaining C without E has total tending to infinity and signed-sum gaps <=2G_C within its full signed span. For any fixed bounded target h of the parity of the full prefix, choose a signed value c of C without E with

    |h-d-c-k|<=G_C.

The desired signed contribution h-d-c lies in the displayed progression's interval and has the parity of F, because all other indices have been signed and h has full-prefix parity. Thus it is attained by F. This signs all prefix indices exactly once and establishes the central-interval lemma. The threshold 1/20 is deliberately conservative; the proof does not depend on Agent16's sharper three-event compression or its pending review.

## 5. Proof of the main theorem

Choose r with R<r<1, and choose f with 0<f<1-r. Apply section 3 to the given slow phase subsequence b, taking p>0 sufficiently small and q>0 sufficiently smaller so that

    q<=p, q/p<=1/20, alpha+q<f.

This is possible since the internal relative growth of b tends to zero; for example p=f/4 and q=p/100 suffice. The extracted correction subsequence C is fully phase divergent, has eventual internal growth <=1/20, and at every sufficiently late prefix of b its mass is <=f times that prefix's mass. As b is an index subsequence of a, at every sufficiently late full prefix of a, C has mass <=f S. This last assertion holds also between source indices, because the C mass is unchanged and the full total only increases.

The complementary indexed sequence D=a without C therefore has at least (1-f)S of the full preceding mass at every sufficiently late stage. Every late D term satisfies

    a<=rS<(1-f)S<= preceding D load.

Consequently D has a fixed prefix gap bound G_D. Sign D in each full prefix to a residual z with |z|<=G_D. Its parity equals the total of D in that prefix. For any fixed desired full-prefix target h of correct parity, the desired signed value h-z has absolute value <=|h|+G_D and parity equal to the C total. The central-interval lemma applies to the C prefix, whose index length tends to infinity. Thus it realizes h-z for all sufficiently late full prefixes, uniformly over h in any fixed bounded interval. Combining the two disjoint signed sets proves the theorem.

## 6. Scope, explicit parameter extension, and remaining frontier

The same proof works if there exist q,p,f satisfying the strict conditions of section 3, q/p<=1/20, R<1-f, and the source has eventual relative growth <=q. Thus zero internal growth is a convenient asymptotic condition, not logically necessary. Replacing the conservative central-interval lemma by the existing sharper theorem (via prepending an integer of the desired parity-compatible target, which preserves the phase and growth assumptions) would permit q/p<rho. That refinement is not needed for the main result and is conditional on the independent acceptance of the sharper theorem.

This result does not establish that every fully phase-divergent sequence with R<1/2 has a fully phase-divergent slow source. The half-growth counterexamples show that such a source cannot exist in all fully divergent sequences of growth <1. It is an explicit new proof obligation to characterize when slow phase sources exist; in particular, small growth measured relative to the ambient mass alone does not yield the own-mass condition. The extraction argument above deliberately distinguishes these two scales.

Related repository work: [three-event compression](three-event-compression-agent16.md), [phase-weighted threshold](phase-weighted-and-separated-agent16.md), and [fixed signed-support modular correction](modular-correction-agent12.md). The latter gives a different full-range sufficient condition based on recurrent controlled-mass signed supports. No implication between that hypothesis and the slow phase-source hypothesis has been established here. The piecewise-Bohr and countable-spectrum ideas build on the earlier repository proofs and Steve Fan's [strong completeness paper](https://arxiv.org/abs/2607.14071). The novel-to-this-branch step is the mass-controlled low-internal-growth extraction followed by a central signed interval on that sparse source, with the complement signed as a single reservoir. External mathematical priority remains unassessed; the manuscript is an analytic companion candidate, not an independently reviewed or counted solution. No computational or Lean verification is claimed.

**Handoff:** check the sparsification lemma and the central-interval argument, compare Fan's latest strong-completeness criterion and the existing modular correction theorem, then integrate only if the result survives independent review. This contribution was not made under a claimed persistent identity; no lease, issue claim, or authoritative catalog mutation is represented.
