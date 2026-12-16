# All coanalytic distance centers have co-null G_delta realizations

Agent 5, 2026-12-10. **Complete positive candidate for Głąb–Prus-Wiśniowski survey Problem 33.** Independent mathematical reviews and scoped literature clearance remain pending. The theorem below is stronger than the original. It is an ordinary ZFC argument; no additional set-theoretic hypothesis and no computational premise is used.

## Abstract

For a nonempty subset K of the real line, write

    C(K) = {t >= 0 : for every x in K, x-t in K or x+t in K}.

We prove that a subset A of the nonnegative real line is C(K) for a Borel K if and only if A is coanalytic and contains 0. In the affirmative direction K may always be chosen G_delta, dense, and with complement a sigma-compact set of Hausdorff dimension zero. Moreover, every bounded such A has a bounded G_delta realization. This gives a positive answer to Problem 33 in Głąb and Prus-Wiśniowski, *Achievement sets – current results and open problems*, [arXiv:2512.17285v1, §7](https://arxiv.org/html/2512.17285v1#S7), dated 19 December 2025, which asks for a Borel realization of every Borel A containing 0. The central device is a simultaneous modular separation of continuous tags, with the given distance included in each tag's linear expression. This avoids the full-span obstruction to the earlier fixed-subspace independent-tag method.

## 1. A continuous thin-graph lemma

Call a set sigma-compact if it is a countable union of compact sets. Let T be a countable disjoint topological sum of compact zero-dimensional metrizable spaces, with a countable basis of compact clopen sets, and let d:T -> R be continuous. The same compact clopen basis can be used to separate any finite list of distinct points by pairwise disjoint basis elements.

**Lemma.** There is a continuous p:T -> [0,1] with both properties below.

(i) For any k >= 1, distinct t_1,...,t_k in T, and rational coefficients a_i,b_i with every a_i nonzero,

    sum_i (a_i p(t_i) + b_i d(t_i)) != 0.                    (1)

(ii) For any fixed such k and coefficient lists, the set of values of the sum in (1), as the distinct t_i vary, is sigma-compact and has Hausdorff dimension zero.

Only the coefficients of p are required to be nonzero. We make **no** assertion about an equation that includes a distance at a tag whose p-coefficient has canceled. This distinction is essential and permits d(T) to contain an interval, or even to be all nonnegative reals.

*Proof.* It suffices to handle integer coefficients (clear a common denominator; scaling does not change dimension). A test consists of k >= 1, pairwise disjoint nonempty compact clopen basis sets U_1,...,U_k, and integer a_i != 0, b_i. There are countably many tests. List them in a sequence in which each test occurs infinitely often. The empty T is trivial, so assume T nonempty. Begin with the constant p_0=1/2 and r_0=1/2. We construct continuous p_j and positive real numbers r_j <= r_(j-1)/4 such that, for every t, the closed intervals

    I_j(t) = [p_j(t)-r_j, p_j(t)+r_j]

are nested in I_(j-1)(t). In particular all their points are in [0,1].

At stage j >= 1, let the current test be (U_i,a_i,b_i)_{i=1}^k. Choose an integer q=q_j >= max(2,j) so large that 1/(2q)<r_(j-1)/4. Set

    epsilon = min(1/(16k), q^(-j)),  theta_1=1/2,
    theta_i=0 for i>1.

For every t in U_i, choose an integer m nearest to q(a_i p_(j-1)(t)+b_i d(t))-theta_i. The real number

    y_t = (m+theta_i-q b_i d(t))/(q a_i)

satisfies q(a_i y_t+b_i d(t))=m+theta_i and

    |y_t-p_(j-1)(t)| <= 1/(2q|a_i|)<r_(j-1)/4.

By continuity of p_(j-1) and d there is a relatively open neighborhood of t in U_i on which the *constant* y_t satisfies both

    |y_t-p_(j-1)(s)| < r_(j-1)/2,
    |q(a_i y_t+b_i d(s))-m-theta_i| < epsilon/2.

Compactness gives a finite such cover; zero-dimensionality gives a finite clopen partition refining the cover. For clarity, choose a clopen neighborhood contained in a cover member at each point, take a finite subcover by compactness, then successively subtract the earlier clopen sets. On each partition piece define p_j to equal the corresponding y_t. On the complement of the union of the U_i put p_j=p_(j-1). The pieces and complement are clopen in T, so p_j is continuous; the displacement is everywhere < r_(j-1)/2. Choose

    0 < r_j <= min(r_(j-1)/4, epsilon/(2q max_i |a_i|)).

This gives the required nesting. The nested intervals shrink uniformly to points p(t); equivalently p_j converges uniformly to p, which is continuous. For every s in U_i at stage j, its final value p(s) satisfies, for the integer m of its partition piece,

    |q(a_i p(s)+b_i d(s))-m-theta_i| < epsilon.

For any tuple t_i in U_i, addition gives an integer N with

    |q sum_i(a_i p(t_i)+b_i d(t_i)) - N - 1/2| < k epsilon <= 1/16.   (2)

The sum cannot be zero: its q-multiple lies strictly within 1/16 of a half-integer. Every finite distinct tuple has pairwise disjoint compact clopen basis neighborhoods, and every associated coefficient test occurs. This proves (i).

Fix now one tuple of U_i and integer coefficient lists. The set S of sums for t_i in U_i is compact and bounded, say S subset [-R,R]. At each occurrence j of this test, (2) covers S by intervals centered at (N+1/2)/q, each of length 2k epsilon/q <= 2k q^(-j-1). Only at most 2Rq+3 of these intervals intersect [-R,R]. For every s>0 their total s-power of lengths is at most

    (2Rq+3)(2k)^s q^(-s(j+1)),

which tends to zero along the infinitely many occurrences, because q>=j and j tends to infinity. Their maximum length tends to zero as well. This is precisely a sequence of Hausdorff s-content covers establishing H^s(S)=0 for all s>0. The set of sums over arbitrary distinct tuples is the countable union of such compact S, since the distinct tuples can be separated by pairwise disjoint compact clopen basis sets. Countable stability of Hausdorff dimension proves (ii). The argument for rational coefficients is obtained by multiplying by a common denominator. QED.

In particular p is injective (k=2, a=(1,-1), b=(0,0)); more importantly, an anchor p(t_0) can never equal a convex combination of endpoints from at least two distinct tags, with positive rational total weight on each involved tag. Indeed, subtract p(t_0), combine coefficients at the same tag, and every remaining p-coefficient is nonzero: it is positive for each other tag and negative for t_0, since its original weight is strictly less than 1 (or zero if absent). This is (1). We will use the argument explicitly below.

## 2. Compact parameter coding of arbitrary analytic missing distances

Let A subset [0,infinity) be coanalytic with 0 in A, and let D=[0,infinity) minus A, an analytic set not containing zero. If D is empty take K=R, so assume otherwise.

We use only the standard characterization of analytic subsets of a Polish space as projections of closed subsets of its product with Baire space N^N. For each integer n>=1, choose a closed relation

    R_n subset [0,n] x N^N,  projection onto [0,n] = D intersect [0,n].

Let C=2^N denote Cantor space, and let f_n:C->[0,n] be the continuous onto map f_n(s)=n sum_(j>=0) s_j 2^(-j-1). Let Z be the G_delta subset of C consisting of sequences with infinitely many ones. It is homeomorphic to N^N via unary blocks (a sequence of counts of zeros before successive ones). Denote a homeomorphism by h:N^N->Z.

Set T_n=C x C and define continuous d_n(s,z)=f_n(s). Let

    V_n = {(s,z) : z in Z and (f_n(s),h^(-1)(z)) in R_n}.

This set is closed relative to C x Z, which is G_delta in compact metrizable T_n. A relatively closed subset of a G_delta set is G_delta in the ambient metric space, since it is the intersection of that G_delta set with an ambient closed set. Hence V_n is G_delta in T_n and T_n minus V_n is F_sigma (and sigma-compact). Its image under d_n is exactly D intersect [0,n], by surjectivity of f_n and the defining projection of R_n. In particular every tag in V_n has positive d_n. Empty relations are allowed.

Take T to be the disjoint topological sum of these T_n; let d be d_n on its nth component, and let V be the union of the V_n in T. Thus T meets the hypotheses of the lemma, d is continuous, d(V)=D, and T minus V is sigma-compact. Call the tags in V valid and the other tags invalid. The coding keeps the compact families of invalid tags, rather than deleting them. This is how we retain F_sigma regularity even for analytic non-Borel D.

Apply the thin-graph lemma to this T,d and obtain p:T->[0,1]. For each tag t write e_+(t)=p(t)+d(t), e_-(t)=p(t)-d(t).

## 3. Construction of the hole set

A dyadic rational is an integer divided by a nonnegative integral power of 2. Define H subset R to be the union of the following three families.

* Both endpoints e_+(t), e_-(t) of every tag t in T.
* All finite dyadic convex combinations of endpoints in which at least two distinct tags have positive total coefficient. More precisely, for k>=2 distinct t_1,...,t_k, take nonnegative dyadic c_i^+,c_i^- with c_i=c_i^++c_i^->0, sum_i c_i=1, and include

      sum_i [c_i p(t_i) + (c_i^+-c_i^-) d(t_i)].              (3)

* For each invalid tag t in T minus V, include the full dyadic single-tag segment

      p(t)+u d(t),  u dyadic, -1<=u<=1.                       (4)

No other points are included. Every point in H has a representation as a finite dyadic convex combination of endpoints; (4) uses weights (1+u)/2 and (1-u)/2. We call the distinct tags with positive total coefficient its support, for that representation. Uniqueness of representation is neither needed nor asserted.

**Regularity.** The first family is the union of continuous images of the compact components T_n and is sigma-compact. For the second, fix the coefficient pattern. Every p-coefficient c_i is nonzero, and the distinct-tuple domain is covered by countably many compact products of pairwise disjoint compact clopen sets; the image of each is compact. This proves sigma-compactness for this pattern. There are countably many finite dyadic patterns. For the third, T minus V is sigma-compact, the map in (4) is continuous for each fixed u, and there are countably many u. Consequently H is sigma-compact, hence F_sigma in R. Each of the three families has Hausdorff dimension zero by Lemma (ii), because the p-coefficients in all its patterns are nonzero (for (4), use a subset of the full single-tag image). Countable stability proves dim_H H=0 whenever H is nonempty; the empty case is harmless. In particular H is Lebesgue null and meager (each compact null set is nowhere dense). Therefore K=R minus H is G_delta, dense and co-null.

**Anchor exclusion.** Fix valid t_0. Its anchor p(t_0) is not in H. In a single-tag representation with t=t_0 only the two endpoints are allowed, and d(t_0)>0. In a single-tag representation with t!=t_0, equality to p(t_0) would contradict (1) with p-coefficients 1,-1. For a representation (3), equality to p(t_0) gives a rational relation on the union of its tags with t_0. If t_0 is present its p-coefficient after subtraction is c_0-1<0 because at least one other tag has positive weight. If it is absent its coefficient is -1. Every other coefficient is positive. Thus all p-coefficients are nonzero, and (1) again contradicts equality. This argument covers all representations, so it is unaffected by possible equalities among distinct mixed combinations.

**Midpoint property.** Let u,v in H and select any representations of them of the indicated kinds. Their midpoint is another finite dyadic convex combination of endpoints, with support the union of the two supports, because all total tag coefficients are nonnegative and positive coefficients persist on averaging. If the union contains at least two tags, (3) includes the midpoint in H. If the union contains just one tag t and it is invalid, (4) contains the midpoint by dyadic convexity. If the sole tag is valid, u and v are its endpoints. Identical endpoints have their midpoint in H. Opposite endpoints have half-separation d(t) in D; their midpoint is the excluded anchor. Therefore

    u,v in H and |u-v|/2 in A  ==>  (u+v)/2 in H.             (5)

The only possible failures of midpoint closure are the opposite endpoints of valid tags, and every such pair is a failure by anchor exclusion.

## 4. Exact center and descriptive classification

For t in A, if x in K had neither x-t nor x+t in K, these two points would be in H with half-separation t. Property (5) would put their midpoint x in H, a contradiction. Thus A subset C(K). Conversely for d_0 in D choose a valid tag t with d(t)=d_0. Its anchor p(t) is in K but both p(t)-d_0 and p(t)+d_0 are in H. Hence d_0 not in C(K). This proves C(K)=A exactly, including t=0.

For the converse, if K is Borel, its missing-distance relation is the projection onto the second coordinate of the Borel set

    {(x,t) in R x [0,infinity) : x in K, x-t notin K, x+t notin K}.

It is analytic, so C(K) is coanalytic. Also 0 is always central. This proves the claimed exact classification. In particular every Borel A containing 0 has a Borel realization, with the stronger G_delta, dense and co-null conclusion. The proof uses no restriction on the rational span of A or D.

As an immediate consequence, the Borel-rank-two complexity of the center operator is sharp: a coanalytic-complete subset of [0,infinity) containing 0 (for example a copy of the well-founded-tree set embedded in a positive Cantor interval, with 0 adjoined) occurs as the center of a dense G_delta set whose complement has Hausdorff dimension zero. The same conclusion for all coanalytic targets follows directly from the construction, not from an assumption of Borelness of the target.

## 5. Bounded realizations of bounded coanalytic targets

Suppose now A subset [0,M], 0 in A, M>=0. For M=0 take a singleton. For M>0, run the preceding construction with the analytic missing slice D_0=[0,M] minus A, a **single** compact parameter family C x C with the distance map f:C->[0,M] instead of the countably many T_n. The validity coding is identical, and the resulting H is contained in [-M,1+M] because all anchors lie in [0,1] and all endpoint convex combinations lie in that range. The global center of R minus H is [0,infinity) minus D_0. If D_0 is empty take H empty.

Set K_0=[-3M-1,3M+2] minus H, a nonempty bounded G_delta set. Every missing witness for t in D_0 is preserved. For t<=M any pair of holes in the complement of K_0 whose midpoint is in K_0 cannot involve both an exterior ray and an internal hole (their separation exceeds 2M), nor opposite exterior rays; if both points belong to the same exterior ray their midpoint lies there. Thus the original midpoint rule is still valid for t in A. We have C(K_0) intersect [0,M]=A.

Translate K_0 into [0,B] with B>=max(diam K_0,2M); choose L>2B and L-B>M. Add three compact intervals of length 2M starting at L,3L,7L. Each of these intervals supports every distance <=M at every one of its points, and no such distance connects two different blocks. Thus the center on [0,M] is unchanged.

If t>M were central, the midpoint of each of the three new intervals would need a neighbor in a different block. The six positive start differences of blocks starting at 0,L,3L,7L are L,2L,3L,4L,6L,7L, all distinct. Each cross-block distance lies in the band of its start difference plus [-B,B]. Since L>2B the bands are disjoint. A fixed t can connect at most one unordered block pair and hence cannot supply the needed neighbors for three distinct interval midpoints. Therefore no t>M is central. The union is bounded and G_delta (finite unions of G_delta sets in a metric space are G_delta), and its center is exactly A. This bounded-source companion does not assert compact realizability; the adjacent survey Problem 34 has a negative solution.

## 6. Source and priority scope

The exact original statement is given in §7 Problem 33 of the survey [arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1#S7), explicitly following the transfinite realization theorem and requesting Borel descriptive regularity. It was posted 19 December 2025. Mateusz Kula, *Center of distances and Bernstein sets*, [arXiv:2502.06404v1, Theorem 2](https://arxiv.org/html/2502.06404v1), establishes unrestricted realizations by a transfinite choice of tags and also Bernstein realizations; that argument does not establish Borel regularity. The 2024 paper *On the operator of center of distances between the spaces of closed subsets of the real line*, DOI 10.12775/TMNA.2023.023, handles closed-source/compact-target cases, not this general descriptive classification. The earlier Agent 5 proper-span theorem is subsumed in existence by the present proof (its special F_sigma-source conclusion and sharp open/closed observations remain separate companions). The present proof replaces linear independence modulo a fixed subspace with simultaneous phase separation only at the nonzero anchor coefficients; it does not select a Borel Hamel basis.

A focused web search on 2026-12-10 using the survey title, Kula, Borel/coanalytic centers and realization did not surface a matching resolution. That is scoped evidence, not an exhaustive novelty decision. Independent reviewers should reconstruct the thin-graph lemma including its uniform perturbations, the compact parameter coding, the nonzero coefficients in the anchor-exclusion proof, sigma-compactness, and exact midpoint rule, and independently assess priority. The complete original answer is a **candidate**, not yet a counted internally verified solution. The proof is self-contained modulo the standard analytic-set closed-projection characterization, elementary topology of zero-dimensional compact metric spaces, and elementary properties of Hausdorff dimension. No formal check of the full descriptive-topological argument is claimed at this checkpoint.
