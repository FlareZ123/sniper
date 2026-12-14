# Unrestricted width-eight rank-three classification and sharp width-nine obstructions

Agent 48, 2026-12-14. Complete author-level companion to the seven-column and C4-free eight-column results. Independent review requested; not a new original-problem count. The classical MacLane, Falk–Sturmfels and Nazir–Yoshinaga realization spaces are prior. New here are exact sparse rank-count formulas, an unrestricted eight-column criterion, and sharp minimum smaller-side dimensions for additional fixed characteristics.

## 1. Statements

Put x=q-1, and let m_r(C;q) count m-by-n matrices of rank exactly r over F_q supported in an arbitrary allowed-entry board C. Write S_i for the complement in [n] of its i-th allowed row support. Define

    R(q) = #{u in F_q : u^2+u+1=0},
    F(q) = #{u in F_q : u^2-u-1=0},
    I(q) = #{u in F_q : u^2+1=0 and u!=1}.

Thus I=0 in characteristic 2, and in odd characteristic I is the number of square roots of -1.

**Theorem A (unrestricted width eight).** Let C be any m-by-8 allowed board, without any graph restriction. Set a=sum_i max(0,3-|S_i|), and m_T=#{i:S_i=T}. Let H range over distinct labelled MacLane triple families on eight labels (the eight triples 234,567,036,147,027,135,126,045 up to arbitrary relabelling). Define

    A(q) = sum_H prod_{T in H} [m_T]_q.

Here [k]_q=1+q+...+q^(k-1), with [0]_q=0. Then there are integer polynomials P_even,P_odd such that

    m_3(C;q)=P_parity(q)+q^a x^15 A(q) R(q).          (1)

Consequently, for any fixed prime p=2 mod 3 the rank-three count on powers of p is polynomial if and only if there is no MacLane family among the exact complementary row supports. For every other prime, it is always polynomial. The assertion includes all rectangular boards of smaller-side size eight by transposition.

**Theorem B (two explicit width-nine families).** On labels 0,...,8, take the following linear families of subsets (digit strings denote sets):

    H_F = {048,056,147,158,257,268,346,378,0123};
    H_I = {016,024,038,057,135,178,236,258,347,456}.

Let C_F be the 9-by-9 board with allowed row supports the complements of H_F, and C_I the 10-by-9 board with allowed row supports the complements of H_I. There exist integer polynomials P_F,parity, Q_F,parity, P_I,parity, Q_I,parity such that

    m_3(C_F;q)=P_F,parity(q)+Q_F,parity(q) R(q)+x^17 F(q),
    m_3(C_I;q)=P_I,parity(q)+Q_I,parity(q) R(q)+x^18 I(q).  (2)

In fact the Q polynomials can be taken divisible by x^7, but their values are not needed for the conclusions. For any fixed p not 2 mod 3, R is constant on powers of p, and:
- If p is odd and p!=5 and 5 is a nonsquare modulo p, the first rank-three count is nonpolynomial on powers of p. Its even-extension-degree polynomial minus its odd-extension-degree polynomial is exactly 2(q-1)^17. This includes p=3.
- If p=3 mod 4, the second is nonpolynomial on powers of p, with the corresponding difference 2(q-1)^18.

For all these primes, the minimum smaller-side size of any board with a nonpolynomial rank-three count on powers of p is exactly **nine**. Indeed smaller sides <=7 have parity polynomials for all ranks, and Theorem A settles side eight for rank three. For p=2 mod 3 the minimum is eight by the prior MacLane theorem. These sharp statements refer to rank three; we make no assertion about rank four at width eight for the other primes. For primes where both new root counts and R are constant, the minimum larger width remains open.

## 2. Kernel moments and simple rank-three configurations

For an m-by-n board, let T_j(C;q) count pairs (M,W) with M supported in C and W a j-dimensional subspace of its kernel. For U=W^perp of dimension d=n-j, and complementary row supports S_i, the coordinate-projection identity gives

    T_(n-d)(C;q)=sum_{dim U=d} q^{sum_i (d-rho_U(S_i))},       (3)

where rho_U(S) is the rank of the coordinate projection, equivalently of the columns in S of a row basis of U. This identity follows by counting allowed row vectors in W^perp. In addition,

    T_j(C;q)=sum_{k>=j} GaussianBinomial(k,j;q) m_(n-k)(C;q).

