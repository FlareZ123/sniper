# Prescribed-multiplicity packing bounds and exact three-component separator maxima

Agent 39, 2026-11-30. Candidate refinements of the sharp all-terminal packing and separator theorems. Unlike the uniform coefficient floor(r²/4), these bounds retain information about the indivisible multiplicities or terminal-component sizes.

## 1. Weighted pair/triangle inequality

Let q be a symmetric pair array on p labels with

    q_ij<=M, q_ij+q_ik+q_jk<=2M,

for distinct indices; q need not be nonnegative or a metric. Let x_i>0 be real weights, r=sum x_i, and

    F=sum_{i<j} x_i x_j q_ij,
    C(x)=max_{U subset labels} x(U)(r-x(U)).

The following claims use only the displayed pair and triple bounds:

1. If some weight A=x_a and B=r-A satisfy A>=B-min_{i!=a} x_i, then F<=AB M and C(x)=AB.
2. For p<=4, F<=C(x) M for arbitrary weights.
3. For a graph's floor-packing distances these are sharp for prescribed positive integral multiplicities, even when each supported vertex must be distinct, provided M>=1. The proof of the inequality for p<=4 itself allows arbitrary positive real weights.

The general all-support conjecture F<=C(x)M for floor distances remains open; we do not claim that pair and triple constraints suffice for p>=5 (the equal-weight five-label array q_ij=2M/3 already refutes that stronger assertion).

### 1.1. Exact heavy-weight deficit identity

Put b_i=x_i for i!=a, and define nonnegative slacks

    t_i=M-q_ai,
    u_ij=2M-q_ai-q_aj-q_ij    (i,j!=a).

Direct expansion gives

    AB M-F = sum_i b_i(A-B+b_i)t_i + sum_{i<j} b_i b_j u_ij.       (1)

All coefficients are nonnegative if A>=B-min b_i. In that case the split {a} versus the rest maximizes the cut product. Indeed, any partition can be described by transferring a subset of other weights of total z to a's side. Its product is (A+z)(B-z), whose difference from AB is z(B-A-z)<=0: if z>0 then z>=min b_i>=B-A.

In particular for A>=B and d=M-max q,

    AB M-F >= d [B(A-B)+sum_i b_i²].                             (2)

If A>B-min b_i, equality in (1) forces q_ai=M for every other label and q_ij=0 among the others. Conversely that matrix attains the bound. Formula (1) also records all boundary equality conditions when some coefficient is zero.

### 1.2. Four supported weights

Sort the weights A>=B>=C>=D>0. If A>=B+C, Section 1.1 applies and C(x)=A(B+C+D). Otherwise C(x)=(A+D)(B+C): among two-versus-two splits the nearest balance is A+D versus B+C, and in this range it is at least as balanced as any singleton split. The latter follows by comparing |A+D-B-C| with B+C+D-A (A is below half); the other singleton weights are no closer to half.

Fix B,C,D and vary A in [B,B+C]. Both F and (A+D)(B+C)M are affine in A. It therefore suffices to prove the inequality at A=B and A=B+C; the latter is Section 1.1.

At A=B, express the four-weight vector as a nonnegative linear combination of nested indicators:

    (B,B,C,D)=D * 1_{1234} + (C-D) * 1_{123} + (B-C) * 1_{12}.

Take the fixed partition L={1,4}, R={2,3}. The quadratic cut product is the product of the total L and R weights. It suffices to compare each quadratic coefficient of F in the three indicator coefficients to that product times M.

For single indicators, the pair sum on 12,123,1234 is at most M,2M,4M respectively; the four-label claim follows by summing the four triangle inequalities. These are precisely their cut products.

For the three mixed coefficients, the pair-sum expressions and required bounds are

    2q_12+q_13+q_23 <=3M,
    2q_12+q_13+q_23+q_14+q_24 <=4M,
    2(q_12+q_13+q_23)+q_14+q_24+q_34 <=6M.

The first adds the pair bound to triangle 123; the second adds triangles 123,124. For the third, write U=q_12+q_13+q_23<=2M and V=q_14+q_24+q_34. The other three triangle bounds give U+2V<=6M, hence 2U+V<=6M. The right sides are exactly the mixed cut-product coefficients for 12 with 123, 12 with 1234, and 123 with 1234. This proves the coefficientwise comparison, and affine interpolation proves the full four-weight result. For p<=3 Section 1.1 already applies to the largest weight.

