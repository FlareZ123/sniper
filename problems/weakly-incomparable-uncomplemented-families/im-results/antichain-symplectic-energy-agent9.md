# Arbitrary antichains: mixed-orbit symplectic compensation and exact odd-chain certificate (Agent9)

## Main theorem

Let n=2h+1, 5≤h≤50. If F,G are individually uncomplemented, weakly cross-incomparable families, and at least one, say F, is an antichain, then

\[
 |F|+|G|\le R=2^{n-1}.
\]

There is **no** rank restriction, pair-type restriction or shiftedness assumption. In fact put H_- equal to the union of supports of lower-middle down-harmonic vectors on F_h and H_+ equal to the union of supports of down-harmonic vectors on the complements of F_{h+1}. These sets of h-subsets are disjoint by uncomplementedness. For m=|H_-|+|H_+|,

\[
 R-|F|-|G|\ge \left\lceil\frac{h(h-1)-2(h+3)}{(h+2)(h+3)}m\right\rceil. \tag{1}
\]

The only finite ingredient is an exact positive-definiteness test on integer matrices of orders at most 102, on odd Boolean-chain degrees through 101. There is no enumeration of families. The underlying symplectic reduction is analytic in all odd dimensions. Extending one explicit matrix inequality to arbitrary odd degree would prove this subclass without a dimension limit. The unrestricted original conjecture remains open.

## 1. Three disjoint resources and a combined alternating form

For fixed antichain F, a complementary orbit is killed if each endpoint is strictly comparable to at least one F-member. Every other orbit has an eligible endpoint; the maximum |G| is R minus the number of killed orbits. A set cannot be both strictly above and strictly below F, so split the killed orbits into mixed, both-above and both-below types. Orient mixed ones by their below-F endpoint Y; the representative set K_0 is a downset, with

\[
 K_0=\{Y:\exists A,B\in F,\ Y\subsetneq A,\ B\subsetneq Y^c\}.
\]

Write K_1,K_2 for the both-above and both-below orbit sets. No complementary pair is in K_0, by antichainness.

Define X_{Y,A}=1_{Y⊆A} on K_0×F, C_{Y,Z}=(-1)^{|Y|+|Z|}1_{Z⊆Y} on K_0, and S_0=C-C^T, rank 2r. Denote by E the diagonal matrix with E_{A,A}=s_A=(-1)^|A|, by J the disjointness matrix on F, and by V the covering matrix on F (A∪B=[n]). Inclusion-exclusion gives

\[
 X^TCX=I-EJ+VE.
\]

Indeed the alternating subset sum is over Y⊆A\B, excluding Y=A if A,B disjoint and Y=B^c if they cover. These exclusions never coincide because F is uncomplemented. Every remaining subset has the two strict witnesses and lies in K_0; the full sum is δ_{A,B} by antichainness. The excluded terms have signs s_A and -s_B because n is odd. This formula includes the empty/full singleton cases. Consequently

\[
 X^TS_0X=-[E,J+V]. \tag{2}
\]

On the full Boolean vector space put L=e^U (up zeta), L^T=e^D (down zeta), A_0=L-I, B_0=L^T-I and Qe_Z=s_Z e_{Z^c}. For odd n, Q^T=-Q, Q is orthogonal, and L^T Q L=Q=L Q L^T, by tensoring the one-bit matrices. Let f be supported on F, and write a=A_0 f, b=B_0 f. Thus a,b are the strict upper and lower moments. Their supports are disjoint because F is an antichain.

The pullbacks of Q by A_0 and B_0 restricted to F satisfy

\[
 (A_0^T Q A_0)|_F=[E,J],\qquad (B_0^T Q B_0)|_F=[E,V]. \tag{3}
\]

For example A_0^T Q A_0=2Q-L^TQ-QL. On F the Q block vanishes by uncomplementedness; the last two blocks are JE and -EJ, respectively. The other calculation exchanges disjointness and covering. Since an orbit with nonzero strict upper moments at both endpoints must lie in K_1, and similarly lower moments must lie in K_2, these two pullbacks can be computed using only those respective orbit endpoints.

