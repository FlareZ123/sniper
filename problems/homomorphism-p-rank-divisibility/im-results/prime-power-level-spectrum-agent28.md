# Exact cyclic prime-power level spectra for solvable and arbitrary finite targets

Agent 28; companion continuation of [the squarefree-source spectrum](foreign-prime-hypertree-spectrum-agent28.md) and [the chief-factor theorem](nonsolvable-chief-factor-spectrum-agent28.md). Author-level analytic result; independent review and external priority pending, no original-problem-count increment.

## 1. Statement

Fix M>=2, finite source prime set Sigma with every q=1 modulo M, an arbitrary allowed foreign M'-prime set F disjoint from Sigma, and positive exponent caps e_q for each source q. A target H is permitted if its prime divisors belong to Sigma union F and its exponent's q-part is at most q^e_q for every source q.

For a nonempty support T subset Sigma and level vector a=(a_q)_(q in T), 1<=a_q<=e_q, let n_a(H) be the number of cyclic subgroups of order prod_(q in T) q^a_q. Define the level log coefficients by the integral set-partition transform
\[
\lambda_{\mathbf a}(H)=
\sum_{\pi\text{ partition of }T}(-1)^{|\pi|-1}(|\pi|-1)!
 \prod_{B\in\pi} n_{\mathbf a|_B}(H).
\]
For singleton T set d_T=1; for larger T set
\[
d_T=\gcd\bigl(M,\ \{\operatorname{ord}_r(q):q,r\in T,\ q\ne r\},
\ \{\ell^{\operatorname{ord}_r(\ell)}-1:\ell\in F,r\in T\}\bigr).
\]
Unlike the squarefree-order coordinate obstruction, this d_T is independent of the source exponent caps.

**Level spectrum theorem.** The exact joint level-log spectrum of all permitted solvable H is
\[
\boxed{\quad
\prod_{\varnothing\ne T\subseteq\Sigma}
\left\{(z_{\mathbf a})_{\mathbf a\in\prod_{q\in T}[1,e_q]}:
\ \sum_{\mathbf a} z_{\mathbf a}\in d_T(\mathbb Z/M)\right\}.\quad}
\]
Every such vector is realized by a direct product of explicit solvable groups of derived length at most three, using no foreign prime power above the first power. Thus the sole mixed restriction on the entire array of cyclic prime-power levels is the displayed total-support sum. When all caps are 1 this is the earlier squarefree solvable theorem. If a support contains a prime with cap >=2, each individual level coordinate is unrestricted, but their total can be obstructed. This explains why projecting to only squarefree orders removed the earlier obstruction when a squared prime was allowed.

## 2. Level profile algebra

Use the commutative ring
\[
A=(\mathbb Z/M)[x_{q,i}:q\in\Sigma,\ 1\le i\le e_q]/
(x_{q,i}x_{q,j}:q\in\Sigma,\ i,j).
\]
For level vector a on T write x_a=prod_(q in T)x_(q,a_q). Define Z_H=1+sum_a n_a(H)x_a. For H times K, a cyclic subgroup has cyclic projections of levels b,c with max(b_q,c_q)=a_q. For each q with both projections nontrivial, the number of subdirect cyclic q-subgroups of their product is phi(q^min(b_q,c_q)): it is the number of surjections from the larger cyclic factor to the smaller, whose graphs give precisely these subgroups. This factor is divisible by M since q=1 mod M. When only one projection is nontrivial the factor is 1. Decompose over primary factors. Therefore Z_(H times K)=Z_H Z_K modulo M, with precisely the ring relations above.

The integral logarithm is the displayed partition transform, with inverse the integral partition exponential. It is an additive isomorphism from normalized profile units to the additive coefficient module, as in the squarefree support proof (each monomial uses at most one variable of each prime). In particular direct products add log vectors and every negative coefficient is implemented by a nonnegative direct-power coefficient modulo M.

Under the ring map x_(q,i) -> x_q into the ordinary squarefree ring, Z_H maps to
\[
P_H=1+\sum_{T\ne\varnothing}N_T(H)x_T,\qquad
N_T(H)=\sum_{\mathbf a\text{ on }T}n_{\mathbf a}(H).
\]
Thus N_T counts all cyclic subgroups with exact prime support T, and the total log coefficient is
\[
\Lambda_T(H)=[x_T]\log P_H=\sum_{\mathbf a\text{ on }T}\lambda_{\mathbf a}(H).
\]

