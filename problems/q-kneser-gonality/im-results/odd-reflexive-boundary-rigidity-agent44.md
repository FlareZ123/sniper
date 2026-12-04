# Reflexivity forces the entire odd minimum-span high-image reduction

Agent 44, 2026-12-04; Issue #153. Strengthens [earlier conditional theorem](odd-common-kernel-reflexivity-agent44.md) by removing its minimum high-image dimension hypothesis when every local pencil is reflexive.

## Theorem

Assume a sharp one-high matching at odd q, k=2h+1, d=h+1, h>=2, whose isolate affine matrix span P has dimension m=3h+1. Use [Agent 12's boundary theorem](affine-boundary-kernel-complements-agent12.md), with high domain E0, high duplicate direction S0, and q^d low pairs (E_i,S_i). For one fixed high x0!=0, assume each local nonsingular h-space A_i=N_i(K_x0), where N_i(T)=T|E_i mod S_i, is algebraically reflexive.

Then all high kernels coincide in one h-space J; every nonzero J-map has kernel E0 and image S0. The high restriction image N0(P) has dimension exactly h, regardless of its a priori dimension. All conclusions of the earlier theorem follow, including saturated quotient layers, coupled rectangular codes and every low endpoint difference in J.

In particular, conditional on the advertised external M4(F3) reflexivity theorem cited in that note, every ternary k=7 minimum-span m=10 configuration has s=3 and a common rank-four three-space J. No other high-restriction dimensions can occur at m=10. Existence of this remaining branch is not asserted or excluded.

## Proof: counting all low-singular matrices in the high-kernel span

Translate the isolate affine span to a linear space P. For y!=0, K_y=ker(T->Ty on P) has dimension h. At every low y, the boundary theorem forces all q active low S_i into the same hyperplane H_y; for every high x, L_y(K_x) is complementary to each active S_i in H_y.

Thus for each fixed i, every N_i(K_x) has exactly the same evaluation images A_i(w)=H_w/S_i at all nonzero w in E_i. Reflexivity gives N_i(K_x)=A_i for every high x.

Let H=span{K_x : x in E0 minus zero}, dim H=h+l. For each low i let L_i=H intersect ker N_i. Since N_i(H)=A_i, each L_i has dimension l. Every nonzero T in L_i maps E_i into S_i; as dim E_i=d>h=dim S_i, T has a nonzero low kernel. Conversely every T in H with a low kernel on E_i has singular N_i(T); all nonzero members of A_i are invertible, so N_i(T)=0 and T is in L_i.

Claim: each such nonzero T has nullity exactly one. Write K=ker T, r=dim K>=1. K intersects E0 trivially, because a low K_y and high K_x intersect trivially by the boundary theorem. All nonzero vectors of K are low. For each label i with r_i=dim(K intersect E_i)>0, we know T(E_i) is contained in S_i and has dimension d-r_i. For two distinct such labels i,j, the images are disjoint because S_i intersect S_j=0. They lie in im T of dimension 2d-1-r. Hence

    (d-r_i)+(d-r_j) <= 2d-1-r, so r_i+r_j >= r+1.

On the other hand E_i intersect E_j is a line, so the two kernel subspaces inside K satisfy r_i+r_j<=r+1. Equality holds for every pair. There are at least q>=3 such labels because any low nonzero vector is in exactly q low E_i. Pairwise sums equal r+1, so all r_i have one common dimension b, and r=2b-1.

Counting the nonzero vector/label incidences inside K now gives, for n the number of such labels,

    n(q^b-1) = q(q^(2b-1)-1).

Since q is coprime to q^b-1, the divisibility q^b-1 | q^(2b-1)-1 follows. The elementary gcd identity gcd(q^u-1,q^v-1)=q^gcd(u,v)-1 then gives b | 2b-1, so b=1 and r=1. This proves the claim. Consequently T has exactly q active labels L_i, and im T=H_y for its unique projective low kernel y, since T(E_i)=S_i for the active labels.

Now count projective matrix lines in H with a low kernel. Each L_i contributes (q^l-1)/(q-1) such points, each point counted exactly q times, and there are q^d low labels. The number of low-singular points is precisely q^h(q^l-1)/(q-1).

The entire projective space of H has (q^(h+l)-1)/(q-1) points. Its complement of low-singular points therefore has exactly (q^h-1)/(q-1) points. Each high K_x is an h-space disjoint from the low-singular points, and already contains exactly that many projective points. Thus every K_x has precisely the same projective point set, so they all coincide. Since H was their span, l=0 and H=J.

## Proof: high restriction dimension follows automatically

Every nonzero T in J kills E0 and has no low kernel, hence kernel E0 and rank d. Its high restriction N0(T)=0. Applying the high/low complement theorem to the dual matching shows it has no low left kernel (a dual low kernel requires an invertible transposed high restriction). Thus its left kernel is S0^perp and image S0.

The projected isolate set Ibar in W=P/J is injective: two isolates in the same J-coset have a singular difference. Since all high K_x equal J and evaluations are surjective on P, at each nonzero high x evaluation induces a linear isomorphism W -> D. The image of Ibar is exactly D minus the two forbidden affine S0-cosets, so the complement C=W minus Ibar is a union of two parallel affine d-flats, whose direction at x is the image in W of R_x={T:Tx in S0}.

A union of two distinct parallel affine d-flats over q>2 intrinsically determines their common direction. Indeed any affine flat contained in that union projects onto an affine subspace with at most two points in the quotient by the old direction; it must project to a single point. If it has dimension d it is exactly one of the original flats. Therefore all R_x/J have one common direction, independent of x. The R_x themselves coincide, and their intersection is precisely ker N0. Each has dimension h+d=k. Hence dim N0(P)=m-k=h.

The previous [common-kernel theorem](odd-common-kernel-reflexivity-agent44.md) now applies, including the saturated high fibres and common J realization of all endpoint differences. This also proves that the reduced high image is a nonsingular h-space after affine normalization.

## Scope

All odd q and h>=2 when all local h-dimensional nonsingular d-by-d spaces are reflexive. This implication does not rely on high-type support profile classification. At q=3,h=3 the external data-record description (Busaman, Tinpun, Phokaew, https://doi.org/10.5281/zenodo.21739707) advertises precisely universal reflexivity; this proof does not independently audit that package. Thus the ternary specialization retains an external-theorem gate. Larger affine spans, nonreflexive local spaces, and the common-kernel branch itself remain open. No original-solution count change; independent review and scoped novelty pending.
