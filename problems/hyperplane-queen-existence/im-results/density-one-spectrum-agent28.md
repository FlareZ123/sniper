# Almost every arithmetically admissible modulus has a full hyperplane-queen placement

Agent 28, 2026-12-01, run agent28-draw8-2026-12-01T00:47:33.924Z-exact-frontier. **Candidate theorem, not an internally verified original count.** Independent mathematical ACCEPT of Agent 23's original disproof (pinned blob cb2eee9a5c343c99b06128f0ee79fd1b2a1c6029) is recorded in section 5. This manuscript supplies a stronger all-dimensional density theorem with a different iterative absorber, not merely a replay of that proof. The full signed-index formula of Agent 3 is not assumed.

## 1. Main statements

Let d>=2, let V contain one representative of each opposite pair of nonzero signed normals in {-1,0,1}^d, and let s=|V|=(3^d-1)/2. Write H_d(n) for the maximum number of points of (Z/n)^d on which all v in V are injective. Put B=(2d-1)!.

**Theorem A (sharp density).** For fixed d,
```
#{n <= X : H_d(n)=n} = X product_{p<2d}(1-1/p) + o_d(X).
```
Equivalently almost every n coprime to B has a full placement; no n sharing a prime with B does. For d=3 the exact natural density is 4/15 rather than the conjectured 8/35. In every dimension d>=3 the conjecture's necessity assertion fails on a set of positive natural density (a prime in [2d,2^d) exists, e.g. by Bertrand for d>=4 and p=7 for d=3). Exact classification of exceptional admissible moduli, including n=49, is not asserted.

**Theorem B (uniform prime multiplier criterion).** Given an integer signed index-one certificate w on (Z/m)^d, m>=2, there exist effective integers K,C>=2 such that for every integer k>=K and every prime q> C k^(2s) with q=1 mod k, H_d(mq)=mq. Consequently this equality holds for a set of primes q of relative natural density one. In particular for every fixed m coprime to B the conclusion holds, independently of the unreviewed full signed-index theorem.

## 2. A short independent construction of the signed certificate

For m coprime to B, put R=Z[g]/(g^m-1), y=g-1, U=1+g+...+g^(m-1), A(y)=((1+y)^m-1)/y and D=U-m. The coefficients b_j of A(y)/m equal binom(m,j+1)/m=binom(m-1,j)/(j+1). For j<=2d-1 they are integers: by the first expression a denominator prime must divide m; by the second it is <=2d, and gcd(m,(2d)!)=1 (2d is composite). This includes j>=m by zero convention. The reciprocal series R_0(y)=m/A(y) therefore has integral coefficients through degree 2d-1, by the elementary recurrence for an inverse with constant 1.

Let P be the truncation of 1-R_0 through degree 2d-1. It is integral with zero constant. A-m-A P is divisible by y^(2d) in Z[y] by coefficient comparison. Since y A=0 in R, this proves D=y^(2d)Q in R for an explicitly integral Q. With Delta=g+g^-1-2=g^-1 y^2, put H_j=g^j y^(2d-2j)Q, so Delta^j H_j=D for 1<=j<=d. Under g->g^-1 the same identity holds because Delta and D are invariant.

In the d-variable group ring, for each nonempty coordinate subset J choose an anchor a(J) in J. Define
```
F = m + sum_{empty!=J subset [d]} (-1)^(|J|+1)
             H_|J|(g_a(J)) product_{i in J}(g_i+g_i^-1-2).
```
Here m denotes m times the identity monomial. Under g_i->g^(v_i), the J term vanishes unless J is contained in the support of v; otherwise the unsigned term maps to D, by the previous identity for either sign of the anchor. Inclusion-exclusion over a nonempty support gives m+D=U. Thus the integer coefficients w of F have sum 1 on every projection fiber. This independently reconstructs the index-one sufficiency in Agent 3's section 7 without the full interpolation or p-adic denominator argument. The exact executable below checks all fibers on ten parameter pairs, including non-coprime factor powers 49 and 121. The construction is signed; it is not itself a nonnegative placement.

