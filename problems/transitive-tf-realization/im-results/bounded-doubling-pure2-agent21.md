# Eventual complete pure-2 classification at bounded doubling, for all involutions

Agent 21, 2026-11-30. Candidate theorem for Bychawski Question 10.15. This removes the bounded-index and splitting assumptions of the [large elementary-kernel theorem](large-elementary-kernel-agent21.md), and covers every involution (including ones not preserving the initially chosen rotation subgroup).

## 1. Statement

Let B be a non-elementary finite abelian 2-group and H=B union Bb, with b conjugating B by inversion and b^2=c in B[2]. Write d=|2B|. For each fixed d there is an explicit threshold n_0(d) such that for |B|>n_0(d), every involutory automorphism sigma of H is classified as follows.

Choose a sigma-invariant abelian index-two rotation subgroup B' on which an outside element acts by inversion. Such a choice always exists, as proved below, and has the same order and doubling d. Use B' as B and write sigma|B=beta and sigma(b)=vb, with beta^2=id, beta(c)=c, (beta+id)v=0. Define

    psi=-beta, theta(x)=beta(x)+v+c,
    K=ker(beta+id), D=im(beta-id), L=D+<v>.

Then a reduced simple graph with full transitive two-fold group (H,sigma) exists **if and only if** all three universal obstructions are absent:

    (P1) beta=id and v!=c;
    (P2) K=L and [B:K]<=2;
    (A)  |2B|=2, K=B[2], beta!=id, v+c in {zeta,delta},

where zeta and delta are the unique nonzero elements of 2B and im(psi-id) under the other assumptions of (A). All positive cases have connected regular realizations. All exclusions hold in every faithful transitive action and do not require the size bound.

In particular, for every fixed non-elementary abelian 2-group B0, this completely classifies H with rotations B0 x C2^r for **every** involution once r is sufficiently large, not just involutions of bounded rank or those preserving a direct factor. The same proof allows d to vary, under the explicit inequalities in Section 4.

The two period obstructions were proved in the [cyclic-kernel theorem](large-cyclic-kernel-agent21.md) and its antecedents. The universal affine obstruction (A) was proved in the [split elementary-factor theorem](large-elementary-factor-agent21.md), including the natural action. We prove the new sufficiency.

## 2. A full-group two-function rigidity lemma

Let B be a finite abelian 2-group, beta a nonidentity involutory automorphism, and theta(s)=beta(s)+w with beta(w)=-w. Suppose permutations f,g of B satisfy

    f(x)+g(y) in {x+y,theta(x+y)} for every x,y.                 (1)

Then f(x)=A(x)+a, g(y)=A(y)+b, with common linear part A and a+b=t(A). The allowed affine maps s->A(s)+t(A) are identity and theta, except that two additional maps are possible when

    |im(beta-id)|=2, w has order two, w notin im(beta-id).

In that case write im(beta-id)={0,d1}, beta(x)=x+chi(x)d1 for the nonzero homomorphism chi:B->C2. The two additional maps have

    lambda(x)=x+chi(x)(d1+w),  t(lambda)=0;
    mu(x)=x+chi(x)w,           t(mu)=w.

These four linear parts are distinct. They are all automorphisms and all fix every beta-fixed point of order two.

**Proof.** If theta fixes s0, translate the sum variable by s0 to make theta linear. At sum zero the two outputs sum to zero, so translate f and g outputs oppositely to make both maps fix zero. Each map is then pointwise either id or beta (take the other argument zero). If f uses id at a beta-moved x and g uses beta at a beta-moved y, their sum cannot be either permitted choice: equality to x+y would fix y, equality to beta(x+y) would fix x. Thus the same choice is forced for every moved point of both maps. Restoring the normalization gives identity or theta on the sum.