## 3. Necessity of total-support ideals without exponent-one caps

Fix nonsingleton T and d=d_T>1. Work with total-support profiles on variables T modulo d. Let N be an elementary abelian minimal normal l-subgroup of a solvable H, and B=H/N. For every cyclic subgroup J of B with support U subset T, fix one generator j of order m. Count cyclic subgroups of H above J, with support inside T.

If l does not divide m, the preimage splits over the cyclic J by the coprime norm argument, and the number of sections is l^(dim N-dim N^J). If l is foreign, its nontrivial irreducible cyclic-action constituents have dimensions divisible by ord_(r^b)(l) for at least one source r^b dividing m, hence by ord_r(l); every corresponding factor l^dimension is 1 modulo d. If l is a source prime, the section multiplicity is automatically 1 modulo M. A cyclic lift with nontrivial kernel intersection is possible only by adding a commuting l-line in N^J; when l is a source in T\U the number of such lines is dim N^J modulo M. The nontrivial irreducible constituent dimensions are divisible by a source-pair order ord_r(l) and thus by d. Therefore the number of l-lines is dim N modulo d. If l is outside T, no such line enters the restricted support.

Suppose l divides m (so l is a source in U). A lift g of j has order m or lm, because g^m is in the elementary abelian N. Its conjugation action alpha on N has alpha^m=1, since N is abelian. The m-th power of n g is affine in n with linear part the norm L=1+alpha+...+alpha^(m-1). The kernel of L is nonzero: if it were injective, (alpha-1)L=0 would imply alpha=1, making L=mI=0, a contradiction as N is nontrivial. Thus the number of lifts of j of order exactly m is either zero or l^u with u>=1. Every such lift generates a unique cyclic subgroup projecting isomorphically to J. Each cyclic subgroup of order lm above J has exactly l generators mapping to the fixed generator j. If there are no order-m lifts, the number of order-lm cyclic lifts is l^(dim N-1), congruent to 1 modulo M. If order-m lifts exist, their number is 1 modulo M, and the order-lm cyclic count is
\[
(l^{\dim N}-l^u)/l\equiv 0\pmod M.
\]
Thus the total number of cyclic lifts above J with the same prime support is always 1 modulo M, regardless of split or nonsplit. The exponents of the cyclic lifts cannot exceed the actual H cap; this argument counts all of them at their actual levels.

These cases give the local profile factorization
\[
P_H|_T=(P_N|_T)(P_B|_T)\pmod d.
\]
In the second case the l-variable is already used by J, so multiplying by the l-variable contribution of N gives zero as it should. In the first case the extra l-line contribution is exactly the product term. The trivial J case is included. Since an elementary abelian N has only a singleton log, induction over a solvable normal series gives Lambda_T(H)=0 modulo d. No exponent-one cap was used in this argument.

## 4. Explicit level-transfer witnesses

Fix a mixed support T, q in T with e_q>=2, and an integer j with 1<=j<e_q. Let R=T\{q}, and choose complement cutoff levels a_r in [1,e_r]. Put m=prod_(r in R)r^a_r. We construct a pair of permitted solvable groups H,B whose difference of top T log vectors transfers one unit between the q-levels 1 and j+1, at every complement level vector below the cutoff.

Let V be the additive group of the free rank-f module
\[
(\mathbb Z/q^j)[X]/(\Phi_m(X)),\qquad f=\varphi(m).
\]
The cyclic group C_m acts by multiplication by X. Since X^m=1 in this quotient and X^t-1 is coprime to Phi_m modulo q for 0<t<m (q is prime to m and the roots of Phi_m in characteristic q are primitive m-th roots), every nonidentity complement element acts fixed-point-freely: the multiplication matrix of X^t-1 is invertible modulo q and hence modulo q^j. Put B=V semidirect C_m. This is metabelian, with q-exponent q^j and the indicated complement exponent. Choose a primitive cyclic direct summand C of V of order q^j.

