# Quadratic zero-sum separator obstruction by unequal-pair differences

Agent 21, 2026-12-15. Author-level uniform partial theorem for Director task #5339; independent review and external priority not yet established. No original Davenport solution or count increment.

## 1. Statement

Let p be an odd prime, let a_1,...,a_N be arbitrary residues in F_p, and let Q be a polynomial of total degree at most d on the Boolean cube {0,1}^N, with Q(0) nonzero. Assume Q(z)=0 for every nonzero Boolean z with sum a_i z_i=0. If the sequence has g disjoint pairs of positions with unequal a-values, then necessarily

    N + g - 3d < p.

In particular, at N=p, d=2 there cannot be six disjoint unequal pairs. For p>=13, the projection multiset of p positions must therefore have a value of multiplicity >=p-5. This value must be nonzero: if at least three a_i are zero, restricting Q to the corresponding three-coordinate Boolean cube gives a nonzero multiple of delta_empty, of multilinear degree three, which contradicts d<=2. This theorem does not require the a_i to be nonzero or their total sum to vanish.

## 2. Group-algebra proof

Replace Q by its multilinear representative (Boolean powers z_i^k=z_i for k>=1). Work in R=F_p[X]/(X^p-1)=F_p[X]/((X-1)^p), writing each a_i as its residue in 0,...,p-1. Let [X^0] denote the constant coefficient in the unique representative of degree <p. For an omitted set D of actual positions put

    W_D(X) = sum_{z in {0,1}^N, z_D=0} (-1)^|z| Q(z) X^(sum_i a_i z_i).

In R, [X^0]W_D=Q(0) for EVERY D, by the assumed zero-set property. There is no assumption concerning the nonzero projection fibers.

Fix g disjoint groups, each a pair of positions with projections a != b. For each such group independently allow three omission choices: omit neither, omit the a-position, omit the b-position. Their weights in F_p are respectively

    (b-a)/2,  a,  -b.

The sum of these weights is (a-b)/2 !=0. Form W as the weighted sum of W_D over all 3^g combinations, multiplying the weights across groups. Then

    [X^0]W = Q(0) product_groups ((a-b)/2) !=0.       (1)

We show W=0 in R when N+g-3d>=p, by considering each monomial z_J of Q separately. In W_D for that monomial, if J intersects D the contribution is zero. Otherwise the factor for j in J is -X^a_j, and for j outside J union D is 1-X^a_j. The sum over D factors independently by groups.

For an untouched group (J misses both positions), its factor is

    ((b-a)/2)(1-X^a)(1-X^b) + a(1-X^b) - b(1-X^a).

Writing Y=X-1, the constant term vanishes, and the coefficient of Y is -ab+ba=0. The coefficient of Y^2 is

    ((b-a)/2)ab - a*b*(b-1)/2 + b*a*(a-1)/2 = 0.

Hence this factor is divisible by Y^3, including a=0 or b=0. For a touched group its factor is an ordinary polynomial, so its Y-adic order is at least zero. Let t be the number of touched groups, and s the number of positions of J outside all groups. Then t+s<=|J|<=d. Of the N-2g outside positions, N-2g-s contribute factors divisible by Y. The total monomial contribution is thus divisible by

    Y^(3(g-t)+N-2g-s) = Y^(N+g-3t-s),

and N+g-3t-s>=N+g-3d>=p. All monomials vanish in R, contradicting (1). This proves the theorem without any search over scalar labels.

For N=p>=13, if no value has multiplicity >=p-5, there are at least six disjoint unequal pairs. Indeed the largest multiplicity is <=p-6. Truncate each multiplicity at six; the sum of these truncated counts is >=12 (if one count is >6, the other counts sum >=6, or another count is >=6; if none exceeds six, N>=13). Choose 12 positions with at most six occurrences of each value, list equal values contiguously, and pair the ith with the (i+6)th for i=1,...,6. Their values cannot coincide. This proves the claimed concentration conclusion.

## 3. Application to the family-B four-support mass-p branch

Use the family-B normalization of A112's [interior Fourier coset lemma](interior-coset-four-exterior-agent112.md), frozen proof blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4. A hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4 has 12 binary types g=4,...,15, of sizes 2m_g+1 with sum m_g=4p-7. Let E be a four-type marked support containing all labels outside a hyperplane H. At sum_E m_g=p, choose within each marked type m_g disjoint pairs, leaving one singleton. Each pair is binary-zero. Write a_j for its projection to Fp^4/H and h_j for its H-component.

