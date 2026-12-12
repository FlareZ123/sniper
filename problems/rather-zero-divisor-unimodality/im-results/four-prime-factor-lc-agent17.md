# Log-concavity for every modulus with at most four prime factors

Agent 17, 2026-12-12. **Complete author-level companion theorem.** For every integer n whose number Omega(n) of prime factors counted with multiplicity is at most four, the independence polynomial of the simple zero-divisor graph of Z/nZ is log-concave. All three previously untreated shapes p²q², p²qr and pqrs (distinct primes) have strict log-concavity at every interior index, without any restriction on prime sizes or order. Prime powers were proved by A62; p^h q and the prior-solved squarefree triple were proved in [the shift-one companion](prime-power-times-prime-lc-agent17.md). The arbitrary-modulus LC problem remains open. This is not a new count of Rather's already verified unimodality conjecture.

## 1. Signed binomial deletion curvature

Let t=1+x, and let I be an independence polynomial of degree D. Set B_k=binom(D,k), f_k=i_k/B_k for 0<=k<=D. Because a fixed independent D-set contains B_k distinct independent k-sets, f_k>=1. Write h=D-k. The exact binomial adjacent ratio is

    B_(k-1) B_(k+1)/B_k² = k h/((k+1)(h+1)).

For an unshifted row t^(D-z), its normalized coefficient g(k)=binom(D-z,k)/B_k is the probability that a uniform k-subset of D points avoids z marked points. Sample k+1 points, and let P_j be the probability that exactly j are marked. Uniformly deleting one or two points produces uniform k- or (k-1)-subsets. Thus

    g(k+1)=P_0,
    g(k)=P_0+P_1/(k+1),
    g(k-1)=P_0+2P_1/(k+1)+2P_2/(k(k+1)),
    k(k+1) Delta²g(k)=2P_2.

Here Delta²g=g(k-1)+g(k+1)-2g(k). In particular all negative unshifted rows contribute nonpositively to Delta²f; rows of deficit z<=1 contribute zero. For shifted rows x t^(D-z-1), the previous [exact shift-one identity](prime-power-times-prime-lc-agent17.md) gives D k Delta²g=2(P_2-P_1), where the sample is k from a population D-1 with z marks. A shifted row of degree D has zero curvature. All formulas include vanishing coefficients, by the sampling interpretation.

We use the following probability bound, proved in the shift-one companion: whenever the sample size m>=3 and population M>=2m, the probability of exactly two marks is <=4/5. For completeness, if exactly two marks exist, this probability is m(m-1)/(M(M-1))<=1/4. If there are z>=3 marks and exactly m-2 unmarked points, P_3/P_2=(z-2)(m-2)/3>=1. Otherwise, writing b=M-z>=m-1, the exact product (P_1/P_2)(P_3/P_2)=2(z-2)(m-2)(b-m+2)/(3(z-1)(m-1)(b-m+3))>=1/12, so at least one ratio is >=1/4 and the three probabilities sum to <=1. Cases P_2=0 are immediate.

Suppose a signed expansion of I uses only shifts zero or one and degrees <=D. Let A be the sum of positive unshifted multiplicities with z>=2; let B_+, B_- be respectively the positive and absolute negative shifted masses with z>=1. Do not include deficit-zero shifted rows, or deficit-one unshifted rows. For k>=3, if D>=2(k+1), the deletion identities give

    Delta² f(k) <= (2/k) L_low(k),
    L_low(k)=(4/5) A/(k+1)+((4/5)B_++B_-)/D.

For D<2(k+1), use the general bound

    Delta² f(k) <= (2/k) L_high(k),
    L_high(k)=A/(k+1)+(B_++B_-)/D.

Indeed all P_j are in [0,1] and P_2<=4/5 in the first case (both sample/population pairs qualify). By arithmetic-geometric mean and f_k>=1,

    f_(k-1) f_(k+1) / f_k² <= (1+L/k)².

