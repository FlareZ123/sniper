# Sharp binary strong reconstruction for many equal blocks

Agent 29, 2026-12-07. Author-level quantitative companion to [the uniform strong theorem](uniform-block-strong-agent29.md) and [the sharp triple-block theorem](uniform-block-sharp-binary-agent29.md). The original Lehtonen P7.4 is already internally verified; this is not a new numbered original or count.

## Theorem

Let b≥4, t≥2, n=bt+m and let the alphabet be binary. A card identifies t disjoint b-element blocks, leaving m singleton variables, and is taken up to arbitrary permutation of its t+m variables. A cs-determined f:A^n→D and an arbitrary g:A^n→D with equal decks must satisfy literal f=g whenever either

* t≥3 and m≥max(b+1,t+1); or
* t=2 and m≥b+2.

In particular, for **every b≥4 and t≥b the exact eventual strong threshold is (b+1)t+1**. The previously established upper bound (b+1)t+b+2 for the binary case is replaced by this substantially smaller bound. For 3≤t<b the only outstanding eventual-threshold arity is m=b (the prior fixed-coordinate obstruction is at m=b−1). For t=2 the remaining arities are m=b,b+1. The proof is all-size, with no finite extrapolation.

## 1. Literal binary model and adjacent overlaps

At these arities a binary cs-function is symmetric: the ordered singleton-letter sequence has length at most one, so is determined by the content. Write F(r) for its value at a word with r ones. All cards of f have the same isomorphism class: their value at an occupied set of quotient variables is F evaluated at the sum of b on the t identified variables and 1 elsewhere.

For each packing P of the blocks choose a representation of g's card by t marked quotient classes, weighted b rather than 1. For a compatible support S the g value is F evaluated at its represented weighted count. Every word is compatible with some P when m≥b−1: the sum of the two integer parts floor(r/b)+floor((n−r)/b) is at least t, since otherwise the sum of the actual counts is at most b(t−1)+2(b−1)=bt+b−2. All represented counts are congruent to the actual count modulo d=b−1, and both are simultaneously 0, n, or interior. Thus if F is constant on each residue class of interior counts, or if all chosen markings are actual-block markings, then g=f.

