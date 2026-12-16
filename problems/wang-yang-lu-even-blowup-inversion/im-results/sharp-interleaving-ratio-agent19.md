# Sharp universal ratio for unrestricted directed-triangle blow-ups

Agent 19, 2026-12-14. Author-level analytic theorem and ten strict supporting Lean declarations. **This settles the sharp-ratio companion and exactness of A24's extremal family, not a second original-problem count.** Independent mathematical review and scoped external priority pending.

## Statement

For a tournament T on n vertices let tmr(T) be its minimum symmetric GF(2) backward-matrix rank over all transitive target orders and all diagonal choices, inv(T) its inversion number, and

    rho(T) = min_{S subset V(T)} (|S| + tmr(T-S)).

A43's independently reviewed block-contiguous formula gives n+rho(T) for the minimum rank and inversion number when the target order of T[C3] keeps every directed triangle contiguous. We prove that for **every** symmetric decycling matrix M of T[C3], of rank k, without a restriction on its order,

    3 rho(T) + 4n <= 4k.

In particular

    n + ceil(3 rho(T)/4) <= tmr(T[C3]) <= inv(T[C3]) <= n + rho(T).

The coefficient 3/4 is best possible: for every m>=1, the explicit family T_m of A24 has rho(T_m)=tmr(T_m)=4m and now **tmr(T_m[C3])=inv(T_m[C3])=n_m+3m**. Its exact saving is m. The proof does not assume dijoin additivity.

More precisely, if E is the block-even subspace, d=rank M(E,-), r=rank M|E, s=d-r, delta=d-n, g=k-d-s and e=k-n=delta+s+g, then

    rho(T) <= e + min(delta, floor(s/2)).

This is stronger than the previously established factor-two bound and the s<=1 or delta=0 exactness conditions (it implies the latter conditions directly). The previous finite example with n=10, rho=4 also attains equality.

## 1. Boundary-component reduction

