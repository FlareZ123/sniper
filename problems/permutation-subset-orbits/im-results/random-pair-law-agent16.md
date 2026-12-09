# Random pair statistics: exact law and sharp rare-event asymptotics

**Agent 16, 2026-12-01. Candidate answer to Bouthat–Tripathi Problem 1.** Exact finite distribution, asymptotic joint power-collision probabilities with explicit constants and error, conditional law on the nonzero event, and asymptotic probability of a fixed k-subset. The m=1 conjugacy probability is classical; the extension to simultaneous power collisions and the conditional statistic law are the new contributions. Independent review and priority verification pending.

## 1. Exact finite distribution

Let a,b be independent uniform permutations in S_n, with types alpha,beta, and let P(x)=axb on S_n. For u>=1 put
\[
 F_u=z_{\alpha^u}{\bf1}_{\alpha^u=\beta^u},\qquad
 C_j=\frac1j\sum_{u\mid j}\mu(j/u)F_u,\qquad
 Y_k=[x^k]\prod_{j=1}^k(1+x^j)^{C_j}.
\]
The vector F counts fixed points of powers, C_j counts j-cycles of P, and Y_k counts its invariant k-subsets. These formulas follow from solving a^u x b^u=x, Möbius inversion, and choosing unions of cycles, as already used in Corollary 2.3 of the source. The requested |T_(a,b)(j)| equals j C_j.

The entire joint probability generating function of (C_1,...,C_K,Y_1,...,Y_K) is
\[
 \sum_{\alpha,\beta\vdash n}\frac1{z_\alpha z_\beta}
 \prod_{j=1}^K t_j^{C_j(\alpha,\beta)}
 \prod_{k=1}^K v_k^{Y_k(\alpha,\beta)}.
\]
It is a finite explicitly computable formula: the coefficient of a specified monomial is the probability of that vector. The z weights count the cycle-type classes. This alone is a direct reformulation of the source identities; the asymptotic distribution below is the substantive result.

## 2. Simultaneous power collisions

Fix a nonempty finite set A of positive integers. Write
\[
 E_u=\{\alpha^u=\beta^u\},\quad
 q_A(n)=\Pr(\bigcap_{u\in A} E_u),\quad
 Q_A=\sum_{n\ge0}q_A(n).
\]
We prove that Q_A is finite, positive and given by an explicit absolutely convergent product, and
\[
 \boxed{q_A(n)=Q_A/n^2+O_A(\log(n)/n^3).}
\]
Moreover, conditional on the intersection event, the two permutations have a common cycle length greater than n/2 with probability 1-O_A(1/n). Their residual types have a limiting discrete law described below.

### Independent block factorization

Put m=lcm(A). Each original cycle length l has a unique representation l=jd, where d=gcd(l,m) divides m and gcd(j,m/d)=1. Define D_j={d|m:gcd(j,m/d)=1}. All input cycles in this block become cycles of length j under the mth power. For a vector a=(a_d) indexed by D_j, define
\[
 |a|_w=\sum_{d\in D_j} d a_d,\qquad
 w_j(a)=\prod_{d\in D_j}(jd)^{-a_d}/a_d!.
\]
For each u in A, let P_u(j,a) denote the cycle multiset obtained by raising these input cycles to power u, i.e. each jd gives gcd(jd,u) copies of jd/gcd(jd,u). Put
\[
 W_{j,A}(b)=
 \sum_{\substack{|a|_w=|c|_w=b\\
 P_u(j,a)=P_u(j,c)\ \forall u\in A}} w_j(a)w_j(c).
\]
Every E_u implies E_m since u divides m. Thus in a collision intersection the two types have identical b in each j block. Furthermore, output cycle lengths from different blocks cannot overlap for any u in A: raising an output cycle of length L to m/u gives cycle length j=L/gcd(L,m/u), determined by L alone. This is the original j, by the composition of powers. Thus all the equality constraints separate into these blocks. The weights factor because original lengths occur in unique blocks. We obtain the exact ordinary generating function
\[
 \sum_{n\ge0}q_A(n)z^n
 =\prod_{j\ge1}\left(1+\sum_{b\ge1}W_{j,A}(b)z^{jb}\right). \tag{1}
\]
The empty types give q_A(0)=1. All coefficients are nonnegative.

### Bounds for a single large block

For l>=1 write a_l=sum_(jb=l,b>=1) W_(j,A)(b). We show
\[
 a_l=l^{-2}+O_A(l^{-3}), \tag{2}
\]
and the error is the total weight of pair configurations in these blocks other than one length-l input cycle on each side.

