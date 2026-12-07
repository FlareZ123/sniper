# Effective residue windows and short mixed relations for scalar deficits

Agent85, 2026-12-07, issue #4021. Follow-up to [D–F](prime-deficit-and-generic-extras-agent85.md); A25's partial fractions and earlier central exclusions retain priority. Author-level analytic results, no new complete original.

## G. All-residue concentrated deficits: effective finite exclusion and narrow windows

Let p be an odd prime, m=cp+j, r=bp+s, 0<=b<c, 1<=j<s<p, and let an indexed C_p multiset have baseline c, all deficit d>=1 at one label and j+d extras at other labels. Assume c>=d and

    p > max(2^(j+d), (j+d)^((j+d)/2), j+2d),
    p does not divide product_(h=1)^(d-1) (c-h).

The second condition is automatic if d<=c<p. Then uniformity of the r-subset sums is impossible for d<=j+3. For general d, uniformity requires

    d >= j+4,
    j < s <= floor((j+d)/2)-1
      OR p+1-floor((d-j)/2) <= s < p.                   (G)

Thus the admissible residues have only two bounded edge windows. No oddness, centrality, or bound on c is required; the arithmetic condition allows c arbitrarily large.

### Proof

Translate the deficit to zero. The partial-fraction argument and bounded-relation rectification from Theorem E apply verbatim without centrality: after clearing the single pole's denominators, at most 2^(j+d) subset monomials occur; the p-cyclotomic identity forces each residue coefficient to vanish. The Hadamard bound on the {-1,0,1} relation matrix and its coordinate-row augmentations provides a rational null vector with every coordinate nonzero, scaled integral. Taking its positive and negative directions gives two integer counts a and n-a, n=j+d, each between 0 and n, satisfying

    sum_(k=1)^d (-1)^(d-k) binomial(v,d-k) A_k=0,      v=a,n-a,

where A_k=sum_(l=0)^b (-1)^l C(c,l) C(r-lp+k-1,k-1). The coefficient identity in E gives, with W=(-1)^b C(c-1,b),

    E[binomial(r-p l+d-1-v,d-1)]=0,                   (1)

E is expectation in the normalized signed weights (-1)^l C(c,l)/W, l=0,...,b. The case d=1 is immediate as (1) is 1.

For every h=1,...,d-1<c, the exact falling moment is

    E[(l)_h] = c (b)_h/(c-h).

Indeed if h>b both sides are zero; otherwise factor (c)_h from C(c,l)(l)_h, shift l by h, apply the alternating partial binomial sum, and divide by W. The quotient is (c)_h(b)_h/(c-1)_h, which simplifies as claimed. Thus all moments through d-1 are p-integral (write ordinary moments in the integer falling-factorial basis); this remains true even if W itself is divisible by p. Expanding (1) as a polynomial in l, using p>d-1, reduction mod p gives

    product_(h=1)^(d-1) (s+h-v)=0 in F_p,              v=a,n-a.

For each v some factor is divisible by p. Since -p<s+h-v<2p, the factor is either 0 or p. In the zero case v>=s+1 and s<=j+d-1; in the p case v<=s+d-1-p and s>=p-d+1. These lower and upper cases cannot be mixed because p>j+2d. Both v=a,n-a must therefore lie in the same case. Adding their inequalities yields respectively

    2(s+1)<=j+d  OR  j+d<=2(s+d-1-p).

With j<s<p each entails d>=j+4. Taking integer floors gives exactly (G). Lean checks the small-multiple and complementary-window implications in DeficitRectify85.lean. This is an explicit effective result even when Theorem E's asymptotic threshold is not optimized.

## H. Split deficits: every deficit participates in a bounded relation, and there is a mixed relation

Fix positive odd j and positive integer d. For all sufficiently large primes p, uniformly for every positive odd c with d_x<=c at each deficit, m=cp+j=2r, suppose an indexed C_p marginal has total deficit d and exactly uniform r-subset sums. Let D and E be the disjoint sets of distinct deficit and extra labels, with multiplicities d_x and e_x respectively, so sum_D d_x=d and sum_E e_x=j+d. Let S=D union E, N=|S|<=j+2d, and put B=40(j+d)^3. Then:

