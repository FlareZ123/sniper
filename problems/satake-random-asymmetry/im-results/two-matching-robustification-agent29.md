# Local-to-global edit asymmetry by two matchings

Agent 29, 2026-12-05, issue #4058. Author-level analytic companion, independent review and priority pending. No new original count.

## 1. The theorem

For a graph G, let l_2(G) be the minimum cost of enforcing a single transposition (the minimum number of distinguishing outside vertices over pairs). For a tournament T, let l_3(T) be the minimum number of unordered arc reversals enforcing a single 3-cycle. Let A and R be the unrestricted graph and tournament edit distances to a nonidentity automorphism. Define the two local extremal maxima L_2(n)=max_G l_2(G) and L_3(n)=max_T l_3(T), over n-vertex objects.

**Theorem.** For every sequence of graphs with l_2(G)>=n/2-o(n), or tournaments with l_3(T)>=3n/4-o(n), for all sufficiently large n there is a deterministic n^{O(log n)} algorithm transforming the input into G' or T' by toggling/reversing the symmetric difference of two matchings (perfect when n is even, near-perfect when n is odd). Every vertex is incident to at most two changed pairs. Every optimal symmetrizing permutation is a transposition or a single 3-cycle, respectively. In particular

    A(G') = A_minus(G') = A_plus(G') = l_2(G') >= l_2(G)-4,
    R(T') = l_3(T') >= l_3(T)-6.

The graph and tournament conditions are only on the local optimum, not on two-sided row correlations or the absence of large automorphisms in the input.

Consequently, for all sufficiently large n,

    L_2(n)-4 <= max_G A(G) <= L_2(n),
    L_3(n)-6 <= max_T R(T) <= L_3(n).

Thus the intended all-order constant-deficit construction in Satake Problem 2 is equivalent, including deterministic quasipolynomial constructibility from a supplied local design, to producing graph/tournament local designs at the corresponding constant deficits. This removes the global-automorphism obstruction with absolute constant loss. It does NOT prove that such local designs exist in all orders. Two is the smallest possible universal maximum perturbation degree for the tournament assertion.

## 2. Local costs and one-sided separation

Represent a graph or tournament by a zero-diagonal symmetric or skew-symmetric sign matrix S, with entries +/-1 off diagonal. For distinct rows i,j put C_ij=<S_i,S_j>. Their distinguishing distance outside i,j is d_ij=(n-2-C_ij)/2. A transposition costs exactly d_ij, for any of the three graph edit measures.

For a tournament triple I={i,j,k}, let Y_I count exterior vertices whose three incident signs from I are identical, and eta_I be 1 for a transitive triple, 0 for a cyclic one. Its exact 3-cycle cost t_I=n-3-Y_I+eta_I follows by changing each mixed exterior block to its majority sign and reversing one internal arc if necessary. By the homogeneous indicator identity 4*1_hom=1+ab+ac+bc, and the sum of the three omitted internal products being -3 for cyclic, +1 for transitive, we have

    t_I = 3n/4-3-(C_ij+C_ik+C_jk)/4   (cyclic),
    t_I = 3n/4-1-(C_ij+C_ik+C_jk)/4   (transitive).

Universal local upper bounds: summing d_ij over all pairs counts, at each exterior vertex w, the product of its two sign-class sizes a_w b_w <=(n-1)^2/4, so l_2<= (n-1)/2. Likewise the number of mixed triples at w is binom(a_w,2)b_w+a_w binom(b_w,2)=a_w b_w(n-3)/2. Dividing by binom(n,3) and adding at most 1 for the internal cost gives l_3<=3n/4+1 (indeed a slightly stronger bound). These suffice below.

A useful new reduction: even if only l_3>=3n/4-o(n) is assumed, every pair of rows has d_ij>=n/2-o(n), uniformly. Put K=max(0,3n-4l_3)=o(n). Every triple of distinct indices has C_ij+C_ik+C_jk<=K. Fix i,j with a=C_ij>K and write M=n-2 and U=sum_{k notin {i,j}} S_k. Then

    <S_i+S_j,U> <= M(K-a).
    ||U||^2 = M(n-1)+2 sum_{k<l outside i,j} C_kl
             <= M(n-1)+K M(M-1)/3.

The last inequality follows by averaging all triple-sum bounds on the M exterior indices; each pair occurs M-2 times. Cauchy-Schwarz, with ||S_i+S_j||<=2 sqrt(n-1), gives

    a <= K + 2 sqrt((n-1)(n-1+K(M-1)/3)/M) = o(n).

