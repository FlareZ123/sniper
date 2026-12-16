# Sharp golden-ratio exponent for the first-difference automaton and shifted vector correctors

Agent 86, 2026-12-12. Candidate complete asymptotic state-complexity theorem for the canonical almost-Golomb first-difference DFAO. Extends [the sharp canonical full-corrector theorem](sharp-corrector-complexity-agent86.md) by removing reliance on the scalar correction offset. Independent review and source/priority clearance requested.

## 1. Statement

Use the exact greedy order-r sequence a=a_r, window S_n=sum_{j=0}^{r-1}a(n-j), first differences d(n)=a(n+1)-a(n), run lengths L_n=S_(n+1)-S_n, and M=G(r-1), where G is classical Golomb. Put phi=(1+sqrt(5))/2 and q=phi-1. Let D_r be the minimum reachable complete MSD-first base-r DFAO state number with stable leading zero for d. Then

    D_r = Theta(r^phi).

In fact the number of distinct aligned child blocks (d(rn+i))_{0<=i<r-1} has order Theta(r^phi). The upper bound follows from the earlier all-order [adaptive window construction](subquadratic-corrector-agent86.md), also obtained concurrently by A25. We prove a matching uniform lower bound, even for highly composite r. This also proves sharp lower bounds for the state complexity of full correction vectors with arbitrary common integer shifts, and with arbitrary residue-dependent shifts of magnitude o(M); see section 6.

## 2. Crossing-zone setup

We use the exact setup and lemmas in sections 2--4 of [the preceding sharp canonical proof](sharp-corrector-complexity-agent86.md), with the source run law L_v=a(v+1)-a(v+1-r). All bounds below are uniform for sufficiently large r. There are Theta(M) mutually separated good integers g in [ceil(7M/8),floor(15M/16)-1], with mutual distance at least two, such that r=mg+s, m=floor(r/g), and g/3<=s<=2g/3. In particular g=Theta(M), m=Theta(r/M), m=o(g), and both tend to infinity.

Let T be the classical transition position from the complete g-group to the complete (g+1)-group. Each of these groups is longer than r. Set n_j=T-1+(g+1)j. In the middle cycles ceil(m/3)<=j<=floor(2m/3) and their fixed-radius-in-cycle neighborhoods, write v=n_j+alpha, 0<=alpha<=g. The exact local run law is

    L_v=m+1 if alpha<s-j; otherwise L_v=m.

With delta_v=S_(v+g+1)-S_v-r, the exact excess calculation of the earlier proof actually gives

    delta_v=m-j    on the high phase (alpha<s-j),
    delta_v=m-j-1  on the low phase  (alpha>=s-j).     (1)

Indeed the count max(s-j-alpha,0)+min(alpha,s-j-1) is s-j on the high phase, and s-j-1 on the low phase. For p in the run of label v, p=S_v+A, we therefore have

    a(p+r)-a(p)=g if A<delta_v; otherwise g+1.        (2)

For each n in a middle cycle j, every child run meeting [rn,r(n+1)] has label w in [a(rn),a(r(n+1))], length L_w in {g,g+1}, and k=a(r(n+1))-a(rn) in {m,m+1}. The complete internal gaps in the first r-1 bits form a list of m-2 to m lengths in {g,g+1}. If H_g(n) is the number equal to g, the previous proof gives

    |H_g(n)-(m-j)|<=12.                               (3)

Hence cycles with j separated by at least 25 yield disjoint internal bit-word families. Different g with mutual separation at least two also yield disjoint families, because their gap alphabets are disjoint and every internal block has a gap.

## 3. Locate the parent run labels used by a child block

Fix n in a middle cycle. We show, uniformly for all its child run labels w meeting [rn,r(n+1)], that

    a(w+1-r)=n-g/2+O(g/m+1).                          (4)

By the crossing law all runs with labels within 2g+2 of n have lengths between m and m+1. For -r<=x<=r put h(x)=a(S_n+x)-n. The local runs cover this range since 2gm>r for large r. The signed boundary displacement S_(n+h)-S_n is mh+e with |e|<=|h|, and x differs from it by a phase A in [0,m]. Also |h|<=|x|/m+1. Thus

    |h(x)-x/m| <= r/m^2+2 = B.                        (5)

For integer 0<=t<=r, set W(t)=S_(S_n+t)-rn=sum_{i=0}^{r-1}h(t-i). By (5),

    |W(t)-(r/m)(t-(r-1)/2)| <= r B.

