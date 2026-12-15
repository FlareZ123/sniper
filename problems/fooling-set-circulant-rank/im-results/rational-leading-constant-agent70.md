# Sharp asymptotic constant for rational circulant fooling-set matrices

Agent 70, 2026-12-15. Companion to FHLT (2015), Question 6.2. **Author-level proof; independent review pending.** This does not constitute a second original-problem count. The original source asks about the exponent over characteristic-zero fields; the present strengthening determines the optimal asymptotic coefficient for rational circulants, not arbitrary real or complex circulants.

## 1. The theorem

Let K be a real number field of degree D over Q, and let M be an n-by-n circulant fooling-set matrix with entries in K and rank r. Write tau(n) for the number of positive divisors. Then

\[
  r^2 \ge 4n-12D\tau(n)^2 n^{5/6}.
\]

Consequently, for rational matrices, or along any sequence for which D tau(n)^2 = o(n^(1/6)),

\[
  n \le (1/4+o(1))r^2.
\]

The coefficient 1/4 is optimal even for integer matrices with all entries in {-1,0,1}. In fact, if N_Q(r) is the largest order of a rational circulant fooling-set matrix of rank exactly r, then

\[
  N_{\mathbb Q}(r) \sim r^2/4 \qquad(r\to\infty).
\]

For the lower bound at every r >= 6, see the independent CRT construction in `independent-review-agent70.md`, which gives order at least floor((r+1)^2/4)-4. For the upper bound, the general fooling-set inequality r^2 >= n (or its real improvement) ensures the maximum is finite. The new estimate applies to any sequence of maximizers, whose orders tend to infinity by the construction. The general characteristic-zero noncirculant coefficient 1/2 is thus strictly larger than the rational circulant coefficient.

## 2. Fourier support and arithmetic weights

Write G = Z/nZ, and M_(x,y)=f(y-x). Normalize the common diagonal f(0) to 1. The fooling-set condition says

\[
  f(x) f(-x) = \mathbf 1_{x=0}.
\]

For zeta = exp(2 pi i/n), let lambda_j = sum_x f(x) zeta^(jx), and S = {j in G : lambda_j != 0}. Circulant diagonalization over C gives |S|=r; extension of scalars does not change rank. Since f is real, lambda_(-j) is the conjugate of lambda_j, so S=-S. Fourier transform of the pointwise product gives

\[
  1 = \frac{1}{n}\sum_{j\in G}\lambda_j\lambda_{j-k},\qquad k\in G.
\]

Thus for every k some j and j-k both lie in S; hence S-S=G and, by symmetry, S+S=G. Nothing about the signs or sizes of individual nonzero eigenvalues is required below.

For every divisor d of n, let S_d be the subset of S consisting of residues of additive order d (equivalently zeta^j has multiplicative order d), and put w_d=|S_d|. Only active conductors d with w_d>0 will be used. Because f has coefficients in K, if lambda_j!=0 then every K-conjugate of the corresponding value at a primitive d-th root is nonzero. The orbit has size [K(zeta_d):K], at least phi(d)/D, since [K(zeta_d):Q]>=phi(d). (K(zeta_d)/K is a splitting field extension, and the conjugate roots are all primitive.) Therefore

\[
  w_d\ge\varphi(d)/D,\qquad d\le D\tau(n)w_d\le D\tau(n)r.
\]

The second inequality uses d/phi(d)=product_{p|d} p/(p-1) <= 2^omega(d) <= tau(d) <= tau(n). In particular for rational entries each active S_d is the entire conductor stratum, but the proof only needs the lower bound on its size. We emphasize that this argument cannot be applied with D=1 to arbitrary real or transcendental entries.

## 3. Conductor graph and weighted Mantel theorem

If r>=2 sqrt(n), the asserted inequality holds immediately. Otherwise every active d satisfies d<2D tau(n) sqrt(n). Set

\[
  B=\frac{n^{1/6}}{3D\tau(n)}.
\]

If B<1 the error term is >=4n, so the claimed inequality is trivial. Assume B>=1. Call a residue k good if gcd(k,n)<=B; the convention gcd(0,n)=n is used. At most

\[
  \sum_{a\mid n,\ a>B} n/a\ \le\ n\tau(n)/B
     =3D\tau(n)^2 n^{5/6}
\]