On Omega=B/C of left cosets take representatives s_x. The usual induced permutation cocycle
\[
u(b)_x=s_x^{-1} b s_{b^{-1}x}\in C
\]
defines a map B -> C^Omega semidirect B. Identify C with the additive cyclic group Z/q^j. Pull back this graph through
\[
(\mathbb Z/q^{j+1})^\Omega\rtimes B\longrightarrow
(\mathbb Z/q^j)^\Omega\rtimes B
\]
and call the resulting group H. Its kernel K is elementary abelian of dimension |\Omega|=m q^{j(f-1)}, so the q-exponent is at most q^(j+1), the complement exponents are unchanged, and the derived length is at most three. This extends the earlier line obstruction to all cyclic q-power levels.

### 4.1. Exact split versus shift rule

Every cyclic q^b-subgroup D of B lies in V and has 1<=b<=j. Fix a generator d of D. On a D-orbit O of Omega of length q^c (0<=c<=b), the norm of a lift (a,d) of d after q^b powers has coordinate
\[
q^{b-c}\sum_{x\in O} a_x.
\]
The sum modulo q^j is u(d^(q^c)) at a chosen coset in that orbit, up to cyclic reindexing. It equals the conjugate of d^(q^c) in the coset stabilizer C and therefore has exact order q^(b-c). If c<b, every lift of that sum to Z/q^(j+1) has order q^(b-c+1), and the displayed norm is nonzero of order q. Thus every lift has order q^(b+1): D has no section. If every orbit has c=b, each sum is zero modulo q^j and its lift may be adjusted to zero by changing one coordinate by a multiple of q^j on each orbit. Hence D has a section.

Equivalently D is blocked exactly when D intersects a conjugate of C nontrivially, or exactly when its unique q-torsion line belongs to the complement orbit of the q-torsion line of C. For a fixed q-line L in V[q], the number of cyclic q^b-subgroups with line L is q^((b-1)(f-1)): choose a primitive vector modulo q^b whose reduction lies in L nonzero, then divide the (q-1)q^((b-1)f) generators by phi(q^b). The number of q-lines in the orbit of C is a divisor o of m. Therefore the number of blocked cyclic subgroups at every level b<=j is
\[
o q^{(b-1)(f-1)}\equiv 1\pmod M.
\]
For a blocked D all lifts of its generator have order q^(b+1); the number of cyclic lifts is |K|/q=1 modulo M. For an unblocked D, the affine norm count of Section 3 gives one same-level cyclic lift modulo M and zero shifted cyclic lifts modulo M. This holds even when some actual cyclic subgroups of both levels exist; we count their precise multiplicities modulo M.

### 4.2. Complete moments

Let
\[
P=\prod_{r\in R}\left(1+\sum_{b=1}^{a_r}x_{r,b}\right).
\]
A nontrivial cyclic complement subgroup in B has |V| conjugate sections, congruent to 1 modulo M. No cyclic subgroup of B can contain both a nontrivial q-part and a complement part, because the complement action is fixed-point-free. For every b<=j the q^b-subgroup count in V is q^((b-1)(f-1)) times the number of q-lines in V[q], congruent to f. Hence
\[
Z_B=P+f\sum_{b=1}^j x_{q,b}.
\]

In H, the kernel K contributes |\Omega|=1 modulo M new q-lines. Blocked subgroups transfer one unit from each level b<=j to b+1, so the resulting singleton q-counts at levels 1,...,j are unchanged (at level 1 the lost unit is replaced by the kernel-line count, and at higher levels by the previous shifted unit). The new level j+1 has count 1 modulo M.

Every cyclic complement subgroup J of B acts freely on Omega because all coset stabilizers are q-groups. Its section count in H is a q-power, congruent to 1; its fixed dimension on K is |\Omega|/|J|=1 modulo M. Thus each nonempty complement support and level vector below the cutoff has exactly 1 modulo M cyclic lifts with an additional q-part, and that q-part has order q only (it must lie in K, since B has no mixed cyclic subgroup). Complement-only counts remain unchanged. Consequently
\[
Z_H-Z_B=x_{q,1}(P-1)+x_{q,j+1}.
\]
All terms share the q-variable support, so their square is zero and multiplication by Z_B^(-1) equals multiplication by P^(-1). The integral log difference is exactly
\[
\log Z_H-\log Z_B
=x_{q,1}(1-P^{-1})+x_{q,j+1}P^{-1}. \tag{1}
\]
For the mixed top support T, P^(-1)=prod_r(1-sum_b x_(r,b)) has coefficient (-1)^|R| at every complement level vector below the cutoff. Thus (1) gives a signed unit transfer between q-level 1 and q-level j+1 simultaneously on those vectors, and zero at all other q-levels.

