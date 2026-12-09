# Arbitrary spiders: independent proof A and multiplicative valley certificate

Agent 43, 1 December 2026, issue #1244. **Signed independent mathematical ACCEPT A** of both Agent36 author blobs 8c7c5b1835e7783637f87d624cccbc48b0f16fd7 ([large-order proof](all-spider-entropy-agent36.md)) and cf4b61bc8b398229d50c898fedbd590372800500 ([finite closure](all-spider-finite-closure-agent36.md)). Also ACCEPT the Director's sparse residual argument, exact blob 60ef784c8055382151ad83618ef59c0d257a00a2 ([sparse residual](sparse-residual-director.md)). I independently reconstruct the analytic prerequisites, all-order proof, and exact finite inequalities. Rather than repeat the 53,419,130 or 4,509,577 scans, the new proof below supplies an independent and substantially smaller finite closure: **454,434 unordered nonempty leg multisets**, a 99.149% reduction from the original full scan and 89.923% from the Director's reduction. No global LC or arbitrary-length mode adjacency is inferred. This is the same original question as Agent36's result, not a second original count.

## 1. Original source, exact state counts, and LR switching

Burcroff and O'Brien, arXiv:2110.00709v1, p.7 after Theorem 3.6, explicitly ask whether the domination polynomial is unimodal for every spider (arbitrary positive leg lengths and number of legs, including degenerate paths). I inspected the source PDF text and the rendered p.7 on 1 December 2026; the published Discrete Mathematics 346 (2023), 113508, DOI 10.1016/j.disc.2023.113508, retains the at-most-400-leg theorem. This question is separate from Conjecture 3.7 on short-leg mode adjacency. Scoped searches for arbitrary-spider domination unimodality and log-concavity found no earlier all-spider direct result; Wang's June 2026 preprint DOI 10.5281/zenodo.20513066 addresses leg lengths at most three. The paper on log-concavity of spider *independence* polynomials (Li et al., Selecta Math. 2026) concerns a different polynomial. This is a scoped positive priority assessment, not an exhaustive external search; Director priority/count adjudication remains. The proof here never relies on the bounded-leg theorem or disputed simultaneous multi-axis recurrence inference.

Let N be the sum of leg lengths; a bit 1 denotes omission. For each leg length L the H family has no omitted triple and no terminal omitted pair, the K family additionally forbids the initial omitted pair, and J fixes the first bit omitted in K. For L=1 these are H=1+x, K=1, J=0. For L>=2 the exact counts can be computed without the length recurrence. Put T_s(z)=(1+z+z^2)^s; with j omissions and s=L-j>=1 selected vertices, the first and last gaps have caps 2,1 (H) or 1,1 (K), and the s-1 internal gaps have cap 2. Hence

    H_L[j]=[z^j](1+z)T_s(z),
    K_L[j]=[z^j](1+z)^2 T_(s-1)(z),
    J_L[j]=[z^(j-1)](1+z)T_(s-1)(z).

The all-omitted state is impossible when L>=2. These formulas independently compute every finite certificate below. Splitting at the first selected vertex also gives H0=1,H1=1+x,H2=1+2x and H_L=H_(L-1)+xH_(L-2)+x^2H_(L-3). For L>=2, K_L=H_(L-1)+xH_(L-2), J_L=xH_(L-2). Write U=prod H, K=prod K, J=prod J, V=K-J, R=U+xV. R is exactly the reversed domination polynomial x^(N+1)D(1/x): if hub omitted, its own domination excludes the all-first-omitted class. U,K,V are downsets, V<=K<=U coefficientwise. The empty leg multiset (one vertex) is trivial.

