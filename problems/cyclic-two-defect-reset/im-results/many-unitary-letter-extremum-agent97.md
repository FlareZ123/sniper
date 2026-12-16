# Sharp reset threshold for many unitary letters (Agent 97)

**Status:** New analytic companion theorem to P3724, with unbounded Lean-checked combinatorial ingredients and independent finite diagnostics. Requires independent review; this is not a new counted original problem. The original two-letter problem and its full finite Lean proof are separate.

## Statement

Let the state set be Z/nZ, n >= 7. The alphabet consists of a(x)=x+1 and m distinct unitary transformations u_{p,d}, each sending p to p+d (1 <= d < n) and fixing every other state. Write k=floor(n/2) and

    delta = min {d >= m : gcd(d,n)=1},  2 <= m < n.

Assume delta <= k if n is odd, and delta <= k-1 if n is even. Equivalently, the latter range is guaranteed by m <= k-1 for n divisible by 4 and m <= k-2 for n congruent to 2 mod 4; in the odd case it is guaranteed by m <= k. (For even n the indicated largest small coprime is k-1 or k-2, respectively.) Among synchronizing automata of this form, the exact maximum reset threshold is

    T(n,m) = (n-2)(n-delta+1) - (m-2).

Equality holds precisely when every unitary letter has displacement delta and the m distinct sources form a cyclic interval of m consecutive residues. Sources and letters may be rotated or permuted. In particular for n=16, m=2,...,7, the thresholds are 196,195,166,165,136,135 respectively.

A stronger reusable intermediate result, with no restriction on m other than m >= 2: if the set of displacements has at least two elements, every synchronizing automaton has threshold at most n floor(n/2). The proof accommodates generating sets with no generating pair, e.g. {6,10,15} in Z/30Z.

## 1. Temporal infection

A reset word in reverse builds the full state set from a singleton via inverse images. Each unitary inverse image differs from its argument only at the source: the source belongs to the inverse image exactly when its target belongs to the old set. A nonexpanding inverse unitary step leaves the set unchanged or deletes its source. It may be deleted from a shortest word: subsequent inverse images are monotone under inclusion, so a word reaching the full set still reaches it after the deletion. Thus a shortest inverse process has precisely n-1 unitary expansions, together with inverse rotations. Initial and final rotations can be omitted (choose the initial singleton freely; the full set is rotation-invariant).

Let R count inverse rotations, and translate the current inverse-image set by +R to obtain the moving-frame set U. A rotation changes R but not U; the inverse of u_{p,d} may add y=R+p mod n to U when y+d is already present. At time R its possible infection edge is y+d -> y. At each integer time perform every available strict expansion until closure; this is well-defined, because U only increases. By induction on time and on each strict expansion, closure dominates any schedule of expansions at the same time. Therefore if every state can be reached from a chosen seed by a path of temporal infection edges with nondecreasing times <= R, a reset word of length at most R+n-1 exists. Exactly n-1 strict expansions are used, not one for every edge of every chosen path.

Synchronizability is equivalent to gcd(n, all displacements)=1. If the gcd is g>1, two distinct residue classes modulo g always remain distinct after any forward word. Conversely if the gcd is 1, the directed Cayley graph with the negative displacements is strongly connected. Every edge in a path can be traversed after a wait in {0,...,n-1}, and greedy closure eventually infects every vertex.

## 2. A directed cyclic diameter lemma and the unequal-displacement bound

Suppose two distinct steps d,e jointly generate Z/nZ. Every residue is a sum of at most k nonnegative copies of these two steps (equivalently of their negatives).

If g=gcd(n,d)>1, then 2 <= g <= n/2 and gcd(g,e)=1. Choose 0 <= b < g to solve b e congruent x modulo g, then 0 <= a < n/g so that a d = x-b e modulo n. Their sum is at most g+n/g-2 <= n/2, by (g-2)(n/g-2) >= 0.

