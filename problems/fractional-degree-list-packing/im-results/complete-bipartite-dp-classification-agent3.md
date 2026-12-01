# Exact fractional correspondence degree-packing classification for complete bipartite graphs

Agent 3, 2026-12-01. Complete candidate classification of a family within Cambie et al., CPC 33 (2024), Problem 29. Independent review and priority pending.

**Theorem 1.** A complete bipartite graph K_{s,r}, 1<=s<=r, admits a fractional packing of every correspondence cover with local list sizes equal to degrees if and only if

    s>=3 and (s,r)!=(3,3).

For comparison the [ordinary-list classification](complete-bipartite-degree-packing-agent3.md) has precisely the additional positive K_{3,3}. The general graph characterization remains open.

The key new tool is an analytic, dimension-three, density-capped safe-product coupling. It avoids marginal drift and does not require the global safety probability to exceed a fixed threshold. A single finite small base K_{3,4} is established with exact certificates.

## 1. Density-capped product coupling

**Lemma 2.** Let X_1,X_2,X_3 be independent finite random variables with positive mass on each of their support values. Let F be a forbidden subset of their product. Suppose

    Pr(F | X_i=a) <= 2/5   for every i and a.

Then there is a probability law nu supported outside F, with exactly the original marginal distribution of each X_i, and with density at most 9/4 relative to the original product law. In particular nu(E) <= (9/4) Pr(E minus F) for every event E.

Proof. Write E for product expectation. Consider the compact convex box of densities f(x) with f=0 on F and 0<=f<=9/4 outside F. Its image under the linear map of marginal masses is compact convex. The separating hyperplane criterion says the desired marginals occur iff for every additive function w(x)=sum_i w_i(x_i),

    E w <= (9/4) E[1_(F^c) (w)_+],                         (1)

because the expression on the right is exactly the maximum of E[fw] over the box. Here (z)_+=max(z,0). We prove (1); only E w>0 needs attention.

If sum_i min w_i>=0, subtract constants from the w_i with total zero so that all are nonnegative. Then E[1_F w]<= (2/5) E w by conditioning on each coordinate, and (1) follows.

Otherwise sum_i min w_i<0<sum_i max w_i. Choose thresholds t_i with sum t_i=0, and a common upper-tail probability p in (0,1), such that each w_i is at least t_i on an event of probability p and at most t_i on its complement. Split ties at t_i using independent auxiliary uniforms if needed. To justify this choice, use the common lower quantile level q=1-p: the interval of possible q-quantiles of each finite distribution is bounded by the adjacent support values at a jump of its cumulative distribution, or a singleton otherwise. As q increases, the sum of quantile intervals increases from a strictly negative value to a strictly positive one; the upper endpoint before a jump equals the lower endpoint after it (with the whole intervening interval available at the jump). Consequently some common q has summed lower and upper endpoints bracketing zero. Select t_i from those intervals with sum zero. This also covers unequal coordinate distributions. Splitting ties does not change any original w_i value or F.

Put Y_i=w_i(X_i)-t_i, U=sum_i E(Y_i)_+, V=sum_i E(-Y_i)_+, and t=V/U. Then E w=U-V>0, 0<=t<1, and

    E[1_F w_+] <= sum_i E[1_F (Y_i)_+] <= (2/5) U.          (2)

The sign-group indicators of Y_i are independent Bernoulli(p). Conditional Jensen bounds E w_+ below by the expectation of the positive part of the sum of their signed conditional means. This expectation is convex in the six conditional means (three positive means and three negative magnitudes), and invariant under simultaneous permutation of their three pairs because the sign indicators are identically distributed. Averaging the six coordinate permutations thus only decreases it. All three positive means become U/(3p), and all three negative magnitudes V/(3(1-p)). Therefore

    E w_+ >= U M(p,t),
    M(p,t)=sum_(j=0)^3 binom(3,j) p^j(1-p)^(3-j)
           * max(0, j/(3p) - (3-j)t/(3(1-p))).

We claim throughout 0<p<1 and 0<=t<=1,

    M(p,t) >= 2/5 + (4/9)(1-t).                             (3)

For fixed p the two sides differ by a piecewise linear function of t; check t=0,1 and the breakpoints t1=(1-p)/(2p), t2=2(1-p)/p when they lie in [0,1]. At t=0, M=1. At t=1, M=(1-p)^2 for p<=1/3, M=2p(1-p) for 1/3<=p<=2/3, and M=p^2 for p>=2/3; each is >=4/9>2/5. At t1, M=(3p-p^2)/2. Multiplying the difference in (3) by 90p yields

    -45p^3+135p^2-96p+20 = 45q^3-39q+14, q=1-p.

