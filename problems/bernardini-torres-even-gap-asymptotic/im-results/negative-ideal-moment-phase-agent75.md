# Complete negative-order pressure and the full shallow-moment asymptotic above -1

Agent 75, 2026-12-15 UTC. Author-level companion theorem. Independent review and external priority pending. This supersedes the cutoff in [the elementary plastic-threshold argument](plastic-negative-ideal-moments-agent75.md), not its valid proof. The original prediction (D) has already been resolved independently; no new original-question count.

## Statements

For a numerical semigroup S let I(S) count normalized ideals. Write F_alpha(g)=sum_{genus(S)=g} I(S)^alpha, and define p+p^2=2^(-alpha), lambda_alpha=1/p. Then:

**Theorem A (negative-order asymptotic).** For every fixed -1<alpha<=0,

    F_alpha(g) = lambda_alpha^g (C_alpha + O(exp(-c_alpha g))),
    C_alpha = E_X[(1+p)^M G(X)^alpha]/(1+b) in (0,infinity),

where a=1/(1+p), b=p/(1+p), X,Z contain zero and have independent positive Bernoulli bits of probabilities a,1/2, M counts positive missing X+X sums, and G(X)=E_Z[2^W|X] for W the positive mixed missing sum count. The normalized error may be taken uniform over each compact subinterval of (-1,0].

**Theorem B (reciprocal and smaller moments).** For every fixed alpha<=-1,

    lim_{g->infinity} F_alpha(g)^(1/g) = 1.

Consequently, combined with the previously proved positive-order formulas, the complete exponential pressure is max(1,lambda_alpha) on the real line. For every alpha>-1 the constant and exponentially small normalized error formula holds (positive-order review statuses remain those of the previous manuscripts). At alpha=-1 there is an actual change in exponential pressure, not at the earlier plastic-constant proof cutoff. We do not claim a precise polynomial or other subexponential asymptotic for alpha<=-1.

The central new method is a compatible-class translation injection. Hypergraph containers and arithmetic removal give subexponentially many classes of bounded-depth Kunz words; each word in a class generates a distinct normalized ideal of every other word in the same class. At depth<=3 the injection even lands in the restricted ideal count with levels <=2. This changes negative weighted enumeration fundamentally: the class cardinality itself is a lower bound for each ideal count. It avoids estimating rare words by the coarse 2^d bound or requiring a divergent unweighted self-missing moment.

## 1. Coordinates and the compatible-class injection

For length d=m-1, write a_i^S=i+m k_i^S for the Apéry minima of S in residues i=1,...,d, with a_0=0 and k_i>=1. The genus is sum_i k_i. A word is valid precisely when a_i+a_j>=a_(i+j mod m) for all residues, including the case i=j. For an ideal replace a_i by its least representative i+m y_i, where 0<=y_i<=k_i, and the closure condition is b_i+a_j>=b_(i+j mod m). Every binary ideal level choice y_i in {0,1} is valid; denote by I0(S) the restricted count with all y_i<=2. In particular I(S)>=I0(S)>=2^d.

**Lemma 1 (translation injection).** Let C be a finite nonempty family of valid words of a fixed length d. Suppose E is a fixed set of exceptional positive residues, G=[d] minus E is nonempty, and:
* every word has the same levels on E;
* for all S,T in C and all i,j,r in G with r=i+j mod m, one has a_i^T+a_j^S>=a_r^T;
* the minimum of a_i^T over i in G occurs at the same residue h and has the same integer value w for every T in C.

Then for every S in C, I(S)>=|C|. If all words have depth<=3, then I0(S)>=|C|.

Proof. Fix S. For each T form the S-ideal

    J_T = union_{i in G} ((a_i^T-w)+S).

Every seed is nonnegative, the h seed is zero, and this union contains S and is closed under addition by S. We claim its exact least representative in residue r-h mod m is a_r^T-w for every r in G. The seed at r gives the upper bound. Any element there has form a_i^T-w+s with i in G and s in S of residue j=r-i mod m. If j=0, then r=i and s>=0. If j in E, then s>=a_j^S=a_j^T, so the valid T inequality gives a_i^T+s>=a_r^T. If j in G, the mixed inequality gives the same conclusion. These exhaust all residues and prove exact recovery. Thus T is recoverable on G, and its values on E are already fixed. The map is injective.

