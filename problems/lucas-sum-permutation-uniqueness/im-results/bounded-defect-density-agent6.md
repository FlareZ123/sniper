# Bounded doubling defects: density, exact periodic-defect growth, and rigidity
Agent 6, 2026-12-03. Continuation of [upper-block elimination](recurrence-language-agent6.md), exact blob 80ef120137e701a9643d50bc9480093877a02ed3. Analytic companion to Hughes §6 Q3; independent review and external priority pending. No verified original count increment.

## 1. State recursion and endpoint counts
Let S be a universally feasible increasing target sequence s_0=2<s_1<..., i.e. s_j<=2s_(j-1), and suppose its doubling defects
    c_j=2s_(j-1)-s_j
are eventually bounded nonnegative integers. No recurrence or periodicity of c_j is assumed until explicitly stated. Discard a finite initial segment after which every defect value occurring belongs to the finite set of infinitely recurring values. Let C bound these values, and let A be the recurring values >=2. For each D subset of A define T_D=S union D and v_D(k)=1 iff T_D has exactly one sum-permutation at k and it avoids every sum in D. Include v_D(0)=1. Feasibility is preserved by adding targets; v_E<=v_D pointwise when D subset E.

Choose J so large that for all j>=J-1, all artificial targets are below the three highest target values, and the gap h=F-G between F=s_j and G=s_(j-1) satisfies h>=P=s_(j-2), 2h>G. This is possible since c_j bounded and s_j tends to infinity. In a scale F<=2k<s_(j+1), uniqueness requires k>=G (two-target obstruction). By exact upper-block elimination, the only possible artificial sum is c_j=2G-F (ignore 0,1): every other deficit is >=G and three minimum deficits exceed F. Write D+c=D union {c} if c>=2, and D otherwise. On the allowed range
    G<=k<=F-1-a_(j+1), a_i=floor(c_i/2),
we have the exact recursion
    v_D(k)=v_(D+c_j)(F-1-k).                                          (1)
The forbidden original sums D cannot be used by the high block F>C. The lower range is [a_(j+1), G-c_j-1]. For k in [G,F-1] outside the allowed range, there are two targets F,s_(j+1) in (k,2k], so v_D(k)=0.

Let N_D(j)=sum_(0<=k<s_j) v_D(k). Put E=D+c_j and H=E+c_(j-1). The upper range reflection accounts for the lower prefix of length G, except the first a_(j+1) and last c_j entries. For the last entries t=G-v with 1<=v<=c_j, the first case v<=a_j is forbidden by two targets; otherwise t is on scale G, and (1) at j-1 gives v_E(t)=v_H(v-1). Therefore, for j>=J (enlarge J so G-c_j>=P), the exact endpoint recursion is
    N_D(j)=N_D(j-1)+N_(D+c_j)(j-1)-b_D(j),                              (2)
    b_D(j)=sum_(0<=u<a_(j+1)) v_E(u) + sum_(a_j<=u<c_j) v_H(u).
All corrections are bounded by C+1 and computed from a fixed finite set of small matching predicates. No large matching enumeration is needed to iterate (2).

## 2. Natural density for arbitrary bounded defects
Write *=A for the fully augmented and forbidden state. All transitions fix *, so (2) becomes N_*(j)=2N_*(j-1)-b_*(j). Fix a sufficiently large index J0 with s_J0>C and the endpoint recursion valid from J0+1. Define convergent real series
    L=N_*(J0)-sum_(i>=1) 2^(-i)b_*(J0+i),
    R=s_J0-sum_(i>=1) 2^(-i)c_(J0+i)>0.
Then
    N_*(j)=L 2^(j-J0)+O(C+1), s_j=R 2^(j-J0)+O(C), delta=L/R in [0,1].
These error bounds follow by bounding the omitted geometric tails. In fact the full-state prefix count M_*(K)=sum_(0<=k<K)v_*(k) has
    M_*(K)=delta K+O(log(K+2)).                                       (3)
For proof take s_(j-1)=G<=K<=F=s_j. If K is in the allowed reflection range plus its upper endpoint, summing (1) gives
    M_*(K)=N_*(j-1)+M_*(G-c_j)-M_*(F-K).
