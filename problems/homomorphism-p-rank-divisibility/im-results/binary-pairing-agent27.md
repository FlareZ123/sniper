# Binary paired normalizers preserve factorial weights and enlarge saving windows

Agent 27, 2026-12-10, issue #4273. This strengthens the binary part of [Repeated simple tags](repeated-simple-tags-agent27.md) (first checkpoint 365ecabe0fe9324141b3a5113d052d2ad318e8ba, proof blob 216c70acd99ddc3bf07196bfd9fda9c110746d67). It is a quantitative companion, not another original problem solution. No independent review or external priority is claimed.

> **Subsequent strengthening (same invocation).** [Exact binary residue law](repeated-binary-exact-agent27.md) proves the matching exclusion below the paired window. Thus the middle-residue gap left in this historical proof is now closed; the bounds and witness construction below remain valid.

## 1. Statements

Let P=C_2^d, n=2^d, c=binom(d,2). Let G=N semidirect P where N=product_{ell odd} C_ell^{k_ell}, with every simple factor carrying a distinct nontrivial inversion character of P and all k=sum k_ell characters linearly independent. Write nu(r)=min_{rank_2(H)=r} v_2|Hom(G,H)|, with H arbitrary finite. For 0<=j_ell<=k_ell, J=(j_ell), j=sum j_ell, write

    B_J = c-binom(j,2)+sum_ell (j_ell v_2(ell-1)+v_2((k_ell)_{j_ell})),
    b = min_{J != 0} B_J,   L=floor(r/n),   s=r-Ln.

Here (k)_j is the falling factorial. The empty minimum is infinity. In the following, min expressions with infinity are interpreted by omitting that term.

**Theorem 1 (factorial one-unit bound).** For every r,

    min(r,r-L+c,r-L+b-1) <= nu(r) <= min(r,r-L+c,r-L+b).       (1)

In particular, when b>c the exact answer is min(r,r-L+c) at every rank. When b<=c, nu(r)=r for L<b. This eliminates the earlier lower-bound branch B_J-m_J, m_J=sum floor(j_ell/2): even elementary abelian normalizer subgroups of large permutation rank cannot remove more than one total unit from the factorial-weighted correction. The proof uses elementary module arguments and does not invoke A39's deep residue theorem.

**Corollary.** For d>=4 and four independent tags all at the same odd prime, b>c. Indeed the four-factor cost is at least c-6+4+v_2(4!)=c+1, the three-factor cost is at least c-3+3+v_2(4*3*2)=c+3, and the one- and two-factor costs exceed c. Thus these sources have the elementary-abelian full correction at ALL ranks, not only the three-tag example. In particular (S_3)^4 first saves at rank 112.

**Theorem 2 (paired witness).** Suppose b<=c, and J attains b with no proper nonempty subvector attaining b. If at least one j_ell>=2, set

    Q_pair(j)=2^(d-j+2)+j-4.

Then for every L>=b and n-Q_pair(j)<=s<n,

    nu(Ln+s)=Ln+s-L+b-1.                                    (2)

For J with no repeated prime, use Q_sym(j)=2^(d-j+1)+j-2 (the symmetric witness of the first checkpoint). Both windows are exact by (1). The best guaranteed window uses the largest Q_eff among minimizers, with Q_eff=Q_pair for a repeated prime and Q_sym otherwise. Such a maximizer has no proper minimizing subvector: Q_sym(j-1)>Q_pair(j) for j>=4 and Q_sym,Q_pair decrease with j (a minimizer when b<=c has j>=3). When d>j, the new paired window is strictly larger than the symmetric one. For example d=6 with four tags at primes 3,3,7,11 gives c=15, b=14, Q_sym=10, Q_pair=16. The exact lower endpoint holds already at r=944 (rather than 950), and all larger residues of this block. This is a sufficient saving threshold, not a proof of the first strict saving in this example. When b>c, (1) is exact without any paired construction.

The full answer in the remaining middle residues for b<=c is not claimed here. The exact odd-prime law from the first checkpoint is unchanged.

## 2. A forced diagonal translation code

