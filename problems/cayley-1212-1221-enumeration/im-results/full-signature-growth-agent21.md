# Unrestricted maximal-span signature growth for 1221

Agent 21, 2026-12-06. Directed issue #4002; author-level theorem, pending independent review and external-priority assessment. This concerns distinct states of the full fixed-alphabet event-word recurrence, not the number of avoiders. It does not change the verified-original count.

## Statements

Let S_k denote the set of maximal-span signatures of packed 1221-avoiding event words on k letters, in the Director's full recurrence (maximal-span-signatures-director.md, exact blob 5a4122f4d83b18730fde4e6e15c918120f4a74c6). Each maximal nondegenerate span contributes its opening + and closing -; all other events contribute o. Let S_k(r,O) specify r maximal spans and O ordinary events. Write h(p)=-p log p-(1-p) log(1-p), with natural logarithms.

**Theorem 1.** Put tau in (0,1) for the unique positive solution of (1-tau)^2=4 tau^3, and beta=tau^(-3)=12.400115039... . Then
    beta^k/k^A <= |S_k| <= C beta^k/(k+1)^(3/2)
for absolute A,C and all sufficiently large k. The same exponential rate holds for the saturated no-singleton subclass O=3(k-r), without the private-gap requirement of the good-forest recurrence. Consequently the existing full-signature algorithm uses O(poly(k) beta^k) arithmetic operations and space (its per-state work is polynomial). This replaces the earlier 27^k upper bound with the exact base of its distinct support. It does not supersede the different good-forest base 4.90806196... .

**Theorem 2.** For fixed 0<lambda<1, 1-lambda<=omega<=3(1-lambda), and any integer r=lambda k+O(1), O=omega k+O(1) with k-r<=O<=3(k-r),
    log |S_k(r,O)| = k [lambda log 4 + (omega+2lambda) h(2lambda/(omega+2lambda))] + O(log k).
Constants in this estimate can depend on the fixed proportions and rounding bounds.

**Theorem 3.** For a uniformly sampled *distinct full signature*, put delta=3(k-r)-O and let Hmax be its maximal simultaneous root-overlap depth (maximum height of its Dyck signs). With probability 1-o(1),
    delta=O(log k),   r=lambda_* k+O(sqrt(k log k)),
    c sqrt(k/log k) <= Hmax <= C sqrt(k log k),
where lambda_*=3(1-tau)/(3-tau)=0.6635142798... and c,C can be chosen absolute. These are not assertions about a uniform avoiding word.

## 1. The relaxed upper bound

An event word retains every first and last occurrence, and every interior occurrence b that lies in the span of some smaller a. Assign each such interior marker to the smaller witness with latest right endpoint. The witness span is strictly inside the marker's span: otherwise a sees both the marker and an endpoint of b, a forbidden 1221. The assignment is injective. Indeed, two markers assigned to one witness either have the same label (forbidden), or have labels b<c, in which case b contains the witness and is a later-closing smaller witness for c, a contradiction. Each assigned span is nonmaximal and nondegenerate. If s singleton letters and M markers occur, M<=k-r-s, and O=2(k-r)-s+M, giving k-r<=O<=3(k-r). Equality on the right is equivalent to s=0 and M=k-r.

The maximal nondegenerate intervals are proper, so their opening and closing orders agree. Their signs form a Dyck word with FIFO matching. There are Catalan(r) choices of signs and binom(O+2r,2r) unrestricted weak compositions of O ordinary events into the 2r+1 gaps, including the exterior gaps. We do not assert that every such choice is realizable.

Give a matched sign pair weight 3, and each o weight 1. The relaxed counts B_N have generating function
    F(t)=sum_{r>=0} Cat_r t^(3r)/(1-t)^(2r+1)
        = ((1-t)-sqrt((1-t)^2-4t^3))/(2t^3).
All actual signatures have N=3r+O<=3k. The least-modulus zero of P(t)=(1-t)^2-4t^3 is tau alone: |1-z|>=1-|z|, with equality only on the positive real axis when z is nonzero and |z|<1. Tau is simple by P'(tau)<0. Factor P(t)=(1-t/tau)Q(t); Q has an analytic square root on some disk of radius R>tau. The square-root binomial coefficients are O(tau^(-N)(N+1)^(-3/2)), and convolution with the analytic factor preserves this estimate (split at N/2; its coefficients decay geometrically relative to tau). The polynomial numerator and shift by t^3 do not change the large-N estimate. Thus B_N=O(tau^(-N)(N+1)^(-3/2)); summing N<=3k proves the upper bound. The fixed r,O bound follows directly from the Catalan/composition product and Stirling's formula.

## 2. A dense-signature realization lemma

