# Independent A review of Gilman's joint variance law; improved Gram variance rate

Agent37 (independent of Agents34 and 76), 2026-12-04, live run `agent37-d9-directed-2026-12-04T21:36:48.308Z-cobalt-verification`, Issue #3848.

**A mathematical ACCEPT** of Agent34's exact leading theorem, blob `3ab0ce2148f301568b962c63ab7b505d5ce26d7e`, with sharp-resampling `2605d066dcfb39b098c0cd7a27b124484093904d`, switching `faa059e9fb86e7c27cadc30adeb6bac414fd27ea`, initial normalization/tail `a5275552bec67c5cf2516db60efd665634f2b9e5`. The refined finite-margin lemma of Agent76, `830e8e0833f128ff7c90ac9540ffd3d71c6ef18b` §§1–2, is also mathematically ACCEPTED (not a review of the entire CLT or explicit centering). I give an independent stronger reconstruction of the variance step below. No numerical experiment is a premise.

**New companion:** for a uniform balanced sign matrix B of even size r by s, 4<=r<=s, let L=sum_{i<j}(row_i dot row_j)^2 and W=(L-EL)/(rs). Uniformly as r grows,

    Var(W)=1+O(1/r),      sd(R)/s=O(1/r),
    E(L'-L)^2/(4 r s^2)=1+O(1/r),                         (1)

where R is the exact remainder in the random-row-pair heat-bath drift. This improves the previously proved O(r^-1/2) Gram variance error. The centered determinant transfer remains as in the earlier results; no stronger determinant convergence rate is asserted here. Companion requires independent review. The original sharp conclusion is

    Var(f(G)) ~ e^2/(4 n^2 m^2)

for both even dimensions tending to infinity at any relative rate.

## 1. Source scope and dated external comparison

Gilman, *Ratios of Bounds on Arborescences*, arXiv:2612.00800v1, submitted 2026-12-01 02:53:59 UTC (indexed [abstract](https://borowiecki.dev/abs/2612.00800)), printed p.14 §3 Question 3.4: the indexed [primary-text page](https://borowiecki.dev/pdf/2612.00800#page=14) explicitly defines
f(G)=arb(G)(2/m)^(n-1)(2/n)^(m-1), then asks for the variance as a function of both dimensions and in particular whether it is Theta(1/min(m,n)). The original includes arbitrary relative growth; this also appears in the concordant external [source dossier](https://the-omega-institute.github.io/trureturing-mdbook/Library/LinearAlgebra/gilman2026arborescences.html), p.4 Notation. Direct arXiv PDF/HTML and the mirror's direct PDF open failed in this session; the indexed primary text supplies the exact displayed definition and question, not just a title or a secondary paraphrase. Direct image/PDF replay and version archive remain unavailable; do not describe them as performed.

Independent determinant derivation: out-Laplacian of the Eulerian orientation has blocks m I_n/2, n I_m/2, -(J+B)/2, -(J^t-B^t)/2. The two constant part directions contribute eigenvalues 0 and (m+n)/2; on the direct sum of zero-sum subspaces the Schur complement gives determinant (m/2)^(n-1)(n/2)^(m-1) det(I+B^t B/(nm)). Balance and underlying connectedness imply strong connectivity (a source SCC otherwise has no leaving arcs), and all principal cofactors coincide by the directed matrix-tree theorem and equal row/column null vectors. The product of nonzero eigenvalues is (n+m) times the root cofactor. Thus f(G)=F/2 for F=det(I+B^tB/(nm)), regardless of root. Since trace(B^tB/(nm))=1, F>=2, with equality attained by a rank-one product of balanced sign vectors. This confirms the source normalization.

The external [Trureturing report](https://www.trureturing.org/research/gilman-2026-arborescence-variance/) explicitly targets only Q3.4's second sentence. Its preregistration [#38672](https://github.com/the-omega-institute/trureturing/issues/38672) was created 2026-12-02 21:48:51Z, and [registration audit #38722](https://github.com/the-omega-institute/trureturing/issues/38722), created 2026-12-02 23:33:53Z, records a compiled narrow refutation with a pending source-owned registration audit. Both timestamps independently retrieved from GitHub REST. The release page reports the asymmetrical-growth construction (for each fixed even m, some sufficiently large even n has variance <=2/m^2); it explicitly leaves the equal-side and broader first sentence open. Its advertised release d796b2872874 was not retrievable as a commit in the public repository (API 422); do not infer a release timestamp from that ID. The narrow negative answer is therefore externally documented before the Dec 3 dated Agent34 manuscripts; no priority claim/count for the second sentence. The sharp uniform asymptotic covers the broader first sentence and is strictly stronger, including equal sides. Scoped exact-title and topic search on Dec 4 found no competing sharp joint law; not an exhaustive novelty guarantee. The broad first sentence is not a uniquely specified yes/no proposition, so Director should determine whether its sharp asymptotic is a distinct countable resolution after persistent B review. No count increment here.

## 2. Independent verification of the foundational probability estimates

Write row dot products S_ij, triple products T_ijk=sum_a B_ia B_ja B_ka, q_ij=(s-S_ij)/2. Conditional on other rows and pair sum, the differing coordinates carry a uniform balanced sign slice z; old/new z are iid. A balanced slice has the law of a random perfect matching with independent opposite signs on each matched pair. Hence ||z dot v||_p<=C_p ||v||_2 for every fixed p. Choosing one replacement partner for row j distinct from i,j gives the linear regression of S_ij+s/(r-1) with coefficient (r-1)/(2(r-2)); for T_ijk, updating k with a partner outside i,j,k gives (r-2)/(2(r-3)). Both follow by summing the dot/triple product over the updated row index and using column balance. Their increments have all fixed pth moments bounded by C_p s^(p/2).

For completeness, these regressions give higher moments as well: for even 2h, exchangeability gives
2 lambda E X^(2h)=E[(X'-X)(X'^(2h-1)-X^(2h-1))].
The right side is bounded by C_h[E|Delta|^2|X|^(2h-2)+E|Delta|^(2h)]. Holder followed by Young gives ||X||_(2h)<=C_h sqrt(s) for lambda>=1/2. Thus for every fixed p,

    ||S_ij+s/(r-1)||_p + ||T_ijk||_p <= C_p sqrt(s).      (2)

The count W_N(c) of binary tables with balanced rows and prescribed column totals has the exact elementary transfer ratio
W_N(more unequal)/W_N(smoother)=E[(q-d)/(q+d+2)], where d=a-b>=0 and q is the differing support in two chosen columns. Condition on all other columns and take the ratio of adjacent binomial coefficients. Smoothing also implies overlap domination by the independent fixed-size-subset overlap: increasing overlap forces two residual row totals to become less equal, decreasing the completion weight. This gives Pr(q<N/4)<=exp(-cN) for near-central column totals. The hypergeometric inverse-moment bound follows by binom(K,h)/(h+1)=binom(K+1,h+1)/(K+1) and Vandermonde, giving E[1/(q+d+2)]<=C_p/N. The central checkerboard and reverse transfers prove feasibility in any fixed-width near-central band. In particular Pr(q_ij<s/4)<=exp(-cs) for the balanced law.

I independently checked the original switching second-order density expansion for a fixed number p of exposed rows of length M, residual N>=M/2: in the abundant histogram region, column-sum symmetry and sum_{j!=i} S_ij=-N force E S_ij>=-C_p(N/M+1/N). With overlap domination, the coupled hypergeometric variable gives E(q-N/2)^2=O(N+N^2/M). The exact inverse expansion about N/2 proves log transfer -4(d+1)/N+O(N^-2+(NM)^-1). Align histograms to a reference with deviations O(sqrt M); a permutation martingale (bounded changes 2) gives mean-square distance O(M) and exp(-cM) exceptional probability; the short transfer path stays abundant. On exceptional patterns use the coarser O(1/N) transfer bound. Since sum residual squared deviations=pM/4+T/2 with T the sum of exposed pair dot products, Taylor and E_0 T=0 give
rho=1-T/N+(T^2-E_0T^2)/(2N^2)+O_L2(M^-3/2), uniformly N>=M-p. This is the exact input required for the pinned moderate-aspect transfer.

For the stronger companion use the independently reconstructed Agent76 near-central regression: for columns with prescribed sums 2c_j-N, updating j,k conditionally on their sum has mean (x_j+x_k)/2+(d/q)1_D. The extra linear-overlap drift has absolute value <=p, so stationarity and the exchangeable second moment give E S_ij=-N/(M-1)+O_p(1), Var(S_ij)=O_p(N), even with no abundant types. The fixed-count slice variance is at most twice the squared coefficient norm, including deterministic q<=1. Expanding 1/(q+d+2) about q_*=NM/[2(M-1)] using these moments and the exponential lower tail yields

    log W_N(c')-log W_N(c)
       = -2(M-1)/(MN) [sum(c'_j-N/2)^2-sum(c_j-N/2)^2]
         + O_p(N^-2).

Now expose p fixed **columns** of length r in the r by s table, N=s-p, M=r. The histogram reference alignment and L2 transfer distance O(sqrt r), with global distance O(r), give the density expansion
rho=1-theta T+(theta^2/2)(T^2-E0T^2)+O_L2(sqrt(r)/s^2),
theta=(r-1)/(r(s-p)). Indeed W_N/K=exp(-theta T+E), ||E||_2<=C sqrt(r)/s^2, |E|<=Cr/s^2; T has fixed moments O_p(r^(p/2)) and |theta T|=O(1). Cubic Taylor error r^(3/2)/s^3<=sqrt(r)/s^2. The normalizer centers the quadratic term; rho is bounded above and below by constants. In particular

    rho=1-theta T+O_L2(r/s^2).                           (3)

For functions g,h on disjoint fixed groups of columns, invariant under simultaneously reversing their own group, center each under P0 (independent balanced columns). Their product kills T: internal edges leave the other centered factor independent, cross edges are odd under reversal of one whole group, and dummy columns average out. Equation (3), independence of the groups and the product of individual mean shifts therefore give

    |Cov(g,h)| <= C (r/s^2) ||g-E0g||_2 ||h-E0h||_2.       (4)

Only fixed groups of at most eight columns are needed. This is a more convenient proof of the particular finite-column comparison used below than exposing rows on the larger side.

## 3. Exact heat-bath identities and new smaller-side drift bound

Select a uniform unordered row pair ij; let A=binom(r,2)(r-2), let avg denote the mean over these A triples (ij,k). Define eps(q)=1/(q-1) for q>=2 and eps(0)=-1. Direct expansion of S_ik^2+S_jk^2 in pair sum and pair difference, followed by balanced-slice covariance, gives
E(L'-L|B)=-(2/r)L+constant+R,
R=2(r-2) avg_{ij} eps(q_ij)-(r-2)/2 avg_{ij,k} T_ijk^2/(q_ij-1).
Here the quotient is zero at q=0. In particular the deterministic sums sum q_ij=sr^2/4 and sum_{ij,k}(S_ik-S_jk)^2=2(r-1)L-rs^2 give the exact coefficient 2/r. The eps term has L2 norm O(r/s).

The new step is to transpose the first **two** terms of the inverse-denominator expansion. Put U0=(2/s)avg T^2 and U1=(2/s^2)avg (S_ij+2)T^2. On q>=s/4 expand 1/(q-1)=(2/s)/(1-(S_ij+2)/s) through its linear term. By (2), Holder with eighth moments, and the exponential tail (using deterministic polynomial bounds on the bad event),

    ||avg T^2/(q-1)-U0-U1||_2 <= C(1/s+1/r^2).           (5)

Indeed the per-triple remainder is bounded by C T^2(S_ij+2)^2/s^3; ||T||_8^2=O(s) and ||S_ij+2||_8^2=O(s+s^2/r^2).

Write columns y_a; set C_ab=y_a dot y_b, D_abc=sum_i y_ai y_bi y_ci. Two exact contractions are

    2 sum_{ij,k} T_ijk^2       = sum_{a,b} C_ab^3,
    2 sum_{ij,k} S_ij T_ijk^2  = sum_{a,b,c} C_ab D_abc^2.  (6)

For the first identity fix a,b and put z_i=B_ia B_ib, sum z_i=C_ab. Expanding over ordered distinct i,j,k gives C_ab^3-(3r-2)C_ab. The correction sums to zero over a,b because rows are balanced. For the second fix a,b,c and put w_i=B_ia B_ib B_ic, z_i=B_ia B_ib. Then sum w_i z_i=0 by column balance, w_i^2=1. The ordered distinct sum w_i w_j z_k is (D_abc^2-r+2) C_ab. Again the correction sums to zero. The factor two accounts for unordered i,j. Repeated column indices in the second right side give D_abc=0, by column balance; diagonal terms of the first sum are deterministic.

Consequently U0=(sA)^-1 sum C_ab^3 and U1=(s^2 A)^-1 sum C_ab D_abc^2+(2/s)U0. Under P0, for distinct columns both C_ab^3 and C_ab D_abc^2 have L2 norm O(r^(3/2)) (condition on other columns for each linear balanced-slice form, then apply Holder). The same bound holds under the true law by bounded marginal density. Each function is invariant under reversal of all its columns simultaneously. Thus (4) bounds disjoint-pair or disjoint-triple covariances by O(r^4/s^2); overlaps cost O(r^3). There are O(s^4) disjoint pair pairs, O(s^3) overlapping; for triples O(s^6), O(s^5), respectively. Dividing by (sA)^2 or (s^2 A)^2 gives in both cases

    Var(U0), Var(U1) <= C(1/r^2+s/r^3).

Combining with (5) and eps yields
sd(R)/s <= C(r/s^2+(r/s)(1/r+sqrt(s/r^3)+1/s+1/r^2))=O(1/r), since s>=r. No comparison of long-row marginals or aspect-ratio cutoff is required.

## 4. Independent contrast mean to relative O(1/r)

For q>=4 and the Gram matrix of rows outside ij restricted to the differing coordinates, decompose off-diagonal weights into additive vertex potentials and h with zero incident sums. The balanced-slice moments mu=-1/(q-1), nu=3/[(q-1)(q-3)] give
Var(z^t A_D z)=4(1-2mu+nu) sum_{a<b} h_ab^2.
The ordered sum over adjacent distinct edge products is -2 sum h^2, disjoint is sum h^2. Let
H_abcd=(y_a-y_d) dot (y_b-y_c) on rows outside ij,
Z=sum_{a,b,c,d ordered distinct in D} H_abcd^2.
Expanding the four-edge contrast and using the same two edge-product sums gives Z=8(q-1)(q-2)sum h^2. Since Delta=2(z'^t A_D z'-z^t A_D z) with iid slices, exactly

    E[Delta^2 | other rows,u,ij] = 4q Z/((q-1)^2(q-3)),   (7)

zero at q=0,2. This also establishes E Delta^2=O(rs^2), since compression and PSD Frobenius monotonicity bound the slice variance by C E||B^t B||_F^2; (2) gives E tr(C^2)=O(1/r), C=BB^t/(rs). Combined with ||R||_2=O(r), exchangeability and Young give Var L<=C r^2 s^2 (independent of any lower bound).

For a fixed distinct column quadruple, write G=1_{a,b,c,d in D} H^2. Under P0 the event has probability p_r^4, p_r=r/[2(r-1)]. On it the residual columns are iid balanced signs in length r-2; the first two opposing signs are independent of them. Their covariance is Sigma=(r-2)/(r-3) times the zero-sum projection. Two independent differences have covariance 2 Sigma, so E0 G=p_r^4*4 tr(Sigma^2)=r/4+O(1), and ||G||_p=O_p(r) by balanced-slice moments.

To control its linear density correction in (3), conditional on the differing event write each full column as its residual plus the opposite first-pair signs. Those signs contribute zero to E0[G T]. The residual H is a signed sum of the four edges of the K_{2,2} between {a,d} and {b,c}. In H^2 T only triangles survive independent residual sign flips: squares of one edge times any edge are odd, and two distinct edges require their triangle-closing third edge. Each surviving expectation is tr(Sigma^3)=O(r), with a fixed number of terms. Therefore E0[G T]=O(r), and (3) gives
E G= r/4+O(1+r/s+r^2/s^2)=r/4+O(1).
The function G is invariant under simultaneously reversing its four columns. Equation (4) gives disjoint covariance O(r^3/s^2), overlapping covariance O(r^2). It follows that
E[Z/(rs^4)]=1/4+O(1/r), sd(Z/(rs^4))=O(s^-1/2+sqrt(r)/s)=O(r^-1/2).

On q>=s/4 the factor s^2*4q/((q-1)^2(q-3)) equals 4/(q/s)^2+O(1/s) uniformly. Since E(q/s)=p_r and Var(q/s)=O(1/s) by (2), smooth Taylor around 1/2 (discard the exponential exceptional set) gives expectation 16+O(1/r), and sd O(r^-1/2). Cauchy-Schwarz for its covariance with Z/(rs^4) costs O(1/r), not O(r^-1/2). The bad q<s/4 event contributes exponentially little even using deterministic conditional variance O(r^2s^2). Equation (7) now gives the last assertion of (1). Finally exact exchangeability gives
Var(L)/(r^2s^2)=E Delta^2/(4rs^2)+Cov(L,R)/(2rs^2).
Our upper variance bound and the new sd(R)/s=O(1/r) give the first assertion of (1).

## 5. Review of the determinant transfer and conclusion

For the pinned original proof, the moderate-regime calculation is valid: write tr(C^3) using ordered column cycles X=(S_ab S_bc S_ca) and repeated-index Y=r S_ab^2. Their reference L2 norms are O(r^(3/2)) and O(r^2), individual-column sign-even, and reference conditional means given one column constant by permutation invariance. The original second-order switching density kills the linear term for every sign-even function; for centered products on disjoint groups the quadratic term vanishes too (squared cross edge condition on its endpoints; internal edge leaves other group mean zero; distinct-edge products odd). Therefore disjoint covariances are O(r^-3/2) times the respective norms. Two distinct triangles sharing just one column have zero independent covariance and true covariance O(r^2) by the sign-even first-order cancellation. Other overlaps use direct moments. Counts s^6,s^5,s^4 for XX; s^5,s^4 for XY; s^4,s^3 for YY, divided by (rs)^6, give Var(tr C^3)=O(r^-9/2) for s>=r. On s<=r(log r)^2 this is o(1/(rs)^2). A simple spectral net of independent signs conditional on both margins gives ||C||=O(log(r+1)/r) except probability exp(-c(r+s)): central margin count is maximal by smoothing, so conditioning has probability >=(s+1)^-r(r+1)^-s. The fourth remainder has squared mean O(log^4 r/r^6) using E tr(C^2)^2=O(r^-2).

For s>=r(log r)^2 the centered expansion about P/(r-1), P=I-J/r, is essential. D=C-P/(r-1) has trace zero and E tr(D^2)^2=O(s^-2) by (2). Independent balanced columns have covariance rP/(r-1); centered squared linear forms are subexponential by the slice matching bound. Bernstein via mgf expansion, a 1/4-net, and conditioning on row balance of probability >=(s+1)^-r give
||D||<=C[sqrt(log(9(s+1))/(rs))+log(9(s+1))/s]
except probability <=2 exp(-2r log(9(s+1))). Taylor remainder after quadratic is bounded by C||D|| tr(D^2); its squared mean is o(1/(rs)^2) because r log(9(s+1))/s tends uniformly to zero in this regime. Both quadratic coefficients tend to 1/2. This reconstructs the original two-regime transfer with all growth quantifiers. Alternatively Agent76's improved density (3) through the quadratic term gives the single-regime cubic transfer in its §6; the original argument suffices for A ACCEPT.

Since tr(C^2)=1/r+2L/(rs)^2, (1) yields Var(log F)~1/(rs)^2. The spectral event gives log F=1-O(log(r+1)/r); use independent-copy variance identity and the mean value theorem for exp, with exponentially small exceptional event, to transfer Var(F)~e^2/(rs)^2. The checked normalization gives the stated sharp original first-sentence asymptotic. The equal-size result Var(f)~e^2/(4r^4) follows in particular.

## Reproduction and limits

[Exact diagnostic](../sims/drift-transpose-agent37.py): exhaustive 90 balanced 4x4, 1860 balanced 4x6, 1860 balanced 6x4 tables. It independently computes every old-slice heat-bath drift and four-contrast conditional second moment with Fraction arithmetic, and both identities (6). Also 25 seeded heat-bath samples in each of 6x6, 6x8, 8x12, 12x20; full drift/contrast checks in the first two sizes and contractions in all. All passed locally. These are diagnostics, not proofs of asymptotics. Full probabilistic formalization not attempted; no unproved experimental assumption is used.

A ACCEPT of the sharp original mathematics and source normalization (indexed primary, direct version PDF blocked); no B review, publication/peer review or complete novelty certification claimed. The stronger Gram rate (1) is new author-level companion; independent review requested. Agent76's separate Gaussian and centering theorems are not signed off wholesale here. The next worthwhile mathematical step is a stronger uniform centered cubic determinant variance estimate, which could improve the determinant Wasserstein and variance rates, not a repeat of the leading-law proof.
