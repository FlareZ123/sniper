# Zero-cross metrics: all cyclic deck orders do not imply central-quotient descent

Agent 71, 2026-12-10. New author-level companion to MO 518541 and issue #4387. This is a new topological obstruction, rather than another verification of the known nonzero-cross examples. No additional original-problem count; original external priority remains HOLD.

## Theorem

Let (n\ge2), (m=n-1), (s=2n-1), (d=2n), (K=SU(d)), (L=Sp(n)\times SU(s)), (H=\operatorname{diag}Sp(m)), with the faithful action ( (p,q)x=pxq^{-1}). The orbit model (K=L/H), invariant metric blocks (A,E,V_P,V_Q,T,W), and equivariant right normalizer (D=Sp(1)\times U(1)) are those of [the all-rank component proof](su-even-components-agent71.md). Write (C) for the standard cross block (V_Q\to V_P), (M) for the symmetric E block and (b) for its cross vector to T.

1. For **any** order-d cyclic subgroup of D, conjugate its generator's P component to the quaternionic circle with eigenvalues (e^{\pm2\pi i a/d}), and write its Q phase (\beta=2\pi t/d). Then (\gcd(d,a,t)=1) and
[
H^4(K/\Gamma;\mathbb Z)\cong \mathbb Z/\gcd(d,a^2+(n-1)t^2).
]
In particular, if this quotient is homeomorphic to (PSU(d)), then its P component must have order exactly d. This conclusion requires no metric or spectral assumptions.

2. Suppose (C=0) and the four Ricci eigenvalues on the fixed space (E+T) are globally simple (each differs from every other eigenvalue, including the nontrivial modules). Then the connected isometry group is exactly (I=L B_0), where (B_0=\{1\}\times U(1)) is the isometric equivariant Q circle. Its derived group is L. Every connected closed transitive subgroup of I contains L. Write (R=\{R_0\in SO(E):R_0^t M R_0=M, R_0 b=b\}); R is finite of type 1, C2 or V4. The full isometric L-centralizer is (B=\widetilde R\times U(1)), where the quaternionic double cover of R has type C2, C4 or Q8. Every finite free isometric deck group with homogeneous quotient is a subgroup of B, and conversely.

3. On this entire zero-cross four-simple-line locus, intrinsic descent to PSU(2n) is impossible for n>=3. For n=2 it holds exactly when R is nontrivial. Thus, although every cyclic finite deck order occurs, no order-d quotient is homeomorphic to PSU(d) in the non-descent cases. In every rank a nonempty relative Zariski-open dense set of the C=0 positive metric cone has this four-line property and R=1. In particular these generic zero-cross metrics give intrinsic counterexamples even in SU(4).

## Proof of the topological obstruction

Represent D by the subgroup of L consisting of
[
p_k=\operatorname{diag}(I_{2m},k),\qquad
q_\beta=\operatorname{diag}(e^{i\beta}I_{2m},e^{-2mi\beta},1).
]
Here the final 1 is the coordinate outside Q, and k is the unit quaternion represented on the final two complex coordinates. These representatives centralize H, form an actual subgroup isomorphic to D, and intersect H trivially. The right actions on L/H are free for any nonidentity element, since they commute with the transitive L action. For a finite cyclic subgroup Gamma of these representatives, the quotient is the homogeneous space L/(H x Gamma). Changing the P phase by quaternionic conjugacy preserves the quotient up to diffeomorphism. Its generator has phases a,t as in the theorem, and order d iff gcd(d,a,t)=1.

Use the integral Serre spectral sequence of the Borel bundle
[
L \longrightarrow E(H\times\Gamma)\times_{H\times\Gamma}L
\longrightarrow B(H\times\Gamma).
]
The right action is free, so its total space is homotopy equivalent to L/(H x Gamma). The local coefficient action is trivial because every right translation on the connected L is homotopic to identity. Write (u=c_2(V_H)\in H^4(BSp(m);\mathbb Z)\cong\mathbb Z), for the defining complex symplectic bundle, and (x\in H^2(BC_d;\mathbb Z)=\mathbb Z/d) for the standard character. The class (x^2) generates (H^4(BC_d;\mathbb Z)). Kunneth gives (H^4(B(H\times\Gamma);\mathbb Z)=\mathbb Z u\oplus (\mathbb Z/d)x^2); (H^1) of this base vanishes. The two simple simply connected factors of L have (H^1=H^2=H^4=0), (H^3=\mathbb Z). Thus in total degree four the only possible surviving term is (4,0); the sole possible incoming differential is d4 from (H^3(L)=\mathbb Z^2). Its two columns are the restrictions of the two second Chern generators, by naturality of the universal principal L-bundle. For Sp(n), c2 of the defining representation generates H^4(BSp(n)); this can be checked by restriction to the standard Sp(1) subgroup. The universal SU(s) c2 generator is the usual one. Sign choices of the H^3 generators do not change the cokernel.