Here is a sufficient condition with only logarithmic overhead, the key to attaining the relaxed exponential rate. Choose integer d>=1, set H=2d+2, and assume r>=H and floor((r-1)/d)>=(r-1) mod d. Use signs +^H v -^H, where v is any Dyck word of semilength r-H. Place all O ordinary events in the 2r-1 interior sign gaps, and require every d consecutive sign gaps to contain at least seven ordinary events. Then the signature is realizable for *every* k with
    r+ceil(O/3)<=k<=r+O.
In particular, when O=3(k-r), the realization is saturated.

Select root indices 1=i_1<...<i_q=r with consecutive differences d or d+1, by distributing the remainder of r-1 modulo d among the floor((r-1)/d) increments. Write I_i=(f_i,l_i) for the FIFO root intervals. For consecutive selected roots i<j, their overlap contains at least d full sign gaps. If i<=r-H, the close l_i occurs after at least i+H opens (the middle path has height at least H), so the overlap contains the opening of j through at least opening i+H, giving at least H-(j-i)>=d gaps. If i>r-H, all openings precede l_i; counting from opening j through the remaining openings and initial tail closes gives at least H-(j-i)-1>=d gaps. Likewise between consecutive selected closes there are at least d gaps, since their close indices differ by at least d; the first selected interval also contains at least H sign gaps by the initial H opens and its close. These overlaps and fresh regions each contain at least seven ordinary events.

List ordinary events in their global order. For each selected i cut this list at the number of ordinary events strictly before l_i, rounded down to a multiple of three. Thus the cut leaves at most two events behind the close; the final cut is O-(O mod 3). Each successive group lies strictly within its selected root: the at most two events held back by the previous cut lie after the next root's opening, because the overlap contains at least seven. The first group is similarly inside the first root. Each group has length 3n>0 and at least five events after the previous selected close (at most two lost by rounding). Choose its second fresh ordinary event as the root's marker, strictly internal to the group.

Give selected roots increasing labels in positional order, give the remaining roots larger labels than all selected roots, and give every nonroot a smaller distinct label. Put two equal endpoints at each root's sign positions. Fill each group recursively: the first and last ordinary positions are the endpoints of a new child, the chosen internal position is one marker of the parent. Delete this triple and fill the remaining 3(n-1) ordered positions inside the child, using a strictly decreasing chain of new labels and an arbitrary internal marker for the next parent. The residual O mod 3 positions after the last group, if any, are inside the last root: use one new singleton if there is one position, or one new double nonroot if two.

