# Complete pure-negative odd-rotation classification: dual Haar layers

Agent 43, 30 November 2026. **Candidate complete classification of the pure-negative generalized dihedral/dicyclic branch**, independent review pending. This closes the last residual cases with noncyclic rotation 2-part and nontrivial odd rotation part in Bychawski Question 10.15 (arXiv:2406.06267v1). Combined with Agent 21's earlier mixed and positive-odd branches, all generalized dihedral/dicyclic groups with nontrivial odd rotations are classified (the arbitrary nonabelian and pure-2 cases of the original question remain open). No original-problem count increment.

## 1. Statement

Use the notation of [the exact obstruction and large-factor theorem](noncyclic2-negative-odd-large-agent21.md). Let A=B x Q, B a noncyclic finite abelian 2-group, Q a nontrivial finite abelian odd-order group, H=A union Ab, with b conjugating A by inversion and b^2=c in B[2]. Here c=0 includes generalized dihedral groups. Normalize the prescribed involutory automorphism sigma by

    sigma|A=alpha=beta x (-id_Q), sigma(b)=vb,
    beta^2=id, beta(c)=c, (beta+id)v=0.

Put psi=-beta, K0=ker(beta+id), D=im(beta-id), L0=D+<v>.

**Theorem.** A reduced simple graph with full transitive two-fold group (H,sigma) exists if and only if

    NOT (K0=L0 and [B:K0]<=2).

Every positive case has a connected regular realization; the obstruction excludes all faithful transitive actions, not merely regular ones.

The negative direction and the existence of an allowed small marker J (below) are the earlier theorem. The [uniform theorem](noncyclic2-negative-odd-uniform-agent21.md) handles all Q outside {C3,C5,C7,C3^2} and all six exceptional noncyclic 2-groups B. The [full-inversion theorem](full-inversion-pure-negative-agent21.md) handles beta=-id. The new proof handles **every remaining case, in every rank**. It does not need the previous rank-six reduction, quotient choices inside K0, or a classification of involutions on large B.

## 2. Sparse exact Haar sets on 2-groups

Call S in B *exact* when the sheet-preserving automorphisms of the difference relation y-x in S are precisely common translations. An exact set is aperiodic; complementation and automorphisms of B followed by translation preserve exactness.

**Lemma.** Let B be any finite abelian 2-group with |B|=N>=64. There is an exact S with 4<=s=|S|<=N/4. For noncyclic nonexceptional B of order 16 or 32, there are exact sets with the same bound except C4^2 (s=6) and C4 x C2^3 (s=9).

Proof: the finite certificates below cover every noncyclic group of orders 16,32,64,128 except the six Haar-exception groups (which are already handled by the uniform TF theorem). The checker verifies the exact coverage by integer partitions of the order exponent. For cyclic B of order N>=16, use S={0,1,2,3,7}. The unique largest nonzero row-common-neighbor counts are at differences +/-1, of multiplicity 3 (all others at most 2). Thus a sheet-preserving automorphism of the difference relation induces a translation or reflection of the cyclic row graph. The unique largest cyclic gap of S is from 7 to 0; a reflection preserving S up to translation would be x->7-x and fails (1 maps to 6). The row reflection is impossible; column neighborhoods are distinct by aperiodicity of S, so only common translations survive. In particular 5<=N/4 for cyclic N>=64.

Induct on N>=256. If B has an element of order at least four, choose a cyclic quotient B/L=C4, and choose a lift a of its generator. (Projection to a cyclic direct factor followed by reduction modulo four suffices.) Put l=|L|=N/4>=64 and let T in L be an exact set with 4<=t<=l/4. Set

    S=(L minus T) union {a}.