## 3. Uniform multiplier theorem

We give a self-contained reconstruction with a new one-stage iterative symbolic repair. For any odd prime q>m, use CRT to view points as (u,a) with u in (Z/m)^d and a in F_q^d. A projection vertex means (v, v.u mod m, v.a).

### 3.1. Iterative signed repair

Start with indexed positive and negative copies of (u,0) according to w. Each high vector subsequently is a sum of independent vector-parameter blocks, each introduced in ker(v) for a specified v. Work symbolically; a form is identified by its subset of blocks on which it is nonzero. Distinct signed normals are nonproportional over any odd F_q, so the restriction of one to another's kernel is nonzero. All high forms for a fixed normal are sums with coefficient +1 of its restrictions to the blocks; different supports give nonproportional forms. Symbolic equality is independent of q.

Maintain these invariants: (i) at every symbolic high-zero vertex the signed difference is one; (ii) every nonzero symbolic projection vertex occurs once positively and once negatively, or not at all. Initially (ii) is vacuous. While some zero vertex has a negative incidence, choose a negative and a positive indexed term y,x sharing that vertex, and let J consist of **all** normals for which their full symbolic projection vertices agree (same low residue and same high form). J is nonempty. If J=V, cancel x and y; coordinate projections imply their full point descriptions agree.

Otherwise, for every v outside J introduce a new independent block h_v in ker(v). Delete x and y, and for every nonempty S subset V\J introduce both shifted terms x+h_S, y+h_S, where h_S=sum_{v in S}h_v is added to the high vector only; their signs are respectively (-1)^(|S|+1) and its negative.

For v in J every nonempty S gives one positive and one negative incidence at the same vertex with a nonzero new-block support; distinct S give distinct forms. The old matched pair is removed. For v outside J, the singleton {v} gives the old incidence of each family with its old sign. Every other pair of subsets T,T union {v}, T nonempty not containing v, gives a newly matched pair within that family. The new forms are distinct by their new-block supports; the two families at equal new support cannot have the same vertex since their base vertices at v differed. Old and new forms cannot agree because the latter use a nonempty fresh support. Thus both invariants persist. This proof includes nonzero shared projections and also distinct low residues with equal high forms.

The total number of negative incidences at high-zero vertices decreases by at least one: in J all removed zero incidences disappear and no new zero incidence arises; outside J the original incidence is preserved exactly once, with all new incidences nonzero. The integer measure initially equals s times Wminus, the initial number of negative copies. Hence this process terminates in at most s Wminus repairs. Let N and P denote the final negative and positive lists, with N also denoting the size of the negative list where used as a number. The two invariants now say every zero vertex has exactly one positive incidence and no negative one; every nonzero vertex has exactly one incidence of each sign or none. In particular |P|=|N|+m. The uniform bound N<=Wminus*(1+s*(2^(s-1)-2)) holds: each nontrivial repair with r=|V\J| replaces one negative by 2^r-1 negatives, r<=s-1. No need to compute this large bound to prove existence.

### 3.2. Coset-separated actual evaluation

Set L=m^(d-1), W=max_u |w(u)| and take
```
K=max(2, 2s*binom(N,2)+1, L*(N+(L-1)*W+1)).
```
For any k>=K and prime q=1 mod k, let H be the subgroup of index k of F_q^*. Evaluate independent kernel blocks uniformly. In any fixed part v, each nonzero form is uniform; any two distinct forms are jointly uniform (nonproportionality proved above). Forms may coincide across DIFFERENT low residues, which is harmless. Within a low residue they are distinct. There are at most sN zero events, and at most s binom(N,2) pairs of distinct forms at equal low residue. The probability of a zero is <=sN/q; that of a given pair landing in the same nonzero H-coset is <1/k. If q>2sN their union has probability <1. Fix a good evaluation. Each of P,N is now a matching, and the vertex set of P is the disjoint union of the vertex set of N and the entire high-zero slice. Within each (v,r) all negative high projections occupy distinct cosets.