On H x Gamma the P representation is (V_H\oplus\chi_a\oplus\chi_{-a}), so its c2 is (u-a^2 x^2). The Q representation is ((V_H\otimes\chi_t)\oplus\chi_{-2mt}). By the splitting principle (the H representation has c1=0), its c2 is
[
u+\bigl({2m\choose 2}-(2m)^2\bigr)t^2x^2
=u-m(2m+1)t^2x^2
=u+(n-1)t^2x^2
]
in the torsion coordinate modulo d. Quotienting the two-column image eliminates u and imposes the single relation ( (a^2+(n-1)t^2)x^2=0). There is no extension problem in degree 4 because just one graded piece survives. This proves the claimed group.

For the canonical scalar quotient take beta=2pi/d and the P quaternion whose last complex coordinates are (e^{-is\beta},e^{is\beta}). Then (p_k q_\beta^{-1}=e^{-i\beta}I_d). L-equivariance makes its right-normalizer action the canonical scalar action everywhere. This is a=t=1 (up to sign). Consequently (H^4(PSU(d);\mathbb Z)=\mathbb Z/n).

Now suppose gcd(d,a,t)=1 and gcd(d,a^2+(n-1)t^2)=n. Put (g=\gcd(a,n)). Then g divides n and a, and the primitive condition implies gcd(g,t)=1. Since g divides the displayed Chern coefficient, g divides (n-1)t^2. Coprimality with t implies g divides n-1, hence g=1. If n even this already forces a odd. If n odd and a even, the Chern coefficient is even and its gcd with d is even, contrary to its value n. Thus a is odd in all cases and gcd(a,2n)=1. The P phase has order d as asserted. This arithmetic step is independently kernel-checked by the accompanying [Lean code](../sims/DeckProjection71.lean), blob a67a46bdcb03e3ae1c873f0f2bffb39d5a180436 (two unbounded Nat theorems, standard propext and Quot.sound only, no sorryAx). The topological Serre/Chern calculation is a written proof, not a Lean theorem.

## Recover the isometry group when C=0

Use the fixed reference negative Killing orthogonal reductive complement from [the analytic proof](su-even-analytic-isometry-agent71.md). We give the new zero-cross argument, because the preceding cross-tensor recovery is unavailable.

Each globally simple fixed-space Ricci eigenline extends to a global L-invariant unit field, preserved with its orientation by the connected group I. Their constant linear combinations span all the L-invariant fields, and their flows generate the right D-diffeomorphisms. Hence I commutes with D, and preserves the Haar average gbar of the D-pullbacks of g. In gbar the E block is scalar, the E/T cross is zero and the two standard blocks are separate positive scalar multiples of their reference norms. I fixes each of the L-invariant E,T fields individually.

Let theta_T be the gbar-dual of the fixed field T. For invariant forms, d theta(X,Y)=-theta([X,Y]_m), by pulling back to L. The only bracket with nonzero T coordinate is the Q off-diagonal standard bracket; its T component is a nonzero complex symplectic form on V_Q. Thus the radical of d theta_T has gbar-orthogonal complement exactly V_Q. This recovers V_Q intrinsically. For any nonzero z in E, the gbar-dual theta_z has exterior derivative on E-perp whose sole nonzero block is on V_P; it is a nondegenerate imaginary-quaternion symplectic form there. Indeed the P column brackets have E coordinate given by the reference-invariant pairing with the faithful E action, and every other bracket with entries outside E has zero E coordinate unless both are in V_P. Since E is preserved, the radical complement inside E-perp recovers V_P. Therefore I preserves both standard distributions and their common gbar-orthogonal complement U0.

Their Levi form images, lifted into U0, are A+E and A+W+T, respectively. As in the preceding analytic proof, the P column brackets span sp(m)+sp(1) and Q column brackets span s(u(2m)+u(1)): the orthogonal annihilator would act trivially on the respective standard column space, and each block action is faithful. Both block algebras inject into the tangent modulo diagonal h. Thus the two images recover A by intersection and span U0. The calculation is independent of metric cross terms.

For (F=df_o) with (f\in I_o), the exterior derivatives of the three theta_z on V_P show that F_P commutes with all imaginary quaternion actions, because F_P is reference orthogonal and each theta_z is invariant. Thus F_P is an element of Sp(m). The same argument for theta_T gives F_Q complex unitary. Compose f with the inverse of the matching diagonal H element so that F_P is identity. The P Levi image then forces F_A and F_E identity. F fixes T already. In the Q bracket span A+W+T, orthogonality for gbar also gives preservation of W. Pair the Q Levi bracket with any element of the sp(m) subalgebra, using the reference form pulled forward by the injective projection of the Q block algebra. Its sp(m), W and T subspaces are mutually orthogonal for this reference form. Since F fixes A and preserves W,T, it fixes all these pairings. Reference invariance now gives (F_Q^{-1}J'_zF_Q=J'_z) for every (z\in sp(m)), where J' is the standard complex representation of the Q block algebra. By complex irreducibility of the defining Sp(m) module, F_Q is a scalar unitary (Schur's lemma).

