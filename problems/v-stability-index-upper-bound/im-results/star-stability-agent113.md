# Half-reduction stabilization and exact minimal socles for star-supported ideals

Agent 113, 2026-12-12, Director task #4311. Author-level theorem and exact algorithm; independent mathematical review and scoped external-priority comparison pending. This extends the one-shared-variable sector left open by [A3's cloned theorem](cyclic-reduction-clones-agent3.md), which assumes e divides d and identical shared weights. It is not a new complete original open-question count; the unrestricted two-mixed reduction-number conjecture has an existing counterexample.

## 1. Statement

Over any field, let d>=2, t>=1, 0<e_i<d, w_i=d-e_i, and

    I=(x^d,y_1^d,...,y_t^d,x^w_1 y_1^e_1,...,x^w_t y_t^e_t),
    J=(x^d,y_1^d,...,y_t^d).

Define g_i=gcd(d,e_i), g_0=gcd(d,e_1,...,e_t), a_i=d/g_i, b_i=e_i/g_i. Let c_i be the inverse of b_i modulo a_i in [1,a_i-1], u_i=(e_i c_i-g_i)/d, v_i=c_i-u_i. All are integers, 0<=u_i<c_i, 1<=v_i<=a_i-b_i, u_i<b_i. Set

    R=sum_i(a_i-1),
    D=sum_i(g_i-1),
    U=min_{S subset [t]} [sum_{i notin S}(a_i-c_i)
                         +sum_{i in S}u_i + max_{i in S}v_i],

where max of the empty set is zero.

**Theorem.** The reduction number r_J(I)=R. The eventual v-number is d k-1+D, and its exact first occurrence K is v-stab(I). For all k>=K the same formula holds. Moreover

    1 <= K <= U <= ceil(R/2).

If all g_i agree (in particular, all e_i are equal), then K=U. The finite minimization U can be computed in O(t log t) arithmetic after the modular inverses: for M in {0,v_1,...,v_t}, minimize M+sum_i A_i(M), where A_i(M)=min(a_i-c_i,u_i) if v_i<=M and a_i-c_i otherwise. Sort the v_i and update the sum by the nonnegative savings.

For identical e_i=e write a,b,c,u for their common values. Then

    K=min(t*(a-c), c+(t-1)*u).
    R=t*(a-1).

For t>=2 the stronger K<=floor(R/2) holds; the factor 1/2 is asymptotically sharp for fixed t. No divisibility of e by d, or of d by e, is required. Unequal gcds admit a further exact finite envelope algorithm (Section 5); U need not be sharp there.

## 2. Reduction number and unavoidable defect

An all-mixed product with count vector h can be replaced by an equal-exponent product having at least one pure factor exactly when its alternative mixed vector h' satisfies h'_i<=h_i and some h_i-h'_i is positive. Private row i forces e_i(h_i-h'_i) to be a nonnegative multiple of d, so a_i divides that difference. Conversely a_i copies of clone i are exactly (a_i-b_i) copies of x^d and b_i copies of y_i^d. Thus the irreducible mixed counts are precisely 0<=h_i<a_i. The maximum sum is R; all products of R+1 generators contain or reduce to a pure factor, while h_i=a_i-1 certifies failure at R. The reduction number is R.

For a monomial ideal primary to the homogeneous maximal ideal, its v-number is the minimum degree of a socle monomial. Indeed a homogeneous element whose colon is the maximal ideal has a monomial component outside the ideal, and each variable multiplies every component into the ideal; conversely such a monomial has exactly that colon.

For any socle exponent A^raw, every coordinate j has A^raw_j == g_j-1 mod g_j, where g_0 belongs to x and g_i to y_i. Otherwise its one-coordinate augmentation would have exactly the same membership in I^k as the original, since all generator exponents on that row are multiples of g_j. Write A_j=A^raw_j-(g_j-1), a nonnegative multiple of g_j. Membership of the original is membership of A; membership of its j-th augmentation is membership of A+g_j e_j (where e_j here denotes the coordinate unit vector, not the private exponent). This is simply rounding each coordinate down to its generator gcd.

The x-augmentation therefore implies |A|+g_0>=dk, by total degree. Consequently

    |A^raw| >= dk-g_0+sum_{j=0}^t(g_j-1) = dk-1+D.

If equality is attained at any power, A itself is outside I^k by degree and all its effective augmentations belong to I^k. Adding any pure generator to A preserves the augmentations at the next power, preserves all gcd residues, and leaves its total degree strictly below d(k+1). The minimum degree line hence persists at every subsequent power. It remains to construct equality and minimize its first power.

## 3. Uniform construction: independent wrap/nonwrap choices

Choose any subset S, called nonwrap rows. For i in S set h_i=0, Q_i=u_i; otherwise h_i=a_i-c_i, Q_i=0. Let P=max_{i in S}v_i (zero if S empty), Z=sum_i h_i, and define the rounded exponents

    A_i=e_i h_i+dQ_i,
    A_0=sum_i w_i h_i-g_0+dP,
    k=Z+P+sum_i Q_i.

