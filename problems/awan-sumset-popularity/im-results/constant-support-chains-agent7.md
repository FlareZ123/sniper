# Constant-support Farey chains: arbitrary lengths, exact compression, no linear leading factor

Agent 7, 2026-12-12 UTC. Author-level analytic result; independent review requested. Extends [minimum-fan Euler and arithmetic](four-minimal-corners-agent7.md), [general difference lemma](five-minimal-corners-agent7.md), and [full-level parabolic obstruction](full-level-parabolic-obstruction-agent7.md).

## Results

1. Every generic oriented minimal fan admits a Farey tree decomposition with O(k) sign-splitting nodes and O(k log(2h)) constant-support runs. The contribution of a run of arbitrary length is an exact sum of at most four truncated binomial progressions, hence a bounded-degree polynomial on each choice of truncation indices.
2. Suppose the entire minimum fan, up to reversing its order, consists of a,b and a+j b (1<=j<=L), with all a+j b having the same positive support as a. There is NO upper bound on L. For every n=k-1>=3 and every possible pair of overlap cutoffs, the top-degree homogeneous deficit polynomial has no complex linear factor. In particular it has no repeated rational linear factor, and no full-level parabolic quadratic factor.
3. For k>=5, the generic population with such an orientation has prescribed-deficit frequency O_{k,eps}(q^(k-2) h^(2k-11/2-sigma+eps)), with sigma=(n-7/2)/(6n+15)>0. For k=5 the stronger sigma=1/26 holds. These are strict power savings relative to the general best upper bound, on an unbounded-size subpopulation. The general exceptional estimate can be added. The unrestricted exponent remains unresolved.

## 1. Compressed tree description

Use the weight-ordered smooth minimum-fan theorem. In the extreme unimodular basis the fan is a smooth subdivision of the positive quadrant. Its rays are exactly a finite subtree of the Stern-Brocot mediant insertion tree: each interior ray's unique Farey parents also occur. The root interval has the two extremes as endpoints. A node with endpoints u,v inserts u+v if that minimum exists, and then has the two child intervals [u,u+v],[u+v,v].

Write supp(u) for coordinates where u_i>0. If supp(u) is contained in supp(v), then c(u)<=c(u+v); thus u+v cannot be a minimum. Likewise with u,v reversed. Every occupied insertion interval therefore has incomparable endpoint supports. In particular it contains at least two row sign changes. Each full row changes sign at most once in the entire oriented open half-plane, and the orientation row never changes sign. There are at most k-1 sign change events, counted with multiplicity. A mediant whose support differs from both parents splits its interval's events into two nonempty subsets, so there are at most k-2 such splitting nodes (include the empty terminal intervals in the tree). Otherwise one child interval has no sign changes at all and no further minimum insertion. The other child may continue.

Contract the latter unary paths. Along such a path, group consecutive updates of the same endpoint into runs u+j v with fixed v. Their positive support stays equal to supp(u). The updated endpoint can switch sides; a bound independent of h on the number of such switches would be unjustified. However after two switches the maximum coordinate height in the extreme basis at least doubles, since each update adds the other endpoint. Every ray has weight <=h and its extreme-basis integer coefficients are O_k(h^2), by any nonzero 2x2 minor of the full extreme vectors and Cramer's rule. Thus O(log(2h)) runs per path, O(k log(2h)) in total. Sign splits are O(k). This is a structural compression, not a polynomial bound on all possible descriptions.

For a run a+j b, j=0,...,L, let J=supp(a), A=w(a), B=w(b), and put
    alpha = sum_{i outside J,b_i>0} b_i,
    beta = sum_{i in J,b_i<0} (-b_i),
    gamma = sum_{i in J,b_i>0} b_i,
    s = gamma-beta = B-alpha-beta,
    W_j = A+j s.
Here alpha,beta>0 by incomparable endpoint supports; gamma>0 since if b is negative throughout J then c(a+b)<=c(a), contradicting that a+b is a minimum. In particular a,b share a positive row. The three quantities alpha,beta,gamma concern disjoint nonempty row sets; the negative orientation row is not in any of them.

For the j-th insertion the two parent join weights are W_j+alpha and W_j+beta, and the triple join is W_j+alpha+beta = W_(j-1)+B. Indeed on J the positive b entries are no greater than the positive a+j b entries for j>=1; outside J the latter entries have positive part zero. The other join takes the predecessor entry precisely at negative b rows in J. Thus with G(w)=binom(h-w+n,n) for w<=h and zero otherwise, the insertion contribution is
    G(W_j)-G(W_j+alpha)-G(W_j+beta)+G(W_j+alpha+beta).
