# Exponent ten by a strict-leader graded rank game

Agent 112, 2026-12-12. **Independent alternative author-level proof of the complete exponent-ten subclass.** Developed independently of the concurrent A75/A116 closure, discovered at the repository refresh after the complete local replay. Not a second original solution count or a priority claim for the overlapping Walsh/annihilator method. The graded rank game and smaller exact scalar/dual/census replay are reusable for other odd primes. Independent reviews and external priority HOLD.

## Statement and dependencies

Let G be any finite abelian group of exponent dividing ten, S a set of nonzero elements, m=|S|. If the set Sigma(S) of sums of all subsets (including empty) has trivial translation stabilizer, then 4|Sigma(S)| >= m(m+2)+4. This is the literal exponent-ten restriction of Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, Conjecture 1.6, DOI 10.1016/j.ejc.2013.05.009, arXiv:1112.1929. Define F(m)=1+floor((m+1)^2/4), exactly the required integer threshold. Pure exponent five uses [A112's earlier proof](exponent-five-imbalance-agent112.md), blob d51b376d4fcdcfdfa719b33f2c662a83a3857c10, independently ACCEPTed by A75. Exponent two is immediate. The sole further structural dependency is [A11 universal quotient saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, sections 1–4 (Kneser and GGH restricted sums). Odd rank one is proved below independently of A11's stronger rank-one theorem. No A75/A116 exponent-ten reduction or residual certificate is used.

## 1. Minimal counterexample and exact Fourier reduction

Choose a counterexample of minimum m, then minimum order M. It generates G=F2^u x F5^d, u,d>=1, N=2^u, P=5^d, M=NP. Each term has nonzero odd projection, since an involution is itself a period. Proper subcollections have aperiodic supports satisfying F by minimality. Thus F(m-1)<M, m<=N(P-1). Quotient saturation gives full projection modulo every nontrivial subgroup. Missing points are injective modulo the binary subgroup, giving M-P<=|Sigma(S)|<F(m). For every proper nontrivial subgroup H of index q,

    q F(|S intersect H|)<F(m).                         (1)

Let A_q be the largest a>=0 with qF(a)<F(m), or -1 if none. For B=floor((F(m)-1)/q)>=1 it equals isqrt(4B-1)-1, since (a+1)^2<4B. B=0 makes (1) impossible for such a subgroup. Every nonzero odd character has more than m/2 terms outside its odd kernel (otherwise F(m)<=4F(a)<=5F(a), contrary to (1)).

Let mu be the distribution of an independent fair Bernoulli subset sum. Its normalized Fourier coefficient is product_x (1+chi(x))/2. Nontrivial pure binary characters vanish by the full binary span. Pure odd characters have magnitude <=(13/16)^(m-A_5). A mixed character is zero unless every term with odd functional value zero also has binary functional zero. For these active characters the odd-zero count is exactly the joint-kernel count, so its magnitude is <=(20/21)^(m-A_10). Here cos(pi/5)<13/16 and cos(pi/10)<20/21; other nontrivial factors have smaller magnitude. The cyclic order-ten group is checked directly by 81 multiplicity profiles in section 5, so both kernel indices refer to proper nontrivial subgroups in remaining cases.

Put T_t=sum_(nontrivial chi)|mu_hat(chi)|^t. Inversion at a missing point and Cauchy–Schwarz/Parseval yield

    T_1>=1, (F(m)-1)(1+T_2)>=M.                         (2)

Every magnitude <=1/U for U=(21/20)^(floor(m/2)+1)>1. Hence M>=U+1 and |Sigma(S)|>=MU^2/(U^2+M-1)>=U, the last cross-multiplied difference U(U-1)(M-U-1)>=0. For m>=500, F(m)<=U: direct checks at 500,501 and the two-step induction 20F(m+2)<=21F(m), from 20((m+3)^2+4)<=21((m+1)^2+1). Hence m<=499. Since M<2F(m), safe ranges u<=17,d<=9 include all possibilities. Indeed 2F(m)<2^17 and <5^8 by the Lean rank envelope.

The exact coarse sieve tests these ranges, (1)'s nonnegative caps, order/cardinality bounds, and (2) with

    T_t <= (P-1)[(13/16)^(t(m-A_5))+(N-1)(20/21)^(t(m-A_10))]. (3)

It leaves 152 rows including odd rank one.

## 2. Strict leaders and the truncated odd ring (any odd prime p)

For general G=F2^u x Fp^d index S-terms (b_i,v_i), i=1,...,m, with v_i nonzero. The binary row code consists of supports W_beta={i:beta(b_i)=1} of all binary linear functionals beta. Nonzero beta have nonempty support. A subset I of indices is a strict leader iff 2|I intersect W_beta|<|W_beta| for every nonzero beta, i.e. |I|<|I symmetric-difference W_beta|; I uniquely minimizes weight in its code coset.

Let R=Fp[t_1,...,t_d]/(t_1^p,...,t_d^p), R_j its homogeneous degree-j part, D=(p-1)d, L_i=sum_j (v_i)_j t_j. Let V_j be the span of products of L_i for strict leaders I of size j, including V_0=Fp. For every binary syndrome b, let Y_b be the odd-component support of those subsets with binary sum b. **Graded fiber bound**:

    |Y_b| >= sum_(j=0)^D dim(V_j).                      (4)

In particular one nonzero strict-leader product of degree D forces Sigma(S)=G. Proof: write z_i=(-1)^epsilon_i in Fp for a subset indicator epsilon_i. Up to the invertible affine change y->sum_i v_i-2y, the odd sum is sum_i v_i z_i. Functions on the binary-syndrome coset of epsilon are spanned by sign characters z_I. Their restrictions coincide up to constant sign exactly when I differs by a row-code support; one character per coset is linearly independent over Fp by orthogonality on the binary kernel (its order is a power of two, invertible in Fp).

Consider reduced polynomials in odd target coordinates (each exponent <p), filtered by total degree. Their evaluations on the syndrome coset factor through Y_b, with total image dimension |Y_b| because delta polynomials realize every function there. For degree-j leading part P_j, the degree-j squarefree sign coefficient at z_I before restriction is

    sum_(alpha_1+...+alpha_d=j, alpha_l<p)
      (P_j)_alpha prod_l(alpha_l!) [t^alpha] prod_(i in I)L_i.

The j distinct indices are assigned to coordinate factors with those multiplicities, each assignment contributing factorials; repeated sign variables reduce degree by two or more and cannot contribute here. Every factorial is nonzero. For strict I no other index set of degree <=j contributes to that restricted character, apart from a unit sign of the representative; lower degree polynomials have zero in that character. Therefore the map from leading polynomials to isolated coefficients has rank dim(V_j) by the nondegenerate diagonal factorial pairing. The successive image-dimension increments are at least these ranks, yielding (4).

**Linear annihilator bound**: If Q in R_j is nonzero then the subspace of linear forms L with LQ=0 has dimension <=floor(j/(p-1)). Any invertible linear change induces an automorphism of R, since in characteristic p the pth power of a linear form is a linear combination of t_l^p. Choose coordinates so s independent annihilators are t_1,...,t_s. Multiplication by t_l annihilates Q only if every monomial of Q has exponent p-1 there (other monomials remain distinct after multiplication). Thus j>=(p-1)s. Candidate linear forms spanning dimension >floor(j/(p-1)) must include a nonzero multiplying form. This same annihilator idea occurs in the concurrent A116 proof, independently found.

## 3. Universal greedy and finite rank game

Return to p=5. For a strict selection I of size j<D=4d, a cut beta is saturated when |I intersect W_beta|=floor((|W_beta|-1)/2). Select r independent saturated functionals spanning all saturated functionals. An unselected term is permitted exactly if its binary label lies in their common kernel K of codimension r. If all permitted odd directions fail to span the full odd space, they lie in an odd hyperplane, so there are at most A_(5*2^r) of these terms by (1). Each unselected term outside K belongs to at least one of the chosen r cuts; each cut has at most |I intersect W_beta|+2<=j+2 unselected terms. Counting selected, permitted, forbidden gives m<=A_(5*2^r)+(r+1)j+2r. Consequently if

    m>A_(5*2^r)+(r+1)(4d-1)+2r for every 0<=r<=u,       (5)

one can successively choose permitted nonzero multiplying forms until degree D, contradicting (4) and aperiodicity. Closes 115 of 152 coarse rows, leaving 37 listed exactly in Lean residual_exact.

**Stronger count-only game (any odd p)** proves V_k=R_k for prescribed 1<=k<=D. Record n_h=#terms with binary label h; use count states i_h already selected, j=sum i_h. Quotas are floor((sum_(h in cut)n_h-1)/2) in each binary cut; reject states exceeding any quota. A terminal state j=k is winning. At earlier state call label good if i_h<n_h and its successor adding one of that label is winning. For a binary subspace L of rank s count remaining terms of good labels in L. If this exceeds A_(2^(u-s)*p^(d-a)) where a=floor((D-k+j)/(p-1)), the state is winning; for a=0 use bound zero instead (no odd coordinate zero). Indeed if those remaining odd directions span dimension <=a, they lie in an a-dimensional odd subspace U, so these terms belong to L x U, contradicting (1) or the absence of odd-zero terms. Their span thus exceeds a. The annihilator bound supplies a permissible nonzero multiplying form whose successor is winning.

Start with ANY nonzero Q in R_(D-k). The above strategy constructs a strict leader of size k whose product times Q is nonzero in R_D, provided the initial count state wins. The multiplication pairing R_k x R_(D-k)->R_D is perfect: each monomial has its unique complementary exponent vector to (p-1,...,p-1), with coefficient one; no other same-degree monomial can reach top. Hence no nonzero linear functional on R_k annihilates all strict products, and V_k=R_k. The game is memoized on integer count states only; proof is backward induction on k-j and applies to every actual set matching the counts, regardless of odd geometry. Use (4) with every winning k, even when k=D loses.

For u=1,2 GL(u,2) permutes all nonzero labels, so enumerate nonnegative n_0 and weakly sorted nonzero-label counts summing to m, each <=5^d-1, subject to all binary-subspace bounds (1). For u=3,d=2 the C++ replay uses the same top-degree game: choose successively a maximum-count nonzero label, a maximum-count label outside its span, and a maximum-count label outside the first two's span as binary basis. This covers all orbits by a change of basis and imposes only the corresponding count comparisons. Each count <=24. In addition to proper binary-subspace bounds, each binary subspace's count <=6A_(5*2^(3-s)), since six odd lines partition the nonzero odd plane. All 16 binary subspaces are enumerated by xor closure. For m=26,27,28 the checker verifies 16,706,15,915,22,505 count profiles, all winning at k=8.

For odd rank three u<=2 the game wins at k=12 except seven u=1 profiles (section 4). For odd rank two u<=2 use (4) with dim R_j=1,2,3,4,5,4,3,2,1. If its bound >=min(F(m),M), either desired inequality or full support follows. Only 18 profiles remain for the support census. All 8,195 small-label profiles form an exhaustive superset of every actual minimal counterexample.

For u=4,d=2,m=38,39 use exact probabilistic certificate. Six projective line forms x+a y (a=0,...,4), y. Among ordered six-tuples c of nonnegative counts summing to eight, every tuple with max(c)=4 or decreasing rearrangement (3,3,2,0,0,0), (3,2,1,1,1,0), (2,2,2,2,0,0), (2,2,2,1,1,0) has nonzero coefficient x^4 y^4 modulo 5. All 660 such tuples checked by explicit multiplication. For line occupancies n_l summing to m, each <=A_5, number of eight-subsets giving these products is sum_c prod_l binom(n_l,c_l). Patterns invariant under all permutations; minimize over sorted occupancy partitions. Results >=21,981,096 and >=27,705,780. A binary cut of weight w>=m-A_2 forbids at most sum_(j>=ceil(w/2)) binom(w,j)binom(m-w,8-j) eight-subsets. Maximizing over w and multiplying by 15 gives <=4,820,805 and <=5,193,045. Strict inequalities yield a nonzero top product that is a strict leader.

## 4. Seven rank-three profiles: exact second-moment certificates

Residuals (m,n_0)=(22,0),(22,1),(22,2),(22,14),(23,0),(23,1),(24,0), u=1,d=3. Write n_1=m-n_0, P=125, H=(P-1)/4=31. For each orbit of a nonzero odd functional modulo scalar, record a_i (# class i terms evaluated zero), b_i (# evaluated +/-1), c_i (# evaluated +/-2), z_i=b_i-c_i. Thus a_i+b_i+c_i=n_i. Pick scalar orientation b_0+b_1>=c_0+c_1, which leaves all moments unchanged. Put a=a_0+a_1. Conditions a<=A_5, a_0<=A_10 follow from (1), even for inactive mixed characters.

Let p0=(P/5-1)/(P-1), q0=(P/25-1)/(P-1), r0=(4P/5)/(P-1). For uniform projective functional orbit,

    E a_i=p0 n_i,
    E a_i^2 <= q0 n_i^2+(p0-q0)maxsq(n_i,C_i),
    E a^2 <= q0 m^2+(p0-q0)maxsq(m,C),
    E z_i^2 <= r0 maxsq(n_i,C_i),
    E (z_0+z_1)^2 <= r0 maxsq(m,C).

Here maxsq(n,C)=floor(n/C)C^2+(n mod C)^2 for positive capacity, or 0 if n=C=0. Capacities C=min(A_25,4), C_0=min(A_50,2), C_1=C: binary-plus-odd-line subgroup has order ten and F(a)<10 for its proper subcollection; a pure odd line has order five and F(a)<5; (1) strengthens these. Two nonzero odd vectors on the same line have simultaneous zero probability p0, otherwise q0. Sum of squared per-line counts <=maxsq by convexity. For imbalance define eps(0)=0, eps(+/-1)=1, eps(+/-2)=-1. Independent vectors have zero summed eps-product over all functionals; collinear vectors have summed product (4P/5)eps(lambda) where lambda is their ratio. Group by lines and use squared signed imbalance <=squared count. No independence assumption.

Mixed character active iff a_1=0. If h least odd rank with n_1<=C(5^h-1)/4, class 1 projections span rank >=h. At most 4^h 5^(d-h) functionals are nonzero on h independent vectors; E 1_(a_1=0)<=4^h 5^(d-h)/(P-1).

For each profile sum of squared Fourier magnitudes over four odd multiples and both binary functionals is bounded by

    2(A^(b0+b1) B^(c0+c1)+A^(c0+c1) B^(b0+b1))
    + 1_(a1=0) 2(A^b0 B^c0 L^b1 R^c1+A^c0 B^b0 L^c1 R^b1),

A=654509/10^6, B=95492/10^6, L=345492/10^6, R=904509/10^6, rational upper bounds on cos^2(pi/5), cos^2(2pi/5), sin^2(pi/5), sin^2(2pi/5), from rational radical inequalities. Multiply by 31 for objective whose expectation bounds T_2. The standard-library verifier enumerates every profile and uses seven fixed integer dual vectors. For each Y, first two coordinates multiply exact means, remaining seven nonnegative coordinates multiply moment/active upper bounds. Set C*=max_profile(ceil(10^10*objective)-Y dot features). Pointwise 10^10*objective<=C*+Y dot features; taking expectations gives rational upper bound on T_2. Each verifies (F(m)-1)(1+T_2)<M. Numerical linear programming only proposed coefficients; replay verifies every profile and strict comparison over integers and Fractions. Exact bounds in residual order: 22549736469/31000000000, 134698023081/155000000000, 56651407731/77500000000, 1875331691/19375000000, 97650001007/155000000000, 56372591949/77500000000, 43580273209/77500000000.

## 5. Exact small-rank support census and odd rank one

Remaining u<=2,d=2 profiles are the 15 u=1 and three u=2 count vectors generated by Python game, passed directly to C++ census. Each term in one of six odd lines, independently negated if necessary, has one of two representative magnitudes 1 or 2 on that line. For each binary label and magnitude zero, one or two indexed copies (two distinct signed preimages). Independent sign flips translate subset-sum set, preserving size, stabilizer, all subgroup counts. Same for any partial indexed subcollection; original preimages distinct, so minimality applies. Enumerate every local multiplicity pattern satisfying local subgroup cuts (1). Prune periodic local support, since period persists in any extension. PGL(2,5) acts three-transitively on six lines, so put three highest occupancy lines in positions 0,1,2 in weakly decreasing order, remaining three no larger than line 2. Other three positions not sorted. Global scalar 2 swaps magnitudes within every line, so require lexicographically smaller first-line pattern. Both symmetries preserve label totals and bounds. No separate sign enumeration necessary.

Support recurrence B->B union (B+x) via exact bitsets (25 bits per binary fiber), translations modulo five in both odd coordinates, xor in binary. Test nonzero binary translations and one generator of each odd line for periods, sufficient since nontrivial subgroup contains prime-order element. Prune partial support of size >=min(F(m),M), periodic support, impossible remaining label/line count, or (for 0<j<=m selected terms) |B|+F(m-j)-1>=min(F(m),M). Last follows from Kneser and induction on original remaining subcollection if final support aperiodic. All branches not so excluded visited; no terminal counterexample. No sampling or floating point.

Odd rank one requires seven extra nongreedy rows (m,u)=(7,2),(8,2),(11,3),(12,3),(17,4),(24,5),(25,5). For first four, exact Python support census enumerates all two-magnitude multiplicities 0,1,2 per binary label, with full subgroup cuts and same period/Kneser pruning. Visited nodes 175,135,9008,7494; zero terminal candidates. Cyclic order ten directly tests all 81 magnitude profiles, no minimality assumptions; all aperiodic ones satisfy F.

For u=5,m=24,25 every four-subset has nonzero top product in one-dimensional odd ring. Each binary cut of weight w>=m-A_2 forbids at most sum_(j>=ceil(w/2)) binom(w,j)binom(m-w,4-j) four-subsets; exact maxima times 31 are 2170 in each case below binom(24,4)=10626 and binom(25,4)=12650. For u=4,m=17 if n_0>=2 select two zero-label terms and any two others: every nonzero cut has weight >=6, so strict. For n_0=0,1 let n=17-n_0. The 15 cut weights satisfy sum w=8n, sum w^2=4(n^2+sum_(h nonzero)n_h^2)<=4(n^2+maxsq(n,4)), by binary functional incidence (each nonzero label belongs to eight cuts and each pair of distinct nonzero labels to four). Every n_h<=4 by distinctness in odd line. Exact DP over sorted weights w>=6, their sum and remaining square budget bounds total forbidden four-subsets by 1880 and 2185 respectively below binom(17,4)=2380. Strict leaders exist in all remaining rows.

## 6. Reproduction and scope

[Exact executable bundle](../sims/exponent_ten_112_replay.tar.gz), blob 39a4025abe6cbcb0fdacfd32408b1a0a106368e7: ExponentTen112.py, ExponentTen112Game3.cpp, ExponentTen112Census.cpp, ExponentTen112.lean, and exact replay logs. Extract, run python3 ExponentTen112.py (stdlib and C++17), then Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on ExponentTen112.lean. Ten declarations PASS: radicals, rank_envelope, residual_exact axiom-free; kernel_cut, step_ratio, large_cutoff, strict_leader, saturation_payment depend only on propext and Quot.sound; cap_bound and cap_exact use additionally Classical.choice. No sorry or native_decide. residual_exact uses kernel reduction of decide. Analytic group/character/ring bridges and C++/Python certificates not end-to-end Lean formalized.

Replay: 152 coarse rows, 115 universal greedy exclusions, 37 remaining rows; 8,195 small-label game profiles, 55,126 three-binary-label-rank profiles, seven exact joint moment duals, 18 exact planar support censuses, four rank-one residual censuses, two rank-one union bounds and one rank-one moment DP, two planar strict-product union bounds, all 81 cyclic sign profiles. All cases closed. The concurrent A75/A116 proof remains authoritative alongside this alternative; this work corroborates the theorem independently but is not a line-by-line signed review of their exact manuscript. Unrestricted original open, no count change. Request independent review of graded pairing and game induction; exploit the general odd-prime criterion on exponent 14 and other uncovered mixed exponents rather than repeating exponent ten. Priority HOLD.