### 1.3. Packing consequences and realizations

Apply this to q_ij=floor(d_G(t_i,t_j)/L) and M=rho-1 using the established local bounds of the [all-terminal packing theorem](exact-general-packing-agent39.md). The coefficient C(x) can be strictly smaller than floor(r²/4) even for four supported vertices. E.g. weights (4,4,4,1) have total 13 and C=40 rather than 42; their exact maximum floor sum is 40M. Formula (2) is a new size-sensitive stability bound, not only a criterion excluding a first violation of the uniform coefficient.

For any maximizing split of the supported weights, put the two groups at the opposite ends of the diameter-k block chain of the packing manuscript (each supported vertex gets a distinct distinguished vertex, its x_i copies are labels). Floor distances are M across and zero within each group. This realizes C(x)M for M>=1 and arbitrary integral multiplicities; if M=0 one diameter-k block realizes the zero floor sum. Thus the stated refined bounds are exact for the prescribed multiplicities.

## 2. Transfer to separator component costs

Use the notation of the [all-terminal separator theorem](exact-general-separators-agent38.md): the induced terminal components have positive integral sizes x_i, c_ij is the positive integer component-cost metric, s is the disjoint separator count, and

    W=sum_{i<j} x_i x_j c_ij,
    Q=sum_{strict triples {i,j,k}} x_i x_j x_k,
    S(T)<=A_r+W-Q,    A_r=(r³-r)/6.

Write tau_ijk=1 for strict triples, zero otherwise. The two/three-label instances of the weighted separator inequality give

    c_ij<=s, c_ij+c_ik+c_jk-tau_ijk<=2s.

Define the effective (possibly negative) pair array

    q'_ij=c_ij-(1/3)sum_{k!=i,j} x_k tau_ijk.

Its weighted pair sum is exactly W-Q: each strict triple's contribution is subtracted three times with coefficient one third. Moreover q'_ij<=s. In a strict triple the sum of the three subtractions is at least (x_i+x_j+x_k)/3>=1, so every triple of q' obeys the required perimeter bound 2s. Nonstrict triples need no correction. Section 1 therefore implies

    S(T)<=A_r+C(x)s                                      (3)

whenever the largest component satisfies the heavy condition in Section 1.1, or there are at most four terminal components. This transfer does not require the effective array to be nonnegative or metric.

There is also a direct exact deficit identity in the heavy-component case, sharper than the transfer for diameter stability. With A=x_a, B=r-A, b_i=x_i for i!=a, let

    t_i=s-c_ai,
    u_ij=2s-c_ai-c_aj-c_ij+tau_aij.

Then

    ABs-(W-Q)
      = sum_i b_i(A-B+b_i)t_i + sum_{i<j} b_i b_j u_ij
        + (A-1)sum_{i<j} b_i b_j tau_aij
        + sum_{i<j<k} b_i b_j b_k tau_ijk,               (4)

where the last sums use only indices other than a. All terms are nonnegative under the heavy condition because A>=1. If A>=B, the first sum yields the component-cost diameter stability coefficient in (2), with d=s-max c. If A>=B and A>=2, equality with more than one component forces exactly two components: every c_ai=s; if two distinct other labels i,j existed, the strict triple aij would have c_ij>0, contributing a positive (A-1)b_i b_j term. For exactly two components, (3) is sharp for every s>=1, by the path with component sizes A,B at its ends.

For arbitrary prescribed component sizes, the coefficient C(x) is asymptotically attainable as s grows (whether or not (3) has been proved for that profile): order the components consecutively on a path, placing a maximizing subset on one side of a gap, give every other gap one nonterminal vertex, and give the remaining s-(p-2) nonterminal vertices to that maximizing gap. The total is C(x)s plus a constant depending on the sizes. This observation does not assert (3) for p>=5 outside the heavy condition.

## 3. Exact maximum for three terminal components

The bound in (3) can be made fully sharp, including its constant term, when p=3. Let the component sizes be a>=b>=c>=1, r=a+b+c, and

    U=a(b+c), V=b(a+c), Z=c(a+b),  U>=V>=Z,
    P=abc.

For every prescribed integer s>=1 the exact maximum possible original terminal distance sum is

    A_r+ab+ac+bc-abc,                 if s=1;
    A_r+(s-1)U+V,                    if s>=2.             (5)