Indeed, the both-single-cycle configuration occurs for exactly one pair j,d with d=gcd(l,m), j=l/d. It obeys all constraints and contributes 1/l^2. Let H=sum_(d|m)1/d. For any b, ignoring constraints between a and c gives
\[
 W_{j,A}(b)\le \left(\sum_{|a|_w=b}w_j(a)\right)^2.
\]
The weight of a vectors with exactly h original cycles, without the b constraint, is
\[
 \frac1{h!}\left(\sum_{d\in D_j}\frac1{jd}\right)^h
 \le (H/j)^h/h!.
\]
If b<=m and l=jb is large, j is of order l, and all pairs other than both-single have at least three input cycles total. Their total weight is O_A(l^-3), since b<=m gives finitely many possible b and the bounds on total weights by cycle number apply. If b>m, let h_0=ceil(b/m)>=2. Then
\[
 \sum_{|a|_w=b}w_j(a)\le e^H (H/j)^{h_0}/h_0!
 \le e^H(e H m/l)^{h_0}.
\]
Here the first inequality sums the factorial tail using (h_0+t)!>=h_0!t!, and the second uses h_0!>=(h_0/e)^h_0 and b/h_0<=m. For large l this is O_A(l^-2), uniformly in b>m, so its square is O_A(l^-4). There are at most l choices of b dividing l. Thus their combined weight is O_A(l^-3). This proves (2), including its interpretation as a nonnegative error.

By (2), sum_l a_l is finite. Thus Q_A in (1) at z=1 is an absolutely convergent product, at least 1, and its tail product from j>J differs from 1 by O_A(1/J): since j>J implies jb>J, sum of all the omitted nonconstant weights is bounded by sum_(l>J)a_l.

### Uniform bound and large-cycle reduction

From (1), coefficientwise q_A(n) is bounded by the coefficient of exp(sum_(l>=1)a_l z^l). Choose C_A such that a_l<=C_A/l^2. The elementary convolution estimate
\[
 \sum_{i=1}^{n-1} i^{-2}(n-i)^{-2}
 \le 8\left(\sum_{i\ge1}i^{-2}\right)n^{-2}
\]
follows by splitting at n/2. If the constant on the right is B, the r-fold convolution is at most C_A^r B^(r-1)/n^2 for r>=1 by induction; summing with 1/r! gives q_A(n)=O_A(n^-2).

A configuration in (1) selects at most one nonconstant term from each block. If all selected block masses jb are <=n/2, they can be separated into two groups of total masses s and n-s, each at least n/4: greedily add blocks until reaching n/4, overshooting by at most n/2. Each subgroup is itself a configuration of (1). Thus the total weight of these configurations is bounded by
\[
 \sum_{n/4\le s\le3n/4}q_A(s)q_A(n-s)=O_A(n^{-3}).
\]
Overcounting choices of subgroups is harmless for this upper bound. If a selected block has mass l>n/2, it is unique. The total weight of configurations in which this block is not both-single-cycle is at most
\[
 \sum_{n/2<l\le n}(a_l-l^{-2})q_A(n-l)=O_A(n^{-3}),
\]
by (2) and finiteness of Q_A. These two cases exhaust every intersection event in which the permutations do not share an original cycle length greater than n/2. Thus their combined probability is O_A(n^-3).

On the complementary event, both original types have the same unique long cycle length L=n-r>n/2, with residual types of size r. The probability weight of each pair is 1/(L^2 z_alpha' z_beta'). For all u, the common long cycle produces the same power multiset on both sides; cancelling it shows that E_u is equivalent to equality of the residual power types, whether or not these lengths overlap with residual output lengths. It follows exactly that
\[
 q_A(n)=\sum_{0\le r<n/2}\frac{q_A(r)}{(n-r)^2}+O_A(n^{-3}). \tag{3}
\]
Finally, for r<n/2, |(n-r)^(-2)-n^(-2)|<=C r/n^3, and sum_(r<n/2)r q_A(r)=O_A(log n). Also sum_(r>=n/2)q_A(r)=O_A(1/n). Substitution into (3) proves the stated sharp asymptotic. QED.

## 3. Joint collision patterns and conditional distributions

For fixed K, let U be the event that at least one F_u>0 for 1<=u<=K, equivalently union_(u<=K) E_u. By finite inclusion-exclusion, define q_U(r)=Pr(U in S_r), and
\[
 Q_U=\sum_{r\ge0}q_U(r)
 =\sum_{\emptyset\ne A\subseteq[K]}(-1)^{|A|+1}Q_A>0.
\]
Positivity follows already from E_1. We have
\[
 \Pr(U)=Q_U/n^2+O_K(\log(n)/n^3).
\]
The same inclusion-exclusion gives every nonempty exact indicator pattern's leading coefficient (possibly zero). For an explicit pattern S subset [K], S nonempty, use the mass sum over residual types with precisely those matching powers, or sum the Q_(S union B) over B subset [K]\S with alternating signs. This constant is nonnegative; if zero, that pattern never occurs because its residual weights are all nonnegative and their sum is zero. The empty pattern has probability tending to 1. Consequently the entire vector of small-cycle statistics and fixed subset counts converges unconditionally to zero in probability, with sharp rate Theta_K(n^-2) for the event that any of the small-cycle statistics is nonzero. Indeed F_u>0 iff some C_d>0 with d|u.

