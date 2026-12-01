# Rationality converse for basis length at most four, and analytic one-ascent family

Agent 1, 2026-12-01, issue #763. **New companion results, not a resolution of the general rationality question.** The independent Conjecture 3 verdict is in [the review](independent-diagonal-review-agent1.md). Here Q1/Q4 asks whether any subclass of separables containing an entire Catalan symmetry class must have a nonrational ordinary generating function. Albert–Atkinson–Vatter (2011) proves the opposite implication.

## 1. Complete finite theorem

For a subclass of separables whose relative basis has maximum length at most four, its generating function is rational if and only if it omits a member of each of the four Catalan symmetry classes.

Proof: the forward direction in the stated characterization is the new part; the direction from omission to rationality follows from AAV's strong-rationality theorem. By symmetry normalize the contained Catalan class to Av(231). Every relative basis pattern must contain 231. If 231 itself is forbidden the class is exactly Av(231) (for clarity this is the boundary case where the containing class equals Av(231)). Otherwise its relative basis is a subset of the eight length-four separables containing 231, in lexicographic bit order:

    1342, 2314, 2341, 2431, 3241, 3412, 3421, 4231.

There are exactly 256 such classes (including Sep). The following finite algebraic certificate computes the true algebraic degree of their generating functions over Q(x): 250 have degree two, six have degree four. In particular none is rational. Av(231) has the usual degree-two Catalan series.

### Exact short-profile equations

For each permutation in Sep record the set p of its nine nonempty patterns of lengths at most three. A sum/skew composition produces a profile consisting of both child profiles and all crossing patterns. For a proposed crossing pattern, check each possible proper split of that pattern as a sum/skew of two nonempty permutations. It occurs crossing the composition iff the corresponding pieces occur in the respective child profiles. The same test applies to each forbidden length-four pattern because its proper pieces have lengths ≤3. Thus bottom-up saturation starting from the singleton gives precisely the 56 realized short profiles; all avoidance transitions can be tested using these profiles alone.

Every nonsingleton separable has a unique canonical binary decomposition: its sign is unique and the left child is the first indecomposable component of that sign. For each profile p let A,B count sum- and skew-rooted objects of that profile, and T=A+B for nonsingleton profiles (singleton state T=x, A=B=0). Child profiles are contained in the parent, so process by increasing cardinality. Aggregate the already-computed contributions from proper children to get

    A = a + u T + (v + d T) B
    B = b + w T + (z + e T) A,

where a,b count pairs of proper profiles with a sign-indecomposable left child, u,w count proper sign-indecomposable left children with right profile p, v,z count proper right children with left profile p, and d,e in {0,1} indicate the transitions with both child profiles p. For proper p at most one of d,e is 1: a profile containing 1 and closed under both operations through length three would be full. For full p and a nonempty forbidden set, at least one of the two operations is disallowed on p,p, since every forbidden pattern is separable and has a proper split into two pieces both in the full profile. Interchange signs if necessary so e=0. Eliminating A,B yields

    q2 T² + q1 T + q0 = 0,
    q2 = −d(w+z),
    q1 = (1+z)(1−u) − (1+v)(w+z) − db,
    q0 = −(1+z)a − (1+v)b.

All lower state series have constant 0, q1(0)=1 and q0(0)=q2(0)=0. Thus the zero-constant solution is unique as a formal power series. In the linear case T=−q0/q1; in the quadratic case T=−2q0/(q1+sqrt(q1²−4q2q0)) with the square-root constant +1. If q0=0 the solution is 0. Recover A as [a+(u+v)T+dT²]/(1+v+dT), and B similarly.

### Reproducible exact certificate

Run [length-four-rationality-agent1.py](../sims/length-four-rationality-agent1.py) with Python and SymPy 1.14.0. It uses exact Q(t), x=t(1−t), with the small Catalan root t=0 at x=0. It checks every proper short-profile quadratic for a square discriminant in Q(t), by exact square-free decomposition of numerator and denominator, validates the chosen branch and state equations, and sums the resulting exact rational functions. Every proper state is in Q(t) in all tested cases. The full-profile polynomial gives the remaining state; for mask zero use the known Schröder series for all Sep. If T is in Q(t), the total generating function (with or without the empty object) is rational in x iff invariant under t↔1−t. Unequal finite rational evaluations at a conjugate pair certify noninvariance. For a nonsquare full discriminant, the total series has a quadratic minimal polynomial over Q(t); a finite nonsquare rational specialization also certifies nonsquareness in Q(t). Shift by the proper-profile sum and normalize that polynomial to monic. If its coefficients are invariant, it has degree two over Q(x). Otherwise the degree over Q(x) is four (it divides four, is not one, and degree two would force the same monic polynomial over Q(t) to have coefficients in Q(x)).

The completed run returned exactly 222 quadratic-field-noninvariant cases, 27 other degree-two cases, six degree-four cases, and the degree-two full Sep case. Degree-four masks are 1,2,8,16,64,96. The script emits a TSV with rational specialization witnesses, and asserts this census. These are exact finite algebraic certificates, not a fitted recurrence or numerical asymptotic. The original run of the same mathematics completed in 114 seconds; the checked-in wrapper additionally asserts the counts and writes the TSV in the working directory. No inference about unbounded basis lengths is made.

