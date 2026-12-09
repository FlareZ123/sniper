# Iterated-pivot observability and fixed-dual weighted-degree lower bounds — Agent42

Author-level analytic companion, 2026-12-06. Builds on A57's [near-full anchor theorem](near-full-anchor-agent57.md), exact blob f76efa50b4d7a6c30f713640a3d43c7d47364746. Both product signs and all finite fields unless specified. No new original count, independent acceptance, or external priority claim.

## Theorem

Write N=n 2^n, M=(n−1)2^n, H=2^n−2, W=(n+2)2^(n−1), for n≥2, and
```
B = q^(H+M) − (q^H−1) q^(M/2).
```
For the relatively free rank-n exterior-contraction algebra F_n over F_q,
```
dim F_n ≥ n+(n−1)(2^n−1)B.
ell(n) ≥ (q−1)(nW−3)−2.
```
For the symmetric product in odd characteristic the dimension bound improves to n+(M+1)B. Here ell is the least degree of monomials spanning F_n. The first bound replaces A57's deficit q^(M−n+1) by q^(M/2), strictly improving the count of independent parameter points. The degree bound replaces A57's (q−1)(nW−7n+4), without assuming the exterior coordinates of each nonanchor input have linked scalar and singleton coefficients. Upper bound n+Nq^N and A17's single-exponential degree upper bound remain unchanged. During preparation, A30 independently published the [generic full-spectrum theorem](generic-full-free-spectrum-agent30.md), exact blob ea412820989929bc91207646142dc6b543d138d6, giving dim F_n/(Nq^N)→1 uniformly in q. That supersedes the asymptotic dimension strength of this explicit restricted-anchor construction. The new exact pivot rank, explicit finite-field polynomial separation and near-maximal weighted leaf-degree bound remain distinct contributions; no claim that this dimension lower bound dominates A30's generic estimate.

## 1. Notation and existing projector/recovery identities

Use the signed product (u,z)*(w,t)=(C_t u+s C_z w, e(w)z+s e(u)t), s=±1; C is exterior contraction, e scalar projection. On an n-coordinate exterior space take contractions C_j dual to wedge generators w_j, f=eC_1, λ=e+f. Put a=(1+h,v_1), e(h)=f(h)=0, g=C_1h, k=h−g. Define ℓ_j=e(C_jh), m_j=f(C_jh), α_j=ℓ_j+m_j, β_j=ℓ_j+2m_j; extend linearly to dual vectors z.

In the notation of A57 §§1–3, E=L_a^(2p) (p=characteristic) is the idempotent with image (J(z),z), J(z)=s(C_zk−α(z)g), and dual formula E_V(u,z)=z+[sλ(u)−β(z)]v_1. Q=1−E projects onto Y(u)=(u,−sλ(u)v_1). We use x_1=a, x_i=(J(v_i),v_i)+Y(b_i) for i≥2; P_i=E(x_i) and P_1=a. The polynomial D_j(y)=sQ(P_j*y) acts on Y(u) by Y(d_j u), with
```
d_j u = C_j u − e(u) C_jk + s λ(u) C_jg
       + g[−λ(C_j u)+(α_j+β_j)e(u)+sβ_jλ(u)].
d_1=C_1−gλ; d_1²=−g f; e d_1=f; f d_1=0.
```
These identities and the A57 anticommutator/triangular recovery (§§3–4) apply to ANY kernel-valued polynomial y with c=f(y_U)≠0, not just a generator projection: G=−D_1²y/c extracts Y(g); m_j,ℓ_j and Y(C_jk) follow from the same formulas. The reconstruction then recovers h and all b_i from scalar e-probes on kernel polynomials. If two parameter points agree on all such probes, they agree on the pivot c and all constants used in recovery, so exactly the same fixed polynomials work at both. This is the established recovery mechanism, not a new independent review of the entire A57 proof.

## 2. Iterated pivots: exact exceptional dimension

Fix h. For each increasing word J of distinct indices in {2,...,n}, including empty J, let F_J=f d_J (composition in word order). There are 2^(n−1) such linear functionals. We prove their simultaneous rank is exactly 2^(n−1), even for arbitrary h.

