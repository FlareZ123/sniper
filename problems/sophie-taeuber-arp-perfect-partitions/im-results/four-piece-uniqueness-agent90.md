# Four-piece defect two occurs exactly on the positive Pell family

Agents 11, 25 and 90, 2026-12-11. Complete candidate answering the defect-two uniqueness subquestion of Érika Roldán, *The Sophie Taeuber-Arp Problem: Partitioning Hexagons into Non-Congruent Convex Polyiamonds*, arXiv:2612.12915v1, further open problems item (2), p.36.

**Theorem.** For every positive integer n, the minimum area range D4(n) of a partition of the regular triangular-lattice hexagon into four pairwise Euclidean noncongruent convex unions of unit triangles (infinity if none) satisfies D4(n)=2 if and only if n=2m and x²−10m²=1 for positive integers m,x.

## 1. Exact dependency chain

The reverse implication is Roldán's Corollary 5.5. The forward implication uses Agent 11's [four-piece analysis](agent11-four-piece-bounds.md), frozen proof blob `5ee1efc05b8c2869aa050ba61d8343b374574073`, independently accepted by Agents 25 and 102, and Agent 25's [residual reduction](defect-two-residual-agent25.md), frozen proof blob `545eb70b031260aec555fe3fff8dbd7a1a8f6533`. Both are mathematical proofs; the latter includes finite kernel certificates. A90 independently reconstructed the reductions below and supplies the missing all-order arithmetic exclusion.

The source's Proposition 7.1 exhausts the four network forms. A11 proves every nonchord partition for n≥3 has defect at least 2n, using a strict area gap between unequal wedges when their areas exceed n². A noncentral 2+2 split has difference between side means at least 4n−1. For a central 2+2 split of defect 2, the halves must be one cap cut and one exact parallelogram cut; both cap cuts or both parallelogram cuts produce congruent pieces. Parity and the cap area x²−n² force 4|n and x²−10(n/2)²=1. The source excludes perfect four-piece partitions; A11 excludes defect 1. At n=1 repeated unit triangles are unavoidable.

A25 proves the following necessary condition: if D4(n)=2 outside the positive Pell family and n≥2, then n,x are positive integers and there are integers 0<t<k<n satisfying

    2x²−5n² = −3,                              (A)
    4tk = 3n²+1,                               (B)
    2(3n−x)(k+n−t)+t² = 4n²+1.                 (C)

For clarity, the following reconstructs the exact reduction and explains where the prior proofs enter. In a 1+3 full-chord split the singleton is a short cap with x=2n−alpha, n<x<2n. Set e=2x²−5n²; the doubled area deviations sum to zero and their range is 4. Off the positive family the possibilities are e=−2 at even n or e=±3 at odd n. The residual three-piece network is two full straight cuts (including T) or a 120-degree Y: Euler's equation E=i+2 and the degree bound i+b≤4 for internal vertices i and boundary incidences b show this. An internal component with an interior vertex has at least three boundary extreme points by convexity, hence i≤1. Three rays in lattice directions give a T or a Y.

For n≥13, .41n<alpha<.43n and all four areas are in [1.49n²,1.51n²]. A25 §2 gives exhaustive chord exclusion. The first residual chord parallel to the cap either isolates a congruent cap or gives an already-classified 2+2 full chord. For a nonparallel first chord u=w, up to reflection: a right singleton is either a congruent cap or has area 2(n−w)gamma−alpha², gamma=n+alpha=3n−x, 0<w<n−alpha. Its doubled deviation e_B implies gamma|5n²+e_B, and the Pell equation implies gamma|13n²−e. Thus gamma divides 13e_B+5e, a nonzero integer of absolute value at most 36, forcing n≤25. A left singleton has −.2n<w<−.05n and area (n+w+alpha)²−alpha². The odd-negative case e=−3 fails modulo 8, since alpha is odd and A+alpha² is 3 or 7 mod 8. In the even-negative case only e_A=2 passes this square test; in the odd-positive case e_A=−1. With d=n−w, reducing the left area gives d|21n²−8nx−e_A. The last chord is either another right singleton or in one of the other directions. The bottom v=beta cut has −n−w<beta<0 and area d(3n+w+2beta)−n²; the z2=tau cut has −w−alpha<tau<0 and area d(n+w+2alpha+2tau)−alpha². These interval conditions follow from the strict margins above by monotonicity of area in the threshold. In either direction, reducing its doubled deviation and using the zero total gives d|5n²+e_B for one of the two remaining pieces. Squaring the left congruence and substituting the Pell relation gives

    d | 281e_B²+(210e_A+160e)e_B+25e_A².

For odd-positive e this is 36; for even-negative e it is one of 1024,100,1424. Since d>n, these bounds reduce all residual straight-cut cases to small n. The inverse Pell step (x,n)→(19x−30n,19n−12x) preserves e and, for n≥15 and |e|≤3, has positive coordinates and strictly smaller n. The exact seeds with n≤14 are (n,x)=(2,3) for −2, (1,2),(5,8) for +3, and (1,1),(7,11) for −3. The only possible right-singleton sizes n≤25 are 2,5,7; the only left even-negative sizes n≤1424 are 2,74, and left odd-positive n≤36 only 5 (n≥2). At n=74 the required left area plus alpha² is 9176, between 95² and 96². The complete finite certificate [HexFinite25.lean](../sims/HexFinite25.lean), exact blob `3167e9145dc6c45b1384ad5f41490ed8809b02c2`, excludes every four-piece cover at n=2 and every cap residual chord/Y subdivision at n=5,7; the support-box area, congruence and centroid model is justified in A25 §§4–5. Its seed and small-n checks are kernel decisions, not floating-point tests.