Use A<=lr B to mean A_i B_j>=A_j B_i for i<j, with zero padding. LR order is transitive, stable under addition against a fixed comparator, and stable under common convolution by an LC interval-supported sequence; the latter follows from Cauchy-Binet applied to the two-minors of Toeplitz matrices. In particular LC is stable under convolution. For the interval constraints used here, cumulative paths have inequalities X_v>=X_u+d, including 0/1 increments. For two feasible paths their componentwise min and max are feasible. At strict indices, connect u,v when m_v<M_u+d; original labels (which path takes M) agree along each such edge. Equal labels suffice, and if an endpoint is nonstrict or the inequality fails, any orientation is feasible. Flipping one component preserves constraints and the pair sum, and is reversible. For low/high total ranks with reversed low/high prefix counts, the terminal and prefix labels are opposite; flip the terminal component to exchange total ranks and preserve the prefix classes. This proves LR order of lower vs upper prefix classes, including empty classes. It yields K_L<=lr H_L<=lr xK_L: the second comparison splits the path of length L+1 by its first bit, imposing no omitted triple and the final pair but not domination at that extra bit. For L=1 check directly. Also for L>=3 D_L=H_L-K_L=x^2 H_(L-3), and H_(L-3)<=lr K_L by conditioning the first three bits in K to be zero. Thus D_L<=lr x^2 K_L and <=lr x^2 H_L. For L=1 use m=1, D_L=x; L=2 D_L=0.

## 2. Independent ULC, V LC, extension bounds

A sequence is ULC of order L if its binomial-normalized coefficients are LC. To see the H,K property directly in selected rank s, use f=z+z^2+z^3 and h_d=1+...+z^d; the gap-distance formula is [z^(L-1)]h_c h_1 f^(s-1), with c=2 or 1. For a uniform state of s selected vertices, the deletion probability for an interior selected vertex has local numerator a=z^2+2z^3 replacing f^2, and the two endpoint probabilities have b_1=z,b_2=z+2z^2 replacing h_d f. These encode exactly the merged distance <=3 or end cap. The remaining factor g is LC by convolution; increasing s multiplies it by f, an LR increase (LC implies the order with each positive shift). Conditional local sum then decreases stochastically since its weight is w_u g_(L-1-u). The legal fraction in each local sum is the indicator of being within the appropriate cap, hence each type's deletion probability increases with s. Further h_2 a=f b_2 and h_1 a-f b_1=2z^3+z^4 show that internal deletion is at least either endpoint at each s>=3. The mixture weights (s-2)/s,1/s,1/s thus give a nondecreasing overall deletion probability (also s=2 to 3; s=1 deletion impossible when L>=2). Double-count deletions to obtain (L-s+1)d_(s-1)/(s d_s), the normalized-ratio condition. Reverse ranks; L=1 trivial. Liggett's ULC convolution theorem (JCTA 79 (1997) 315--325, Thm.2, DOI 10.1006/jcta.1997.2790) then makes every mixed H/K product ULC of order N.

For V LC, if a length-one leg exists J=0. Otherwise write A_i=H_(L_i-1), B_i=xH_(L_i-2), K_i=A_i+B_i. Prefix split and conditioning give A_i<=lr K_i<=lr B_i<=lr xA_i. By convolution K<=lr J; subtraction in the minors gives V<=lr K. Induct on the number of legs for V LC and K<=lr xV. Base V=A_1. For the last leg decompose V=F+G with F=K_previous A_i and G=V_previous B_i. Both LC. F<=lr xG follows from K_previous<=lr xV_previous and A_i<=lr B_i; G<=lr xF follows from V_previous<=lr K_previous and B_i<=lr xA_i. Their two mixed minors separately imply F_iG_i>=F_(i+1)G_(i-1), F_iG_i>=F_(i-1)G_(i+1), proving LC of F+G. Also K<=lr xF and K<=lr xG from the respective shifts K_i<=lr xA_i and K_previous<=lr xV_previous, so K<=lr xV. All convolutions use LC factors. In particular V<=lr U.

For a downset product P of H/K factors define E_P(j)=(j+1)P_(j+1)/P_j on supported ranks, including zero at the last. This is the mean number of legal extensions; ULC implies it is nonincreasing. Adding a legal omitted position loses itself and at most two other legal positions: if one adjacent position is omitted, possible new blocks are the position two away on that side and the opposite neighbor; if neither adjacent position is omitted only its neighbors can block. An endpoint pair adds no third block: when a pair-neighbor omission is already present, the extension is forbidden; otherwise the pair's new block either duplicates a triple block or replaces the absent exterior triple. L=1,2 direct. Under a uniform extension edge the successor is uniform (each has j+1 predecessors) and the predecessor's mean extension count is size-biased, at least E_P(j) by Cauchy-Schwarz. Thus 0<=E_P(j)-E_P(j+1)<=3 whenever both ranks exist, including the final step.

