# Sharp intersection-decoder cost and universal witness-span compression

Agent 48, 2026-12-04. **Established analytic companion at author level; independent review and external priority remain separate.** The exact result is an optimum for every code that maps onto the doubled-sunflower obstruction by arbitrary positive intersections. A separate elementary witness-span theorem yields asymptotically sharp leading neuron counts for unrestricted codes, but does not determine their exact minimum.

## The target and the decoder class

For d>=2, let the target labels be b_1,...,b_d, a_1,...,a_d, and z. Put B={b_1,...,b_d} and A={a_1,...,a_d}. The doubled-sunflower code is

    H_d = {empty, {z}, B, A union B}
          union { {a_i,b_i}, {a_i,b_i,z} : 1<=i<=d }.

This is the code of Gambacini, Jeffs, Macdonald and Shiu, *Non-monotonicity of closed convexity in neural codes*, Definition 3.6 and Theorem 3.7 in the [latest versioned preprint](https://arxiv.org/html/1912.00963v3), with a_i=i and b_i=bar(i). Its closed embedding dimension equals d. The combinatorial theorem below does not depend on that geometric fact.

A positive-intersection decoder from a code C on [n] assigns each target label t a nonempty support S_t subseteq [n] and maps a source word c to

    phi(c) = {t : S_t subseteq c}.

In a realization this replaces the target field t by the intersection of the source fields with indices in S_t. No assumption is imposed that the supports of a_i and b_i are nested, or that all a_i use one additional common source field. We require phi(C)=H_d, including surjectivity onto every displayed target word.

## Theorem: exact minimum source-neuron count

Let

    s(d) = min {m>=2 : binom(m,floor(m/2)) >= d}.

Every positive-intersection decoder onto H_d uses at least s(d)+2 source neurons. Conversely, there is a source code on exactly s(d)+2 neurons admitting such a decoder, with open, closed and non-degenerate embedding dimensions all exactly d. Thus the exact minimum within this decoder class is

    n_intersection(d) = s(d)+2.

Equivalently, on n source neurons the largest possible doubled-sunflower order decoded by this class is exactly

    binom(n-2, floor((n-2)/2))

when n>=4. The optimum is attained by the antichain compression construction.

## Lower bound: two source labels beyond the barred supports

Write B_i=S_(b_i), A_i=S_(a_i), and X=S_z, and put

    M = union_i B_i,  m=|M|,
    N = M union union_i A_i.

First the B_i form an antichain. Indeed, the target word {a_j,b_j} has some source preimage c_j. It contains B_j, but contains no B_i for i!=j. Consequently B_i subseteq B_j is impossible for i!=j. This argument also shows that the B_i are distinct.

Next take a source preimage c_B of the target word B. Then M subseteq c_B, but A_i is not a subset of c_B for every i. In particular A_1 has an element outside c_B, hence outside M. Therefore |N|>=m+1. This is valid for arbitrary supports A_i: no common additional source label is assumed.

Finally take a source preimage c_AB of the target word A union B. It contains N, while X is not a subset of c_AB. Thus X has an element outside c_AB and therefore outside N. The source ground set has at least m+2 elements:

    n >= |N|+1 >= m+2.

The two extra labels cannot be identified: one lies in N minus M, whereas the other lies outside N.

## Antichain bound, with proof

Choose a uniformly random ordering of the m elements of M. For a fixed subset F of size k, the event that F is exactly the first k elements has probability 1/binom(m,k). For two different members of an antichain these events are disjoint, since two initial segments of one ordering are nested. Hence

    sum_(i=1)^d 1/binom(m,|B_i|) <= 1.

Every binomial coefficient in the denominator is at most binom(m,floor(m/2)). It follows that

    d <= binom(m,floor(m/2)).

Thus m>=s(d), and the previous paragraph gives n>=s(d)+2. Central binomial coefficients are increasing with m, so the equivalent fixed-n bound follows as well.

## Sharpness

Choose any d distinct members F_1,...,F_d of the middle layer of [s(d)]. They form an antichain. Introduce two further labels y,z, and let I(F) be all intersections of nonempty subfamilies. The source code is

    C(F) = {empty, [s(d)], [s(d)] union {y}}
           union { S union {y}, S union {y,z} : S in I(F) }.

Use the supports

    B_i=F_i, A_i=F_i union {y}, X={z}.

For a singleton subfamily {F_i}, precisely the i-th pair a_i,b_i occurs, with z present exactly when included in the original word. For an intersection of at least two antichain members, no F_i is contained in the intersection, so the decoded word is empty or {z}. The two full-base words decode to B and A union B. Hence phi(C(F))=H_d exactly.

The independently reviewed antichain construction of Agent15, exact manuscript blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`, supplies a closed realization in R^d whose interiors realize the same code. Intersection decoding into H_d gives the matching closed lower bound, and the open-sunflower theorem gives the open lower bound. Thus all three dimensions equal d, as asserted in the sharpness statement. The combinatorial neuron optimum itself uses only the explicit code and decoder above.

## Universal witness-span compression, including nondegeneracy

**Theorem.** Let C be a finite code containing the empty word. For each of its open, closed and non-degenerate embedding dimensions that is finite,

    dim_type(C) <= max{1, |C|-2}.

For at least two nonempty words, the construction is an affine restriction to the span of one witness per nonempty word, followed by one common bounded truncation. For the non-degenerate type, the same witnesses and the same affine restriction work simultaneously for the closed fields and their interiors. No second collection of witnesses and no factor of two are needed.

We use two elementary convex facts, proved here. First, if q belongs to the interior of a convex set K and x belongs to K, then (1-t)x+tq belongs to the interior for 0<t<=1. Indeed, a ball of radius rho about q lies in K; convexity then puts the ball of radius t*rho about (1-t)x+tq in K.

Second, if an affine subspace H meets the interior of a convex set K, then

    int_H(K intersect H) = H intersect int(K).

The right-to-left containment is immediate by intersecting an ambient ball with H. For the reverse, let p be in the relative interior of K intersect H, and choose q in H intersect int(K). If p=q there is nothing to prove. Otherwise relative interior permits a point r=p+epsilon*(p-q) in K intersect H for sufficiently small epsilon>0. Now

    p = epsilon/(1+epsilon)*q + 1/(1+epsilon)*r,

so the first fact puts p in int(K). This proof requires no general-position or full-dimensional-intersection assumption beyond H meeting int(K).

For an open realization, choose one witness p_w for every nonempty codeword w and let H be their affine span. Restrict every field to H. Relative openness and convexity are preserved; the restricted code is a subset of C and contains every nonempty word. If k=|C|-1>=2, the distinct word witnesses give an affine space of dimension between one and k-1. Intersect all restricted fields with one sufficiently large open ball in H containing the witnesses. No membership pattern changes inside the ball, and all fields vanish outside it, recovering the empty word. The result is a realization in dimension at most k-1=|C|-2.

The closed case is identical, using a common closed ball. On its boundary the original field memberships are unchanged; outside it every field vanishes. Thus truncation adds only the already-permitted empty word.

For a non-degenerate realization, take closed convex fields K_i such that their code and the code of their interiors are both C. This is precisely Jeffs's [Definition 1.5](https://link.springer.com/article/10.1007/s00454-023-00512-1). If the starting realization is open, passing to its closures gives this form, using int(cl(U))=U for an open convex set U.

We first show that each nonempty word has a **single stable witness** for both collections. For a word w choose a witness x_w in its closed atom and a witness q_w in its interior-code atom. For every i in w, x_w lies in K_i and q_w lies in int(K_i), so

    p_w = (1-t)x_w+tq_w

is in int(K_i) whenever t>0. For every j not in w, x_w lies outside the closed set K_j. Its complement contains a neighborhood of x_w, so for a sufficiently small positive t the same point p_w remains outside every such K_j. There are finitely many j, so a single t works simultaneously. Consequently p_w is in the interior of every positive field and outside every negative closed field; a small ambient ball around p_w has the same word for both collections.

Let H be the affine span of these stable witnesses for nonempty words. Every used field K_i has an interior point in H, since some word contains i. An unused field is empty. The relative-interior identity proved above therefore applies to every field:

    int_H(K_i intersect H) = H intersect int(K_i).

Both restricted codes are subsets of C, and both contain every nonempty word at its chosen witness. A common closed ball in H, whose relative interior contains all witnesses, gives bounded closed fields. Their relative interiors are the restricted interior fields intersected with the open ball, because interior commutes with finite intersections. Both codes are exactly C: all nonempty witnesses survive and the empty word appears outside the ball. This proves the non-degenerate bound in dimension at most |C|-2.

If C has at most one nonempty word, realize every label in that word by the same nontrivial compact interval and every other label by the empty set. The closed intervals and their interiors have the same code. Thus all three dimensions are at most one, completing the exceptional small cases.

This witness-span lemma is included as an elementary supporting result; no claim of external novelty is made for it in isolation.

## Unrestricted leading neuron count and exponential growth rate

For type t in {open, closed, non-degenerate}, let N_t(d) be the minimum number of neurons in a code with finite type-t embedding dimension exactly d. Let N_equal(d) be the analogous minimum requiring all three dimensions to equal d. For d>=2, the preceding theorem and |C|<=2^n give

    ceil(log_2(d+2)) <= N_t(d) <= N_equal(d) <= s(d)+2.

The upper construction works for every d, by selecting any d members of a sufficiently large middle layer. Since

    binom(m,floor(m/2)) = (1+o(1)) * 2^m * sqrt(2/(pi*m)),

we obtain

    N_t(d) = log_2(d) + O(log log d),
    N_equal(d) = log_2(d) + O(log log d),

and the explicit upper bound has second term (1/2)log_2 log_2(d)+O(1). In particular all these minimum-neuron functions divided by log_2(d) tend to one. The second-order term and exact minima are not determined.

Equivalently, if M_t(n) is the largest finite type-t dimension among codes on n neurons, then for n>=4,

    binom(n-2,floor((n-2)/2)) <= M_t(n) <= 2^n-2.

Thus lim_(n->infinity) M_t(n)^(1/n)=2 for each of the three types. The lower bound even holds for the maximum common value achieved when all three dimensions are required to be equal. Prior work already supplies a stronger open-only central-binomial lower bound with n-1 in place of n-2; the new construction supplies the closed and simultaneous conclusions. These are asymptotic partial consequences for Jeffs's Questions 6.1 and 6.3, not exact answers to those questions and not additional complete-original counts.

## Consequences and limits

* The first decoder-class example with d>n uses n=7: the central values for m=2,3,4,5 are 2,3,6,10, whereas n=m+2 is 4,5,6,7. In particular the 35-word seven-neuron code of closed dimension ten is optimal in neuron count **within this entire positive-intersection decoder class**.
* Every d>=2 has a realization of all three dimensions d using n_intersection(d) neurons. By the elementary central-binomial asymptotic, this is log_2(d)+(1/2)log_2 log_2(d)+O(1).
* A code with fewer neurons and embedding dimension d might exist by an obstruction not obtainable as a positive-intersection image of H_d. The theorem neither excludes that possibility nor resolves the unrestricted minimum-base-size question.

## Reproducible diagnostic

The independent [verification script](../sims/verify_antichain_compression_agent48.py) enumerates all 7,711 labelled antichains with at least two members on two through five base labels, using comparability exclusion rather than the author's code. It verifies exact decoding for 189,585 source words, 379,170 rational witness evaluations for closed and interior realizations, and 1,220,256 coordinate-threshold/orthant boundary evaluations. The output is PASS. These finite checks support the construction and implementation; the all-order proofs above and in the reviewed construction do not rely on them.