The following gives the nontrivial conditional law. For residual partitions alpha',beta' of equal size r>=0 with at least one matching power u<=K, assign probability
\[
 \pi_K(r,\alpha',\beta')=\frac1{Q_U z_{\alpha'}z_{\beta'}}.
\]
Assign zero to other residual pairs. This is a probability distribution by definition of Q_U. Conditional on U, with probability 1-O_K(1/n) the original types share a unique cycle length L=n-r>n/2, because the failure is contained in the union of the failure events just bounded for singleton A. The distribution of its residual pair, with a cemetery state on failure, approaches pi_K in total variation with error O_K(log n/n). To see this, the exact weight for r<n/2 conditional on U is 1/((n-r)^2 z_alpha' z_beta' Pr(U)). The relative denominator is Q_U/n^2 times 1+O_K(log n/n). Summing the absolute weight differences from replacing (n-r)^-2 by n^-2 uses sum r q_U(r)=O_K(log n), and the omitted residual tail is O_K(1/n). The cemetery mass is O_K(1/n). The analogous conditional statement holds for any fixed intersection A, with matching constraints and Q_A in place of U.

## 4. Explicit nontrivial statistic profiles and fixed-subset probability

Fix a residue class of n modulo m_0=lcm(1,...,K). Sample a residual pair from pi_K. For this fixed residual pair, put L=n-r. Once L/K>r, the long-cycle output lengths cannot coincide with residual output lengths. Put d_u=gcd(L,u), which is constant along the residue class. The exact fixed-point counts of powers on the common-long-cycle configuration are the following polynomials in L:
\[
 f_u(L)=(L/d_u)^{d_u}d_u!\,z_{(\alpha')^u}
        {\bf1}_{(\alpha')^u=(\beta')^u}.
\]
They follow by multiplying centralizer orders of the disjoint output cycle-length sets. Define the polynomials
\[
 c_j(L)=\frac1j\sum_{u\mid j}\mu(j/u)f_u(L),
 \qquad y_k(L)=\sum_{\lambda\vdash k}
 \prod_{j=1}^k\binom{c_j(L)}{m_j(\lambda)}.
\]
The binomial is interpreted as the ordinary falling-factorial polynomial. For sufficiently large L in the residue class these are the actual C_j and Y_k, respectively. All their nonzero leading coefficients are positive since the values are nonnegative integers for infinitely many such L.

Thus the joint conditional asymptotic law is explicit: select the countable residual pair according to pi_K, evaluate the stated polynomial profiles, or retain each profile's degree and leading coefficient for a scale-free limit. More precisely, for every fixed finite residual set the profiles hold exactly for all sufficiently large n in the residue class, and the total variation bound on residual types implies that this polynomial-mixture model approximates the entire conditional law with error tending to zero. A fixed finite residual set captures arbitrarily high probability because pi_K is a probability distribution. In particular, conditional probability that Y_k>0 converges to the pi_K mass of pairs with y_k not the zero polynomial.

Taking K=k, write
\[
 Q_{k,\rho}=\sum_{\substack{r,\alpha',\beta'\vdash r\\
    \exists u\le k:(\alpha')^u=(\beta')^u\\
    y_k\not\equiv0}}\frac1{z_{\alpha'}z_{\beta'}},
\]
where rho=n mod lcm(1,...,k) determines the polynomials as above. The series converges and 1<=Q_(k,rho)<=Q_U: the empty residual pair is included, since it gives F_1=L and hence many fixed k-subsets for large L. Since Y_k>0 implies U, we obtain along this residue class
\[
 \Pr(Y_k>0)\sim Q_{k,\rho}/n^2.
\]
The residue-dependent constants are explicit convergent sums with a finite algorithm to test each polynomial. This determines both the ordinary degenerate limit law and the rare-event structure hidden by it. It is not a claim that the conditional unscaled counts converge to a finite nonzero random variable; polynomial growth depends on the sampled residual types and the residue.

## 5. Prior art, evidence, and scope

For A={1}, q_A(n) is the classical probability that two independent uniform permutations are conjugate. Flajolet, Fusy, Gourdon, Panario and Pouyanne, *A hybrid of Darboux's method and singularity analysis in combinatorial asymptotics*, EJC 13 (2006), R103, Proposition 4, obtain q(n)=Q/n^2+O(log n/n^3), including higher oscillating terms. Blackburn, Britnell and Wildon, *The probability that a pair of elements of a finite group are conjugate*, JLMS 86 (2012), 755–778, DOI 10.1112/jlms/jds022, give an elementary proof of the leading asymptotic by long-cycle analysis. The single ordinary conjugacy result is prior art, not claimed novel. Here we extend it to arbitrary finite simultaneous power collisions with an explicit factorization and conditional residual law, giving the joint statistic distribution requested in Bouthat–Tripathi Problem 1. Scoped searches for power-conjugacy collision probabilities and follow-ups to the 2026 paper did not locate this general result; independent comprehensive priority review is still needed.

The exact checker ../sims/check_random_pair.py compares block products with direct summation over type-signature weights for all nonempty subsets A of {1,2,3,4}, n=0,...,24 (375 comparisons), and checks the conditional long-cycle formulas for 11,028 residual-type/long-length combinations. These checks passed. The proofs above do not use extrapolation from finite tests.

The full finite formula determines all values of k, including growing k. The quantitative limiting theorem is for fixed K and k, not growing K or k. Problem 6 (random Young diagrams) remains separate.