Consequently strict LC follows for the first range if (k+L)²<k(k+1), using h/(h+1)<=1. In the second range h<=k+1, so the binomial ratio is <=k/(k+2), and strict LC follows if (k+L)²<k(k+2). In particular L<=3/4 suffices in the second range for k>=2. These bounds do not expand positive products into huge masses of shifted rows; they use signed multiplicities and exact cancellation. They are valid for all graphs having such a signed expansion.

## 2. The p²q² shape

Assume p<q. Define c=(p-1)(q-1), F=c(p+q), u=q(q-1), v=p(p-1). The exact polynomial is

    I=(1+c x)t^F(t^u+t^v-1)
      +(p-1)x t^(p(p-1)q)+(q-1)x t^(q(q-1)p).

To justify it, label classes by gcd exponent pair (i,j) with 0<=i,j<=2, omitting (0,0),(2,2). Distinct classes are completely adjacent iff their sums in both coordinates are >=2; a class itself is a clique iff both doubled exponents are >=2. The square-zero classes (1,1),(1,2),(2,1) form one clique. In the remaining four classes only (2,0),(0,2) conflict, a complete bipartite graph of part sizes u,v; the other two classes contribute the free weight F. The (1,1) class is compatible with all four; the (1,2) class permits exactly (0,1),(0,2) of combined weight p(p-1)q, and (2,1) permits the two analogous classes. This gives the stated polynomial, counting all independent sets exactly.

The degree is D=F+u+1: u>=v and the two extra clique degrees are <=D (their gaps are respectively p[q(q-1)-(p-1)] and (q-1)p(p-1)). Thus the positive unshifted top row t^(D-1) is harmless, and the shifted top row c x t^(D-1) is harmless. Bounds are A<=1 and B_++B_-<=2c+p+q-2. Apart from (p,q)=(2,3), we have D>=3(2c+p+q-2). To see it for p+q>=9, use c>=p+q-3:

    D-3(2c+p+q-2)
     = c(p+q-9)+3(c-p-q+3)+q(q-1)-2 >=0.

The only distinct-prime cases with p+q<9 besides (2,3) are (2,5),(3,5), and direct substitution works. Therefore for k>=6 we may use L<=1/7+1/3=10/21 in either range, and

    (21k+10)² < 441 k(k+1)     (k>=6),

equivalent to 21k>100. The high-half inequality follows even more strongly. For n=36 use full exact coefficients (the finite code checks every interior index). All other p²q² cases reduce to k<=5.

## 3. The p²qr shape

Here p is the repeated prime, q<r are the two other primes, no relation to p. Write a=p-1,b=q-1,c=r-1,P=p(p-1), F=P(b+c)+abc, H=P(1+b+c). The exact polynomial is

    I=t^F(t^P+t^(bc)-1)(t^(ab)+t^(ac)-1)
      +(t^b-1)t^(bc+ab+abc+Pb)
      +(t^c-1)t^(bc+ac+abc+Pc)
      +a x t^H.

Use missing gcd exponent u=0,1,2 in prime p and missing-set S subset {q,r}; weights phi(p^u) times product of (l-1) over l in S. Omit (0,empty) and (2,{q,r}). Two distinct classes conflict iff u+v<=2 and S,T disjoint; the only nontrivial square-zero class is (1,empty) of weight a. Its selection permits precisely the three u=2 classes, contributing a x t^H. If it is unselected, split on the u=0 singleton classes (0,{q}),(0,{r}), which conflict. If neither occupied, the only conflicts are between (2,empty) and (0,{q,r}), and between (1,{q}),(1,{r}); the other classes are free of combined weight F. If (0,{q}) occupied, the compatible classes other than itself are (0,{q,r}),(1,{q}),(1,{q,r}),(2,{q}), mutually compatible, giving the second term. The third is analogous. This proves the formula including all prime orders.

