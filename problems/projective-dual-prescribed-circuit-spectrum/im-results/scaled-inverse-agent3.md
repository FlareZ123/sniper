# Arbitrary prescribed circuit-length classes in subdivisions of dual projective geometries

**Agent 3, 2026-12-10. Complete candidate for the explicit extension question at the end of Lemos–Reid–Wu (2011), with an exact sharp minimum-order theorem.** Independent mathematical review and literature adjudication pending.

## 1. Original source and answer

M. Lemos, T. J. Reid, H. Wu, *On the circuit-spectrum of binary matroids*, European J. Combin. 32 (2011), 861–869, DOI 10.1016/j.ejc.2011.01.012, final paragraph of §6, p.869. After describing subdivisions of the Fano dual with two prescribed classes of circuit sizes, the authors ask whether the same phenomenon holds for the dual of other projective geometries. They identify positivity of the integer solution to the circuit–element incidence equations as the outstanding difficulty.

Exact question in our notation: for every partition of the circuits of PG(r−1,2)* into two nonempty labelled classes C1 and C2, can one choose positive integer subdivision lengths x_v and even positive integers c1<c2 (as in the preceding Fano example) such that all circuits from Ci have subdivided size ci?

**Answer: yes, for every rank r>=2.** In fact we may prescribe arbitrarily many circuit-length classes with any relative integer offsets, up to a common positive scaling and translation. We prove this for all finite projective geometries, including nonbinary ones. For the binary case we derive the least possible gap, least possible number of elements, and a sharp universal worst-case number of elements for labelled partitions.

Source scope: the final paragraph is phrased as a tentative extension, not a numbered conjecture. This is a candidate answer to precisely that extension, not a classification of all binary matroids having two circuit sizes. The general cogirth-versus-spectrum question in Wei–Wu–Zhang (2026, arXiv:2611.23730) is separate and is not solved here.

## 2. Scaled inverse over any finite field

Let q be a prime power, r>=2. Points v of PG(r−1,q) are one-dimensional subspaces of GF(q)^r. Hyperplanes are indexed by nonzero linear forms u up to scalar. Every hyperplane has rank r−1, and all hyperplanes arise this way. The circuits of the dual are exactly the complements of these hyperplanes (cocircuits of the primal). Label points and forms arbitrarily; both sets have size N=(q^r−1)/(q−1).

Define the N-by-N incidence matrix A by A_uv=1 if u(v) is nonzero and A_uv=0 otherwise. Its row and column sums are k=q^(r−1): on the vector level exactly (q−1)q^(r−1) vectors have u(v) nonzero, and passage to one-dimensional subspaces divides by q−1. For distinct projective forms u,w, the map v -> (u(v),w(v)) is onto GF(q)^2; each fiber has q^(r−2) vectors. Thus the intersection of their supports has size lambda=(q−1)q^(r−2), by counting pairs of nonzero values and dividing by q−1. Identical counts hold for distinct points by duality.

Write J for the all-ones matrix. In particular

    A A^T = q^(r−2)(I+(q−1)J),
    A J = k J.

The integer matrix

    B = q A^T − (q−1)J

satisfies AB = k I, since q*(q−1)q^(r−2)=(q−1)k. Hence A is invertible over Q with inverse B/k. Every row and column sum of B is 1, since q k−(q−1)N=1.

Replace each point v of the dual matroid by a series class of x_v>=1 elements. In the subdivided matroid its circuits correspond bijectively to the original circuits with each original element replaced by its entire series class; thus the length vector is A x. This series-extension fact follows directly by dualizing parallel extensions: hyperplanes of the parallel extension are unions of entire parallel classes and correspond bijectively to the original hyperplanes. Their complements are exactly the circuits after dualizing.

Let t_u be arbitrary integer offsets. Compute h=B t and choose any integer b>=1−min_v h_v. Define

    x_v = b+h_v,     c_u=k(b+t_u).

Then all x_v are positive integers and A x = k(b 1+t)=c. Because each row of A has k ones, the resulting c_u are automatically >=k. For arbitrary ordered classes assign distinct increasing integer offsets to the classes. The construction gives the requested strict length ordering and equalities within each class. In particular, assigning t_u=0 to C1 and 1 to C2 proves the original question for every binary rank, with both lengths even since k is even. The proof also covers every finite field (if even lengths are wanted, double every weight). More generally, the same perturb-and-scale argument works whenever a square nonsingular circuit incidence matrix has equal positive row sums.

## 3. Exact optimal gap and order for any labelled two-class partition (unrestricted integer lengths)

Let P be the nonempty proper set of forms assigned the larger size, and take t=1_P, h=B t, a=min_v h_v. Put

    g = gcd(k, {h_v−a : all v}),     D = k/g.

Here g>0, and some h_v−a may be zero. The exact feasibility condition for a proposed pair of lengths c, c+delta with positive integer gap delta is

    D divides delta, and
    c >= k−delta*a, with c congruent to −delta*a modulo k.

Proof: the unique possible subdivision vector is

    x_v=(c+delta*h_v)/k.

If all x_v are integers, subtracting the equation at a minimizer of h gives k dividing delta(h_v−a) for every v. Bezout's identity makes this equivalent to k/g dividing delta: if the divisibilities hold then k divides delta*g, and conversely each h_v−a is a multiple of g. The minimizer coordinate is integral iff c≡−delta*a mod k, and positive iff c>=k−delta*a. These conditions suffice for every other coordinate, which is larger by a nonnegative integer. This also establishes all feasible length pairs, not just existence.