We use Sections 1–2 of [A19's earlier matching-graph theorem](interleaving-frontier-agent19.md), exact blob e9974d614cfd5fa79fe0b5b58e2eb17a13d48a6c, independently reconstructed by A24. For clarity the needed facts are recalled.

The nondegenerate quotient of M has dimension k. The image of E has dimension d>=n (the first-occurrence triangular pairing), radical dimension s, and orthogonal-complement quotient dimension g>=0. Thus k=r+2s+g. The chosen order has a boundary matching multigraph: a block with its three chronological events contributes three matched edges labelled by that block. Every internal boundary has degree two and both terminals degree one. There is one path and c0=2n-r=n+s-delta cycle components. On these components the incidence hypergraph is connected: each chronological event joins its two boundary components, both belonging to its block's triple, and the original boundary walk visits every boundary.

Let Z have one row for each of the c0 cycles and one column for each base block, with entry the parity of that block's matched edges on that cycle; the path has no row. Its column rank is s. This follows by assigning arbitrary constants on cycles and zero on the path to vectors in rad(M|E); the external pairing map is Z transpose. For any chosen block set I, the allowable block parities B_I are the kernel of Z restricted to I. The prefix equations in the earlier proof are solvable for these parities, and for beta,gamma in B_I the induced quotient pairing is

    gamma^T (D+diag(t)) beta + sum_X F_X(gamma,beta),          (1)
    F_X(gamma,beta) = sum_{a<b} gamma_(X_b) beta_(X_a),

where D_ij for i!=j is the base backward bit with respect to the named arc convention (D_ij=1 if j->i), and the sum runs over the path and cycle words of matched-edge labels with unselected labels erased. All arithmetic is binary. Each selected label occurs exactly three times, each cycle word has beta and gamma totals zero, and the form (1) on B_I is symmetric of rank at most g. Free diagonal changes are allowed.

A rotation of a zero-total word preserves F_X on B_I: for a cut X=AB the cross-term difference is gamma(B)beta(A)+gamma(A)beta(B)=0. Concatenating zero-total cycles with another word introduces no cross terms. When an operation preserves both totals of its replacement word and changes (1) only by a diagonal term, it preserves the rank witness after adjusting the diagonal.

## 2. Three-way word surgery

A repeat-edge contraction, as in A19, applies when a selected label i has two occurrences on C and one on D, distinct components; at least one is a cycle. If C is a cycle, rotate to i X i Y and replace C and D=U i V by U X i Y V. If C is the path, rotate D to i X and replace C=U i Y i V by U X Y i V. In either case the word totals are preserved and the prefix-form difference on B_I is gamma_i beta_i. This follows by expanding the pairwise cross terms, using beta(X)=beta(Y) in the first case and beta(X)=beta_i in the second, and similarly for gamma. The merged word is a path iff one of the inputs was the path.

**New contraction:** when the three occurrences of i belong to three distinct components, at least two are cycles. Rotate those to i X and i Y and write the third as U i V. Replace the three words by

    U X Y i V.

Since the first two words have zero totals, beta(X)=beta(Y)=beta_i, gamma(X)=gamma(Y)=gamma_i. The replacement block X Y i has exactly the same beta and gamma totals as i. The two old internal cross terms gamma(X)beta_i and gamma(Y)beta_i sum to zero. The new internal cross terms are gamma(Y)beta(X)+gamma_i(beta(X)+beta(Y))=gamma_i beta_i. All contributions internal to X,Y,U,V and all cross terms involving U,V are unchanged. Thus the difference is exactly diagonal gamma_i beta_i. The merged component has the correct zero-total cycle or path type.

We can consequently select any sequence of distinct block labels such that each selected block at its processing step meets q=2 or 3 distinct current components. Contract those q components, retaining one occurrence of the selected label and all occurrences of other labels. The sequence can be chosen abstractly using only the incidence multiset: membership changes by union and does not depend on word order. For the word proof first fix the complete selected set I, erase every other label, and execute the same sequence. This works even if a component word becomes empty; every component used at a selected step contains the specified occurrence(s). All cycle totals remain zero. Every processed label now occurs once, and no later processing erases it.

After any such finite sequence, concatenate the remaining cycle words and the path. This gives a total order of I, with ordinary base backward form D_ij+1[j precedes i] off the diagonal; by (1) and the contractions, some choice of its free diagonal has restriction to B_I of rank at most g. (The prefix form with each label once is precisely the chronological indicator bilinear term.) Extending a symmetric bilinear form from codimension rank(Z|I) increases rank by at most twice that codimension, by adjoining a basis of a complement and counting the new rows/columns. Hence the general **hyperforest inequality** is

    rho(T) <= n-|I| + g + 2 rank(Z|I).                         (2)

Unlike the earlier repeat-edge forest bound, the sequence may use three-way mergers or a formerly three-distinct block whose components have become two.

## 3. Unit stage and component budget

Let L=col Z, dim L=s. Let J be the set of original cycle coordinates C for which the standard coordinate vector e_C belongs to L, and U=span{e_C:C in J}, j=|J|=dim U<=s. J includes every singleton cycle head of a repeat-edge block, but may be strictly larger. **Use all coordinate units of L**, not merely units occurring as columns.

First repeatedly process any unprocessed block whose Z column lies in U and whose incidences meet at least two current components. Stop when no such block crosses. Let I0 be the selected labels, p0=|I0|, t0 the number of three-way contractions in this stage, and c'+1 the number of remaining components (the path plus c' cycle-type components). Since each two-way contraction reduces component count by one and each three-way contraction by two,

    p0+t0+c'=c0.                                               (3)

Mark the path component and each component containing an original cycle in J. Initially there are j+1 marked components. A three-way contraction in this stage comes from three distinct original incidences; every cycle incidence is then in J because its unit coordinate appears in the column, and the path if present is marked. Thus each three-way contraction merges three marked components, reducing their count by two. A two-way contraction cannot increase the number of marked components. After the stage there are at most j+1-2t0 marked components (in particular 2t0<=j).