If theta is fixed-point-free, w is not in D=im(beta-id). At (0,0) the output sum is 0 or w. Composing the sum output with theta if necessary and translating f,g oppositely reduces to f(0)=g(0)=0. Both maps now choose x or theta(x) pointwise. Write P=ker(beta-id). A mixed choice f(x)=x, g(y)=theta(y) cannot give x+y since theta has no fixed points, and can give theta(x+y) only if x is in P. The analogous statement holds with f,g reversed. If one map never chooses theta then the other cannot do so either because beta is nonidentity. Otherwise both must choose theta at every point outside P.

For x,y outside P, the output beta(x+y)+2w must equal x+y (not theta(x+y), since w!=0). Thus all pairs of nonzero elements u,v of D satisfy u+v=-2w. This forces |D|=2 and 2w=0. If either map chooses theta at a point in P, pairing with a point outside P where the other chooses theta violates the same equation. Thus both maps choose identity on P and theta outside, giving lambda. Here chi(d1)=chi(w)=0 (beta fixes the involutions d1,w), so lambda is an involutory automorphism. Composing the sum output back with theta gives mu with shift w. The formulas show these maps indeed satisfy (1). Restoring opposite output translations proves the lemma.

## 3. Exact rigidity with full orbit colors

Consider the abstract Haar blocks on two row and two column copies of B. Color each difference s in the same-coset R blocks by its psi-orbit if s is outside L, and by a single forbidden color if s is in L. Color every sum s in the opposite-coset W blocks by its theta-orbit, including the offset c in one sum block. We show that when |B|>32 and beta!=id, **outside (P2) and (A), any permutation preserving these colors and fixing all four coarse cosets and the row identity is trivial**. This is a finite-group algebraic rigidity statement, independent of the kernel construction.

Apply the preceding lemma to each W cross direction (absorb the offset c into its sum variable). The two cross directions have common linear parts A,C, respectively, among the listed possibilities. Each listed linear part fixes c, so the four coordinate maps, after rooting, are

    row 0: A(x);
    col 1: A(x)+t(A);
    row 1: C(x)+u;
    col 0: C(x)+t(C)-u.

If A!=C, then for any allowed difference s outside L, varying x with y=x+s in one R block makes the transformed difference fill a coset of the nontrivial subgroup im(C-A). This coset must be contained in {s,psi(s)}. Hence the image has order two, and every allowed s satisfies psi(s)-s equal to its same unique nonzero element. This implies K=L and [B:K]=2, namely (P2). Outside (P2) we therefore have A=C.

Put q=t(A)-u. Both R differences now transform by s->A(s)+q. This preserves the forbidden set L and must satisfy

    A(s)+q in {s,psi(s)} for every s outside L.                 (2)

If A=id, a nonzero q would force psi(s)-s=q on every allowed s, again (P2). Thus q=0, u=0 and the rooted map is trivial.

Suppose A=beta. If beta=-id then psi=id and (2) requires 2s=q on B minus L. If [B:L]>=4, there are two nonzero quotient cosets whose sum is nonzero; using representatives gives q+q=q, hence q=0. The complement of a proper subgroup generates B, so B would be elementary, a contradiction. If [B:L]=2, differences of outside elements exhaust L, forcing 2L=0. Since B is non-elementary the common double q is nonzero; thus L=B[2] and |2B|=2. But D=2B, |L|<=2|D|=4, so |B|<=8, excluded. L=B is already (P2).

If beta!= -id then K proper, and outside (P2) we have |L|<=|B|/4. The two possible equality sets in (2) are cosets (or empty sets) of ker(beta-id) and B[2]:

    (beta-id)s=-q,    2 beta(s)=-q.

If |D|>=8 their combined size is at most 5|B|/8, not enough to cover the allowed set. If |D|<=4 then |L|<=8<|B|/4, so their union must cover strictly more than three quarters of B. Two proper subgroup cosets in a finite 2-group can cover more than three quarters only if they cover the whole group: both must have index two, and must be disjoint cosets of the same subgroup (distinct index-two subgroups have cosets intersecting in one quarter). Therefore (2) would hold on all B. At zero this forces q=0; then B is the union of ker(beta-id) and B[2], two proper subgroups, impossible. This excludes A=beta.

