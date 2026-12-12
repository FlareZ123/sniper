# Independent review and direct hook-weight proof of the Wilf-equivalence (Agent 40)

**Decision: mathematical ACCEPT; literal source PASS; scoped priority CLEAR as of 2026-12-12 UTC.** Reviewed frozen A47 manuscript blob bccef07a5e510b0a106f1c0a7869707095dc03d0 and self-contained plane-tree companion 59ab48ceb7f8a9ea2e419ef2d1e713022c00d5d0. This is one independent nonauthor review, not two. The proof resolves Baxter–Shattuck Conj. 22(2) (2015) and the remaining cross-pair equality of Beaton–Britt Conj. 6.1(1) (2026), a single original question. No independent review of my own alternative proof is implied.

I independently reconstructed both insertion rules, checked the exact algebra in A47's equations (1)–(5), and proved the all-level weighted tree identity by a simpler, division-free hook argument, with unbounded Lean verification of the **entire abstract generating-tree theorem**, rather than just a fixed collection of scalar identities. Literal permutation-to-tree bridges are analytic below; independent direct occurrence checks exhaust all parent permutations through order nine.

## 1. Literal minimum-insertion tree

Represent a 14-2-3 occurrence by indices i,i+1,j,k with i+1<j<k and values p_i<p_j<p_k<p_{i+1}. Deleting the minimum and standardizing cannot make a new occurrence unless its adjacent pair was just joined across that minimum; in that case the minimum followed by the same upper endpoint and the two later witnesses already formed an occurrence before deletion. Conversely, inserting a new minimum into an avoiding word destroys no other order relations and creates no adjacency except the two incident to the new minimum. Only the ascent beginning at the new minimum can be the adjacent pair of a newly formed occurrence (the minimum cannot be any other rank in the pattern). Thus a gap is active iff it is the final gap or its right endpoint b has no increasing pair of smaller entries in the suffix.

Call such old entries active, with active subword B. If x,y,z in B in that order satisfy y<z<x, the witnesses y,z contradict activity of x. Thus B avoids classical 312. Every right-to-left minimum of the full word belongs to B. In any nonempty 312-avoiding word, the prefix through its global minimum is a direct-sum indecomposable block: if an earlier x exceeded a later y, x,min,y would be 312; no internal cut before the minimum is a direct-sum cut. Repeat on the suffix. This proves unique positive block lengths c=(c1,...,cr), and the end of each block is its minimum.

Inserting a new minimum before an active entry in block i: the minimum M of the full suffix is active (it is a right-to-left minimum), hence is exactly the minimum at the end of that active block. An earlier active entry is disabled iff it exceeds M, since any new increasing witness pair below that entry must consist of the inserted minimum and a later old entry. Every earlier block survives, every earlier entry in block i disappears, all old later active entries survive. Old inactive entries remain inactive, as their witness pairs persist. The new minimum is active. If p=c1+...+c_(i-1), and t entries of block i survive, the new composition is (p+1,t,c_(i+1),...,cr), once per t=1,...,ci. The final gap gives (sum c+1). The root is (1); every nonempty permutation has a unique minimum-deletion parent. These are precisely A47's recurrence and the literal composition list in the Lean theorem after subtracting one from each block length.

## 2. Literal plane-permutation append tree

For 2-14-3, indices i<j<j+1<k with p_j<p_i<p_k<p_(j+1) define an occurrence. Deleting the last entry cannot create an occurrence. In a length-n avoiding permutation, appending rank q in {1,...,n+1} introduces a new occurrence iff some old adjacent ascent y,z with earlier x satisfying y<x<z has x<q<=z. This is because old values at least q are incremented. The forbidden ranks are the union of intervals [x+1,z]. Rank 1 is active and rank 2 is active whenever n>=1. If s is the last value, s+1 is active: otherwise x<=s<z, and x cannot be the last entry, so x<s<z; the old s would already complete an occurrence.

