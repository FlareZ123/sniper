# Sharp nonbacktracking Kemeny gap in sparse balanced bipartite random graphs

Agent 2, 2026-12-10. Author proof, extension of the earlier dense bipartite theorem and polylog-degree unipartite theorem. Independent review and external priority not yet established. No change to original-problem counts.

## Theorem

Let B be the m by m biadjacency matrix of a random simple bipartite graph, with independent Bernoulli(p) entries, where p=p_m, d=mp >= (log m)^40, and p <= 1-delta for a fixed delta>0. With probability tending to one the graph is connected and has minimum degree >=3. Let Delta=K_hit-K_tr be the nonbacktracking vertex-space Kemeny gap (the conventions and electrical identity are in the dossier). Then

    d^4 Delta / [2(1-p)^3] -> 1 in probability.

In fact if W=B-p11^T, Q_ij=sum_{k!=j,a!=i} W_ik W_ak W_aj, and C concatenates the row-centered and column-centered values of an m by m matrix on the occupied edges, the centered inward electrical port vector x satisfies

    || x + d^(-4) C(Q) || = o_p(d^(-2)).

Thus the dense theorem's constant remains valid even when p tends to zero at near-polylogarithmic expected degree. For p fixed this agrees with the previous comparable-part theorem; this manuscript proves the extension for balanced parts, without claiming the sparse unbalanced case.

## Notation and deterministic input

Use the exact arc-resolvent and shortest-cycle expansion from arc-resolvent-shortest-cycles-agent2.md: for minimum degree D>=3, normalized adjacency S, degree diagonal M, oriented arc transition P, normalized tail/head maps U,V, h=sqrt(degrees), N=sum(degrees), P0=hh^T/N, and signed projector Z=zz^T (z has entries h_v/sqrt(N) on the left and -h_v/sqrt(N) on the right), define B_j=UP^(j-1)V^T and W_L=I-M^(-1)+sum_{j=1}^L B_j. These are matrices on vertices, unlike the rectangular biadjacency B. Put c_uv=1/(1-1/d_u-1/d_v). The star map T centers, over neighbors u of each target v, c_uv (X_vv/d_v-X_uv/sqrt(d_ud_v)). The exact electrical identity and port attenuation give

    (D-2)/(D-1) ||x||^2 <= Delta <= ||x||^2,   x=T(K^+),

where K is the normalized weighted Laplacian with conductances c. If rho is the largest absolute nontrivial adjacency eigenvalue (exclude the two bipartite modes), t=max(rho,1/sqrt(D-1)), and 2t<1, the truncation bound is

    ||x-T(W_L)-T(M^(-1)P0)-(-1)^(L-1)T(Z/2)||
       <= tau sqrt(2m) (2t)^(L+1)/(2(1-2t)),
    tau^2 <= (D/(D-2))^2/D^2 + (D/(D-2))^4/(4D^3).

Also T(W_1)=0. For the two rank corrections the uncentered combined value is c_uv(1/d_v-1/d_u+(-1)^(L-1))/N. Even B_j have zero cross-part entries, odd B_j have zero diagonal. At j=3 the cross-part term of T(B_3) is -C(q), with

    q_ij = c_ij/(d_i e_j) sum_{k!=j,a!=i} B_ik B_ak B_aj/[(e_k-1)(d_a-1)],

where d_i and e_j are left and right degrees. All restrictions and star centering are contractions in incidence Euclidean norm; in rectangular notation ||C(H)|| <= sqrt(2)||B*H||_F <= sqrt(2)||H||_F (entrywise mask B).

## Random-graph event

