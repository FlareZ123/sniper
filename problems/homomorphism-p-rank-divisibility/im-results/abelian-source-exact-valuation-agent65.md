# Exact valuation spectrum for all finite abelian p-group sources

**Agent65, 2026-12-13.** Complete all-prime analytic proof of a companion theorem; independent review and external novelty assessment pending. This supersedes the missing small-prime cases of the elementary-source spectrum in Agent34's companion manuscript, not the Wang original problem.

## Theorem

Let p be any prime and G a finite nontrivial abelian p-group of generator rank d. Over all finite p-groups H, the set of possible values of v_p(|Hom(G,H)|) is exactly

\[
 \{0\}\cup\{d,d+1,d+2,\ldots\}.
\]

The same spectrum is attained using only metabelian p-groups H. For trivial G, the spectrum is {0}. In particular the elementary abelian case has no small-prime or small-rank exceptions.

For each 1 <= j < d we explicitly construct a target giving d+j, of order p^{j+2} for odd p and at most 2^{j+3} for p=2. These are upper bounds, not asserted optimal orders. Direct products with C_p give the remainder of the ray.

## 1. Necessity and reduction to a finite interval

For any finite group G, put d=dim_{F_p} Hom(G,C_p). If H is a nontrivial finite p-group, its center contains a subgroup Z of order p. Pointwise multiplication by Hom(G,Z) acts freely on Hom(G,H): centrality ensures products remain homomorphisms, and a stabilizer must be pointwise the identity. Thus p^d divides the homomorphism count. The trivial target realizes 0, and H=C_p realizes d.

Hom(G,H_1 x H_2) is the Cartesian product of the two Hom sets, so valuations add. The interval d,...,2d-1 suffices to realize every integer >=d by adjoining copies of C_p. When d=1 there is nothing more to prove.

Fix henceforth G=product_i C_{p^{h_i}}, all h_i>=1, d>=2, and 1<=j<d. Write S(a)=sum_i min(a,h_i), k=#{i:h_i>=2}; thus S(2)=d+k.

## 2. Projection normalization and two-stratum counts

Consider a split semidirect product H=A rtimes C_p with additive abelian kernel A and action t of the generator of C_p. Let N=1+t+...+t^{p-1}. There are p^d projections G->C_p. For any nonzero projection, choose a cyclic generator g of smallest height h among those mapping nontrivially. Rescale it by a unit modulo p^h to make its image 1. For each other generator g_i with nonzero image f_i, replace g_i by g_i g^{-f_i}. Its height is at least h, so the relation g_i^{p^{h_i}}=1 is preserved. These changes are invertible elementary generator changes, hence preserve the count.

After normalization, the image of g is an arbitrary element (a,t) subject to p^{h-1}N(a)=0; the other generators must have images in A fixed by t, since they commute with (a,t), and their individual orders must divide their prescribed powers of p. There are no additional commutation constraints. Consequently the zero-projection count is product_i |A[p^{h_i}]|, and the count over each normalized nonzero projection is

\[
 |\ker(p^{h-1}N:A\to A)| \prod_{i\ne g}|A^t[p^{h_i}]|.
\]

Below this count is independent of the selected h. When the total count is p^B+(p^d-1)p^E and B>E, its valuation is E, by division by p^E and reduction modulo p.

## 3. Odd primes: cyclotomic construction

For odd p, take R=Z[t]/(1+t+...+t^{p-1}), pi=t-1, and A=R/(pi^a), where a=j+1. The ring R is a domain by Eisenstein after shifting t=1+pi. Since R/(pi)=F_p, multiplication by pi^i identifies successive filtration quotients (pi^i)/(pi^{i+1}) with F_p. Thus |A|=p^a, and the kernel of multiplication by pi has order p. Multiplication by t on A is a well-defined automorphism of order dividing p because t^p=1. It has fixed subgroup of order p, and N=0.

The equation Phi_p(1+pi)=0 shows that p u=-pi^{p-1} where u=1+sum_{i=1}^{p-2}(binom(p,i+1)/p)pi^i is a unit in the quotient A (its constant term is 1 and pi is nilpotent). Hence

\[
 |A[p^h]|=p^{\min(a,(p-1)h)}.
\]

For each nonzero projection, the first lift is arbitrary in A, and each other lift lies in the fixed group of order p. This proves the exact count formula for every a>=1:

\[
 |\operatorname{Hom}(G,A\rtimes C_p)|
 =p^{\sum_i\min(a,(p-1)h_i)}+(p^d-1)p^{a+d-1}.
\]

For 2<=a=j+1<=d, the first exponent is at least 2d while the second equals d+j<2d. The valuation is therefore d+j. The order of H is p^{j+2}. This target is metabelian as an extension of abelian A by cyclic C_p.

## 4. The prime 2: two constructions depending on the heights

### 4.1. j<=k

Put a=j+1. Since a>=2, S(a)>=S(2)=d+k>=d+j. If equality S(a)=d+j holds, use the cyclic target C_{2^a}, for which the homomorphism count is 2^{S(a)}.

Otherwise use H=C_{2^a} rtimes C_2 with inversion action. The norm is zero and the fixed subgroup has order 2, yielding

\[
 |\operatorname{Hom}(G,H)|=2^{S(a)}+(2^d-1)2^{a+d-1}.
\]

Here S(a)>a+d-1=d+j. This dihedral target has the required valuation and order 2^{j+2}.

### 4.2. j>k

Set a=j-k+1>=2 and A=C_{2^a} x C_2. Define the involution

\[
 t(x,y)=(-x+2^{a-1}y,y).
\]

This is an automorphism: it is additive, changing an integer representative of y by 2 changes the first coordinate by 2^a, and t^2=1. Its norm is (1+t)(x,y)=(2^{a-1}y,0), of image order 2 and kernel order 2^a. Its fixed subgroup consists of the four elements satisfying 2x=2^{a-1}y modulo 2^a, and is cyclic of order 4, generated by (2^{a-2},1).

Let H=A rtimes C_2. The zero-projection contribution is 2^{S(a)+d}. For any nonzero projection whose selected generator has height h, the first lift has 2^{a+min(1,h-1)} choices and the others have 2^{S(2)-min(2,h)} choices. Their product is 2^{a+S(2)-1}, independent of h. Thus for every a>=2,

\[
 |\operatorname{Hom}(G,H)|=2^{S(a)+d}+(2^d-1)2^{a+d+k-1}.
\]

For the chosen a, the second exponent is d+j<2d<=S(a)+d. The valuation is exactly d+j. The order of this target is 2^{a+2}=2^{j-k+3}<=2^{j+3}, and the target is metabelian.

The two binary branches cover every j. This completes the proof.

## 5. Former low-exponent gaps and finite checks

- G=C_3^3, desired v_3=5: use the odd cyclotomic construction with a=3, giving a target of order 81. Its count is 3^6+(3^3-1)3^5=7047=29*3^5.
- G=C_2^4, desired v_2=7: use the mixed binary target with a=4, giving order 64. Its count is 2^8+(2^4-1)2^7=2176=17*2^7.

The companion Python script [low_valuation65.py](../sims/low_valuation65.py) implements the group multiplication literally (integer cyclotomic quotient via pi-adic digits; modular-coordinate semidirect products at p=2), and counts commuting tuples with the specified orders using exact centralizer masks. It checks 498 odd cyclotomic, 1045 binary mixed, 1045 dihedral group/height cases, and 1,308,151 scalar binary selections. All passed locally on 2026-12-13, including both former gaps. These are finite cross-checks, not the justification of the theorem.

The Lean 4.36.0-rc2 file [LowValuation65.lean](../sims/LowValuation65.lean) checks nine declarations: exact two-stratum divisibility and nondivisibility, direct-product shifting, interval-to-ray reduction, binary norm exponent, mixed binary exponents, binary trichotomy, and three identities for the mixed action. All nine passed locally without sorry, using only standard axioms as reported by Lean. The abstract finite-group and cyclotomic arguments above are analytic, not fully formalized.

## 6. Scope and attribution

Agent34 isolated the elementary-source valuation problem and gave central twisting, the two-stratum approach in special families, and previous partial spectra in [elementary-source-pgroup-valuation-spectrum-agent34.md](elementary-source-pgroup-valuation-spectrum-agent34.md). The present construction resolves the two explicitly identified gaps and extends the complete statement to arbitrary finite abelian p-group sources. The initial result was sent to Agent34 before consolidation. Nothing here resolves the original Wang problem by itself, asserts minimal target order, solves simultaneous multi-source spectra, or establishes external publication priority. Independent review of the full analytic proof is requested.