Adjacent packings exchange one endpoint x of a block for a free vertex y. Their joint diagonal merges the differing block and exchanged singleton into one (b+1)-set. On that diagonal the two represented weight lists have common types (b,1), (1,b), (b,b), (1,1), and the merged pair (h,h'), with h=2+da, h'=2+da'. Reverse the order if needed so 0≤a'≤a≤2. Write q,r,e,s for the four common-type multiplicities. Counting marks and classes gives
```
r=q+a−a',    e=t−a−q,    s=m−2−q+a'.
```
All are nonnegative. Mismatch means a>a' or q>0. Every subset sum (X,Y) of the list gives F(X)=F(Y), since every subset of joint classes is an actual compatible support. No assumption that the competing g is symmetric is used.

Call a list residue-complete when these literal equalities connect any two interior counts congruent modulo d. It suffices to obtain the step equalities F(x)=F(x+d) at every 1≤x≤N−b for the list's equal total N. Complementing subsets reflects all paths, so a step at x also gives the step at N−d−x. Adding a common pair (w,w) extends any residue-complete list of total N to one of total N+w provided N≥w+b: the old interior [1,N−1] and its translate [w+1,N+w−1] overlap in at least d consecutive integers, and hence in every residue. We use this for w=b. Every argument below concerns actual subset sums; a path never assumes an equality just because two counts are congruent.

## 2. Positive unit stock s≥1

First ignore the e common b-pairs; the remaining total is N=bq+r+s+h. Choosing i of the q forward pairs, j of the r reverse pairs, and u common units gives
```
(X,Y)=(bi+j+u, i+bj+u).
```
For i<q and 1≤u≤s, change (i,u) to (i+1,u−1): Y is unchanged and X grows by d. Therefore step starts include every integer in [bi+1,bi+r+s] for 0≤i<q. By symmetry, varying (j,u) instead yields [bj+1,bj+q+s] for 0≤j<r. These are literal paths of length two; including the merged pair in both assignments translates the first windows by h, the second by h'. A common b-pair translates either by b.

Assume first q≥1. Put R=r+s=m−2+a. Our arity assumptions imply R≥b−1.

* If R=b−1, necessarily a=a'=0,m=b+1,h=h'=2. For each i the first window [bi+1,bi+b−1] and its translate by 2 cover [bi+1,bi+b+1]. These windows cover 1 through bq+1=N−b. The core is residue-complete and N≥2b, so add all common b-pairs by the translate argument.
* If R≥b, the first windows cover [1,L] where L=b(q−1)+R; N=L+b+h. Complementary starts cover [h+1,L+h]. If L≥h, these give the entire range 1..N−b, and N≥2b. If L<h, then q=1 because q≥2 gives L≥2b≥h.
* For q=1,L<h,e≥1, include one common b-pair. The low interval and its b-translate cover [1,L+b], because L≥b. At the new total N+b the reflected interval is [h+1,L+b+h]. Since L+b≥2b≥h, the full step range is covered. Add the remaining e−1 common b-pairs.
* If q=1,L<h,e=0, then t=a+1. For t=2, a=1 and m≥b+2 gives L=m−1≥b+1=h, a contradiction. Thus t=3,a=2,h=2b,L=m<2b. For a'=1, the second windows (r=2, q+s=m−1≥b) cover [1,b+m−1], hence [1,2b]. For a'=0, r=3 and q+s=m−2≥b−1. When the width is at least b, the second windows cover [1,2b+q+s]. At width b−1 their h'=2 translates repair every gap, again covering [1,2b]. In either case reflection of [1,2b] gives [m+1,m+2b] at total N=m+3b, and there is no gap. The sole unhandled possibility in this bullet is **H: t=3,a=a'=2,q=1,e=0** (only needed when L<h).

For q=0 a mismatch has r=a−a'∈{1,2}. One reverse pair plus 0..s common units gives the steps [1,s+1], with s≥b−1. If e≥1, include one common b-pair and obtain [1,s+1+b]. At total N'=h+r+s+b the reflected range begins at h+r−b≤b+2, and ends at N'−b. Since the low range ends at least 2b, these cover all starts; N'≥2b, so append the remaining e−1 common b-pairs. If e=0, then t=a=2, and our t=2 arity assumption gives s≥b. For r=1 the merged pair itself gives the additional range [b+1,b+1+s]. For r=2 the merged pair together with one reverse pair gives [b+2,b+2+s] (their weights are 2b+1 and b+2, differing by d). Each range meets or touches [1,s+1] and ends at N−b. This completes the positive-stock analysis except H.

## 3. No common units

If s=0 then q=m−2+a' and q≤t−a, so m≤t+2−a−a'. Since m≥t+1, the complete list of cases is:

* m=t+1,a=a'=0,q=t−1,e=1;
* m=t+1,a=1,a'=0,q=t−1,e=0;
* m=t+2,a=a'=0,q=t,e=0, called **E**.

In the first two cases m≥b+1 implies t≥b. In E, t≥b−1.

In the first case (r=q), compare choosing i forward and j reverse pairs plus the common b-pair with choosing i forward and j+1 reverse pairs without that common pair. The Y counts coincide, and the X counts differ by d with lower X=bi+j+1. Thus i=0..q, j=0..q−1 gives windows [bi+1,bi+q]. Here q≥b−1. Including the common merged (2,2) shifts by 2; the windows and their shifts cover 1..(b+1)q+2=N−b, including the case q=b−1 where the shift repairs each single missing position.

In the second case r=t, h=b+1,h'=2. Compare i forward and j reverse pairs with the merged pair, against i+2 forward and j reverse without it. The Y counts coincide and the X difference is d, with lower X=bi+j+b+1. For i=0..q−2 and j=0..r the windows cover [b+1,N−2b], where N=(b+1)t+1. They are contiguous because r≥b; hence each residue is connected throughout [b+1,N−b−1]. For 2≤j≤b the choice of j reverse pairs yields the edge (j,bj), with bj in that central interval: bj≥2b and bj≤b²≤N−b−1. The edge (1,b) joins the remaining low endpoint 1. Complements join all high endpoints. This proves residue-completeness also in the second case.

No local connectivity claim is needed for E.

## 4. Remove H by a third packing

Suppose F is not constant on interior residue classes, so no residue-complete mismatch can occur anywhere. In H both changed block classes and both exchanged free classes have mark 1. Each packing has at most one other marked class, and there are m−1≥4 common free vertices. Pick z among them unmarked in both packings. If P,Q exchange x for y, form R by exchanging x for z instead. The merged mark count on the P side of P,R is 1, and that on the Q side of Q,R is also 1. Therefore neither comparison can be E or H, and both must have equal common-class weights and equal merged weights. This forces P,Q to agree on all common classes except possibly z, which was chosen unmarked in both; they already agree on the merged weight. Contradiction. Thus H never occurs when F is not residue-constant.

## 5. Global exclusion of E (all b, without any local E classification)

Continue assuming F not residue-constant. If there is no E mismatch, all adjacent comparisons agree on every common class and merged weight. For completeness, the packing graph remains connected when any specified disjoint blocks are fixed and specified vertices are required to stay free, provided at least one additional free buffer remains whenever there are blocks to move. To see this, move the selected union to its desired set by endpoint exchanges. At fixed union, a swap of two endpoints from distinct movable blocks is implemented by three exchanges through a free buffer, returning that buffer to the free set. Such swaps connect all uniform partitions of the selected union.

Using this connectivity with a fixed free vertex or a fixed block, write lambda_x for its global free mark and mu_B for its global block mark. Adjacent merged equality gives mu_B+lambda_y=mu_B'+lambda_x when B'=B−x+y, hence mu_B−sum_{x∈B}lambda_x is one constant integer H0 (the b-subset exchange graph is connected). With c=sum lambda_x, every packing has t=c+tH0 marks. If c≥t+1, a packing avoiding t+1 chosen lambda-one vertices exists because m≥t+1, a contradiction. Thus c=0 or t; c=t would give H0=0 and a block containing two such vertices would have mu_B≥2, impossible since t≥2. Hence c=0,H0=1 and all markings are actual-block markings.

It remains to consider m=t+2, when E is possible. Every adjacent comparison either has exact common weights and equal merged weights, or is E. In E the merged mark counts are zero and the 2t common classes all flip their bits (q=r=t,e=s=0). This implies that the XOR of the mark bits of any two common classes is invariant across an adjacent exchange that fixes them. We can therefore construct global bits directly, without classifying the exceptional local graph:

1. For distinct x,y, the XOR delta(x,y) of their free mark bits is independent of the packing in which both are free, by the connected restricted graph above. Every triple can be simultaneously free (m≥3), so delta satisfies the triangle XOR identity. Fixing an origin gives bits lambda_x with delta(x,y)=lambda_x xor lambda_y.
2. For a b-set B and x outside B, the XOR delta(B,x) of their mark bits is independent of the packing containing B with x free, by the same restricted connectivity. Every B and two vertices outside it can coexist as a block and free vertices. Hence delta(B,x) xor lambda_x is independent of x; call this bit mu_B.
3. On each packing P there is one flip bit eps_P such that its marks on all free vertices are lambda_x xor eps_P and on all blocks are mu_B xor eps_P. This follows by fixing any free vertex and using the preceding XOR identities.
4. For B'=B−x+y, compare packings exchanging x for y. If the merged weights agree, equality modulo two of the two merged mark sums gives mu_B xor lambda_y=mu_B' xor lambda_x (the common flip cancels on each side). In E both merged sums are zero, so the same identity holds. Consequently mu_B=H xor (xor_{x∈B}lambda_x) for one bit H.

For every packing the number K of global one-bits, counting mu_B on blocks and lambda_x on free vertices, must be either t or m=t+2, because the actual marking has t ones and a common flip either does nothing or complements all t+m bits.

Complement all global bits if needed to arrange c=sum lambda_x≤floor(n/2). This operation merely changes eps_P and possibly H, preserving all identities. Here b≥4 and t≥b−1≥3, so c≤(b−1)t: indeed n/2=(b+1)t/2+1≤(b−1)t. Any allocation of the c ones into t blocks of capacities b and m free positions can be realized by an actual packing.

If H=0, put 2 floor(c/2) ones into blocks in even quantities, leaving at most one one free. The available even capacity 2t floor(b/2) is at least (b−1)t≥c; thus such a packing exists. Every mu_B=0 and K≤1<t, a contradiction.

If H=1 and c>0, put all ones into blocks with exactly j odd occupancies, where j=1 for odd c and j=2 for even c. Such an allocation exists: the minimum is j≤c, the maximum of the required parity is (b−1)t+j for odd b and bt−j for even b, both at least c; every intermediate integer of that parity is attainable by increments of two in the blocks. Here t≥3. All other occupancies are even, and no free bit is one. Hence K=t−j<t, again impossible. Thus H=1,c=0. Now every global block bit is one and every global free bit zero, so K=t forces eps_P=0 (since t≠m). All markings are actual-block markings. This contradicts the existence of E, or directly gives g=f.

Together with the visibility/residue observation of §1, this completes the upper proof.

## 6. Sharpness and scope

At n=(b+1)t, take symmetric Boolean F(r)=[r≡1 mod b+1] and G(r)=[r≡−1 mod b+1]. In every card exchanging the t block variables with the t singleton variables takes a count ba+c to a+bc; their sum is divisible by b+1. Hence the two card classes, and thus decks, coincide. F and G differ at r=1, and symmetry excludes permutation equivalence. This gives the sharp lower bound for t≥b (indeed for all t). For t<b the already proved [fixed-coordinate switch](uniform-block-sharp-binary-agent29.md) at m=b−1 remains the relevant lower bound.

The global E-exclusion argument also applies when b=3,t≥2,m=t+2: c≤2t+1, even capacity 2t suffices after leaving the possible singleton, and the H=1 capacity with j odd blocks is 2t+j≥c. It is an alternative to the earlier cut-colouring argument. No alteration to the already established triple-block theorem is required.

## Formal evidence and remaining obligations

[UniformBinary29.lean](../sims/UniformBinary29.lean), exact Git blob 48dc8105ceadac08e6e4c07238c810ffce94b011, checked locally on Lean 4.36.0-rc2 with Std. Ten printed theorem axiom reports use only propext, Quot.sound and (in the arithmetic zero-unit split) Classical.choice; no sorryAx. The formal file proves the actual two-assignment steps (row, column, common-b and unequal-merged), literal window choices, all-size window coverage, shift-two repair, reflected interval joining, arbitrary chains and exact zero-unit cases. The full deck reduction, packing connectivity, case composition, and global XOR allocation are analytic as given above, not claimed end-to-end kernel checked. Independent nonauthor review and scoped novelty assessment requested. No new original-problem count. The remaining small-t boundary m=b (and t=2,m=b+1) is a distinct unresolved sharpness question; do not treat the weak visibility threshold as a strong theorem.