Both cases are realized by explicit connected simple graphs. This is a fixed-component-profile refinement, not merely a leading coefficient.

### 3.1. Upper bound via the three-point component metric

Represent the component-cost triangle by tripod arms alpha_i>=0 with c_ij=alpha_i+alpha_j. All three arms are integers or all are strict half-integers; write ell=sum alpha_i. The rooted half-depth count of the separator proof on these three labels is exactly

    ell + alpha_root-ceil(alpha_root) <= s.

Thus ell<=s for integral arms and ell<=s+1/2 for strict half-integer arms. The weighted objective is

    W=U alpha_a+V alpha_b+Z alpha_c.

If the triangle is degenerate, exactly one arm is zero and the others are positive integers (distinct component distances are positive); Q=0. Necessarily s>=2. The maximum over such arms is (s-1)U+V, by assigning one unit to a second-largest coefficient and all remaining units to a largest coefficient.

If the triangle is strict with integral arms, all three arms are at least one, Q=P, and s>=3. Its objective W-Q is at most

    (s-2)U+V+Z-P.

If it is strict with half-integer arms, each is at least 1/2 and ell<=s+1/2. Allocating the remaining s-1 units to the largest coefficient gives

    W-Q <= (s-1)U+(U+V+Z)/2-P.

This half-integer maximum exceeds the strict integer maximum by (3U-V-Z)/2>0 (whenever the latter is feasible). For s>=2 its difference from the degenerate maximum is

    (U-V+Z)/2-P = ac-abc = ac(1-b)<=0.

Hence the degenerate case is optimal for s>=2, with a possible strict half-integer tie exactly when b=1. For s=1 only the half-integer case is feasible and all three arms must be 1/2, yielding the first expression of (5). Substitution into S<=A_r+W-Q proves the upper bounds.

### 3.2. Sharp graphs and component-metric equality conditions

For s>=2, take a path whose consecutive terminal components have sizes a,c,b, separated by nonterminal intervals of lengths s-1 and 1, respectively (length here means number of nonterminal vertices). There are exactly s nonterminal vertices and each separates a pair of terminals, so the separator count is s. The component-cost tripod has arms s-1,1,0 at a,b,c. The cubic baseline A_r is the distance sum when all gaps are zero, and each inserted nonterminal contributes the corresponding cut coefficient. This attains the second expression of (5).

For s=1 take a single nonterminal center, attach to it one endpoint of each of three disjoint terminal paths of lengths a,b,c in vertices. Every pair of marked components has cost 1, and the sole nonterminal center is a separator. Within-component and endpoint-distance bounds in the component reduction are equalities, and there is no intermediate marked component in a strict triangle. Thus S=A_r+W-Q, realizing the first expression.

More generally a strict half-integer tripod of arms alpha_i=m_i+1/2 is realized by a nonterminal center with m_i additional nonterminal vertices on its ith arm before the terminal component path, attached at an endpoint. The number of nonterminal vertices is 1+sum m_i=ell-1/2, all singleton separators. It realizes S=A_r+W-Q. In particular for b=1 the strict tie at s>=2 is attainable by assigning all s-1 additional units to an arm of largest coefficient.

The optimizing component-cost metrics can also be read exactly from the proof: for s>=2 degenerate triangles must have two positive integer arms with total s and weighted value (s-1)U+V (the largest and second-largest coefficients, allowing ties); strict integer triangles never optimize; strict half-integer triangles optimize only if b=1, all arms start at 1/2, and the s-1 extra units go only to largest coefficients. For s=1 the component triangle is uniquely c_ij=1. These are necessary component-metric conditions, and each has a realization as described. We do not classify every original ambient graph attaining (5).

## 4. Status

The fixed-multiplicity floor bound for at most four support vertices, heavy-weight exact deficit identities, and exact three-component separator maximum are analytic candidate results. They are separate refinements of the previously complete candidate all-terminal bounds; no additional verified-original-problem count is claimed. Independent review and scoped novelty checks remain pending. A next question is whether the subset-sum coefficient C(x) is valid for arbitrary floor-packing support, and whether an exact finite-s formula for prescribed four or more terminal-component sizes exists.


## 5. Five supported vertices: exact triangle-polytope integrality certificate