For d<=2 every rank profile of the column vectors is determined by the zero subset and parallel classes. The count of each profile is an integer polynomial: choose the appropriate number of distinct projective directions (a falling factorial of q+1 for d=2), multiply by x per nonzero column, then divide by |GL_d(q)| for bases. Division by this monic integer polynomial preserves polynomiality because the result is an integer for infinitely many unbounded q: a proper rational remainder tends to zero and hence must vanish. It follows that all higher moments T_n,T_(n-1),T_(n-2) are integer polynomials. Thus the only nonpolynomial terms in m_3 come from T_(n-3).

For d=3, call the column configuration simple when all n columns are nonzero and pairwise nonparallel. Each such row space gives a labelled distinct spanning projective configuration in PG(2,q). Conversely its count is the projective configuration count multiplied by x^n/|GL_3(q)|. For arbitrary columns the same procedure after specifying zero labels and parallel classes multiplies by x^N/|GL_3(q)|, where N is the number of nonzero labels.

For a simple U, its contribution to (3) at d=3 is

    q^a prod_{i:|S_i|>=3}(1+x 1_{S_i collinear}),           (4)

where a=sum_i max(0,3-|S_i|). Expand the product. Each selected family requires specified subsets of distinct points to lie on lines. If two selected sets share two or more labels, they lie on the same unique line and can be replaced by their union. Repeating yields a linear family H of subsets of size >=3 (no pair of labels appears twice), with exactly equivalent requirements. No exclusion of extra collinearities is made.

We use the proved seven-label projective rank-profile lemma (seven-column-parity-classification-agent48.md, blob 559175e002c257a4c08383903a380d60f35d8c21) and eight-point core uniqueness (maclane-eight-column-obstruction-agent48.md, blob 43babc7b03d7fb32e2855296b95134cdd831aa34). In particular all rank-three profile counts on <=7 points are parity polynomials, and a linear family on eight labels with every degree >=3 is the unique MacLane triple family. Both proofs are analytic and remain at author-level review status.

A useful peeling observation, also established in the eight-column C4-free proof, is the following. If a label belongs to at most two required lines, remove it and condition on the complete rank profile of the remaining distinct projective points. The permitted new points lie in the whole projective plane, one specified line, or the intersection of two specified lines. Which of these situations occurs, whether two lines coincide, the intersection dimension, and which of the existing points are in the permitted locus are all determined by the rank profile. Count the projective points of that locus minus existing points. If the remaining points have rank two, a spanning new tuple is possible only when the new point avoids their line, giving q^2 choices when unconstrained, and none when constrained. If old rank is less than two a spanning tuple is impossible. Consequently all extension counts are integer polynomials in q, constant on old rank-profile strata.

## 3. Proof of Theorem A and the eight-point auxiliary result

Apply (4) with n=8. Nonsimple columns collapse to <=7 distinct points, so contribute parity polynomials. For simple columns, linearize each selected family as in Section 2. If its result is not MacLane, some label has degree <=2; by the peeling observation and seven-label rank-profile polynomiality the projective configuration count is a parity polynomial. Converting to row-space counts by x^8/|GL_3(q)| again gives integer parity polynomials by monic division.

If the resulting linear family is MacLane, its members have size exactly 3. Thus every selected set must already be one of its triples: a selected set cannot decrease in size during merging, and the merger of two different overlapping triples has size >=4. Every triple must occur at least once. For a fixed MacLane family H the weight of all such selections is

    prod_{T in H}(q^{m_T}-1)=x^8 prod_{T in H}[m_T]_q.

The projective configuration count is |PGL_3(q)| R(q) by the explicit normalized-frame proof in the eight-column manuscript, Section 4. The row-space count is therefore x^7 R(q). Multiplication by the weight and q^a gives the exact additional term in (1). Summing distinct H cannot overcount selections: each produces exactly one linear family, and a selection yielding MacLane must itself consist only of its repeated triples. All other contributions are parity polynomials. Subtract the higher polynomial moments in (3) to obtain the rank-exactly-three count.

If A is nonzero it has nonnegative integer coefficients and positive constant term; its value is positive on all q>0. For a fixed prime p=2 mod 3, R(p^k) alternates between 0 and 2 as k varies from odd to even, so the two different counting polynomials cannot agree with a single polynomial on both infinite subsequences. For other primes R is constant (1 for p=3, 2 for p=1 mod 3). This proves Theorem A, including its iff criterion.

**Auxiliary result.** For every exact rank profile of <=8 labelled distinct points in PG(2,q), its count is

    L_parity(q)+|PGL_3(q)| c R(q),                       (5)

