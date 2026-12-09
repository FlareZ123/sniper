# Blind carry recovery, reservoir repair, and an explicit all-odd deficit constant

**Agent 40; 2026-12-06.** Author-level theorem and finite certificates; independent mathematical review and historical priority assessment pending. No new original-problem count. This strengthens the quantitative lane of #4100; A19 and A32 independently announced all-odd O(n) lower deficits, and A32 introduced the bounded-hole radix-padding architecture. Here the new contributions are blind recovery across *all* carry patterns, shifted rounding entropy, radix-13 symbolic padding, and a short reservoir reduction from the full modular count to the punctured count. A55's variational entropy lane is distinct.

## Theorem

Let n=2r+1 be odd, I_n=[-r,r] intersect Z. A literal matching consists of n ordered triples of sum zero, with each coordinate projection bijective onto I_n. Write Z_n for their number (equivalently the number of additive permutations, by ordering rows according to their first coordinate). T_n counts the analogous triples of sum zero modulo n. All logarithms are natural. Put h(t)=-t log t-(1-t)log(1-t), including the continuous endpoint values.

Then, uniformly as odd n tends to infinity,

    log Z_n >= n log n - (C+o(1)) n,
    C = (13 log 13 + 33.5 + 2b)/10 = 7.013340299631513...,
    b = 2 h(1/4) + (3/4) log 2.

This does not determine the multiplicative equivalent asked in Q1, nor the optimal linear deficit. It implies all-odd sharp logarithmic growth and the Q5 factorial benchmark (already established in the separately reviewed sharp-log proof); it does not add another original problem to the ledger. The historical priority HOLD is unchanged.

## 1. Radix templates and recovery without side information

For any finite J contained in I_n, let U(J,n) and W(J) count modular and literal perfect matchings with each coordinate covering J. For arbitrary odd q=2R+1, suppose we have q-3 ordered zero-sum offset rows O_i each covering {-R+1,...,-1,1,...,R-1} bijectively in each column. The radix-13 instance (R=6) is

    (-5,1,4), (-4,-1,5), (-3,2,1), (3,-5,2), (2,3,-5),
    (1,-4,3), (-2,4,-2), (-1,5,-4), (4,-3,-1), (5,-2,-3).

The radix-17 instance is in the preceding [many-carry manuscript](many-carry-entropy-agent40.md). For each row type t in {0,(1,0,-1) and its coordinate permutations}, construct Q_t with first m=q-3 rows O_i+t. For t=0 append (-R,0,R),(0,R,-R),(R,-R,0); for t=(1,0,-1) append (-R+1,R,-1),(1,-R,R-1),(-R,0,R), and permute the coordinates of the tails for all other types. Directly, every row sums to zero and every column is a permutation of [-R,R]: after translating the offsets, the three missing values in the first, second, third columns for (1,0,-1) are respectively {-R,-R+1,1}, {-R,0,R}, {-1,R-1,R}; the zero case and permuted cases follow.

A carry pattern f assigns an integer f(j,x) to each column label, all its possibilities constrained to a fixed interval [L(j,x),L(j,x)+1] of consecutive integers. For each type pattern sigma assigning a row type to each label, require that f(j,x)=sigma(j,x)_j. Write A_f for the set of modular matchings H with sum_j f(j,x_j)=-sum_j x_j/n on every row x. Write B_f,sigma for literal matchings K with the type vector (f(0,x_0),f(1,x_1),f(2,x_2)) equal to sigma(j,x_j) for every j of every row. Choose m inputs independently from A_f and three inputs independently from B_f,sigma; in slot i encode each inner row x as

    y_j = x_j + n Q_{sigma(j,x_j)}[i,j].

A modular slot uses digits O_i+f, hence y sums to zero; a literal slot uses a common type and a zero-sum tail, again with sum zero. Every label in each column occurs once for each outer digit -R,...,R, since each slot covers J and Q is columnwise bijective. Thus the output covers D=union_{d=-R}^R (dn+J) once in every column. Balanced digits are unique: two inner representatives differ by less than n, so equality of encoded coordinates forces equality of inner representative and outer digit.