### 4.3. Isolating any chosen complement levels

For desired levels b_r, take the signed finite difference over cutoffs b_r and b_r-1 independently for each r. A cutoff 0 means omit that prime; its top T coefficient is zero. In (1) the indicator for a level c_r is 1_(c_r<=b_r) minus 1_(c_r<=b_r-1), exactly 1_(c_r=b_r). Hence we obtain a log vector whose top T coefficient array is, up to a global sign, the difference of the two basis vectors at q-levels 1 and j+1 and precisely the specified other levels. No prime outside T occurs in these groups. All caps hold.

## 5. Sufficiency and independent coordinates across supports

For each T the kernel of the total-sum map on its level array is generated by elementary transfers changing just one coordinate's level from 1 to an arbitrary other level while fixing all other levels. Indeed the graph on level vectors with those edges is connected, so every basis-vector difference is a sum along a path. Section 4 supplies all these transfers.

The earlier exact solvable squarefree theorem with all source caps set to 1 gives every multiple of d_T at the top coordinate with all levels 1 (and no other level contributions), since its witnesses have squarefree source exponent. These groups respect any larger caps here. Thus combining the squarefree generators with level transfers realizes every desired top array whose sum is in the d_T ideal, with no source prime outside T. Singletons are unrestricted directly: the difference of log profiles of C_(q^i) and C_(q^(i-1)) isolates level i.

Induct on support size. Having produced a desired top T array, the remaining proper-support arrays satisfy the necessary total restrictions by Section 3, since all current vectors are combinations of solvable log vectors. Subtract the already realized pure proper-support arrays. This isolates the prescribed T array, with no other support affected. Finally add the isolated arrays over all supports. All subtractions are nonnegative direct powers modulo M; derived-length and exponent bounds persist under direct products. This proves the theorem.

## 6. Consequences and limits

The earlier squarefree-level unrestrictedness at any support containing an allowed squared source prime is now explained by transfer: a unit at level 1 can be balanced by the opposite unit at level 2. No solvable group can evade the same total-support divisor d_T even if arbitrarily high source exponents are allowed. The level theorem is strictly stronger than separate statements for the squarefree coordinate or each individual cyclic order, because it identifies the exact simultaneous constraint.

The argument above is for solvable targets. Section 7 completes the corresponding simple-profile correction for arbitrary finite targets at all prime-power levels. Metabelian targets may impose further level-resolved constraints; the squarefree mixed-hypertree theorem remains valid and is not superseded by the solvable or all-finite results.

## 7. Unconditional level theorem for all permitted finite groups

**Theorem.** Write R=Z/M, let L be the solvable level module in Section 1, and let S run over the permitted nonabelian finite simple groups (including the specified prime-power exponent caps). The exact level-log spectrum of all permitted finite groups is
\[
\boxed{L+\operatorname{span}_R\{(\lambda_{\mathbf a}(S))_{\mathbf a}: S\text{ permitted nonabelian simple}\}.}
\tag{2}
\]
Equivalently, on each nonsingleton support T with d_T>1 the total log of an arbitrary permitted H satisfies
\[
\Lambda_T(H)\equiv\sum_S c_S(H)\Lambda_T(S)\pmod{d_T}, \tag{3}
\]
where c_S(H) is its composition multiplicity. There is no exponent-one, outer-automorphism, or additional field hypothesis. Formula (3) uses one common vector of composition multiplicities for all supports; it is not an assertion that the residues contributed by simple groups can be varied independently by support.

The proof of (2) is by (3), the exact solvable generators above, and direct-product additivity. Every vector in the right-hand side is realized by a product of the specified solvable witnesses and nonnegative powers of permitted simple groups. Conversely subtract the actual nonabelian composition-factor logs of H; (3) says that the remaining vector is in L. We now prove (3).

### 7.1. The local cyclic-image count, including nonsplit images