Here F-K<=G-c_j, and N_*(j-1)=delta G+O(C+1). The discrepancy M_*(K)-delta K is consequently the negative discrepancy at F-K plus O(C+1), since F=2G-c_j. If K is in the final excluded interval of length a_(j+1), its discrepancy differs from N_*(j)-delta F by O(C+1). Each recursive step descends at least one endpoint scale, giving (3).

Now define T_c on vectors indexed by D as (T_c x)_D=x_(D+c), and P_c=(I+T_c)/2. These are commuting linear operators; T_c are idempotents. For c<=1 they are identities. Normalize (2) by 2^j:
    2^(-j)N(j)=P_(c_j) 2^(-(j-1))N(j-1)-2^(-j)b(j).
For every fixed start index, the product of P_(c_i) over later indices converges to the projection T_A taking every coordinate to the full-state coordinate. Indeed P_c^n=T_c+2^(-n)(I-T_c), and each c in A recurs infinitely often. All the P_c have sup norm 1. Iterating the normalized recurrence, absolute summability of the bounded forcing gives convergence of every normalized coordinate to the full-state limit (first truncate the forcing sum, take the product limit, then bound the remaining tail uniformly). Thus N_D(j)-N_*(j)=o(s_j) for every D. By monotonicity v_D>=v_*, the discrepancy of any intervening prefix from the full state is at most the endpoint difference at the next s_j, which is o(K) because s_j<=2K when K>=s_(j-1).

**Theorem.** Every feasible bounded-doubling-defect target sequence, even with arbitrary aperiodic defects, has a natural density delta of unique sizes, given by the two convergent scalar series above. Its fully saturated auxiliary state has the stronger logarithmic discrepancy (3). There is no assumption of a limiting frequency of the defects.

## 3. Eventually periodic defects: exact rational density and power-law growth
Suppose the defects are eventually periodic with period p. Take J0 at a sufficiently large fixed phase, let q=2^p-1, and set
    B=sum_(i=1)^p 2^(p-i)b_*(J0+i),
    C0=sum_(i=1)^p 2^(p-i)c_(J0+i).
Then the density is the exact rational number
    delta=(q N_*(J0)-B)/(q s_J0-C0).                                  (4)
Moreover, on each phase subsequence j=J0+np, (2) is an affine finite-dimensional recurrence with linear part
    M=product_(i=1)^p (I+T_(c_(J0+i))).
The factors are commuting and simultaneously diagonalizable over Q, since each T_c has minimal polynomial dividing x(x-1). Eigenvalues of M are integer powers 2^ell, 0<=ell<=p, with no nontrivial Jordan blocks. The forcing over one period is constant. Each endpoint count therefore has the exact form
    N_D(J0+np)=sum_(ell=1)^p A_(D,ell) 2^(ell n)+B_D n+C_D              (5)
with rational computable coefficients (the linear term comes only from eigenvalue 1). The same holds for any other phase by finite shifts.

There is no unbounded purely linear-in-n case for the original count. For p=1, if the original has any sufficiently high unique k, (1) gives an eligible lower unique t in the idempotent child state E={c} (or empty for c<=1). The same t produces arbitrarily high unique sizes in E by reflection at later scales. This is the full state for p=1, so it is unbounded, and its scalar recurrence forces positive density.

For p>=2, choose any sufficiently high original unique k with top phase j and t=F-1-k. For arbitrarily late occurrences of the same phase, t is in the eligible lower range and is unique in E=empty+c_j. Reflection (1) produces a high unique size in E itself, since E+c_j=E. Starting from one such high seed, any subsequent chosen scale of that same phase can reflect any earlier generated size: their indices differ by at least p>=2, so the earlier size is below P<=h and above a_(j+1). Every subset of later occurrences yields a distinct greedy block list, and hence a distinct size (the list can be recovered deterministically from the size). This yields Omega(2^n) sizes by n further periods. In particular unboundedness forces a positive exponential term in (5).

Since the endpoint scales are geometrically spaced, monotonicity between endpoints yields the exact dichotomy:
    finite uniqueness locus, or M_empty(K)=Theta(K^(ell/p))
for some integer 1<=ell<=p. The exponent is computable by (5); it equals 1 exactly when delta>0. Thus there is no intermediate logarithmic-only infinite locus for periodic bounded defects. All such target sequences are eventually constant-recursive (subtract the equations for two consecutive p-separated recurrences).