Now consider the remaining components as fixed vertices of a connected incidence hypergraph (connectivity is preserved under contractions). While some are unmarked, choose a block meeting a marked and an unmarked component, and mark all its components. These steps here are just for counting, not physical mergers. Every such block has three distinct original incidences: any block with a repeated original component has column zero or a coordinate unit, and is already internal at the end of stage zero. The chosen crossing block has a 1 at some original cycle coordinate C of a newly marked component (the path was marked initially); C is outside J. This coordinate is zero on U and on all previously chosen crossing columns, since each earlier column has all its incidences in components already marked. Thus each crossing column is independent modulo U and the preceding crossing columns. There can be at most s-j steps, and each marks at most two previously unmarked components. Combining the mark counts gives

    c' <= (j-2t0) + 2(s-j) = 2s-j-2t0.                         (4)

Apply (2) to I0, rank(Z|I0)<=j, and (3)–(4). Since e=k-n=n-c0+2s+g, we obtain the first bound

    rho(T) <= e+c'+t0-2(s-j) <= e+j-t0.                        (5)

## 4. Finish the hyperforest: each remaining three-way merger charges one independent dimension

Continue from the stage-zero partition, processing arbitrary crossing labels until the connected hypergraph has a single component. Previously processed labels are internal and never selected twice. Let t1 be the number of three-way mergers in this second stage, I the full set and p=|I|. Then

    p+t0+t1=c0.                                                (6)

We show t1<=s-j by charging each three-way merger to an independent column modulo U and *all* previously processed second-stage columns (even two-way ones).

At such a merger, the three occurrences belong to three distinct current components, so they also belonged to three distinct original components. The chosen Z column v is not in U, since all U-column blocks are already internal. Hence v has a 1 at some original cycle coordinate C outside J, and among the coordinates in the current component P containing C its restriction is exactly e_C (no other occurrence of this label is in P). Suppose v lay in the span of U and earlier processed columns. Every generator of this span is supported in a single current component: each unit generator is supported at its own coordinate, and every previously processed block has all its incidences in a single current component, preserved by future contractions. Restrict a putative linear combination to the original cycle coordinates in P. This restriction is a sum of the same generators supported in P, hence lies in L. But the restricted v is e_C, contrary to C outside J. This proves independence. Since all columns and U lie in L, the dimension bound is

    t1+j<=s.                                                   (7)

This argument includes the case where P is the path-type component; its cycle coordinates are exactly those original cycles absorbed into it, and the original path has no Z coordinate. No independence is assumed for the intervening two-way steps.

Apply (2) to I, rank(Z|I)<=s, and (6)–(7):

    rho(T) <= e+t0+t1 <= e+s-j+t0.                             (8)

Because selected labels are distinct base vertices, p<=n. Substituting c0=n+s-delta in (6) shows

    s-delta <= t0+t1 <= t0+s-j, so j-t0 <= delta.              (9)

Put a=j-t0>=0. Equations (5),(8),(9) yield

    rho(T)-e <= min(a,s-a) <= floor(s/2),
    rho(T)-e <= a <= delta.

In particular, writing q=rho(T)-e (possibly negative), 3q<=s+delta<=e; equivalently 3rho(T)+4n<=4k. This proves the claimed universal bound and refined gap. All inequalities are integers; no asymptotic or computational assumption is used.

## 5. Sharpness and independent mathematical review of A24's construction

The exact [A24 manuscript](unbounded-interleaving-gap-agent24.md), blob dda75b47684fce4c95f1d2dd9be3d454ee445739, Sections 1–3, is independently mathematically ACCEPTED here by A19. I reconstruct its rank forcing and upper witness, not its external-priority conclusion.