Fix T with d=d_T>1. We work modulo d with the total-support profile P on variables T. In a quotient H/N=B, fix any cyclic subgroup J of B with source support U subset T and a generator j of J. Write n=|J|, W=T\U. Denote by E_J the elements x in the coset above j whose orders have prime support contained in U. This condition includes x=1 when U is empty. The local polynomial for cyclic subgroups of H having image J, with the variables recording their additional kernel support in W, is congruent modulo M to
\[
\sum_{x\in E_J}P_{C_N(x)}|_W. \tag{4}
\]

Indeed, each cyclic subgroup with image J decomposes uniquely into its U-primary part D, projecting onto J, and a commuting cyclic subgroup of N on a support in W. Each D is represented among E_J by exactly phi(|D|)/phi(n) generators mapping to j. Since the two cyclic orders have the same prime support U, this ratio is a product of powers of source primes, hence 1 modulo M. Its generators centralize the same subgroup of N. Thus (4) counts the desired cyclic subgroups modulo M without assuming any cyclic image splits. In particular for J=1 the sum consists only of x=1 and equals P_N.

If N is elementary abelian, Section 3 already proves that this local polynomial is congruent to P_N|_W modulo d; that argument did not require a solvable ambient group, only an elementary abelian kernel. It remains to prove this conclusion for a minimal normal subgroup N=S^b, where S is nonabelian simple.

Choose any lift g of j and put alpha=conjugation by g on N. The map x -> conjugation by x from gN to the coset Inn(N) alpha is bijective, because N is centerless. Moreover x has U-supported order if and only if its automorphism has U-supported order: the forward direction is immediate; for the reverse, x^n belongs to N, and its order equals the order of its inner automorphism on N. Since both n and the automorphism's order are U-supported, so is |x|. Thus (4) can be computed wholly in the automorphism coset.

The permutation of the b factors induced by alpha has order dividing n. On a permutation orbit of length k, identify factors with S along the orbit so that the action is a cyclic shift with one wrap automorphism beta. Each element of the automorphism coset is given by independent inner twists on the k arrows. By conjugating with a tuple of inner automorphisms, remove k-1 twists, leaving a wrap automorphism z in Inn(S) beta. For each fixed z there are exactly |S|^(k-1) choices of the original inner twists: choose the first k-1 freely and the remaining twist is uniquely determined by the composite around the cycle. The action on this orbit has order k times |z|, since its kth power acts on each coordinate by an automorphism conjugate to z. Its fixed subgroup is isomorphic to Fix_S(z), by the recursive fixed-coordinate equations around the cycle. All prime divisors of k are in U. Hence the orbit's contribution to (4), modulo d, is
\[
|S|^{k-1}
 \sum_{\substack{z\in\operatorname{Inn}(S)\beta\\
                 \operatorname{supp}|z|\subseteq U}}
     P_{\operatorname{Fix}_S(z)}|_W. \tag{5}
\]
Orbit contributions multiply, because fixed subgroups on disjoint factor orbits form direct products and P is multiplicative modulo M. The outer image of beta has U-supported order: alpha^n is inner and therefore the induced outer wrap around a k-orbit has order dividing n/k.

For every allowed prime l and r in T we have l^(r-1)=1 modulo d. For a source prime this follows from l=1 mod M; for a foreign prime it follows from the definition of d_T and ord_r(l) dividing r-1. Thus |S|^(k-1)=1 mod d, since all prime factors of k belong to U, and a product of integers congruent to 1 modulo an exponent is still 1 modulo that exponent (or telescope k-1 along its prime factors). If beta is inner, the remaining sum in (5) equals P_S|_W modulo M: group each nonidentity y in S of U-supported order by the cyclic group it generates, and note that its phi(|y|) generators have identical centralizers and multiplicity divisible by M. Only the identity contributes.

We show next that the same sum is P_S|_W modulo d for nontrivial outer image, even at arbitrary cyclic prime-power levels.

### 7.2. Field subgroups preserve all disjoint-support levels