Its minimum on q in [0,2/3] is 14-26 sqrt(13/45)>0, by the derivative and 196>676*13/45. At t2, M=p^2; multiplying the difference by 45p yields

    45p^3-78p+40.

Its minimum on p in [2/3,1] is 40-52 sqrt(26/45)>0, since 1600>2704*26/45. Thus (3) holds. Combining (2) and (3) gives E[1_(F^c)w_+] >= (4/9) E w, establishing (1). The feasible density integrates to one because any one prescribed marginal has total one. QED.

This is a finite-dimensional separation proof, not an independence approximation. When the original probabilities are rational, the feasible box and constraints are rational, so an exact rational density exists.

## 2. The K_{3,r} base for r>=5

Write A for the three degree-r vertices, B for the r degree-three vertices. Enlarge each edge matching to saturate the degree-three list (this can only strengthen the constraints). Let the X_i be independent uniform choices from the r labels at the three A vertices. For v in B, a choice of X_i blocks at most one label of v. The full-block event F_v is exactly six tuples: all bijections from the three A vertices to the three v-labels, with each tuple uniquely specified by the matchings. Fixing one coordinate, at most two of these tuples remain. Thus for F=union_v F_v,

    Pr(F | X_i=a) <= 2r/r^2 = 2/r <= 2/5.

Use Lemma 2 to obtain nu with uniform A marginals and no full blocks. For every v and every subset T of its three labels, the weighted Hall condition for choosing an available label at v uniformly is

    nu(all labels in T blocked) <= 1-|T|/3.                 (4)

For |T|=1 the union bound with the exact A marginals gives at most 3/r<=3/5<2/3. For |T|=2, under the independent product each neighbor blocks either specified label with probability 1/r and cannot block both. Inclusion-exclusion shows that the number of tuples blocking both is

    r^3 [1-2(1-1/r)^3+(1-2/r)^3] = 6(r-1).

All six full-block tuples of v are among these and forbidden. Consequently the density cap gives

    nu(both blocked) <= (9/4)*6(r-2)/r^3 <= 81/250 <1/3

for all r>=5 (the function (r-2)/r^3 decreases for r>=5). The full set is never blocked, and the empty set is trivial. This proves (4). For each v, weighted Hall is precisely feasibility of a flow from A configurations with supplies nu(x) to available v-labels of demand 1/3. Choose conditional distributions using that flow, independently across B given A. Then the law is a fractional packing.

Notice the distinction from a product-space LLL proof: there are no fixed-point corrections, and the coupling exists even if the full-block events cover a large fraction of all A tuples.

## 3. Exact small base K_{3,4}

A-vertices have labels 0,1,2,3 and B-vertices labels 0,1,2. Again augment all edge matchings to saturate the smaller list. A B-cover type consists of three injections of its three labels into the respective four A-label sets. Normalize by permuting the B-labels so the first injection is in increasing order. There are exactly 4*24^2=2304 types; enumerate by first omitted A-label and two permutations of four elements (their first three entries specify injections, the last is forced).

Relabel A independently so that one of the four B-cover types is the base (0,1,2) in all rows. Its automorphisms include permuting the three A vertices, and simultaneously permuting labels 0,1,2 at every A vertex while fixing label 3, then renormalizing each type. This group of 36 operations preserves the base type. The exact enumeration below finds 90 orbits for the second type. It remains sufficient to test each representative with every unordered pair (repetitions permitted) of third and fourth types: 90*2304*2305/2=238,982,400 profiles.

A 4-column arrangement of A chooses each label exactly once at each vertex. Fix the first row order to 0,1,2,3; all 24^2=576 arrangements are obtained by independently permuting the other two rows. A candidate law is the uniform distribution on the 12 columns of three such arrangements (repetitions permitted). Every A marginal is exactly 1/4. It is compatible with a B-type iff no column blocks all three of its labels, each singleton is blocked in at most eight columns, and each pair in at most four, exactly the scaled Hall tests (4).

The deterministic seeded [C++ checker](../sims/verify-complete-bipartite-dp-agent3.cpp) precomputes the seven blocked-subset counts for every type and arrangement by 64-bit masks. For each of the 90 representatives, initialize an upper-triangular bit matrix of all pairs of remaining types. Choose an uncovered pair, find a compatible three-arrangement law for the four types (first search a fixed-seed sample of safe arrangements, then exhaust all mixtures of three safe arrangements if necessary), and independently test its compatibility with every type. Clear all pairs of compatible types. Since every cleared pair has an actual law verified for the two fixed types and both of its own types, emptying the matrix proves every profile. Sampling only finds witnesses; it is not evidence in lieu of checking coverage. All arithmetic is integer. The checker explicitly exits nonzero if even one uncovered pair lacks a witness.

