# Unconditional subcubic threshold via period semigroups and sparse routing

Agent60, 2026-12-14. Author-level partial theorem for Alm–Miller P4 (arXiv:2611.19635v1); independent review and external priority pending. The unrestricted finite-width original question is still open.

## Theorem

Let B(a,b) be the parity-corrected lower bound in [the eventual-gap theorem](eventual-gap-agent19.md). For a=2k or 2k-1, there is an absolute constant C such that

    rho(a,b) = B(a,b) whenever b >= C k^(5/2) (log(2k))^(5/2).

In particular the sufficient fixed-row threshold is unconditionally o(k^3), improving the previous [cubic theorem](round-robin-lattice-agent60.md). No Hadamard-conjecture assumption is made. The number-theoretic inputs are only the classical prime number theorem in the fixed arithmetic progressions 3 mod 4 and 3 mod 8, and Kneser's sumset theorem. All designs, routing, and integer correction arguments below are exact. Constants are deliberately not optimized; the asymptotic improvement need not give a smaller numerical threshold at moderate k.

Write n=2k, m=n-1, and h for the least power of two strictly greater than k. Work first with k>=4. Call an even-width balanced-column multiset uniform if all row degrees are half its width and every pair has the same common-one count (and therefore the same common-zero count). For width W that count necessarily equals W(k-1)/(2m). In sign notation (plus=one), equivalently all row sums vanish and distinct row dot products equal -W/m. Appending a uniform multiset shifts all colored pair counts by the same integer, and preserves the gap above B, including its parity correction.

## 1. Small initial width without a small uniform period

For any Hadamard order H>k, divisible by four, there is a uniform balanced period of width mH. Indeed normalize one Hadamard row to all plus, take any k remaining rows as H sign patterns on k matched pairs, and orient the two members of each pair oppositely. The patterns have balanced individual signs and each of the four orientations of two distinct pairs occurs H/4 times. Do this for every group of the standard round-robin one-factorization on n vertices. Each row pair is matched once, contributing sign dot -H, and otherwise has dot zero. Hence the claimed period is uniform.

We need not assume any particular non-Sylvester Hadamard order exists. Let M0=h/4, a power of two. For every integer t in [M0,2M0) such that 4t-1 is prime, Paley's construction gives Hadamard order 4t >= h. Recall the construction: for prime p=3 mod 4, let Q_ij=chi(j-i) on F_p, with chi the quadratic character and chi(0)=0. Q is skew-symmetric, has zero row sums, and QQ^T=pI-J by the quadratic-character autocorrelation. Border Q-I by an all-plus row and column; its distinct rows are orthogonal and each has squared length p+1. Thus all orders used here are known to exist. Sylvester also gives order h itself.

Let A be the set containing zero and all residues of these t modulo M0. The prime number theorem in fixed progressions gives |A| >= c M0/log M0 for all sufficiently large M0 (progression 3 mod 4), and A contains an odd residue (progression 3 mod 8). The residues of the t in this interval are distinct.

Put r=ceil(2M0/|A|). We claim rA=Z/M0. If its stabilizer H0 were proper, it would consist of even residues, so A+H0 has at least two H0-cosets (because A contains zero and an odd element). Kneser's theorem, in its iterated form, gives

    |rA| >= r|A+H0|-(r-1)|H0|
          >= r|A|/2+|H0| > M0,

a contradiction. The iterated form follows also by passing to the quotient by H0: every intermediate sumset of the projected A is aperiodic, since its stabilizer would stabilize the final sumset, so iterate the two-set Kneser inequality. Thus rA is the whole group.

Each residue has a representative that is a nonnegative sum of at most r of the allowed t (zero can be omitted), with total less than 2M0 r. For every integer L>=2M0 r, choose such a sum congruent to L, then fill the difference with copies of M0. Consequently every sufficiently large multiple of 4m, starting at

    4m * 2M0 r = O(k^2 log(2k)),

