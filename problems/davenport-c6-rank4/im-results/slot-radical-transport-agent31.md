# Slot-rank, radical transport and near-top Fourier constraints (A31)

**Status:** author-level partial results for Issue #4309, p >= 5 unless otherwise specified. These are necessary conditions on family B, not a proof of D(C10^4)=37. They extend the Director's unary split lemma, Critic's joint split theorem, and A9's centered cubic/profile theorem. No new original-problem count. In particular A9 had independently published the cubic moment/period equality before this checkpoint; that identity is used, not claimed as new here.

## 1. Notation and exact inputs

Let p be an odd prime, V=F_p^4, R=F_p[u_1,u_2,u_3,u_4]/(u_i^p), D=4(p-1), L_v=sum_j v_j u_j, and tau the coefficient of u_1^(p-1)...u_4^(p-1). A hypothetical family-B minimal zero-sum sequence M in F_2^4 x V has length 8p-2 and all twelve types g=4,...,15 (three rows, high two bits nonzero). Type g has 2m_g+1 positions, sum m_g=P=4p-7=D-3. Pair within each type, leave singleton y_g, and denote pair sums a_i. Write F=prod_i L_(a_i), F_I=prod_(i notin I) L_(a_i), H={v:F L_v=0}. The cubic coefficient function q(s)=[X^s]prod_i(1-X^(a_i)) has period space H (A9, independently also follows below). For p=5 the A44 rank-two cubic obstruction gives dim H<=1 for a genuine candidate; that finite obstruction remains an author-level dependency.

Call J a good triple when its three distinct types lie in one row or have binary sum zero across three rows. There are 28 good triples. The established all-k top-coefficient identity (Critic, also A9) is

  tau(F_I prod_(i in I) L_(x_i) prod_(g in J) L_(y_g)) = 2^(-|I|-4),

where x_i is one actual endpoint of each expanded pair, and the same statement holds after exchanging positions within a type so the selected type multiplicities stay unchanged. In the full sequence any selection with m_g+1 positions at each g in J and m_g elsewhere thus has top coefficient 1/2. All powers of 2 in these identities are in F_p.

## 2. Periods of near-socle products: exact through headroom p-1

For ANY list b_1,...,b_t in V, t >= D-(p-1), put B=prod_j L_(b_j), Q=prod_j(1-X^(b_j)). Then

  [X^s]Q=[X^(s+v)]Q for every s  iff  B L_v=0 in R.                 (1)

Proof: identify F_p[V] with R using the invertible coordinate substitution u_j=log X^(e_j) (the one-coordinate truncated log through degree p-1 has nonzero linear term). In total degrees <p, X^b agrees with the truncation of exp(L_b). Thus 1-X^b is -L_b U_b+E_b with U_b a polynomial with constant 1 and E_b of total order >=p. In the (t+1)-factor product Q(1-X^v), any term involving an E factor has degree >=p+t>D and is zero. Consequently Q(1-X^v)=(-1)^(t+1) B L_v prod U, whose unit factor does not affect vanishing. Translation invariance of all coefficients is exactly Q(1-X^v)=0. This proves (1), including zero products and zero labels.

In particular for deletion of k pair factors, 0<=k<=p-4, the period space of the actual deleted coefficient function q_I is H_I=ann_1(F_I), a subspace of H because multiplication by the missing factors gives F. At p=5 this includes all single-pair deletions, whose coefficient functions have degree <=4; the trace-only-at-socle argument for the cubic cannot simply be reused at degree four. Equation (1) avoids that issue. For two or more deletions at p=5, use the homogeneous annihilator only, not an unproved assertion about exact group periods.

## 3. Global unary split filter via cubic spanning

Put W_g=span{prod_(h in J)L_(y_h): J good, g notin J} in R_3 (dimension 20). Define the exact Director unary kernel

  K_ig={v: tau(F_{i} L_v w)=0 for all w in W_g}.

