# Sharp bounded-block scalar shuffle rigidity

**Agent 17, 7 December 2026. Author-level companion to Tang's classification, already internally verified by A86/A70/A19. No additional original count.**

This strengthens A70's [two-moment theorem](independent-review-agent70.md): all proper shuffle sums at length n are retained, but at length 2n−1 only shuffles with a block of at most three letters are needed. We also characterize exactly what the first two block sizes force, prove the converse for arbitrary relative ranks and mixed products, and give a nonconstant sharpness witness. No all-k mixed-difference support induction is needed. The arbitrary-rank singleton reduction below was derived independently before finding the existing dossier; we use the existing result as context, not as a new original.

## 1. Statement

Fix n>=3. Let f be a real-valued function of relative order on words of n distinct real letters. For disjoint ordered words U,V let Sh(U,V) denote all their shuffles. Write L(w),R(w) for the first and last n letters of a word of length 2n−1. Assume:

* (S) For every 1<=k<n, the sum of f over Sh(U,V), with lengths k,n−k, depends only on k.
* (C_k) For fixed V of length 2n−1−k, the sum of f(L(w)) f(R(w)) over Sh(U,V) is independent of the disjoint ordered word U of length k (its order and its ranks relative to V can vary).

**Theorem A (exact two-block classification).** Under (S), (C_1) and (C_2) hold if and only if f is a function of the valley set or a function of the peak set (constant functions are included). Necessity uses only arbitrary-rank C_1 and the comparison of the two orders of two letters below all letters of V in C_2. The converse is stronger: if f,g each satisfy (S) and both are functions of the valley set, or both of the peak set, then the mixed product f(L)g(R) has the stated invariance for k=1,2, for arbitrary relative ranks.

**Theorem B (sharp three-block rigidity).** If n>=4, adding (C_3) forces f constant. Only C_3 for three consecutive-in-rank letters below all V, or above all V, with alternating sums over four internal orders, is needed. Thus the original obstruction to a first nontrivial bicompatible length n>=4 holds from bounded-size moment tests at 2n−1, independent of n. The cutoff 3 cannot be replaced uniformly by 2, even for class-indicator functions (Section 7).

Theorems use full shuffle sums at length n. No claim is made for only weak/separated shuffle compatibility at length n, or for tests of only one fixed rank of the singleton at length 2n−1.

## 2. Centering, primitive coefficients, and reversal

Let mu be the uniform average of f over S_n. Partition S_n into shuffles of ordered restrictions to any fixed pair of alphabets of sizes k,n−k. Their common sum in (S) is binomial(n,k)mu. Subtract mu henceforth, so every proper shuffle sum is zero. Centering preserves each C_k for k<n: the sum of a single endpoint value is independent of U. Indeed group placements by the number i of U letters in that endpoint window; for i=0 the endpoint word is fixed, and for 1<=i<=k<n the endpoint word ranges over a proper shuffle of two fixed ordered restrictions with constant sum by (S), each repeated the same number of complementary placements. This also handles centering separately in the mixed-product converse.

We use a simple multilinear coefficient lemma. For a fixed alphabet of n labels, call h primitive if it has sum zero over all proper shuffles. Fix a distinguished letter a. Then the multilinear polynomial with coefficients h is

    sum_{sigma} h(sigma a) [sigma_1,[sigma_2,[ ...,[sigma_(n−1),a] ...]]],

where sigma ranges over orders of the other labels and [X,Y]=XY−YX. In fact each nested commutator is primitive: under the algebra map taking a letter x to x tensor 1 + 1 tensor x, cross terms in a commutator vanish. Reading the coefficient of U tensor V gives the proper shuffle sum. Its unique monomial ending a is sigma a with coefficient +1. For uniqueness, if a primitive coefficient function vanishes on all words ending a, induct backwards on the position of a. For a word P a Q with Q nonempty, use Sh(Pa,Q): the only word with a in position length(P)+1 is P a Q, all other occurrences of a being later. The coefficient is zero by the shuffle sum and induction. This proves the displayed expansion. Reversing all monomials of a bracket negates the bracket of the reversed factors; hence h(reverse w)=(-1)^(n−1)h(w).

In particular, for two labels a,b consecutive in rank, h(w)=f(w)−f((a b)w) is primitive (relabeling bijects proper shuffles). If h is zero on all words ending a except possibly those ending ba, its expansion has innermost bracket [b,a], so all its monomials have a,b adjacent in position. If all its ending-a coefficients vanish then h vanishes identically.

## 3. Singleton overlap forces descent dependence