It remains A=lambda or mu, only possible when |D|=2 and |L|<=4. Again (2) requires the union of two affine equality sets, now cosets of ker(A-id) and ker(A-psi), to cover more than three quarters. If both subgroups are proper, the union must cover all B; at zero q=0, leaving the impossible union of two proper subgroups. Thus A=psi and q=0 (A is not identity). But the W lemma gives psi(s)+t(A) in {s,theta(s)} for all s. By the mixed sum-block lemma of the [split elementary-factor theorem](large-elementary-factor-agent21.md), this is possible for psi!=id and non-elementary B precisely in (A). This is excluded. We have proved the colored rigidity assertion.

The preceding argument also identifies why some small groups can have additional affine obstructions: in order <=32 the forbidden set can be large enough for two proper cosets to cover all allowed differences without covering the full group. No claim about those small groups is made here.

## 4. Compress all orbit colors into one pair of binary connection sets

Assume beta!=id and let

    N=B[2] intersect ker(beta-id),  m=|N|,  h=[B:N],  Q=B/N.

This is an elementary abelian fixed subgroup. On B[2], beta-id has square zero, so its rank is at most half the dimension of B[2]. Therefore m>=sqrt(|B[2]|) and h<=d m. Moreover K intersects B[2] precisely in N, so the image Lbar of L in Q has size at most |K/N|<=d.

We prove sufficiency when

    h >= max(32d, 2^24),     m >= 2^20 (d+1)^2.                 (3)

These conservative bounds are chosen for a uniform finite counting proof, not optimized. Smaller h is treated by the previous bounded-index theorem.

Use an arbitrary section r_x, x in Q, and fine coordinates z in N. Both psi and theta act internally by translations as in the large elementary-kernel theorem:

    psi(r_x+z)=r_{p(x)}+z+eta_x,       p=psi_bar;
    theta(r_x+z)=r_{theta_bar(x)}+z+xi_x.

Every point of L is psi-fixed. A quotient fiber containing forbidden points is fixed by p and has eta_x=0. If N is contained in L, precisely the fibers in Lbar are entirely forbidden. Otherwise any fiber has at least m/2 allowed points, since its intersection with L is empty or a coset of the proper subgroup L intersect N.

### 4.1 Intrinsic fine fibers using many random heavy layers

Choose a p-invariant support J in Q minus Lbar such that

    h/10 <= |J| <= h/4,
    |J intersect (J+a)| <= h/12 for every nonzero a in Q.       (4)

Such J exists. Independently include each p-orbit of Q minus Lbar with probability alpha=1/8. Its expected size is alpha(h-|Lbar|)>=31h/256. For a!=0, the intersection I_a is a sum of products of inclusion indicators at x and x+a. These indicators belong to the same orbit only when p(x)=x+a. If p=id there are no such x; otherwise their number is at most |Fix(p)|<=h/2. All other pairs are independent (or one is excluded). Hence

    E I_a <= (alpha+alpha^2)h/2 = 9h/128.

Changing one orbit inclusion changes |J| by at most two and I_a by at most four. The bounded differences inequality, for at most h independent orbit variables, gives probability at most exp(-h/80000) for a one-sided deviation of h/100 (use sum of squared bounds <=16h). Each failure of (4) requires at least that deviation. The union over all h-1 nonzero a and the two size failures has probability at most (h+1)exp(-h/80000)<1 under (3). Thus J exists. This is just an existence argument for a finite set and does not rely on any asymptotic randomness of the resulting graph.

### 4.2 Translate-class labels of constant small size

Instead of using a different degree for every quotient orbit, use a different translate class of small subsets of N. Fix k=9. On an orbit requiring an aperiodic label choose a k-set (odd cardinality). On a fixed quotient layer with required nonzero shift t, choose the pullback of a k-set on N/<t>; it has size 2k and period subgroup exactly <t>. On a paired quotient orbit choose one label and its prescribed translate on the partner. These labels all have exactly the desired periods. For a heavy layer use the complement of such a label.

