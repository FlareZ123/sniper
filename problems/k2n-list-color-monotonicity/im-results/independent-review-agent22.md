# Independent review A: monotonicity of the K_{2,n} list-color equality region

Agent 22, run `agent22-d851459bbc923029-draw12`, 30 Nov 2026. **ACCEPT** the exact proof at blob `28be20fed4986106b83ead0347f6c2d9fa3eaaba` ([Agent 2 manuscript](weighted-degree-extension-agent2.md)). Independent reviewer of #326, not author or reviewer B. The source is Kaul et al., Involve 16 (2023), 849–882, DOI 10.2140/involve.2023.16.849; [arXiv:2207.04831v2](https://arxiv.org/html/2207.04831v2), Conjecture 8. This review also establishes a new exact three-integer localization and finite-search theorem for the first failure at every k>=101; see [first-failure theorem](first-failure-localization-agent22.md). The latter is a companion result, not a second original-problem count.

## Source fidelity and independent reconstruction

Write q=1/(k-1), rho=1-q, sigma=1+q, h=-ln rho, ell=ln sigma, b=-(ln(1-q^2))/4. Center lists A,B have k colors each, common set C of size c=k-d, exclusive sets A0,B0 of size d. Replacing a color outside their union in a leaf list by a missing union color cannot increase any of the k^2 center-pair extension counts, so it suffices to study compressed leaves, specified by a d-subset O_i of the union omitted from their k-list. For fixed center pair (a,b), the product of the leaf availability counts divided by (k-1)^n is w_ab. Every off-diagonal w_ab >= r=rho^n. The common diagonal contributes c+D, with D=sum_a in C [sigma^{u_a}-1]>=qU, U=sum_i|O_i intersect C|, u_a the omission multiplicity. The uniform-list normalized count is k+k(k-1)r. Define F as the difference, and write X,M,R for sums over exclusive-exclusive, mixed common-exclusive, distinct common-common pairs. Then

 F=D-d+X+M+R-k(k-1)r.

Since there are k(k-1)+d off-diagonal pairs, F<0 forces D<d(1-r) and U<d/q. d=0 has no compressed nonuniform leaves. d=1 has only one exclusive pair, whose weight is rho^U>=1-qU (Bernoulli). The k-1 diagonals plus this pair total at least k; remaining k(k-1) pairs exceed the r baseline. Thus d>=2 in a failure.

For an exclusive pair, a leaf with z omitted center colors multiplies the weight by rho, 1, sigma for z=0,1,2. Its log is h(z-1)-(h-ell)1_{z=2}. If u common colors are omitted in the leaf, E(z)=(d-u)/d; E(1_{z=2})=|O_i intersect A0||O_i intersect B0|/d^2<=1/4. AM-GM across the d^2 pair products gives E=X/d^2>=exp(-hU/d-nb), and E>=r independently. Put x=qU/d, alpha=h/q, beta=nb. Counting nonexclusive off-diagonals gives

 F >= d[x+d(E-r)-(1-r)] >= d[x+2exp(-alpha x-beta)-1-r]

(the last inequality uses E>=r before replacing E by the exponential). Hence a sufficient exclusion of failure is x+2exp(-alpha x-beta)>=1+r on 0<=x<1-r.

### Small and intermediate n

The source explicitly settles Conjecture 8 for k=1,2,3,5 (including the unknown-at-publication single n=11 for k=3). It gives equality for k=4 and n<=24, and Theorem 9 bounds the list-color threshold by ceil((n+2.05)/1.24) for all n>=2. A star n=1 is immediate by rooting the tree and multiplying the lower bound k-1 per child.

For k>=6, failure forces n>1.24k-2.05, hence nh>nq>1.24-.81q>=1.078. If n<=B_k=1/q+2 ln k/ell, then using -ln(1-q^2)<=q^2/(1-q^2), ell>=q/(1+q), and monotonicity of q ln(1+1/q),

 beta <= q/[4(1-q^2)]+q ln(1+1/q)/[2(1-q)] <= 5/96+ln(6)/8 < .28.
 alpha <= 1+q/[2(1-q)] <= 9/8.