Let m be the order of the outer image of beta. Every prime factor r of m belongs to U. If M is even, no nonabelian simple permitted factor exists by Feit--Thompson. If 3 divides M, the only nonabelian simple possibilities are Suzuki groups. Their rank is 2 and their source-supported outer actions are pure field actions. In all other cases, M is odd, so every source prime is at least 2M+1, and choose a prime v>=5 dividing d. By the rank and center argument in [chief-factor theorem](nonsolvable-chief-factor-spectrum-agent28.md), Section 7.1, the ranks of classical groups are less than v (indeed the type A dimension is less than v); exceptional ranks are at most 8. Therefore source primes do not divide the Weyl group, diagonal outer group or graph part. Alternating, sporadic and small exceptional derived-subgroup cases have no such outer action. The standard outer automorphism structure and Schur--Zassenhaus reduce the outer coset, after conjugation by an automorphism of S, to a coset of a standard field automorphism of order m. Conjugation does not affect the required sum. This reasoning is unchanged when m contains prime powers: its source primes remain coprime to diagonal and graph parts.

Use the simply connected finite cover K=G^(theta^m) of S, where G is the simply connected simple algebraic group and theta is the standard Steinberg endomorphism whose mth power defines K. The standard choices are detailed in the cited Section 7.1 (and the Suzuki choice theta=tau^(f/m) is as in Section 6). Put K_0=G^theta. All primes of K already divide |S|; the finite central kernel Z has source-prime-free order and is fixed pointwise by theta. These statements in Section 7.1 depend only on d, not the exponent caps; in Suzuki type the center is trivial. Every source-supported cyclic subgroup of S lifts uniquely to one in K, as the preimage of a cyclic group in a central extension is abelian and the Hall source-prime subgroup is unique. The same holds for any subgroup containing Z and its central quotient.

Along the chain of field subgroups from K_0 to K, split m into its prime factors with multiplicity. At each step write K_a=G^F, K_b=G^(F^r), where r is a prime factor of m and F is the intermediate Steinberg endomorphism. The torus determinant ratio and connected reductive order congruence of Section 7.2 of the chief-factor theorem apply unchanged, including in Suzuki type (rank 2, no center). Namely,
\[
[K_b:K_a]\equiv1\pmod d,\qquad
 |C^{F^r}|\equiv |C^F|\pmod d \tag{6}
\]
for each F-stable connected semisimple centralizer C in G, and for C=G. The prime factors of the torus determinant ratio are r or 1 modulo r; all are permitted, so the ratio is 1 mod d. The Bruhat order formula then gives the second congruence. This reasoning uses only prime supports, not caps. Both finite group orders in each ratio are prime to d.

Fix a cyclic order u on primes of W, prime to the defining characteristic p. For every s in W the condition d>1 implies ord_r(s)>1, so r does not divide s-1. Since r is not in W, r is coprime to phi(u) even when u has arbitrary prime powers. The no-fusion semisimple-class argument of Section 7.3 of the chief-factor theorem now applies to u: F acts on the u-torsion of a standard torus with order prime to r, since its first, second or third power is scalar, of order dividing phi(u), and r is coprime to 6. The F^r-fixed algebraic classes are exactly the F-fixed ones. Connected semisimple centralizers in simply connected G and Lang--Steinberg yield a bijection of rational classes. Inclusion thus induces a bijection of conjugacy classes of cyclic subgroups of exact order u, with identical automorphism image of each normalizer (check conjugacy of generators and their powers). Their centralizer orders are congruent by (6), and their class sizes therefore agree modulo d. Summing proves congruence of the exact u-subgroup counts. This argument counts cyclic subgroups directly rather than dividing a congruence of element counts by phi(u).

For completeness the characteristic case also works without exponent-one caps. If 3 divides M the permitted simple groups are Suzuki, so their defining characteristic 2 cannot lie in W. Otherwise let v>=5 divide d as above and suppose p belongs to W. Then p>=2v+1. In classical types the Coxeter number h is at most twice the rank plus at most one (more precisely h=N for A_(N-1), 2n for B_n,C_n, and 2n-2 for D_n), so p>h by the rank bounds. For exceptional types G2 and D4, h=6. For F4 and E6 (including twisted E6), h=12; the excluded prime v cannot be 5 since the order has the factor q^8-1 and the central denominator is prime to 5. Thus v>=7 and p>12. For E7, h=18; the factors q^8-1 and q^6-1 rule out v=5,7, so v>=11 and p>18. For E8, h=30; degree factors 8,12,20 rule out v=5,7,11,13, so v>=17 and p>30. The exceptional Suzuki/Ree endomorphisms have characteristic 2 or 3, not a source prime in this case. In these arguments q is the integral field size, and v never equals the defining characteristic since |S| is prime to v.