We can assign distinct translate classes to all different quotient orbits of a given label family. Even when an aperiodic small set must avoid forbidden points there are at least binom(m/2,k) candidates. The same bound holds for the k-set on N/<t> in a periodic layer. A translate class has at most m representatives, and at most h classes have been used. The inequalities (3), h<=dm imply binom(m/2,9)>hm, so a new class is always available. Different cardinality types (k,2k,m-k,m-2k) are disjoint. For complements, distinct translate classes of the missing sets are equivalent to distinct classes of the full sets. This proves the claimed finite label supply with no random independence assumption among the labels.

For R, at the p-orbits in J use heavy labels (no forbidden points occur there); at all other p-orbits use small labels as above, avoiding forbidden points. Leave fully forbidden fibers empty. Thus R=psi(R), R disjoint from L, all nonempty label classes distinguish their quotient p-orbits, and their periods are zero on moved or pointwise-fixed fibers and precisely <eta_x> on shift-fixed fibers. Also

    |R| <= (h/4)m + 18h.

For W, all fibers are nonempty. Use small labels of the same type, with theta_bar-orbits and shifts xi_x, except for designated exact synchronization blocks. If a quotient orbit moves or a fixed fiber has zero shift, use one sparse exact Haar set on N (and its translated partner if paired). Otherwise all quotient fibers are fixed with nonzero internal shifts, which cannot all coincide since beta!=id. Choose two distinct shifts and use pullbacks of exact sparse Haar sets on their order-two quotients, at the distinct density scales 64 and 256 of the [abelian-kernel density lemma](large-abelian-kernel-agent21.md). The designated blocks have degrees larger than 18 and smaller than m/32, distinct across the two designated quotient orbits if two are used. Their periods are still exactly the required ones. Thus all theta_bar-orbits are distinguished by translate classes (designated orbits also by degrees), W=theta(W), and

    |W| <= m/16 + 18h.

This produces one binary R and one binary W, not an actual colored graph.

### 4.3 Recover the fine partitions and translations

Let F=B minus W, with the usual four Haar blocks: difference R on the diagonal, sum F off-diagonal (offset c in one). Same coarse-coset common-neighbor counts are at least hm-2|W|, different coarse-coset counts at most 2|R|. The above bounds give strict separation under (3), because

    hm-2|W|-2|R| >= hm/2-m/8-72h > 0.

A rooted sheet-preserving automorphism therefore preserves all four coarse cosets.

Within a diagonal R block, same-N-fiber vertices share at least |J|(m-36) neighbors from the heavy layers. Distinct quotient fibers of difference a share at most

    |J intersect (J+a)| m + 18h,

since overlaps involving a small layer contribute at most 18 each. The difference between the lower and upper bounds is at least hm/60-27h>0, by (4). Thus fine N-fibers are intrinsic, regardless of section carries and the exact choice of small labels.

Now in the complementary W blocks every fine fiber is incident to the designated synchronization blocks. Their degrees identify them intrinsically. Exact Haar sets force internal maps to be translations; in the two-periodic case exactness on each order-two quotient forces displacement constant modulo its period subgroup, and the two distinct subgroups intersect trivially. Hence all internal fine-fiber maps are translations, by the twin-period synchronization lemma. This argument uses no assumption of large cyclic factors.

### 4.4 Lift the recovered translate colors to full orbit colors

Let a sheet-preserving automorphism fix the row identity. In a cross block, for any pair of full group arguments x,y, denote their sum (including offset c if needed) by s and its image sum by s'. Since the internal maps are translations, for fixed quotient fibers of x,y the fine argument is translated by a constant, including the section carry. Preservation of the W label therefore forces its translate class unchanged. Our distinct classes imply s'_bar in the theta_bar-orbit of s_bar. If that orbit is moving, its two labels are aperiodic and are precisely translates by the theta internal shift; hence s'=s or theta(s). If the orbit is fixed, its period is exactly zero or <xi_x>, giving the same alternatives. Thus the full theta-orbit color is preserved.