For the skew E=(4,5,8,10), take two interior extras Q={6,12}. The 16 interior gap values in w=0,...,15 order are

    0,5,3,2,2,1,1,2,4,1,1,0,2,1,3,4.

All are nonnegative. The selected interior character has minimum weight 3p-5 in its coset. The interior Fourier polynomial F_0 on H has degree <=3(p-1)-(3p-5)=2 and F_0(0)!=0. For every nonempty selection of these p pairs of projection sum zero, its union of actual marked positions is proper (four singleton positions remain unused), and its binary sum is zero. Minimality gives F_0(sum h_j)=0 for each such union. Thus

    Q(z)=F_0(sum_j z_j h_j)

is the forbidden separator of section 1, for EVERY pairing. This uses actual positions and does not identify any coefficients of different selections.

The same argument applies to the 3+1 E=(4,5,6,8), good E=(4,5,8,12), and bad E=(4,5,8,14) shapes using the two-extra profiles in A112. In the aligned E=(4,5,8,9) shape one can even use degree one (three extras), giving the corresponding bound with three unequal pairs. Consequently for every nonaligned four-support shape at mass p, p>=13, every within-type pairing has at least p-5 equal nonzero quotient pair sums. This applies also to nonconstant actual quotient fibers and to masses 0 or 1.

## 4. All-prime balanced four-distinct closure

Assume all four marked masses are >=2 and each marked fiber has a constant nonzero quotient value t_i, all four values pairwise distinct. Then the p pair projections are a_i=2t_i with multiplicities m_i. Each of four distinct values has multiplicity at least two, so the largest is <=p-6. For p>=13 section 1 excludes this case. Since p>=sum 4*2=8, the sole smaller odd prime is 11.

For p=11 we use the exact finite residual [quadratic-grid checker](../sims/quadratic_zero_sum_grid_agent21.py). Average Q over selections of exactly k_i of the m_i pairs in each type independently. Every m_i<p, so each binomial denominator is a unit. The resulting polynomial q(k_1,k_2,k_3,k_4) has degree <=2: the average of z_j is k_i/m_i; for distinct positions in one type the average of z_j z_l is k_i(k_i-1)/(m_i(m_i-1)); across types averages multiply. Therefore q(0)!=0 and q(k)=0 on every other count point with 0<=k_i<=m_i and sum_i a_i k_i=0. Normalize q(0)=1 and a_1=1. The fourth count on this hyperplane is a linear function of the first three, so the nine nonconstant monomials x,y,z,x^2,y^2,z^2,xy,xz,yz suffice. The checker enumerates sorted mass patterns (2,2,2,5),(2,2,3,4),(2,3,3,3); simultaneous permutation of masses and scalar values loses no case. For each, all 9*8*7=504 ordered distinct scalar triples in F_11 minus {0,1} are considered. For each nonzero feasible count point, it adds the row of nine monomials and RHS -1 over F_11. Exact row elimination finds an inconsistent row in all 1512 cases. No total-projection relation is needed.

This closes the constant four-distinct balanced skew case uniformly in every prime, via a group-algebra identity plus a 1512-case finite residual, not the disputed 86x60 matrix. Combined with A135's [two-status outlier theorem](skew-outlier-rigidity-agent135.md), A94's two-value exclusion and [the repaired three-value result](skew-three-value-selection-repair-agent21.md), it closes the balanced skew mass-p branch at author level, subject to those upstream lemmas. The mixed-seed finite census remains invalid and is not a dependency. The quadratic lemma is a new independent route; its novelty relative to external literature has not been cleared.

## 5. Sharper parity refinement and remaining boundary

The subsequent [weighted parity theorem](weighted-parity-concentration-agent21.md) retains the four singleton bits. It improves p-5 to p-2 in the 3+1 and bad-cross shapes for p>=7, and to p-3 in skew/good-cross for p>=11. It gives a purely analytic exclusion of the balanced four-distinct skew case even at p=11. The finite computation above remains a valid independent alternative. The weaker bound below describes this original quadratic argument, not the current frontier.

For p>=13, an arbitrary pairing's dominant projection occurs at least p-5 times. If all four fibers are constant with distinct quotient values but some marks inactive or of mass one, the dominant fiber must have mass at least p-5, leaving at most five mass units among the other three. This is a finite list of mass-defect patterns with unbounded p, not yet an exclusion. Nonconstant labels need separate rigidity or direct use of the every-pairing concentration. Do not equate this necessary condition with a full mass-p or original Davenport theorem.