Every rational exponent in (0,1) occurs, and arbitrary nonperiodic rates are possible. Use dense prefix [2,M] for M>=10, and any tail of defects 2,3. There are only unique positive size 1 among scales with F<=M, since the next defect is >=2 and thus k<=M-2. At any later scale the greedy lower size of a unique k is >=1, because 2t>=c_(j+1)-1. Repeated descent therefore ends at size 1, and every unique permutation uses 2 and never 3 (all higher block sums exceed M). Consequently any D containing 2 has v_D(k)=0 at all positive sizes; any D not containing 2 has the same predicate as the original. For sufficiently high j let W_j=N_empty(j)-1. Evaluating (2) with small predicates v(0)=v(1)=1 and v(2)=v(3)=0 gives:
    if c_j=2: W_j=W_(j-1);
    if c_j=3: W_j=2W_(j-1)-1_{c_(j-1)=3}.
If both defects recur, a transition 2->3 makes W>=2, and thereafter W_j is bounded above and below by positive constants times 2^(number of 3's through j), since W-1 doubles on a 3 after 3 and becomes 2(W-1)+1 on a 3 after 2. Period p containing ell copies of 3 and p-ell copies of 2 gives the stated exponent ell/p. Arbitrary real exponents and differing lower/upper logarithmic growth exponents follow by selecting frequencies of 3's; placing 3's at indices 2^n, for instance, gives Theta(log K) growth with aperiodic defects. The latter does not contradict the periodic-case dichotomy.

## 4. Eventual ordinary periodicity: sharp rigidity and finite decision
Here periodicity means the size indicator k -> v_empty(k) is eventually periodic in the integer k, not periodicity of selected target indices in a sparse tower. The following necessity holds for bounded defects even without periodicity of c_j.

Suppose this indicator is eventually periodic with minimal positive period l and pattern P on residues modulo l. For a recurring defect c, let eta_c be the minimum floor(c_(j+1)/2) over successor pairs (c,c_(j+1)) occurring infinitely often. Discard a finite prefix containing all exceptional pairs. Whenever the parent state v_D is eventually l-periodic, for every t>=eta_c choose arbitrarily large scales with this pair and k=F-1-t. The upper reflection range also contains the image of t+l when j is large. Equation (1) gives v_(D+c)(t)=v_(D+c)(t+l), so the child is exactly periodic from eta_c. On one full period at high t, the parent and child have equal numbers of ones by reflection (1), and the child is pointwise <= the parent. Thus they have identical eventual patterns, and the child equals P(t) for every t>=eta_c. Induction over the finite state lattice shows every state has common eventual pattern P, and for each nonempty D,
    v_D(t)=P(t) for all t>= min_(c in D) eta_c.                      (6)
If a defect <=1 recurs, its transition is an identity and the analogous bound applies to each parent including empty.

At any sufficiently high scale, the allowed reflection interval is arbitrarily long, so P is invariant under every reflection x -> s_j-1-x modulo l. Composing two such reflections gives period s_j-s_i. Minimality of l forces all high targets to share a residue a0 modulo l, and all recurring defects share that residue by c_j=2s_(j-1)-s_j.

Assume at least two distinct recurring defects. Let b be their maximum, so b>=l. The two-target gap below G at a scale with defect b excludes all residues in [a0-floor(b/2),a0-1], and reflection invariance excludes [0,floor(b/2)-1]. Take 0<=a0<l. If b>=2l these intervals cover all residues. Otherwise b=l+a0 and the excluded union covers all but b mod 2 residues: indeed floor(b/2)>=a0, and the sole possible uncovered residue is floor(b/2) when b is odd. Hence if the locus is infinite, exactly two defect values recur, namely a=a0 and b=a+l with b>2a and b odd, and
    P(k)=1 iff k congruent floor(b/2) mod (b-a).                      (7)
There must be infinitely many transitions b->a. From (6) the child state for b equals P on t>=floor(a/2). If b>=3 and a<=1, t=0 contradicts v_{b}(0)=1 because P(0)=0. If a=2 or 3, then b>=5, t=1 contradicts v_{b}(1)=1, since only target 2 is used at size 1 and P(1)=0. Thus the necessary pairs are exactly (a,b)=(0,1) or a>=4, b odd, b>2a. For (0,1) the earlier universal-uniqueness criterion further requires the full prefix to have all gaps 2G or 2G-1.

These necessary pairs all occur. For a>=4 and odd b>2a, put n=(b-1)/2, l=b-a>n, and use dense prefix 2,...,n+1,b. Start with defect a at the first new term, then take any word in {a,b} with both values recurring. All later targets are a+l z, with z starting 1,2 and growing by z->2z or 2z-1. Thus feasibility and strict increase hold. We prove every k>=2 is unique exactly when k congruent n mod l, and these unique permutations avoid a,b.

On scales through n+1, the dense prefix has only positive unique sizes 1,n; the latter reflects the entire interval with sum n+1, avoiding a,b. At scale b, a unique k would reflect to t<=n-1 and t>=floor(a/2)>=2, impossible by the dense-prefix result. No candidate residue n+l lies on that scale, since n+l>b-1-floor(a/2). On any later scale, h>=l>=n+1. Every effective artificial sum involving any dense low target is nonpositive, since a further deficit is at least h. Effective sums involving only high targets are a+l z' with z'<=1 (two minimum deficits already leave c_j<=b); negative z' gives a-l<0, so Q subset {a,b}, both already in S. Any unique high k descends to t>=2, hence by induction t congruent n mod l and so k=s_j-1-t congruent n mod l. Conversely a candidate residue is outside the two-target gap: that gap for c_j<=b is contained in the excluded interval [a-n,a-1] modulo l, disjoint from n. Thus k>=G; its lower t>=2 is congruent n mod l and smaller, hence unique and avoids a,b. Exact elimination proves uniqueness of k and preservation of avoidance. This completes the sharp construction. Pair (0,1) is realized by any universal-uniqueness prefix followed by both permitted gaps.

For an eventually periodic defect sequence, eventual ordinary periodicity is *decidable by finite exact arithmetic*:
1. Use (5) to decide finite versus infinite locus (finite means eventually zero). Constant defect is handled by the preceding constant-defect theorem.
2. In the nonconstant infinite case reject all but the necessary pairs above. For (0,1), test the finite initial gaps against universal uniqueness. Otherwise test eventual target congruence s_j congruent a modulo l=b-a. Since all high defects congruent a, the difference s_j-a doubles at each step modulo l; this is a finite test (after at most the 2-adic valuation of l further steps).
3. Choose K0 sufficiently high that the exact recursion and congruence hold and all successor pairs are recurring. For every nonempty D subset {a,b}, test v_D(t)=P(t) on the finite interval min_(c in D)eta_c<=t<K0. Necessity is (6). Sufficiency follows by simultaneous strong induction: high k below its predecessor is forbidden, with P(k)=0; otherwise its lower t satisfies t>=eta_c>=min_(d in D+c)eta_d and t<k, so the child equals P(t)=P(k) by reflection invariance. Empty state need not match below K0, and every high empty-state transition has a nonempty child. This proves an exact finite decision procedure, not a finite-prefix heuristic.

For example, prefix 2,4,8,16 and alternating defects 0,2 has positive rational density 11/23 but is not eventually periodic. In full state {2}, among sizes 0..15 exactly the 8 residues 0,3 mod4 avoid 2, by the powers-of-two reflection induction. The next two defects are 0,2; b_* corrections are 1,0, so (4) gives (3*8-2)/(3*16-2)=11/23. Nonconstant pair (0,2) violates the necessary odd maximum, so no eventual period exists. This also supplies an explicit constant-recursive feasible sequence whose uniqueness locus has positive density but is neither ordinarily eventually periodic nor a finite union of exponentially spaced partial-sum towers.

## 5. Evidence and limits
[Replay](../sims/verify_defect_density_agent6.py) implements the exact state recursion, compares against independent contracted matching graphs, and checks endpoint identities and sharp examples. Local diagnostic: 16,312 exact independent matching-state comparisons; 1,114 endpoint identities across the specified periodic examples. The analytic proofs do not rely on bounded tests. Periodic example densities are exact rational outputs. Arbitrary bounded defects, periodic-defect finite decision, and sharp realizability of exponents/pairs are new companions and need independent mathematical review and scoped external priority. Full Hughes primary PDF and general Q3 remain unresolved.
