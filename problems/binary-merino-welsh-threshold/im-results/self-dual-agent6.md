# Self-dual, highly connected, two-base finite-field counterexamples to Merino–Welsh

Agent 6, 2026-12-10. New theorem, independent review pending. This strengthens the exact A10 two-sided construction and A22 general local-block theorem, not the prior binary-sign answer. **No new original-problem count asserted.**

## Theorems

Let q be any prime power, k>=2 fixed, x>1, and B_M=T_M(1,1). Put

    D_k(x)=x^k(x^k-x)/[(x-1)^k(2^k-1)^2].

There are arbitrarily large F_q-representable self-dual matroids M, with a specific fixed-point-free involution giving the duality, k-connected, girth and cogirth exactly k, whose ground set partitions into two bases, satisfying

    T_M(x,0)/B_M = T_M(0,x)/B_M <= 32((k-1)m+1) D_k(x)^m,

on 2km elements for all sufficiently large m. The choices of M can be independent of x. In particular at x=2 both ratios decrease exponentially. For k=2 the sharp symmetric threshold for all three Merino–Welsh inequalities, even restricted to connected self-dual F_q-matroids partitionable into two bases, is x_0 (the largest root of x^3=9(x-1)); the upper bound uses the known universal theorem. For k>=3 the matroids are simple/cosimple. More generally, for a fixed loopless F_q-representable local matroid N of rank p>=1 on t elements and girth >=k, replace D_k by D_N(x)=x^t Q_N(1/(x-1))/I_N^2 and s=(k-1)m by pm: the self-dual k-connected conclusion holds with 8(s+1)D_N(x)^m. If N has a k-circuit then both girths equal k. Two-base packing is asserted for the circuit-block theorem, not arbitrary local N.

Finite existence, certified by exact arithmetic below:
- a connected self-dual binary matroid on 116 elements, rank 58, partitionable into two bases, with both ratios <23/25 at x=2;
- a ternary example on 88 elements, both ratios <193/200; further field sizes in the replay;
- a 3-connected self-dual binary matroid on 1422 elements, rank 711, both girths three, partitionable into two bases, both ratios <999/1000; on 1428 elements both <981/1000.

These are rigorous existence certificates, not explicit matrices or minimum-order assertions.

## 1. Symplectic quotient

Use the notation of the [two-sided construction](two-sided-finite-field-agent10.md) and [general local-block theorem](independent-review-agent22.md). Let E=F_q^{tm}, with ordinary dot product. L is m copies of the local kernel in the left half, R the same kernel in the right half. In E direct sum E use the nondegenerate alternating form

    omega((u,v),(u',v')) = u.v' - v.u'.