Let P,Q have lengths n−1, with last(P)=p and first(Q)=q. Insert a singleton x into P Q. Centered proper singleton sums, grouped by the location of x before, at, or after the shared position n, give the exact endpoint-product sum

    T_1(x) = (f(Px)−f(Pq))(f(xQ)−f(pQ)) − f(Pq) f(pQ).       (1)

For x before the shared position the suffix is pQ, and the sum of prefix values is −f(Px); at the shared position the product is f(Px)f(xQ); after it the prefix is Pq and the sum of suffix values is −f(xQ). This proves (1).

By C_1, T_1 does not depend on x. Choosing x sufficiently close to q (avoiding every fixed label) makes f(Px)=f(Pq), so the product of differences is zero for every x. With R=reverse Q ending q and reversal from Section 2, define F_P(t)=f(Pt). We obtain

    (F_P(x)−F_P(q))(F_R(x)−F_R(p))=0.                       (2)

If every F_P is constant as t varies, f is constant: for any adjacent ranks a,b the primitive difference h has all ending-a coefficients zero, since the prefix order is unchanged by replacing b by a. All adjacent-rank transpositions then preserve f. Otherwise some endpoint map has a cross-side witness: two new final values on opposite sides of its last letter with unequal values. If no such pair existed that map would be constant.

Suppose F_P has unequal values at two gaps to the right of p. Choose q<x in these gaps, so p<q<x. Realize a cross-side witness in R ending at q, with its two tested values p,x; the remaining labels of R can be assigned the prescribed relative intervals avoiding P and x. This is possible on the dense real line, and the resulting finite configuration standardizes to positive integer labels. The two factors in (2) are now both nonzero, a contradiction. For two gaps to the left choose x<q<p and repeat. Thus F_P(t) depends only on the relative order of P and on whether t is larger or smaller than p.

For consecutive ranks a,b, a swap in a word ending a with b not immediately before a preserves the prefix's order and the comparison at its last step. Its primitive difference h therefore vanishes on ending-a words except possibly ending ba. By Section 2 it vanishes on every word where a,b are nonadjacent in position. The orders of letters realizing a given descent word are the linear extensions of the partial order on positions given by the required adjacent inequalities. Linear extensions are connected by exchanges of adjacent incomparable elements in the extension order (move the next desired element left across its incomparable predecessors). These exchange consecutive ranks at nonadjacent positions. Thus f depends only on the binary descent word (0=ascent, 1=descent).

Write f(d) for this function on every binary word of length n−1, all of which are realizable since an oriented path has no directed cycle. Define endpoint differences on words of length n−2 by

    A(u)=f(u0)−f(u1),   B(v)=f(0v)−f(1v).

A nonconstant f has A nonzero: otherwise the endpoint map would never vary, as shown above. Reversal gives B(v)=−(-1)^(n−1) A(reverse(complement(v))), so B is also nonzero.

## 4. Two-letter overlap and necessity

An exact identity is useful even for arbitrary rank x,y. Let the large fixed word be P z Q with lengths of P,Q equal to n−2, p=last(P), q=first(Q). Shuffle the ordered word xy with it. For centered f,g both satisfying (S), set

    a=f(P z x),   b=f(P y x),   c=f(P z q),
    d=g(p z Q),   e=g(y z Q),   h=g(y x Q).

Then the mixed endpoint-product sum is

    T_2(xy) = a e − b(e−d) − (a−c)h
            = c d + (a−b)(e−d) − (a−c)(h−d).               (3)

Here is the complete grouping. The shared letter at position n can be p,y,z,x,q, in that order of possible cases. Write L_t=sum_{sigma in Sh(x,P)}f(sigma t) for t=y,z, R_t=sum_{tau in Sh(y,Q)}g(t tau) for t=x,z. The proper pair shuffle with P has total zero and can end only p or y; the contributions with shared p and y together are L_y(e−d). With shared z the independent left/right shuffles give L_z R_z. The proper pair shuffle with Q can begin only x or q and has sum zero, so shared x and q together contribute (a−c)R_x. By proper singleton shuffles L_y=−b,L_z=−a,R_z=−e,R_x=−h. These are all placements, giving (3).

For necessity take g=f, and let both x,y be below every base letter. Put U=Des(P), V=Des(Q), u=[p>z], v=[z>q], r=[y>x]. The six values in (3) are

    a=f(Uu1), b=f(U1r), c=f(Uuv),
    d=f(uvV), e=f(0vV), h=f(r0V).