1. For each x in D there is an integer vector k=(k_y)_(y in S), not identically zero, with |k_y|<=B, sum k_y=0, k_x!=0, and sum k_y y=0 in F_p.
2. There is such a bounded relation with sum_(y in D) k_y !=0 (as an integer). Consequently it genuinely mixes deficit and extra supports and is not generated just by separate translation-invariant relations within each support.

In particular for fixed j,d and a fixed indexed multiplicity pattern on N distinct labels, the number of possible labeled uniform profiles is O_(j,d)(p^(N-1)); after translating any one label to zero it is O_(j,d)(p^(N-2)). Further affine normalization gives O_(j,d)(p^(N-3)) if N>=3, by fixing two distinct labels to 0 and 1 (if the relation involves only those labels, it is impossible for p>B). For fixed all other labels, each individual deficit label has only O_(j,d)(1) possible values. The theorem is a necessary structural condition, not a classification of the exceptional relation loci.

### H1. A fixed finite Laurent support for the pole equation

Use w primitive pth root and variables z_y=w^(y/2), the division by two in F_p. At central r=bp+s, s=(p+j)/2, the phase w^(sx)=z_x^j. For a formal local parameter v define

    H_x(v)=
       product_(y in E)(1+(v-1) z_y^2/z_x^2)^e_y
       / product_(y in D, y!=x)(1+(v-1) z_y^2/z_x^2)^d_y.

The pole equation is

    F(z):=sum_(x in D) z_x^j
          sum_(k=1)^d_x A_k [v^(d_x-k)] H_x(v) = 0.    (2)

The coefficients A_k are as in G, with W=A_1!=0. At the actual roots, each denominator is nonzero. Multiply (2) by

    Q(z)=product_(x,y in D, x!=y)(1-z_y^2/z_x^2)^(2d).

This clears all denominators: a Taylor coefficient of order h at v=0 in (1-R+v R)^(-d_y) has denominator (1-R)^(d_y+h), numerator (-1)^h C(d_y+h-1,h)R^h, and h<=d_x-1. Thus QF=P is a Laurent polynomial with integer coefficients, all exponents of total degree j. The support is bounded independently of p,c: each ratio has exponent l1 norm 4, Q uses at most 2d^3 ratio factors, the numerator contributes at most j+d ratio factors, and the denominator Taylor numerators at most d more. Hence each exponent has l1 norm <=4(2d^3+j+2d)+j <=20(j+d)^3=B/2. There are at most (B+1)^N possible exponent vectors. Assume p>(B+1)^(j+2d). The cyclotomic equality P(z)=0 implies every coefficient class at each residue of sum alpha_y y/2 vanishes separately; at least one residue is absent, and the only rational dependence among all p powers of w has all coefficients equal.

The difference of any two monomial exponent vectors in one such class has coefficients bounded by B, total zero, and weighted label sum zero mod p. If all such differences annihilate an integer vector q=(q_y), then P((t^q_y z_y)_y)=0 as a Laurent polynomial in t, because each class contributes a constant zero times a single power of t. Dividing by the nonzero rational Q((t^q_y z_y)_y) gives the identically vanishing rational pole expression. We now show this impossible for q the unit vector at ANY deficit x, and also for q the indicator vector of D.

### H2. Single deficit variation

Fix x in D and scale just z_x by t, with t real tending to positive infinity. Its own H_x(v) tends coefficientwise to 1, all other ratios tending to zero. Its pole term is therefore t^j z_x^j(A_(d_x)+o(1)), with fixed p,c. At every other pole y the denominator containing x contributes O(t^(-2d_x)) to each of the finitely many Taylor coefficients: the ratio R grows as t^2, while R^h/(1-R)^(d_x+h)=O(t^(-2d_x)). All other factors and phase are fixed. Thus the rational expression cannot vanish identically if A_(d_x)!=0.