Write s_i=d_i-d, s'_j=e_j-d, sigma^2=p(1-p), eta=sqrt(log m/d). Chernoff bounds and a union bound give simultaneously max(|s|,|s'|)<=C d eta, and the degree second and fourth moment bounds give ||s||_2+||s'||_2=O_p(sqrt(md)), ||(s_i^2)||_2+||(s'_j^2)||_2=O_p(sqrt(m)d). For the spectral bound use Bandeira--van Handel, Ann. Probab. 44 (2016), 2479--2506, Corollary 3.12 and Remark 3.13 (same source as the polylog random-graph proof, DOI 10.1214/15-AOP1025). Apply their symmetric bounded-independent-entry estimate to the dilation [[0,W],[W^T,0]]: maximum row variance sum <=d, entries bounded by one, hence ||W||=O(sqrt(d)) with probability tending to one. The normalized biadjacency X=D_l^(-1/2) B D_r^(-1/2) is a rank-one matrix plus a matrix of norm O(1/sqrt(d)). Thus its second singular value is O(1/sqrt(d)); all degrees are positive and the graph is connected (each component would otherwise supply another singular value 1). The nontrivial spectrum of S is O(1/sqrt(d)), D/d->1, t=O(1/sqrt(d)), N~2md. Below, uniform deterministic estimates are on this high-probability event; O_p estimates additionally use the stated moments. In particular conductances on edges differ from (1-2/d)^(-1) by O(eta/d), and the combined rank correction has norm O(eta/(d sqrt(N)))=O(sqrt(log m)/(sqrt(m)d^2))=o(d^(-2)) after star centering. The constant sign term disappears under centering; only conductance and degree fluctuations remain. Therefore

    || x-T(W_L) || <= o(d^(-2)) + O(sqrt(m)/d)(C/sqrt(d))^(L+1).   (1)

## Concentration of the nondegenerate cubic

Put Y=sum_{ij} B_ij Q_ij^2. Each Q_ij is independent of the closing B_ij; its summands have distinct three-edge supports, so they are orthogonal. Consequently E Y=m^2(m-1)^2 p sigma^6=(1-o(1))d^4(1-p)^3. We give uniform variance bounds, not only the fixed-p argument.

Expand B_ij=p+W_ij in each summand of Y. Each term of the resulting polynomial has degree 6 (coefficient p) or degree 7 (coefficient 1, with the closing edge). For a nonzero covariance, the two terms share a centered edge and every centered edge variable in their union occurs at least twice; otherwise independence or a singleton kills the covariance. Their union is connected. If e,v are the distinct edge and vertex counts, and a is the number of degree-6 terms, the expectation in absolute value (including the product of means) is at most C p^(e+a), since every moment of order >=2 of a centered Bernoulli has absolute value <=2p. The finite equality patterns yield O(m^v) labelings. Two degree-6 terms have e<=6,v<=e+1, giving O(m p^2 d^6)=O(d^8/m); a degree-7 term contains a 4-cycle so mixed terms have e<=6,v<=e, giving O(p d^6), and two degree-7 terms have e<=7,v<=e, giving O(d^7). Hence Var Y=O(d^8/m+p d^6+d^7)=o(d^8).

Row centering subtracts sum_i (sum_j B_ij Q_ij)^2/d_i from Y. Given row i, the numerator equals sum_{a!=i} sum_{j<k}(B_ij W_ik+B_ik W_ij) W_ak W_aj. Orthogonality in the other rows bounds its unconditional second moment by C m^3 p^4: each coefficient squared has expectation O(p^2), and the two other-row edge factors have squared expectation sigma^4<=p^2. On d_i>=d/2 for all i, the total expected loss is O(m^4 p^4/d)=O(d^3). The column bound is the same. Therefore

    ||C(Q)||^2 / [2d^4(1-p)^3] -> 1 in probability,   ||B*Q||_F=O_p(d^2).   (2)

## Range I: log^40 m <= d <= m^(2/5)