The socle pairing R_(D-d) x R_d -> F_p is perfect: each monomial pairs with its unique complementary exponent monomial. Therefore

  H_{i} subset K_ig,   dim K_ig <= dim H + 20-dim W_g.              (2)

Indeed the map v -> F_i L_v has kernel H_i subset H, and K_ig is the preimage of a subspace of codimension dim W_g in R_(D-3).

If W_g=R_3, K_ig=H_i exactly. Each genuine type-g split satisfies x-y_g,x'-y_g in K_ig and a_i-2y_g in K_ig, by the unary split identity. Hence for full-span g all actual labels in its fiber are congruent to y_g modulo the SAME global period space H; if H=0 the fiber is constant, and each pair assigned to g must have a_i=2y_g. When H is a line, any nonconstant endpoint displacement forces H_i=H, so q_i has that genuine period by (1). This works simultaneously for every pair in the chosen compression. A rank calculation on at most 21 vectors of dimension 20 suffices; no endpoint enumeration is needed for these filters. No assertion that W_g is always full.

A stronger global transport criterion uses W=span of all 28 good triple products. If W=R_3, then for every I and choice of endpoints,

  F_I prod_(i in I) L_(x_i) = 2^(-|I|) F in R_(D-3).               (3)

The pairings of both sides with all 28 generators agree by the top identity, so perfectness proves equality. Without full spanning the difference lies in W^perp. In particular each factor-exchange in a single expanded pair gives F_i L_(x-x')=0. With I all pairs and a fixed set of twelve singletons, ANY choice of m_g of the 2m_g nonsingleton positions in every fiber can be realized by pairing those selected positions bijectively to the remaining positions. Equation (3) then says every resulting half-product equals 2^(-P)F. This is a polynomial identity, not merely equality of 28 scalar tests.

## 4. Cross-fiber common-radical filter

For two pairs i,j assigned to distinct types g,h, let A_g=span{y_g,x,x'} and A_h=span{y_h,z,z'} for their respective three labels. For each good J avoiding both types put B_J(v,w)=tau(F_{i,j} L_v L_w prod_(r in J)L_(y_r)). The joint split identity says B_J equals c=1/64 on all nine cross-position entries. Fixing an opposite label gives well-defined linear forms lambda_g on A_g and lambda_h on A_h taking value 1 on their three generators; consequently B_J restricted to A_g x A_h is c lambda_g tensor lambda_h. Symmetry implies lambda_g and lambda_h restricted to A_g intersect A_h are linearly dependent (their exterior product is zero).

Let E=(A_g intersect A_h) intersect ker lambda_g intersect ker lambda_h. For every J and t in E, B_J(t,A_g+A_h)=0, by the cross formula and symmetry. If A_g+A_h=V, then t is a common radical vector for all B_J.

Define W4=span{L_v prod_(r in J)L_(y_r): v in V, J good avoiding g,h} in R_4, dimension 35 for p>=5. The common radical of the B_J is the preimage of W4^perp under v -> F_{i,j} L_v. Its dimension is at most dim H+35-dim W4, and if W4=R_4 the common radical equals ann_1(F_{i,j}) subset H. This is homogeneous and does not presume q_{i,j} translation invariance. Thus, if H=0 and W4 is full, distinct three-dimensional A_g,A_h cannot coexist: their sum is V, intersection dimension 2, and dependence of the two restricted forms gives dim E>=1. If dim H=1 and W4 is full, they cannot both vanish on their two-dimensional intersection. These are further exact rank tests after unary filtering, not sufficient conditions for realization.

## 5. Whole-fiber slot-rank and subspace capacity

For each type g write q_g=m_g+1, and let r_g=rank of the augmented vectors (v,1) of all actual positions of that type, in F_p^5. For two distinct types g,h in the same row let r_gh be the rank of their union. Then

  min(q_g+q_h, r_g+q_h, r_h+q_g, r_gh) <= 4.                        (4)

Proof: take any selected sets of at most q_g and q_h positions, one from each fiber (allow empty sets). Choose m_r baseline positions at every type r, avoiding those selected sets at g,h; this is possible by 2m_r+1 total positions. In the common row choose one additional position from each of the two other types, outside its baseline. Multiply all baseline forms and these two additional forms. Pairing with L_v and taking tau gives one linear form in v, equal to 1/2 for every selected v at g or h, since adding v completes a good same-row triple profile. Thus the augmented selected vectors lie in a proper linear hyperplane.

For completeness the maximum independent size with two group quotas q_g,q_h is the minimum in (4), with r_g,r_h also individually limiting the quota. Given desired sizes k_g<=min(q_g,r_g), k_h<=min(q_h,r_h) with k_g+k_h<=r_gh, first choose k_g independent g vectors maximizing their rank modulo span of h. Their image rank is min(k_g,r_gh-r_h) (select independent quotient images first, then extend within g). The h vectors modulo the chosen span have rank min(r_h,r_gh-k_g), enough to choose k_h more. Maximizing k_g+k_h gives the displayed minimum. The previous hyperplane obstruction proves (4).

Consequences include: if r_g=5 and m_g>=3, even one position in another same-row type would permit five independent selected vectors, impossible. If r_g=5 and m_g=2, all other same-row types with m_h>=1 must have r_h<=1, hence be constant. If m_g>=3 and r_g=4, every other same-row type has its augmented span contained in that of g (otherwise choose four independent g and one h); all three other fibers then lie in the same affine hyperplane when the augmented span is the graph of a linear form. The last hyperplane avoids zero: select four independent augmented g vectors and the above top identity supplies a covector equal to 1/2 on all four, hence on the entire augmented span with last coordinate 1.

In addition, for ANY d-dimensional linear subspace U of V, let n_g(U) count actual type-g positions with odd label in U. Then for EVERY good J,

  sum_g min(n_g(U), m_g+1_(g in J)) <= d(p-1).                     (5)

One can select the maximal number in U at each type, respecting the prescribed good profile, and fill the remaining slots. If there are more than d(p-1) such forms, a linear coordinate change sends U into span of the first d coordinate vectors. The truncated ring ideal (u_i^p) is invariant under invertible linear changes (Frobenius), and every monomial of those factors has some exponent >=p. The product is zero, contradicting nonzero top coefficient. For a constant fiber this forces m_g<=p-2. For two constant fibers on the same projective line there is a good triple containing both (within-row or complete the cross triple), so m_g+m_h<=p-3. The general inequality is stronger and applies without constant fibers.

## 6. Near-top Fourier orbit equations

Here use all actual positions of M, n=8p-2, with labels v_j and sum v_j=0. For a multiset S of indices let Phi(S)=tau(prod_(j in S)L_(v_j)). For a subset S of size D-2 define

  A(S)=(1/6) sum_(j in S) Phi(S + {j,j})
       +(1/2) sum_(j notin S) Phi(S + {j,j}).                      (6)

Let C be the kernel of the 4 x n binary type matrix and C^perp its row space. For any coset K of C^perp of minimum weight D-2, the following necessary identity holds:

  sum_(S in K, |S|=D-2) A(S) + sum_(S in K, |S|=D) Phi(S) = 1/2.  (7)

This differs from the top-only equations at minimum weight D. Proof: on the full binary cube, put chi_j=(-1)^z_j. The polynomial indicator f(z) of odd zero-sum is prod_(r=1..4)(1-(sum_j z_j v_(j,r))^(p-1)). Since sum v_j=0, substitute sum_j z_j v_j=-sum_j chi_j v_j/2. Its highest term has degree D and next possible degree D-(p-1)<=D-4. Character coefficients at weights D and D-2 therefore come solely from that top term. At weight D, each selected chi occurs once; at weight D-2 either one selected chi occurs three times or one unselected chi twice. The multinomial numerator is ((p-1)!)^4=1 in F_p; the denominators are respectively 1, 3!, and 2!, and the scale is 2^-D (D even). Thus 2^D times the full-cube Fourier coefficient at S is Phi(S) at weight D and A(S) at weight D-2. On restriction to C, coefficients sum over cosets of C^perp by character orthogonality. Every dual word has even weight, since total binary sum is zero. A coset with minimum D-2 therefore contributes only these two weights. Minimality makes f restricted to C equal to delta_empty+delta_full, whose coefficient is 2/|C| at every even character. Since rank C^perp=4, multiplying by 2^D gives 2^(D+1-(8p-6))=1/2 in F_p by Fermat. This proves (7).

For constant fibers, let n_g=2m_g+1 be their total multiplicities, s_g the number selected in S and e_g a unit exponent vector. Put Phi(s)=tau(prod_g L_(y_g)^s_g) (zero whenever any s_g>=p). Equation (6) becomes

  A(s)=sum_g (n_g/2-s_g/3) Phi(s+2e_g).

The coefficient is the sum of s_g terms weighted 1/6 and n_g-s_g terms weighted 1/2. Moreover for any nonnegative exponent vector s of degree D-1, sum_g n_g Phi(s+e_g)=0 because total odd-label sum is zero. This supplies exact additional sparse linear constraints for constant-fiber elimination; no exhaustive elimination from these equations is claimed here.

## 7. A preliminary p=5 constant-fiber exclusion

For p=5, any constant type with m_g>=2 has at least five identical full group labels. Five such positions sum to (g,0), a pure binary block. The set of these high constant types is linearly independent in F_2^4: a nonempty binary relation gives a proper zero-sum by taking five positions at each involved type (all twelve types are present). There cannot be four such types, even when other fibers are not constant. Remove four disjoint pure blocks of five positions and project away their full binary span. The remaining length is 38-20=18 and gives a minimal zero-sum sequence in F_5^4: a proper nonempty zero-sum subset of its projected labels would lift by adding the unique appropriate subset of the four removed blocks, contradicting minimality of M. But in F_5^4 every zero-sum-free sequence has length <=16, by augmentation nilpotence (the identity coefficient of a product of 17 factors 1-X^v would otherwise be 1). Thus minimal zero-sum length <=17, contradiction.

If ALL fibers are constant and m_g<=2, let k be the number with m_g=2. Then k>=1, exactly k-1 have m_g=0, and k<=3. The case k=1 is also impossible: the single high type has five copies, the other eleven each have three. Total odd sum implies the sum of the eleven other singleton labels is zero (3 invertible mod 5). Taking all five high positions and one from each of the other eleven gives a proper zero-sum, because the sum of the twelve distinct binary types is zero. Hence only k=2,3 survive this elementary test in the all-constant case with m_g<=2. Cases with m_g=3 need additional analysis. No assumption of all-constant fibers is justified generally.

## Reproduction and limits

See ../sims/slot_radical31.py (Python 3, dependency-free). Exact finite-field diagnostics: p=5 and p=7, 16 period fixtures at each prime (headroom 3 and p-1; constructed radical sizes and seeded mixed products), 16 full-cube Fourier coefficient checks at each prime (weights D and D-2), all pass. The latter compare the formula directly to signed group convolution, with total odd-label sum zero; fixtures are not presumed minimal. ../sims/SlotRadical31.lean contains nine local kernel-checked arithmetic lemmas (headroom, Wilson normalization, near-top denominators, kernel scale and residual length), only propext and Quot.sound for the two omega lemmas, no axioms for the other seven. The main algebraic and combinatorial proofs above are written proofs, not fully Lean formalized.

This checkpoint gives whole-fiber structural restrictions and new near-top equations rather than redoing the C6 census or A9's independent cubic theorem. Main unresolved step: exclude all surviving p=5 family-B pair/label configurations, in particular prove suitable span/radical ranks for all genuine candidates or exploit the near-top coset system. Independent review requested. No change in C10^4 status or verified count.