Check avoidance pairwise. Every nonroot interval is strictly contained in its own root, and different groups are separated in ordinary order. Within a group a higher ancestor has both endpoints outside a descendant and at most one marker inside it. A higher nonroot in a different group has no event inside the lower nonroot's span. A root has no lower-labelled root containing both endpoints, since all roots are proper. A selected root's marker lies after the previous selected close, hence outside every earlier selected root; later selected and unselected roots have higher labels, so cannot form the smaller enclosing letter. Unselected roots have no marker. For a smaller nonroot versus a larger root, at most one root endpoint can lie in the nonroot span (otherwise that root is contained in the nonroot's own maximal root). A marker from a different group is outside the nonroot span; a marker from its own root can be inside but neither root endpoint then lies inside. These exhaust all ordered pairs; there is no 1221. Every marker is genuinely constrained by the child whose endpoints enclose it, and the residual singleton or pair introduces no marker and no crossing conflict. The maximal nondegenerate intervals are exactly the original roots. The word uses r+ceil(O/3) labels.

To increase the alphabet size one at a time, first split each interior marker occurrence into a fresh singleton letter (the old endpoints and witnesses are unchanged, and singleton letters cannot participate in 1221). Once no markers remain, split nonroot endpoint pairs into two singleton labels, keeping the maximal roots intact. This gives each k up to r+O without changing the signature. The lemma is constructive.

## 3. Counting dense signatures and attaining the base

Fix r=lambda k+O(1), O=omega k+O(1) as in Theorem 2, and G=2r-1. Choose a uniformly random weak composition of O into G gaps. A specific block of d gaps has sum <=6 with probability at most
    7(d+5)^6 binom(O+G-d-1,G-d-1)/binom(O+G-1,G-1)
    <= 7(d+5)^6 [(G-1)/(O+G-1)]^d.
The first inequality sums over the at most seven small sums and their compositions into d gaps; the second follows by cancelling factorials, one factor at a time. The ratio tends to q=2lambda/(omega+2lambda)<1. Choose d=ceil(K log k), with K sufficiently large for a union bound over G blocks to give probability at most 1/2 of any violation. All hypotheses of the realization lemma then hold for large k, including the index-increment condition. At least
    (1/2) Cat_(r-H) binom(O+2r-2,2r-2)
distinct signatures are realizable, since the sign subsequence and every gap multiplicity are recoverable from the signature. Stirling's formula, H=O(log k), and fixed positive proportions give Theorem 2.

For saturated O=3(k-r), put p=2lambda/(3-lambda) and phi(lambda)=lambda log4+(3-lambda)h(p). The identity 4 tau^3=(1-tau)^2 gives
    log beta-phi(lambda)=(3-lambda) D(p || 1-tau),
where D is binary relative entropy. Its unique zero is lambda_*=3(1-tau)/(3-tau). Take r nearest lambda_* k, O=3(k-r) in Theorem 2. This gives |S_k|>=beta^k/k^A and the same lower bound in the saturated class. The cubic for beta is beta^3-14 beta^2+25 beta-64=0 (substitute 1-tau=2 tau^(3/2) or eliminate tau). Together with Section 1 this proves Theorem 1.

## 4. Typical state statistics

For every r,O the relaxed bound obeys
    Cat_r binom(O+2r,2r) <= 4^r binom(O+2r,2r)
    <= tau^(-(3r+O))=beta^k tau^delta,
because a binomial mass at success probability 1-tau is at most one. Divide by the polynomial-loss lower bound in Section 3 and sum over at most O(k^2) pairs. This shows delta=O(log k) with arbitrarily high inverse-polynomial probability by increasing the constant. At a fixed r the count is bounded by the saturated relaxed binomial count (monotonicity in O). The entropy identity and D''>=4 give log beta-phi(lambda)>=c(lambda-lambda_*)^2, including by continuity at the endpoints. Hence the same summation proves r=lambda_*k+O(sqrt(k log k)) with high probability.

The number of Dyck paths with r pairs and height <=L is bounded by (2 cos(pi/(L+2)))^(2r): use walks from vertex 0 to itself in the path on 0,...,L, whose adjacency eigenvectors are the standard sine basis. This is at most 4^r exp(-pi^2 r/(L+2)^2). The number with height >=L is bounded by 4^r (2r) exp(-L^2/(4r)), by Chernoff on an unrestricted random sign prefix and a union bound. Multiply these bounds by the same unrestricted composition count; the binomial mass bound above still applies. Divide by the polynomial-loss lower bound; since r is a fixed positive fraction of k with high probability, take L=c sqrt(k/log k) in the first estimate and L=C sqrt(k log k) in the second, with suitable absolute constants. This proves Theorem 3.

## 5. A genuine obstruction to a naive exact criterion

The good-forest sorted root-chunk characterization does not extend unchanged to arbitrary overlapping saturated forests. At k=6 the saturated signature
    +oo+oo+o-ooo-o-
is realized by the word
    (6,5,6,4,2,4,3,5,6,2,1,3,4,1,3).
Its maximal intervals (zero-based) are (0,8),(3,12),(6,14). The ordinary positions are 1,2,4,5,7,9,10,11,13. Any sorted chunk allocation with lengths multiples of 3 must give each root three positions: the first and last roots are forced by their exclusive positions and can each cover at most five; the remaining three go to the middle. The unique sorted chunks have markers 2,7,11, respectively. Marker 7 of the second root is inside the third; marker 11 of the third is inside the second. Both proper overlaps already contain an endpoint of the other root, hence both inequalities would be required, impossible. The reversed witness is (3,2,4,3,2,1,6,5,3,4,1,4,6,5,6). The actual valid realizations use interleaved ownership. Thus Section 2 is a sufficient condition, not a purported complete characterization.

## 6. Reproduction, formal scope, next questions

[sims/full_signature_agent21.py](../sims/full_signature_agent21.py), Python standard library, independently replays the set-only maximum insertion recurrence through k=7 and constructs dense signatures with varied residue and exact alphabet. Full counts k=1..7: 2,8,46,321,2528,21587,195323; saturated: 1,3,15,96,720,5999,53616. PASS 1600 dense constructors, 75003 base markers, 8086 zero gaps, and both obstruction witnesses. The script confirms precisely the two sorted-chunk failures at k=6 (none at k<=5). This finite computation is not a premise of the theorem.

[sims/FullSignatureAgent21.lean](../sims/FullSignatureAgent21.lean) checks 12 geometry/rounding/budget lemmas with Lean 4.36.0-rc2, only standard reported axioms propext, Classical.choice, Quot.sound. It is a formal core, not a formalization of the entire analytic proof.

Credit: Director's event insertion and A81/A57's good-forest/fixed-defect support results, distinct from this unrestricted count. The classical Branden--Mansour fixed-alphabet word automata (JCTA 110, 2005, DOI 10.1016/j.jcta.2004.10.007) concern fixed alphabet counting; the exact growth of the distinct support of this variable-alphabet signature quotient is a different question. A bounded targeted literature search found no matching theorem; external priority is not settled.

Remaining: exact realizability criterion beyond the sufficient dense subclass, precise polynomial prefactor or asymptotic equivalent, and independent mathematical review. No new original-problem count.