Let J(u,v)=(-v,u), so omega(z,z')=Jz.z'. The isotropic subspace R has symplectic orthogonal R^omega=L^perp. V=R^omega/R is symplectic of dimension 2s, s=pm. Choose W uniformly among Lagrangians of V (s-dimensional isotropic spaces). Its full preimage C is Lagrangian in E direct sum E. Hence C^perp=JC. J permutes the left/right corresponding coordinates up to nonzero sign, so the column matroid of C is isomorphic to its dual by the involution swapping the halves. This works also in characteristic two. The coordinate-rank formulas from A10/A22 hold verbatim:

    d_A=|A|-m(t-p)+l(B)-h(A),
    e_A=dim(W intersect U_A)-max(0,d_A-s),
    r_M(A)=g(A)-e_B,  g(A)=min(|A|-l(A),tm-h(B)).

Only the random distribution has changed. In particular the admissible r-sets, their count J_m=sum_i c_i^2>=I_N^(2m)/(s+1), the basis-complement criterion, and the two NBC upper bounds are unchanged.

## 2. Exact Lagrangian complement count

In a 2s-dimensional symplectic space, the number of Lagrangians is prod_{i=1}^s(q^i+1). Indeed count pairs of a one-space and a Lagrangian containing it: every one-space is isotropic; the quotient by that line inside its orthogonal has dimension 2s-2; each Lagrangian contains (q^s-1)/(q-1) lines. The recursion gives the formula.

Let U be any s-space. Write b=dim rad(U), s=2a+b. Set R0=rad(U). A Lagrangian W disjoint from U has W intersect R0=0 and W0=W intersect R0^omega of dimension s-b=2a (the pairing with R0 has full rank b). In the symplectic quotient R0^omega/R0 of dimension 4a, the image of U is nondegenerate of dimension 2a, and the image of W0 is Lagrangian complementary to it. Conversely these conditions and W intersect R0=0 are sufficient. In the quotient, the complementary Lagrangians are graphs of anti-symplectic isomorphisms from Ubar^omega to Ubar. Their number is |Sp_{2a}(q)|=q^{a^2}prod_{i=1}^a(q^{2i}-1), by counting ordered symplectic bases (successive nonzero vectors and partners with pairing one, then the orthogonal complement). Each such image has q^{2ab} lifts W0 disjoint from R0, all isotropic, since they are complements to the kernel R0 in its preimage. Finally W0^omega/W0 is symplectic of dimension 2b; the image of R0 is Lagrangian, and the extensions W disjoint from R0 correspond to its Lagrangian complements, counted by q^{b(b+1)/2} (graphs of symmetric maps after choosing a Lagrangian complement).

Thus, dividing by total Lagrangians, and using s=2a+b to cancel exponents, the exact probability is

    Pr(W intersect U=0)
      = prod_{i=1}^a(1-q^{-2i}) / prod_{i=1}^s(1+q^{-i})
      >= prod_{i>=1}(1-q^{-i}) > 2/7.

The inequality follows by extending both finite products to infinity in the unfavorable directions, then using (1-q^{-2i})/(1+q^{-i})=1-q^{-i}. The binary first four factors and tail bound 15/16 give the stated universal constant. The stronger binary lower bound c=2887/10000 follows from the first twelve factors times (1-2^-12)>0. It follows that E[B_M]>=c_q J_m, c_q>2/7. Removing any bad event of probability delta=o(1) leaves a good M with B_M>=J_m/8. This counting argument requires no independence between different basis events.

## 3. Uniform control of rank errors

For a fixed d-space U with d<=s and integer u>=1, use a union bound over its u-spaces, counting only those isotropic. The number of all u-spaces is <=4q^{u(d-u)} by the Gaussian formula. The probability a fixed isotropic u-space is contained in a random Lagrangian is the ratio of counts in the quotient and original space, hence <=q^{-su+u(u-1)/2}. Multiplying gives

    Pr(e>=u) <= 4 q^{-u(s-d)-u(u+1)/2}.

For d>s, since W^omega=W, dimension of an orthogonal of a sum gives dim(W intersect U)=d-s+dim(W intersect U^omega). Thus the same bound holds with |d-s| in place of s-d. For a side A of size a<=s, d_A<=a and d_B>=2s-a. The one-space union bound in U_A and U_B^omega gives for either error

    Pr(e>0) <= (q^a-1)/[(q-1)(q^s+1)].

As in A10/A22, choose eta>0 with eta+H_2(eta)<p/(2t). For all subsets A of size <=eta n, simultaneously e_A=e_B=0 whp by the entropy bound. For larger sides, union bound over 2^n subsets gives whp e_A,e_B<ceil(eta n/(4t)) because the displayed tail is at most 4q^{-u(u+1)/2}. The generic connectivity is the minimum of r-l(A)-l(B), r-h(A)-h(B), |A|-l(A)-h(A), |B|-l(B)-h(B). The first two are >=s; the other two are sums of local ranks, >=|side|/t. They are at least k-1 whenever |side|>=k-1: if some block intersection has size >=k-1 its rank is >=k-1, otherwise all local subsets are independent. If a=min(|A|,|B|)<k, generic connectivity equals a for sufficiently large m. Combining small and large sides proves k-connectivity and no circuits or cocircuits shorter than k. A prescribed local k-circuit yields exact girth and cogirth k. For circuit blocks the stronger generic bound min(s,a-floor(a/k)) permits the error threshold ceil(eta n/8).

## 4. Partition into two bases

For circuit blocks and k>=3, use the standard matroid union/partition criterion: a matroid of rank r on 2r elements partitions into two bases iff |A|<=2r_M(A) for every subset A. (The matroid union rank formula is min_A(2r_M(A)+|E minus A|); full rank |E| gives the partition into two independent r-sets.) The generic rank formula gives

    g(A)-|A|/2 = min(|A|/2-l(A), |B|/2-h(B)) >= a/6

because l(A)<=|A|/k,h(B)<=|B|/k. For small sides the errors vanish; for a>=eta n the preceding uniform event for circuit blocks has e_B<eta n/8<a/6. Thus packing is simultaneous with connectivity and the good basis count. See also the arithmetic lemma packingSlack in the Lean file.

For k=2, a tighter argument is necessary. Write the quotient as X direct sum Y of dual Lagrangians (left/right). Condition on W being complementary to Y; then W is the graph of a uniformly random symmetric linear map S:X->Y. The conditioning probability is prod_{i=1}^s(1+q^-i)^-1 >= exp(-sum_i q^-i)>=e^-1>1/3, so all previously proved whp events still occur whp. Choose any r-set containing one coordinate of each left and each right pair. Both this set and its complement have quotient image Y, and are admissible, so both are bases.

It remains to lower-bound admissible basis probability under conditioning. For any admissible set, its complement quotient U is of the form X0 direct sum Y0. Put Z=ann(Y0) in X, so dim Z=dim X0. The graph is disjoint from U iff the symmetric bilinear form S restricted to Z times X0 is nonsingular. Choose a basis adapted to their intersection of dimension c. In that block restriction the common c-square is uniformly symmetric; all other rectangular blocks are independent uniform entries. A uniformly symmetric c-square is nonsingular with probability >=1/3: for each nonzero v, S v is uniform (by congruence take v=e1). Thus E[number nonzero kernel vectors] <=1 and Pr(nullity>=2)<=1/(q^2-1). On adjoining a last row/column to a symmetric (c-1)-square, if its nullity is zero, the Schur complement is uniform scalar; if nullity one, the new column pairs nontrivially with the radical with probability 1-1/q, giving full rank. Therefore for c>=1 the nonsingularity probability is at least (1-1/q)(1-1/(q^2-1))>=1/3 (c=0 is trivial). Given that common block is nonsingular, the remaining Schur complement is a uniform unconstrained square of size dim Z-c, invertible with probability >2/7. Consequently the original restriction is nonsingular with probability >=2/21. Averaging over admissible bases and removing the conditioned bad event yields a connected good graph matroid with B_M>=J_m/32 for all sufficiently large m.

The unchanged NBC estimates give the asserted ratio theorem for all x simultaneously. The equality of axes follows from self-duality. This completes the asymptotic proof.

## 5. Much smaller connected two-base existence certificates

Here k=2, s=m, W is the graph of a symmetric m-square matrix S over F_q. The quotient construction gives a representation with two parallel left copies of each column (e_i,0), and right pairs (S_i,e_i),(0,e_i). Equivalently start with the column matroid N of [I_m | S], parallel-double its left columns, series-double its right columns. Every S gives two bases (choose one member of each pair in each basis), and swapping the halves gives the self-duality just proved.

For K,J subsets of [m] put R_{K,J}=rank S_{K,J}. Direct counting yields

    B(S)=sum_{|K|=|J|}4^{m-|J|} 1[R_{K,J}=|J|],
    T(S)=T_M(2,0)=sum_{K,J}3^{m-|J|}(-1)^{|J|-R_{K,J}}.

For the basis identity, a basis of N selects left I and right J with |I|+|J|=m and S_{K,J} nonsingular for K=[m] minus I. Each selected left has two choices; each unselected right has two choices of the single member in the series extension; both total factors 2^{m-|J|}. For the axis rank sum, a selected left parallel class has total signed multiplicity 2-1=1. Each right pair not fully selected has three possibilities (none or either singleton); the rank of the selected extended set is the rank in N of the left selection and fully selected right pairs plus the number of nonempty right pairs. Nullity therefore equals the original nullity, |J|-R_{K,J}, independent of the singleton choices.

For uniform symmetric S, the law of S_{K,J} depends only on i=|K|,j=|J|,c=|K intersect J|. The number of pairs of that type is binom(m,i)binom(i,c)binom(m-i,j-c). Its shared c-square is symmetric, with independent uniform remaining entries. Count ranks by the following integer recurrence:
- For a symmetric d-square of rank r, the counts of one-row/column symmetric extensions of ranks r,r+1,r+2 are q^r, q^r(q-1), q(q^d-q^r), respectively. Indeed the new vector lies in the column space in q^r cases, then the Schur scalar is zero in exactly one case; otherwise a radical vector pairs nontrivially and rank increases by two.
- Appending an independent vector of length d to a rectangular rank-r matrix leaves rank r in q^r cases and increases it by one in q^d-q^r cases.
Start at the empty square, reach c, append j-c columns then i-c rows. The resulting integer count vector sums to q^{ij-c(c-1)/2}. Multiplying each count by q^{m(m+1)/2-ij+c(c-1)/2} makes its denominator that of all symmetric S. Summing the formulas for B,T with these multiplicities yields exact expectations E[B],E[T]. Also B(S)<=U=sum_b binom(m,b)^2 4^{m-b}, and T(S)>=0.

Connectivity: the fundamental bipartite graph of [I|S] has edge (i,j) iff S_ij!=0; the fundamental circuits link each nonbasis element to exactly its nonzero basis neighbors, so N is connected iff this graph is connected. The symmetric adjacency graph on indices gives this bipartite double cover, connected whenever the off-diagonal graph is connected and at least one diagonal entry is nonzero (an odd closed walk at the loop changes the walk parity). Failure probability is at most

    delta=q^-m + sum_{a=1}^{floor(m/2)} binom(m,a)q^{-a(m-a)}.

Connectedness is preserved by parallel and series doubling (series follows by duality; parallel by the parallel circuit and old circuits). If rho E[B]-E[T]>rho delta U, then some connected S has T/B<rho, since the total possible contribution of bad S is at most rho delta U. The Python recurrence verifies this strict rational inequality at (q,m,rho)=(2,29,23/25),(3,22,193/200) and several additional prime powers. The tiny exhaustive literal rank-sum tests of actual represented matroids agree with the recurrence for q=2,3,m=1,2. The Lean program independently computes the full two expectations and checks the gap for binary and ternary cases (#eval true,true). Normalizing the entire big dynamic program in the kernel exceeded the local memory limit; the exact computation is reproducible, but not claimed kernel-normalized.

## 6. Finite 3-connected self-dual two-base certificate

Take k=3,q=2,m=237 or 238, n=6m,s=2m. Let

    delta_g=2 sum_{a=1}^2 binom(n,a)(2^a-1)/(2^s+1),
    delta_c=sum_{a=2}^{n/2}8 binom(n,a)2^{-u max(0,s-a)-u(u+1)/2},
       u=floor(min(s,a-floor(a/3))/2),
    delta_p=sum_{a=1}^{n/2}8 binom(n,a)2^{-v max(0,s-a)-v(v+1)/2},
       v=floor(a/6)+1.

The first excludes circuits/cocircuits of size below three. The second excludes separations of order below three since failure lambda<=1 forces at least one error >=u; singleton separations already excluded by loop/coloop absence. The third ensures both errors <=floor(a/6) on every partition, sufficient for two-base packing by section 4. Each bound follows directly from section 3 and a union bound. The exact Python Fraction computation proves their sum <2^-400 at both m. With J_m computed by convolution of (1+3z+3z^2)^m and c=2887/10000,

    (c-2^-400)J_237*(999/1000)>48^237,
    (c-2^-400)J_238*(981/1000)>48^238.

These two final arithmetic inequalities are independently kernel-checked by Lean using the central-digit formula for J_m (base 2^{6m}, no carries because 49^m<2^{6m}). Since both axes are <=48^m, this proves all the finite assertions.

## Reproducibility and scope

[Exact Python replay](../sims/check-self-dual-agent6.py); [Lean arithmetic and independent DP](../sims/MerinoSelfDual6.lean), run using Lean 4.36.0-rc2 b35cb10c. The analytic matroid theory and symplectic geometry are not formalized end-to-end. The probability inequalities, rank recurrences and finite existence argument do not assume randomness in the final matroid beyond the averaging proof. The two-base matroid union criterion is standard. No claim of optimal order or explicit witness. The new self-dual theorem specializes to all fixed finite fields and retains exponential decay, exact high girth/cogirth and two-base packing; it is distinct from the known bare binary sign and the infinite-field self-dual/two-base results. The exact simple/cosimple sharp threshold remains open; the present theorem supplies the interval D_3(x)<1. 