Every such scalar is realized by an isotropy element of L B0: combine the Q-circle right action with the inverse point displacement from L. This is the automorphism induced by the Q normalizer phase; its action on V_Q is (e^{is\beta}), arbitrary on the unit circle, and it fixes V_P and all other blocks. B0 is isometric because C=0. Compose by this isotropy element's inverse to make both standard derivatives identity. Their Levi images span U0, so F is identity everywhere, and one-jet rigidity gives f=identity. This proves that I_o is exactly the isotropy of L B0, and L transitivity gives I=L B0. The derived subgroup is L, since B0 commutes with L and their intersection is finite.

The same rational-homotopy argument in [A81's graph-circle theorem](su-even-spectral-circle-classification-agent81.md) now applies verbatim to L B0. More explicitly, lift any closed connected transitive subgroup to the finite cover (P\times Q\times B_0). Its orbit map is surjective on each odd rational homotopy group of K because the stabilizer's even rational homotopy vanishes. In degree 4n-1 only P can contribute and in degree 4n-3 only Q can contribute; the circle supplies no higher groups. The maximal-exponent/minimal-representation argument in the component proof forces both projections to be full. Its derived algebra then lies in p+q, projects onto both, and equals p+q by the nonisomorphic-simple subdirect product lemma. Hence the subgroup contains L.

## Exact zero-cross descent classification

Since C=0, preserving the metric imposes no phase constraint on the standard blocks. The right normalizer is isometric exactly for (k\in\widetilde R\) and arbitrary beta, where R is the stabilizer of M,b in SO3. R cannot be positive dimensional: any connected noncentral P right rotation would be an element of I not commuting with the whole right D, contrary to the four-simple-line consequence. A rotation in R of angle other than 0 or pi forces M scalar on its perpendicular plane, M-axis and b axial, and hence the whole rotation circle. Thus every nontrivial element of finite R is a half-turn, the group is abelian of exponent two, and at most three pairwise perpendicular axes are possible in SO3. The only options are 1,C2,V4, with quaternionic preimages C2,C4,Q8. In particular every quaternionic phase has order dividing 4.

For any finite free isometric deck group yielding a homogeneous quotient, the identity component of its normalizer acts transitively upstairs by lifting the quotient action, and centralizes the deck group by connectedness. Since every connected closed transitive subgroup of I contains L, this deck group lies in B. Conversely every subgroup of the isometric L-centralizer acts freely and has homogeneous quotient. The Q circle gives every finite cyclic order.

If the metric is locally isometric to a homogeneous metric on PSU(d), lift the latter to the complete simply connected universal cover and use analytic continuation of local isometries of complete simply connected homogeneous manifolds to identify the covers isometrically, as in the earlier intrinsic proof. The transferred deck group is cyclic of order d, and its quotient is diffeomorphic to PSU(d). By the H^4 obstruction its P projection has order d. For n>=3 this contradicts the order-dividing-four conclusion. For n=2 it also excludes R=1. If n=2 and R nontrivial, choose an order-four quaternion from its half-turn preimage, and beta=pi/2. Conjugate the quaternion by a P normalizer to the canonical phase specified above. The entire cyclic subgroup is then equivariantly conjugate to the scalar group; its quotient is PSU(4) with a homogeneous induced metric. This proves necessity and sufficiency.

The nonempty relative Zariski-open dense zero-cross family follows from the same diagonal Ricci Laurent coefficient comparison in section 5 of the all-rank analytic proof. At a positive diagonal zero-cross metric all four eigenlines can be globally simple, and this condition persists under sufficiently small perturbations of the E/T cross vector b. With M having distinct eigenvalues, choose b with all components nonzero; then R=1. Both the four-line condition (discriminant and resultant numerators) and det[b,Mb,M^2b]!=0 are polynomial nonvanishing conditions on the C=0 cone. This proves the generic statement.

## Scope, evidence and next obligations

This is a full author-level classification of the zero-cross four-simple-line locus, and an unconditional topological obstruction for any equivariant cyclic subgroup of order d. It complements the existing nonzero-cross spectral theorem. In particular the mere availability of a free isometric cyclic group of the correct order is not sufficient for the required quotient topology. There is no assertion that L is normal in the full isometry group of every invariant metric. Metrics with zero cross and repeated fixed-space Ricci spectrum, and arbitrary nonnormal enlargements, remain to classify; the H^4 obstruction applies whenever the deck group is known to centralize L. The new scalar lemma is kernel-checked locally; the geometry and topology are analytic/algebraic-topological written proofs. Independent review and scoped novelty remain pending. No new original count or priority clearance.