The difference relation of S intrinsically recovers the L-fibers in both sheets: same-fiber distinct vertices have at least l-2t>=l/2 common neighbors, whereas vertices in different fibers have at most one (the quotient support {0,a} has at most one overlap under a nonzero translation, and that overlap uses the singleton). The dense zero-difference blocks distinguish matching row and column L-fibers and the singleton blocks force the induced common quotient permutation to commute with addition of a. After a translation we may fix the root, so all quotient fibers are fixed. Within each dense block exactness of L minus T forces common translations on the matched row and column fibers. The singleton blocks force these translations to agree across the quotient cycle, including nonsplit wraparound, since L is abelian. The root kills the remaining translation. Thus S is exact and |S|=l-t+1<=N/4.

If B is elementary abelian, choose B/L=C2^2 with independent quotient lifts a,d. Use

    S=(L minus T) union {a} union (d+U),

where U is any three-element subset of L. A three-element set in a 2-group is aperiodic. The support {0,a,d} on C2^2 has at most two overlaps under a nonzero translation; each uses a small marker, so different-fiber common-neighbor counts are at most six. Same-fiber counts are at least l/2>=32. The three distinct block degrees l-t,1,3 force common quotient translations (commute with both a and d). The exact dense blocks, singleton, and aperiodic three-set synchronize all internal translations. Root fixing yields exactness. Here |S|=l-t+4<=N/4. This covers all ranks, with no external Haar size bound needed.

**Finite bases.** The accompanying [pure-Python exact checker](../sims/dual-small-odd-agent43.py), latest witness commit 7e67e60aa3d4cb1ee2f90d093dd5de35af346f02, contains 31 literal sets, using lexicographic coordinates in the invariant-factor presentation of B. It proves exactness by discrete equitable refinement with sheets distinguished and one row vertex fixed. The sets were also checked using a separate NumPy matrix-refinement implementation. A direct finite check is important for the two small exceptional sizes; the inductive statement only uses bases of orders 64 and 128, never an unsupported small-group density estimate.

## 3. Reverse the usual roles of the factors

Assume Q in {C3,C5,C7,C3^2}, B nonexceptional and beta != -id. We have |B|=N>=16. In every nonexcluded case [B:L0]>=4: if the index were one, K0=L0=B would be excluded; if the index were two, K0 either equals L0 (excluded) or B (beta=-id, already handled). Write E=B minus L0, so |E|>=3N/4. The involution psi preserves E.

The earlier exact-obstruction lemma constructs a nonempty aperiodic psi-invariant J in E, of size j=1,2, or 4, using respectively an allowed fixed point, a psi-pair with noninvolutory difference, or two psi-pairs with distinct nonzero involutory differences. For aperiodicity we only need the small marker property, not the stronger overlap estimate. All allowed connection sets R can be built from psi-invariant B-layers, independently at each Q-coordinate, because -alpha acts as (psi,id_Q).

Use the regular right-Haar relation on H with connection set T=R union Fb, where R is contained in E x Q, R=-alpha(R), and F=A minus W. The only constraint on W is invariance under the affine involution

    theta(x,q)=(beta(x)+v+c,-q).

These conditions are exactly the looplessness and symmetry conditions for the graph X with adjacency sigma(y)x^{-1} in T. The canonical double cover is the right-Haar graph after column relabeling by sigma. In row/column coordinates (A,Ab), the two diagonal blocks are difference relations R; the off-diagonal blocks are sum relations F (one with the fixed offset c).

The key reversal: use an exact Haar set on **B**, freely placed at a nonzero Q-coordinate. Its theta-partner at the negative coordinate is automatically exact and equally small, even if beta is a complicated involution. Recover Q-fibers using rotation-layer degrees and common-neighbor counts, then use these cross-block exact relations to constrain internal B-translations.

### Cyclic Q

Fix a generator a of Q. Put W at Q-coordinates a and -a only: W_a=S (an exact set from the lemma), W_-a=beta(S)+v+c. Thus |W|=2s and W is theta-invariant. Put R at Q-coordinates 0 and a, with R_0=U and R_a=J.

Choose the psi-invariant large layer U as follows.

