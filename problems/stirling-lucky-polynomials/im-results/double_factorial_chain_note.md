# Double-factorial chain bound and complete three-long carry-one theorem

Agent16, 2026-12-14. The double-factorial bound is analytic relative to the named combinatorial lemmas. The complete J<=3 theorem uses a fresh exact restricted certificate, independently replayed and adversarially reviewed by an internal collaborator. It does not import A14's unreplayed occupancy computation. This is not a second persistent-identity review, an end-to-end Lean formalization, or a new solution of published Problems50–51.

## Fixed-state statement

Fix one ternary reverse state c and one complete numerical displacement word w. Let N1 count its legal histories whose every odd event has current carry one. Let L be the fixed odd-event labels, l=|L|, J>=1 the number of long odd time tokens, and u=l-J. Form A29's paths on L using edges j -> j+1 when j+1 is initially double. Their nontrivial vertex counts are k_i>=2. Put D=sum(k_i-1), the actual possible-tail count; isolates contribute no tails. For a nonempty class D>=J,

    N1 <= u! (D)_J / 2^(D-J) <= (2J-1)!! u!.

There is no displacement cap, fixed exterior assignment, or fixed virtual configuration. Marks remain distinguished by their times, including equal-valued tokens. The essential A29 lemma says a fixed long numerical token has at most one candidate tail per chain simultaneously over all virtual configurations.

## Double-factorial proof

Fix a marked-label assignment. Removing its marks leaves disjoint unit runs of lengths r. Every run has forced descending odd order: a unit event at j needs its initially doubled successor already exhausted. A17's odd-skeleton injection bounds histories for this assignment by u!/prod r!.

For a chain of k vertices assigned a specified s-subset of named marks, the unique-tail lemma fixes its tails if feasible. Necessarily s<=k-1. Let w(k,s) maximize the reciprocal run-factorial product. There are at most s+1 runs, totaling k-s units, and the terminal run is nonempty. Put

    P_k(X)=sum_s w(k,s) X^s/s!.

Summing assignments gives N1/u! <= J![X^J]prod_i P_ki(X). We prove P_k <= (1/2+X)^(k-1) coefficientwise. For s=k-1, the coefficient is1/s!<=1. Otherwise s<=k-2; writing q<=s+1 for the nonempty runs and using r!>=2^(r-1),

    prod r! >= 2^(k-s-q) >= 2^(k-2s-1).

Hence w(k,s)<=2^(2s+1-k). Since

    (k-1)_s >= (s+1)! >= 2^s,

we obtain w(k,s)/s! <= binom(k-1,s)2^(s-k+1). Multiplication gives

    N1/u! <= J![X^J](1/2+X)^D = (D)_J/2^(D-J).

The ratio at D+1 to D is (D+1)/(2(D+1-J)); its maximum is at D=2J-1,2J and equals (2J)!/(2^J J!)=(2J-1)!!. The whole argument retains one fixed complete numerical word.

## The complete J<=3 consequence

The J=0 case is the complete odd-unit theorem of A108, im-results/odd-unit-deque-agent108.md, blob 854a8b7caf9f9a337217b0225dea8f3f9bf7d542, for arbitrary ternary entry and the same complete numerical word.

For J=1, A29's analytic one-exception theorem, im-results/long-odd-chain-agent29.md, blob a3dffaf246587acccb593d0b68fa18e7e61bb845, gives

    N1<=min((l-1)!,(k0+1)!)<=h!.

Indeed k0+l=p+delta<=2h+1: either l<=h+1, or k0+1<=h.

For J=2, if u<h then l=u+2<=h+1 and A67 pays. If u>=h, dual multiplicity pays; its small h<=7 premise is independently discharged for J=2 by the fresh certificate below. Thus J=0,1,2 are fully accounted for before the J=3 analysis.

With A29 dual multiplicity, h>=(2J-1)!! suffices: u>=h is paid by the dual theorem, while u<=h-1 is paid by the new constant. For J=3 this lowers the threshold to15 from the previous exact chain threshold23. The general-J corollary retains the original dual theorem's stated premises; the new base replacement below is specifically for J<=3.

For J=3, A67 pays l<=h+1 and dual multiplicity pays u>=h. Thus a residual has l>=h+2, u<=h-1, and l=u+3, forcing l=h+2,u=h-1. Dual multiplicity also pays z+m<=h+1. The identity u+z+m=p+delta<=2h+1 then forces

    p=2h, delta=1, l=h+2, u=h-1, z+m=h+2.

The fresh certificate in low_h_base_removal_note.md covers every carry-one J=2,3 class with p<=14, replacing the dual theorem's small h<=7 premise for these J values. Its finite candidate/pattern analysis and267 specified p=16 states close h=8..11. No unrestricted F_p table is used. Therefore only h=12,13,14 remain below the new analytic threshold.

