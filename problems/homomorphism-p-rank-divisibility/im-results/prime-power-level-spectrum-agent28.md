# Exact cyclic prime-power level spectra and derived-length hierarchy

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

The argument above is for solvable targets. Section 7 completes the corresponding simple-profile correction for arbitrary finite targets at all prime-power levels. Section 8 completes the metabelian level-resolved constraints and the derived-length hierarchy.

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

This is an author-level analytic completion, building on the squarefree chief-factor congruence and solvable level transfer proofs. Independent mathematical reviews, formalization of the structural group theory, and external priority are pending. It is not a new original-problem-count increment. Section 8 proves the full metabelian level-resolved criterion, using the same mixed-hypertree divisor independently at each level.

## 8. Exact metabelian level module and complete derived-length hierarchy

Let g_T be the mixed-incidence-hypertree divisor from [the metabelian squarefree theorem](foreign-prime-hypertree-spectrum-agent28.md), with g_{q}=1. In particular for each mixed hypertree with inside vertices I, outside vertices O, hard edges joining I to O, and foreign hyperedges E contained in O labeled by l in F, its weight is
\[
w(\mathcal T)=
\prod_{q\in I}\operatorname{lcm}_{r:\{q,r\}\text{ hard}}\operatorname{ord}_r(q)
\prod_{E\text{ foreign}}\bigl(l^{\operatorname{ord}_{\prod E}(l)}-1\bigr).
\]
The gcd of M and these weights is g_T.

**Metabelian level theorem.** For arbitrary positive source exponent caps, the exact metabelian level-log spectrum is
\[
\boxed{\quad\prod_{\varnothing\ne T\subseteq\Sigma}\ 
          \prod_{\mathbf a\in\prod_{q\in T}[1,e_q]}g_T R,\qquad R=\mathbb Z/M.\quad} \tag{9}
\]
In particular the mixed hypertree obstruction constrains every individual cyclic prime-power level, not just the sum over levels. All generators below have squarefree foreign exponent.

### 8.1. Exact mod-M counting in abelian extensions

Let H be finite metabelian, A=H' abelian, and B=H/A abelian. Write A_l for the primary components of A. The conjugation action on A factors through B.

Fix a cyclic quotient image J with support U contained in T, and write its primary factors as J_r of orders r^b_r, r in U. Because B is abelian, every such J is uniquely the product of its chosen cyclic primary subgroups. For a primary cyclic subgroup J_q of B, define its **minimum lift level** a(J_q) to be the least a such that some q-element of H of order q^a maps to a generator of J_q. Such a lift exists: take the q-part of any lift of a generator. The minimum does not depend on which generator is chosen, by taking a power prime to q and then its inverse power. The source exponent cap bounds a(J_q). Denote by O_{q,a} the set of nontrivial cyclic q-subgroups J_q of B with a(J_q)=a.

The key point is that the minimum lift level of a primary image is unchanged by requiring that lift to be part of a cyclic lift of the entire image J, and the number of cyclic lifts modulo M concentrates entirely at these minimum levels.

To prove this carefully, let H_J be the inverse image of J. For every prime l, form the quotient E_l=H_J/A_{l'}, where A_{l'} is the product of all other primary components of A. It is an extension of J by the abelian l-group A_l. Fix a generator j of J. The fiber over j in H_J identifies bijectively with the product of the fibers over j in the E_l, using the independent primary coordinates of A (include the primes of J even when their A_l is trivial). An element's order is the lcm of its local orders, since the maps to all E_l jointly have trivial kernel. In particular its l-part of the order is determined by the E_l coordinate, while every prime-to-l part of a local order is forced by J.