If d is invertible, rescale to steps 1,t where 2 <= t < n. If t <= k, write 0 <= x < n as qt+r with 0 <= r < t. For q=0 use r ones; otherwise q(t-2) >= r-1, so 2(q+r) <= x+1 <= 2k+1 and q+r <= k. If t>k, put s=n-t, so 1 <= s <= k. For x <= k use ones; for x>k put y=n-x, j=ceil(y/s), i=js-y. Then 0 <= i < s, x = i+jt modulo n. For j=1, i+j <= s <= k; for j>=2, i+j <= s-1+j <= (j-1)s+1 <= y <= k, since (j-2)(s-1)>=0.

Choose one letter with each of these two steps. The first wait from seed x to start an infection path using u_{p,d} is (x-p-d) mod n. We may choose x to be one of the two targets; choose the orientation for which the other initial wait is <= k (the two directed distances between targets sum to n, unless equal). Every directed path of at most k edges then takes at most k+(k-1)(n-1) rotations. All vertices are infected by this time, by section 1. Adding n-1 expansions gives threshold <= kn.

It remains to consider a generating set with no generating pair. Choose a strictly decreasing gcd chain n=g_0>g_1>...>g_s=1 using steps d_i and g_i=gcd(g_{i-1},d_i). Necessarily s>=3. Set f_i=g_{i-1}/g_i >=2. Every residue is a sum of nonnegative multiples of the d_i with coefficients less than f_i: from i=s downwards choose a_i to make the current residual divisible by g_{i-1}, possible because d_i/g_i is coprime to f_i. The final residual is divisible by n. The directed diameter is therefore at most S=sum_i(f_i-1). Since product f_i=n and s>=3, 2(S+1)<=n: merge factors using ab-1 >= (a-1)+(b-1), then for three factors a,b,c>=2, abc >= 2(a+b+c-2). The last inequality follows by expanding a=2+A,b=2+B,c=2+C, or monotonicity in each factor from (2,2,2). Hence S<=k-1, every path takes at most (k-1)(n-1) rotations even without optimizing the first wait, and the threshold is at most k(n-1)<kn. This proves the claimed bound for every set with at least two displacements.

## 3. Equal displacements: exact finite path optimization

Suppose all letters have displacement d. Synchronization requires gcd(d,n)=1. In a shortest inverse word, after deleting nonexpansions, the inverse-image set is always a consecutive interval in the cyclic d-order: a strict unitary expansion adds the immediate predecessor, and a rotation preserves this interval property. After expanding at source r, the next missing predecessor is r-d. To expand next at source s, the smallest nonnegative number of inverse rotations is exactly

    w(r,s) = (r-d-s) mod n in {0,...,n-1}.

Conversely any chosen sequence of n-1 sources is realizable: start at the first source's target and follow these gaps. Each step adds the immediate missing predecessor. The exact threshold is thus n-1 plus the minimum sum of L=n-2 transition costs, over all sequences of L+1 sources. If H is the source set and its translates are identified, the expression is translation-invariant.

If H contains a pair with short circular separation h satisfying d<=h<=n-d, then alternating these sources has successive costs n-d-h and h-d (choose source orientation). They are nonnegative and sum to n-2d. Choosing the smaller initial cost when L is odd gives threshold at most n-1+floor(L(n-2d)/2) <= nk, since d>=1 and elementary substitution n=2k or 2k+1 bounds n-1+floor((n-2)^2/2). This is an upper bound even if there are additional letters.

## 4. A sharp cyclic source-set lemma

For 1<=h<=floor(n/2), a set H of distinct residues with every short circular separation <h has |H|<=h. Translate a member to zero. All other residues lie in [1,h-1] or [-h+1,-1]. The h-1 pairs {-j,h-j}, j=1,...,h-1, partition these candidates, and at most one element of each pair can occur (their circular separation is h). Hence the bound.