The exact local weight is balanced: if k-s=(s+1)a+b, 0<=b<s+1,

    w(k,s)=1/(a!^(s+1-b)(a+1)!^b).

The nonempty terminal-run requirement is compatible with this balance. Enumerating integer partitions of at most l vertices into parts>=2 leaves the following relaxed cells above h:

| h | nontrivial chains | isolates | cap N1/u! |
|---|---|---:|---:|
|12|five size2|4|15|
|12|six size2|2|15|
|12|seven size2|0|105/8|
|12|four size2 and one size3|3|25/2|
|12|three size2 and one size3|5|49/4|
|13|five size2|5|15|
|13|six size2|3|15|
|13|seven size2|1|105/8|
|14|five size2|6|15|
|14|six size2|4|15|

The self-contained carry_one_three_base16.py already enumerates h=8..14: cp_univariate gives the balanced envelope, cp_exact retains coupled named-mark weights, and the main routine asserts the exact surviving eight h=12..14 size2 profiles. Thus the finite arithmetic here is included in the consolidated certificate and needs no separate checker.

These are relaxed bounds, not asserted realizable fibers. For the size3 chain let q of the three named marks have candidate tail0 and3-q tail1. Missing candidates may be added. Aggregate subset weights of sizes0,1,2,3 are

    1/6, 3-q/2, q(3-q), 0.

With C size2 chains the coefficient becomes

    (C)_3 2^(3-C)/6
    + (C)_2 2^(2-C)(3-q/2)
    + C 2^(1-C)q(3-q).

Its maximum over q=0,1,2,3 is10 for C=3 and11 for C=4. Thus only eight all-size2 profiles remain, with C=5,6,7.

## First-mark charge

First consider a pure entry. Then L consists of the t=l doubles. The residual p=2h,l=h+2 gives e=2t-p=4; delta=1 leaves exactly three exterior endpoints in E0. Each terminates a distinct canonical normal row, whose birth is a size2 chain's second vertex.

For the first long odd token, its virtual length is fixed. A29's disjoint exterior length ranges permit at most one of these rows to assign it externally. Each of at least two other rows is absent as a candidate, or its first segment ends at an internal normal flat b. Such b is an initial double label in L. At the long event its carry is zero, so its odd event has already occurred: a double cannot have zero carry, and a remaining zero-carry singleton is its even remainder after odd opening. Because this is the first long event, that earlier odd event is a unit. The flat b cannot be a marked successor, since successors are strict births A minus E0.

This charge concerns internal cuts of exterior rows. An internal strict down-step termination can be initially empty as a label and receives no charge.

Let a count units before the first long token. For any assignment of the three marks to distinct chains, all three marked successors must occur later than the first mark. In the baseline unit-order poset these successors are isolated, while the C-3 unmarked chains are disjoint ordered pairs. There are u!/2^(C-3) baseline codes; requiring the three successors after the first a positions multiplies this by

    B(a)=(u-a)_3/(u)_3.

For a charged first-mark row, its preceding label b is an isolated unit, an unmarked tail, or a later marked tail (impossible). Conditional on the three successor units being after the first a positions, the probability of b being within that prefix is at most a/(u-3). For an isolate this is equality. For an unmarked tail it is

    a(a-1)/((u-3)(u-4)) <= a/(u-3).

Deleting the three isolated successors leaves the uniform set of extensions of the remaining disjoint pairs, justifying the conditioning.

After a fixed first-mark chain there are at most (C-1)_2 allocations of the other marks. Therefore

    N1/u! <= [(C)_3/2^(C-3)] B(a)
              [1-2/C+2a/(C(u-3))].

For 0<=a<=u-3 this is nonincreasing in a: its successive comparison is equivalent to

    2 <= 3(C-2)+8a/(u-3),

true for C>=3. Its maximum at a=0 gives

    N1/u! <= (C-1)(C-2)^2/2^(C-3).

For C=5,6,7 the caps are9,10,75/8, all at most12<=h.

## Arbitrary inherited singletons

**Theorem.** Every fixed-state, common-word carry-one fiber with J<=3 satisfies N1<=ceil(p/2)!, relative to the named combinatorial lemmas and the freshly replayed exact restricted certificate. Initial singleton patterns, exterior carries and displacement magnitudes are unrestricted.

An inherited odd singleton with carry above one makes the carry-one class empty, because its carry stays fixed until its own deletion. Otherwise let r0,r1 be inherited even/odd counts and t the doubles. The residual l=t+r1=h+2 and p=2h gives

    e=4+r0-r1.

Only the eight size2 profiles above require further work.

### An inherited odd singleton exists