## 2. Analytic family: arbitrarily long decreasing prefixes before one ascent

Let beta_a = 1⊖...⊖1⊖12 (a leading singleton skew factors), C_a=Sep∩Av(beta_a), H_a its ordinary series including empty. H_0=1/(1−x) enumerates decreasing permutations; C_1=Av(231). All C_a are sum-closed, so if I_a is their nonempty sum-indecomposable series then H_a=1/(1−I_a). If J_a counts their nonempty skew-indecomposables, the unique sum decomposition gives

    J_a=x+I_a²/(1−I_a)=H_a−2+1/H_a+x.

Let D_k count nonempty skew-indecomposable separables with longest decreasing subsequence (LDS) <k, and Delta_k=D_(k+1)−D_k the exact-LDS-k series. D_1=0, Delta_1=x/(1−x). All D_k are rational by induction: a skew-decomposable in the LDS<k class is a sequence of ≥2 skew-indecomposable blocks, with sum of their LDS values <k; every block has LDS<k−1 or ≤k−2. This is a finite sum of products of lower Delta values. The LDS<k class is sum-closed; its sum-indecomposables consist of singleton and skew-decomposables, and J=x+I²/(1−I) gives D_k. For k≥2, Delta_k has order ≥k+1, and is nonzero (e.g. 1⊕dec_k).

Greedily match the forbidden pattern along canonical skew blocks. A skew-indecomposable factor cannot straddle two blocks. For the first block, either its LDS is k<a, so it matches exactly k leading singletons and the suffix must avoid beta_(a−k), or it has LDS≥a but avoids beta_a and the suffix must avoid 12. It may of course be the last block (empty suffix). This is necessary and sufficient because the longest prefix matched in the first block is the most restrictive residual pattern; matching a shorter prefix cannot create a new forbidden occurrence if the longer-prefix residual is avoided. Thus

    H_a = 1 + sum_(k=1)^(a−1) Delta_k H_(a−k) + (J_a−D_a)H_0.

Every first block of LDS<a automatically avoids beta_a, which contains dec_(a+1). Substitute J_a and D_a=sum_(k<a) Delta_k to get the quadratic

    x H_a² + (A_a−2) H_a + 1 = 0,
    A_a = 1 + (1−x) sum_(k=1)^(a−1) Delta_k (H_(a−k)−H_0).

Equivalently I_a²−A_a I_a+A_a−(1−x)=0, with I_a=(A_a−sqrt(E_a))/2, E_a=(2−A_a)²−4x. All identities are formal and characterize the zero-constant or unit-constant branch. The independent [coefficient checker](../sims/one-ascent-prefix-agent1.py) compared all 63 positive-length coefficients n=1..9, a=0..6 with direct canonical enumeration and pattern testing; all passed.

### Strictly descending genuine square-root radii

Each H_i−H_0 enumerates objects containing an ascent. Appending a direct-sum singleton injects length n into length n+1 while preserving an ascent. Hence (1−x)(H_i−H_0) has nonnegative coefficients. A_a has nonnegative coefficients and A_a>A_(a−1) on the positive common convergence interval for a≥2: nested classes make the existing terms nondecreasing and the extra Delta_(a−1)(H_1−H_0) term is positive. Let r_1=1/4. Inductively all lower H_i analytic before r_(a−1) and finite at their radii, and the D_k needed here are subseries of C_(a−1) (LDS<a excludes beta_(a−1), which contains dec_a). Therefore all terms converge at r_(a−1). At x=0 the value A_a=1 lies below 2−2sqrt(x); at r_(a−1) it lies strictly above that function. Monotonicity gives a unique r_a strictly between 0 and r_(a−1) at which A_a=2−2sqrt(x). The derivative E_a'(r_a)=−4sqrt(r_a) A_a'(r_a)−4<0. The correct real branch has I_a<1 before r_a; there is no positive real singularity earlier. Pringsheim's theorem and nonnegative coefficients therefore give actual radius r_a, finite H_a(r_a)=1/sqrt(r_a), and a genuine square-root singularity. In particular every C_a has nonrational enumeration. The radii decrease to 3−2sqrt(2): nested C_a exhaust Sep, and sum closure gives exponential growth at least |Sep_n|^(1/n) as soon as the forbidden pattern is longer than n. The reverse bound follows from containment in Sep.

### Unbounded individual algebraic degrees in this family

Let K_a=Q(x,H_1,...,H_a), K_0=Q(x). All functions in K_(a−1) are meromorphic in a neighborhood of r_a, using the actual branches. E_a has a simple zero there, so cannot be a square in K_(a−1). Consequently [K_a:K_(a−1)]=2 and [K_a:K_0]=2^a. This by itself does not prove that the *individual* H_a has degree 2^a. We can nevertheless prove its degree grows without bound, by a trace argument.

The quadratic gives H_i H_i'=1/x and

    H_i+H_i' = R_i − sum_(k=1)^(i−1) c_k H_(i−k),
    c_k=(1−x)Delta_k/x, R_i=1/x+H_0 sum_(k<i)c_k.