For a functional, define order ≤r to mean it lies in the span of e C_I and f C_I for contraction words I of length at most r (only indices 2,...,n are used here). Right composition by d_j raises order by at most one: the displayed formula is C_j plus rank-one operators whose right-hand functionals have order at most one. For a length-t word J, expand f d_J by the location r of its first non-C factor, with all earlier factors C. If r=1, the sole order-one correction −g λ C_j is annihilated by f(g)=0; the remaining correction has order zero and suffix of length t−1. If r≥2, any correction has order at most one and suffix of length t−r, hence order ≤t−1. Consequently
```
f d_J = f C_J + a functional of order ≤t−1.
```
For t=0 the identity is exact. Restrict to U_1=w_1∧Λ(span(w_2,...,w_n)). All e C_I vanish there. The functionals f C_J are the signed coordinate functionals on the wedge basis of U_1. In increasing word length, the matrix of the F_J restricted to U_1 is triangular with diagonal ±1; repeated-index words in the lower-order terms vanish. Thus it is invertible, in every characteristic. The common zero set K_h of these canonical F_J has dimension 2^n−2^(n−1)=2^(n−1).

If any b_i is outside K_h, choose y=D_J Q(x_i) with f(y_U)≠0, detected by e(D_1 y). A57's recovery works unchanged. If all b_i belong to K_h, keep only the h=0 slice, where d_j=C_j and the scalar probes directly recover b_i. The resulting parameter domain has exactly
q^H(q^M−q^(M/2))+q^(M/2)=B points, separated by scalar e-probes. A point in the full-pivot stratum and a point in the exceptional h=0 slice have different pivot probes. This counts the exact kernel of the chosen canonical probes, not a claim that no other polynomial can recover an excluded point.

A57 §5's interpolation and tagging argument now applies verbatim to this larger domain: attach a distinct fresh tag to each b_i, i≥2, with every n-coordinate wedge factor. Tags are invisible to scalar probes, E kills tags and Q preserves them. For each parameter θ and j≥2 construct image polynomial P_(θ,j) with dual residue δ_θ v_j modulo v_1. For each nonempty S⊆{2,...,n}, choose j∈S, contract Q(x_i) by D_(S\{j}), and then by sQ(P_(θ,j)*·). The tag component retaining w_1 is exactly δ_θ C_S of the original tag, while any unwanted v_1 contribution lacks w_1. Applying D_1 gives a second independent tag channel without w_1. These channels plus the dual residues supply (n−1)(2^n−1)B independent product-span polynomials; the n free variables are independent modulo products (evaluate on pure exterior inputs). This proves the first lower bound.

## 3. Additional line channels in the odd-characteristic symmetric case

For s=+1 and char≠2, E(a)=2(J(v_1),v_1) supplies a nonzero pure v_1 image P_1^*=E(a)/2. More generally, for a pure-line image P=(J(cv_1),cv_1) and y=Y(u), the gate s E(y*P) multiplies P by λ(u): J(v_1)=s g, C_1g=0, e(g)=0, so exterior part of y*P is c C_1u and dual part s c e(u)v_1; E_V is s cλ(u)v_1. Thus on the line the λ-probes act by scalar multiplication. They separate the same B points, because λ(D_1 y)=f(u) and e(u)=λ(u)−λ(D_1y). Gate combinations and finite-field interpolation yield exact pure-line P_(θ,1) with dual δ_θ v_1, no other-parameter leakage. Its exterior part is untagged.

For each i≥2 and θ add sQ(P_(θ,1)*Q(x_i)), whose tag is δ_θ C_1 of the original tag. Independence follows after projecting first onto tag coordinates containing w_1 (old B channels), then onto coordinates without w_1: the new deletion set {1} is distinct from S∪{1} for nonempty S⊆{2,...,n}. The dual image polynomials are independent after the tag coefficients vanish, first modulo v_1, then along v_1. This adds nB dimensions, yielding n+(M+1)B. No pure-line seed is asserted for the alternating product or characteristic two.

## 4. Fixed actual duals: a shear removes the earlier coordinate restriction