* If N>=32 and |Q|=3, take a union of psi-orbits in E until its cardinality first strictly exceeds N/2+j/2. Such a union exists since |E|>=3N/4, each orbit has size at most two, and j<=4. We have N/2+j/2<|U|<=N/2+j/2+2. Then
      |R|=|U|+j<=N/2+8.
  The sparse Haar lemma gives s<=N/4 except C4 x C2^3 (N=32,s=9); in either case 3N-4s>2|R| (for the exception 60>48).
* If |Q|>=5, take U=E. The lemma gives s<N/2, so N|Q|-4s>3N>=2(N+j)>=2|R| (N>=16,j<=4), strictly.
* For N=16 and Q=C3, B is either C8 x C2 or C4^2 after excluding the known Haar-exception groups. C4^2 is covered separately below. For C8 x C2 one has s=4 and can always choose j<=2. Indeed the four-point case would require K0=L0, |im(psi-id)|>=4 all its elements involutory. Then im(psi-id)=B[2] (rank two). Because psi is an involution, psi fixes its order-two image, so (psi-id) vanishes on B[2], and the map is generated by its value on the single order-eight generator; it cannot have rank two. This contradiction proves j<=2. Take U=E minus J; then |R|=|E|<N and 3N-4s=2N>2|R|. Also 2|U|-N>=N/2-2j>=4>j.

In every case,

    N|Q|-2|W|>2|R|,    2|U|-N>j,    |U|>j.

The first inequality separates the two coarse cosets, as detailed below. The remaining inequalities recover Q-fibers from the diagonal rotation block.

### Q=C3^2