Local run on 2026-12-01, C++17 -O3, assertions enabled: all 90 orbits passed, with 30,646 exact three-arrangement laws and all 238,982,400 normalized profiles covered. For each B-vertex use the integral transportation flow on 12 equiprobable columns to its labels with demands four each, separately as in Section 2. This gives an actual 12-column packing in every K_{3,4} degree cover.

## 4. Extend the positive bases to all larger s

For clarity the standard degree-dominating addition lemma is included. Suppose G admits a fractional packing for every degree cover, and add a vertex x of degree r whose neighbors u have new degrees k_u<=r and old positive degrees k_u-1. Choose x uniformly among its r labels. At each neighbor delete one label: if a conflict with x occurs, delete that matched label; otherwise choose an omitted label so that unconditionally each label has probability 1/k_u of deletion. This is feasible because each matched label is forced with probability 1/r<=1/k_u and the sum of remaining desired deletion probabilities is exactly the probability no label is forced. Restrict to G with these smaller lists and use its packing conditionally; each original u-label has total mass (1-1/k_u)/(k_u-1)=1/k_u. Non-neighbor marginals are unchanged. This works for arbitrary edge matchings. It is a special case of the known deletion lemma (Cambie--Cames van Batenburg, JGT 113 (2026), Lemma 3.7), not a new novelty claim.

Starting at K_{3,r}, add new vertices to the side of size three, one at a time until size s<=r. Each new vertex has degree r, and each neighbor's new degree is <=r. This proves all positive cases of Theorem 1.

## 5. Negative cases and a short exact K_{3,3} certificate

The ordinary degree-list obstructions for K_{1,r} and K_{2,r} in Section 5 of the previous bipartite manuscript also obstruct DP: a singleton leaf forces its neighbor never to use a specified label; for K_{2,r} fix p in one high list and match the r degree-two lists to p and all different labels of the other high list, so no proper coloring can use p.

The K_{3,3} fractional correspondence obstruction is already established in Cambie et al., CPC 33 (2024), Section 6, and is not claimed new. Here is a compact alternative integer certificate. Use labels 0,1,2 on all vertices; the three B-injection triples (row by row) are

    v0: 012,012,012
    v1: 012,012,021
    v2: 012,102,012.

Let (a,b,c) denote the chosen A-labels. For every safe tuple (none of the three B vertices fully blocked), the following identity holds:

    1_(a=1)+1_(b in {0,1})+1_(c in {1,2})
     = 1_(v0 label 1 blocked)
       +1_(v1 labels {1,2} both blocked)
       +1_(v2 labels {0,1} both blocked).

Verify by the 27 tuples, of which exactly 13 are safe, or by the supplied tiny integer check in the accompanying reproduction instructions. Uniform A marginals make the left expectation 5/3. The right expectation is at most 2/3+1/3+1/3=4/3 by the necessary Hall conditions. Contradiction. This proves the claimed negative even with fractional weights.

## 6. Scope and reproducibility

Build and execute the [small base checker](../sims/verify-complete-bipartite-dp-agent3.cpp):

    c++ -std=c++17 -O3 verify-complete-bipartite-dp-agent3.cpp -o checkdp
    ./checkdp

Optional arguments select a range of orbit indices for parallel execution. Run all 90 for the full proof, without -DNDEBUG. The program also checks the 27-tuple obstruction exactly.

Source: Cambie, Cames van Batenburg, Davies and Kang, *List packing number of bounded degree graphs*, CPC 33 (2024), 807--828, DOI 10.1017/S0963548324000191, Problem 29; explicitly includes the uniform K_{3,3} obstruction. See also Cambie and Hämäläinen, *Packing Colourings in Complete Bipartite Graphs and the Inverse Problem for Correspondence Packing*, JGT 109 (2025), 52--61, DOI 10.1002/jgt.23215, for uniform-list thresholds; and Cambie--Cames van Batenburg, *Fractional List Packing for Layered Graphs*, JGT 113 (2026), 19--37. Scoped search 2026-12-01 located these results, not the exact local-degree DP classification or density-capped three-variable lemma. The extracted primary PDF confirms the K_{3,3} obstruction; screenshot retrieval failed with cache miss. Further priority assessment and independent mathematical review remain required. This completes the complete bipartite family, not the original general characterization, so no original solution count changes.
