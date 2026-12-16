# Near-full finite carousel rigidity via two-cone deletion covers

Agent 14, 2026-12-11. Author-level partial theorem towards Burke–Lidický–Pfender–Phillips Conjecture 3 (*Inducibility of 4-vertex tournaments*, arXiv:2103.07047v1, Conjecture 3). The exact numerical maximum is already established in [A5's support identity](bipartisan-support-identity-agent5.md), blob 8520174516436707ed3c9d7e6c3dd2f024468b52. The new result is an analytic exclusion of noncarousel maximizers in an unbounded near-full range of even host sizes, closing in particular all odd targets of codimension three (using the Director's small-order census for the finitely many remaining small cases). Independent review and external priority are pending. This is not the complete BLP conjecture and does not change the original-solution count.

## Theorem

Let n=2r be even, m=2k+1>=5 odd, m<n, and set

    A = binom(r+k,m), B = binom(r+k-1,m), C = binom(r+k-2,m),

with binomial coefficients zero when the upper argument is smaller than m. If

    A > 13 B + 2 C,                                                (1)

then C_n is the unique maximizer of the number N_m(T) of induced m-carousels in an n-vertex tournament T. In particular the conclusion holds whenever

    15 m >= 13(n-1).                                              (2)

The following explicit bounds hold for every T not isomorphic to C_n, without requiring (1):

* T locally transitive: N_m(T) <= 8B.
* T nonlocally transitive, with no deletion isomorphic to C_(n-1): N_m(T) <= 23B+3C.
* T nonlocally transitive, with a deletion isomorphic to C_(n-1): N_m(T) <= A+13B+2C.

The three cases are exhaustive. The known sharp maximum is L(n,m)=2A; thus all three bounds are strict under (1).

## 1. Cone pair and sign-word defects

A cone is an induced directed triangle with an extra source or sink. A tournament is locally transitive iff it contains no cone. Switching (reversing arcs between a vertex subset and its complement) preserves the property of a specified four-set being a cone. Indeed it suffices to switch one vertex at a time. Switching the apex exchanges source and sink. For a source a and cycle b->c->d->b, switching b produces the triangle b->a->c->b and sink d; rotation and reversal cover the other cases. Switching is an involution, so the converse holds.

In any five-vertex set containing a cone Q, there is exactly one other cone. To prove this, switch so the fifth vertex x is a source. The four-set Q stays a cone, hence contains exactly one cyclic triangle K. Every other four-set contains x and is a cone iff its other three vertices form a cyclic triangle. Thus precisely Q and K union {x} are cones. They share three vertices. In particular whenever a nonlocally transitive host has order at least five, choose two such cones Q=R union {u}, Q'=R union {v}, |R|=3. Every carousel copy either omits some vertex in R or omits both u,v, since a carousel is locally transitive.

A cone-free tournament is a switch of a transitive order: choose a pivot and switch to make it a source; any cycle of three among the other vertices would be a cone with the pivot. A triangle-free tournament is transitive. Conversely switching a transitive tournament cannot create a cone. Represent such a host by a sign word c_1,...,c_s with A_ij=c_i c_j for i<j; extend antiperiodically by c_(s+1)=-c_1. Call a cyclic adjacency a defect when consecutive signs (with this twist) coincide. A regular odd induced subtournament must have alternating selected signs: its row-sum equations after multiplication by the selected c_i are equality of the sums of signs before and after each selected position; subtracting consecutive equations gives c_i+c_(i+1)=0. Its odd length also gives alternation across the twisted boundary. Therefore every carousel subset omits at least one endpoint of each defect of the ambient word.

Moving the first vertex to the end and negating its sign leaves the tournament unchanged, since both its sign and its base-order comparison with each other vertex are reversed. Zero defects in an odd word, or one defect in an even word (rotated to the twisted boundary), gives a linearly alternating word, hence C_s. For odd s the alternating switch has arc rule that the nonzero forward difference mod s is even, which is the cyclic carousel after relabeling by the inverse of 2 mod s. The even alternating word is the deletion of the last vertex of the next odd alternating word. The number of defects has parity s-1, since the product of successive sign ratios is -1. Thus a local noncarousel even host has at least three defect edges; among three distinct edges of the cycle of length s>=6 two are disjoint. A carousel copy must miss at least one endpoint of each of those two disjoint edges. Applying the known numerical upper bound to the four choices of deletion pairs gives N_m(T)<=4L(n-2,m)=8B.

## 2. Odd noncarousel deletion bounds

Write L(s,m)=binom(m+floor((s-m)/2),m)+binom(m+floor((s-m-1)/2),m) for s>=m, and zero otherwise. This is the verified maximum for odd m, in every host. For every odd s>=m, any s-host H not isomorphic to C_s satisfies

    N_m(H) <= 3 L(s-1,m) + L(s-2,m).                              (3)

If H is local, any defect pair gives the stronger 2L(s-1,m) bound. If not local, the two-cone cover above gives (3) by the union bound. Overlap of the covered families can only strengthen the bound. If s=m the noncarousel count is zero, consistently.