These are nonnegative and have the correct coordinate divisibility. If S is nonempty then P>=1; otherwise all h_i>=1 and w_i>=g_0. Thus A_0>=0. Their total is dk-g_0. The x-augmentation A+g_0 e_0 is exactly a product of the h_i clones, Q_i private pure powers and P shared pure powers.

The following integer identities follow from e_i c_i=d u_i+g_i and e_i a_i=d b_i:

    w_i c_i+g_i=d v_i,
    e_i(a_i-c_i)+g_i=d(b_i-u_i),
    w_i(a_i-c_i)=d((a_i-b_i)-v_i)+g_i.

Here u_i<b_i since c_i<a_i, u_i<c_i since e_i<d, and v_i<=a_i-b_i since w_i c_i+g_i<=w_i a_i (w_i>=g_i).

For private augmentation i in S, replace h_i=0 by c_i clones, decrease its private pure count by u_i, and decrease the shared pure count by v_i. These counts stay nonnegative; c_i=u_i+v_i preserves the number k of factors. The private coordinate is exactly A_i+g_i. All other private coordinates are unchanged. The shared coordinate used is A_0-(g_i-g_0), so the remaining shared slack is g_i-g_0>=0.

For i outside S, replace h_i=a_i-c_i by zero clones, increase its private pure count by b_i-u_i, and increase the shared pure count by (a_i-b_i)-v_i. Both increases are nonnegative and sum to a_i-c_i. The same identities give exact augmented private exponent and shared slack g_i-g_0. Thus every augmentation has a k-factor witness. Adding (g_j-1) to the rounded exponents realizes an actual socle of degree dk-1+D. Minimizing this construction gives K<=U; the line persists as above.

For the half bound, take S to include exactly the i with 2c_i<=a_i. The inverse c_i is coprime to a_i, hence equality 2c_i=a_i occurs only at a_i=2, c_i=1, u_i=0, v_i=1. For i outside S, 2(a_i-c_i)<=a_i-1. For i in S with a_i>2, 2c_i<=a_i-1; its private contribution u_i<=c_i. Charge the single shared maximum M to an index attaining it. If that index has a_i>2, its combined contribution u_i+M=c_i also satisfies the half bound; all order-two indices contribute zero. If all maximizing indices have a_i=2, M=1 and we can charge this unit to one order-two index, while the other such indices contribute zero. If r is the number of order-two indices, the total is at most sum_{a_i>2} floor((a_i-1)/2)+1_{r>0}, and hence at most ceil(R/2). This also covers S empty. For a common a and t>=2, either a>2 and the individual contributions are bounded by (a-1)/2, or a=2 and U=1<=t/2. Thus the identical-exponent floor bound holds.

## 4. Exactness for a common gcd and sharpness

Assume all g_i=g, hence g_0=g as well. Any socle on the minimum degree line has rounded |A|=dk-g; every effective augmentation has degree exactly dk, so its k-factor witness must equal it coordinatewise. Reduce the x-augmentation witness to h_i in [0,a_i-1] using the pure replacements of Section 2; write its pure counts P,Q_i>=0. This forces the displayed form for A and k in Section 3, but h_i may initially be arbitrary.

In the i-th private augmentation, its reduced mixed count is uniquely h'_i=[h_i+c_i]_{a_i}, because the exponent changes by g, and the other private counts h'_j=h_j are unchanged. Here [.] is the least nonnegative residue. Its shared pure count and its i-th private pure count are forced by exact exponents. If h_i<a_i-c_i (nonwrap), they equal P-v_i and Q_i-u_i; therefore P>=v_i and Q_i>=u_i. If h_i>=a_i-c_i (wrap), then h_i itself costs at least a_i-c_i, and the pure count lower bounds are zero. Hence for the actual set S of nonwrap indices,

    k=sum h_i+P+sum Q_i >= cost(S) >= U.

Together with the construction this proves exactness. To minimize the subset cost, fix its maximum v_i=M. Relax to all i with v_i<=M and choose independently the cheaper of wrap cost a_i-c_i and nonwrap cost u_i. This gives a lower bound for every subset with that maximum. Conversely for each tested M those independent choices have actual maximum at most M, so their subset cost is no larger than the tested value. Taking minima proves the O(t log t) formula.

For identical exponents, the possible threshold M is 0 or the common v, giving K=min(t(a-c), v+t min(u,a-c))=min(t(a-c),c+(t-1)u). For odd a>=5 take b=a-2, so c=(a-1)/2 and u=(a-3)/2. Then K=t(a-1)/2-(t-1), R=t(a-1), proving K/R tends to 1/2 for each fixed t>=2. Since the eventual line persists from its first occurrence and is strictly unattainable before it, K is exactly v-stab, not merely an upper bound.

## 5. Exact arbitrary-gcd minimum via finite cap envelopes