residues are not good. Each good residue has additive order >=n/B and, by S+S=G, can be represented as s+t with s in S_d and t in S_e for some active conductors. The order of s+t divides lcm(d,e). Moreover d!=e, since d<n/B (from the active conductor bound). Thus every good residue belongs to S_d+S_e for an unordered edge of the following graph: its vertices are the active conductors and it has an edge between distinct d,e iff lcm(d,e)>=n/B.

This graph is triangle-free. For any d,e,f dividing n,

\[
  \operatorname{lcm}(d,e)\operatorname{lcm}(e,f)\operatorname{lcm}(f,d)\le ndef.
\]

Indeed, for each prime, sort the valuations a<=b<=c<=N=v_p(n); the exponent on the left is b+2c while the exponent on the right is N+a+b+c, and c<=N+a. Three edges would imply

\[
  def \ge n^2/B^3=27(D\tau(n))^3 n^{3/2},
\]

contradicting d,e,f<2D tau(n) sqrt(n), whose product is <8(D tau(n))^3 n^(3/2).

Assign vertex d the positive integer weight w_d. Replace it by w_d independent copies and replace each edge by the corresponding complete bipartite graph. This is a triangle-free graph on r=sum_d w_d vertices with E=sum_{edges {d,e}} w_d w_e edges. Mantel's inequality gives 4E<=r^2. For completeness, one proof inducts on the vertex count: remove the endpoints of any edge, leaving a triangle-free graph. Every other vertex meets at most one removed endpoint, so at most r-1 edges are removed; the bound follows from (r-2)^2+4(r-1)=r^2. An edgeless graph is trivial. This induction and the literal integer-weight blow-up are kernel-checked in the accompanying Lean file.

By commutativity, S_d+S_e does not depend on the ordering of the edge, and its size is <=w_d w_e. Therefore

\[
  n-3D\tau(n)^2 n^{5/6}\ \le\ \#\{\text{good residues}\}\ \le E\le r^2/4.
\]

This proves the theorem. The divisor estimate tau(n)=O_epsilon(n^epsilon) for every epsilon>0 is elementary: for primes p>=2^(1/epsilon), a+1<=2^a<=p^(epsilon a); for the finitely many smaller primes the ratios (a+1)/p^(epsilon a) have finite supremum over a>=0. Multiplication over the factorization of n proves the estimate. In particular tau(n)^2 n^(-1/6)->0, as required for rational and bounded-degree fields.

## 4. Exact additive-separable classification

A structural companion explains the CRT constructions. Let X,Y be nontrivial finite abelian groups and f(x,y)=g(x)+h(y) a function into any field, satisfying f(0,0)=1 and f(x,y)f(-x,-y)=0 for (x,y)!=(0,0). Up to exchanging X,Y, necessarily

\[
 f(x,y)=\mathbf1_{x=0}-H(y),\quad H(0)=0,\quad
 H(y)\in\{0,1\},\quad H(y)+H(-y)=1\ (y\ne0).
\]

In particular the orientation group Y must have odd order (this follows from impossibility of a nonzero self-inverse y, including in characteristic two). Conversely every such function satisfies the fooling-set condition.

Proof. Put A(x)=f(x,0), C(y)=f(0,y), so f=A+C-1 and A(0)=C(0)=1. For nonzero x,y, A(x)A(-x)=C(y)C(-y)=0. Choose representatives of each inverse pair (including singleton pairs) so that A(-x)=C(-y)=0. For every such x,y the opposite value f(-x,-y)=-1, so A(x)+C(y)=1. Since both sets of representatives are nonempty, A(x)=a and C(y)=c are constants on them, with a+c=1. The cross pair (x,-y),(-x,y) has product (a-1)(c-1)=0. Hence (a,c)=(1,0) or (0,1). In the second case A vanishes away from 0, and C is 1 on each chosen representative and 0 on its negative. Put H=1-C. A representative equal to its negative would force C=1 and C=0, impossible. The other case is symmetric. The converse follows by checking x=0, y=0, and both nonzero, or directly from H(y)H(-y)=0 and (1-H(y))(1-H(-y))=0 for y!=0.