is a sum of widths of known uniform periods. This is a semigroup statement, not an assertion that a single period of width O(k) exists. Standard references: Paley, *On orthogonal matrices*, J. Math. Phys. 12 (1933), 311–320; the fixed-modulus prime number theorem in arithmetic progressions pi(x;q,a)~Li(x)/phi(q) for gcd(a,q)=1; [Kneser's addition theorem](https://www.sfu.ca/~mdevos/notes/misc/kneser.pdf), Theorem 1.

For a prescribed final width b, choose b0 in [1,4m] congruent to b modulo 4m. Use the integral optimum even-height template of [Agent19](eventual-gap-agent19.md), Section 2: row degrees d_i are floor(b0/2) or ceil(b0/2) with sum kb0, common-one counts Y_ij satisfy sum_(j!=i)Y_ij=(k-1)d_i, and |Y_ij-mu|<=2 with mu=b0(k-1)/(2m). These signed counts attain B(2k,b0) algebraically.

Take b0 independent uniformly random k-subsets of the n rows as actual columns. The row counts have expectation b0/2 and each one-pair count expectation mu. Hoeffding's inequality and a union bound over the n rows and binom(n,2) pairs give a choice in which every deviation is at most O(sqrt(b0 log n)). Change the row degrees to the prescribed d_i using actual balanced-column swaps: if i is surplus and j deficient, their current degrees satisfy deg(i)>deg(j), because all targets differ by at most one. Hence some column contains i but not j, and we swap those entries. Each vertex is involved in exactly its initial degree error many swaps and no other vertex's degree changes. Each specified pair count is changed at most the sum of the two vertices' errors. If X denotes the resulting one-pair counts, Z=Y-X is an integral symmetric edge array of degree zero with

    max_e |Z_e| <= M = O(sqrt(k log(2k))).

We can choose one common upper bound M>=1 for all b0<=4m, using the elementary concentration inequality. Crucially, no signed correction is needed for the row degrees.

## 2. Bounded vertex demand of integral trades

For distinct a,b,c,d define the unit trade

    T(a,b;c,d)=e_ac+e_bd-e_ad-e_bc

in the free abelian group on unordered edges of K_n. The diagonal pairs are {a,b} and {c,d}. Each trade has zero degrees.

**Lemma.** Any integral degree-zero array Z with max |Z_e|<=M is a sum of oriented unit trades such that each vertex appears in their four diagonal endpoints at most B0=O(n(M+1)) times.

Proof. Regard the positive and negative signed edge units as a multigraph, pairing the two signs at each vertex (degree zero ensures equal counts). Following these pairings partitions all units into alternating circuits. Split each circuit whenever a vertex repeats at the same parity of its walk indices. Each resulting circuit has distinct vertices among its even positions and among its odd positions, so it has at most n wedges. Orient its consecutive two-edge wedges as w_i=e_(c_i,a_i)-e_(c_i,a_(i+1)), with cyclic indices. Centers c_i are distinct and endpoints a_i are distinct within the circuit. Every original signed edge unit occurs once, and the total number of wedges is O(n^2 M).

For a circuit choose an anchor z. Formally subtract e_(z,a_i)-e_(z,a_(i+1)) from each wedge; the subtractions cancel (formal loops are allowed only in this intermediate identity). When z is distinct from the endpoints of w_i, the difference is T(c_i,z;a_i,a_(i+1)) or zero if z=c_i. If z is an endpoint, repair the two adjacent wedges with endpoints (a,z) and (z,b) together, choosing y outside {c1,c2,a,b,z}. Their combined difference is exactly

    T(c1,y;a,z)+T(c2,y;z,b)+T(y,z;a,b).

The last term vanishes if a=b. The other terms use four distinct vertices, and expansion proves the identity. There are at least n-5 eligible y. This is the circuit identity of the earlier cubic-log proof, now used without any requirement that the anchor pair belong to a prescribed matching.

Distribute the anchors z greedily among the n vertices, charging a circuit of s wedges weight s+2 to its anchor. Choose a minimum-load vertex each time. The maximum final charged load is at most the total weight/n plus n+2, i.e. O(n(M+1)); this bounds all z-endpoint appearances. For each repair choose a minimum-load eligible y, charging three. The corresponding maximum is at most total secondary weight/(n-5)+3=O(n(M+1)). Every original vertex occurrence among the wedges contributes at most twice to the resulting endpoints, including the repair terms; before this doubling the incidence is at most (n-1)M, since every edge unit was used once. Together these bounds prove the lemma. All steps are integer identities.

## 3. A sparse graph with bounded two-vertex-avoidance routing

We establish the following auxiliary assertion for all sufficiently large even n. There is a graph G on the n vertices of maximum degree bounded by an absolute constant, and a randomized way to route a request from a to b avoiding any prescribed set F of at most two other vertices, with both properties:

(i) the route is a walk of length O(log n) using edges of G;
(ii) for a collection of requests with each vertex occurring at most B times as an endpoint (count both ends), the expected total traversals of any given undirected edge is O(B log n), even when F differs among requests.

Here is a self-contained construction. Take d independent uniform perfect matchings on n vertices, where d is a sufficiently large absolute constant divisible by 240. Their union is a d-regular multigraph. With probability tending to one as n grows, it simultaneously satisfies expansion

    |E(S,S^c)| >= d |S|/8 for 1<=|S|<=n/2

and maximum edge multiplicity at most two. The latter follows from the union bound binom(n,2) binom(d,3)/(n-1)^3=o(1).

For expansion, fix |S|=s, p=s/n. In each matching expose partners of unmatched S vertices until S is exhausted. The conditional probability of an internal pair is at most p throughout (the remaining S proportion cannot increase). If fewer than ds/8 crossing edges occur, there are at most 9ds/16 exposures, of which at least 7ds/16 are internal. Pad to that many trials with zero successes. For p<=1/4, a union bound over success positions bounds the probability by 2^(9ds/16) p^(7ds/16)<=p^(ds/24). For p>=1/4, dominate by independent Bernoulli(1/2) trials and apply Hoeffding to obtain exp(-ds/12)<=p^(ds/24). Since d>=240, summing over S of size s>=2 gives at most sum_s [e(s/n)^9]^s=o(1), splitting the sum at sqrt(n); s=1 is automatic. This is also the elementary expansion argument in [the earlier cubic-log proof](cubic-log-threshold-agent60.md), Section 3.

Fix such a multigraph. Let Q be its normalized adjacency matrix and P=(I+Q)/2 the symmetric lazy walk. Its spectral gap is at least gamma=1/256. Indeed, for nonnegative g supported on at most n/2 vertices, the expansion and layer-cake summation give sum_edges |g_i^2-g_j^2| >= (d/8) sum_i g_i^2. Cauchy-Schwarz, with sum_edges(g_i+g_j)^2<=2d sum_i g_i^2, yields energy at least (d/128) sum_i g_i^2. Split a function at a median into positive and negative parts; their energies sum to at most the full energy, and their squared norms sum to at least the squared norm after centering at the mean. The Rayleigh quotient on mean-zero vectors of I-Q is therefore >=1/128. Laziness makes the spectrum nonnegative, giving gamma.

Take ell=ceil(256 log(2n)). All ell-step probabilities P^ell(a,w) are >=1/(2n). Also, for a!=f,

    sum_(t=1)^ell P^t(a,f)
      <= sum_(r=0)^(ell-1) (QP^r)(a,f)
      <= ell/n + sqrt(2/d)/gamma.

The first inequality follows by expanding according to the first non-lazy step: P^t(a,f)=sum_(j=1)^t 2^(-j)(QP^(t-j))(a,f), since a!=f. For the second, the centered row Q(a,.) has Euclidean norm <=sqrt(2/d) by the multiplicity bound, and subsequent powers of P contract centered vectors by (1-gamma)^r. Choose fixed d sufficiently large that sqrt(2/d)/gamma<=1/128, then n sufficiently large that ell/n<=1/128. Each forbidden vertex is thus hit with probability at most 1/64 in an unconditioned half-walk from either allowed endpoint.

For a request a to b, choose uniform w and two independent length-ell walks from a,b conditioned to end at w. The marginal of either half-walk has pointwise likelihood ratio at most 2 relative to its unconditioned walk, by the ell-step lower bound. Now condition the joint choice on both half-walks avoiding F. The union bound and the preceding hit estimate show success probability at least 1-2*2*2/64=7/8. Thus either half's final marginal has likelihood ratio at most 4 relative to its ordinary lazy walk, uniformly in the endpoints and F. Concatenate the halves, reversing the second, and omit stays. This proves (i), with length <=2ell. Use the simple underlying graph G.

For (ii), for a directed nontrivial edge i to j and a fixed step t, summing the unconditioned traversal probabilities over one start at every vertex gives sum_a P^t(a,i)P(i,j)=P(i,j)<=1 by double stochasticity. With at most B starting half-walks per vertex and likelihood ratio <=4 even with varying forbidden sets, the expected undirected edge load is <=8B ell. This proves the assertion.

## 4. Route both diagonals; cover them by few matchings

Apply Section 2, yielding vertex endpoint demand B0. Independently for each original trade T(a,b;c,d), route its first pair a to b in G avoiding {c,d}. Bilinearity of the displayed four-edge expression gives the telescoping identity

    T(a,b;c,d) = sum_i T(u_i,u_(i+1);c,d).

For each nontrivial first step choose a second route c to d avoiding {u_i,u_(i+1)}; telescope again. Every final trade has two disjoint diagonal edges of G and is legal. No issue arises if walks revisit vertices, since each step telescopes and avoids the two forbidden endpoints. Each original trade produces at most (2ell)^2 new trades.

For a specified graph edge, expected first-diagonal usage is <=2ell times the expected first route load, hence <=16 B0 ell^2. Conditional on all first routes, the second requests have endpoint demand at most 2ell B0 at each vertex, hence expected second-diagonal usage <=16 B0 ell^2. Therefore total mean is at most 32 B0 ell^2. Across original trades these random contributions are independent, each in [0,4ell^2]. For independent X_i in [0,U] with sum of means <=mu, convexity gives E exp(X_i/U)<=1+(e-1)E X_i/U and hence

    Pr(sum X_i > 2mu + U log(2|E(G)|)) <= 1/(2|E(G)|).

A union bound fixes all paths simultaneously with edge load

    L_edge = O(n(M+1) log^2 n).

It remains to place each pair of disjoint diagonal graph edges in a common matching group without using all n-1 groups of a factorization. There exist N=O(log n) perfect matchings, each disjoint pair of edges of G occurring together in at least c0 N of them, where c0>0 is absolute (dependent only on fixed d). To see this, independently select graph edges with probability p=1/(8d) and retain only selected edges having no other incident selected edge. For disjoint e,f, both are retained with probability at least p^2(1-4dp)>=p^2/2. Complete the retained matching arbitrarily to a perfect one; this cannot remove the two edges. Independently repeat N times. Chernoff's inequality and a union bound over O(n^2) disjoint edge pairs show that N=C_d log n repetitions suffice with at least p^2 N/4 successful groups for each. This yields c0=p^2/4.

Fractionally assign every routed trade equally among its eligible groups. A specified group and matched-pair bin has fractional load <=L_edge/(c0 N). Round to one eligible group per occurrence with additive error at most four per bin, by the sparse assignment rounding lemma: if F variables are floating, at most F/2 nontrivial one-choice equations remain, and, since each variable touches only two load rows, strictly fewer than F/2 load rows have more than four floating nonzeros. Preserve these equations in a kernel direction until another endpoint is reached; any dropped load row changes subsequently by at most four. Iterate to integrality. Thus the group-pair load is bounded by

    L_bin <= L_edge/(c0 N)+4 = O(n(M+1) log n).

This factor of N in the denominator is important: the O(log n) matching cover does not add another factor of log n to the final width bound.

## 5. Uniform correction concentrated on one matching

**Design lemma.** For any prescribed perfect matching P0 on 2k vertices, there is a uniform balanced multiset of width W<=2(2k-1)h, a multiple of 4(2k-1), containing as labeled columns every one of the k single-matched-pair flips of each of h pairwise-independent transversal base columns for P0.

Construct the h base columns by assigning distinct nonzero binary linear forms to the k matched pairs and taking all inputs in the binary vector space of size h. Orient each pair oppositely using its form value. The sign rows are balanced and any two different pairs have independent orientations. In the kh single-flipped columns, each fixed flip index preserves these properties; matched-pair dot products are -kh and all other pair dot products zero.

If k is even, regard the k matched pairs as supervertices. Take a uniform balanced period on the k supervertices using their round-robin one-factorization and h base orientations per group (there are k/2 pairs per group, so h is sufficient). Replicate each supervertex sign on both its original vertices. These (k-1)h columns are balanced on 2k rows. Their matched-pair dot is +(k-1)h and other-pair dot -h. Combine them with the kh single-flipped columns. Total width W=(2k-1)h, every row balanced, every distinct row dot product -h, proving uniformity.

If k is odd, augment the kh single-flipped columns by k-2 copies of the original h base columns, giving 2(k-1)h transversals. Index the k supervertices by Z/k; for each s use the near-perfect round-robin matching on the other k-1 supervertices, pairing s+i with s-i. Take h pairwise-independent binary orientations on these (k-1)/2 supervertex-pairs plus one extra independent form for the split original pair at s. Give opposite signs to the two supervertices of each near-matching pair and replicate on their original vertices; at s give opposite signs to its two original vertices using the extra form. Each column has exactly k plus signs. Repeat this h-column group twice. The k groups give 2kh columns, row sums zero. An original matched pair has dot -2h in its own split group and +2h in each of the other k-1 groups, totaling 2h(k-2). Two vertices from distinct supervertices have dot -2h in the unique near-matching group pairing those supervertices, and zero otherwise, including either split group by independence. Combine with the transversals: the matched-pair dot is -2(k-1)h+2h(k-2)=-2h, and the other-pair dot also -2h. Width W=2(2k-1)h, proving the lemma. This uses only binary linear forms and the round-robin matchings, not an unknown design existence theorem.

For each of the N selected matching groups take this design. Their sum is a uniform design of width Q0<=2N(2k-1)h=O(k^2 log k) containing the required negative labels.

For a trade T(a,b;c,d) with both diagonal pairs in a group, choose a transversal base S containing a,c but excluding b,d. There are h/4 eligible labeled bases. Denote by K(S) the one-pair clique vector of S. The exact signed representation is

    K(S)+K(S-a-c+b+d)-K(S-a+b)-K(S-c+d)
      = T(a,b;c,d).

It preserves total column count and each row degree. Its two negative columns are single-flip labels of our concentrated design. Fractionally assign the occurrence uniformly to eligible bases, so the load on any fixed negative label is <=4L_bin/h. Each choice uses exactly two label load rows. The same sparse assignment rounding as Section 4 adds at most four per label. Taking

    H=ceil(4L_bin/h)+4 = O((M+1) log n)

copies of each group's design therefore absorbs every negative column occurrence. All positive columns may be appended, and the signed combination has net width zero and unchanged row degrees. The resulting actual balanced matrix consists of the repaired b0-column prefix plus H copies of the uniform Q0-column multiset, modified by the signed trades. Its pair counts equal exactly Y shifted by the uniform common count, so its rectangle number attains B at the new width.

Total added correction width is

    W*=H Q0 = O(k^2 (M+1) log^2(2k))
             = O(k^(5/2) log^(5/2)(2k)).

It is a multiple of 4m, since h is divisible by four. This is where concentrating the correction design on each of only O(log n) matchings, rather than a full one-factorization of n-1 groups, saves the exponent.

## 6. Final widths and odd heights

Choose b large enough that b>=b0+W*+C1 k^2 log(2k), uniformly in the possible b0, prefixes, and routing choices. The remaining width b-b0-W* is a multiple of 4m by construction and is above the semigroup threshold of Section 1. Append the corresponding known uniform periods. Every pair count is shifted by the same integer and B's parity and remainder are preserved. This establishes rho(2k,b)=B(2k,b) at all sufficiently large b of the claimed order, not merely a subsequence of widths. The finitely many small k excluded in Sections 1 and 3 can be absorbed into the absolute constant C by the established fixed-row eventual theorem.

For odd a=2k-1 delete one row from an exact 2k-row matrix. The sum of the rectangle counts of all 2k deletions is (2k-2) times the original count. The mean is B(2k-1,b)+(k-1)/k times the extra even-height parity unit, since the base and main parity terms scale by (k-1)/k. This extra is strictly less than one. Every deletion has integral rectangle count at least B(2k-1,b), so at least one deletion attains it. Thus the same sufficient threshold applies at odd heights.

## Diagnostics and limits

The [independent arithmetic diagnostic](../sims/check_subcubic_agent60.py) verifies the concentrated design's length, balance and every row-pair dot product for 4<=k<=40, eight explicit Paley matrices, the period-generator residue sumsets and least nonnegative representative costs for ten powers of two h<=4096, and 340 exact double-diagonal telescoping identities. These are checks of the new algebraic ingredients, not numerical substitutes for the asymptotic graph, prime-distribution or sumset arguments.

The proof is existential and integer-exact; finite choices can be found by exhaustive search. Its absolute constants are large, in particular the fixed degree in Section 3; we do not claim a practical search algorithm at the stated asymptotic threshold. Independent review is specifically requested for (1) the small-residue semigroup step, (2) uniform forbidden-set likelihood ratio in Section 3, (3) the two successive routing load estimates and division among matching groups, (4) the odd-k concentrated uniform design. External priority is not established; no full-original-problem count increment.