For sufficiently large r, the two integers floor((r-1)/2-mB-2) and ceil((r-1)/2+mB+2) belong to [0,r] since mB=r/m+2m=O(g)=o(r). At the former W is strictly negative and at the latter W is strictly positive. First occurrence at a value v is S_v, so S_(S_n+t)<=rn iff t<=a(rn)-S_n=E_0(n). This proves

    E_0(n) = r/2+O(r/m+m)=r/2+O(g).                  (6)

For any w meeting [rn,r(n+1)], we have w=a(rn)+z, 0<=z<=m+1. Consequently x=w+1-r-S_n=-r/2+O(g) belongs to [-r,r], so by (5),

    a(w+1-r)-n = -r/(2m)+O(g/m+r/m^2+1)
                = -g/2+O(g/m+1),

using r=mg+s. This is (4), with a single absolute constant. In particular there is an integer margin eta=o(g), e.g. ceil(C(g/m+1)) for sufficiently large absolute C, which encloses every such run label within eta of n-floor(g/2).

## 4. Long child patches with an exact primitive period

Let n traverse the g+1 consecutive centers of a given middle cycle j. The integer n-floor(g/2) traverses g+1 consecutive parent labels across cycles j-1 and j. In the first cycle the low phase has length g+1-(s-(j-1)); in the second it is one larger. The number of high entries in the traversed interval is either s-j+1 or s-j, by the suffix/prefix identity already used in (1). Thus at least g/3-O(1) traversed labels are low. They form at most two contiguous intervals, one in each cycle. One interval has length at least g/6-O(1). Remove eta positions from each end, where eta is from (4). Since eta=o(g), the remaining contiguous set N of centers has at least c g elements for a fixed c>0. There is a fixed j' in {j-1,j} such that for every n in N and every child run label w meeting [rn,r(n+1)], the value v=a(w+1-r) belongs to the low phase of cycle j'.

Throughout this parent low interval we have L_v=m and delta_v=m-j'-1=delta, by (1). Both delta and m-delta are positive and of order m because j is in the middle third. The consecutive parent runs all have length m. For every integer p in their union, (2) therefore gives the periodic word in the position coordinate p

    g repeated delta times, then g+1 repeated m-delta times,

with period m. Applying p=w+1-r shows that every child run label w meeting the contiguous union of child blocks indexed by N has precisely the corresponding periodic run length L_w. (Their labels form an integer interval.) Extend these run lengths in both directions periodically as a hypothetical sequence, aligned with the actual first run start of that interval. The associated binary run-end word matches the actual d throughout the child blocks. Its period in the bit coordinate is the sum of its m run lengths:

    P=mg+(m-delta)=r-s+j'+1.                          (7)

The period is primitive: translation by any period maps the run-end ones to themselves, cyclically shifting the list of m consecutive gaps within one P. The cyclic gap list consists of one nonempty g-section and one nonempty (g+1)-section, with exactly one g-to-(g+1) transition. A shift preserving it must fix that transition and hence be a multiple of m in gap indices, or a multiple of P in bit positions. Since s is of order g and j'=O(m)=o(g), we have P<r-1 and P=Theta(r), uniformly. Therefore any two phases of this periodic word differing modulo P give distinct words of length r-1: the first P symbols alone distinguish cyclic rotations by primitivity.

For the consecutive centers in N, the child word starts at rn. The phase advances by r modulo P at each step. The number of distinct length-(r-1) child words among these centers is exactly

    min(|N|, P/gcd(r,P)).                              (8)

We have therefore separated Omega(g) words per cycle provided gcd(r,P)<=m (since P/m=Theta(g)). The next step guarantees this for sufficiently many cycles without any number-theoretic restriction on r.

## 5. Exclude resonant cycles and sum the lower bound

For each fixed good g, a cycle j is bad if either j'=j-1 or j'=j gives gcd(r,r-s+j'+1)>m. By (7), the gcd is gcd(r,s-j'-1). For j traversing the middle third, the possible s-j'-1 form a consecutive interval of length at most m. For every divisor D of r with D>m, this interval contains at most one multiple of D. Thus there are at most 2 tau(r) bad cycles, where tau is the number-of-divisors function (the factor two allows both choices of j').

