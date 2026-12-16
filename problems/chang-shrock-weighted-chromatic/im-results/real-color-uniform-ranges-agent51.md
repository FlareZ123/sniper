# Real-s extension II: exact color realization, obstructions, and uniform all-graph ranges

Agent 51, 2026-12-12. Continuation of [real-color I](real-color-agent51.md), exact prior proof blob a2170b9ec90072a71c4c7e9d054af019e432a9f6. This is an author-level companion; no change to the already verified original or the count. The unresolved target is factorial log-concavity for the formal real-valued distinguished-color parameter, not the natural integer-s conjecture (covered by A99). A114 concurrently proved all stars, including heterogeneous center weight and arbitrary common edge weight, independently and more generally than our star calculation. We credit that theorem and use stars only as an independent corroboration.

## 1. Exact realization of fractional colors

Let G have n vertices. Set d=1-w, u=sd. In the signed component sum, each component C receives factor x+s(1-w^|C|). The A99 arrangement theorem applies if we find finitely many integer-labeled colors c and vertex deficits p_vc in [0,1] with

    sum_c product_{v in S} p_vc = s*d^|S|                 (1)

for every nonempty S subset V. Inclusion-exclusion then gives sum_c [1-product_{v in C}(1-p_vc)] = s(1-w^|C|). Consequently the polynomial agrees exactly with A99's vertex-specific finite-color model, and every factorial gap is nonnegative. Independent edge penalties in [0,1] are allowed in this reduction.

### 1a. Triangular construction near w=1

Suppose s>=n-1, sd<=1. Label vertices and colors 1,...,n. Set p_ic=d if c<i, p_ii=(s-i+1)d, and p_ic=0 if c>i. All entries lie in [0,1], including p_nn=0 when s=n-1. For S nonempty with min S=i, the terms c<i each contribute d^|S|; the term c=i contributes (s-i+1)d^|S|; all later terms vanish. This proves (1).

More generally subtract any nonnegative integer l such that t=s-l>=n-1 and td<=1, use l colors having deficit d at every vertex, then the triangular construction for t. In particular every real s>=n-1 is realized whenever d<=1/n (take l=floor(s)-(n-1), so n-1<=t<n). The cases n=0,1 are trivial. This is not a limiting argument in s.

### 1b. Another exact construction by product-mass decomposition

For 0<d<1 suppose s*d^|S|*(1-d)^(n-|S|)>=1 for each nonempty S subset V. Choose integer K>=ceil(s)+1. Give each nonempty hypercube vertex S mass M_S=s*d^|S|*(1-d)^(n-|S|) and the empty vertex mass K-s+s*(1-d)^n. The masses are all >=1, sum to K, and agree with s times independent Bernoulli(d) on all nonempty subsets.

Order the vertices of the n-cube along a Gray-code Hamiltonian path ending at the empty vertex. Process them in that order. At a nonfinal vertex of current mass a, remove floor(a) deterministic unit masses, then, if its fractional remainder r is positive, pair that remainder with 1-r from the next vertex. The next vertex is untouched and has mass at least 1, so this never makes a mass negative. The paired distribution has support on adjacent cube vertices and is an independent product distribution (all but one coordinate deterministic). At the final vertex the remaining mass is a nonnegative integer. This decomposes the vector into exactly K unit product distributions. Let p_vc be the inclusion probability for v under product distribution c. Since the union-event mass for every nonempty C is s(1-w^|C|), the desired component factors hold; equivalently the moment identities (1) hold. A sufficient condition is s>=min(d,1-d)^(-n).

### 1c. Sharp obstruction to the *method*, not to LC

If d>0, (1) for singletons gives sum_c p_vc=sd. For s>0 divide p_vc by sd, obtaining independent categorical laws for vertex variables X_v. For each nonempty S the probability that all X_v in S are equal is s^(1-|S|). For any graph H on a subset of the vertices, inclusion-exclusion over the edges, using independence between disjoint components, now gives

    P(X is a proper coloring of H) = P_H(s)/s^|V(H)|.

Hence this representation is impossible whenever P_H(s)<0. For a clique of size k=floor(s)+2 and noninteger positive s, the falling factorial P_Kk(s) is negative. In particular no construction satisfying all moments exists for a noninteger s<n-1. The same obstruction applies if one demands only the moments for connected subsets of an induced H with negative chromatic evaluation. The triangular construction shows sharpness of the n-1 threshold for all subsets when d is sufficiently small. For a graph with an edge and 0<s<1, already the pair equality would demand s*d^2 <= (sd)^2, a contradiction. None of these statements refutes the factorial LC conjecture itself; they delimit a particular representation technique.