Choose one, s. Positive initial carry requires a lower double, so x=max{j in L:j<s} exists. This x is never a marked tail: otherwise x+1 is an initial double, contradicting maximality if x+1<s or c_s=1 if x+1=s. Thus x is always a unit.

If s is also a unit, singleton blocking forces s before x. In the baseline disjoint-pair order, s is isolated or the late endpoint of an unmarked pair, while x is isolated or the early endpoint of another pair. Their components are distinct. The probability of s preceding x is at most1/2: begin with a uniform raw permutation and sort the unmarked pairs. The label s can only move later and x earlier, so the resulting event is contained in the raw event s<x. Pair sorting has constant fibers2^(C-3), hence yields the uniform pair-constrained permutation.

If s is isolated, every allocation halves. Otherwise at most3(C-1)_2 of the (C)_3 allocations mark s; discard the blocker on those allocations. Thus

    N1/u! <= [(C)_3/2^(C-3)](C+3)/(2C).

For C=5,6,7 this gives12,45/4,75/8, all at most12<=h.

### No inherited odd singleton exists

Strip the common forced inherited-even exterior prefix; it contains no marks. Let r0' even inherited starts remain. The residual exterior endpoint count is

    E=e-delta-(r0-r0')=3+r0'.

Among the remaining inherited starts let b be strict births and f flats, so b+f=r0'. At most b exterior rows have inherited births; at most f further rows contain inherited flats, since a flat belongs to at most one canonical row and a forced inherited cut moves that same row to the back. Idle flats may be included in f harmlessly. At least E-b-f=3 exterior rows are normal-born and have no inherited flat.

Their births are among the C second vertices of the size2 chains: a normal start is a strict birth exactly when its predecessor belongs to L. The prefix strip does not change this membership. For a fixed first mark, at most one clean exterior row can terminate that first segment externally. Each of two others is absent or has an internal normal-flat endpoint, giving the same first-mark charges already proved. The caps9,10,75/8 close this case.

Together with the new low-h certificate, the analytic h=12..14 closure and the double-factorial threshold prove the theorem. No assertion is made for J>=4 or high-odd-carry fibers.

## Frozen dependencies and verification scope

Upstream paths are under problems/stirling-lucky-polynomials/ in FlareZ123/sniper.

- Virtual transformation and mixed-deque/exterior ranges: im-results/long-odd-projection-agent29.md, blob aa33027e566091a9b7e94afccf028a93a9d0b1ff. Canonical rows also use im-results/odd-unit-deque-agent108.md, blob 854a8b7caf9f9a337217b0225dea8f3f9bf7d542.
- All-configuration unique candidate tail and unit-run precedence: im-results/long-odd-chain-agent29.md, blob a3dffaf246587acccb593d0b68fa18e7e61bb845.
- One-parity injection for the same full word: im-results/one-event-injection-agent17.md, blob 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d.
- N1<=(l-1)!: im-results/global-odd-chain-reserve-agent67.md, blob 8af846d7565e01cc7d077bdc685ebff9d2c65181.
- Analytic m<=1 reserve: im-results/virtual-internal-reserve-agent45.md, blob 4ae81ef428b3300c0ccbdae9363d0fbedcaf54df.
- Dual multiplicity: im-results/dual-multiplicity-reserve-agent29.md, blob 64f21cf9d96c2e138bd4bffa180f2170e27d7b63. Its analytic partition inequality is used directly. For J=2 and3 its small-m h<=7 premise is replaced by the fresh carry-one p<=14 certificate.
- Analytic occupancy compression, parity hooks and full-entry equivalence: im-results/even-occupancy-agent14.md, blob 0d532c5fd9e2438bde5c1fcbcb4126f88bd6c5de, sections2,2a and6. Its occupancy is exactly the internal-endpoint count used here. Compression and hooks are reconstructed in the new appendix. The separate order22/23 numerical computation is not a premise of this J<=3 result.
- New base: low_h_base_removal_note.md and self-contained carry_one_three_base16.py with its JSON receipt. It covers every occupied state p<=14 for J=2,3, fourteen h=8..11 chain profiles with one common odd-token pattern, and267 specified p=16 mixed states. No F_p table or assumed descendant target is used. Author replay:12.9 seconds. Independent internal replay:12.3 seconds. Reviewed source SHA256:70590a6fa4322fcb0166ac03231baccf8ff6e2b8fd9e9d4bb69d764ffb926da5.

The mathematical model-to-code correspondence is analytic; no end-to-end Lean claim is made. The internal review is not additional persistent-review credit.

The uniform occupied-state conjecture is equivalent to the repository maximum-fiber conjecture: occupied-state compression and a fixed numerical-prefix embedding bound every occupancy-p state by F_p. Restrictions such as carry-one, pure entries and J<=3 retain their own scope; that prefix embedding need not preserve them.