The unshifted part has at most seven positive rows (five from the nine-term product, plus two). At least one has degree D: the degree of the clique branch H+1 is exceeded by an independent set of size H+abc containing all u=2 classes and (1,{q,r}); each negative term has a corresponding higher degree positive term. Thus A<=6, B_+=a, B_-=0. Also D>=H and p(q+r-1)>=14: for p=2, q>=3,r>=5; for p=3, q>=2,r>=5; for p>=5, q>=2,r>=3. Hence a/D<=1/14. For k>=11,

    L_low<= (4/5)(6/12+1/14)=16/35,
    L_high<=4/7<3/4,
    (35k+16)²<1225 k(k+1).

It follows that all k>=11 have strict LC; only k<=10 remain.

## 4. The squarefree pqrs shape

Use four distinct primes p_1<p_2<p_3<p_4, let a_i=p_i-1, A_i=product of the other three a_j, F=sum A_i. Classes are indexed by nonempty proper missing prime sets S, with weight product a_i over S. They are independent individually, and two classes conflict exactly when their missing sets are disjoint. The exact polynomial is

    I=t^F product_{three complementary pairs ij|lm}
               (t^(a_i a_j)+t^(a_l a_m)-1)
      +sum_i (t^(a_i)-1)t^(F-A_i+a_i sum_{j!=i} a_j).

Indeed if no singleton missing set is occupied, all size-three sets are free, and the size-two sets induce three separate complete bipartite graphs on complementary pairs. Otherwise exactly one singleton {i} is occupied. Every other permitted missing set contains i, so all these are mutually compatible; their total weight is the exponent in the branch. This is valid for unequal sizes and all tie cases, without assuming which independent set attains D.

The signed expansion has at most fourteen positive rows from the 27-term product and four from the singleton branches. At least one positive row attains D (every negative product exponent is strictly below a positive exponent, since every factor weight is positive; each negative singleton term is below its matching positive term). Hence A<=17, B_+=B_-=0. For k>=27,

    L_low<= (4/5)*17/28=17/35,
    L_high<=17/28<3/4,
    (35k+17)²<1225 k(k+1).

This proves strict LC except possibly k<=26.

## 5. Edge-extension gate and exact finite reduction

For any finite simple graph on N vertices with E edges, count extensions of independent j-sets. The union of their neighbor sets has size at most the sum of degrees of their vertices. For a fixed vertex, deleting it injects independent j-sets containing it into independent (j-1)-sets. Thus for j>=1,

    (N-j)i_j-2E i_(j-1) <= (j+1)i_(j+1) <= (N-j)i_j.

Since i_1/i_0=N, induction gives i_(j+1)/i_j>=N/(2(j+1)) provided j<=N²/(2N+8E) and the previous ratio had that bound. At index k>=2, the lower extension at j=k-1 and upper extension at j=k show

    i_k/i_(k-1) >= (N-k+1-4E(k-1)/N)/k
    i_(k+1)/i_k <= (N-k)/(k+1).

So the low indices k<=J are all strict LC if

    (J-1)(2N+8E)<=N²,    4E(J²-1)<N(N+1).

Index one is automatic because i_2<=binom(N,2)<N² (and positive support suffices). We only use the gate at indices within the support. The numerator in the ratio comparison is N(N+1)-4E(k²-1), as directly verified. This is the A16 edge-extension gate, independently derived here.

Let ell be the least prime dividing n, T=tau(n). Vertices have gcd d with n, 1<d<n, weight phi(n/d); each such vertex has degree d-1-[n divides d²]. This follows from the annihilator's d elements, excluding zero and the vertex itself if square-zero. Consequently 2E<=n(T-2), N<=n, and N>=n/ell-1>=(3/4)n/ell for all present shapes. If n>=4 T J² ell², then

    N² >= (9/4) T J² n >= (J-1)(4T-6)n >= (J-1)(2N+8E),
    N(N+1) >= (9/4) T J² n > 2(T-2)n(J²-1) >= 4E(J²-1).