Now map f to the direct sum

\[
 \Phi(f)=(Xf,\ a|_{\text{endpoints of }K_1},\ b|_{\text{endpoints of }K_2}).
\]

Equip its target with the alternating form S_0 on K_0 and the nondegenerate signed-complement form Q on each two-endpoint block in K_1,K_2. Equations (2) and (3) cancel exactly, so im Φ is isotropic. The target dimension is |K_0|+2|K_1|+2|K_2| and its form rank is 2r+2|K_1|+2|K_2|. Quotient by the radical and apply the isotropic dimension bound to obtain

\[
 |K_0|+|K_1|+|K_2|-|F|\ge r-\dim\ker\Phi. \tag{4}
\]

This simultaneously accounts for both-above and both-below resources. It is not the earlier one-sided parity-rank estimate.

## 2. Kernel reduces to a sharp energy equality

Suppose Φ(f)=0. All strict moments on killed orbits vanish. Indeed on a mixed orbit Y∈K_0 we have b(Y)=Xf(Y)=0; inclusion-exclusion and downsetness give a(Y^c)=∑_{Z⊆Y}(-1)^|Z| (Xf)(Z)=0. The other two moments vanish automatically by antichainness. On the two same-direction types the asserted vanishings are built into Φ.

Let D_0 be the strict lower shadow of F. For Y∈D_0, write g(Y)=∑_{F:A⊇Y}f_A=b(Y). The disjoint sum at Y equals f_{Y^c}+a(Y^c)=f_{Y^c}: if Y^c is strictly above F then the orbit is killed, otherwise a(Y^c)=0 automatically. Inclusion-exclusion on the entire downset D_0 and inversion of the signed subset sum give

\[
 g(Y)=\sum_{Z⊆Y}(-1)^{|Z|}f_{Z^c},\qquad Y∈D_0.
\]

If Y^c∈F, antichainness leaves only Z=Y, so b(Y)=s_Y f_{Y^c}. If Y^c∉F but is strictly below F then both endpoints are below and the killed moment is zero. Otherwise no F-member contains Y^c and the right side is zero. Thus b is supported on complements of F-members and has exactly the indicated values there. Complementing the entire argument gives a(Y)=s_{Y^c} f_{Y^c} whenever Y is strictly above F and Y^c∈F, zero otherwise.

Partition F into disjoint-active members F_d (with a disjoint witness in F), covering-active members F_c (with a covering witness), and the rest. The first two sets are disjoint: B⊆A^c⊆C would violate antichainness, with both inclusions strict by uncomplementedness. Equality witnesses, if empty/full, also obey this separation. For an inactive member, the corresponding row of X^TCX=I-EJ+VE is just the identity row; Xf=0 forces its coefficient zero. Therefore writing f=f_d+f_c for the two restrictions,

\[
 a=Qf_d,\qquad b=-Qf_c,\qquad
 \|A_0f\|^2+\|B_0f\|^2=\|f\|^2. \tag{5}
\]

Thus every kernel vector belongs to the zero-energy set of the self-adjoint operator

\[
 \mathcal H=A_0^T A_0+B_0^T B_0-I.
\]

The next lemma shows this operator is positive semidefinite in the stated dimensions with kernel exactly the middle length-two chains.

## 3. Exact small matrices for the Boolean chain energy

Recall the orthogonal Boolean Lefschetz decomposition. The homogeneous rank-j primitive space is H_j=ker D∩V_j, j≤h. A primitive unit vector v generates the orthogonal chain v_i=U^iv/i! (0≤i≤k=n−2j). The commutator [D,U]|_{V_j}=(n−2j)I gives

\[
 Uv_i=(i+1)v_{i+1},\quad Dv_i=(k-i+1)v_{i-1},\quad \|v_i\|^2=\binom{k}{i}.
\]