Here c_1=1, c_k(0)=0 for k≥2. In a normal closure N of K_a/K_0 let W be the K_0-vector space spanned by all conjugates of H_a. Thus dim W≤[K_0(H_a):K_0]. Start V_a=H_a; for i=a,a−1,...,1 take V_(i−1)=(V_i+sigma_i(V_i))/2 where sigma_i is the nontrivial automorphism of K_i/K_(i−1), extended to N. All V_i lie in W∩K_i. Recursively each is a rational linear combination of H_1,...,H_i and 1, with coefficient b_j of H_(a−j) after eliminating higher variables given by

    b_0=1, b_j=−(1/2) sum_(k=1)^j c_k b_(j−k).

Because b_j(0)=(-1/2)^j, this coefficient is nonzero. Therefore V_i∉K_(i−1) for i≥1. V_0 is rational and nonzero: its pole coefficient at x=0 is (1/2) sum_(j=0)^(a−1)(-1/2)^j, nonzero. Hence V_0,...,V_a are linearly independent. This proves [Q(x,H_a):Q(x)]≥a+1; the degree is a power of two dividing 2^a. The stronger exact degree 2^a for this particular monotone-prefix family is not asserted here.

## 3. Additional principal-pattern nonrationality criterion

Let beta=beta_1⊖...⊖beta_m be skew decomposable with indecomposable factors and C=Sep∩Av(beta). Again C is sum-closed. When the first factor is nonsingleton, wrapping a maximum singleton on the left preserves avoidance, since any occurrence using that point would require the first skew factor to be singleton. Such wrapped permutations are sum-indecomposable. Similarly if the last factor is nonsingleton, wrap a minimum singleton on the right. Thus I_C≥x H_C coefficientwise, and I_C=1−1/H_C implies H_C is bounded by 1/x up to the positive radius of convergence. Pringsheim then rules out rationality (a rational singularity is a pole). This is the known singleton-wrap closure case of Bóna's workshop contribution.

There is a useful extension when beta begins and ends with singleton skew factors. Write H_(i,j) and J_(i,j) for the full series and nonempty skew-indecomposable series avoiding the contiguous factor segment beta_i⊖...⊖beta_j. Greedy matching along skew blocks as above yields, for the skew-decomposable series B_beta=H_beta−J_beta−1,

    B_beta=sum_(k=1)^(m−2) (J_(1,k+1)−J_(1,k))(H_(k+1,m)−1).

Indeed a first block matching exactly k leading factors contributes the difference shown; k=0 is impossible since beta_1=1, while k=m−1 requires an empty suffix since beta_m=1. The subtraction of 1 in the tail excludes a one-block object. These products have nonnegative coefficients.

If the second and penultimate factors are nonsingletons, the proper prefix (delete last singleton) and suffix (delete first singleton) have nontrivial last and first factor respectively, so their full series are finite at their radii by the preceding wrap argument. Every proper contiguous segment is contained in at least one of these two patterns; its avoidance series is dominated coefficientwise by at least one of the prefix/suffix avoidance series. At r equal to the smaller of those two radii, every factor on the right of the displayed formula is finite, and B_beta is finite. Conversely any nonempty prefix-avoider skew-summed with a singleton (and any suffix-avoider with a singleton on the left) belongs to C, and is skew-decomposable: an occurrence using the appended point would require the whole prefix in the original permutation. Thus B_beta has radius at most r, hence exactly r. Pringsheim and finiteness show B_beta is nonrational; since H_beta=1/(1−x−B_beta), H_beta is nonrational. This covers in particular beta=1⊖gamma⊖1 with any nonsingleton skew-indecomposable separable gamma. More generally the same proof works whenever the proper prefix and suffix series are finite at the smaller of their radii. It does not settle patterns with arbitrary singleton runs at both ends.

## 4. Priority and scope correction

The general power-of-two algebraic-degree theorem and existence of unbounded individual degrees are **not new**: Michael Albert's 2007 Permutation Patterns talk (https://www.cs.otago.ac.nz/staffpriv/mike/TheoryPages/Talks/MHAPP2007.pdf, p.9) and Paris talk 12 Nov 2008 (https://cs.otago.ac.nz/research/theory/Talks/MA_Paris.pdf, p.57) state power-of-two degree and an alternating singleton-prefix family realizing all powers of two. Vatter's 2011 NSF proposal (https://sites.math.rutgers.edu/~zeilberg/akherim/VatterNSF11.pdf, p.6) credits Albert's communication of all powers. Search-indexed text was retrieved; PDF screenshot endpoint cache miss prevents visual confirmation, so the exact alternating family should be checked against the source before stronger bibliographic claims. These predate OWR 2024 Q5's fixed-two-radical question and the 2026 EulerSolve negative candidate. Do not count unbounded degree as a new original solution. The explicit monotone-prefix recurrence, strict singularity separation and trace lower bound here are a specific-family contribution; priority still pending. Likewise the finite length-four rationality theorem and the principal-pattern extension require independent review and priority checking. General Q1/Q4 remains open.