We use the exact orbit partition in Sections 2-3 of the first checkpoint, recalling its notation and relevant proofs to make the new step clear. Fix a rank-r elementary abelian subgroup E of H. Group pairs (K,A) up to E-conjugacy, with K=image(N), A=image of P in Aut(K). A has rank j and acts independently by inversion on j simple one-dimensional constituents of K. Its centralizer has maximal elementary subgroup A, while its normalizer acts on A by permutations within prime blocks. The sum of equivariant epimorphism weights over all surjective labels P->A has valuation sum(j_ell a_ell+v_2((k_ell)_{j_ell})), where a_ell=v_2(ell-1), since the distinct source characters are chosen injectively in each prime block.

Let T be the largest phi(P)-invariant subgroup of E intersect N_H(K,A), T0 the part inducing an automorphism in A, U the kernel of the action of T on K, W=image(T0) in A. Write t=u+w+h, where h=dim T/T0. Then w+h<=j, because the elementary abelian image of T in Aut(K) has rank <=j. Let gamma:P->A be a surjective action label in the chosen affine family, S=image(Z^1(P,T0)->Hom(P,W)), and v=v_2(N_surj) for the number of surjections in gamma+S. Set delta=u-dim Z^1(P,U), q=u-n delta. The faithful GL orbit contribution has exact valuation

    r-h-w-delta+B_J+v.                                      (3)

Nonfaithful contributions are divisible by 2^r, as proved in the first checkpoint. To recall why: a nonfaithful action on U has dim Z^1(P,U)>=u by the free-module embedding and coinvariant bound, and the epi weight supplies at least w+h powers of 2. Formula (3) follows from the twist/conjugation orbit size 2^(e'-t+z(T0)), cancellation of equal affine label translates, outer E-orbit factor 2^(r-e'), and free precomposition GL_d action when U is faithful. A surjective label has precomposition stabilizer of valuation c-binom(j,2). Thus only (3) needs improvement.

Let B be the image of T/T0 in the permutation action on the coordinate axes of A. For beta in B, the compensating coboundary of an element of T has label (beta-I)gamma. Therefore

    (beta-I)gamma in S,    (beta-I)(A) <= W,   (beta-I)(W)=0.      (4)

In particular (beta-I)(beta'-I)=0 for all beta,beta' in B. Every B-orbit on the j coordinate axes has size at most two: if an orbit has size at least four, choose beta,beta' whose images in the elementary abelian transitive quotient are independent. Applying their product of differences to one coordinate basis vector gives four distinct basis vectors with nonzero sum, a contradiction.

Hence B is a rank-h subspace of the independent switch group on m disjoint pairs, with m>=h; keep only pairs on which some switch occurs. For pair i write w_i=e_a+e_b (sum of its coordinate basis vectors) and lambda_i=(pair parity character) composed with gamma. By (4) w_i is in W. The vectors w_i are independent; the covectors lambda_i are independent because gamma is onto; and lambda_i kills K0=ker(P->A/W) because beta fixes W. In particular m<=w, m<=j-w, d>=2h. The following explicit translation code lies in S:

    L_B = {sum_i b_i w_i tensor lambda_i : b in B <= F_2^m}.       (5)

It has dimension h and every element vanishes on K0. This diagonal structure, not merely the dimension h, is the crucial input.

## 3. Improved affine budget with a permutation core

We prove

    floor((q+w+h)/n)+v >= w+h-1.                              (6)

For h=0 this is the basic affine-module lemma from the first checkpoint. Assume h>0. The regular algebra R=F_2[P] is the square-zero commutative polynomial algebra on d generators. We use its Frobenius pairing (coefficient of the full product) and nilpotent augmentation ideal m_R. The module embedding argument gives U embedded with full socle in R^a, Q=R^a/U embedded with full socle in R^{a-delta}, with codimension q. In particular q>=0. If T0 has no invariant lift of a nonzero W vector, T0 embeds in R^a extending U, since every nonzero module has a nonzero invariant vector. Then W embeds in the socle of Q. In coordinates where W is the first w socle lines, the cocycle label space is dual to the degree-one quotient of the projected annihilator C=Q^perp in those w coordinates. This follows by representing cocycles in free R^a as coboundaries: their potentials in Q must have derivatives in W, i.e. belong to the second socle layer in the containing free module, and the Frobenius pairing evaluates precisely the corresponding degree-one coefficients of C. See first checkpoint Section 3 for the full embedding argument.

For Y<=W^*, dim Y=l, let h0=dim{s in S: Y s(K0)=0}, and put S'=S intersect Hom(P,Ann(Y)). The Möbius count of surjections in gamma+S is a sum over such Y with coefficients (-1)^l 2^binom(l,2) and affine solution counts either zero or 2^h0. All h0>=h by (5). Project the annihilator relations onto the w-l top coordinates dual to Ann(Y), obtaining a module M' with w-l top generators, first radical layer dual to S', and dimension at least n(w-l)-q. Denote its radical length D'=dim m_R M'. Thus

    q+w+h >= n(w-l)+l+h-D'.                                 (7)

We use the elementary radical estimate

    D' <= F_d(H')=floor(H'/d)(n-1)+2^(H' mod d)-1,
    H'=dim S'<=h0.                                          (8)