First take q in U. In E_q let g be any lift of j and let g_q,g_{q'} be its commuting primary and prime-to-q parts. The conjugation actions alpha of g_q and beta of g_{q'} on A_q commute. The order of beta is prime to q. A q-element lifting the fixed generator j_q of J_q in the local quotient has form a g_q for a in A_q. Its order is at most q^c exactly when an affine norm equation holds:
\[
N_{\alpha,q^c}(a)=-g_q^{q^c}
\]
in additive notation, where c is at least b_q and the right side is interpreted as the element of A_q. The local minimum c is the same as the original a(J_q): a primary element in the quotient by A_{q'} lifts to a primary element of exactly the same order, by taking the q-part of an arbitrary lift, as the removed kernel is prime to q.

If the norm equation is soluble, average a solution over beta, dividing by the prime-to-q order of beta (an automorphism of A_q). The norm commutes with beta and the right side is beta-fixed since g_q and g_{q'} commute. Thus the averaged a gives a lift a g_q of the same order bound commuting with g_{q'}. Their product lies over j and has q-part order at most q^c. Conversely the q-part of any local lift of j is a lift of j_q, so its q-level cannot be below a(J_q). This proves the claimed independence of the minimum from the other primary images.

The number of local lifts of j with q-part order at most q^c is zero below that minimum; at or above the minimum it is a power of q. Indeed the condition that its (q^c |J_{q'}|)th power is one is again an affine norm equation on the abelian A_q. Therefore modulo M its cumulative count is 0 below the minimum and 1 at or above it. Taking consecutive differences, the exact-level count is 1 modulo M at c=a(J_q) and 0 modulo M at every other level.

Now let l not belong to U. The cyclic image J has prime-to-l order. Its lifts of order exactly |J| in E_l are the sections at the fixed generator, numbering |A_l|/|A_l^J| by the elementary coprime norm argument. Every other lift of j is uniquely the product of such a section with a commuting element of A_l^J (its l-primary part). The fixed group is independent of the section, as conjugation on A factors through B. Thus the exact count of local lifts with l-part of order l^c, c>=1, is
\[
(|A_l|/|A_l^J|)\,\varphi(l^c)\,n_{l^c}(A_l^J).
\]
With c=0 the same formula uses a factor 1 in place of the last two factors.

For an exact target cyclic order m_{\mathbf a} on T, the number of its generators mapping to the prescribed j is
\[
\frac{\varphi(m_{\mathbf a})}{\varphi(|J|)}
=\prod_{q\in U}q^{a_q-b_q}
 \prod_{q\in T\setminus U}\varphi(q^{a_q}).
\]
The factors for q not in U cancel **exactly over the integers** in the local counts above; the remaining powers of source primes are units congruent to 1 modulo M. All source-prime section factors are also 1 modulo M, since they are source-prime powers. The cumulative norm result for the primes in U gives the exact mod-M formula
\[
n_{\mathbf a}(H)\equiv
\sum_{U\subseteq T}
\ \sum_{(J_q)_{q\in U}\in\prod_{q\in U}O_{q,a_q}}
\left(\prod_{q\in T\setminus U}n_{q^{a_q}}(A_q^J)\right)
\left(\prod_{l\in F}\frac{|A_l|}{|A_l^J|}\right)
\pmod M,\qquad J=\prod_{q\in U}J_q. \tag{10}
\]
Only primes of H enter the finite products. This argument allows nonsplit primary lifts and arbitrary overlap between source primes in A and B. It does not divide a congruence by any nonunit totient.

### 8.2. Necessity of every level's hypertree ideal

For a finite abelian q-group C, let s_i=log_q |C[q^i]|, and d_i=s_i-s_{i-1}, the number of cyclic factors of order at least q^i. If d_i>0, the number of cyclic subgroups of order q^i is
\[
\frac{q^{s_i}-q^{s_{i-1}}}{q^{i-1}(q-1)}
=q^{s_{i-1}-i+1}(1+q+\cdots+q^{d_i-1})
\equiv d_i\pmod M.
\]
The exponent is nonnegative because C has a cyclic factor of length at least i; if d_i=0 the count is zero. Equivalently d_i is the F_q-dimension of q^{i-1} C/q^i C.

When q is not in U, the coprime J-action on A_q has exact invariants (average over J). Hence
\[
n_{q^{a_q}}(A_q^J)\equiv
\dim_{\mathbb F_q}(q^{a_q-1}A_q/q^{a_q}A_q)^J\pmod M.
\]
For example, the averaging idempotent on A_q gives a direct decomposition into its J-fixed subgroup and complement; taking the indicated layers respects that decomposition, and the complement layers have no invariants. Decompose the layer q^{a_q-1}A_q/q^{a_q}A_q under the abelian q'-part of B into irreducible summands. A summand of dimension f has a finite-field scalar character, so its J-fixed space is the whole summand or zero. If J_r acts nontrivially, its image has order divisible by r, so ord_r(q) divides f.

For each foreign l, the section factor |A_l|/|A_l^J| similarly decomposes over the l-power layers and irreducible summands of the abelian l'-part of B. A summand of dimension f contributes Q=l^f if any chosen J_r acts nontrivially, otherwise 1. Its nontrivial-hit set E is a subset of the chosen outside vertices, and ord_r(l) divides f for every r in E.

Fix T and one level vector a on T. Formula (10) is now exactly the configuration expansion of the mixed-hypertree proof, with two changes that do not alter its combinatorics: the outside option at q is a member of O_{q,a_q}, and the inside option is a summand of the indicated q^{a_q-1} layer. Crucially, both option sets depend only on the vertex and its specified level, not on the other vertices of a partition block. The weights and restrictions retain precisely the old form:
- each inside option contributes f_q;
- a hard edge q--r prevents a block containing both options if the chosen outside J_r acts nontrivially on the inside summand;
- each foreign module contributes Q whenever the block hits its outside hit set E, otherwise 1.

Apply the integral log partition expansion at this level vector. Expand hard-edge exclusions as 1 minus the same-block indicator. Expand each foreign hit factor by its local cumulants K_s(Q) as in Sections 2--4 of the mixed-hypertree theorem. Only connected selected systems survive the signed partition coarsening sum. Trim each connected system to an incidence hypertree; the inside f_q is divisible by the lcm of the retained neighbor orders and each retained foreign block contributes a multiple of Q-1, divisible by l^{ord_(prod E)(l)}-1 for its retained vertices. The old necessity proof therefore gives
\[
\lambda_{\mathbf a}(H)\in g_T R
\]
for every a, not just for the squarefree-order coordinate. This proves necessity in (9).

### 8.3. Level-isolated sharp hypertree generators

Fix a mixed hypertree and its source partition I,O. In the squarefree theorem, the inside q-module was the additive F_{q^{f_q}}, and outside vertices were cyclic C_r; foreign modules were additive F_{Q_E}, all with scalar characters on exactly the incident vertices. Fix desired levels a_q on I and b_r on O. Replace every outside C_r by C_{r^{b_r}}, using its projection onto C_r for all the same actions. The unique subgroup of order r^c in it acts trivially on every module if c<b_r; if c=b_r it acts by the original character.

For each inside q choose a cutoff c_q>=1 and replace its additive field module by (Z/q^{c_q})^{f_q}, with the same cyclic prime-to-q scalar action lifted from the reduction modulo q. Such a lift can be constructed without assumptions on rings of integers: take any invertible lift X of the matrix generating the original cyclic scalar image of order t, with gcd(t,q)=1. The kernel of reduction GL(f_q,Z/q^{c_q})->GL(f_q,F_q) is a q-group, so |X|=t q^s. Choose an integer e divisible by q^s and congruent to 1 modulo t. Then X^e has order t and reduces to the original matrix. It gives the requisite cyclic action, through exactly the old scalar image. Every nontrivial action has zero fixed submodule, because its matrix minus the identity is invertible modulo q and hence over Z/q^{c_q}. The resulting additive module has n_{q^a}=f_q modulo M at each level a<=c_q, and zero beyond.

Keep the foreign field modules unchanged; only the quotient action is inflated to outside prime powers. The resulting group is split metabelian, with the given inside/outside source exponent cutoffs and squarefree foreign exponent, as the abelian kernel and cyclic complement have disjoint prime supports. The same applies to the hyperedge-to-ordinary-tree replacements used to attain exact valuations in Section 5 of the mixed-hypertree theorem.

At the full support T, consider any level vector. If an outside vertex has level below b_r, its chosen subgroup acts trivially on all modules, so the vertex is isolated in the configuration connectivity expansion. If its level exceeds b_r, there is no such subgroup. Both cases give top log zero. For each inside q, levels beyond c_q give zero, whereas every level at or below c_q has identical weight and hard constraints. Thus the whole top array is the squarefree hypertree log coefficient from the corresponding old witness multiplied by
\[
\left(\prod_{r\in O}{\bf1}_{a_r=b_r}\right)
\left(\prod_{q\in I}{\bf1}_{1\le a_q\le c_q}\right).
\]
(The notation a_r in this formula is the tested level.) Taking signed finite differences at inside cutoffs a_q and a_q-1 isolates exactly the desired inside level; cutoff zero means omit that inside module, so its full-support contribution is zero. We have therefore isolated the old top coefficient at an arbitrary chosen full level vector, with no other top level affected.

For every modulus prime the same old hypertree and hyperedge-replacement witnesses attain exactly the required truncated valuations. Take their Bezout combinations to realize any top coefficient in g_T R at the specified level. Singletons are unrestricted by differences of cyclic groups of successive prime-power exponents. Finally induct on supports, canceling proper-support arrays by the necessity already proved. Every combination is implemented by direct powers modulo M, with all source caps and squarefree foreign exponent maintained. This proves sufficiency in (9).

### 8.4. Complete hierarchy for level-resolved profiles

For a prescribed normalized level profile, use its integral level log. The following nested tests are exact:
1. An abelian (equivalently, for this spectrum, nilpotent) target exists iff every mixed-support log coordinate is zero. The singleton levels are arbitrary, as realized by direct-power differences of cyclic prime-power groups; a nilpotent target factors into its Sylow subgroups, so cannot have a mixed log.
2. A metabelian target exists iff every level coordinate on T lies in g_T R, by (9).
3. A solvable target exists iff the total over levels on each T lies in d_T R, by Section 1. If this condition holds but the metabelian test fails, the minimum possible derived length is exactly three.
4. An arbitrary finite target exists iff its level log belongs to the module (2). If this holds but the solvable test fails, every realizing group is nonsolvable.

These tests determine exact minimum derived length whenever a solvable realizing target exists (zero only for the all-zero log, which the trivial group realizes). The all-finite test specifies the remaining attainable vectors by the permitted simple columns. In particular, increasing source caps never changes the metabelian ideal for an individual level, and never changes the solvable ideal for the sum across levels. Higher caps enlarge the solvable spectrum relative to the metabelian one by the explicit level-transfer submodules of Section 4.

This completes the level-resolved hierarchy for arbitrary allowed foreign primes and arbitrary finite source exponent caps. The proofs are author-level analytic results, independent review and external priority pending; no original-problem-count increment.