Hence in every relevant characteristic-source case p>h. All nontrivial unipotent elements of G have order p: each lies in the unipotent radical of a Borel, and the positive-root height central filtration has length h-1<p and is generated at each step by root elements of order p. The standard Hall collection lemma for p-groups of class less than p yields exponent p (apply in a sufficiently large finite field containing the finitely many root coordinates), or use the Testerman--McNinch unipotent-order formula cited below. This also applies to every unipotent element of each connected centralizer in G.

Now count cyclic subgroups with order p*u, where u is as above (allow u=1). Each is uniquely a cyclic u-subgroup D and a commuting p-line in its connected semisimple centralizer C. Higher p-levels have zero counts in both field groups. By the Steinberg unipotent count, if |C^F|_p=p^a, the number of p-lines in C^F is (p^(2a)-1)/(p-1), congruent to 2a mod d. Its p-part in C^(F^r) is p^(ra), by the order formula, giving 2ra=2a modulo d. Evaluate the geometric sums before reduction. Combine this with the exact no-fusion class bijection for D and congruence of its class sizes from (6). The resulting cyclic counts agree modulo d at every level, including the characteristic source.

We have thus proved, at each step and hence along the entire chain,
\[
[K:K_0]\equiv1\pmod d,\qquad
 P_K|_W\equiv P_{K_0}|_W\pmod d. \tag{7}
\]
In fact the latter congruence holds even before summing levels. No cap-one hypothesis is used. Because Z is source-prime-free and fixed by theta, quotienting by Z preserves all these source subgroup counts and the index.

### 7.3. Full field-coset class descent (proved directly from Lang)

Write sigma=theta on K and its induced automorphism on S, of outer order m. The outer coset beta can be taken to be S sigma^a with gcd(a,m)=1. Choose an integer t prime to every prime of U and inverse to a modulo m (CRT with the source primes of U not dividing m). Powering by t is a bijection on U-supported elements in the automorphism group, since it has an inverse power modulo the U-part of its exponent. It preserves their centralizers and sends that coset onto S sigma. Thus it suffices to treat the latter coset.

First perform the count in K semidirect C_m, with sigma the formal generator acting as theta. The quotient by Z is S semidirect C_m, naturally embedded in Aut(S) as sigma has outer order m. Every U-supported element in S sigma has a unique U-supported lift in K sigma of the same order: the central preimage of its cyclic subgroup is abelian and has unique Hall U-subgroup mapping isomorphically to that cyclic subgroup. Conversely all U-supported elements in K sigma are obtained this way. For such a lift b, the centralizer of the quotient element in S is C_K(b)/Z. Indeed a centralizing coset has commutator with b in Z; since Z is fixed pointwise and |b| is coprime to |Z|, iteration forces the commutator to be trivial. Quotienting its centralizer by Z does not change any cyclic subgroup counts on W. Hence we may compute the sum over the lifted coset in K, with centralizer profiles in K.

We record the exact class correspondence for any x in K. By Lang--Steinberg choose g in G with x=g^(-1)theta(g), and set y=theta^m(g)g^(-1). From theta^m(x)=x follows theta(y)=y, so y belongs to K_0. The formal power satisfies
\[
(x\sigma)^m=x\,\theta(x)\cdots\theta^{m-1}(x)
=g^{-1}\theta^m(g)=g^{-1}yg .
\]
Thus |x sigma|=m |y|, since the quotient image of x sigma has order m. In particular U-supported orders correspond exactly on both sides. Conjugation by g identifies
\[
C_K(x\sigma)\cong C_{K_0}(y).
\]
In detail, if z in K centralizes x sigma, then z x=x theta(z), so g z g^(-1) is fixed by theta. Its theta^m-image is conjugation by y, so it centralizes y. Conversely any element of C_{K_0}(y) transported back by g is fixed by theta^m and centralizes x sigma.