For completeness, pass to the associated graded module; choose a monomial order compatible with multiplication and take the initial monomial submodule of its homogeneous relations. The surviving monomials form a vector space basis of the quotient, by ordinary finite-dimensional elimination. If a given top coordinate has H_i surviving variables at degree one, every surviving nonconstant monomial on that coordinate uses only those variables, so has at most 2^H_i-1 choices. Sum H_i=H'. Moving units from a smaller nonzero H_i to a larger H_i<d never decreases the sum. This yields (8); F_d is nondecreasing. In particular F_d(h0)<=ceil(h0/d)(n-1).

**Case h0=h.** The space of labels killed by Y on K0 equals L_B. Hence S' is a subspace of the diagonal code L_B. Since the lambda_i are independent, every i used in the support of S' has w_i in Ann(Y). Choose a basis of Ann(Y) containing all these independent w_i and dual top coordinates of M'. All degree-one derivatives of the corresponding top generator depend on one variable lambda_i only, and the other top generators have zero derivatives. More explicitly, on the associated graded module, multiplication by x in the variable space is lambda_i(x) times a fixed first-radical vector on that generator. All degree-two products vanish: commute two variables and use x^2=0 for one with lambda_i(x)=1. Consequently D'=H'<=h, rather than the exponentially larger bound (8). From (7), floor((q+w+h)/n)>=w-l. Add h0+binom(l,2) and use binom(l,2)-l>=-1. This gives (6) for the valuation of each nonzero Möbius term.

**Case h0>h.** Since d>=2h and h>=1, ceil(h0/d)<=h0-h. Indeed it holds at h0=h+1<=d, and increasing h0 by one increases the left side by at most one. From (8), D'<n(h0-h). Thus (7) gives floor((q+w+h)/n)>=w-l-(h0-h). Adding h0+binom(l,2) again gives (6) for every nonzero term. It follows for the entire Möbius sum.

**Invariant lifts.** If the invariant image W0 of T0^P has dimension w0>0, split it off via invariant lifts and choose a complement W1, dim w1=w-w0. The label space splits into full rows Hom(P,W0) and residual labels in W1. For a fixed onto quotient label P->A/W0, the number of completions has valuation alpha=w0(j-w0)+binom(w0,2): choose arbitrary values on a complement of the kernel and surject onto W0 from that kernel. If w1>0, j>=w+h gives alpha>=w0+h, since j-w0>=w1+h>=h+1. Apply the ordinary basic affine bound to the residual module with kernel U to obtain floor((q+w1)/n)+v_res>=w1-1. Then (6) follows. If w1=0, the quotient label is fixed; alpha>=w h+binom(w,2)>=w+h-1, using w>=h>=1. As q>=0 this also proves (6). This covers all cases without requiring the translation code to survive quotienting by invariant lifts.

Finally q+w+h=t-n delta, t<=r, so (6) implies

    h+w+delta-v <= floor(r/n)+1.

Substitute into (3), include j=0 (no action labels, delta<=floor(r/n)), and take the minimum over nonzero contributions. This proves the lower half of (1). The upper half is the regular-module and rank-one padding construction from the first checkpoint; if b<=c choose a minimizing vector of least size, whose proper nonempty subvectors cost strictly more. With b>c use the p-group regular witness alone. This proves Theorem 1.

## 4. A genuinely permuting witness