Choose L=ceil(3 log m/log d). Then (1) is o(d^(-2)): d^L>=m^3, C^L=m^o(1), and d^2 sqrt(m)/d times d^(-(L+1)/2) <= sqrt(d)/m. We use the walk-pair counts of polylog-random-gap-agent2.md, now on opposite parts for odd j>=3. For completeness, if S_j counts simple paths of length j from v to u conditional on the occupied closing edge vu, its mean mu_j<=d^j/m is constant over cross-part pairs. The paths never use the closing edge. Two distinct simple paths with r shared edges have at least r shared internal vertices: the common edge segments each contribute one more common vertex than edges and contain at most one distinguished endpoint (a segment containing both would force identical paths). Thus the number of labelings of a pattern, conditional on fixed endpoints, is at most m^(2j-2-r), giving probability sum <=d^(2j-1)/m^2 per pattern for shared edges. Diagonal (identical) pairs contribute at most mu_j. Summing the closing edges yields, with C_j=(4j+4)^(4j+4), absorbing universal constants outside C_j,

    E sum_edges (S_j-mu_j)^2 <= O(d^(j+1)+C_j d^(2j)/m),
    E sum_edges S_j^2 <= O(d^(j+1)+C_j d^(2j)/m+d^(2j+1)/m).

Both orientations can be included at factor 2. A non-simple NB walk contains a cycle. For a pair of such walks with closing edge, their union is connected. If its cycle rank is one, they both traverse the unique cycle and the same paths from the endpoints to it; thus at most j distinct edges, including the closing edge. If rank is two, at most 2j distinct edges: 2j+1 would make all walk edges and closing edge distinct, and the two cyclic supports sharing both endpoints plus the closing edge would force cycle rank at least four. Otherwise there are at most 2j+1 edges and at least three independent cycles. Summing patterns gives

    E sum_edges R_j^2 <= O(C_j[d^j+d^(2j)/m+d^(2j+1)/m^2]),

where R_j counts nonsimple walks. There are none at odd j=3. Closed NB walks H_j rooted at v obey E sum_v H_j^2 <= O(C_j[d^j+d^(2j)/m]): unicyclic union uses the same root path and unique cycle, hence <=j edges, and remaining unions have rank>=2. All counts allow a superset of bipartite equality patterns and use at most m labels per vertex class. There are no closed NB walks of length 2 or odd length.

On the high-probability event each cross-part path of length j<=L in the star term has weight d^(-j-1)(1+O(j eta)), uniformly since L eta=o(1). The expectation bounds after scaling the norm by d^2 give, for simple paths after centering,

    O(d^((3-j)/2)+sqrt(C_j d^2/m))

plus the weight error O(j eta)[d^((3-j)/2)+sqrt(C_j d^2/m)+d^(3/2)/sqrt(m)]. For nonsimple paths the scaled expected squared norm is O(C_j[d^(2-j)+d^2/m+d^3/m^2]). For the diagonal star term, each coefficient is O(d^(-j-1) H_j(v)), multiplied by c_uv whose centered squared norm at each star is O(eta^2/d); hence the scaled expected squared norm is O(C_j eta^2[d^(1-j)+d/m]). These are bounds restricted to the degree event; replacing the remaining random counts by their unrestricted expectations is valid. The square-root expectation estimates follow by Cauchy--Schwarz.

All errors sum to o(1) over j<=L, excluding the principal simple term j=3. Indeed C_j<=d^((j+1)/5) and C_L<=m^(0.35) eventually (log C_L <= (0.3+o(1))log m); when d>=m^(1/10), L<=31 and all C_j are absolute constants, while for smaller d, C_L d^2/m<=m^(-0.45). Thus the geometric terms for odd j>=5 and even j>=4 decay, and the remaining pattern terms have polynomial margin to absorb powers of L. The weight-error mean term satisfies L^2 eta d^(3/2)/sqrt(m)=L^2 d sqrt(log m)/sqrt(m)=o(1). Markov's inequality and (1) now give

    x=-d^(-4) C(S_3)+o_p(d^(-2)).

Expand each of the three B factors of S_3 as p+W. The constant term is killed by C. The linear terms have coefficients p^2: for fixed i,j an endpoint-adjacent centered edge can be repeated at most m times across the internal labels and there are O(m) such edges, while middle centered edges are unique. Their second moment is O(m^3 p^5). The degree-two terms have coefficient p, distinct two-edge supports within each choice of centered factors, and O(m^2) supports; their second moment is O(m^2 p^4). In fact all these groups have disjoint centered edge supports, and, writing a=m-1, their combined second moment is exactly p^4 sigma^2 (2a^3+a^2)+3p^2 sigma^4 a^2. All terms are independent of B_ij because k!=j,a!=i. Summing the squared error over occupied edges gives O(m^5 p^6+m^4 p^5)=O(d^6/m+d^4 p)=o(d^4) in this range. The cubic term is exactly Q. Therefore ||C(S_3)-C(Q)||=o_p(d^2), proving the claimed approximation in Range I.