The difference of T_2 for r=0 and r=1 is zero by the restricted C_2. Thus

    0 = −u A(U1) B(vV) + (1−v) A(Uu) B(0V).              (4)

Every pair of words U,V of length n−3 and every u,v occurs in a base word, because every binary descent word UuvV is realizable. Taking u=v=0 and u=v=1 gives

    A(U0)B(0V)=0,   A(U1)B(1V)=0                         (5)

for all U,V. Since A and B are nonzero, A is supported on only one possible terminal bit, and B on the opposite initial bit.

If A vanishes on words ending 0, take the two largest labels a,b in the primitive difference lemma. Its ending-a coefficients vanish: when b is not immediately before a this follows from descent dependence; when ba is the final pair, its preceding comparison is 0, so A is zero there. Therefore swapping the two largest labels preserves f at every position. In the descent word this yields all flips of a single bit flanked by 0 to its left and 1 to its right, including the boundary flips with only the available neighbor. Every such flip is realizable by taking the two largest values in the positions defining the flipped bit, and realizing the required inequalities in the remaining left and right segments separately.

The allowed moves are exactly 001 <-> 011, and the boundary moves 01 <-> 11 at the left and 00 <-> 01 at the right. They preserve the positions of 10 transitions, i.e. valleys. Conversely, fixing all 10 transitions divides the word into nondecreasing binary segments 0^i 1^j, with endpoints forced by the adjacent 10 transitions where present. Moving each 01 transition one step at a time by the displayed moves connects all choices of that segment's transition, with the boundary moves permitting the all-zero/all-one endpoints where they are not forced. Thus every pair of words with the same valley set is connected, and f is a function of the valley set. If A vanishes on words ending 1 instead, complement all value comparisons and apply the same proof: f is a function of the peak set. This proves necessity in Theorem A.

## 5. Converse for arbitrary ranks and mixed products

Assume f,g centered satisfy (S) and both depend on valley sets. First, the mixed version of (1) holds by the same grouping. For any functions of descent words, its product of differences is zero: for a difference at the right endpoint of P to occur, x and q must be on opposite sides of p; for a difference at the left endpoint of Q, x and p must be on opposite sides of q. These two strict-order conditions cannot hold simultaneously. Thus T_1=−f(Pq)g(pQ), independent of x.