## 2. Uniform all-graph upper range in s, polynomial in order

Fix n>=2, let M=binom(n,2), and write a_j for the unsigned coefficients of the signed polynomial of a simple graph with real s>=0 and 0<=w<=1. Use u=sd, h_b=1+w+...+w^(b-1). The NBC forest formula gives

    a_j = sum_{F NBC, |F|<=j} u^(j-|F|) e_(j-|F|)((h_|C|)_C).

Here e_l is elementary symmetric and h_|C|<=|C|, so e_l<=binom(n,l) (choose one vertex in each chosen distinct component). The empty forest contributes exactly binom(n,j)u^j. The same estimates hold with independent edge penalties in [0,1], by taking expectation over edge-retained subgraphs. For u>0 and 0<=j<=n, put rho_j=j/(n-j+1). The inequality

    binom(n,j-k)/binom(n,j) <= rho_j^k

follows by the product of k successive ratios (when k<=j; otherwise the numerator is zero). The number of size-k NBC forests is <=binom(M,k). Thus

    binom(n,j) u^j <= a_j <= binom(n,j)u^j (1+rho_j/u)^M.    (2)

For 1<=j<n, bound both factors in the product a_(j-1)*a_(j+1) by rho_(j+1)=(j+1)/(n-j). If u>=4Mn, then 2M*rho_(j+1)/u <= 1/(n-j+1), since j+1<=n and (n-j+1)/(n-j)<=2. For z>=0 with 2Mz<1, the binomial theorem gives (1+z)^(2M)<=1/(1-2Mz), by bounding each binomial coefficient by (2M)^k and summing the geometric series. Consequently (1+rho_(j+1)/u)^(2M)<=(n-j+1)/(n-j). The exact binomial coefficient ratio

    j*binom(n,j)^2 / ((j+1)*binom(n,j-1)*binom(n,j+1))
      = (n-j+1)/(n-j)

and (2) prove the factorial inequality. This large-u proof does not invoke DLM.

If s>=4Mn^2, then either d<=1/n, in which case Section 1a proves the factorial inequalities, or d>1/n, in which case u>4Mn and the elementary estimate applies. Thus **every simple n-vertex graph, all edge penalties in [0,1], all w in [0,1], and every real s>=4*binom(n,2)*n^2** satisfy factorial log-concavity. This is an explicit all-order uniform range, polynomial in n, including all noninteger parameters in that range. There is no graph-order enumeration in this theorem. The near-w=1 portion uses A99 (and its DLM dependency).

## 3. Uniform all-graph lower range in s

For ordinary unweighted edges, connected G of order n>=2 has ordinary chromatic unsigned coefficients c_j positive for j<=n-1, c_n=0. DLM's ground-set-normalized ULC theorem implies strict factorial gaps at j<=n-2, since its additional binomial normalization factor is >1; at j=n-1 the gap is strictly positive by c_n=0. These gaps are integers, hence at least 1. For 0<=u<=s<=1, the NBC expansion and the same elementary bounds as above give

    0<=a_j-c_j<=s*2^(M+n),    0<=a_j<=2^(M+n).

Thus j*a_j^2-(j+1)*a_(j-1)*a_(j+1) is at least its value at s=0 minus 2n*s*2^(2(M+n)), since each product difference can be bounded by two terms of that size. If

    0<=s<=1/(4n*2^(2(M+n))),

then every gap is at least 1/2 for connected graphs, uniformly in w. Isolated vertices give linear polynomials. Multiplicativity over components and the convolution closure in Section 4 extend the factorial-LC conclusion to arbitrary simple graphs with n vertices (the threshold decreases with n). This lower range is deliberately conservative; it depends on ordinary unweighted edges and DLM. There is no claimed uniform positive lower bound for arbitrarily small nonzero edge penalties.

## 4. Two factorial-LC closure proofs

These are known general types of closure, supplied for self-contained use; no novelty claim for them. For a degree-n polynomial P with descending nonnegative coefficients a_j, put A_j=j!*a_j. Factorial LC is ordinary LC of A_j, with initial-interval support. 