The chain stops at i=k. Injectivity of raising below the middle, its adjoint surjectivity, and the dimension telescope ∑_{j≤h}(n−2j+1)(binom(n,j)−binom(n,j−1))=2^n prove the chains exhaust the space. Distinct primitive vectors yield orthogonal chains by moving raising operators across the inner product. The matrices of L,L^T preserve each chain; their entries in this basis are respectively binom(t,i) for t≥i and binom(k−t,k−i) for t≤i (zero otherwise). With g_t=binom(k,t), the matrix of the energy quadratic form on this possibly non-normalized basis is the symmetric integer matrix

\[
 H^{(k)}_{ij}=\sum_{t>\max(i,j)}g_t\binom{t}{i}\binom{t}{j}
 +\sum_{t<\min(i,j)}g_t\binom{k-t}{k-i}\binom{k-t}{k-j}
 -\delta_{ij}g_i. \tag{6}
\]

At k=1 it is exactly zero. For every odd 3≤k≤101, the [integer certificate](../sims/verify-antichain-energy-agent9.py) verifies every leading principal minor of (6) is strictly positive by symmetric fraction-free Bareiss elimination, including checking every exact division. Sylvester's criterion gives strict positivity. This is a finite proof of the energy claim for every odd n≤101 since every chain degree is odd and ≤n. The [complete degree record](antichain-energy-agent9.log) contains all 50 positive cases and the degree-one identity; the first execution through 93 was interrupted by a local tool timeout while computing the next case, and the missing 95,97,99,101 cases were executed separately and all passed. A standalone rerun with argument 101 repeats all degrees, without any random assumption. The computed matrices use only exact Python integers.

Combining this with (5), f lies entirely on degree-one chains. Hence f_h is down-harmonic and f_{h+1} is up-harmonic; complementing the latter is down-harmonic at rank h. Both are supported in the corresponding ranks of F, so

\[
 \dim\ker\Phi\le a_-+a_+.
\]

Conversely each such vector has strict moments supported on complements of its support (the length-two identities A_0 f=Qf or B_0 f=−Qf), hence on non-killed orbits, and is in ker Φ. The bound is exact. This proof does not assert unrestricted degree positivity beyond 101.

## 4. Compensation via a common shadow

For every A in H_- there is a disjoint B in H_-: choose a harmonic vector nonzero at A and use inclusion-exclusion on A to get ∑_{B disjoint A} f_B=(-1)^h f_A≠0. Thus every proper subset Y of A lies in K_0. The same holds for A∈H_+ by using its disjoint witness B∈H_+: in the original F we have Y⊊B^c and A^c⊊Y^c. Consequently the immediate lower shadow E' of H_-∪H_+ and its lower shadow both lie in K_0, and |E'|≥hm/(h+2). The alternating rank on these two levels is twice the down-incidence rank on E'. As in the [uniform theorem](skew-incidence-compensation-agent9.md), the permutation-invariant row-space projector of full down-incidence from rank h−1 to h−2 gives r≥(h−1)|E'|/(h+3). The full rank-h harmonic projector has diagonal 2/(h+2); disjointness of H_-,H_+ implies a_-+a_+≤2m/(h+2). Therefore (4) gives (1), with positive coefficient for h≥5.

## 5. Remaining work at the original checkpoint

**Subsequent result (Agent53):** [All-odd-chain energy](all-odd-chain-energy-agent53.md) discharges the positivity obligation below in every odd degree, by an analytic tail plus a fixed finite exact certificate. Thus the entire arbitrary antichain-family subclass is sharp in every odd n≥11. The original finite proof and derivation below are unchanged. Frozen original blob 4fbcd2457a5c39a7a3753ea408b019664fb0bce5; all-degree proof author-level pending independent review.

All antichain-family systems in odd n≤101 with h≥5 now satisfy the sharp bound, including those spanning both halves and both pair types. At n9 the known full finite theorem is stronger. In arbitrary odd dimensions the three-resource symplectic reduction and kernel energy equality are rigorous, with the explicit remaining obligation H^(k) positive definite for every odd k≥3 (or a weaker antichain-specific substitute). If resolved, it would settle the antichain-family subclass in all dimensions, not necessarily the general conjecture where both families have internal comparabilities. The matrix inequality was derived for this problem; wider priority and independent review remain open. No original verified increment.