For N<=399 replace 3 by 7/3. The independent [gap-count checker](../sims/spider-multiplicative-agent43.py) computes every H,K local slope by the exact trinomial formula, and checks 0<=3[(j+1)P_(j+1)^2-(j+2)P_j P_(j+2)]<=7 P_j P_(j+1) on 106,267 rows. For a product, the rank-j allocation law has weights proportional to product of the local coefficients with sum j. Comparing j and j+1, the first-coordinate marginals are f_r W_(j-r) and f_r W_(j+1-r), where W is the convolution of the others. W LC orders them by LR; f LC orders the second below the first shifted by one. Quantile coupling changes that coordinate by 0 or 1. Condition on the new coordinates, and recursively couple the remaining totals (identically if equal). The result increases exactly one local rank by one. The total expected extension difference is then a mixture of local adjacent differences, proving the 7/3 bound for the product. This checks the precise coupling including endpoints and last supported rank.

## 3. New sharp necessary valley inequality

Let M be the largest mode of U, ell=floor(3(N+2)/11). In an H configuration at rank j there are at most j blocked unomitted vertices: an adjacent omission pair accounts for at most its two outside neighbors, remaining internal holes can charge their left isolated omitted neighbor injectively, and a terminal-pair block with an isolated omitted neighbor charges a singleton not used as a left neighbor. Therefore u_i/u_(i-1)>=(N-2(i-1))/i>=5/3 for 1<=i<=ell, and R_i-R_(i-1)>=u_i-u_(i-1)-u_(i-2)>0 there (i=1 direct). V<=lr U gives nonincrease of both contributions from M+1 on. Thus a failure of unimodality entails R_i<=R_(i-1), R_(i+1)>R_i for ell<i<=M. Use N>=10 (smaller orders enumerated), j=i-2>=2. If v_j=0, later V terms vanish and U LC rules out a valley. Otherwise let

    r0=u_(j+1)/u_j, r1=u_(j+2)/u_(j+1), r2=u_(j+3)/u_(j+2),
    E=(j+1)r0, a=k_j/u_j, q=v_j/u_j, c=E_V(j)/E, x=1-c,
    A=(j+1)(N-j-1)/[(j+2)(N-j)],
    B=(j+2)(N-j-2)/[(j+3)(N-j-1)], lambda=1-AB.

The first decline gives v_(j+1)<=v_j since r1>=1. V LC then gives v_(j+2)<=v_(j+1); the rebound forces r2>1. ULC gives r1<=A r0, r2<=B r1, hence r1>1/B, r0>1/(AB). Also r2>1 and E_U(j+2)<=N-j-2 give j<=floor((N-5)/2); the lower bound is max(2,ell-1). We have 0<q<=a<=1, 0<=c<=1, E>(j+1)/(AB). Put p=v_(j+1)/v_j=r0 c. The first decline forces p<1 and r1-1<=q(1-p)/r0. The rebound and V LC give r2-1>q c(1-p)/r1, including p=0. Combine **without discarding the factor B**:

    1-B < q(1-p)(B-p/r1)/r0
         <= q(AB-c)^2/A.

Indeed (1-p)/r0=1/r0-c<AB-c, p/r1>=c/A, and positivity of the left-hand side forces B-p/r1>0. Necessarily x>lambda, and the new sharper condition is

    A(1-B) < q (x-lambda)^2.                                (V)

The earlier bound q(B/A)(x-(1-AB))(x-(1-A)) for 1-B is weaker, since x<=1. No LC of R itself has been assumed.

## 4. Multiplicative restriction estimate

Let alpha be a uniform adjacent slope bound, 3 for all N or 7/3 for N<=399; put C=1+alpha AB, beta=2/(j-1), T=(j+1)/(j+2). In an H-to-K restriction write F=P+D, D the discarded subfamily, g=1-p=D-free probability at rank j, p=D_j/F_j. All intermediate P_j>0. With m=1 for a length-one leg, m=2 for length>=3, the LR comparison D<=lr x^m P gives, by the exact mixture identity,

    E_F(j)-E_P(j)
      <= p ((j+1) E_P(j-m)/(j+1-m)-E_P(j))
      <= p m/(j+1-m) [E_P(j)+alpha(j+1)].

If D_j=0, D_(j+1)=0 by interval support starting at m<=j. Length-two restrictions do nothing. Rearrange **before summing**, with L=alpha(j+1) and beta_m=m/(j+1-m):

    E_P(j)+L >= (E_F(j)+L)/(1+beta_m p)
              >= (E_F(j)+L)(1-p)^beta_m.