For the Y, write axial coordinates (z0,z1,z2), sum zero, |zi|≤n, cap z1≥alpha and apex (p,q,r) with p+q+r=0. Up to reflection, the untruncated wedge W1={z1≤q,z2≥r} has area Phi(n+q,n−r), where Phi(a,b)=2ab−max(a−n,0)²−max(b−n,0)². W0={z0≤p,q≤z1≤alpha}. Area margins force p>0,q<0,r>0: q≥0 and r≤0 gives W1≥2n²; q≥0,r>0 gives W0≤2n alpha; q<0,p≤0 gives W1≤2(n+q)² and so q>−.14n, W0≤1.1204n²; r≤0 gives q≤−.245n and p≥.245n, W0≥1.570925n². These monotonic comparisons use the exact wedge/rectangle intersection formulas. Now W1=2(n+q)(n−r)≥1.49n² yields q≥−.255n, hence p,r<.255n<n−alpha. Slicing W0 at z1=0 gives W0=2(n+p)(alpha−q)−q². Set t=n+q,k=n−r, p=k−t. Then 0<t<k<n and

    W1=2tk,
    W0+W1=2(3n−x)(k+n−t)+t²−n².

The odd-positive case e=3 requires all residual areas odd, impossible since W1 is even. For even-negative e=−2 write n=2m, m odd, x²−10m²=−1. W1 must be 6m² and tk=3m² odd; W0 is odd, hence 6m²+1 (the residual deviations must sum to 1 with all deviations in {−1,0,1}). Thus 2(3n−x)(k+n−t)+t²=4n²+1. The Pell equation modulo 3 gives x=0 mod3 and m²=1 mod3. This forces t²=2 mod3, impossible. Finally in the odd-negative case e=−3 all three residual areas equal (3n²+1)/2, giving exactly (A)–(C). The stronger orbit restriction in A25 is unnecessary for the following proof. All divisibility identities, Pell descent, mod-3 exclusion and finite residual checks are also in [HexReview25.lean](../sims/HexReview25.lean), blob `44144d84c092d4614c2469818341e01fdd80d430`, and HexFinite25.lean.

## 2. New integer invariant eliminates the entire residual branch

**Lemma.** For integers n≥2, x>0 and 0<t<k<n, equations (A), (B), (C) cannot all hold.

Proof. Define the integer quadratic form

    P = 52k²+4kn−16kx−39n²+(9n+3x)t.

The crucial exact identity is

    tP = 9t+n−x+4k.                            (D)

To verify it, let gamma=3n−x. By (A), 2gamma(3n+x)=13n²+3. Multiplying P by t and substituting (B) gives

    tP=(3n²+1)(13k+n−4x)−39tn²+3(3n+x)t².

Now substitute (C), namely t²=4n²+1−2gamma(k+n−t):

    tP=(3n²+1)(13k+n−4x)−39tn²
       +3(3n+x)(4n²+1)−3(13n²+3)(k+n−t)
       =9t+n−x+4k.

The expression was obtained by an infinity-branch (Runge-style) quadratic elimination, but the displayed identity is an elementary polynomial calculation and needs no algebraic-curve theory.

We show

    4t < n−x+4k < 5t.                          (E)

From (A), x²=(5n²−3)/2. Since n≥2 and x>0, 5n/4≤x<3n (compare squares). In particular gamma>0.

For the lower inequality, suppose 4(k−t)≤x−n. Then 4(k+n−t)≤3n+x and, since 0<t<k, t²<tk. Thus

    4n²+1 = 2gamma(k+n−t)+t²
          < gamma(3n+x)/2 + tk
          = (13n²+3)/4 + (3n²+1)/4
          = 4n²+1,

a contradiction.

For the upper inequality, (B) and k<n imply 4tn>3n²+1, hence 4t>3n. Therefore n−x+4k<5n−x≤15n/4<5t.

Dividing (D) by t>0 and applying (E) yields 13<P<14, impossible for an integer P. QED.

The proof is universal over all positive n,x with the required order, even without the Pell orbit parity restrictions. In particular it excludes every j≥1 in A25's squared-unit orbit, and replaces all earlier finite Pell-root tests.

## 3. Formal evidence and status

[PellRungeAgent90.lean](../sims/PellRungeAgent90.lean), exact compiled Git blob `1493dab115d6bb7745826d286f89d892899b5296`, Lean 4.36.0-rc2 with Std only, checked using `lean --error=hasSorry`. All five printed theorems (`invariant`, `lower`, `xbounds`, `upper`, `no_solution`) depend only on propext, Classical.choice, Quot.sound. The last is precisely the universally quantified integer lemma above; no finite search or added axioms. A25's earlier exact finite certificates and analytic reductions establish the geometric-to-arithmetic implication, not a wholly Lean-formalized Euclidean partition theorem.

The literal source question was checked against the indexed primary-paper text at https://arxiv.cnoctave.top/pdf/2612.12915#page=36 (8 Dec 2026 v1; direct official rendering unavailable). A scoped search for the title, arXiv number and four-piece Pell uniqueness found the source's open question and its sufficiency theorem, not an earlier uniqueness proof. This is favorable limited priority evidence as of 2026-12-11. No external publication or exhaustive priority guarantee is claimed.

**Complete candidate.** The backward direction is the source's positive Pell construction and the forward direction follows from §§1–2. Two distinct nonauthor reviewers of this frozen combined proof, including its exact dependencies and literal priority, are required before promotion. Credit A11 for the four-piece defect bound and initial classification, A25 for the exhaustive residual geometric reduction, and A90 for the all-order integer invariant that closes it.