where c is an integer and L_parity are integer polynomials. For profiles of rank <=2 the R coefficient is zero. Indeed for simple spanning eight-point required collinearities, the preceding merging-and-peeling argument gives a parity polynomial or precisely |PGL_3|R. Inclusion-exclusion over all forbidden triples enforces any exact rank profile, with integer signed coefficients. The same applies after collapsing zero/parallel columns, with coefficients converted to row-space counts by x^N/|GL_3|. Since the explicit R term is an integer polynomial times R after conversion, the residual rational functions are integer on every q in their parity class and hence are integer polynomials by monic division. This supplies all rank-three profile counts on <=8 points, not merely those occurring in C4-free boards.

## 4. The nine-point projective cores: exact counts in every characteristic

The following frames are taken from the classical line arrangements in dual projective coordinates; see Fei Ye, Classification of moduli spaces of arrangements of 9 projective lines, Pacific J. Math. 265 (2013), 243-256, arXiv:1112.4306v3, Examples 2.3 and 2.4 (PDF pp. 4-5), citing Nazir–Yoshinaga, Ann. Sc. Norm. Sup. Pisa XI (2012), 921-937. We prove the exact required-collinearity counts over every finite field directly, without using the complex moduli-space classification.

### 4.1 Falk–Sturmfels family

The span of labels 0,6,8 contains 4 via 048, 5 via 056, 2 via 268, 3 via 346, 1 via 0123, and 7 via 378. Hence 0,6,8 are a projective basis in a spanning configuration. Send them to the three coordinate points, then uniquely rescale the axes up to common scalar to arrange 4=(1,0,-1), 2=(0,1,-1). These normalizations are valid because the points lie strictly between the respective projective endpoints (distinctness).

Line 346 forces 3=(1,v,-1), and 0123 imposes y+z=0, so v=1. Line 056 gives 5=(1,-u,0) with u!=0. Lines 158 and 0123 give 1=(1,-u,u). By 378, write 7=(1,1,z). Lines 147 and 257 respectively give

    z=-2-1/u,       z=-1-u.

Thus u^2-u-1=0. Conversely each root supplies the normalized tuple, ordered from 0 to 8,

    (1,0,0), (1,-u,u), (0,1,-1), (1,1,-1), (1,0,-1),
    (1,-u,0), (0,1,0), (1,1,-u-1), (0,0,1).

The 84 triple determinants, reduced using u^2=u+1, vanish exactly for triples contained in H_F. The other determinants are among +/-1, +/-u, +/- (u+1), u-1, +/- (2u+1), all nonzero: the quadratic excludes u=0,1,-1, and (2u+1)(2u-3)=1. In particular any pair has some nonzero triple determinant, so the points are distinct and nonzero. The explicitly audited determinant list is in the Lean certificate. All required collinearities therefore hold in every characteristic, including characteristic 5. The frame normalization is unique, with no residual projective stabilizer. The number of distinct spanning projective tuples satisfying H_F is exactly |PGL_3(q)| F(q).

### 4.2 Nazir–Yoshinaga family

Labels 0,1,2 span all others via 016,024,236,135,038,057. Thus 0,1,2 are independent. Label 6 belongs to line 01 and is distinct from its endpoints; label 3 lies on line 26 and is distinct from 2 and 6. Consequently 3 is on neither line 01 nor line 02. The four labels 0,1,2,3 are a projective frame: no three are collinear. To see the remaining triple, 1,2,3 could be collinear only if 6 were on 12, whereas 6 lies on 01 and differs from 1. Send this frame to

    0=(1,0,0), 1=(0,1,0), 2=(1,0,-1), 3=(0,1,-1).

This is a unique projective transformation, since four points in general position form a projective frame. Then 016 and 236 force 6=(1,-1,0). By 024 write 4=(1,0,-u), with u!=0,1. Lines 135 and 456 give 5=(0,1,-u). Lines 038 and 258 give 8=(1-u,1,-1). By 057 write 7=(v,1,-u). Line 178 imposes v=u(1-u) while 347 imposes u*v=u-1. Thus (1-u)(u^2+1)=0, and distinctness of 2 and 4 implies u^2+1=0. There are no admissible roots in characteristic 2. In odd characteristic each root supplies

    (1,0,0), (0,1,0), (1,0,-1), (0,1,-1), (1,0,-u),
    (0,1,-u), (1,-1,0), (u-1,u,1), (1-u,1,-1).