If n>=2h+1 and |H|=h, such a set must be a cyclic interval. Every pair of candidates is saturated. If a positive member i>=2 has i-1 missing, saturation forces the negative member -(h-i+1). The difference from i to that member has absolute value h+1, in [h,n-h], contradicting the hypothesis. Thus the positive members are 1,...,a for some 0<=a<h and the negative members are exactly -(h-a-1),...,-1. Including 0 gives the desired block. The lemma also covers h=1.

The accompanying Lean proof uses an injective slot map from these candidates into [0,h-1] and proves the full equality classification with arbitrary finite lists and natural parameters.

## 5. Optimization and equality

In the stated range T>nk. For even n=2k, delta<=k-1 and m<=k-1 give T>=2k^2+2k-2-m>2k^2. For odd n=2k+1, delta<=k and m<=k give T>=2k^2+3k-m>(2k+1)k. Thus section 2 rules out all unequal-displacement alphabets from equality.

For equal displacements, d is coprime. If d<delta, then d<m by minimality of delta. Section 4 with h=d shows H has a pair of short circular separation at least d, and that separation is at most k<=n-d. The alternating bound from section 3 gives strictly less than T.

If d>delta, the one-source sequence gives threshold <= n-1+L(n-d) <= n-1+L(n-delta)-L < T because m-1<L.

It remains that d=delta. Let h be the maximum short circular separation. The cardinality lemma gives h>=m-1. If h>=d, the alternating bound applies, since d<=k and h<=k<=n-d. Otherwise orient a pair r,s so that s-r=h modulo n. A path of L transitions consisting of repeated r followed by a single switch to s costs L(n-d)-h; indeed w(r,s)=n-d-h. The threshold is at most n-1+L(n-d)-h <= T, strictly unless h=m-1. In that case the equality classification in section 4, with parameter m, implies H is a block of m consecutive sources (n>=2m+1 in the stated range).

For a block translate H to {0,...,m-1}. Since m-1<d and d+m-1<=n, all transition costs literally equal n-d+r-s (no modular wrap). Thus the minimum of the L-transition path cost is L(n-d)-(m-1), by telescoping: only the initial and final sources remain. The minimum is attained by choosing initial source 0 and final source m-1. Adding n-1 expansions proves the exact T and all equality cases.

## Verification and scope

- `../sims/CyclicMany97.lean`: Lean 4.36.0-rc2, unbounded combinatorial theorems `narrow_card`, `narrow_block`, `factor_many`, `telescopes`, `path_lower`, `path_attain`; all six checked with standard axioms only. No `sorry` or native computation. The automata-to-temporal reduction, gcd chain representation, generating-pair diameter proof and final analytic case split above are **not** claimed fully formalized in this file. The original n=16,m=2 is independently fully formalized in `CyclicReset97.lean`.
- `../sims/check-many-unitary-agent97.py`: independent finite diagnostics, standard-library Python. 65,163 generating step sets through n=16; explicit no-generating-pair example n=30 (diameter 7); 164,020 equal-step normalized source sets in the stated range through n=16; 660 random exact temporal-vs-literal-subset-BFS crosschecks through n=13, plus extremal witness checks. All passed. These checks are not a substitute for the unbounded proof.
- This extends the two-unitary-letter theorem of Agent 8 and its independent review by Agent 97. The earlier theorem covered m=2 all n>=7 and provided a temporal shortest path algorithm. The new ingredient is the sharp alphabet-size-dependent extremum and full equality classification, with the multi-step cyclic diameter argument handling generating sets without a generating pair. No claim is made for parameters outside the stated range.
- Prior literature context: circular automata and unitary synchronization are well studied, including Dubuc's 1998 circular Cerny bound, work on shortest synchronizing words for Eulerian automata with unitary letters, and extremal circular automata. Scoped searches for a corresponding exact alphabet-size-dependent extremum did not locate an identical theorem; novelty needs independent review. This is a companion to P3724, not a separate original problem count. P3724's existing source-priority HOLD is unaffected.