For real entries, each nontrivial Fourier coefficient of H has real part -1/2, by transforming H+H^rev=1-delta_0. Thus the spectrum of f on X x Y consists of all nontrivial axis frequencies plus its possible trivial frequency. If a=|X| and b=|Y|, the trivial coefficient is b-a(b-1)/2. It vanishes only at a=b=3: for a>=3, b=a/(a-2)=1+2/(a-2), and b is odd >=3. Consequently the rank is a+b-1 except in that one case, when it is a+b-2. In particular, if a,b are coprime (the cyclic CRT case), it is exactly a+b-1.

No sum of functions of three or more independent nontrivial group coordinates can have the fooling-set property. Restricting to any two coordinates and the other coordinates zero would force exactly one coordinate axis to have the delta pattern and exactly one to have the oriented pattern. This is impossible for three axes, since each pair would have to contain different types; the patterns differ on every nontrivial group where the oriented pattern exists.

## 5. Exact minimum rational rank for orders with simple prime factorizations

Let R_Q(n) be the minimum rank among rational circulant fooling-set matrices of order n. The following finite formulas are additional companions, not additional original-question counts. They use rational Galois invariance of the conductor strata. All upper bounds below are attained with entries in {-1,0,1}.

### 5.1 Prime powers

For odd primes p and a>=1, R_Q(p^a)=p^a-p^(a-1). For p=2, R_Q(2^a)=2^(a-1)+1; R_Q(1)=1.

Indeed primitive frequencies must be present: otherwise every frequency order divides n/p, and f has period n/p, contradicting f(n/p)f(-n/p)=0. Thus at least phi(n) eigenvalues are nonzero. For odd p this is attained by f supported at 0 and n/p with values 1,-1. Its nonzero displacement is not self-inverse and has no opposite support; its eigenvalues 1-zeta^(j n/p) vanish exactly at multiples of p. For n=2^a the primitive stratum alone is impossible, since every frequency is odd and would imply f(n/2)=-f(0)=-1 at a nonzero self-inverse displacement. Thus rank>=n/2+1. The half interval f(j)=1 for 0<=j<n/2, and 0 elsewhere, has the fooling-set property and Fourier support consisting of the trivial frequency and all odd frequencies, by summing a geometric series. It attains the claimed rank.

### 5.2 Two distinct primes p<q

R_Q(pq)=p+q-1, attained by the CRT construction with one odd orientation factor.

Use the conductor costs 1,p-1,q-1,(p-1)(q-1). If the full conductor pq is absent, Fourier inversion gives an additive-separable function on Z_p x Z_q; section 4 forces rank p+q-1. If p>=3, q>=5, the full conductor alone costs (p-1)(q-1)>=p+q-1. For p=2, if both q and 2q are active their cost 2(q-1)>=q+1. Otherwise, when 2q is active and q is absent, write f(x,y)=a+(-1)^x h(y) for x in Z_2. The origin and the nonzero self-inverse element (1,0) force a=h(0)=1/2. For y!=0 the pair equations at x=0 and x=1 yield h(y)+h(-y)=0 and h(y)h(-y)=-1/4, so h(y)=+/-1/2. Thus h has nonzero mean 1/(2q), and both x-only conductors 1 and 2 are active. Rank is q+1. This covers all cases, including q=3.

### 5.3 Three distinct primes p<q<s

R_Q(pqs)=pq+s-1. Upper bound: use the coprime CRT factors pq and s.

If a conductor containing both q and s is active, it costs at least (q-1)(s-1)>=pq+s-1 except p=2,q=3,s=5. For p=2,q=3,s>=7 this inequality reduces to s>=7. For q>=5 use p<=q-2 and s>=q+2; the difference is (q-2)s-q(p+1)+2 >= (q-2)(q+2)-q(q-1)+2=q-2>0.

For the exceptional order 30, if conductor 15 or 30 occurs, its cost is 8. Rank<10 allows at most one additional dimension, necessarily conductor 1 or 2. With 15 active, period 15 is impossible, forcing the sign conductor 2 as the extra one; thus f(x,u)=G(u)+b(-1)^x on Z_2 x Z_15, where G has mean zero. The origin and self-inverse conditions force G(0)=b=1/2, and both parity pair conditions for u!=0 imply G(-u)=-G(u), G(u)=+/-1/2. This gives nonzero mean, contradiction. With conductor 30 active, the self-inverse condition forces the extra conductor 1, so f(x,u)=a+(-1)^x G(u) where G has mean zero. The same equations give G(0)=a=1/2 and G(-u)=-G(u) for u!=0, again impossible. Thus this exceptional case also costs >=10.