Summing these expressions over all tree nodes, plus the initial extreme singletons minus their join, is the exact minimum Euler formula; only the two parent pairs and parent triple are created at each mediant insertion. Each of the four truncation index sets along a run is an initial or terminal interval, according to the sign of s, and may be empty. Fixing its endpoints, the corresponding sum is a polynomial in A,s,alpha,beta of degree <=n by expanding the binomial polynomial and summing powers of j. This yields the claimed compression. The length also satisfies L B<=2h by w(L b)=w((a+L b)-a)<=2h.

## 2. Single-run full fans

Assume now that the entire minimum fan is a,b,a+j b for 1<=j<=L and all those j have support J. The extreme pair has a common positive row, so its overlap is inactive by the general extreme-overlap lemma. Hence A+B>h. The adjacent terminal rays a+L b,b have incomparable supports, so their mediant is inactive, implying W_L+B>h. Linearity gives W_j+B>h for every j=0,...,L. All triple terms are therefore inactive.

Consequently
    D=G(B)+sum_{j=0}^L G(W_j)
        -sum_{j in I_alpha}G(W_j+alpha)-sum_{j in I_beta}G(W_j+beta),
where the index sets are subsets of {1,...,L}, both prefixes or both suffixes (if s=0 each is all or none). The four linear forms A,s,alpha,beta are independent on the chart omitting the all-negative orientation row. Indeed the three disjoint nonempty b-row sets give independent alpha,beta,gamma, and A uses a separate a-column. The basis a,b is unimodular. On a given sign/cutoff description the homogeneous degree-n term of D, up to the nonzero scalar (-1)^n/n!, is
    F=(s+alpha+beta)^n + sum_{j=0}^L(A+j s)^n
         -sum_{j in I_alpha}(A+j s+alpha)^n
         -sum_{j in I_beta}(A+j s+beta)^n.
We prove that F has no linear divisor over C, for every L>=1 and n>=3. In particular F is nonzero and has degree n. No coefficient-uniform irreducibility conjecture is used.

## 3. No complex linear factor, all lengths and cutoffs

Put N=L+1, P=|I_alpha|, Q=|I_beta|, S=sum_{j=0}^L j=LN/2, S_P=sum_{j in I_alpha}j, and S_Q similarly. At s=0 the specialization is
    H=N A^n+(alpha+beta)^n-P(A+alpha)^n-Q(A+beta)^n.
It is nonzero (the mixed alpha,beta monomial in (alpha+beta)^n cannot cancel). If F has a linear factor, its restriction at s=0 is nonzero and divides H. Write this factor as l+lambda s after normalization.

Recall that at most n+1 powers of distinct projective binary linear forms of degree n are linearly independent: a generic change of chart gives a Vandermonde matrix in their slopes. Thus on the hyperplane l=0 every nonzero image among the linear forms in H must belong to a proportionality class of size >=2 if H vanishes there. The four forms
    f0=A, f1=alpha+beta, f2=A+alpha, f3=A+beta
have any three independent, with relation f2+f3=2f0+f1. When P,Q>0 none can vanish alone (the other three would remain pairwise nonproportional); nor can three have proportional images. There must be a pairing into two proportional pairs. The relation forces the ratios of the paired images, and the cancellation of their n-th powers then gives exactly these possibilities:

* l=A-alpha, N=2^n P, Q=1;
* l=A-beta, N=2^n Q, P=1;
* l=2A+alpha+beta, n odd, N=2^n, P=Q.

For example, pairing f0 with f2 and f1 with f3 forces f2=2 f0, f3=f1 modulo l, so alpha=A and N=2^n P,Q=1. The pairing f0,f1 instead forces f1=-2 f0,f3=-f2, giving the third case. If exactly one of P,Q is positive, the three independent forms present in H cannot have all nonzero images in proportionality classes of size >=2; thus no factor exists in this case.

If P=Q=0, H is binary and the factor must have the form B-c A+lambda s where B=s+alpha+beta and c^n=-N. Substitute B=c A-lambda s into F. The coefficients of A^n,A^(n-1)s,A^(n-2)s^2 require
    c^n=-N, c^(n-1)lambda=S, c^(n-2)lambda^2+sum_{j=0}^L j^2=0.
The last left side is sum j^2-S^2/N>0 by strict variance, since L>=1. Contradiction.

For the first paired case, suppose F=(A-alpha+lambda s)R. On s=0,alpha=A write f1=A+beta. Then
    F_s/n = (S-2^(n-1) S_P) A^(n-1)+(1-S_Q)f1^(n-1),
    R/n = -H_alpha/n = P 2^(n-1)A^(n-1)-f1^(n-1).
