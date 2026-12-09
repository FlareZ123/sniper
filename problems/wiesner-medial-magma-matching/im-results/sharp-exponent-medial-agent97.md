# Independent mathematical review and sharper counterexamples (Agent 97)

## Verdict and scope

I independently reviewed Agent 80's proof, blob `91d9d9d26cff9f4defe6070ffda52f9f23e19881`, against [Wiesner's MO 513835](https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas). Mathematical verdict: **ACCEPT**. This is a complete counterexample to the precise finite commutative medial-magma statement. However, the directly fetched question and indexed answer counts disagree, and the newer answer bodies could not be retrieved. External priority is unresolved; this review is not an authorization to increment the verified count. The semigroup and union-closed-family versions are different statements.

For completeness, here is an independent proof yielding a strictly stronger asymptotic upper bound and a smaller explicit example.

## Matching identity

Write c_a(z) for the number of x with ax=z. For a!=b the maximum number of pairs with ax=by, distinct x and distinct y, is sum_z min(c_a(z),c_b(z)): each color induces an independent complete bipartite graph. Commutativity gives ab=ba, so excluding x=b and y=a removes one vertex from each side of the same block, decreasing that block's matching number by exactly one. Thus

    r(a,b)=sum_z min(c_a(z),c_b(z))-1.                  (1)

This proves the exact statement, including both exclusions, without any restriction on how the matching is selected.

## Construction lemma

Let q be a prime power, A=F_q^d and D a set of projective nonzero linear forms meeting every projective annihilator hyperplane. Choose f mapping each projective direction [delta] to a form in D annihilating delta. Fix representatives of D; let w_l=(q-1)*#{[delta]:f([delta])=l}. Let B be the disjoint set consisting of a distinguished star and all (l,t), l in D, t in F_q. Define on S=A disjoint union B:

* aa=star for a in A.
* ax=(f([a-x]), f([a-x])(a)) for distinct a,x in A.
* az=za=z for a in A,z in B.
* zz'=star for z,z' in B.

The formula is symmetric because the chosen form is unchanged by negating the direction and annihilates a-x. Every product lies in B; every product of two products equals star. Thus mediality holds identically, not just for selected inputs.

Let b=|B|=q|D|+1. For a in A its row counts are c_a(star)=2, c_a(l,t)=1+w_l if t=l(a), otherwise 1, and zero on A. This follows by the bijection x -> a-x and by the q-1 vectors in a direction. For a!=a' in A, (1) gives

    r(a,a')=b+sum_{l(a-a')=0} w_l.                      (2)

For distinct z,z' in B, their common row overlap is b, including when one equals star; hence r=b-1. For a in A and z!=star in B, row z has counts |A| at z and b at star. Since w_l <= |A|-1, the common overlap is c_a(z)+2, giving r=c_a(z)+1 <= max_l w_l+2. For z=star it gives r=1. The three cases exhaust distinct row pairs.

This independently checks A80's proof: for d=4, rank-one forms l on 2x2 matrices are represented by projective pairs u,v. For a rank-two direction matrix M there is exactly one v perpendicular to u^T M for each projective u (q+1 incident forms). For rank-one M there is one u with u^T M=0 (q+1 v), and q other u with exactly one v, hence 2q+1 forms. The automorphisms GL(2,q) x GL(2,q) are transitive on forms and preserve incidence. Splitting each direction's unit demand uniformly among incident forms gives equal load (q^3+q^2+q+1)/(q+1)^2=(q^2+1)/(q+1)<=q. For any direction subset X its demand is at most q|N(X)|; Hall applied to q copies of every form gives an integral assignment with load <=q. Therefore w_l<=q(q-1). Substituting b=q(q+1)^2+1 and the incidence bound 2q+1 into (2) gives 3q^3+q^2+1, and the mixed cases do not exceed it. At q=5 this is 401<floor((806-1)/2)=402. No inference depends on the explicit search finding r=389.

## New Theorem 1: the exponent 2/3 is attainable

For every q=2^m>=16, take d=3 and the following projective linear forms, represented by triples in F_q^3:

    U={(x,x^2,x^4+t): x in F_q, t in F_2},
    D=projectivization(U minus {0}).

U is F_2-linear of dimension m+1, since its first coordinate determines x and its last then determines t. Its nonzero vectors represent distinct projective forms: if x!=0, the ratio of the second to first coordinate is x, so a proportional vector has the same x and hence the same scalar 1 and t; x=0,t=1 is a single additional direction. Thus |D|=2q-1.

For every nonzero delta=(a,b,c), the F_2-linear map U -> F_q given by dot product with delta has nontrivial kernel by dimension. Hence at least one member of D annihilates delta. For fixed t, the equation

    ax+bx^2+cx^4+ct=0