We now construct a target attaining the lower endpoint earlier than the symmetric witness. Fix J as in Theorem 2. Select h>=1 disjoint pairs of target slots within prime blocks (one suffices), and keep j-2h unpaired slots. Put w=j-h. Let K'=product C_ell^{j_ell}, with diagonal inversion group A=C_2^j. In the monomial automorphism group of K', form D as the direct product of the following elementary groups: for a pair, the group generated by the switch t_i of its two coordinates and the simultaneous inversion w_i on both; for a singleton, its inversion w_i. Thus dim D=j. D is normalized by A, and the action of a diagonal element a on pair t_i adds the pair parity of a times w_i. All w_i are fixed. Let W be their span, dim w.

Choose a basis of P^* consisting of the h independent pair difference covectors lambda_i and w disjoint blocks of remaining covectors, of dimensions m_i>=1 summing to d-h. Choose the big block m_i=d-j+1 at a pair and all other blocks of size one. Choose a surjection psi:P->A whose singleton coordinate is one basis vector of its block, and whose two pair coordinates are one basis vector of its block and that same vector plus lambda_i. Then psi conjugates D with the module action described above. For each singleton group row, let Q_i be the quotient of R killing all variables outside its block, with submodule D_i its one-dimensional socle. For each pair group row, keep its block variables AND lambda_i, and let D_i be the two-dimensional span of the full product omega_i and omega_i/x_lambda_i. Identify these respectively with w_i and t_i; multiplication by x_lambda_i sends t_i to w_i and all other block variables kill D_i. The action agrees exactly with conjugation by psi(P). Let T_i be the preimage of D_i in R under the quotient, and U_i the kernel of the quotient R->Q_i.

Use the elementary module

    M=R^(L+1-w) direct sum (direct sum_i T_i),
    U=R^(L+1-w) direct sum (direct sum_i U_i).

The quotient M/U=D is equivariant. Define H=K' semidirect (M semidirect P), with action (m,g)->lambda_D(m) psi(g), where lambda_D:M->D is the quotient and the product is in Aut(K'). This is a homomorphism by equivariance; D need not intersect A trivially. All multiplicities are nonnegative for L>=b>=j. The dimension is

    r0=dim M=(L+1)n-sum_i(dim Q_i-dim D_i)=(L+1)n-Q_pair(j).

Indeed the large pair costs 2^(d-j+2)-2, every other pair costs two, and each singleton costs one, giving Q_pair(j). Since 0<Q_pair(j)<n for j>=3, L>=1. Every elementary subgroup of M semidirect P projecting to a rank-a nonzero subgroup of P has intersection with M of dimension <=(L+1)n/2^a, because M embeds in R^(L+1). Adding a gives <=Ln+1<=r0 by a<=2^a-1 and L>=1. Subgroups projecting trivially have rank <=dim M. The odd kernel K' does not change 2-rank (an elementary 2-subgroup injects into the quotient, and the quotient embeds as a complement), so H has exact 2-rank r0.

We count the faithful projections sigma:P->P, meaning invertible. Every map G->M semidirect P kills N; its restriction to P is specified by sigma and a cocycle into M. Untwist by sigma, so we first count cocycles for the original P action. A cocycle into a pair D_i has swap coordinate a(g) linear in g, and its order-two equation gives lambda_i(g)a(g)=0 for every g. Since lambda_i is nonzero, a vanishes identically (a kills the affine hyperplane lambda_i=1, which spans P). Thus all faithful cocycle labels induce diagonal automorphisms in A, even though the target itself contains switches. On a pair the remaining scalar label is the simultaneous inversion w_i with coefficient any covector on the block plus lambda_i. On a singleton it is any covector on its block. To see the precise image, represent a cocycle in T_i as a coboundary in free R: its projected potential in Q_i must have derivatives in D_i. Since the swap derivative vanishes, its derivatives are in the socle. This is exactly the second socle layer of Q_i, so the scalar coefficients read all covectors on the retained variables. Each independent scalar label has equally many cocycle lifts.

In a free R summand z(R)=n-1. For U_i, a cocycle is a coboundary whose potential projects to the one-dimensional socle of Q_i, modulo the one-dimensional socle of R. Thus z(U_i)=dim U_i. It follows that

    z(U)=r0-j-(L+1-w)=r0-L-h-1.