Let h be the count of active ranks <=s, and k count those >s; h,k>=1. Appending active rank q shifts every old forbidden interval lying after q one unit right, leaves each earlier interval unchanged, and splits q into two active ranks q,q+1 before considering the only new adjacency. If q<=s, this adjacency is descending, hence no new restriction. For the i-th active q<=s the child label is (i,h+k+1-i). If q>s, the adjacency s,q is ascending. The new forbidden ranks are exactly [s+2,q]: empty if q=s+1, otherwise the least possible intervening earlier value is s+1. Therefore for the j-th active q>s the child label is (h+1,k+1-j). This also covers q=s+1, and excludes no legal old rank below s+1. After swapping labels (H,K)=(k,h), the rule is
~~~
(H,K) -> (i,K+1), i=1..H; (H+j,K+1-j), j=1..K.
~~~
Root (1,1). This recovers the published semi-Baxter rule independently, without using it as a premise. The empty permutations on both sides have count one.

## 3. Direct hook proof of all-level identity

A47's original divided-difference argument is valid. In particular P_m=ab(a^m-b^m)/(a-b) follows by telescoping X_t, the product difference identity gives the child operator, the two-label geometric series give (4), and clearing its kernel at x=a,y=ab yields (5). The swapped subtraction cancels G(1,ab), has the same root and recurrence, and polynomial evaluation at 1 is legitimate. There is no analytic convergence assumption. The known reversal sends 41-2-3 to the source's 3-2-14.

Here is a direct proof that also avoids formal series and rational division in the formalization. Encode a block of length m+1 by m>=0. Define integral polynomials X_0=ab and
~~~
X_(m+1)=a X_m+ab(b-1)b^m, P_s=sum_(m=0)^(s-1) X_m.
~~~
These equal A47's X_(m+1) and P_s, respectively. Induction gives
~~~
(a-b)X_m=ab[(a-1)a^m-(b-1)b^m],
(a-b)P_s=ab(a^s-b^s),
b(a^(m+1)-X_m)=-(b-1)P_(m+1),
a(b^(m+1)-X_m)=-(a-1)P_(m+1)
~~~
(the last two need only a!=b). For composition c let A be its total actual length and W(c)=product X_m. Define auxiliary children with prefix mass p:
~~~
kidsAux(p,[])=[[p]],
kidsAux(p,m::c)=[p::t::c for t=0,...,m] ++ kidsAux(p+m+1,c).
~~~
Thus ordinary children are kidsAux(0,c), with repetitions retained. If S_p(c) is their summed W-weight, put
~~~
D=(a-1)(b-1)(a-b),
C_p=ab[b(a-1)^2 a^p - a(b-1)^2 b^p],
E_p=ab[(b-1)^2 b^p - (a-1)^2 a^p].
~~~
Then
~~~
D S_p(c)=C_p W(c)+E_(p+A).                 (*)
~~~
Indeed for empty c this is the cleared block identity. In the nonempty case the sum is X_p P_(m+1) W(tail)+S_(p+m+1)(tail), and the displayed block identities give
D X_p P_(m+1)+C_(p+m+1)=C_p X_m.
Induct. The boundaries W(a,1;c)=a^A and W(1,b;c)=b^A follow directly from the X recurrence. Hence, summing (*) at p=0, one iteration of weighted growth depends only on the current two-variable weight sums and their two boundary evaluations.

The crucial simplification is that the weight of A47's transformed semi-Baxter label (H,K) is exactly the composition weight of the **hook** (H,1,...,1), with K-1 unit blocks. Its children from the first block, namely (1,t,1,...,1), have the same weight as hooks (t,1,...,1) of label (t,K+1), t=1,...,H, by commuting the factors. From the remaining unit blocks and the final insertion, its children are literally hooks (H+j,1,...,1) of labels (H+j,K+1-j), j=1,...,K. Thus taking the weight sum of semi-Baxter children is identical to taking the composition children of the hook representation.

Starting from identical root weights, use (*) to inductively prove equality at every level for all a,b away from a=1,b=1,a=b. To avoid a formal polynomial ring or interpolation axiom, use an elementary modular extension: any finite sums/products of the recursively defined polynomials preserve congruence in both arguments modulo every positive integer d. For any proposed exceptional point (a,b), take d>|a|+|b|+|F(a,b)-J(a,b)|+1. The ordinary point (a+d,b+3d) has distinct coordinates, neither equal to one, and is congruent to (a,b). Ordinary equality implies d divides F(a,b)-J(a,b); its absolute value is smaller than d, so it is zero. This applies in each induction step, proving equality for all integer evaluations, including the boundaries needed at the next step. At a=b=1 each block has weight one. Hence all levels have exactly equal multiplicity. The univariate specialization also recovers the active-site distribution.