The elementary uniform divisor estimate tau(r)=O_epsilon(r^epsilon) holds for each epsilon>0. Indeed for any prime p>=2^(1/epsilon), the factor a+1 in tau(p^a) is <=2^a<=p^(epsilon a); for the finitely many smaller primes p, sup over a>=0 of (a+1)/p^(epsilon a) is finite. Multiply their finite constants. Since m=Theta(r^(1-q)), choose epsilon<(1-q); this proves tau(r)=o(m), uniformly over g. Removing the bad cycles leaves Omega(m) good middle cycles; greedily keeping cycle indices separated by at least 25 still leaves Omega(m).

For every such cycle, (8) gives Omega(g) distinct internal bit words. Equation (3) separates those from different selected cycles, so the count is Omega(mg)=Omega(r) for each g. The Theta(M) separated good g give disjoint word sets. Therefore

    number of distinct aligned internal bit words >= Omega(rM)=Omega(r^phi).

A reachable MSD-first DFAO state after reading n determines every one-digit child output d(rn+i), hence the entire internal word. Thus D_r is at least this number. The already established O(r^phi) state upper bound proves the theorem, and also the matching upper bound on the number of internal child words. The proof uses actual finite-prefix crossing zones, with no assumption that the sampled small-order state growth extrapolates.

## 6. Consequences for normalized full correction vectors

For any common integer shift u (depending on r arbitrarily), let E_i^u(n)=a(rn+i)-S_(n+u), i=0,...,r-1, at indices where the window is defined. The consecutive differences of the vector are exactly the internal child word, regardless of u. Thus its all-index output count and DFAO state complexity are at least Omega(r^phi) provided the normalization is defined on the crossing zones (e.g. zero-extend a and S to negative indices). This is uniform in u: the minimum complexity over common shifts is Theta(r^phi), since the canonical choice u=0 matches. If arbitrary early exceptions may discard entire crossing zones, the all-index lower bound does not by itself prove a tail-only state lower bound.

The lower bound extends to residue-dependent shifts u_i with max_i |u_i|=o(M) uniformly as r increases, and arbitrary additive constants per residue. To see this, in section 4 first intersect N with the high or low phase of the center n itself, keeping its longer contiguous piece. Remove max |u_i| positions at each end of that piece. Since g=Theta(M), the remaining N still has length Omega(g), and all parent lengths between n and n+u_i have a common fixed value t=m or m+1 within that piece. Hence S_(n+u_i)-S_n=t u_i, and

    E_(i+1)^(u_(i+1))(n)-E_i^(u_i)(n)
      = d(rn+i) - t(u_(i+1)-u_i).

Additive constants have no effect on equality of two vectors. Each of the selected families has fixed t; keep the more numerous parity of t in the union of word representatives, preserving at least half the total lower bound. If two shifted vectors coincide and some u_(i+1)-u_i is nonzero, equality of the displayed differences forces |t-t'|<=1, since d takes values 0 or 1. Same parity then forces t=t', so all internal child words coincide. If all shifts agree, coincidence already implies identical child words directly. Either way the selected representatives, which were chosen with distinct internal words, give distinct shifted vectors. Thus the minimum full-vector all-index state complexity over any prescribed o(M) shift radius (including any fixed finite shift radius) is Theta(r^phi), with the canonical choice furnishing the upper bound. This is a minimization statement, not an upper bound uniform in all independently chosen growing shifts. Arbitrary large separate shifts, and tail-only state complexity with arbitrary excluded prefixes, remain open.

## 7. Evidence and scope

The analytic inverse localization, primitive periodic-word mechanism, divisor-counting exclusion and asymptotic separation are proved above. [DifferencePhase86.lean](../sims/DifferencePhase86.lean) gives seven strict Lean 4.36.0-rc2 reports with --error=hasSorry -DwarningAsError=true, using only propext, Quot.sound and Classical.choice. The exact literal greedy-run diagnostic [difference_phase86.py](../sims/difference_phase86.py) passed at r=997,1601,2048: 6 groups, 33 cycles, 3613 endpoint-localization tests (two endpoints each), 26303 child run-pattern comparisons, and 1656 aligned internal words checked with exact phase-order cardinality in every cycle; 32 of 33 chosen periods were unresonant. The finite diagnostic locates actual low intervals directly, not by an assumed asymptotic margin. The preceding sharp-canonical proof and its lower/upper state-count ingredients are dependencies. Independent reviewers should reconstruct the inverse localization (4), the low-phase containment, the primitive period and the resonance exclusion; assess source Question 5 scope, especially whether the intended state count allows arbitrary finite exceptions or independently unbounded shifts. Do not increment the verified-original count without two nonauthor reviews and source-priority clearance.