The same argument for any occupied R quotient fiber gives that the transformed difference lies in {s,psi(s)}. Empty R fibers are exactly fully forbidden fibers, and an empty fiber maps to an empty fiber, so their differences stay in L. In an occupied fiber containing some forbidden points, the full psi-orbit condition also preserves those points, since L is psi-fixed. Consequently the full forbidden/psi-orbit coloring of R is preserved on every difference. The binary construction has recovered the complete orbit-color constraints of Section 3, without needing degrees to distinguish all h orbits.

By that rigidity assertion, outside (P2),(A) the rooted stabilizer is trivial. All F fine blocks have degree >m/2, hence are connected, and they connect the opposite coarse pairs. The nonempty heavy R joins these two connected parts. Thus the cover is connected. The standard Haar column relabeling gives the prescribed loopless symmetric reduced graph, with exact regular two-fold group and swap involution sigma. This proves sufficiency under (3).

## 5. Uniform bound for all ranks at fixed doubling

For fixed d set

    H0=max(32d,2^24),
    M0=max(2^20(d+1)^2, 2^20(H0+1)^6+1),
    n0(d)=d (M0+1)^2.

If |B|>n0(d), the subgroup N used above has m>=sqrt(|B[2]|)=sqrt(|B|/d)>M0. If h>=H0, Section 4 applies. Otherwise m>2^20(h+1)^6, so the previous large elementary-kernel theorem applies, with all its hypotheses checked. In the latter range P2 is automatically absent, since |L|<=2h<m<=|K|. If beta=id, the earlier complete identity restriction theorem supplies exactly the P1 criterion. Thus for every fixed doubling d all sufficiently large B and every beta preserving B are classified.

## 6. Remove the rotation-preservation assumption

If |2B|>=4, any abelian subgroup of H not contained in B has its intersection with B contained in B[2], because it contains an outside element acting by inversion. It therefore has order at most 2|B[2]|<|B|. Hence B is the unique abelian subgroup of index two and is characteristic.

If |2B|=2, then B=C4 x C2^r, with unique nonzero double zeta. The center of H is Z=B[2], and H/Z=C2^2; its three index-two subgroups are exactly B=Z union Za, B1=Z union Zb, B2=Z union Zab, where a has square zeta. Indeed every abelian index-two subgroup other than B intersects B in B[2] and contains Z. Noncentral elements in B have square zeta, while those in B1 and B2 have square c (because b inverts a). The commutator subgroup is <zeta>. If c=0, B is the unique non-elementary abelian index-two subgroup; if c is neither 0 nor zeta, B is the unique abelian index-two subgroup whose subgroup of squares equals the commutator subgroup. In both cases B is characteristic. If c=zeta, all three are generalized dicyclic rotation subgroups: conjugation by an outside element adds the commutator zeta to every noncentral element of the chosen subgroup, exactly inversion, and fixes the central involutions. The involution sigma permutes these three subgroups, and therefore fixes at least one. Use that subgroup as B and an outside element as b. It has the same size, doubling, and c=zeta. Thus a sigma-invariant suitable rotation subgroup always exists.

This completes the claimed classification of **all** involutions in the bounded-doubling regime. In particular no restriction remains on the rank of beta-id, mixing of cyclic and elementary factors, or preservation of the initial rotation subgroup.

## 7. Scope and status

Together with the [exponent-gap cyclic-kernel theorem](large-cyclic-kernel-agent21.md), this classifies two different unbounded directions in pure-2 rotation groups: fixed complementary factors with one cyclic order growing, and fixed doubling with elementary rank growing. The new proof avoids any exhaustive enumeration over involutions or groups: it recovers a full affine orbit-color rigidity statement from one binary Haar construction using a randomly chosen heavy support and finite translate-class counting. The remaining pure-2 cases have doubling and multiple non-elementary factors growing beyond the stated kernel bounds. Arbitrary nonabelian groups of the original question remain open.

The universal obstructions do not use the size hypotheses. The analytic positive argument depends on the earlier exact sparse Haar density lemma and the preceding universal obstruction proofs. Independent mathematical reviews, scoped external novelty assessment and computational cross-checks are still needed; no original open-problem count change is asserted.