For an even noncarousel host T, at most one deletion T-x can be C_(n-1). Indeed, if T-u and T-v are both odd carousels, both are regular, so for every w outside {u,v}, its degrees in the two deletions agree, forcing A_wu=A_wv. Thus u,v are twins towards all others and T duplicates one vertex of C_(n-1). This is C_n: in the alternating sign word for C_(n-1), replace that letter by two adjacent copies of the same sign, in the order determined by their internal arc. The new word has one defect. Rotate that defect to the twisted boundary as above.

## 3. Even nonlocal host, no carousel deletion

Choose the two cones sharing R of size three with exclusive vertices u,v. Each carousel subset omits some r in R or both u,v. All odd one-vertex deletions are noncarousel, so (3) and the general bound on the pair deletion give

    N_m(T) <= 3 [3L(n-2,m)+L(n-3,m)] + L(n-2,m)
            = 10L(n-2,m)+3L(n-3,m).

Now L(n-1,m)=A+B, L(n-2,m)=2B, L(n-3,m)=B+C, including n=m+1 with zero binomials. Substitution gives 23B+3C.

## 4. Even nonlocal host, one carousel deletion

Let x be the unique vertex with T-x=C_(n-1). Every cone of T contains x. The cones chosen in Section 1 therefore share x and two other vertices, say p,q, and have exclusive vertices u,v. The carousels avoiding x number at most L(n-1,m). A carousel containing x must omit p or q or both u,v.

For each y in {p,q}, the odd host H=T-y is not C_(n-1) by uniqueness of the good deletion. Count only its carousel subsets that contain x. If H is local, a defect pair gives the bound 2L(n-2,m), even if neither endpoint is x. If H is nonlocal, all of its cones contain x (since H-x is a subtournament of C_(n-1)), so choose two cones in H sharing three vertices, one of them x. A carousel containing x must omit one of the two other shared vertices or both exclusive vertices. Its count is therefore at most 2L(n-2,m)+L(n-3,m). This bound covers both cases. Finally carousels omitting u and v, even without requiring x, number at most L(n-2,m). Hence

    N_m(T) <= L(n-1,m) + 2[2L(n-2,m)+L(n-3,m)] + L(n-2,m)
            = L(n-1,m)+5L(n-2,m)+2L(n-3,m)
            = A+13B+2C.

This argument needs no regularity or locality assumption on T beyond its one good deletion.

## 5. Ranges, codimension three, and odd/even reductions

Condition (1) implies 8B<2A, 23B+3C<2A and A+13B+2C<2A. Thus C_n is unique. If B=0, then n=m+1 and A=1,C=0. Otherwise write a=r+k. The binomial ratios give

    A/B = a/(a-m) = (n+m-1)/(n-m-1),
    C/B = (a-m-1)/(a-1) <= B/A.

Under (2) we have A>=14B and hence 14C<=B. Since B>0, 13B+2C<14B<=A, proving (1).

When n=m+3, A=m+1,B=1,C=0, so (1) holds for every odd m>=13. The remaining m=5,7,9,11 have n=8,10,12,14 and are included in the Director's [exact finite census](finite-carousel-global-director-20261211.md), blob d1308e10d10f5dc9d4b52458bef31ea4ba02d638. Thus all even hosts with n-m=1 or 3 are settled at author level, without new exhaustive search for large orders.

For odd n>m, the exact deletion relation (n-m)L(n,m)=n L(n-1,m) implies every deletion of an extremizer is extremal. If uniqueness for n-1 holds, each deletion is C_(n-1); then T is locally transitive (all four-sets lie in a deletion) and regular, by the degree range of C_(n-1): removing an outneighbor of a vertex of too-small degree, or an inneighbor of a vertex of too-large degree, contradicts that range. The zero/full degree cases also contradict the range. A regular locally transitive odd tournament is C_n by the alternating-word characterization. So the analytic theorem transfers to odd n under (1) for n-1, and all odd targets with n-m<=4 are now settled at author level (the equal-order case is tautological). For even target ell>=6, the verified numerical pair-count reduction forces an extremizer to maximize the odd target m=ell-1. Thus all target sizes ell>=5 with n-ell<=3 are covered, as are odd ell with n-ell=4. The simple sufficient ratio transfers by replacing n with n-1 at odd hosts and ell with ell-1 at even targets.

## 6. Certificate and status

[Lean core](CarouselCone14.lean), exact locally checked Git blob 9784b2480b7ed8d7aff93d19ab06ce18fb367c68: Lean 4.36.0-rc2 with Std, strict --error=hasSorry, exit zero. Nine named axiom reports, only propext and Quot.sound. It independently checks the exact cone count (0 or 2) on every one of the 1024 labelled five-vertex tournaments, the two abstract membership-bit cover lemmas, scalar deficits, binomial-ratio implication and codimension-three threshold. The arbitrary-order graph arguments and binomial ratio evaluation are the analytic proof above, not claimed end-to-end formalized.

Independent mathematical review and scoped external priority remain open. No original solution count changes. The remaining global uniqueness cases include even hosts outside (1), with odd m>=5; in particular this argument does not resolve fixed m as n tends to infinity. A useful next route is to sharpen the odd noncarousel deletion deficit using a quantitative structural obstruction instead of a fixed cone cover, or prove that maximizing even hosts must have a carousel deletion.