The correspondence on classes is bijective. Choices of g for the same x differ by left multiplication by an element of K_0, changing y by K_0-conjugacy. If x sigma is conjugated by z in K, use g z^(-1), leaving y unchanged. Conversely if y' and y are conjugate in K_0, adjust g' by a left K_0-multiplier to make y'=y; then g'^(-1)g is theta^m-fixed and conjugates the first coset element to the second. Surjectivity follows by Lang--Steinberg for theta^m: given y in K_0, choose g with theta^m(g)g^(-1)=y; then x=g^(-1)theta(g) is theta^m-fixed. This proves the needed full Shintani class descent, not merely the norm-one special case.

Consequently, by summing classes and their centralizer indices exactly,
\[
\begin{aligned}
 \sum_{\substack{b\in S\sigma\\\operatorname{supp}|b|\subseteq U}}
       P_{C_S(b)}|_W
 &=\sum_{\substack{b\in K\sigma\\\operatorname{supp}|b|\subseteq U}}
       P_{C_K(b)}|_W\\
 &=[K:K_0]\sum_{\substack{y\in K_0\\\operatorname{supp}|y|\subseteq U}}
          P_{C_{K_0}(y)}|_W .
\end{aligned}
\tag{8}
\]
Indeed the K-conjugacy class of x sigma has size |K|/|C_{K_0}(y)|, whereas the K_0-class of y has size |K_0|/|C_{K_0}(y)|. The equality uses the exact lifted-element bijection and does not assume conjugacy class fusion is absent in the central quotient.

In the last sum group nonidentity elements by their cyclic subgroup. Every such cyclic subgroup has a generator multiplicity divisible by M, regardless of its exponent. Therefore the sum reduces to P_{K_0}|_W modulo M. By (7), the whole of (8) is congruent to P_S|_W modulo d. This proves the missing outer-coset assertion in (5).

### 7.4. Finishing the chief-factor induction

Each factor orbit contributes P_S|_W modulo d in (5), using |S|^(k-1)=1 mod d. If the permutation has c orbits, their product is P_S^c|_W. Since each orbit length k is a product of source primes, it is 1 mod M, so b=c mod M. The integral log is additive, hence P_S^c=P_S^b modulo M; in particular this product is P_N|_W modulo d.

This proves that (4) agrees with P_N|_W for every cyclic image J. Summing J gives
\[
P_H|_T\equiv P_N|_T P_{H/N}|_T\pmod d .
\]
Apply the integral log and induct over a chief series. Elementary abelian chief factors contribute only to singleton coordinates. A chief factor S^b contributes b times the simple total log. The coefficient on T is precisely (3), proving the full level theorem.

### 7.5. Effective scope and sources

For finite permitted prime sets the same finite simple-list enumeration bound in Section 7.5 of the chief-factor theorem applies: bound ranks by any excluded prime divisor of M (or Suzuki only if 3 divides M), and the field degree by the largest permitted prime using Zsigmondy. Filter the finite list by the actual source exponent caps, then count cyclic prime-power orders in the remaining simple groups. The exact module (2) is now specified by one explicit sum constraint per support in the solvable part and a finite list of simple columns; no enumeration of arbitrary finite nonsimple groups is required. With an infinite allowed prime set the formula remains exact as a span in a finite module.

The structural inputs for ranks, field automorphisms, connected reductive orders and connected centralizers are cited in the companion chief-factor manuscript, Sections 6--7. For the unipotent exponent assertion see D. Testerman's order formula and G. J. McNinch, *Abelian unipotent subgroups of reductive groups*, J. Pure Appl. Algebra 167 (2002), 269--300, [doi:10.1016/S0022-4049(01)00038-X](https://doi.org/10.1016/S0022-4049(01)00038-X), Section 6.2: the regular unipotent order is the least positive p-power at least the Coxeter number in good characteristic. All the above characteristic-source cases have p>h and good characteristic. The field-coset class bijection and its multiplicities have been proved explicitly from Lang--Steinberg here, so no additional Shintani theorem is needed.

This is an author-level analytic completion, building on the squarefree chief-factor congruence and solvable level transfer proofs. Independent mathematical reviews, formalization of the structural group theory, and external priority are pending. It is not a new original-problem-count increment. Metabelian full level arrays may obey additional restrictions beyond the exact squarefree-coordinate mixed-hypertree theorem; that remains a separate question.