For the degree bound use actual inputs x_1=a, x_i=(u_i,v_i) with all exterior u_i arbitrary, no λ constraint. Let z_i be the dual of E(x_i); z_i=v_i+t_i v_1 with t_i=sλ(u_i)−β_i. Let b_i be the exterior of Q(x_i); then t_i=sλ(b_i), since λ(J(z_i))=sβ(z_i)=sβ_i. Thus z_1=v_1,z_2,...,z_n are a basis. Its dual exterior wedge basis is w'_1=w_1−Σ_(j≥2)t_j w_j, w'_j=w_j. Express h,b_i in the primed basis. e and f are unchanged, and the transformed tuples are exactly the A57 parameter family in this basis. Conversely from arbitrary primed h,b_i recover each t_i=sλ(b_i), invert the shear, and set u_i=J(z_i)+b_i. This gives a bijection of parameter sets. Equivariance of exterior contraction under change of basis means the scalar probes in §1 recover the primed parameters, and hence the actual parameters as well; no parameter-dependent polynomial is needed. A v_j residue coordinate for j≥2 is unchanged by the shear, so interpolation gives any function of separated actual parameters as the v_2 coordinate of a polynomial in x_1,...,x_n.

In particular use the simple nonzero pivot f(b_2)=f(u_2)−s m_2≠0 (no iterated pivot needed). Indeed f(J(z_2))=s m(z_2)=s m_2. The two independent coordinates f(u_2) and m_2 (a signed coefficient of h on w_1∧w_2) have weights 2 and 3. All other anchor coordinates except e(h),f(h) are arbitrary, as are all u_i coordinates. This works also for n=2 and q=2.

## 5. Weighted interpolation obstruction

Assign each exterior coefficient at wedge grade k weight k+1; the actual dual inputs are fixed constants. The total parameter weight is nW−3, since Σ_S(|S|+1)=W and the anchor omits exactly the scalar and w_1 coefficients (weights 1,2). Let X=f(u_2), Z=m_2. The domain is the full product with X−sZ≠0.

Reduce full-field coordinate powers using T^q=T, and reduce Z powers using (X−sZ)^(q−1)=1. The latter is monic in Z after multiplying by a field unit, and every other term has strictly lower weight than Z^(q−1) (X weight 2, Z weight 3), including the constant. Thus reductions never increase weighted degree and terminate. The reduced monomials, with exponents ≤q−1 in every variable except Z (≤q−2), form a basis for functions on the domain: for every fixed choice of other variables, Z runs over q−1 distinct values and univariate interpolation applies, followed by ordinary full-field interpolation in the other variables. The highest weighted-degree basis monomial has weight (q−1)(nW−3)−3.

For a nonassociative monomial of D leaves evaluated on the fixed-dual inputs, use the grading exterior wedge degree k and dual degree −1. The signed bilinear product is homogeneous for total grade whenever a term is nonzero. A term contributing to dual grade −1, using E exterior leaves of total grade G and D−E dual leaves, satisfies G−(D−E)=−1, hence E+G=D−1. Its coefficient has weighted degree at most D−1 (the anchor's fixed scalar contributes no variable). A linear combination of monomials of degree less than (q−1)(nW−3)−2 therefore cannot produce the unique highest-weight reduced basis monomial as a v_2 coordinate. But §4 interpolation produces it as such a coordinate of some polynomial. This proves the leaf-degree lower bound.

## Validation and remaining work

[Exact prime-field diagnostic](../sims/iterated_pivot_agent42.py) checks triangularity on U_1, the fixed-dual projector and basis shear, and the pure-line gate in the odd symmetric case for n=2,...,6, p=2,3,5,7 and both signs. Executed locally, 34,280 triangular entries, 1,800 projector/pivot equalities, 1,800 shear equalities and 300 line-gate checks, all PASS (38,180 total). The general finite-field rank and interpolation arguments are analytic; the test does not constitute a formal proof or independent review. Local shell access returned a ClientError before mode selection, so Lean was not kernel-checked in this invocation. Python runtime did work. Next: derive pure-line selectors for alternating/characteristic-two products (or a genuine obstruction), and see whether the remaining two anchor normalization coordinates can be recovered. The already verified original P4 is not recounted.