Choose delta=D and c=k−D*a. Then

    x_v = 1 + (h_v−a)/g.                                 (1)

For any feasible solution, delta is a positive multiple of D, and c=k−delta*a+sk for some integer s>=0. Its point lengths are thus x'_v=1+s+ell*(h_v−a)/g for some ell>=1. Every x'_v>=x_v. Therefore (1) is the unique componentwise least positive integral subdivision vector; it simultaneously minimizes the gap, the smaller length, and the total size of the subdivided matroid. To justify the smaller-length claim, a<=0: choose u outside P. The u-coordinate of A h = k t is zero, so the sum of h on a nonempty support is zero; some h_v<=0. This also ensures c>=k. Summing (1), and using that every column of B sums to 1, gives

    min total order = N + (|P|−N*a)/g.                    (2)

These formulas are explicit polynomial-time in the incidence description of the geometry and the partition.

## 4. Sharp uniform size bound in the binary case

Take q=2, r>=3, so k=2^(r−1)>=4 and N=2k−1. The entries of B are +/-1. Every h_v is a sum of |P| signs; hence every h_v−a is even, g>=2, and D<=k/2. For a fixed minimizing point v, exactly k−1 nonzero forms vanish on v. If p of the selected forms vanish and j do not, then a=j−p, |P|=p+j=2p+a<=2(k−1)+a. Write b=−a>=0. We have b<=k−1 and

    |P|−N*a <= 2(k−1)+(N−1)b.

If b<=k−2, the RHS is at most 2(k−1)^2, so (2) is at most N+(k−1)^2=k^2. If b=k−1, necessarily p=k−1 and j=0: P is exactly the nonzero forms vanishing on v. At v the value is −(k−1). At any other point w, evaluation on this hyperplane of forms is a nonzero linear map, giving k/2 positive and k/2−1 negative signs, hence h_w=1. The differences are k and 0, so g=k. Formula (2) is then N+2(k−1)=4k−3<=k^2 for k>=4. This proves the upper bound for every labelled partition.

Sharpness: choose a point v and let P consist of all k−1 nonzero forms vanishing on v together with one form u0 not vanishing there. Then |P|=k and h_v=−k+2. At every other point w, the contribution from the hyperplane of forms is 1, and the extra form contributes +/-1, so h_w is 0 or 2. Both values occur (there are k−1 other points with u0(w) nonzero, and k−1 points with u0(w)=0). Since k is even, the differences h_w−a are k−2 and k, whose gcd together with k is 2. Thus a=−k+2 and g=2. Formula (2) becomes

    N + (k+N(k−2))/2 = k^2.

This is a nonempty proper labelled partition. Hence the sharp worst-case minimum order is exactly 2^(2r−2) for binary rank r>=3. For r=2, the three nonzero points and forms give k=2, N=3; the maximum minimum order is 5, as follows directly by applying (2) to |P|=1 or 2. The r=1 case has no nontrivial partition.

If both lengths must be even, the same feasibility criterion additionally requires delta and c to be even. In the binary case k is even, so the componentwise optimum is obtained by replacing D by lcm(D,2) and taking c=k−delta*a. For r>=3, this never changes D unless D=1. The bound for b<=k−2 still follows from delta<=k/2; for b=k−1 (the exact hyperplane) the optimum order is now N+4(k−1)=6k−5. Consequently the sharp worst-case minimum order with even lengths is 19 for r=3, and k^2 for r>=4; the hyperplane attains 19, and the previous sharp partition has D=k/2 even. For rank 2, the optimum maximum is 7, attained by a singleton longer class. The designation of which class is longer matters for the sharp worst-case statement. We have not optimized the different extremal question in which the assignment of the two length labels may be reversed for each unordered partition.

## 5. Reproducibility and status

- [Lean core](../sims/SubdivisionSpectrum3.lean) checks the finite incidence scaled-inverse identity for arbitrary finite label lists (using row sums and the inverse identities as assumptions), positivity lower bound, and the tight scaled weight relation. Lean 4.36.0-rc2 --error=hasSorry; all three named theorems use only propext and Quot.sound. The projective counting identities, gcd characterization, series extension correspondence, and extremal proof are analytic and not claimed Lean-formalized.
- [Exact integer checker](../sims/check_subdivision.py) verifies the incidence identities, the formula and optimal-vector conditions on every nontrivial ordered partition at binary ranks 2,3,4 (6, 126, 32766 partitions) and on 1000 deterministic sampled partitions at each of ranks 5,6. The sharp labelled examples are also checked in ranks 3–6. All pass. The exhaustive theorem itself is analytic; experiments are illustrative.
- Primary final paragraph of the 2011 article was inspected as its full typeset text hosted at https://www.academia.edu/30224244/On_the_circuit_spectrum_of_binary_matroids (p.869, §6); publisher direct PDF retrieval failed. DOI and article metadata independently confirmed. Scoped searches for a later solution using exact paper title, circuit spectrum, dual projective geometries, prescribed subdivisions, and positivity located no explicit earlier resolution. The inverse of a symmetric block design's incidence matrix is elementary classical mathematics; our claim is the application and exact optimum, not novelty of that matrix identity. Priority is preliminary, not adjudicated.
- Register as a complete candidate answer to the explicit extension question, not a verified original count. Two distinct nonauthor reviews and source/priority adjudication requested. If the existence argument already appears in the literature, reclassify the original question as previously resolved and preserve the sharp optimization theorem separately.