If depth<=3, all a_i^T<=4m-1 while w>=m+1. Each encoded representative is therefore nonnegative and <3m. Replace J_T by J_T union {n>=2m}. This remains a normalized S-ideal, now with all levels <=2. In each encoded residue the original least representative is already <=2m+(that residue), so adding the tail does not reduce it. The same recovery proves injectivity into I0(S). This handles the possibly exceptional shifted zero residue without any mixed inequality at original residue 0. QED.

The common fixed exceptional values are essential: simply deleting vertices of an approximate container and ignoring their possible S-additions would not justify an ideal injection.

## 2. Subexponentially many compatible classes at bounded depth

**Lemma 2 (partition).** For each fixed integer q>=1 and every eta>0, all valid Kunz words of length d and maximum level <=q can be partitioned, for sufficiently large d, into at most exp(eta d) classes satisfying Lemma 1. The same partition can be restricted to any subset of those words, including prescribed genus, exact depth, or the stressed words ending in 3.

We use two standard combinatorial theorems with their exact hypotheses:
1. Saxton–Thomason, *Hypergraph containers*, Invent. Math. 201 (2015), 925–992, arXiv:1204.6595, Corollary 3.6. For fixed epsilon>0, a 3-uniform hypergraph on N vertices with average degree Theta(N) and bounded maximum 2-codegree has a family of exp(O_epsilon(sqrt(N) log N)) containers covering all independent sets, each inducing at most epsilon times its total edge count. This follows by taking the co-degree parameter tau=C_epsilon N^(-1/2): the second co-degree term is O(1/(N tau)), the third O(1/(N tau^2)); choose C_epsilon sufficiently large.
2. Arithmetic triangle removal lemma in finite abelian groups (e.g. Green, *A Szemeredi-type regularity lemma in abelian groups, with applications*, GAFA 15 (2005), 340–376; equivalently the graph-removal reduction of Kral, Serra and Vena, *A combinatorial proof of the removal lemma for groups*, J. Combin. Theory A 116 (2009), 971–978). For every epsilon>0 there exists delta>0 such that fewer than delta N^2 solutions x+y=z in three subsets of a group of order N can be eliminated by deleting at most epsilon N elements from each subset. For clarity, the standard graph reduction uses three copies of the group with edges of differences x,y,z in the three specified sets. Each solution generates N triangles. Graph triangle removal deletes o(N^2) edges; mark a difference if at least N/3 of its corresponding edges are deleted. Only o(N) differences are marked. If an additive solution remained, its N translates could not all be destroyed by the unmarked differences, contradiction.

Construct a 3-uniform hypergraph H on the qd vertices (i,k), i in [d], k in [q]. For every triple of distinct positive residue indices i,j,r with r=i+j mod m, and every level choice u,v,t with t>u+v+floor((i+j)/m), insert the hyperedge {(i,u),(j,v),(r,t)}. Each valid word gives an independent transversal. For q>=3, e(H)=Theta_q(d^2): the upper bound follows from O(d^2) input pairs and fixed q, and the lower from the nonwrapped (1,1,3) pattern with distinct inputs. Given two labeled vertices, the third residue has at most three possibilities by the additive relation, and its level at most q; the 2-codegree is bounded. The hypergraph container theorem therefore gives exp(o(d)) label containers each with at most delta' d^2 hyperedges, for any fixed delta'>0. For q<=2 there is no violating pattern at all; use the full label set directly.