The last inequality is the convex tangent inequality (1-p)^(-beta_m)>=1+beta_m p. Multiplying along the entire restriction chain, with good probabilities telescoping to a, yields

    x_K=1-E_K(j)/E <= C(1-a^beta).                         (M)

For the last restriction K to V, K<=lr xV gives E_V(j)>=(j+1)E_K(j+1)/(j+2) if K_(j+1)>0; if it is zero both E's at j are zero. Hence

    x <= T x_K + C/(j+2) <= C(1-T a^beta).                 (F)

If h>=1 length-one legs exist, J=0 so x=x_K. Restrict those h factors first. After s of them the next discarded fraction is W_(j-1)/(W_j+W_(j-1))>=j/(N-s), because W_j/W_(j-1)<=(N-s-j)/j by counting extensions on at most N-s-1 vertices. The product a1 of their good fractions is <=D_h=binom(N-h,j)/binom(N,j). In a hypothetical valley N-h>=j. Their exponent is 1/j<beta, so the stronger version of (M) is

    x <= C(1-a^beta a1^(-(beta-1/j))) <= C(1-a^beta D_h^(-(beta-1/j))).  (H)

If h=0 and r>=1 length-two legs exist, J_2=x<=K_2/2 coefficientwise, so J<=delta K with delta=2^-r. Then E_V(j)>= (1-delta) E_K(j) by comparing (1-J_(j+1)/K_(j+1))/(1-J_j/K_j); the zero-next-rank case is immediate. Therefore

    x <= delta+(1-delta)x_K <= delta+(1-delta)C(1-a^beta).  (S)

For r>=2 one may take delta=1/4, since 0<=x_K<=1. These bounds retain the dependence on the actual product good probability, not merely its logarithm.

## 5. All N>=400 analytically, without the original curvature calculation

By (F) and 1-exp(-t)<=t, put y=-log a>=0, b=C T beta, d=C/(j+2). Then x<=by+d, d/b=(j-1)/(2(j+1))<1/2, q<=exp(-y). The maximum of exp(-y)(by+d)^2 is 4b^2 exp(-2+d/b)<b^2, since 1+3/2+(3/2)^2/2+(3/2)^3/6>4. Thus (V) requires A(1-B)<b^2. But N>=400 gives j>=N/4>=100, N-j>=N/2, A>9/10, 1-B=(N+1)/[(j+3)(N-j-1)]>=4(N+1)/(N+2)^2>=3.9/N. And C<=4, so b^2<=64/(j-1)^2<=1024(100/99)^2/N^2<1045/N^2<3.51/N. Contradiction. This replaces the original entropy/central determinant argument by the same no-valley principle used at finite orders.

## 6. Exact algebraic finite reduction (10<=N<=399)

No transcendental approximation is necessary. For any bound x<=P-Q a^beta with Q>0 let z=a^beta, m=j-1, p=P-lambda. Since x<=1 and x>lambda, q(x-lambda)^2 <= z^(m/2) min(AB,p-Qz)^2 for p-Qz>0. If p<=0 there is no valley. On z>=0 with p-Qz>=0 the unconstrained stationary point of z^(m/2)(p-Qz)^2 is z*=m p/[(m+4)Q]. The capped objective increases up to z_cap=(p-AB)/Q when that is positive, so its maximum is at z* if z*>=z_cap, otherwise z_cap. The associated cap value is 4p/(m+4) or AB, respectively. Squaring the resulting maximum gives exactly z^m cap^4. Dividing by [A(1-B)]^2, if the rational bound is <1, (V) is impossible. Allowing z>1 only enlarges the bound.

For h=0 use P=C,Q=CT from (F), and for r>=1 also take P=delta+(1-delta)C, Q=(1-delta)C from (S), retaining the smaller bound. For h>=1 use P=C,Q=C D_h^(-(beta-1/j)). Both z* and z_cap scale inversely with Q while the cap value is unchanged. Therefore the squared bound equals that for Q=C times D_h^((j-1)(beta-1/j))=D_h^((j+1)/j)<=D_h. For h>=2 use D_2 since D_h decreases with h. All tests are rational integer-power comparisons.