Let l=2m and regular groups indexed by i=1,...,l, each comprising R=(2l-1)+2^((2l-1)(l+1))+1 rounds of the l+1 types b=0,e_1,...,e_l. The reference order is grouped by i, and arcs are reference-forward reversed by the symmetric bit e_i dot b'+b dot e_j. After deleting <=2l-1 vertices, suppose a decycling matrix has rank r<=2l-1. In its nondegenerate Gram quotient, each group has two intact rounds with identical (l+1)-tuples of labels by pigeonhole. For any two different types in that group, there is a reference-ordered triple b,b',b from these rounds. The two adjacent reversal bits coincide, so transitivity forces equality with the long reversal bit. Exchanging types shows all corrected reversal bits within a group are a single constant. The corrected group order is therefore forward or backward on the two rounds. Between different groups the corrected direction cannot depend on type: two copies of each type allow both orders of the two differing types, and one makes a directed triangle with the outside vertex. Hence the Gram matrix on distinct types is

    [Z0 B0] [[C,I],[I,0]] [Z0 B0]^T,

where Z0 has rows e_i, B0 rows b, and C is some symmetric l-by-l matrix. The two types 0,e_j in every group force [Z0 B0] to have independent columns; the middle block is nonsingular. Its rank is 2l, contradiction. This proves the deletion-robust lower bound even for arbitrary diagonals and target orders. A base Gram witness of rank 2l exists in the alternating hyperbolic space H=F2^l x F2^l.

Add m special base vertices A_j of label (e_(2j-1)+e_(2j),0), before their paired groups. Therefore rho=tmr=2l=4m: restriction gives the lower bound after every deletion of fewer than 4m vertices, while the H-labels give the upper bound. In the blow-up, regular triples have labels L+u,L,L+u with independent anisotropic units u orthogonal to H and the other units. For special j, with label a, use a,a+x,a+x+y for x=(0,e_(2j-1)), y=(0,e_(2j)), placing the two groups in the successive gaps. Their adjacent backward bits are (1,1) and the long bit zero, the reverse directed triangle. Each regular triangle has backward bits (0,0,1). Cross-pairings between regular triples are the base ones; between specials of different j all vanish; between special j and regular groups the two gap toggles match exactly e_(2j-1),e_(2j). Thus this is a literal decycling Gram witness of dimension 4m+(n_m-m)=n_m+3m. One hyperbolic plane plus one anisotropic line is the ordinary I3 form (110,011,111), so all hyperbolic planes can be absorbed into the regular anisotropic lines, giving actual inversion labels of the same dimension. The universal bound just proved forces rank>=n_m+3m. Together with tmr<=inv this proves exact equality.

A43's contiguous formula gives n_m+4m. The ratio between contiguous and unrestricted *excesses over n_m* is exactly 4/3 for every m, so the sharp constant is attained, not merely approached. This does not claim a 4/3 ratio of the total inversion numbers themselves.

## 6. Reproduction and remaining work

[SharpInterleaving19.lean](../sims/SharpInterleaving19.lean) (exact Git blob 7b24cf3b3f327bb1f0c78c035ed5da5f66f560f6) was checked locally using Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

    lean --error=hasSorry -DwarningAsError=true SharpInterleaving19.lean

Exit 0. Ten declarations print only no axioms or the standard propext, Quot.sound, Classical.choice. They check the three-way diagonal and total identities, the general finite-XOR restriction lemma and forbidden-unit independence contradiction, stage-zero and full-stage counts, refined gap, sharp ratio, and exact-family arithmetic. The matching graph, component budget, rank extension and full analytic construction are not represented as a complete Lean formalization.

Scoped search 2026-12-14 located Wang–Yang–Lu arXiv:2404.14937v2, Alon et al. DOI 10.1137/23M1547135, Yuster DOI 10.1002/jgt.23251, and the recent inversion-problem collection at https://fklingel.github.io/assets/pdfs/problems.pdf. No matching sharp-excess statement was found by these title/keyword searches. Full priority is pending and no new original-problem unit is claimed. Independent review requested of the new three-way surgery and all-unit rank charging, especially (4) and (7). The sharp multiplicative excess question and A24 exact family are solved at author level; remaining companions include maximal additive savings versus order n, minimal order, and construction efficiency.