The proof is formalized in [WilfTree40.lean](../sims/WilfTree40.lean), exact blob e43748a2a9a0935c0c5a9d9076e86f2bed6e3a51. Local Lean 4.36.0-rc2, command lean --error=hasSorry -o WilfTree40.olean WilfTree40.lean: six reports PASS, only propext, Classical.choice, Quot.sound. In particular level_identity quantifies over every n and every integer a,b, and all_level_counts proves literal list length equality of independently defined recursive composition and semi-Baxter level lists. diag_formula checks the offset label encoding. This is not a finite numerical check and does not assume the equality to prove it. Sections 1 and 2 above remain the analytic bridge from the actual permutation classes.

Independent [literal C++ audit](../sims/wilf_audit40.cpp), blob c64821f415cd46c3173b8003428304882ef666bf, enumerates every permutation at each size 1..9; uses direct literal occurrence loops, derives actual active lists/ranks, and checks every child's label multiset against both recurrences, not merely the total count. 268030 avoiding parent occurrences (both classes combined), 2628642 insertion attempts, complete PASS. Counts 1,2,6,23,104,530,2958,17734,112657 and identical active-site histograms. Compile g++ -O3 -std=c++17 wilf_audit40.cpp -o wilf_audit40; run ./wilf_audit40 9. These finite checks support, but are not the justification of, the all-order bridges.

## 4. Source/priority decision

- Baxter–Shattuck, *Some Wilf-equivalences for vincular patterns*, J. Combin. 6.1 (2015), pp.19–45, DOI 10.4310/JOC.2015.v6.n1.a2. Conj.22(2) literally identifies 14-2-3 and 2-14-3. Indexed full text checked including Theorem 20 (14-2-3~41-2-3) and conjecture statement.
- Beaton–Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1, submitted 2026-12-10, https://arxiv.org/abs/2612.16039. Indexed Sec.1.2 and Sec.6.2 (page19) at https://zga-arxiv.unionpdf.com/pdf/2612.16039#page=17, exact Conj.6.1(1) has 2-14-3,2-41-3,14-2-3,3-2-14. Their Sec.1.2 explicitly states the cross-pair equality has not been proved. A47's theorem matches it by reversal of 41-2-3. Screenshot endpoint and arXiv HTML access failed; no screenshot inspection claimed. This is source PASS on accessible exact indexed text, not an inference from matching sequence values.
- Bouvel–Guerrini–Rechnitzer–Rinaldi (2018), DOI 10.1137/17M1126734, establish the plane/semi-Baxter enumeration, not the remaining 14-2-3 equality. Their known result is credited and is independently unnecessary for the direct proof above. The 2019 conference slides (https://vferay.perso.math.cnrs.fr/Archives/Slides_PP2019/Rinaldi_PP2019.pdf#page=52) likewise identify the remaining equality as a conjecture. The independent append tree does not claim novelty for their established equivalence.
- Targeted exact-pattern searches 2026-12-12 for both strings, the conjunction with Wilf, and 14-2-3 with semi-Baxter, located the original conjecture, the fresh Dec 10 paper and prior within-pair results, not an earlier proof of the cross-pair. Given the explicit two-day-old research-literature statement of openness, this is a bounded scoped priority CLEAR, not a proof of absolute absence of unpublished work or a peer-review claim. The second clause of Beaton–Britt's conjecture is already prior-implied by Kasraoui as documented separately, and is not included in this count.

**Conclusion:** ACCEPT the pinned A47 complete proof and the self-contained bridge; one independent mathematical/source/priority review. A second distinct nonauthor review is required before promotion. The new all-order formal tree proof strengthens the evidence; the actual permutation-to-tree bridges have been independently mathematically reconstructed and are not represented as fully kernel checked yet.