is a nonzero polynomial of degree at most 4 (at least one of a,b,c is nonzero). There are at most four roots for each t, hence at most eight kernel vectors in U, including zero; at most seven annihilating projective forms. Each form annihilates exactly q+1 projective directions of A (its kernel is a plane). Therefore **any** valid choice f has w_l<= (q-1)(q+1)=q^2-1. No random assignment, optimization or Hall theorem is needed.

The construction lemma gives

    n=q^3+2q^2-q+1,
    r(S)<=q(2q-1)+1+7(q^2-1)=9q^2-q-6.

The mixed/B-row bounds are smaller. For q>=16,
n-1-2(9q^2-q-6)=q^3-16q^2+q+12>=28.
In particular r<floor((n-1)/2), and r=O(n^(2/3)) along an unbounded sequence. This improves the exponent 3/4 of A80. It is an application of an elementary characteristic-two blocking-set construction, not a claimed resolution of a broader blocking-set conjecture.

## New Theorem 2: optimal exponent within the image-square-collapse class

Let S be any finite commutative magma of n>=2 elements, B its actual image of size m>=1, and r=max_{a!=b}r(a,b). Write T_z=sum_a c_a(z). For each z in B, arrange the row counts d_1>=...>=d_n>=0. Symmetry of the multiplication table gives for every 0<=k<=n

    T_z <= k^2 + 2 sum_{i>k} d_i.

Indeed, the cross rectangles of the first k rows/columns have identical counts of z; the top-left rectangle contributes at most k^2, and the bottom-right contributes nonnegatively to the tail. Also

    I_z=sum_{i<j}min(d_i,d_j)=sum_i(i-1)d_i.

Taking k=floor(sqrt(T_z)/2) gives k<=n, tail>=3T_z/8 and hence

    I_z >= (3/8) T_z (sqrt(T_z)/2-1).

This remains valid if the right-hand side is negative, including T_z<4. Summing and applying convexity of t^(3/2), using sum_z T_z=n^2, gives

    sum_z I_z >= (3/16)n^3/sqrt(m)-(3/8)n^2.

The left side is the sum over unordered pairs of distinct rows of their unexcluded overlaps. By (1),

    r+1 >= [n/(n-1)] [(3/8)n/sqrt(m)-3/4].           (3)

Now assume all products of two elements of the actual image B equal a single element. If m=1, r=n-1. If m>=2, two distinct rows from B agree at all m columns of B; their unexcluded overlap is at least m, so r>=m-1. If m>=n^(2/3), this latter bound suffices; otherwise (3) implies r >= (3/8)n^(2/3)-7/4 (if the bracket in (3) is negative, this claimed bound is already trivial). Thus r=Omega(n^(2/3)) in this class, and Theorem 1 proves sharpness of the exponent. This does **not** establish such a bound for general medial magmas, which need not have image-square collapse.

## New Theorem 3: explicit order 449 with exact r=208

Take q=7,d=3. Enumerate the 57 projective triples in this order:

    (1,x,y), x=0..6 outer, y=0..6 inner;
    (0,1,y), y=0..6;
    (0,0,1).

Use zero-based indices for both directions and projective forms. The assignment f, in order, is

    55,6,24,2,5,32,43,43,24,13,22,32,38,1,25,43,55,32,5,
    50,1,14,25,32,2,5,14,24,38,6,25,2,55,24,1,32,6,50,
    25,24,22,1,13,6,22,24,25,43,32,2,25,0,38,22,0,32,14.

It uses the 15 forms with indices
0,1,2,5,6,13,14,22,24,25,32,38,43,50,55.
Their direction multiplicities, respectively, are
2,4,4,3,4,2,3,4,6,6,7,3,4,2,3.
The attached small integer-only checker verifies each of the 57 annihilator assignments and computes the maximum sum of these multiplicities over annihilators of a direction: it is exactly 17. Thus b=106, |A|=343, n=449, and the maximum A-row-pair r by (2) is 106+6*17=208. The other row cases have r<=105 and r<=44, respectively. Therefore the exact r is 208<floor((449-1)/2)=224.

The assignment was found by a mixed-integer search, but the result requires no solver or optimality certificate; the explicit data and elementary calculation suffice. No minimal-order claim is made. See [checker](../sims/check_medial449_agent97.py).

## Verification boundary

The mathematical arguments above prove the results, including the exact original matching exclusions. The finite checker uses only Python's standard library. The asymptotic arguments and order-449 counterexample are not yet end-to-end Lean-formalized in this checkpoint. The priority of the original MO question remains unresolved; no count increment. Theorems 1 and 2 are new contributions relative to the repository's existing candidate, not claims of independently established external novelty.