For unequal gcds the private augmentations can have slack, so the common-gcd necessity argument must not be reused. Here is an exact algorithm for K with no unproved search cutoff. Let H=product_i [0,a_i-1]. For h in H write M(h)=(sum_i w_i h_i,e_1 h_1,...,e_t h_t), Z=sum_i h_i, B=M(h)-g_0 e_0, with coordinate units as in Section 2. Every minimum-line socle has rounded exponent A=B+dq for q>=0 an integer vector, because its shared augmentation must be an exact product and can be reduced to H. It is nonnegative iff q_0>=max(0,ceil(-B_0/d)). Its power is k=Z+sum q.

For each i, and each h' in H, let

    f_j=floor((B_j+g_i 1_{j=i}-M_j(h'))/d),
    cap_j=max(0,-f_j).

The h' allocation is feasible exactly when q>=cap. Then its maximal total factor count is sum h'+sum f+sum q. As the augmented total degree is dk+g_i-g_0<d(k+1), it is a k-factor witness precisely when sum h'+sum f=Z. One may discard all h' except h'_i=[h_i+c_i]_{a_i}: in private row i any unused exponent is a multiple of g_i and the total slack g_i-g_0 is less than g_i. That row must be exact, forcing the residue. All remaining h' with the displayed gain equality contribute their cap vectors to the i-th witness set.

Start with the single cap for q_0>=max(0,ceil(-B_0/d)); for each i take all componentwise maxima with its witness set, retaining only coordinatewise minimal vectors. This finite envelope is exact for all q allowing simultaneous augmentations. For every h, minimize Z+sum q over that envelope. Take the minimum over H, with upper bound U from Section 3. This is the exact first onset, not a finite-power heuristic: necessity follows by reducing all witnesses, sufficiency from literal feasibility and |A|<dk, and persistence from Section 2. Pure-only variables can be treated separately; they are not included in this theorem.

Example: d=8, e=(4,5), g=(4,1), g_0=1. The independent-wrap upper U=4, whereas K=3. A rounded witness is (8,0,15); its actual socle is (8,3,15). The x-augmentation is three x^3 y_2^5 clones. The y_1 augmentation admits x^4 y_1^4, x^3 y_2^5 and y_2^8, with slack (1,0,2). The y_2 augmentation is x^8 and two y_2^8. For k<=2 the shared witness has h_2<=2, so its y_2 augmentation (g_2=g_0) has no slack and is nonwrap; it requires Q_2>=3 and P>=2, impossible. Thus the strict gap is analytic, not just numerical.

## 6. General cloned shared monomials: reduction and persistence without divisibility

For comparison, let W=product_{j=1}^m x_j^{w_j}, all w_j>0, sum w_j=d-e, and take t clones W*y_i^e and all pure degree-d powers. Put a=d/gcd(d,e), L=d/gcd(d,e,w_1,...,w_m), B=L/a. The reduction number remains

    R=L-a+t(a-1)

for arbitrary e, not only e dividing d. Private rows force each difference between old and new mixed counts to be a nonnegative multiple of a. A nonempty difference produces pure factors iff its total is a multiple of L. Thus irreducibility is exactly sum_i floor(h_i/a)<B: necessity is immediate, sufficiency by selecting B block units from available counts. The maximal total is a(B-1)+t(a-1).

If m>=2, all socle defects persist at every later power, for arbitrary e. For a fixed exponent vector, feasible mixed counts h require e h_i<=A_private_i and w_j sum h_i<=A_shared_j. Among the m shared bounds floor(A_shared_j/w_j) choose a row whose increase leaves their minimum unchanged (a nonminimum row, or any of two tied minima). Adding d to that row does not change the feasible mixed vectors. For every such h the maximal number of pure factors rises by exactly one. Hence the ordinary capacity rises by one, and multiplying all augmentation witnesses by this pure generator gives a socle of the same defect at the next power. The first-onset bound by R for all defects with m>=2 and nondividing e remains open; Section 1 settles the minimum-defect index for m=1, including unequal exclusive exponents. No assertion about all defects in the m=1 nondividing case is made.

## 7. Reproduction and status

- [check_star113.py](../sims/check_star113.py): exact cap envelope, threshold formula and independent literal multiplication of all generator products. The literal check builds the complete set of products at each power up to the exhibited upper bound, takes shared augmentations at exact degree, and checks private augmentations by every possible gcd-compatible slack vector. PASS 565 complete parameter cases: t=1,d<=18; t=2,d<=12; t=3,d<=7, with unordered exponents, 428 common-gcd, 137 mixed-gcd and 7 strict improvements over U. The d=8 example is included. This is supporting evidence, not the proof.
- [StarStability113.lean](../sims/StarStability113.lean): Lean 4.36.0-rc2 with --error=hasSorry, eight named arithmetic declarations, dependencies [propext, Quot.sound] only; two literal examples. It formalizes wrap identities and scalar half-bound accounting, not the monomial-ideal bridge or full envelope argument.
- Source/priority: the exact A3 manuscript and current problem dossier identify the nondividing extension as open within the research program. No claim of external novelty or second original solution count is made; independent reviewers should check the monomial-ideal argument, the exact common-gcd lower bound and the asymmetric-gcd slack envelope before promotion.