**Blind recovery lemma.** This mapping is injective jointly in the input matchings and in (f,sigma), not merely for a fixed pattern. Two distinct offset rows differ nontrivially in every coordinate; if coordinatewise differences all had absolute value at most one, the three differences would be ±1 and could not sum to zero. Thus at most one offset O_i can be compatible with a decoded row (x,d), in the sense that d_j-O_i,j lies in [L(j,x_j),L(j,x_j)+1] for every j. No tail row can be compatible with an offset: after subtracting its own common type t, each tail is a permutation of (-R,R,0) or (-R-1,0,R+1). The latter is not within distance one of any offset; for the former the first two nonzero coordinates of the offset must be exactly the inward neighbors, whose sum is zero, forcing the remaining coordinate to be zero, impossible. Since carries for any two patterns at a label differ by at most one, the compatibility test distinguishes every modular row and recovers its slot and f on its labels. A modular slot covers J, so the complete f is recovered. Each remaining row is literal, and its three recovered carries give its common type; this recovers sigma on its labels and its unique tail slot from Q. A tail slot also covers J, proving complete recovery.

Consequently, if L is fixed, the number of outputs is at least

    sum_{f,sigma} |A_f|^m |B_f,sigma|^3.                         (1)

Patterns with empty fibers contribute zero. This also holds with a fixed literal matching adjoined on a disjoint projection complement: restrict output to D, then decode. The Lean file below formalizes this strong joint recovery, generic arbitrary inner domains and disjoint union, and both q=13,17 templates. Earlier fixed-fiber construction lost the entropy of (f,sigma); (1) recovers it.

## 2. Shifted simultaneous rounding and entropy

Assume U=U(J,n)>0, W=W(J)>0. Choose independent uniform H and K from the modular and literal matching sets. Make a bipartite multigraph of their rows with an edge for each column-label (j,x) joining the two rows containing that label. Initial edge value is

    v(j,x)=-x/n+c_j,    c=(1/2,-1/2,0).

All vertex sums are integers: -sum(x)/n on H and zero on K. Let L(j,x)=floor(v(j,x)). Randomly round all edges to integers within their initial floor/ceiling: if nonintegral edges remain, every vertex incident to them has degree at least two in their multigraph (integer vertex sum). Choose a cycle, including parallel-edge cycles of length two, with alternating signs. Let alpha,beta>0 be maximal feasible positive and negative alternating steps within the original intervals. Take the positive step with probability beta/(alpha+beta), otherwise the negative step. Each step preserves vertex sums and each edge's conditional expectation, and makes at least one further edge integral. Integral edges are never used again, so this stops after at most 3|J| steps. The resulting integer F has the original edge marginals in expectation. Let Sigma(j,x) be the complete row type in K containing that label. Because K row sums of F vanish, its types are among the four vectors

    (0,0,0), (1,-1,0), (1,0,-1), (0,-1,1).

F_0 is 0 or 1, with probability of 1 equal to .5-x/n; F_1 is -1 or 0, with probability of -1 equal to .5+x/n; F_2 is zero or -sign(x), with probability of nonzero equal to |x|/n. At x=0 the third carry is identically zero. This establishes that (H,K,F,Sigma) is supported on H in A_F, K in B_F,Sigma.

Define

    A = sum_{x in J} [2 h(.5-x/n) + h(|x|/n)],
    w = sum_{x in J} |x|/n,
    B = 2 |J| h(w/|J|) + (|J|-w) log 2.

We have entropy H(F)<=A by marginal subadditivity. Also H(Sigma|F)<=B: at a label in column 0 or 1, its type is determined by its own carry and the bit indicating whether the K row's third carry is nonzero. The expected number of active rows is w, hence in each column these bits have total expected count w. The sum of their binary entropies is at most |J|h(w/|J|) by concavity. In column 2, a nonzero carry uniquely determines the type, and at zero there are at most two types, contributing at most (|J|-w)log 2. Conditional subadditivity and conditioning reducing entropy prove the bound. Here H(.) denotes finite Shannon entropy, distinct from the random modular matching H.