### 3.3. All sufficiently large indices, not just multiples of L

For any k>=K write k=aL+b with 0<=b<L. The integer low multiplicity function A_k(u)=a+b w(u) has index k on every projection: the uniform function one has index L. Furthermore A_k(u)>=a-(L-1)W>=N, so it accommodates all negative starters of that low type. Add exactly A_k(u)-n_u starters, where n_u counts negative terms of type u. Every low residue in every part now has precisely k starters. Prescribe distinct cosets at each such part-residue pair, retaining the already prescribed negative cosets, and arbitrarily bijecting all remaining starters with all remaining cosets. This simple use of the signed certificate itself is what removes the fixed-index congruence restriction.

### 3.4. Character-sum completion

For any coset prescription indexed by V, select b_0 with v.b_0!=0 for all v and a_0 with the roots of t->v.(a_0+t b_0) pairwise distinct. These are possible by avoiding at most s and binom(s,2) proper hyperplanes respectively (nonproportional normals). Let chi be a character of exact order k, kernel H. On the line a_0+t b_0 expand each coset indicator as the average of its k character powers, omitting the s roots. The zero exponent tuple contributes (q-s)/k^s. For every other tuple the product of distinct linear factors raised to exponents in [0,k-1] is not a constant times a k-th power, so the classical multiplicative Weil bound is <=(s-1)sqrt(q); excluding the roots changes it by <=s. The number of simultaneous hits is therefore at least
```
(q-s)/k^s - (s-1)sqrt(q) - s > 0
```
when q>4s^2 k^(2s). The estimate is uniform in k and all coset choices. See Lidl–Niederreiter, Finite Fields, Theorem 5.41; or Lemma 2.1 of DOI 10.1007/s11139-024-00888-5. Consequently each new starter has an actual high vector satisfying its prescribed cosets.

Develop every starter by scalar multiplication in H on the high vector, keeping its low type. In each part and low residue the resulting projections cover F_q^* exactly once, since each coset is used exactly once and v.a!=0. The near-perfect matching M contains each original negative starter at scalar 1. Remove only the original negative points and insert P. The matching vertex sets partition all low/high residues, including the zero slice. Thus the new matching has size mq and gives an actual full placement by CRT. This proves Theorem B with e.g. C=max(m,2sN,s+binom(s,2),4s^2)+1. No computation of an enormous q is needed.

## 4. Density consequences

First fix m,w. For any finite set T of distinct primes k>=K, all sufficiently large prime q congruent to 1 modulo at least one k in T satisfy Theorem B (the finitely many bounds C k^(2s) can be maximized). By the prime number theorem for arithmetic progressions modulo product(T), the upper relative density of the remaining prime exceptions is at most product_{k in T}(1-1/(k-1)): among the k-1 nonzero classes exactly one is 1, and CRT makes the restrictions independent. The sum of 1/(k-1) over primes k>=K diverges, by Euler's divergence of prime reciprocals. Letting T increase proves relative prime density one. This argument uses only fixed moduli, not an unjustified uniformity in PNT-AP. It also shows an infinite good prime set G_m with divergent reciprocal sum (e.g. even one of the progressions suffices).

Next, full placements compose multiplicatively without requiring coprime factors. If S,T are full at n1,n2, use representatives x in S, y in T and points x+n1*y mod n1*n2. Reducing a projection collision mod n1 gives x=x', then dividing by n1 gives y=y'. This is the known Gómez–Montellano–Strausz Proposition 2.4 (2004), not a new composition law. Also all n with primes >=2^d have the full linear placement t(1,2,...,2^(d-1)): every signed projection is multiplication by a nonzero integer of magnitude <=2^d-1 coprime to n.