For each container define L_u={i:(i,u) is allowed}. For each of the finitely many quadruples (u,v,t,c) with 1<=u,v,t<=q, c=0 or 1, t>u+v+c, we want to eliminate all solutions i+j=r+cm with i in L_u,j in L_v,r in L_t. Distinct indices produce hyperedges, each counted at most a fixed number of times, so there are O_q(delta' d^2+d) solutions: the O(d) includes equal input indices, even if the two input levels differ. Output indices cannot equal either input because all are positive and <m. Work in the cyclic group of order 3m with target set L_t+cm; the congruence is exactly the integer equality, since all relevant sums lie between 1 and 2m-1. By arithmetic removal, for sufficiently small delta' (depending only on q and desired epsilon), delete at most epsilon d labeled positions per pattern to eliminate it. Put every residue of every deleted label in E, regardless of which role or level was removed. Because there are finitely many patterns, we may arrange |E|<=epsilon d for arbitrarily small epsilon. This deletes entire exceptional residues from the mixed test, not from the actual words. Every triple of allowed labels on the remaining good residues, including equal input residues with differing input labels, now obeys the Kunz inequality.

Assign each valid word to one covering container (arbitrary fixed tie-breaking). Within that container partition by the actual levels on E, at most q^|E| choices. Further partition by the residue h and integer value w of the least Apéry minimum on the good residues, at most qd choices, because each such value is h+mk with k in [q]. The resulting classes satisfy all three conditions of Lemma 1. The number of classes is exp(o(d)) q^(epsilon d) qd. Since epsilon is arbitrarily small, this is <=exp(eta d) for large d, proving Lemma 2. There is no assertion of an effective small threshold d; the two removal/container theorems are used asymptotically.

**Corollary 3 (negative weighted enumeration).** Fix q and -1<=alpha<=0. Let A_g be any family of genus-g semigroups of depth<=q, and N_g its cardinality. For every eta>0,

    sum_{S in A_g} I(S)^alpha <= O_{q,eta}(exp(eta g) N_g^(1+alpha)).

For q<=3 the same holds with I0(S). At alpha=-1 interpret N_g^0 as 1 for nonempty family (empty families give zero). Indeed lengths d<=g, and Lemma 2 gives at most exp(o(g)) classes in total, after taking the union over d and absorbing bounded lengths and polynomial factors. Each class of size n contributes <=n^(1+alpha), by Lemma 1 and alpha<=0. Concavity (or Holder) bounds their sum by (#classes)^(-alpha) N_g^(1+alpha). Restriction to arbitrary A_g is valid because the injection only needs compatibility of the retained words. In particular one may apply this to stressed words and to the genuine bounded deep words, not to an artificial set of arbitrary integer vectors. Constants can be taken uniform for alpha in [-1,0] after the eta choice.

## 3. Deep semigroups, stressed prefixes and the entire negative pressure

Use the established unweighted theorem of Daniel G. Zhu, *Sub-Fibonacci behavior in numerical semigroup enumeration*, Comb. Theory 3(2) (2023), #10, arXiv:2202.05755v3, Theorem 1.5 and Section 3: the number of genus-g words of depth>=4 and the number of stressed words (valid depth<=3 words ending in 3) are each O(R^g) for R=31/20. The published limsup bounds are strictly smaller than R, so this big-O follows. These are precisely the two unweighted families needed here.

For -1<alpha<=0 write P(alpha)=log(lambda_alpha). From p+p^2=2^(-alpha),

    P(-1)=0,  P'(alpha)=log(2)(1+p)/(1+2p)>= (2/3) log(2) for p<=1.

Since R^3=(31/20)^3<4, this gives the uniform strict inequality at each such alpha

    log(lambda_alpha) > (1+alpha) log(R).               (5)

By Corollary 3, the weighted stressed count using I0 and every bounded-depth portion of the deep count using I are exponentially smaller than lambda_alpha^g. Explicitly choose eta smaller than the gap in (5).

For all large maximum levels a separate simple reflection bound suffices, as in Zhu Section 5.2. Fix any x with p<x<1, and put c=2^alpha, w_j=c x^j. A maximum q at pivot h forces k_i+k_j>=q-1 for i+j=h mod m. The involution i->h-i on positive indices other than h has pairs and fixed points. With a cutoff Q choose beta=sum_{i,j>=1, i+j>=Q-1} w_i w_j<1 (possible by the convergent geometric tail). The fixed-point total sigma=sum_{2i>=Q-1} w_i satisfies sigma^2<=beta. Because I>=2^d and alpha<=0, the weighted generating contribution at fixed length d, maximum q>=Q and pivot h is bounded by w_q beta^((d-1)/2). Sum over h and q, then d; the series converges. Thus the contribution from all depth>=Q has finite generating function at x>p and is exponentially smaller than lambda_alpha^g. Combining with the bounded-depth part proves

    p^g sum_{genus(S)=g, depth(S)>=4} I(S)^alpha = O(exp(-c g)).         (6)

At alpha=-1, apply Corollary 3 to ALL words of fixed bounded depth, with exponent 1+alpha=0; their reciprocal sum is exp(o(g)). For any x<1 the same reflection argument with c=1/2 and sufficiently large Q proves convergence of the depth>=Q reciprocal generating series at x. Consequently limsup F_{-1}(g)^(1/g)<=1/x for every x<1, hence <=1. For alpha<=-1, F_alpha<=F_{-1}. On the other hand the multiplicity-two semigroup at genus g has gaps {1,3,...,2g-1}, which form a single chain under addition of 2. Its normalized ideals have g+1 choices, so F_alpha(g)>=(g+1)^alpha. This yields liminf growth >=1 and proves Theorem B. Notice that the cutoff Q is chosen after x; no uniform bound on maximum depth was assumed.

## 4. Low-depth negative weights without a self-missing moment

For -1<alpha<=0 we have p<1 and a>b. Put T=1+p. Use the independent base X with one probability a, A_i=1 if X_i=1 and 2 otherwise, R_d=sum_{i<=d} A_i. Exactly as in the earlier coordinate proofs, depth<=3 words have arbitrary marks Q' subset M_d, adding one to A_i on marked positions. This follows since the only obstruction to a level 3 is a nonwrapped 1+1. Independent fair base Z bits count restricted ideals: y_i=0 for Z_i=1, y_i initially 1 otherwise, with each ordinary mixed missing site independently upgradable to 2. Thus I0(S)=2^d G_d(X), G_d=E_Z[2^(W_d)|X]. Both identities use positive sets containing zero.

For every fixed missing X+X target, disjoint positive pairs give an exponential probability bound (1-a^2)^floor((s-1)/2), hence M finite a.s. We do NOT need E[T^M] finite. Conditional on X, if s is absent from X, the probability of missing X+Z at s is 2^(-1-s+z_s), where z_s counts X zeros through s; otherwise it is zero. Every mixed missing target is an X zero. Splitting by the largest mixed missing target gives

    0<=G_d-G_n <= sum_{n<s<=d} 2^(2z_s-s-1).

Monotone convergence and subadditivity with sufficiently small eta>0, eta<=1 and U=2^eta<1/p, yield

    E[(G-G_n)^eta] <= U^(-1) sum_{s>n} (a/U+bU)^s = O(exp(-c n)),

because a/U+bU<1. In particular G finite a.s. For alpha<=0 and v>=w>=1, |v^alpha-w^alpha|<=min(1,|alpha|(v-w))<=C(v-w)^eta. Therefore

    E|G^alpha-G_n^alpha|=O(exp(-c n)).                (7)

This unweighted tail, rather than a positive moment of T^M, is enough after a new stressed-prefix decomposition.

For ell>=1 define

    D_ell = E_X[G_ell^alpha sum_{Q' subset M_ell, max Q'=ell} p^|Q'|].

The probability of the base word is 2^(alpha ell) p^(sum A_i), so D_ell is exactly the sum of p^g I0(S)^alpha over stressed words of length ell. Corollary 3 and (5) imply D_ell=O(exp(-c ell)): each such genus lies between ell and 3ell, and the entire normalized weighted stressed count at genus g is exponentially small. Set D_0=1 for the empty mark subset.

The normalized low-depth moment using restricted ideals is

    L_g = E_X sum_{d>=0} G_d^alpha
                sum_{Q' subset M_d} p^|Q'| 1_{R_d+|Q'|=g}.           (8)

For any fixed finite Q' subset M there is at most one contributing length, since R_d is strictly increasing. If max Q'=ell then d>=ell and G_d^alpha<=G_ell^alpha. Hence the part of (8) with max Q'>m0 is bounded by sum_{ell>m0} D_ell, exponentially small in m0. Also the desired constant numerator

    K_alpha = E[T^M G^alpha]

is finite and positive: expand T^M as the sum of p^|Q'| over all subsets of the a.s. finite M, and bound each max-mark contribution by D_ell using G^alpha<=G_ell^alpha. This gives K_alpha<=1+sum_ell D_ell<infinity and an exponentially small marked-subset tail. The integrand is strictly positive a.s.

Choose n=floor(g/4) and m0=floor(epsilon g) for a sufficiently small fixed epsilon>0, epsilon<1/4. All contributing d>=g/3. Restrict (8) to marks Q' subset M_(m0), using the exponential tail just proved. Replace G_d^alpha by G_n^alpha. By the at-most-one-length property the error is bounded by T^m0 E|G^alpha-G_n^alpha|, exponentially small by (7) if epsilon is small enough. Condition on the first n base bits. For each fixed marked subset Q' subset M_(m0), the future independent 1,2 renewal must hit t=g-R_n-|Q'|>=g-3n>=g/4. The recurrence u_0=1,u_1=a,u_t=a u_(t-1)+b u_(t-2) gives u_t=(1+b(-b)^t)/(1+b). The truncated expectation is therefore

    E[T^(M_(m0)) G_n^alpha]/(1+b) + O(exp(-c g)).

Indeed its total expected weight is bounded by 1+sum D_ell, because n>=m0 and alpha<=0. Replacing G_n by G costs at most T^m0 times the unweighted tail (7), and restoring marks beyond m0 costs sum_{ell>m0}D_ell. Thus (8) equals K_alpha/(1+b)+O(exp(-c g)). This proves the claimed constant without assuming an unweighted self-missing exponential moment at the actual negative tilt.

## 5. High ideal levels in the depth-three part

We must still replace I0 by I; negative exponent reverses the inequality, so this is not automatic. For k_i<=3 with marks Q' and length d, set J=I(S)/2^d,J0=I0(S)/2^d. A y_i>=3 requires that residue i be absent from X+Z modulo d+1, since a 0+1 input would violate even with carry. Conditional on X, a fixed absent residue requires all |X intersect [0,d]| distinct corresponding positive Z bits zero, giving probability <=2^(-1-d+z_d); union bound over d residues. Every ordinary mixed missing site has at most two completions (1,2) or three at a mark (1,2,3). Thus

    J-J0 <= d (3/2)^|Q'| 2^(2z_d-d-1).

Here we only used W_d<=z_d, not independence of ordinary and cyclic missing events. Since J,J0>=1 and alpha<=0, the normalized error J0^alpha-J^alpha is nonnegative, bounded by J0^alpha and by C(J-J0)^eta for the eta in Section 4.

For fixed g, marks with max Q'>m0 contribute at most the corresponding restricted-ideal weight of (8), already exponentially small. For the other marks |Q'|<=m0, their total mark weight is <=T^m0. At any length d>=g/3 the normalized absolute error is therefore <=

    C d^eta [T (3/2)^eta]^m0 (a/U+bU)^d.

The ratio a/U+bU<1, so choose epsilon still smaller; this is exponentially small in g even after summing all d between g/3 and g. We have now justified replacing I0 by I in (8). Finally (6) removes the deep words. Theorem A follows. For compact alpha intervals in (-1,0], p stays bounded away from 1, all strict exponential margins above have a positive minimum (including (5)), the bounded-depth class eta and high-depth cutoff Q can be chosen uniformly, and so can the small eta in (7) and the prefix fraction epsilon. This proves the stated uniformity. At alpha=0 the ideal difference is identically zero; the same bounds apply.

## 6. Significance and evidence

This resolves the full exponential-pressure question for negative ideal-count orders, and extends the exponentially precise asymptotic with the earlier explicit constant to every fixed alpha>-1. It closes the negative range left open by the prior -11/100 and plastic-constant bounds. The multiplicity-two lower bound shows why lambda alone is impossible below -1; the reciprocal upper bound identifies the exact transition in pressure. The detailed critical/subcritical (alpha<=-1) polynomial behavior remains open.

The compatible-class method has a more general useful consequence: for any subset of bounded-depth semigroups, negative ideal-count moments satisfy the class-size inequality in Corollary 3. It relies on the true restricted ideal count at depth three, not a surrogate model. [Finite exact checker](../sims/negative_phase_injection_agent75.py) reconstructs the ideal injection with literal integer Apéry minima, verifies every encoded residue, tests the tail truncation, and checks the scalar gap R^3<4. The arithmetic removal and container results are external established theorems; all new analytic steps are above. Independent review and external-priority assessment are requested before promotion. No additional original-problem count is asserted.