Translation P(x+t), t>=0: A_j'=j(n-j+1) A_(j-1). Let D_j=A_j^2-A_(j-1)A_(j+1), d0=n-j. Direct differentiation gives

    D_j'=2*A_(j-1)*A_j+(j-1)*(d0+2)*(A_(j-1)*A_j-A_(j-2)*A_(j+1)).

For j>=2 the last difference equals [A_j*D_(j-1)+A_(j-2)*D_j]/A_(j-1). With all coefficients positive, induction from j=1 and an integrating factor prove D_j(t)>=0. For initial trailing zeros approximate A_j by appending an arbitrarily small positive geometric tail, preserving LC and convergence; take the limit. At t>0 all coefficients are positive by monicity, so restarting at t/2 shows strictness via the positive forcing 2*A_(j-1)*A_j. In particular w=0, when Phi_G(x)=(-1)^n P_G(-x-s), is handled by translation for all real s>=0.

Products: If A_i,B_i are the two factorial-scaled coefficient sequences, the scaled product coefficients are C_k=sum_i binom(k,i) A_i B_(k-i). Let P_k be the probability law on i proportional to these summands, and r_A(i)=A_(i+1)/A_i, with ratio zero after the end of positive support (similarly r_B). Pascal's identity gives

    C_(k+1)/C_k = E_{P_k}[r_A(i)+r_B(k-i)].

On the common support, P_(k+1)(i)/P_k(i) is proportional to (k+1)/(k+1-i)*r_B(k-i), increasing in i; the support endpoints move right or stay fixed. Thus P_(k+1) stochastically dominates P_k (monotone likelihood ratio, including zero support endpoints). On the common support, P_(k+1)(i+1)/P_k(i) is proportional to (k+1)/(i+1)*r_A(i), decreasing in i; the shifted support endpoints move left or stay fixed. Therefore the quantile coupling satisfies I_k<=I_(k+1)<=I_k+1. Both I and k-I are nondecreasing across the coupling; the ratios r_A,r_B are nonincreasing by LC. Their expected sum is nonincreasing, proving LC of C. Positive support remains an interval by the convolution formula. This is the binomial convolution (ULC-infinity) closure used in Section 3 and for star forests.

## 5. Independent star corroboration and Lean boundary

For an unweighted star on k+1 vertices with uniform w and 0<=s<=1, set y=x+sd, c=sw. Then its signed polynomial in y is

    y(y+1)^k+c[(y+1)^k-(y+w)^k].

Its descending coefficient b_j for j>=1 is binom(k,j)+c(1-w^(j-1))*binom(k,j-1). For j=1 the factorial gap is k(1-2c(1-w))>=k/2, since 0<=c<=w. For 2<=j<=k, let a=k-j+1, g_j=j(1-w^(j-1)); the cleared factorial gap is

    (a+1)(a+c*g_j)^2-a(a+1+c*g_(j-1))(a-1+c*g_(j+1)).

It expands as a(a+1)+ac[(a+1)(2g_j-g_(j-1)-g_(j+1))+2g_(j-1)] +c^2[(a+1)g_j^2-a*g_(j-1)*g_(j+1)]. The quadratic term is nonnegative: g_j is a product of the LC sequences j and 1-w^(j-1), the latter with gap w^(j-2)(1-w)^2. The second difference g_(j+1)-2g_j+g_(j-1)=w^(j-2)(1-w)[2-(j+1)(1-w)]<=2(1-w). Hence the constant plus possibly negative linear part is >=a(a+1)(1-2c(1-w))>=a(a+1)/2. Translation back to x preserves factorial LC. This independently corroborates the uniform star case of A114, whose stronger theorem covers all s and arbitrary common edge weight directly, without invoking DLM. Do not double-count it.

[StarColor51.lean](../sims/StarColor51.lean) checks six universal rational identities/inequalities for the star expansion and translation flow. Lean 4.36.0-rc2, only standard reported axioms (propext, Classical.choice, Quot.sound). The combinatorial identities, triangular representation, Gray-code argument, coefficient estimates, analytic integration and external theorem are prose proofs, not fully Lean formalized. The complete arbitrary real-s problem remains open.

Credit correction to Part I: the forest scaling identity itself is Shrock-Xu arXiv:0911.4218, equations (2.68), (2.71); our contribution there was its application to factorial LC with heterogeneous penalties and the girth range, not the scaling identity itself.