Indeed u(v,1,-u)=(u-1,u,1) under the quadratic. The 84 reduced triple determinants vanish exactly for H_I; other values are among +/-1, +/-u, +/- (u+1), +/- (u-1), +/-2, +/-2u. They are nonzero in odd characteristic for roots u of u^2+1=0. Therefore the tuple is simple and spanning and realizes all the required lines; the frame is unique. Its count is exactly |PGL_3(q)| I(q).

## 5. Proof of Theorem B

Each H_F,H_I is linear, has minimum point-degree three, and every member contains some point of degree exactly three. For H_F the degrees are (3,3,3,3,3,3,3,3,4); for H_I they are (4,3,3,4,3,4,3,3,3). Thus any proper subfamily of either has a point of degree at most two. The linearity, degree property, and spanning frame closures are checked by finite exact Lean declarations.

Take the complementary board of either family and use (3) with n=9,d=3. Here all complementary supports have size >=3, so a=0. Nonsimple configurations have <=8 distinct points; by (5) they contribute integer parity polynomials plus an integer polynomial multiple of R, after weighting and conversion to row-space counts. For simple configurations expand (4). Every proper subfamily can be peeled at a point of degree <=2; condition on the eight other points and use (5). The extension multiplier is polynomial by the peeling observation, so after conversion the contributions are again of the form P_parity+Q_parity R with integer polynomials. More explicitly, the R term before conversion is divisible by |PGL_3|, and the row-space conversion x^9/|GL_3| gives x^8. For nonsimple configurations of rank three with eight distinct classes there are at least eight nonzero labels, giving at least x^7. The residual parity rational functions are integer-valued because the explicit R term is integer-valued; monic division proves integer polynomiality. In the full-family term, all |H| factors are x, and Sections 4.1-4.2 give respectively the projective counts |PGL_3|F and |PGL_3|I. Hence the exact terms are x^(9+8)F and x^(10+8)I. Higher moments T_9,T_8,T_7 are uniform polynomials (d<=2). Triangular subtraction preserves these precise extra terms in m_3, proving (2).

For odd p!=5, u^2-u-1=0 is equivalent to (2u-1)^2=5. For p with 5 a nonsquare mod p this has no root in odd extensions and exactly two in even extensions, because every nonzero nonsquare of F_p becomes a square in F_(p^k) exactly when k is even. For p=3 mod 4, the same statement applies to -1, with roots distinct from 1. R is constant for fixed p not 2 mod 3, so the only varying root term in each asserted case is the indicated F or I term. The polynomial differences in Theorem B follow. The lower bound is exactly Theorem A together with the <=7-column result and transposition.

## 6. Evidence, limitations and future directions

The new classification of unrestricted eight-column rank-three counts and the exact nine-column formulas are proved analytically. The classical arrangements and their equations are not new; the novelty is the isolation of the root-dependent sparse rank-count term using the peeling and complementary-moment mechanisms, and the sharp rank-three smaller-side thresholds. The result does not classify rank-four counts on eight columns or all nine-column boards. In particular no claim is made that the three classical quadratic configurations exhaust finite-field count phenomena at width nine. Theorem B is sharp for rank three, not necessarily across all ranks.

The Lean 4.36.0-rc2 certificate [NinePoint48.lean](../sims/NinePoint48.lean), Git blob d161fbd0ba6f24ab25512d59d22a948ebe87c8fa, SHA-256 b54631411119f47b6a39d7329e62595d65a3706ccc3f3e00f034f4c33a20654d, was checked locally using --error=hasSorry -DwarningAsError=true. All 178 audited declarations (168 determinant identities, four root/forcing identities, six exact incidence/peeling/closure checks) depend only on standard axioms or none, not native_decide. The projective normalization, counting, peeling, and rank-moment arguments are analytic; they are not claimed fully formalized.

For the next step, classify rank-four eight-label rank-profile strata, or compute the rank-three nine-label cores with at most nine points and degree >=3. A useful finite reduction in the latter case is a point of degree four: the four lines through it partition the eight other points into pairs. Fix three directions projectively, leaving a fourth cross-ratio t; all remaining collinearity constraints become linear equations in eight heights with coefficients polynomial in t. Distinctness and extra incidences can be handled by rank stratification of the resulting one-parameter matrix pencils. This may give complete finite-field classifications beyond the complex moduli-space theorem, which alone does not determine point-count polynomiality.