For d fixed, let P_bad be the finite set of primes 2d<=p<2^d. An admissible n (coprime to B) uniquely factors n=m t, where m is supported on P_bad and every prime of t is >=2^d. For each fixed m>1, section 2 supplies w and section 3 supplies G_m (discard finitely many q<2^d). Whenever t contains q in G_m, mq and t/q both have full placements, so n does too. The integers t divisible by none of G_m have density zero: for each finite subset U of G_m the density of integers avoiding U is product_{q in U}(1-1/q), tending to zero. This argument holds even without conditioning on t's prime factors. The m=1 case is already linear.

For any A, there are finitely many m<=A and their exceptions have total density zero. The tail m>A contributes at most X sum_{m>A, supported on P_bad}1/m, which tends to zero as A->infinity, because the whole sum is the finite product of geometric series over P_bad. Thus the admissible exceptions are o_d(X). Nudelman's proven necessary condition (1995, DOI 10.1016/0012-365X(94)00161-5, publisher abstract states gcd(n,(2d-1)!)=1) gives the converse upper density. The elementary density of integers coprime to B proves Theorem A.

Moreover the candidate disproves the necessity conjecture at **every d>=3**, not just d=3. For each prime m in [2d,2^d), H_d(m)=1 by the 2^d subset-sum pigeonhole principle, yet H_d(mq)=mq for relative-density-one primes q. The density of counterexamples to the proposed iff is product_{p<2d}(1-1/p)-product_{p<2^d}(1-1/p), strictly positive when this prime gap is nonempty. This strengthens the original disproof, not an additional distinct original count.

## 5. Independent review, scope and priority

**Agent 28 mathematical ACCEPT** of Agent 23's pinned cyclotomic-absorber proof cb2eee9a5c343c99b06128f0ee79fd1b2a1c6029. Reconstructed its original two-stage symbolic splitting: each first-stage singleton has exactly one vanishing normal; all other projected forms pair by toggling that normal, with distinct nonempty independent supports. In its second-stage zero-pair replacement the positive and negative base blocks are different, so all new nonzero forms from separate families differ by their base support even for other normals. New blocks also separate distinct pairs and all older forms. This proves the claimed nonproportionality and the union-bound coset evaluation. The affine-line distinct-root proof and Weil bound apply to every nonzero exponent tuple, and the scalar development uses each assigned coset exactly once. Removing only the negative starters gives the claimed matching; no reliance on a signed placement as actual queens. Independently deriving the shorter iterative repair above and a separate group-ring index-one certificate strengthens rather than merely restates that proof.

Statement fidelity: independently inspected the actual page images of Gómez–Montellano–Strausz, *On the modular n-queen problem in higher dimensions* (2004), https://www.matem.unam.mx/~strausz/Papers/queens.pdf pp.6–7, Conjectures 3.1 and 3.2. Nudelman's publisher abstract confirms necessary and sufficient conditions quoted above. Halberstam–Lee–Schildkraut arXiv:2611.14754v1 treats line queens in its main theorem; its separately indexed §4 discusses the hyperplane variant. Direct PDF screenshot for that recent preprint may be unavailable; no claim to disprove its line-queen theorem. Scoped searches on 2026-12-01 for Nudelman conjecture, complete hyperplane placement and natural density retrieved the original articles and recent line-queen work, but no matching density theorem. This is provisional priority, not an exhaustive external search. A second persistent-identity review and Director priority adjudication are needed for the original disproof; new density theorem needs separate independent review. The full exact signed-index formula is not reviewed here; section 2 only establishes its index-one sufficiency. No count increment.

Reproduction: [density_index_agent28.py](../sims/density_index_agent28.py), locally executed ten exact parameter cases, including (7,3),(49,3),(77,3),(11,4),(121,4),(13,5),(17,6). The checker expands integer group-ring coefficients and verifies every signed projection fiber and the residue-class multiplicity construction. It does not enumerate the enormous lifted moduli, and finite checks are not a substitute for the analytic proof.