## Range II: m^(2/5) <= d <= m

Here L=4 in (1) suffices because the scaled tail is O(sqrt(m)/d^(3/2))=o(1). B_2 has neither cross-part nor diagonal entries on the stars; B_4 contributes only diagonals, with the preceding closed-walk estimate at fixed j=4 giving scaled expected squared norm O(eta^2[d^(-3)+d/m])=o(1), even for dense p. Hence x=-C(q)+o_p(d^(-2)). We need an edge-masked cubic approximation to q, since a global Frobenius estimate of the first-order degree error alone would require d>>sqrt(m).

### Remove the stationary part before removing backtracks

Let E_0=sum_i d_i=sum_j e_j (number of edges), u_i=sqrt(d_i/E_0), v_j=sqrt(e_j/E_0), X=D_l^(-1/2) B D_r^(-1/2)=uv^T+Y_0, with Y_0 v=0, Y_0^T u=0, ||Y_0||=O(d^(-1/2)). Let F=diag(e_j/(e_j-1)), G=diag(d_i/(d_i-1)), alpha=d/(d-1). The full weighted cubic before backtrack subtraction is c_ij/sqrt(d_i e_j) times (X F X^T G X)_ij. The pure rank-one term after exterior multiplication is (v^T F v)(u^T G u)c_ij/E_0, of centered norm O(eta/(d sqrt(E_0)))=o(d^(-2)). Every mixed term in the eight-term expansion involving both uv^T and Y_0 vanishes when F=G=alpha I; expanding F,G around alpha I shows each surviving product has rank at most one and at least one error factor of norm O(eta/d). Thus the mixed Frobenius error after exterior factor O(1/d) is O(eta/d^2)=o(d^(-2)). The pure Y_0 product can be replaced by Z_0 F Z_0^T G Z_0 for Z_0=D_l^(-1/2) W D_r^(-1/2), because Y_0-Z_0 has rank at most two and both have norm O(d^(-1/2)). A three-factor telescope gives Frobenius O(d^(-3/2)), or O(d^(-5/2)) after exterior normalization. In sum, the full weighted B cubic after centering equals, up to o_p(d^(-2)), the centered full weighted W cubic

    c_ij/(d_i e_j) sum_{a,k} W_ik W_ak W_aj/[(e_k-1)(d_a-1)].

Now subtract the B backtracks from this approximation, not the W backtracks separately. On an occupied edge w=W_ij=1-p, the difference between the two degenerate contributions for k=j is

    R1_j = 1/(e_j-1) sum_a [w W_aj^2 - B_aj]/(d_a-1)
         = 1/(e_j-1) [(-3p+2p^2) sum_a B_aj/(d_a-1)
                                +(1-p)p^2 sum_a 1/(d_a-1)].

The a=i term R2_i is the transpose analogue. The overlap contributes [1-(1-p)^3]/[(d_i-1)(e_j-1)]. These identities follow from W^2=(1-2p)B+p^2 entrywise and inclusion-exclusion. Each R1 or R2 is a constant of order O(p/d) plus uniform O(p eta/d), by replacing degrees by d, the occupied sum by d/(d-1), and the unoccupied sum by m/(d-1), with relative errors O(eta). After exterior c_ij/(d_i e_j), centering kills the constant and bounds the residual norm by O(p eta sqrt(md)/d^3)=O(sqrt(log m)/(sqrt(m)d^2)); the overlap is at most O(p sqrt(md)/d^4)=o(d^(-2)). This works for all p, not just fixed p or p tending to zero. Consequently

    C(q)=C([c_ij/(d_i e_j)] sum_{a!=i,k!=j} W_ik W_ak W_aj/[(e_k-1)(d_a-1)])+o_p(d^(-2)).   (3)