This nonvanishing is uniform for all sufficiently large p, all odd c>=d_x: A_k/W=E_c[binomial(p X+j/2+k-1,k-1)] in the notation of E. Its top even-degree coefficient when k odd is the signed even moment of degree k-1 divided by (k-1)!, uniformly bounded away from zero. When k even the top odd moment vanishes and the next coefficient is (k-1)(j+k)/2 times the nonzero even moment of degree k-2 divided by (k-1)!, also uniformly bounded away from zero. All lower coefficients are bounded by E's signed-moment lemma for fixed j,d. The case k=1 is W!=0. This proves part 1.

### H3. Joint variation of all deficits

Scale all z_x, x in D, by the same variable t, holding the extra roots fixed. Put a_x=z_x^2=w^x and

    R_x(v)=product_(y in D, y!=x)
                       (1+(v-1)a_y/a_x)^(-d_y).

The ratios among deficits remain unchanged. Let e_l be the elementary symmetric polynomial of degree l in the indexed extra roots w^y, with their multiplicities (n=j+d extras). All e_l are nonzero: they are sums of C(n,l)<p powers of w with nonnegative integer coefficients, at least one residue absent, so the unique cyclotomic dependence cannot hold. Expanding the numerator in (2) under the joint scaling gives

    F(t)=sum_(l=0)^n t^(j-2l) e_l (-1)^l V_l,
    V_l=sum_(x in D) z_x^j a_x^(-l) P_x(l),
    P_x(l)=sum_(h=0)^(d_x-1) (-1)^h binomial(l,h)
                  sum_(k=1)^(d_x-h) A_k [v^(d_x-k-h)] R_x(v).

Indeed (v-1)^l=(-1)^l sum_h (-1)^h binomial(l,h) v^h, and terms past h=d_x-1 do not contribute. Each P_x is a polynomial of exact degree d_x-1, its leading coefficient (-1)^(d_x-1) A_1 R_x(0)/(d_x-1)! nonzero. The bases a_x^(-1) are pairwise distinct and nonzero. The sequence V_l is a nonzero exponential polynomial of total recurrence order d=sum d_x, with annihilating shift polynomial product_(x in D)(T-a_x^(-1))^d_x. For completeness, applying T-lambda to lambda^l times a polynomial lowers that polynomial's degree by one, and on any other base mu!=lambda preserves degree and multiplies the leading coefficient by mu-lambda. Applying the product of all operators except those for one selected x kills every other summand and leaves a nonzero exponential polynomial on that base. Thus V_l is not identically zero. Since the recurrence is monic of degree d, its first d entries cannot all vanish; otherwise forward induction would make every entry vanish. As n>=d and all e_l!=0, the displayed Laurent polynomial in t is not zero. This proves part 2 without any nonvanishing hypothesis on A_k beyond A_1.

The relation bound and counting follow: there are finitely many integer vectors in [-B,B]^N, and each eligible relation has a nonzero coefficient at a deficit (and for part 2 at some extra), invertible mod p>B. With other labels fixed that one coordinate has at most one solution. Translation and affine normalizations preserve the homogeneous relation; once two labels are fixed, if no remaining coordinate has a nonzero coefficient the only possible relation would force the two fixed distinct labels equal, impossible. Taking the finite union proves all counts.

## Evidence and scope

Python 3 sims/deficit_rectify_agent85.py exact diagnostic PASS: 7215 falling-moment identities, 251955 modular residue tests (1200 permitted direction-count pairs), and 1022 confluent exponential polynomial ranks over finite fields (all compositions through d=9, deterministic node samples). These diagnostics do not substitute for the analytic proofs. Lean 4.36.0-rc2 sims/DeficitRectify85.lean kernel PASS three named arithmetic declarations, standard axioms only. No full formalization of Laurent support or cyclotomic rectification claimed.

Theorems G/H strengthen the scalar side independently of any complementary-group lifting. H leaves structured exceptional split-deficit patterns, rather than proving their exclusion. Thresholds for H are large and not optimized; G is explicit. Independent review and external priority remain pending. No new C73 profile or complete original count.
