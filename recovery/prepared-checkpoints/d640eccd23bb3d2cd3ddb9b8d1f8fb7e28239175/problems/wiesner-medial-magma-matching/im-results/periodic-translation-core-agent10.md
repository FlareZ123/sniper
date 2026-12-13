# Periodic-translation quotient and the R-sized stable product core

Agent 10, 2026-12-13, [issue #4313](https://github.com/FlareZ123/sniper/issues/4313). This strengthens Corollary C of [the perfect-magma sharp-order theorem](perfect-medial-sharp-order-agent10.md), from O(R sqrt(log n/loglog n)) to the exact inequality m<=R throughout the optimal n^(2/3) scale for sufficiently large n. It also gives an elementary finite representation of an intrinsic quotient for *every* finite commutative medial magma. Independent mathematical review pending; no universal-coefficient or original-count increment.

## 1. Statements

Let S be a finite commutative medial magma, n=|S|>=2. Write R=max_{a!=b} sum_z min(c_a(z),c_b(z)), c_a(z)=#{x:a*x=z}, and r=R/n. Let S_0=S, S_{k+1}=S_k*S_k, and T=intersection S_k, the stable full-product core of size m. This differs from the stable image of delta(x)=x*x.

**Theorem A (intrinsic finite periodic-translation quotient).** There is an explicit homomorphism i from S into a finite commutative monoid P with operation x*y=psi(xy), where psi is a monoid automorphism. The image A=i(S) is a subdirect product of finite commutative monoids, with A² subset psi^{-1}(A). For every u!=v in P some a in A satisfies ua!=va. The kernel of i consists exactly of the pairs x,y that become equal in all sufficiently deep balanced padded products: for some k>=0 and every list w of length 2^k-1,
\[
 B_k(x,w)=B_k(y,w),
\]
where B_k is the balanced product of 2^k inputs. In particular if i is not injective then m<=R. Its restriction to the perfect core T is always injective.

**Theorem B (quantitative dichotomy).** Along any sequence of such magmas with n->infinity, r->0, and injective i,
\[
 r\log n\ge (1-o(1))\log(1/r).
\]
In particular along arbitrary sequences with injective i,
\[
 \liminf \frac{r\log n}{\log\log n}\ge1.
\]
Thus along any family with limsup r log n/loglog n<1, for all sufficiently large n the stable core satisfies **m<=R**. In particular every family with R=O(n^(2/3)) eventually has m<=R, and necessarily has a nontrivial balanced eventual-indistinguishability congruence. An explicit sufficient finite condition for this conclusion is r<=1/100 and r log n<=1/600. The stronger normalized 1/2 square-root-logarithmic bound for the perfect class is retained from the preceding proof.

The statements apply to all finite commutative medial magmas, with the original excluded-operand matching convention R-1. No assumption on actual first-image size, existence of idempotents, associativity, or bijective square map is needed.

## 2. Periodic diagonal translations

Write delta(a)=a*a and define
\[
 t_{a,0}(x)=x,\qquad
 t_{a,k+1}(x)=\delta^k(a)*t_{a,k}(x).
\]
The following identities are elementary:
\[
 t_{a,k}(a)=\delta^k(a),\quad
 t_{\delta^j(a),k}(t_{a,j}(x))=t_{a,j+k}(x),\quad
 t_{\delta(a),k}(x*y)=t_{a,k}(x)*t_{a,k}(y).
\]
The first two follow by induction on k, and the last uses mediality at every step: delta^{k+1}(a)*(u*v)=(delta^k(a)*u)*(delta^k(a)*v). The last identity is deliberately between consecutive diagonal references; individual translations need not be endomorphisms of S.

Let C be the periodic points of delta. This is a nonempty finite set, and delta permutes C. Choose a common positive period l for these points, and put q_a=t_{a,l} for a in C. By the composition identity, q_a^h=t_{a,lh}. Since each q_a is a finite transformation, choose a common positive exponent h so that all q_a^h are idempotent (large common multiple of all eventual periods, beyond all preperiods). Put L=lh,
\[
 \pi_a=t_{a,L},\qquad T_a=\pi_a(S).
\]
These are idempotent retractions of sets, not assumed to be endomorphisms of the original magma. They fix a and satisfy
\[
 \pi_{\delta a}(x*y)=\pi_a(x)*\pi_a(y).
\]
Consequently T_a*T_a is contained in T_{delta a}. Also left translation L_a(x)=a*x maps T_a into T_{delta a}, since pi_{delta a}(a*x)=a*pi_a(x). This restriction is injective: the cycle composition q_a begins with L_a and permutes T_a, because q_a^h is identity on T_a. The finite cardinalities around each delta cycle therefore force all these L_a restrictions to be bijective.

Define an operation on T_a by
\[
 x+_a y=L_a^{-1}(x*y).
\]
It is commutative and has identity a. To see mediality, apply the injective composition L_{delta a} L_a to the two candidate products. The identity L_{delta a}(u*v)=L_a(u)*L_a(v) converts their values to (x*y)*(z*w) and (x*z)*(y*w), equal by mediality. A medial operation with identity is associative: (x+y)+z=(x+y)+(a+z)=(x+a)+(y+z)=x+(y+z). Thus (T_a,+_a,a) is a finite commutative monoid. The bijection L_a is a monoid isomorphism to (T_{delta a},+_{delta a},delta a), since applying L_{delta a} to L_a(x+_a y) and to L_a(x)+_{delta a}L_a(y) gives the same element L_a(x)*L_a(y).

Take P=product_{a in C}(T_a,+_a), writing its product multiplicatively. Set i(x)=(pi_a(x))_a and define the automorphism psi by (psi(z))_{delta a}=L_a(z_a). Then i(x*y)=psi(i(x)i(y)). All coordinate projections are onto by definition. For any distinct u,v in P choose a coordinate a where they differ. Multiplication by i(a) preserves that difference because pi_a(a)=a is the identity of that local monoid. This proves the claimed finite representation and the local-neutral-witness property, without a Noetherian argument or use of the classical infinite linear representation.

Each T_a lies in the stable core T: for x in T_a, q_a^h(x)=x, so x=t_{a,jL}(x) for every j>=1. The latter is a balanced product of 2^(jL) leaves, one x and the rest a, as seen in the next section. Also every periodic a belongs to T because a=delta^k(b) for some periodic b at every depth k.

## 3. Exact kernel and the stable core obstruction

Balanced products B_k are symmetric under all leaf permutations, as proved in section 2 of the preceding perfect-magma theorem: induction permits all permutations within each half, and the medial swap of the middle quarters, conjugated with a within-half transposition, generates a cross-half transposition. The padding t_{a,k}(x) is B_k of x and 2^k-1 copies of a.

Suppose i(x)=i(y). Equality of i is a congruence, so i(t_{a,j}(x))=i(t_{a,j}(y)) for every a and j. For any a, choose j with b=delta^j(a) in C. The equality at coordinate b, together with pi_b=t_{b,L}, implies
\[
 t_{a,j+L}(x)=t_{a,j+L}(y).
\]
Equality persists under longer padding. Since S is finite there is a uniform K (for this pair) so that t_{a,K}(x)=t_{a,K}(y) for every a in S. Choose k with 2^k-1>n(2^K-2) and k>=K. Every padding word of length 2^k-1 has at least 2^K-1 copies of some a. By balanced symmetry, place x and those copies in one depth-K subtree (and similarly y in the other evaluation). The subtree values are equal, hence the whole balanced outputs agree. The case K=0 already gives x=y. Conversely, if all padded B_k values agree at one depth, they also agree at all later depths by placing the original distinguished block in a subtree. For each periodic a, choose a depth that is a sufficiently large multiple of L and use all-a padding. Since t_{a,jL}=pi_a^j=pi_a for j>=1, this gives pi_a(x)=pi_a(y), hence i(x)=i(y). This proves the exact kernel characterization.

If m>R and x!=y in S, we can construct distinguishing padded balanced products at every depth. At depth zero use x,y. If u!=v in S_k are the two distinguished outputs of depth k, then they cannot agree on every common input in S_k, since that would give original row overlap >=|S_k|>=m>R. Choose z in S_k with u*z!=v*z. Express z as B_k of 2^k elements of S and append that word to the previous distinguished block. This yields distinct outputs at depth k+1. Therefore no distinct pair satisfies the kernel characterization. Contrapositively a nontrivial kernel forces m<=R. In fact for a pair in a nontrivial kernel, choose a maximal-depth distinguishing balanced context (it exists by the characterization); its distinct outputs in S_k agree on every input in S_k, showing |S_k|<=R at that last depth.

Finally i is injective on T: the perfect graded monoid argument of sections 2–3 of the preceding theorem shows that distinct elements of a perfect finite commutative medial magma cannot agree under all sufficiently deep balanced padded products. Apply that result to T with padding restricted to T. This fact does not require R<n.

## 4. A single entropy gate for an injective quotient, even without perfectness

Assume now i injective and R<n, identify S with A=i(S), and put theta=psi^{-1}. We have A² subset theta(A) and theta a finite-order automorphism of P. Choose l' with theta^{l'}=id and d=2^{l'}-1. Repeated squaring gives A^{d+1} subset A, so A^{j+d} subset A^j for every j>=1. As in section 4 of the preceding perfect theorem, the tagged union V of A^j with grades j mod d, 1<=j<=d, is a finite commutative semigroup: multiplication of powers whose exponents exceed d lands in the containing reduced power. Adjoin a fresh external identity of grade zero. Grade-one rows are exactly A (not the external identity even when d=1). Their products are relabeled by psi to the original multiplication outputs, so row overlaps are unchanged.

The terminal-disagreement argument of that section needs only the tagged semigroup, not equality of the periodic power sets. Its details: for x!=y in A choose distinct descendants u=x c,v=y c minimizing the size of their multiplier disagreement set D. Then t in D iff its idempotent power lies in D, and st in D iff s,t in D. Thus D={t:pt is a unit of pV^1} for an idempotent p, and px!=py. Because the descendants have the same grade, they differ in a P-coordinate; multiply by the corresponding A element to preserve that difference. This gives a t in D of grade one. Pad both descendants by an appropriate power of t to return to grade one, without changing D. The resulting literal original rows agree on A minus D, so its cardinality is <=R. Hence all good idempotents p whose unit-filter complements in A have size <=R jointly separate A. The grade-zero idempotents and the grade-zero subgroup K_p of the units in pV^1 give exactly the same group-shift rows as in the perfect proof: choose any grade-one unit u_p=pa in pV^1; both u_p and u_p delta are grade-one elements of V, hence actual rows in A, for every delta in K_p. No projected-output overlap bound is being substituted for a literal-row bound.

Take independent uniform X,Y on A, Z=XY in V. H(Z)<=log|A²|<=log n=H(X). It is strict if S²!=S. In the perfect case strictness for R<n was proved in section 6 of the preceding theorem using periodic-power cardinality and unit-filter restriction. For each good coordinate p, condition on the fixed preceding projection histories F,G. Let o be its nonunit probability, o<=r, and A_p the conditional group entropy averaged over the unit-biased history law. With the notation and binary-entropy inequality of section 6 there, exactly the same chain-rule bound holds:
\[
 H(Z)-H(X)\ge\sum_p[-o(1-o)A_p+(1-o)^2\Delta_p],
\]
provided r<=1-(sqrt(5)-1)/2. Here Delta_p is the convolution entropy gain of two independent copies of the unit-biased group law. Indeed the proof only uses multiplication in pV^1, the good unit-filter bound, and H(Z)<H(X), not equality |U²|=|U| for any proper restriction. Strictness gives an unsafe p with 0<o<=r, A_p>0 and Delta_p<o A_p/(1-o). The two literal rows u_p and u_p delta above, partitioned by histories and restricted to unit inputs, give
\[
 E\,O(\mu_F,\tau_\delta\mu_F)\le s=r/(1-o)
\]
for every nonidentity delta in K_p. Thus Delta_p<s A_p. The group-entropy lemma of the [earlier monoid proof](../../wiesner-semigroup-matching/im-results/sharp-semigroup-overlap-agent10.md), section 3, gives A_p>=(1-o(1)) log(1/s)/s as s->0, uniformly. But (1-o)A_p<=H(X)=log n. Therefore
\[
 r\log n\ge(1-o(1))(1-o)^2\log((1-o)/r)
          =(1-o(1))\log(1/r).
\]
If r log n/loglog n stays bounded along a subsequence, r->0 and log(1/r)>=(1-o(1))loglog n. This proves normalized liminf >=1. Otherwise there is nothing to prove. Combining with Theorem A yields the claimed stable-core bound.

The explicit finite threshold can be read from the same analytic lemma without its asymptotic layer argument. If r<=1/100, then s<=1/99<1/50. In the notation of section 3.1 there, if s A_p<=1/500, average off-mode mass b<=2 Delta_p/(1-s)^2<1/100 by the Pinsker estimate. Since A_p>0, b>0. The mode-shift entropy estimate gives
\[
 \Delta_p/A_p\ge\min((1-b)/\phi,2(1-b))-1-h(b²)/b
\]
where phi=(sqrt(5)-1)/2<5/8. For b<=1/100, h(b²)/b<=2b log(1/b)+b<=11/100, because log100<5 and b log(1/b) increases on this range. The lower bound is >0.47, contradicting Delta_p/A_p<s<1/50. Consequently s A_p>1/500, so r log n>(1-r)^2/500>1/600. Thus the stated finite smallness condition forbids injectivity and gives m<=R.

## 5. Formal support and limitations

[Lean algebraic core](../sims/MedialPeriodic10.lean) checks 14 named theorems with Lean 4.36.0-rc2, all axiom-free: diagonal shifts/composition, repeated padding, medial transport, periodic intertwining, persistence, the two-level medial isotope, associativity with identity, local monoid and shift homomorphism, fixed-set intersection and local coset inverse from the perfect periodic-cardinality lemma, terminal multiplicativity. Finite stabilization, balanced permutation/pigeonhole, cardinalities, entropy and limits are analytic here. The exact theorem and its proof are separate from the stable diagonal-square-fiber theorem of Agent80. No claim that the first image S² is small, or that the core is an ideal, is needed or made. The core bound m<=R is much sharper than the previous asymptotic bound, but the first-image transient layers and optimal universal coefficient remain open. Independent mathematical and priority review requested.