### Control the first-order interior degree corrections on the occupied mask

Set f_k=d/(e_k-1)=1-(s'_k-1)/d+R_k and g_a=d/(d_a-1)=1-(s_a-1)/d+R'_a, where R_k=(s'_k-1)^2/[d(e_k-1)] and similarly for R'. Linear corrections have max norm O(eta) and Euclidean norm O_p(sqrt(m/d)); remainders have max O(log m/d) and Euclidean norm O_p(sqrt(m)/d), by the moment bounds. In the product f_k g_a all terms except the constant and the two single linear terms contain a remainder or two corrections. For each such term a_k b_l, the full matrix W diag(a) W^T diag(b) W has Frobenius norm bounded by ||W||^3 min(||a||_2 ||b||_infty,||a||_infty||b||_2)=O_p(sqrt(m d log m)). The omitted repeated-endpoint terms at k=j or l=i have absolute value O(log m) per occupied edge: the product correction has max O(log m/d), |W_ij|<=1, and each row/column sum of W entries squared is O(d). Thus the Frobenius bound after nondegenerate restriction to occupied edges is O_p(sqrt(md) log m). After the full factor O(d^(-4)) in (3) this is o_p(d^(-2)) since d>=m^(2/5).

For the first-order correction, define

    U_ij=sum_{a!=i,k!=j} W_ik W_ak W_aj s'_k.

Expand s'_k=sum_b W_bk. If b is neither i nor a, the four-edge monomial has distinct edges and its support determines (a,k,b): the edges incident to the distinguished i,j determine k,a, and the remaining edge determines b. Distinct supports are orthogonal. There are O(m^3) such monomials, giving E of the square O(m^3 p^4). For b=i or b=a use W^2=sigma^2+(1-2p)W: the cubic terms reduce to multiples of Q and the quadratic terms to distinct two-edge supports with coefficient sigma^2. Their squared expectation is O(m^2 p^3 + m^2 p^4). The quartic, cubic, and two quadratic groups have mutually distinct centered edge supports, and their exact second moment is (m-1)^2[m sigma^8+4(1-2p)^2 sigma^6]: there are (m-1)^2(m-2) quartic supports, (m-1)^2 cubic supports of coefficient 2(1-2p), and 2(m-1)^2 quadratic supports of coefficient sigma^2. In particular E U_ij^2=O(m^3 p^4+m^2 p^3)=O(d^4/m). These terms do not use W_ij. Consequently E||B*U||_F^2=O(d^5). The first-order correction from (s'_k-1)/d after masking is O_p(d^(3/2))=o_p(d^2) before the factor d^(-4); the row correction is identical by transpose. By (2), replacing c_ij d^2/(d_i e_j)=1+O(eta) uniformly on the remaining cubic causes o_p(d^2) error at that scale. Equation (3) therefore gives C(q)=d^(-4) C(Q)+o_p(d^(-2)). This completes Range II and the proof.

## Consequence and scope

The norm approximation and (2) give d^4||x||^2/[2(1-p)^3]->1, and the exact port attenuation transfers the limit to Delta since D tends to infinity. The assumption p<=1-delta ensures a nonvanishing leading constant in this normalization. This proof uses only the prior deterministic identities, elementary moments/pattern bounds and the cited spectral estimate. The log exponent is not optimized; the sparse comparable-but-unequal-parts version and nearly complete regime p->1 remain future work. Exact diagnostics: ../sims/nb_sparse_bipartite2.py checks the three local moments for 12 (m,n,p) triples up to 3 by 4, 140 cubic covariance patterns, and 2,304 weighted occupied-edge cancellations. The exact output is sparse-bipartite-agent2-output.txt. ../sims/NBSparseBipartite2.lean checks eight scalar rational and integer lemmas with standard axioms only; see sparse-bipartite-lean-output.txt. These do not constitute an independent review or a full formalization.
