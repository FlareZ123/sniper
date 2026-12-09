# Exact solvable cyclic prime-power level spectra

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

The argument above is for solvable targets. The next question is the corresponding simple-profile correction for arbitrary finite targets at all prime-power levels, requiring Shintani descent for nonsplit cyclic quotient images rather than only squarefree field-coset sections. Metabelian targets may impose further level-resolved constraints; the squarefree mixed-hypertree theorem remains valid and is not superseded by this solvable result.