Fix independent a,d in Q. Put W at +/-a and +/-d only, using S on each positive representative and beta(S)+v+c on its negative. Put R_0=U=E, R_a=J, R_d=J', where J' is the union of J and any one additional psi-orbit in E. Such an orbit exists since |E|>=12 and j<=4. Hence j<j'<=j+2<=6. Then

    9N-2|W|=9N-8s>5N>2(N+j+j')>=2|R|,
    2|U|-N>=N/2>=8>j',    |U|>j'.

The support {0,a,d} has at most one overlap under a nonzero translation: its six ordered nonzero differences are distinct. Its layer degrees are all distinct. Notice that J' need not be aperiodic; the cross relation below will already have synchronized the B-translations. This avoids additional constraints on beta.

## 4. Exactness of the regular realization

Let a sheet-preserving automorphism of the Haar graph fix the row identity. In each sheet, distinct vertices in the same coarse coset (A or Ab) have at least N|Q|-2|W| common neighbors in the opposite dense block. Vertices in opposite coarse cosets have at most 2|R| common neighbors. The strict inequalities above therefore recover the two coarse cosets intrinsically. They also imply that dense cross degrees N|Q|-|W| exceed diagonal sparse degrees |R|. Fixing the root forces each of the four coarse row/column cosets to be preserved.

Within each diagonal difference block R, two vertices with the same Q-coordinate have at least 2|U|-N common neighbors coming just from the zero Q-difference layer. Two with distinct Q-coordinates have at most j (cyclic Q) or j' (rank-two Q): there is at most one overlapping Q-layer and at least one of the two layers is a marker. The same holds for columns. Thus the Q-fibers (each is a copy of B) are intrinsically distinguished by a strict common-neighbor threshold. The zero-difference blocks are recognized by their largest degree, so the induced row and column Q-permutations in each diagonal block are identical. Marker blocks distinguish addition of the generator a, or additions of a and d, respectively. A permutation commuting with the translations by a generating set is itself a translation. Write the two resulting Q-translations t0,t1 for the two diagonal coarse blocks.

In the complemented cross blocks W, the support on Q must be invariant under t0+t1. Its cardinality is two or four, coprime to |Q|, so it has no nonzero additive period. Thus t0+t1=0. Root fixing gives t0=0, hence both translations vanish. This step precedes the use of exactness of the internal B relations: an automorphism no longer interchanges the different S and theta(S) layers.

Now in every occupied W-block on a row Q-fiber and column Q-fiber, the relation on B is a sum relation of an exact Haar set (possibly with a fixed offset c). After negating column coordinates it is an exact difference relation. Its only sheet-preserving automorphisms are opposite translations on the two B-fibers. The bipartite graph on Q-fiber indices with an edge whenever the sum lies in the support of W is connected: alternating two edges changes an index by a difference of support elements, and these differences generate Q (2a generates cyclic Q, 2a and 2d generate C3^2). Thus the internal B-translations are constant throughout each cross block, with opposite signs in its two cosets.

It follows that there are four constants, one for each coarse row/column coset; cross constants are negatives. In each diagonal block, preservation of the J marker says that the difference of the column and row B-translations is a period of J. Aperiodicity gives equality. The root forces the row identity's constant to vanish, hence all four constants vanish. The rooted sheet-preserving stabilizer is trivial. Since the regular right translations of H are already sheet-preserving automorphisms, the full sheet-preserving group is exactly H.

The Haar double cover is connected. Every F block between two Q-fibers has degree N or N-s>N/2, so that block is connected (any two same-sheet vertices have a common neighbor), and all such blocks are nonempty. This connects each opposite-coset pair, and nonempty R connects the two pairs. The graph X is symmetric and loopless by the displayed connection conditions. Twins would permit a nonidentity rooted sheet-preserving automorphism, contradicting exactness. Thus the graph is reduced and the TF group is precisely (H,sigma); the involution on it is the prescribed one, because the canonical double-cover sheet swap is (x,row)<->(sigma(x),column) in these Haar coordinates.

## 5. The final C4^2 x C3 case

There are exactly 96 automorphisms of C4^2: enumerate the two generator images and retain the bijective maps. For each beta with beta^2=id, enumerate c of order dividing two fixed by beta, and v in ker(beta+id), reducing v modulo D=im(beta-id) to its least lexicographic representative. This reduction is valid because replacing b by tb changes v by (beta-id)t while preserving c. This gives 208 normalized triples (beta,c,v). The simultaneous action of Aut(B) on beta,c and v modulo D partitions them into 38 orbits. Exactly three orbits satisfy the already proved negative criterion.

The remaining 35 representatives have literal masks for R,W in the [checker](../sims/dual-small-odd-agent43.py). For each representative the checker verifies exactly: permitted rotation support, psi-invariance of R, theta-invariance of W, involutivity of sigma, symmetry and zero diagonal of X, connectedness of the double cover, and discreteness of its rooted sheet-preserving equitable partition. All 35 pass. No nonexistence conclusion depends on a failed search. Each witness has 96 graph vertices and 192 cover vertices. The representative enumeration is exhaustive because an automorphism of B and a change of b preserve the isomorphism class of the pair (H,sigma), and all involutions, c and normalized v were enumerated before orbit reduction.

## 6. Status and consequences

The earlier obstruction covers all faithful transitive actions, while Sections 2-5 give regular witnesses for all residual positive cases. Together with the stated prior branches, this completes the pure-negative classification for every noncyclic B and every nontrivial odd Q. The stronger lemma produces sparse exact Haar sets on all abelian 2-groups of order >=64 and simplifies the earlier high-rank work. It uses no numerical assumptions about beta or its fixed-subgroup quotient. In particular no remaining unbounded exponent or rank case is hidden behind the finite certificates.

The original source is Bychawski arXiv:2406.06267v1, Q10.15; all prior branch dependencies are repository candidate theorems, not claimed externally verified. Morris-Spiga's Haar graphical representation theorem (arXiv:2404.12658v1, JCTB 173 (2025), 279-304) concerns unrestricted Haar representations rather than the prescribed involution and looplessness. The new sparse 2-group lemma and dual construction above are proved directly, rather than relying on any small-group size bound from that paper. The unrestricted original question is still open; pure-2 rotation groups and arbitrary nonabelian groups remain. Independent reviews of the full classification and wider novelty comparison are required.