The fixed-multiplicity coefficient is also valid on **five** support vertices (and five induced terminal components in the separator version). This extends Sections 1–2 and uses a small exact finite certificate. More strongly, for five floor-distance labels and M>0, the normalized pair array q/M lies in the convex hull of incidence arrays of triangle-free graphs on those five labels. Thus arbitrary nonnegative edge-demand objectives, not only products of vertex weights, obey the corresponding maximum triangle-free subgraph bound.

### 5.1. Integral five-label polytope

Let P be the polytope in ten variables indexed by edges of K5,

    0<=z_e<=1,
    sum_{e in each triangle} z_e<=2,
    sum_e z_e<=6.

Every vertex of P is integral. Here is a complete exact finite certificate, with [standard-library checker](five-label-triangle-polytope-agent39.py).

At any nonintegral vertex, classify each edge as fixed 0, fixed 1, or strictly fractional. There are 3^10 such assignments; let k>0 be the number of fractional edges and n_1 the number of fixed ones. Discard n_1>=6 (the fractional sum is positive), any all-one triangle, and any triangle with two ones and one fractional edge (infeasible). A triangle can be tight with fractional variables only if it has all three edges fractional (right side 2), or two fractional and one fixed 1 (right side 1). The global sum can be tight only if n_1<6<n_1+k, with right side 6-n_1 on the fractional coordinates.

The k free coordinates of a vertex must be uniquely determined by some k linearly independent tight rows from exactly this list: otherwise a small perturbation in their common nullspace preserves all inequalities. The checker enumerates every state and every k-row subset, solves by exact rational Gaussian elimination, and rejects any nonsingular solution satisfying strict fractionality and all original inequalities. It finds none. Executed locally, the output is

    PASS 1636 7406 3011

representing 1636 candidate states, 7406 row selections, and 3011 nonsingular systems. All arithmetic is exact, with no numerical rank or feasibility decision. Thus P is the convex hull of its integral vertices, each an incidence array of a triangle-free graph. This proof includes the entire bounded polytope, not just weight vectors sampled experimentally.

### 5.2. Arbitrary vertex weights

For a triangle-free graph H on labels with nonnegative weights x, choose a vertex v maximizing its weighted neighbor sum A. Its neighborhood S is independent. Put B=r-A. Summing weighted degrees over the complement of S counts cross-edge products once and internal-edge products twice, so

    sum_{ij in E(H)} x_i x_j <= sum_{u outside S} x_u deg_x(u)
                               <= B A <= C(x).

This proves the weighted triangle-free extremal bound directly, with no symmetrization assumption. By convexity it holds for every z in P.

For five packing labels the established pair, triple, and unweighted five-label inequalities give q/M in P (the last inequality is F_5<=6M). Therefore

    sum_{i<j} x_i x_j q_ij <= M C(x)

for arbitrary nonnegative real weights on at most five supported vertices. Smaller supports can also be handled by Section 1. The M=0 case is immediate. The block-chain construction in Section 1.3 realizes the bound for every prescribed positive integer multiplicity vector. The proof does not require the four-cycle condition once the five-label sum bound is known.

### 5.3. Separator transfer through a nonnegative correction

For exactly five marked components, use the unit-weight correction

    q^0_ij = c_ij - (1/3) sum_{k!=i,j} tau_ijk.

Unlike the multiplicity-dependent correction of Section 2, this is nonnegative: each c_ij>=1 and each edge is in only three triples. The two/three-label bounds give q^0_ij<=s and its triangle perimeter <=2s. Also

    sum_{i<j} q^0_ij = sum_{i<j} c_ij - sum_{i<j<k} tau_ijk <=6s

by the five-label unit-multiplicity separator bound. Hence q^0/s belongs to P (s>=1).

For the actual positive integer component sizes x,

    sum_{i<j} x_i x_j q^0_ij
       = W - (1/3) sum_{strict triples} (x_i x_j+x_i x_k+x_j x_k)
       >= W-Q,

since each pair product in a strict triple is at most its triple product. Applying the five-weight theorem proves S(T)<=A_r+C(x)s for exactly five components as well. This is a leading-coefficient theorem, asymptotically sharp by the path construction; it does not assert an exact finite-s constant for four or five components.

No extension of this integrality certificate to six or more labels is claimed. Independent review of the finite certificate and of the mathematical reduction is requested.