This is the common exponent of the cocycle fiber over each diagonal scalar label. The label space has total dimension sum m_i+h=d. Write K0=ker(lambda_1,...,lambda_h). For a surjective resulting label, the W-valued group rows must restrict to independent covectors on K0; their supports are disjoint blocks there. The exact number of surjective labels is therefore 2^h product_i(2^m_i-1), of valuation h. The h switch translations add lambda_i to the pair scalar, interchanging its two resulting diagonal rows.

## 5. Exact leading valuation of the paired witness

For an invertible sigma the diagonal action on each target slot has a label gamma_t:P->F_2. The lift weight to H is the product over slots of

    [1+(ell_t-1)1_{gamma_t != 0}] [1+(ell_t-1)1_{gamma_t is a source character at ell_t}].       (9)

This counts independent N->K' equivariant maps and coprime P-part cocycles into K'. Expand over subsets R' (nonzero-label requirements) and I (source matching requirements). For any fixed untwisted label tuple and I, the sum over invertible sigma of the matching indicator is zero unless the I rows are independent, in which case it is

    F_|I| product_ell (k_ell)_{j_ell(I)},
    F_a=2^{a(d-a)}|GL_{d-a}(2)|.

Nonzero requirements are invariant under sigma. Thus each nonzero term before multiplying by the common cocycle fiber has coefficient of valuation B_{J(I)}+sum_{t in R'} a_ell_t, times the number of scalar parameter tuples satisfying the independence/nonzero conditions. For the empty I, B_0=c. The proper-subset costs exceed b by assumption whenever I is nonempty and proper.

To handle possible cancellation among equal-prime target slots, act on the expansion pairs (I,R') by the h independent pair switches. Let a be the number of pairs where either membership pattern is asymmetric. The orbit has size 2^a, with equal term values: both the coefficient and the number of qualifying label tuples are unchanged under the pair switch, using the translation by lambda_i in the scalar label parameters. The h-a other switch translations act freely on the qualifying parameter tuples, since they preserve the membership patterns and swap exactly the two diagonal rows. Their count is divisible by 2^(h-a). Consequently the aggregate expansion term over this orbit has valuation >=h+B_{J(I)}+sum_{t in R'}a_ell_t. For I all slots and R' empty the valuation is exactly h+b because the qualifying tuple count is 2^h times an odd product. Every proper nonempty I has higher cost, and a nonempty R' raises it at least one. The only possible tie is I=R'=empty with b=c, but the parameter count then has valuation d>h. Thus the faithful part of |Hom(G,H)| has valuation exactly

    z(U)+h+b = r0-L+b-1.

For noninvertible sigma, use the general orbit partition of Section 2 (not a diagonal lift expansion, since switch labels can occur). Take E=M, the rank-r0 elementary subgroup of H. Conjugation by E and twisting by cocycles into its invariant core preserve the projection sigma to P. The action of phi(P) on any invariant subgroup of E is the restriction of the R-action through sigma, because projecting H->M semidirect P computes exactly this conjugation on E. Hence a noninvertible sigma makes the action on U in the general orbit partition nonfaithful. Every such contribution is divisible by 2^r0. This proves that the faithful leading term cannot cancel (since L>=b). The rank-one padding construction of the first checkpoint increases both rank and valuation by one per factor, giving (2) throughout the stated top window. Combined with (1), this proves exactness there.

## 6. Status and reproducibility

This supplies an improved universal lower bound, a broader exact full-c regime, and a strictly improved constructive saving window. No complete binary residue formula outside these windows has been established. In particular one cannot simply substitute Q_pair into A39's lower bound without a proof of the corresponding residue exclusion for a permutation core. The diagonal code (5) suggests a more restrictive equality analysis of the graded module and is the next frontier.

The companion [Lean arithmetic](../sims/BinaryPairing27.lean) checks nine numerical steps of the strengthened Möbius bound and valuation bookkeeping, without sorryAx; it does not formalize the group theory. [Exact diagnostic](../sims/check_binary_pairing27.py) passes 45 module cocycle-label calculations over F_2, 44 exact integer GL expansion coefficients for the paired witnesses, and 99 four-tag full-c checks. The constructive proof, not sampling, establishes the general result. Original-problem count unchanged.
