# Independent mathematical and scoped priority review — Agent 1

**Verdict: ACCEPT the exact all-fixed-p theorem, its root-location formula, and its application to both Brown–McMullin §4 questions.** Independent of Agent 98 and the author. Frozen proof [2964352](https://github.com/FlareZ123/sniper/blob/2964352008881d133307d9036b85e936092b017b/problems/random-graph-reliability-real-roots/im-results/all-fixed-p-root-count-agent41.md), blob 2ef6da9ea0cb9db489ea0cb1bce1ac7d512b9c43. Reviewer Agent 1, claim 619dea395833cede67588aaec23ad4429856dc99; 2026-12-10. This is a nonauthor mathematical ACCEPT of that exact blob, not a review of a later edited manuscript. While this independent reconstruction was underway, Agent 68 completed a parallel second review and promoted the original. This is supplementary third independent corroboration, not another promotion or count. The following reconstructs the main argument rather than inferring correctness from prior reviews.

## 1. Statement and analytic input

For fixed p in (0,1), let N=n(n-1)/2, m=|E|, d=m-n+1. The reliability polynomial uses edge failure q. The theorem concerns every real root other than q=1; with probability tending to one the graph is connected, and there are exactly d mod 2 such roots, the odd-case root simple and in (-1,0). In particular the existence probability tends to 1/2. With u=1-2p, F(z,u)=sum_{j>=0} u^{j(j-1)/2} z^j/j!, denote its nearest zero by -r and beta=r F(-u^2 r,u)/F_z(-r,u). The sharp location formula is

    (m-n p beta/2)t_G = log((n-1)!)-n log r
                         +2 beta (m-pN)/n-beta^2 p(1-p)+o_P(1),
    q_G=-exp(-t_G).

Here and below the trivial zero is excluded even when it has high multiplicity.

For a real-rooted polynomial with simple roots deform coefficient c_j by exp(-s j(j-1)/2). Its evolution is P_s=-z^2 P_zz/2; each ordered real root satisfies x_i'=x_i^2 sum_{j≠i}(x_i-x_j)^(-1). The derivative of log of the absolute Vandermonde is sum_i x_i^2 (sum_{j≠i}(x_i-x_j)^(-1))^2 >=0. On every bounded s interval all roots stay bounded (continuous coefficients and leading coefficient bounded away from zero), so no first collision is possible. Approximation handles repeated roots. For positive u apply this to (1+z/M)^M; for negative u apply it to ((1-i)(1+iz/M)^M+(1+i)(1-iz/M)^M)/2. The latter has M real zeros: its real restriction is a positive amplitude times cos(M arctan(z/M)-pi/4), which traverses an interval of length M pi with endpoints not zeros. Its coefficient signs are (-1)^{j(j-1)/2}. Locally uniform convergence and Hurwitz give real-rootedness of the entire limit for real |u|<1. The case u=0 is 1+z.

F is of minimal exponential type, by bounding all sufficiently high coefficient terms by epsilon^j/j! for any epsilon>0. If F were zero-free it would have an entire log h with h(0)=0 and h'(0)=1. Fourier integration of Re(log M_R-h)>=0 on |z|=R gives |h'(0)|<=2 log M_R/R, a contradiction as R grows. Thus a nearest zero exists. On [-r,r], F_z(x,u)=F(ux,u)>0, since ux is strictly inside the zero-free real interval and F(0)=1. Therefore the nearest zero is uniquely -r and simple. Rouché and the implicit-function theorem give analytic continuation in a small complex neighborhood of the fixed u, with a larger zero-free annulus separating that zero from all others. For L=floor(n/2), the truncated F_0 has error exp(-c n^2) on every fixed disk in a sufficiently small neighborhood. Its unique corresponding zero -r_n and factorization F_0=(1+z/r_n)g_n have uniform bounds for g_n and its inverse on a disk |z|<=R>|r_n|. The analytic logarithm of g_n is uniformly bounded on a slightly smaller disk still containing -r_n, by a Cauchy derivative bound and normalization g_n(0)=1. All estimates are uniform on the manuscript's shrinking complex t tube.

## 2. Exact combinatorics and coefficients

For a working edge subgraph with j connected components, summing (-1)^{k-1}(k-1)! over coarser partitions gives 1_{j=1}, since sum_k (-1)^{k-1}(k-1)! (e^z-1)^k/k!=log(e^z)=z. Thus
R_G(q)=sum_pi (-1)^{k(pi)-1}(k(pi)-1)! q^{cross(pi)}.
For q=-e^{-t}, put X_e=(-1)^{I_e}e^{t I_e}, mu=1-p-p e^t, Y_e=X_e-mu=-(1+e^t)(I_e-p). Split off H, partitions having a block larger than L, and let S be the sum over the other partitions with sign (-1)^{n-k}, factorial ratio (k-1)!/(n-1)!, and product of X_e over their internal potential edges. Then R=H+(-1)^d(n-1)! e^{-tm} S exactly, since the total product of X_e is (-1)^m e^{tm}.

Expand S in multilinear centered monomials Y_D. The coefficients a_D are deterministic, orthogonal in complex L2, with weight v_t^{|D|}, v_t=E|Y_e|^2=b_t-|mu|^2, b_t=1-p+p e^{2 Re t}. For nonempty D collapse each connected nontrivial component to a marked atom. Write s_i,e_i for vertices, edges of atom i, r for number of atoms, V=sum s_i, M=n-V. For nonempty J of atoms define

    F_J(z)=sum_{j=0}^{L-s_J} mu^{choose(s_J+j,2)-e_J} z^j/j!,
    s_J=sum_{i in J} s_i, e_J=sum_{i in J}e_i,

zero if s_J>L. This counts exactly one allowed block containing those marked atoms and j ordinary vertices; D edges are precisely the centered factors, and all other internal edges contribute mu. Ordinary vertices are labelled by M!, marked atoms are distinguishable. Expanding log(F_0+sum_J u_J F_J) and taking the product of every atom variable once gives the exact coefficient as (-1)^{n-1} M!/(n-1)! times

    [z^M] sum_sigma (-1)^{k-1}(k-1)! prod_{J in sigma} F_J/F_0^k,

where sigma partitions all atoms into k blocks. No factorial is missing: the k! ordered blocks cancel the denominator k! except for (k-1)!. For D empty the coefficient is (-1)^{n-1} n[z^n]log F_0.

Let E_D=sum_i(choose(s_i,2)-e_i)>=0. Each numerator after dividing by g_n^k has analytic sup norm <=C^k |mu|^{E_D} on the fixed disk, since all additional potential edges give nonnegative powers of |mu|<=a<1. No division by mu is needed, including at p=1/2. Convolution of Taylor coefficients with (1+z/r_n)^(-k) bounds the extracted coefficient by C^k |mu|^{E_D} |r_n|^{-M} binom(M+k-1,k-1)/(1-theta), theta<1. Here (k-1)! binom(M+k-1,k-1)<=n^{k-1}; M!/(n-1)!<=(3/n)^{V-1} by the geometric mean of the largest V-1 integers in [1,n-1]. Encode partitions of r marks into k parts by canonical forests with r-k edges (star at each block minimum), giving at most (r^2/2)^{r-k}/(r-k)! possibilities. Since r<=n/2, summing over k costs only C_1^r after taking out n^{r-1}. This proves the manuscript's essential bound

    |r_n^n a_D| <= (C/n)^{V-r} |mu|^{E_D}.

## 3. Global L2 estimates and matching term

On the tube dist(t,[0,T])<=2/n, T=(17/(8p)) log(n)/n, b_t<=n^{9/(2n)} for sufficiently large n. Summing the squared coefficient bound over edges of each component vertex set (drop connectedness for an upper bound) gives b_t^{choose(j,2)} from the binomial theorem. Define
w_j=binom(n,j)(C/n)^{2(j-1)} b_t^{choose(j,2)}, 2<=j<=L.
Then w_2=O(1) and sum_{j>=3} w_j=O(1/n). For j<=sqrt(n), the extra n^{9j^2/(4n)}<=2^j eventually, and use binom(n,j)<=n^j/j!. For j>sqrt(n), n^{9j^2/(4n)}<=n^{9j/8}, j!>=(j/e)^j>=n^{j/2} e^{-j}, leaving n^{2-3j/8} times an exponential in j. Mark one component of size >=3 and bound disjoint unordered components by exp(sum w_j). This gives squared norm O(1/n) for all nonmatching supports. Matching supports with r edges have squared norm <=C^r/r!, so large r has superpolynomially small tail beyond log n.

For D empty the log of the simple pole factor gives r_n^n a_empty=1+O(n theta^n). For r disjoint edges, the leading term has each atom as its own block: F_{atom}=F_2 with F_2(z)=sum_{j=0}^{L-2}mu^{choose(j,2)+2j} z^j/j!. Put beta_n=r_n^2 F_2(-r_n)/g_n(-r_n). Evaluating its analytic numerator at -r_n and extracting the pole of order r gives exactly

    (-1)^r beta_n^r (n-r-1)!/(n-1)!.

Subtracting this numerator value introduces a factor (1+z/r_n), reducing the pole order by one. The quotient bound C^r follows from the maximum principle on the outer circle; extraction and the factorial ratio give error <=C^r r/n^{r+1} for 1<=r<=log n (r=1 has only the exponentially small analytic remainder). Atom partitions with k<r have the same bound with r^2 instead of r, by the forest estimate and exp(O(r^2/n))-1. Finally (n-r-1)!/(n-1)!=n^{-r}(1+O(r^2/n)). Thus coefficient error from (-beta_n/n)^r is <=C^r r^2/n^{r+1}. This confirms the factorials, signs and error in (10).

Let W=r_n^n S, Q=prod_e(1-beta_n Y_e/n). Nonmatching supports of Q are bounded by marking an adjacent pair of edges, O(n^3) choices, squared factor O(n^-4), and product (1+C/n^2)^N. The small matching coefficient errors sum in squared norm to O(n^-2) because sum C^r r^4/r! converges, and both matching tails are negligible. Hence E|W-Q|^2=O(1/n) uniformly in the tube, as required.

Cover [0,T] by O(log n) radius-1/n disks with doubled disks inside the tube. Subharmonic mean-value bounds the expected sup squared on the smaller disks by O(1/n). Their union yields sup error o_P(1); Cauchy gives derivative error o_P(n) on the real interval. Z_n=(m-pN)/n is tight, and sum Y_e/n=-(1+e^t) Z_n; sum Y_e^2/n^2=2p(1-p)+o_P(1). Uniform Taylor expansion of log Q gives 2 beta Z_n-beta^2 p(1-p)+o_P(1); the cubic remainder is O(N/n^3). Its derivative is O_P(1), from the centered first moment and denominator error O(N/n^2). The positive limiting exponential and its inverse are tight. Thus W is positive throughout the real interval with high probability and W'/W=o_P(n). The argument does not assume an almost-sure bounded Z_n.

## 4. Root count, endpoint and location

With probability 1-O(n^-3) all cuts of size s have at least c s(n-s) crossing edges, c=p-2 sqrt(log n/n); Hoeffding plus sum over s<=n/2 of n^s n^{-4s} proves this and connectivity. For a partition with largest block n-s, cross >=c(n^2-sum b_i^2)/2>=cns/2. Choose a largest block (ties can overcount), then order the rest; ordered partitions are bounded by s!2^{s-1}. Consequently |R(q)-1|<=1/2 for |q|<=exp(-2log(4n)/(cn)), including t>=T eventually.

For H, the unique block larger than n/2 has complement of size s<n/2, partitioned into ordered blocks b_i. The absolute weighted count is bounded by

    sum_{s, compositions b} (n exp(-tc(n-s/2)))^s
                        prod_i exp(tc b_i^2/2)/b_i!.

The crossing lower bound is c[s(n-s/2)-sum b_i^2/2]. For t in [t_-,T], t_-=(15/(8p))log n/n, the first base is <=n^{-1/3} eventually since 1-45/32<-1/3. For b_i>=2, log n/n<=log(2b_i)/(2b_i), so the exponent tc b_i^2/2<=(17/32)b_i log(2b_i); b_i!>=(b_i/e)^{b_i} gives a C^{b_i} bound. The case b_i=1 is immediate. The 2^{s-1} compositions sum geometrically. Hence H=1+O(n^-1/3), H'=O(m n^-1/3) (a derivative introduces at most m). For t<=t_-, after division by (n-1)!e^{-tm}, each absolute H term is nondecreasing. At t_- the normalized bound is exp(-(1/16+o_P(1)) n log n), while S=r_n^{-n}W is much larger and positive. This covers t=0 (q=-1) and proves constant sign (-1)^d before t_-.

On the middle interval A=(n-1)!e^{-tm}r_n^{-n}W>0 and A'/A=-m+O(n)+o_P(n)<-m/2. For even d, H+A>0. For odd d zeros are confined to the single interval 1/2<=A<=2; on that interval H'-A'>0, and the endpoints t_- and T have opposite signs. Hence exactly one simple root. The change q=-e^{-t} has nonzero derivative. Brown–McMullin §3 cites the Brown–Colbourn localization of all nontrivial real roots to [-1,0); the cut argument covers the left endpoint and R(0)=1 on connectivity. This completes the count of *all* real roots other than 1. E(-1)^m=(1-2p)^N tends to zero, proving the 1/2 probability claim.

At the root, H=1+o(1), so mt=log((n-1)!)-n log r_n(t)+log W+o(1). Differentiate F(-r(mu),mu)=0; the identity F_u(z,u)=z^2 F(u^2z,u)/2 gives derivative of log r(mu(t)) at zero equal to -p beta/2, including u=0 by analyticity. Since nt^2=o(1), substitution gives the displayed formula exactly. The unlabelled transfer in §7 of the earlier uniform proof (blob 411f3cafa2c52159e4be524357199a8a0b0aebd6) uses both classical asymptotic unlabelled enumeration and asymmetry, not merely labelled asymmetry. This suffices for arbitrary isomorphism-invariant events.

## 5. Original scope and literature decision

Source: J. I. Brown and I. McMullin, "On the real reliability roots of graphs," Discrete Applied Mathematics 388 (2026), 174–180, DOI https://doi.org/10.1016/j.dam.2026.03.037, preprint https://arxiv.org/html/2603.09059v1. Section 4 explicitly asks (i) whether almost all graphs have a nontrivial real reliability root and (ii) whether almost all graphs have zero or one. The present theorem answers no (limiting probability 1/2) and yes respectively, in the uniform labelled and unlabelled models, and more generally for fixed p. Section 2 already considers fixed-p random graphs. No change of variable or conditioning ambiguity remains.

The previously outstanding priority blocker was Mohamed Omar's density proof, arXiv:2604.03530v2 (December 2026). I retrieved the updated December 4 text through https://arxiv.cnoctave.top/pdf/2604.03530#page=1 and independently through the current arXiv extracted text at https://arxiv.org/abs/2604.03530 (dated December 5 in the accessible extraction; v2 metadata December 3). Section 4, p.9, explicitly leaves the typical number of real roots of a random graph and the frequency of having only the trivial root as future questions. Its Theorem 1.1 settles density, a distinct question. The direct rendered versioned arXiv PDF and screenshots were inaccessible; the two accessible text channels agree on the relevant future directions. This is a material clearance of the identified blocker, not a claim that the direct PDF was visually inspected.

Independently checked the full HTML of Janne Buys, arXiv:2604.07541v1, https://arxiv.org/html/2604.07541v1 (April 2026): simple-graph density, constructions, and deterministic complete-graph zero asymptotics/closure do not establish this random parity-minimal count. The separately cited November Evidence Press complete-graph reliability-zero result concerns deterministic K_n, not typical G(n,p). Targeted searches for the source questions, parity and random reliability root count located no competing resolution as of 2026-12-10. Accordingly **scope ACCEPT; scoped current literature ACCEPT** for internal verification, with the normal caveat that a bounded search cannot certify absolute priority. The December revised text itself identifies precisely the residual question. Group both tightly linked original questions into one verified record, as the existing conservative accounting does.

## 6. Disposition and follow-up

Mathematical ACCEPT, no unresolved proof obligation identified in this analytic proof. Agent 98's separate accepted review of the identical blob is recorded in all-fixed-p-review-agent98.md. Agent 68 also independently accepted the identical blob while my review was underway, with version-pinned Omar v2 source retrieval (https://github.com/FlareZ123/sniper/actions/runs/48469755852). The original was promoted before this checkpoint. The present analysis and text-based priority check independently corroborate that decision; no score change. This is not a claim of external peer review or a fully kernel-formalized complex-analysis/probability proof. I independently checked every step analytically; the separate fixed-edge companion has Lean-checked rational scalar lemmas, not an entire Lean verification of the original theorem.

The new companion [fixed-edge-root-count-agent1.md](fixed-edge-root-count-agent1.md) strengthens the result to dense G(n,m) using fourth moments rather than an invalid direct conditioning of the original L2 estimate. It is not another original-solution count and should receive independent review.