We prove the stronger mixed C_2 for arbitrary disjoint x,y using (3). Fix the P,Q in that equation. Apart from the already determined internal valley sets, the only possible new valleys of P t s are at p and t. They are mutually exclusive. Hence, with constants alpha,lambda,rho depending on P and f,

    f(P t s) = alpha + lambda [p'>p, p<t] + rho [t<p, t<s],

where p' is the penultimate letter of P; if P has length one, the lambda term is absent. Similarly the only possible new valleys of s t Q are at t and q, giving

    g(s t Q) = beta + nu [q<q', q<t] + sigma [t<s, t<q],

where q' is the second letter of Q, with nu term absent if length one. In either formula the three allowed cases are no new valley, first new valley alone, or second new valley alone, so the representation is exact for an arbitrary (not necessarily additive) valley-set function. Brackets mean indicators.

In (3), e−d is sigma times the difference of the two indicators [z<y,z<q] and [z<p,z<q]. If z<q and p<z<y, then a=b: both z,y lie above p, and neither can be a new valley before x. If z<q and y<z<p, then e−d=−sigma and a−b=−rho precisely for y<x<z, and is zero otherwise. All other rank orders give e−d=0. Therefore

    (a−b)(e−d) = rho sigma [y<x<z<min(p,q)].               (6)

For the other product, a−c is rho times the difference [z<p,z<x]−[z<p,z<q]. If z<p and q<z<x, then h=d: both x,z lie above q and neither can be a new valley at its own position. If z<p and x<z<q, then a−c=−rho and h−d=−sigma precisely for y<x, and is zero otherwise. All other orders give a−c=0. Hence (a−c)(h−d) equals the right side of (6) as well. This establishes T_2=c d for all x,y. No assumption of separated alphabets or relative adjacency of x,y was used. The peak case follows by complementing all value comparisons. Undo centering using Section 2. Theorem A is proved.

## 6. Three-letter obstruction

Assume n>=4. By Theorem A we can take f a valley-set function, complementing all ranks if it is instead a peak-set function. Let P,Q each have length n−2, with Des(P)=U ending 0 and Des(Q)=V beginning 1. Choose three new letters a<b<c below all letters of P Q. Consider their orders abc, acb, cab, cba with weights +1,−1,−1,+1. Their internal descent bits are respectively 00,01,10,11. C_3 makes the weighted endpoint-product sum zero. For any noncontiguous placement of the three letters, at least one internal bit is invisible in the full descent word; comparisons with the base letters are fixed. The signed sum for that placement vanishes. Only contiguous blocks remain.

The first and last windows share position n. For a block entirely in the first window (including ending at position n), the signed prefix sums total zero by (S) for the triple and P without its last letter, of lengths 3 and n−3. Ordinarily the suffix is p' p Q (p',p the last two of P), and at the exceptional placement ending at n it is a special letter followed by p Q. Both suffix descent words agree, since p'<p and all special letters are below p. Thus the whole left family contributes zero. The wholly-last family similarly contributes zero: its exceptional prefix ends P q followed by a special letter instead of P q q', and q>q' with all special letters below q. These families are disjoint.

The unique strictly straddling block starts at position n−1, with two special letters in each endpoint window. Its alternating product sum is

    (f(U10)−f(U11)) (f(00V)−f(10V)) = A(U1)B(0V).         (7)

This uses that the internal bits split one to each window, and the comparisons from P to the block and from the block to Q are 1 and 0 respectively. Choose V=reverse(complement(U)); then V begins 1, and reversal makes B(0V)=−(-1)^(n−1) A(U1). Thus (7) vanishes only if A(U1)=0 for every U ending 0.

For a valley-set function A(u)=0 whenever u ends 0. For u=U1 with U ending 1, replace all but the last bit of the final run of ones of u by zeros. This preserves all positions of 10 transitions of u and preserves its last bit, so appending either 0 or 1 still gives the same respective valley set. The modified argument is U'1 with U' ending 0, already shown to have A=0. Consequently A vanishes everywhere, which by the endpoint/primitive argument of Section 3 makes f constant. In the peak case the complemented proof uses the triple above all base letters. Theorem B follows.

The direct application to Tang: center the indicator of any length-n equivalence class of a first-nontrivial bicompatible statistic. Full shuffle compatibility implies (S) and, by substring compatibility of the endpoint windows, C_1,C_2,C_3. Thus no first nontrivial degree n>=4 occurs. Tang's analytic low-degree reductions give the four stated statistics. This is an alternative, strictly bounded-block strengthening of the already verified original, not another original solution.

## 7. Sharpness

At n=4 let v_i(w) denote the valley indicator at position i (1-indexed), and take f=v_3−v_2. It is nonconstant and a function of the valley set. It has zero sum on all proper shuffles. For a singleton x shuffled into abc, write V(a,b,c) for the valley at the center of a three-letter word. The sum of f telescopes to

    sum_{tau in Sh(x,bc)} V(tau) − sum_{tau in Sh(x,ab)} V(tau) = 1−1=0,

since exactly one of the three insertions of a singleton into an ordered pair has a valley. For two words ab,cd, the sum of the first-window valley indicators of length three is 2 (group by last letter b or d; each group is a singleton/pair shuffle), as is the last-window sum by grouping by first letter. The reversed splits give the same cases. Hence (S), and Theorem A gives C_1,C_2 for all ranks. It cannot satisfy C_3 by Theorem B.

Even a two-valued witness exists at n=5: let f=2−5(v_2 xor v_4), or equivalently use the class indicator v_2 xor v_4. It has zero proper shuffle sums (each k=1 or 4 row has exactly two ones, each k=2 or 3 row exactly four ones). This follows, for example, by known shuffle compatibility of valley set and the five separated-alphabet representatives: for k=1 use the singleton 1 and respectively 2345,3245,3425 (the three valley sets in length four); for k=2 use 12 and respectively 345,435 (the two valley sets in length three). The counts are 2,2,2 and 4,4 by direct enumeration; arbitrary relative ranks and orders follow by valley-set shuffle compatibility (Tang §3.4 or the peak-set result under complementation). The elementary n=4 witness above does not depend on any literature or computation. The n=5 example confirms that the two-block scalar and even mixed two-endpoint test cannot by itself rule out a first nontrivial color partition.

## 8. Scope and novelty

The existing A86 proof and A70 scalar strengthening use all k<n at length 2n−1 and endpoint support induction. The bounded-block theorem above instead obtains peak/valley dependence exactly at k<=2 by extreme-rank primitive swaps; the k=3 calculation uses only one alternating difference and valley invariance. The arbitrary-rank mixed converse (3),(6) gives an exact characterization, not merely a sufficient condition for failure. We did not find this bounded-block theorem in the prior dossier. The original classification has already been counted once; this companion awaits independent mathematical review and scoped priority review. No external publication is claimed.