Pairs with a<=K satisfy the same upper bound. This uses only positive semidefiniteness of the row Gram matrix, not an absolute correlation hypothesis. For graphs the separation follows immediately from the hypothesis on l_2. Both inputs thus have at least n/3 distinguishing coordinates per pair for all sufficiently large n.

## 3. Unsigned near-permutation census

For a permutation pi define Q_S(pi) to be the number of unordered pairs on which S_ij != S_{pi(i),pi(j)}, using the displayed ordered representatives for a skew matrix (both sides negate if the pair is written in reverse). If c edits make pi an automorphism, Q_S(pi)<=2c by the Hamming triangle inequality. If F is a set of changed pairs, |Q_{S^F}(pi)-Q_S(pi)|<=2|F|.

For any fixed C, if every row pair is distinguished in at least epsilon*n coordinates outside its own two indices, all permutations with Q_S(pi)<=Cn can be enumerated deterministically in n^{O_epsilon,C(log n)} time. This is an unsigned version of the anchor idea in [Agent 7's conference-switching theorem](../../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md), crucially requiring no lower bound on row agreement.

For each eligible pi, choose a uniform k-subset A of domain anchors, k=ceil(K0 log n) for a sufficiently large constant. Its image is a uniform k-subset. The probability it fails to distinguish some pair of rows is at most n^2(1-epsilon)^k<1/4. The number of exterior vertices with any discrepancy into A is at most the sum of discrepancy incidences at anchors, of expectation <=2Ck. Markov gives probability <=1/4 of more than 8Ck such vertices. Thus a choice with both properties exists. Describe A and its images, the exceptional exterior vertices B (|B|<=8Ck) and their images. For each remaining vertex v, its row signature into A equals that of pi(v) into pi(A) by absence of discrepancies. Image-anchor rows distinguish all candidates, and images already used are excluded. Therefore the remaining images are uniquely determined. Enumerating all descriptions, checking signatures, bijectivity and the literal Q bound, and removing duplicates is quasipolynomial. This constructs the exact list, not an oracle assumption.

For the theorem use C=4 and epsilon=1/3. Retain support m>=n/3, and for tournaments only permutations of odd order. A permutation with an even vertex cycle cannot be an automorphism of any tournament, because a power swaps two vertices and reverses their arc.

## 4. Two random matchings eliminate large supports

Choose two independent uniform perfect matchings on N=n+(n mod 2) vertices, ignoring the dummy vertex and its edge if n is odd. Toggle/reverse F=M_1 symmetric-difference M_2 on original vertices. Then |F|<=n and the maximum perturbation degree is at most 2. Any permutation having Q_{S^F}<=n in the graph case, or <=8n/5 in the tournament case, must have Q_S<=4n and so, for support >=n/3, is in the census.

Fix such a pi, and let Q0=Q_S(pi). On a nonfixed unordered pair e, set f=pi(e), distinct from e. A single uniform matching contains either e or f but not both with probability

    p_e = 2/(N-1) - 2*1_{e,f disjoint}/((N-1)(N-3))
        = 2/n+O(1/n^2),

uniformly. (If the edges intersect they cannot both occur.) Across two independent layers the parity toggles with probability 2 p_e(1-p_e)=4/n+O(1/n^2). This toggles precisely the comparison bit for e, independent of the initial sign convention. If e is fixed as an unordered pair, its mismatch bit is unchanged. Let L be the number of nonfixed unordered pairs. Taking the sum of mismatch expectations and using Q0<=4n yields the uniform formula

    mu_pi = E Q_{S^F}(pi) = Q0 + 4L/n + O(1).

In detail the correction subtracting twice the toggle probabilities of initial discrepancies is O(Q0/n)=O(1), and the sum of individual O(1/n^2) errors is O(1). Since only pairs of fixed vertices or the own pairs of 2-cycles can be fixed,

    L >= binom(n,2)-binom(n-m,2)-m/2 = m(2n-m-2)/2.

For graphs and m>=n/3 this gives mu_pi>=10n/9-O(1), with a fixed positive linear gap above n.

For tournaments there is additional baseline discrepancy. Pick three vertices of one nontrivial odd cycle (length >=3). The cost to enforce their 3-cycle is >=l_3. At most m-3 mixed exterior blocks belong to the moved support, and at most one unit is internal, so at least l_3-m+2 fixed vertices see a mixed triple. At each such vertex the cyclic sequence of signs on the full cycle of pi is nonconstant and contributes at least two transitions to Q0 on moved-fixed pairs. Hence

    Q0 >= 2 max(0,l_3-m+2).

Write x=m/n. Then uniformly for 1/3<=x<=1,

    mu_pi/n >= 2x(2-x)+2 max(0,3/4-x)-o(1) >= 15/8-o(1).

For x<=3/4 the expression is 3/2+2x(1-x), minimized on [1/3,3/4] at an endpoint, and for x>=3/4 it is increasing. This gives a positive linear gap above 8n/5. In either case mu_pi-theta*n>=n/20 for large n, where theta=1 or 8/5.

Concentration: realize each matching by a uniform permutation of its N vertices, pairing consecutive positions. A transposition of two labels changes at most four unordered edges of one matching, hence changes Q by at most 8. Expose both permutations sequentially. The conditional distributions after two possible next labels can be coupled by a transposition of those labels in the unexposed positions; thus every Doob martingale increment has magnitude <=8. With at most 2N exposures, Azuma-Hoeffding gives

    P(|Q-mu_pi|>=t) <= 2 exp(-t^2/(256N)).

In particular the union of failure events Q<=theta*n over the quasipolynomial list has probability o(1). This proves existence with only two matching layers; no switching signs or two-sided correlation condition is used.

## 5. Deterministic quasipolynomial construction

The preceding proof has an exact conditional-expectation implementation, not just a randomized existence argument. Let the census contain J<=exp(K1 log^2 n) permutations. For s=ceil(K2 log n), K2>K1+2 fixed sufficiently large, define the nonnegative rational potential

    Phi = sum_pi ((Q_{S^F}(pi)-mu_pi)/(mu_pi-theta*n))^(2s).

Every bad permutation contributes at least 1. Integrating the Azuma tail,

    E |Q-mu_pi|^(2s) <= 2 s! (256N)^s,

so E Phi <= J*2*(C1 s/n)^s <1 for all large n, with an absolute C1. The means mu_pi are exact rationals from the per-pair parity formula, not numerical approximations.

Expose the matching edges one by one, layer by layer (including dummy edges). At each step choose a partner for the next unpaired vertex minimizing the exact conditional expectation of Phi; averaging over uniform partners guarantees nonincrease. The required calculation is quasipolynomial:

* Write X_{h,e}=1_{e in M_h}. Each mismatch indicator for e is the polynomial (1-eta_e prod_{h=1}^2(1-2X_{h,e})(1-2X_{h,pi(e)}))/2, where eta_e=+1 for initially matching and -1 for initially mismatching comparisons.
* Expanding (Q-mu_pi)^(2s) uses at most (binom(n,2)+1)^(2s) ordered selections of terms, and at most 2^{O(s)} monomials per selection. Repeated indicators reduce via X^j=X for positive j.
* Conditional on an exposed partial matching, a specified monomial in its edge indicators is zero if its unknown edges conflict or conflict with an already exposed edge, and known satisfied edges contribute 1. Otherwise, with r specified disjoint unknown pairs and u still-unpaired vertices, its expectation is 1/[(u-1)(u-3)...(u-2r+1)]. Multiply the independent-layer probabilities. This also covers the dummy.
* Exact rational operations have quasipolynomial total bit cost: each individual monomial has polynomial bit length, and even multiplying denominators over all quasipolynomially many terms has quasipolynomial bit length. There are O(n^2) partner trials, each scanning a quasipolynomial list and expansion.

After both layers are set, Phi<1 deterministically, so no census permutation has Q<=theta*n. This establishes the claimed n^{O(log n)} construction, using only elementary concentration and finite rational arithmetic.

## 6. Exclude small supports and prove the extremal reduction

A maximum-degree-two edit set changes each pair distinguishing distance by at most 4 (only incident edits to either row can affect it), and a triple cost by at most 6 (at most six distinct changed pairs incident with its three vertices; each changes the distance to the set of tournaments admitting that fixed 3-cycle by at most one). Thus the output has t0=min d_ij>=n/2-o(n).

For pi moving m vertices, each moved i differs from its image row on at least t0 coordinates outside i,pi(i). At most m-2 of those are moved; all remaining fixed coordinates contribute a distinct moved-fixed pair discrepancy. Therefore

    Q_{S^F}(pi) >= m(t0-m+2).

For graphs and 3<=m<n/3, this concave quadratic is >n for large n: at m=3 it is (3/2-o(1))n, and at n/3 it is of order n^2. In tournaments any nonidentity odd-order permutation other than a single 3-cycle has m>=5; on 5<=m<n/3 the same bound is >8n/5, by the endpoints. Large supports were excluded in Section 5. As the local optimum is <=(n-1)/2 or <=3n/4+1 respectively, Q<=2c implies all optimum permutations have the local type. For graphs enforcing a transposition works equally by additions or deletions only. The loss bounds in the theorem follow from the incident edits above.

Random graphs and tournaments have l_2>=n/2-O(sqrt(n log n)) and l_3>=3n/4-O(sqrt(n log n)) with high probability by Hoeffding and a union bound over the respective binomial local costs; no global random asymmetry theorem is needed here. Consequently extremizers of L_2,L_3 satisfy the hypotheses. Applying the construction to those extremizers proves the displayed uniform additive gaps. The upper inequalities are immediate because each local permutation is an allowed nonidentity automorphism target. If a sequence of local designs at constant deficit is explicitly supplied, the theorem turns it into global constant-deficit objects in quasipolynomial time, and conversely every global construction is itself a local design. This equivalence is the intended all-order frontier, not a resolution of the existence of those designs.

Sharpness of maximum perturbation degree in the tournament theorem: take the Paley doubly regular tournaments at prime q=3 mod 4, whose nonidentity translations are automorphisms. Their pair-row correlations are -1 (the elementary quadratic-character correlation identity), hence their local 3-cycle costs are >=3q/4-9/4 by Section 2. Yet for any maximum-degree-one perturbation F, the edited tournament has R<=|F|<=q/2, by reverting to the symmetric input. Thus no universal degree-one transformation can achieve R>=l_3-O(1). Two is optimal in this precise sense.

## 7. Exact edit-ball oracle and full spectrum interpolation

The same unsigned census gives a second algorithmic consequence. Suppose a base sign matrix S has row separation at least epsilon*n. For any supplied S' at edit distance <=C n from S, all optimum permutations of S' appear in the census Q_S<= (2C+2)n: a local permutation always costs <=n, so Q_{S'}<=2n for an optimizer. This list can be reused for all such perturbations.

For each graph permutation calculate the exact symmetrization cost by orbit-majority over its unordered-pair orbits: sum the smaller of the two sign counts. For a tournament retain odd-order permutations; follow each unordered-pair orbit using the directed representatives (i,j),(pi(i),pi(j)),... . No orbit returns with reversed endpoints since pi has odd order, and making that directed sign constant costs exactly the minority count. Orbits are disjoint, so summing these costs is the minimum for that permutation. This gives an exact deterministic quasipolynomial oracle on the entire linear-radius edit ball, including highly nonseparated intermediate matrices.

Starting with any robustified high-local-cost graph or tournament S, enforce a chosen transposition or 3-cycle by at most n elementary edits. Along that explicit path, the global distance to the fixed set of symmetric objects is integer-valued and changes by at most one per step (ordinary Hamming distance to a nonempty set is 1-Lipschitz). It starts at the known high optimum and ends at zero. Thus every intermediate integer is attained, and the oracle above identifies a witnessing path point in quasipolynomial time. In particular, applying this to the existing balanced-conference-truncation construction realizes every R from 0 through floor(3n/4-3-3tau/4), and every A from 0 through floor((n-2-tau)/2) in the corresponding graph construction. This includes the literal R=floor(3n/8) all-order target without a special planted triple; it is not an extra original count.

## 8. Evidence and limits

[Diagnostic](../sims/two_matching_robustification_agent29.py): literal exhaustive matchings and symmetrizations for small n, deterministic seed 2904058, local PASS 54 exact two-matching expectations, 32 orbit-vs-literal costs, 64 exact interpolation paths. The analytic proofs, not these finite cases, establish the asymptotic and algorithmic assertions. No formal Lean proof of the probability/derandomization argument is claimed.

The near-permutation anchor method originates here from the linked Agent7 conference-switching proof. The new steps are unsigned census, the one-sided Gram reduction from local triple extremality, sharp two-matching bounded-degree robustification, exact high-moment conditional expectation, and the uniform additive-gap/linear-ball consequences. A full literature priority search and independent nonauthor review remain pending. Satake's [2020 thesis](https://da.lib.kobe-u.ac.jp/da/kernel/D1007784/D1007784.pdf), section 3.3, identifies doubly regular tournaments as plausible asymptotically tight examples; the local costs and their conference counterparts are prior. The new reduction is independent of the earlier signed switching and is applicable even when negative row correlations are large. The all-orders constant-deficit local design problem remains the substantive missing existence theorem.