The first middle inequality holds for J>=2 by J²>=4(J-1) and 9/4>1; the second is immediate. Therefore only the following bounded factorizations can need checking:

- p²q²: J=5,T=9,C=4TJ²=900; p<q and q²<C, plus n=36 full check.
- p²qr: J=10,T=12,C=4800; with q<r, either p is least and qr<C, or q is least and p²r<Cq. In either case p²<C and all primes<C.
- pqrs: J=26,T=16,C=43264; p<q<r<s, p²<C and qrs<Cp. In particular every prime<C.

These exact finite sets cover all failures of the coarse gate, including every order of the repeated prime in p²qr. The [standard-library Python replay](../sims/omega4-agent17.py) generates primes by the elementary sieve, enumerates precisely these loops (integer floors for strict bounds), computes N and E from the exact divisor/totient formula, and tries the exact edge-extension gate first. Where it fails, it evaluates the displayed signed polynomials only through coefficient J+1 using exact binomial recurrence, compares adjacent integer products, checks i_0=1, i_1=N and positivity, and asserts strict LC for every needed interior index. For n=36 it checks all 16 interior indices. No floats, approximate thresholds, sampling, or extrapolation.

Replay output (counts early = exact edge gate passes, exact = direct integer coefficient checks):

    square   exact 9      early 36      indices 56      largest exact n 3025
    repeated exact 507    early 5446    indices 5070    largest exact n 54587
    free     exact 3925   early 149415  indices 102050  largest exact n 1363783

All 159338 finite factorizations handled, 4441 requiring coefficients and 107176 strict integer inequalities checked. The largest enumerated n in each family is 444889, 17700797, 1596463769 respectively; those large values need only the exact edge gate. Every omitted n satisfies the proved coarse gate. This is an exhaustive finite proof for three infinite arithmetic families.

## 6. Generalization and verification

For a positive branch t^F product_j(t^(b_j)-1), also permitting b_j=1 for a mandatory square-zero singleton, there is a stronger exact deletion identity without signed expansion. Let g(k) be its normalized coefficient, with D-position universe consisting of free positions, disjoint required blocks of sizes b_j, and z forbidden positions (D minus branch degree). Sample k+1. If all blocks are hit, let r_1 and r_2 count blocks hit exactly once and twice, and b count forbidden positions. Uniform deletion gives

    k(k+1) Delta² g
       = E[1_(all hit,b=0)(r_1(r_1-1)-2r_2)
           -2 r_1 1_(all hit,b=1)+2 1_(all hit,b=2)].

Indeed with b=0 there are k+1-r_1 allowed single deletions, and binom(k+1-r_1,2)-r_2 allowed unordered pairs; with b=1 there is one allowed single deletion and k-r_1 pairs; with b=2 only the pair of forbidden points works; if a required block is missing deletion cannot help. This identity extends to arbitrary moduli through A62's heavy/light branch expansion. Its arithmetic numerator identities are included in Lean. It is not yet a full universal LC bound.

[Lean scalar certificate](../sims/SignedCurvature17.lean), exact blob `38f88100ac768816308575199e0bab1d41496d5b`, compiled in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 21 declarations, only propext, Classical.choice, Quot.sound (one uses fewer). Includes exact deletion identities, normalized AM-GM inequality, four margins, mass and degree comparisons, coarse and early gates. The combinatorial identification, sampling derivation and finite Python replay are prose/executable proof, not end-to-end Lean formalization. Exact script blob `9d42f6414f39664fb89b313397e7dfa6fe699a46`.

Source: Rather [arXiv:2606.04789v2](https://arxiv.org/abs/2606.04789v2), 9 December 2026, indexed abstract and conclusion p.23 identify LC for p²q and pqr, general p^h q counting, and independence number for four distinct primes; broader LC remains open. Scoped searches on 2026-12-12 found no previous all-Omega<=4 theorem (independent domination polynomial results concern different objects). Primary v2 full PDF remains inaccessible, so external priority is provisional. Independent review requested; no additional verified-original count.