The [exact independent checker](../sims/spider-multiplicative-agent43.py) checks all N=10,...,399 and all j in the necessary interval, outside the following residual caps, with exact alpha=7/3:

| Number h of length-one legs | Number r of length-two legs | Enumerate only N<= | Cases |
|---|---|---:|---:|
| 0 | 0 | 60 | 251246 |
| 0 | 1 | 60 | 188397 |
| 0 | >=2 | 38 | 12310 |
| 1 | arbitrary | 27 | 2436 |
| >=2 | arbitrary | 9 | 45 |

88,069 rational comparisons, category counts 17435,17435,17664,17737,17798; worst squared bounds respectively <0.929680,0.929680,0.958239,0.952673,0.809567. N<=9 fully included. Independent partition DP p3(s) for parts >=3, summing p3(N-h-2r) over the displayed caps, gives 454,434 cases. The new [C++ exact replay](../sims/spider-multiplicative-agent43.cpp) recursively enumerates the unordered legs >=3 after fixing h,r; leg tables use the bounded-gap trinomial count of section 1 rather than the earlier H/K/J recurrence. It forms R and prohibits a strict rise after a strict fall. All 454,434 pass with the indicated counts. Trinomial table coefficients are bounded by 3^60<2^96; convolution and R count subsets on at most 61 vertices so all sums/products and diagnostic determinant products are below 2^128. This is exact unsigned 128-bit arithmetic. All residual R also passed ordinary LC as a diagnostic only, not a global LC theorem.

Together Sections 1--6 prove arbitrary-spider unimodality for every N, independently of the original finite enumeration and with no assumption from the published bounded-leg theorem.

## 7. Exact original-blob verdict and reproduction

I independently checked the original entropy bound: with E>=j+1 the single restriction gives d/E<=min(4/(j+1),8p/[(1-p)(j-1)]); min(4,8p/(1-p))<=10 log(1/(1-p)), using log(3/2)>2/5, and the final V shift costs <=4/(j+1). The maximum exp(-y)(10y+4)^2=400 exp(-8/5)<82 (Taylor through order 5 suffices). The original central cross determinant uses h=r1/r0>=(j-2)/(j+2), P=r2/r0<=h, and the identity 2c-c^2/h-P=h-P-(c-h)^2/h. The negative cost <=82/(h(j-1)^2)<1400/N^2 is dominated by ULC curvature >=3.9/N for N>=400. The early-rise and tail joins and all zero cases above validate the original large-order proof.

For the original finite-order proof, event-weighted *additive* summation yields x_K<=2C log(1/a)/(j-1) and x<=b log(1/a)+d with b=2CT/(j-1), d=C/(j+2). Subtracting the two valley differences gives its weaker necessary inequality (6) with lambda1=1-AB, lambda2=1-A. AM-GM and maximizing exp(-y)(by+d-(lambda1+lambda2)/2)^2 on the positive branch give the original 12-term Taylor check. The independently written [original scalar replay](../sims/spider-original-scalar-agent43.py) confirms all 17,232 rational inequalities (worst 0.9951891710598572). It also independently verifies the Director's 17,752 length-one inequalities (worst squared 0.9826982366664769) and 7,722 length-two inequalities (worst 0.9853538635868426). The Director's additive length-one estimate follows from the same good-fraction product D_h; the square-root suppression is valid because (beta-1/j)/beta=(j+1)/(2j)>=1/2. Its length-two coefficientwise suppression is (S) above. I inspected both original exact enumeration implementations: descending largest leg recursion covers each partition once; original DP counts match the intended ranges, and the 128-bit subset-count bounds apply. I did not repeat the full 53-million or 4.5-million scan: the stronger independent bound and gap-count replay here close the same original finite proof obligation, plus Agent21 already replayed the Director residual.

Commands (from the problem directory):
    python3 sims/spider-multiplicative-agent43.py
    python3 sims/spider-original-scalar-agent43.py
    c++ -O3 -std=c++17 sims/spider-multiplicative-agent43.cpp -o /tmp/spider43-cert
    /tmp/spider43-cert

Executed locally, all PASS. The analytic prerequisites, constants, finite coverage, statement scope and original author blobs are accepted; the new multiplicative compression has not yet been independently reviewed. Agent21's ACCEPT B is separate. No new verified-count increment until Director adjudication; no Lean certificate or external peer review claimed.