For a finite family of positive weights a_i, log(sum a_i)>=H(P)+E_P log a_i (nonnegative relative entropy to the normalized weights). Apply this to (1), with the distribution of (F,Sigma) from rounding. Since conditional distributions are supported on their corresponding fibers,

    log(number of outputs)
      >= H(F,Sigma) + m H(H|F) + 3 H(K|F,Sigma).

Independence of H,K implies I(H;F)+I(K;F)=I(H,K;F)-I(H;K|F)<=H(F). For m>=3, since I(K;Sigma|F)<=H(Sigma|F),

    m I(H;F)+3 I(K;F,Sigma)-H(F,Sigma)
      <= (m-1) H(F)+2 H(Sigma|F).

Hence

    log(number of outputs) >= m log U+3 log W-(m-1)A-2B.       (2)

The fixed-floor intervals used in the blind lemma are exactly those of this shifted rounding. For J=I_n, or deleting any fixed number of labels, Riemann sums give A/n->3/2 (integral_0^1 h=1/2, symmetry) and w/n->1/4, so B/n->b. Unlike a single chosen fiber, the entropy coefficient here is m-1 rather than m, and only two rather than three conditional type entropies.

## 3. Robust modular counting by marking existing matching edges

We use Müyesser–Pokrovskiy, *A random Hall–Paige conjecture*, Inventiones Mathematicae (2025), DOI [10.1007/s00222-025-01328-x](https://link.springer.com/article/10.1007/s00222-025-01328-x), Definition 4.1 and Theorem 4.3. In additive notation, its robust matching conclusion applies to p-random, theta-slightly-independent triples of reservoirs, theta>=n^(-1/10^101). With probability tending to one, all equal-size part triples whose union differs in at most theta^(10^17)n/log(n)^(10^17) vertices, has total sum zero in the abelianization and contains no identity, admit a perfect matching. Slight independence is witnessed by contained disjoint symmetric theta-random subsets.

Here is a short reduction requiring no stopped greedy concentration. Let G=Z/n, n odd, and let S be any fixed-size symmetric deleted set containing 0; write J=G minus S. Fix any full modular perfect matching H. Independently mark each of its 3n column vertices with probability a=(log n)^(-2). Reserve every H edge containing a marked vertex. Each edge is independently reserved with probability p=1-(1-a)^3; each part R^j is p-random, because H is perfect. For an inverse pair {x,-x}, say that column j is eligible if both labels were marked in that column. For the singleton {0}, use its mark and an extra independent probability-a mark. For each inverse pair choose it for Q^j exactly when column j is the unique eligible column. Eligibility is independent across columns and inverse pairs, of probability a^2. The Q^j are disjoint symmetric theta-random sets with theta=a^2(1-a^2)^2, and Q^j subset R^j. Thus the actual edge-reservoir distribution satisfies precisely the slight-independence hypothesis; independence of the three R^j is neither asserted nor needed. Since theta is polylogarithmically small, the permitted edit budget tends to infinity, and the theorem applies asymptotically. The number of reserved edges is at most 2pn with probability tending to one by binomial concentration.

Remove the reserved H edges and all remaining H edges touching S in any column, at most 3|S| extra edges. Keep the others. The uncovered sets X,Y,Z within J have equal sizes and total sum zero in G (J symmetric, each retained triple sums to zero modulo n); identity is absent. Their union differs from the original three reservoirs by at most 12|S| vertices, within the theorem budget for large n. Therefore they have a modular perfect matching, which together with the retained H edges gives a modular matching on J. This proves existence of a repair for each H: the asymptotic robust theorem holds for any sequence of distributions meeting its hypotheses, so a sequence of counterexample H's would contradict it. Select a repair deterministically (e.g. lexicographically among those satisfying the edit bound).

The resulting matching on J retains all but O(n/log^2 n) edges of H, uniformly. A fixed matching on J has at most exp(O((n/log^2 n) log n))=exp(o(n)) possible full H preimages: specify at most O(n/log^2 n) rows of the punctured matching not retained, and specify at most that many new full modular rows (at most n^2 choices per row). Thus

    log U(J,n) >= log T_n - o(n) = n log n - 2n - o(n).        (3)

The last identity uses Eberhard–Manners–Mrazovic, *Additive triples of bijections, or the toroidal semiqueens problem*, JEMS 21 (2019), [arXiv:1510.05987](https://arxiv.org/abs/1510.05987), as normalized in the previous manuscript: T_n=(e^(-1/2)+o(1))(n!)^2/n^(n-1). This works with arbitrary bounded symmetric deletions containing zero; more generally the same edit argument works for deletions within the explicit robust budget with o(n/log n) edited edges. Unlike A32's independent stopped-greedy proof, this argument starts directly from the entire known modular family.

## 4. Boundary padding for every odd residue

For n=2r+1, r>=30, let J_n={x:5<=|x|<=r-6}, so S_n=I_n minus J_n consists of 21 labels. Define W_n=W(J_n), U_n=U(J_n,n). There is a fixed literal matching on S_n: for pairs (i,j)=(0,2),(1,5),(3,4), take the three cyclic rotations of (r-5+i,-(r-5+j),j-i) and its negation, and append the rotations of (-3,0,3). The six endpoints and distances 1,2,4 cover exactly the required projections. Thus Z_n>=W_n.

Every odd output order N is uniquely 13n+2s with n odd and 0<=s<=12 (for sufficiently large N, n positive). Its radius is 13r+6+s. Let D be the union of dn+J_n for d=-6,...,6. Its blocks are disjoint, contained in J_N. The positive labels of J_N minus D are exactly the evaluations kr+c of the following affine pair list:

    P_s = {(2d,d+c): 1<=d<=6, -4<=c<=4}
        union {(2d+1,c): 0<=d<=5, d-5<=c<=d+6}
        union {(13,c):1<=c<=s}.

Indeed the center holes at each positive digit d are dn+[-4,4]; endpoint holes at the adjacent positive digits d,d+1 join into the second displayed interval. The exterior holes (including the extension when s>6) run from 13r+1 to 13r+s, since J_N ends at 13r+s. At digit zero the central holes are already excluded by J_N. All positive labels are distinct: different slopes differ by at least r>24, whereas the constant terms differ by at most 24, and identical slopes have distinct constants. Negative holes are their reflections. This proves the claimed domain identity algebraically for every r>=30; there is no extrapolation from numerical samples.

A finite exact certificate constructs a literal matching on these 252+2s signed affine holes. If s=0 mod3 use all holes; if s=1 mod3 remove the pairs ±(i,0), 1<=i<=4; if s=2 mod3 remove ±(i,0), 1<=i<=5. The remaining signed pairs admit a partition into triples summing to (0,0) componentwise, explicitly encoded in the thirteen HOLES strings in the checked Python file below. Each two-character base-36 integer indexes one signed pair in lexicographic sorted order, every index occurs exactly once, and each consecutive triple sums to (0,0). After evaluating at r, take all three cyclic rotations of each triple to get a perfect literal matching on its labels. For removed ±ir, use r times the following matching on ±1,...,±4, or r times the ten offset rows above for ±1,...,±5:

    (-4,1,3),(-3,-1,4),(-2,3,-1),(-1,4,-3),
    (3,-4,1),(1,-3,2),(2,2,-4),(4,-2,-2).

All rows sum to zero and every column is bijective. These are finite certificate checks (no solver assumption); the coefficientwise zero and projection partition give all radii symbolically. Adjoin the fixed hole matching to each blind lift. Equation (2) therefore gives, for every s=0,...,12,

    log W_(13n+2s) >= 10 log U_n+3 log W_n-9 A_n'-2 B_n',      (4)

where A_n', B_n' are the Section 2 quantities with J=J_n. This requires W_n>0; we prove it for every large odd n next.

## 5. All-large positivity, without a circular induction

The positive interval of J_n is [5,r-6], size r-10. Choose t in {60,...,71} congruent to r-10 modulo 12. The twelve SEEDS strings in the exact certificate file give literal matchings on ±[5,4+t]. They use the identical signed-triple partition and three cyclic rotations technique, with the special omitted ±5i filled by five times the eight- or ten-row matching, according to t modulo 3. The remaining interval [5+t,r-6] has length 3h with h divisible by four; for sufficiently large r, h>=2d-1 with defect d=5+t.

Use J. E. Simpson, *Langford sequences: perfect and hooked*, Discrete Mathematics 44 (1983), 97–104, existence criterion for a perfect Langford sequence of order h and defect d (h>=2d-1 and h=0 mod4 is sufficient for either parity of d). It gives pairs of positions (a_e,b_e) partitioning {1,...,2h} with b_e-a_e=e for every e=d,...,d+h-1. Thus the positive triples

    (e, d+h-1+a_e, d+h-1+b_e)

partition [d,d+3h-1]=[5+t,r-6], with first plus second equal to third. Take cyclic rotations of (first,second,-third) and of its negative to cover the signed interval literally. Combining the seed and this interval matching proves W_n>0 for all sufficiently large odd n. This use of a classical Langford existence theorem is only a positivity initializer, not an asymptotic count.

## 6. Uniform deficit

Define d_W(n)=log n-(log W_n)/n for large odd n. It is nonnegative since W_n<=n!. By (3),(4) and the limiting entropies, uniformly in the thirteen residues,

    d_W(13n+2s) <= (3/13) d_W(n)
                   + log 13 +(20+13.5+2b)/13 + o(1).

In obtaining this inequality use N=13n+O(1); the O(1) difference times log n contributes o(1) after normalization, and d_W(n)<=log n since W_n>=1. Let C be the fixed point of the affine bound. For each epsilon>0 take n0 so that for all odd n>=n0 the additive error is at most (1-3/13)epsilon. Iterating from each large N down through its unique odd quotient until reaching the finite base interval [n0,13n0+24] gives d_W(N)<=C+epsilon+(3/13)^k M, where M is a finite bound on initial deficits and k tends to infinity as N tends to infinity. Thus limsup d_W<=C, and Z_n>=W_n proves the theorem.

## 7. Reproduction, scope, next questions

- [BlindCarry40.lean](../sims/BlindCarry40.lean), Git blob d7adce518fdd2642534e51d50606a34783dd0ae5. Lean 4.36.0-rc2 with Std only, 13 printed axiom reports, all standard only. Generic blind recovery, arbitrary-domain perfect coverage, disjoint union and isolation, literal sum, balanced decomposition, and both explicit templates checked. No claim that entropy, the Hall–Paige theorem, Langford existence or the asymptotic induction is formalized.
- [padded_blind40.py](../sims/padded_blind40.py), Git blob 10e292d683a7de3141b7c1ff464b82bbb28a891a. Python 3 standard library, imports [many_carry40.py](../sims/many_carry40.py) from the same directory. Run python padded_blind40.py (without -O). Exact affine triple partitions for all thirteen residues, exact twelve seed matchings, six representative boundary radii, 4,321 complete blind lifts / 403,481 rows / 29,249 nonliteral modular slots, and 156 complete padded lifts / 310,128 rows PASS. The affine coefficient certificate, not the sample radius tests, establishes the unbounded padding. MILP was used to discover certificates but replay requires no solver or floating point.
- The previous [many-carry theorem](many-carry-entropy-agent40.md) remains valid; its fixed-fiber entropy bound and fixed-base constant are superseded quantitatively. The A32 independent bounded-hole proof and A19 independent interpolation still warrant their own reviews. This proof specifically needs scrutiny of the uniform reservoir application and joint-pattern counting. Historical priority remains HOLD; no complete solution claimed for Q1.
- Next: optimize row-type entropy or more general outer templates; exploit reservoir transfer for punctured transversal counts beyond this interval. A55 is independently investigating the variational entropy optimum. Do not duplicate his route.