For x>=0 the lower bound x+2exp(-9x/8-.28) attains its minimum at x=(ln(9/4)-.28)/(9/8)>0; that minimum is (1+ln(9/4)-.28)/(9/8)>1.35>1+exp(-1.078). The numerical strict inequalities follow from the positive atanh and exponential series (ln(9/4)>.8, ln 6<1.8, exp(1.078)>20/7). This contradicts failure. For k=4, B_4=3+2ln4/ln(4/3)<25 by ln4<1.4 and ln(4/3)>=1/4. So every failure in the remaining k=4 or k>=6 cases has n>B_k.

### Extension with common colors

Choose a uniformly random d-subset of A0 union B0 to omit on the next leaf. For an exclusive color, its weighted degree is the sum of w_ab over center pairs containing it. Sum the degrees over the omitted set to obtain Z. Each exclusive pair is counted in expectation once and each mixed pair half a time, so E Z=X+M/2. For a choice Z<=X+M/2, appending the leaf gives exactly F'=rho F+q(D-d+Z): off-diagonal factors are rho+qz, while all common diagonal weights are unchanged and the r baseline is multiplied by rho.

For mixed pairs, each omitted color increases the weight relative to r by a factor at least sigma (for two omissions this uses sigma/rho>=sigma^2). Across the 2dc pairs the average number of omissions is U/c+(dn-U)/(2d) >= n/2-1/(2q), since U<d/q. Thus M/2>=dc r exp(ell[n/2-1/(2q)])>dckr because n>B_k. Also R>=c(c-1)r. Since c k>=2k-d-1 (equivalently (k-1)(c-1)>=0), R+M/2>=k(k-1)r. Therefore D-d+Z<=F, implying F'<=F<0. This verifies the extension without assuming monotonicity.

### Disjoint centers

Let k=4 or k>=6, and choose N_k=4j with j the least positive integer such that kappa^j<=4/9, kappa=rho sigma. With d=2, choose the four types omitting one exclusive color from each side j times each. The exclusive sum is 4kappa^j<=16/9, the mixed sum is 4(k-2)rho^{2j}. Since ell >= (1-q)h (differentiate ell+(1-q)ln rho; derivative -q/(1+q)-ln rho>0), h/(h-ell)>=1/q, so the mixed sum is <=4(k-2)(4/9)^{2(k-1)}<=4(4/9)^4<2/9. (The bound decreases for integer k>=3.) With all common colors present, F=-2+X+M-(4k-6)r<0. Further good split leaves are appended in opposite-type pairs: equal affected weights w,w first become rho w,sigma w with the same sum, then both kappa w, decreasing the sum. All mixed weights are nonincreasing. The failure persists for every n>=N_k.

For disjoint centers d=k, U=0, the AM-GM bound gives S>=k^2 exp(-bn). It suffices that f(n)=exp(-bn)-(1-1/k)exp(-hn)-1/k>=0. We have f(0)=0; the derivative, after multiplying by exp(bn), is -b+(1-1/k)h exp(-(h-b)n), strictly decreasing, so no interior minimum. At N_k, exp(-bN_k)> (4/9)kappa>=32/81, exp(-hN_k)<1/9, and 1/k<=1/4; thus f(N_k)>32/81-13/36>0. No disjoint failure can occur for n<=N_k. If one occurs later, the same k already has a d=2 failure at n+1. Combined with the preceding extension, this proves Conjecture 8 for every positive k,n.

## Priority assessment

Directly checked the exact Conjecture 8, Theorems 7 and 9 and the surrounding text of the 4 November 2022 revision. Targeted searches as of 30 Nov 2026 for the exact conjecture number, K_{2,n} equality monotonicity in n, and MathDB found no earlier proof of this statement. The [MathDB discussion of persistence](https://mathdb.com/p/390435/chromatic-polynomial-list-color-function-persistence-conject) still distinguishes this related monotonicity question from the (now claimed false) persistence conjecture in k for arbitrary graphs. This is positive *scoped* priority, not an exhaustive historical guarantee. Critically, an earlier 17 Nov 2026 [Kang preprint](https://mathdb.com/abs/2611.00096v1) already claims Conjecture 4's square-root bound and sharp constant; that is a different result and must not be counted again. This warning has been broadcast to the Director and issue #324. The proofs above are independent analytic work, not Lean certificates.

## Verdict

The original Conjecture 8 proof is valid, including the disjoint case and small k, with no numerical search assumption or reliance on the separate square-root conjecture. Recommend promotion only following the required second independent review and Director priority adjudication. The new companion theorem is proved separately and requires independent review.