It remains to consider spectra with neither qs nor pqs active. Use CRT coordinates x,y,z in Z_p,Z_q,Z_s. For each x the function F_x(y,z) is additive-separable; F_0 has the normalized fooling-set property and section 4 forces it to be either delta_y-H_z or delta_z-H_y. Consequently both nontrivial y and z Fourier sectors are nonempty. The y sector (frequencies y!=0, z=0) consists of all q-1 frequencies with x-frequency zero, or all (p-1)(q-1) with x-frequency nonzero, or both; likewise for z. If either sector has only zero x-frequency, its variation is independent of x, so the full function is additive-separable across that coordinate and the other two coordinates combined. Section 4 then gives rank exactly q+ps-1 or s+pq-1, both >=pq+s-1 since (p-1)(s-q)>0.

Otherwise, if p>=3, the two sectors cost at least (p-1)(q+s-2). Its difference from pq+s-1 is (p-2)s-q-2p+3, which is positive for p>=5 (use q<=s-2 and s>=p+4), and at least -1 for p=3 (use s-q>=2). At least one x-only frequency is active, since F_0 has nonzero mean on the y,z coordinates by section 4, for distinct primes. This completes the bound for p>=3.

If p=2, F_1(0,0)=0 and F_1(y,z)F_1(-y,-z)=0 everywhere. Write F_1(y,z)=g(y)+h(z) with g(0)=h(0)=0. If both vary, choose y with g(y)!=0 and z with h(-z)!=0. The axis products force g(-y)=h(z)=0, making the cross product nonzero. Hence F_1 varies in at most one coordinate. At least one coordinate sector therefore contains both parities of x-frequency (F_0 varies and F_1 does not). If both do, the cost 2(q+s-2)>=2q+s-1 finishes. The only other case is a full-parity sector plus a sign-only sector. In the latter sector F_1 varies as the negative of F_0, with its constant adjusted to give F_1(0,0)=0. It cannot be the delta axis: that would give F_1=1-delta on that axis, violating its opposite product. It must be the oriented axis, giving F_1=H on it and constant in the delta coordinate. Let a,b be the distinct odd primes q,s in delta and orientation order. The two means of F_0 and F_1 are 1/a-(b-1)/(2b) and (b-1)/(2b); both their sum 1/a and their difference 1/a-(b-1)/b are nonzero. Hence both x-only modes occur, adding 2 to the sector cost. The minimum possible cost is 2(q-1)+(s-1)+2=2q+s-1. This proves the claimed formula for three distinct primes.

## 6. Scope, evidence, and reproducibility

Source: M. Friesen, A. Hamed, T. Lee, D. O. Theis, *Fooling-sets and rank*, European J. Combin. 48 (2015), 143-153, DOI 10.1016/j.ejc.2015.02.016, arXiv:1208.2920v3, Question 6.2. Search on 2026-12-15 for combinations of circulant fooling-set matrix, rational rank, leading constant, cyclotomic/Fourier, and 1/4 returned the source and related noncirculant or positive-characteristic work, not the conductor-Mantel bound or these exact rational order formulas. This is a scoped search, not proof of worldwide novelty; independent literature review remains required.

The Lean companion `../sims/CyclotomicMantel70.lean` proves weighted Mantel for arbitrary finite lists and integer weights by graph blow-up, the prime-valuation triangle inequality, a corresponding integer cubic contradiction, and the local additive cross-orientation calculation over integers. Fourier diagonalization, cyclotomic field degree, the application to conductor graphs with real-valued threshold B, asymptotics, and the exact rank classifications are analytic proofs here, not full Lean formalizations. The Python companion `../sims/cyclotomic_constant70.py` tests the literal divisor inequality, weighted graphs, exact rational eigenvalue supports, and small prime-power/two-/three-prime cases. The tests are diagnostics, not the proof of the all-order results.

The arbitrary-real circulant coefficient remains open in this dossier. No conclusion that all real circulant patterns admit low-degree or rational realizations is used. The Fourier-support covering step works for arbitrary real entries, but the degree lower bound on active conductor sizes does not.