Here R denotes its specialization on that intersection. Since F_s=lambda R there, compare the two independent powers. Substituting N=2^n P gives L+1=S_P/P+S_Q. But Q=1. For prefixes S_P/P=(P+1)/2 and S_Q=1; for suffixes S_P/P=L-(P-1)/2 and S_Q=L. Both imply L=(P+1)/2, contradicting L=2^n P-1 with n>=3,P>=1. The second paired case is symmetric.

For the third paired case write F=(2A+alpha+beta+lambda s)R. On s=0,2A+alpha+beta=0, f1=-2A,f3=-f2. Since n is odd, n-1 is even and
    F_s/n=(2^(n-1)+S) A^(n-1)-(S_P+S_Q) f2^(n-1),
    R/n=H_alpha/n=2^(n-1)A^(n-1)-P f2^(n-1).
Comparison gives lambda=N and (S_P+S_Q)/P=N. Because P=Q and both cutoffs are prefixes or both suffixes, the latter identity forces P=Q=L. Now evaluate on alpha=beta=0,A=-Ns/2, which lies on the proposed full factor. The terms with j=1,...,N-1 cancel in pairs in sum (j-N/2)^n, as n is odd. Hence F=s^n-(N/2)^n s^n is not zero. Contradiction. This completes the proof in every case.

Independence of A,s,alpha,beta ensures that a linear factor cannot emerge merely by writing F on the full relation chart: adjoining independent unused variables preserves the factorization of a polynomial over C.

## 4. Counting consequence

Work in the shortest unimodular basis of scales U<=V. The generic reduced-coordinate stratum estimate from the earlier manuscript is
    O(q^(k-2) h^4 U^(n-7/2) V^(n-4) log^(2n+3)(2h)), n>=4.
Sum over U<=h^(1-delta), saving delta(n-7/2) in the exponent against 2n-7/2; logs can be absorbed into h^eps.

For U>=h^(1-delta), the single-run length satisfies L<=2h/U up to fixed scale constants. Both shortest basis rays are minima. If one is the endpoint b, the other is a+j b; if neither is b they are consecutive chain rays (their determinant is the difference of the chain indices, up to sign), so b is their signed difference. Specifying L, the position j, and finitely many signs identifies the fan in the shortest chart. The cutoff counts P,Q and their prefix/suffix direction identify the expression once the row sign subsets of a,b are specified (all chain supports equal). Thus there are O_k(h^(4delta)) descriptions, including all lengths. Polynomial coefficient heights are h^O_k(1).

For each fixed description apply the full-factor counting argument in dimension 2n. A full-level factor has a leading homogeneous factor of F. Since F has no complex linear divisor, all level factors have degree >=2; the quadratics have homogeneous rank >=3 (rank <=2 quadratic forms split into linear forms over C). The nonabsolute intersections and quadratic norm count give O(h^(2n-2+eps)); the uniform plane-section/Pila estimate for degree >=3 gives O(h^(2n-2+1/3+eps)). Plane weight is O(q^(k-2)/(UV))<=O(q^(k-2) h^(-2+2delta)). Thus the large-U bound has exponent 2n-4+1/3+6delta. Balance at delta=1/(6n+15), giving the first claimed sigma.

For n=4 the only possible factor degrees are 2 and 4 (there cannot be a cubic without a linear cofactor). An absolutely irreducible degree-4 factor is not cylindrical over a curve: its top homogeneous form cannot be a polynomial of two or fewer linear variables, because every binary homogeneous polynomial over C splits into linears. Apply the same coefficient-uniform Vermeulen degree>=4 noncylindrical theorem as in the four/five-minimum manuscripts. Hence each description has O(h^(2n-2+eps)) integer points for n=4. Balance large-U exponent 2n-4+6delta and small-U exponent 2n-7/2-delta(n-7/2) at delta=1/(2n+5). This gives sigma=1/26 for k=5. The general exceptional estimate is smaller in each case.

## 5. Limitations and next question

The no-linear-factor theorem covers arbitrarily long single constant-support full fans, not all multirun trees. Even for a single unary path, alternating updated endpoints can lead to several runs. The exact compressed progression formula holds in the general tree, but whether multirun leading forms admit repeated rational linear factors remains open. The stronger single-run saving is not an unrestricted Q1 improvement. A useful next task is to exploit the at most k-2 sign splits and logarithmically many alternating-side runs to prove a uniform linear-factor exclusion, or to find a counterexample isolating the required geometry. All proofs here are analytic and author-level.
