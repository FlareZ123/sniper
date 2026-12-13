# Capped prime-fiber difference theorem (Agent 25)

2026-12-13. **New author-level general additive-combinatorial lemma; proof below.** This is an analytic replacement for a substantial class of low-valued center-fiber certificates in the BGGH prime-kernel argument. It does not assume the quotient is cyclic or split. Independent review and scoped external priority HOLD. No unrestricted BGGH solution claimed.

## 1. Statement

Let G be a finite abelian group, P a subgroup of prime order p, Q=G/P, q=|Q|, and pi the projection. Let A,B be nonempty subsets of G with pi(A)=pi(B)=Q. Assume A-A and D=B-A are aperiodic. Put c=min_y |D_y|, where D_y=D intersect pi^{-1}(y). Then

    sum_{y in Q} min(c+1, |D_y|) >= |A|+|B|-1.                 (CF)

Equivalently sum_y min(c,|D_y|-1) >= |A|+|B|-q-1. Thus even if some difference fibers are very large, truncating ALL of them at one more than the minimum preserves the aperiodic Kneser lower bound. In particular (CF) applies to A=B, or whenever B-B instead of A-A is aperiodic, by swapping the two sets (negation of D only permutes sizes). Neither containment nor any comparison of their fiber profiles is required.

Inputs: classical Kneser, Cauchy–Davenport, and Vosper's equality theorem in the prime-order subgroup. No numerical assumption on q,p, no splitting or coprimality assumption. The proof uses only cardinalities and actual translates, not compression that might lose aperiodicity.

## 2. Aperiodic-difference expansion lemma

For a nonempty Z with pi(A+Z)=Q and every P-fiber of A+Z strictly smaller than p, we have

    |A+Z| >= |A|+|Z|-1.                                        (E)

Here A-A is aperiodic and pi(A)=Q as above; the full projection of A+Z is automatic for Z nonempty. Indeed let H=stab(A+Z), h=|H|. Since A+Z is nonempty and contains no full P-coset, H intersects P trivially and h<=q. If h=1, use Kneser. Otherwise let g_A=|A+H|-|A|. If g_A<h, any two distinct occupied H-cosets have A-occupancies summing to more than h, since their total missing points are at most g_A. Their differences therefore fill the corresponding H-coset. Also if at least two occupied cosets exist, at least one has occupancy>h/2, so the zero H-coset in A-A is full. If there is only one occupied coset, |A|>=q>=h forces A to fill it. In either case A-A is H-periodic, contrary to its aperiodicity. Thus g_A>=h. Kneser gives |A+Z|>=|A+H|+|Z+H|-h>=|A|+|Z|. This proves (E).

## 3. Minimum fibers and erosion

All D_y are nonempty. If c=p then D=G, contrary to aperiodicity. If c=p-1, (CF) is ordinary Kneser for B-A, so assume c<=p-2. Set d=c+1, Y={y: |D_y|=c}, L=|Y|, a_x=|A_x|, b_x=|B_x|, U=|A|, V=|B|, e=qd-U-V. For every y in Y and every x, B_x-A_(x-y) is contained in D_y, so CD implies

    b_x + a_(x-y) <= d.                                       (1)

Hence e>=0 and for each y the integer slacks d-b_x-a_(x-y) sum to e. The capped sum on the left of (CF) equals qd-L, so it suffices to prove L<=e+1.

Suppose to the contrary L>e+1. In particular e<=q-2. For every y in Y at least q-e positions are tight in (1). Both sides have maximum fiber size <=c, by (1) and full projection. If some fiber of either A or B has size c, then for every y its partner has size one, and D_y is a translate of that fixed fiber or its negative. Thus all minimum fibers are translates of one fixed set. Otherwise both maxima are at most c-1=d-2. Each tight position has both fiber sizes at least two, since a singleton would force its partner to have size c. The tight-pair difference has size c<=p-2, so Vosper shows both fibers and D_y are arithmetic progressions with the same step. In particular c>=3. A progression of size k with 2<=k<=p-2 has its step unique up to sign: relative to any generating step it is an interval of length k, and its boundary under shift t (1<=t<=p-1) has size min(t,p-t,k,p-k); only the two unit shifts have boundary one. Thus translation-shape classes of these minimum fibers correspond precisely to step classes modulo sign.

We give an erosion bound valid for any one translation-shape class Y_i, choosing a fixed representative I_i contained in P, |I_i|=c. For every y in Y_i choose the unique z_y in the affine coset pi^{-1}(y) with D_y=z_y+I_i (uniqueness since a proper nonempty subset of P has trivial stabilizer). Write Z_i={z_y:y in Y_i}. Define E_i in G by its fibers

    (E_i)_x = {g in pi^{-1}(x): B_x-g is contained in I_i}.

For each y in Y_i, A_(x-y)+z_y is contained in (E_i)_x. Thus A+Z_i is contained in E_i and every E_i fiber is nonempty. By CD, |(E_i)_x|<=d-b_x, since B_x-(E_i)_x is contained in I_i. Hence |A+Z_i|<=qd-V=U+e, and each of its fibers has size <=d-1=c<p. Expansion lemma (E) yields |Y_i|<=e+1. This immediately proves (CF) if there is only one shape class, including the case of a size-c fiber.

Now suppose there are k>=2 AP step classes. Let N_B count the nonsingleton fibers of B. For class i let X_i be the set of nonsingleton fibers of B which are APs of its step (modulo sign). These sets are disjoint. If b_x>=2 and x is not in X_i, then equality |(E_i)_x|=d-b_x is impossible: d-b_x>=2, so Vosper applied to B_x-(E_i)_x inside I_i would require that very step. Thus the stronger bound is

    |A+Z_i| <= U+e-(N_B-|X_i|),
    |Y_i| <= e+1-N_B+|X_i|.                                   (2)

Summing and using sum_i |X_i|<=N_B gives L<=e+1+(k-1)(e+1-N_B). If N_B>=e+1 this contradicts L>e+1.

## 4. The remaining small-nonsingleton case

We are left with N_B<=e. Let s_A,s_B count the singleton fibers of A,B; in particular s_B=q-N_B>=q-e. Since both maxima are <=d-2, each singleton endpoint of a pair in (1) contributes at least one unit of slack (two singleton endpoints have slack d-2>=2). For any fixed y in Y,

    e >= s_A+s_B >= q-e, hence 2e>=q.                          (3)

In particular L>e+1 implies 2L-q>0. Let a=max a_x, b=max b_x. If a+b>d, put Delta=a+b-d>=1. Fixing an A-fiber of size a in (1) forces at least L distinct B-fibers to have size <=d-a=b-Delta; fixing a maximum B-fiber similarly forces at least L A-fibers <=d-b=a-Delta. The other fibers have sizes <=b and <=a respectively. Every singleton in B reduces the corresponding baseline bound by at least d-a-1>=1, and every singleton in A by at least d-b-1>=1, wherever it occurs. Consequently

    V <= b q - Delta L - (d-a-1)s_B,
    U <= a q - Delta L - (d-b-1)s_A,
    e >= Delta(2L-q)+(d-b-1)s_A+(d-a-1)s_B
      >= 2L-q+s_A+s_B >= 2L-e > e,

a contradiction. If a+b<d then U+V<=q(d-1), also e>=q, impossible. Therefore a+b=d, and both a,b>=2.

Let H_A={x:a_x=a}, H_B={x:b_x=b}, with sizes h_A,h_B. Put e_A=qa-U and e_B=qb-V. Then e_A+e_B=e, h_A>=q-e_A, h_B>=q-e_B, and h_A+h_B>=2q-e>q. Every y in Y therefore has at least one high-high tight pair; both fibers in it have the AP step of y. Further, any fixed high B-fiber has at least L+h_A-q>0 high A partners through edges labeled by y in Y. Each such pair is tight, so all these partners have the same AP step as the fixed high B-fiber. The analogous assertion holds interchanging A and B. Hence all high fibers are APs.

If there are two distinct minimum-fiber step classes, each occurs among both sets of high fibers (use a high-high pair for a representative y). The disjoint high A classes then each contain at least L+h_A-q members, so h_A>=2(L+h_A-q), i.e. h_A<=2(q-L). On the other hand each singleton B-fiber contributes b-1>=1 to e_B, so e_B>=s_B>=q-e, and e_A<=2e-q. Together with h_A>=q-e_A this gives

    2L-q <= e_A <= 2e-q,

contradicting L>e+1. There can only be one step class, already excluded in section 3. This finishes the proof of (CF), without any comparison of N_A and N_B.

## 5. Direct BGGH application: bypassing center classification

Use the prime-kernel model of [the all-order-16p theorem](prime-sixteen-all-types-agent25.md) and its [cyclic proof](prime-sixteen-fiber-agent25.md), where good odd AP bins share a step and their actual middle elements form a center graph C. The following reduction is independent of q, the prime, and the quotient type.

Suppose C consists of r actual opposite pairs and s actual singleton centers (l=2r+s), with chosen paired half R and singleton set T. Put A=Sigma(R), B=Sigma(R union T). Then B contains A, and D=B-A=Sigma(C); A-A and D are aperiodic because these are supports of subcollections of the putative minimal counterexample. Assume pi(A)=Q. Let delta=p-H-b be the remaining prime capacity of the common AP reference support, as in the robust common-step reduction. If delta<min_y |D_y|, all final fibers fill P (a period). Otherwise the capped fiber gain is at least

    sum_y min(delta, |D_y|-1) >= |A|+|B|-q-1.                 (4)

Thus the exact arithmetic condition |A|+|B|>=F(l)+1, with F(l)=1+floor((l+1)^2/4), pays the entire standard center deficit F(l)-q. More generally (4) pays any actual residual d_res<=|A|+|B|-q-1. This is a general analytic substitute for enumerating low-valued affine center configurations in the paired/partially paired range.

In particular let Qtri(j)=j(j+1)/2. If a valid-half theorem supplies |A|>=Qtri(r)+eps_A and |B|>=Qtri(r+s)+eps_B, then the sufficient margin over F(l)-q is floor(s^2/4)+eps_A+eps_B-2. Two strong triangle bounds (eps_A=eps_B=1) always pay; one strong and one weak (eps=0) suffice at s>=2; two weak triangle bounds suffice at s>=3. For s=0 or 1 weak cases, retain the exact residual rather than asserting the full center threshold. Importantly this reduction does NOT assert the largest half R union T is automatically valid; that remains a separate mathematical hypothesis, precisely as in the existing BGGH valid-half argument.

A simple projection criterion for pi(A)=Q is available in a lex-minimum counterexample when BGGH is known in its proper quotients. The r paired labels are distinct, nonzero, and no two opposite; none is an involution. If H is the stabilizer of their projected subset support in Q, h=|H|<q, at most floor((h-1)/2) paired-half labels lie in H. In Q/H split the nonzero projected labels into h layers of distinct elements. The projected support is aperiodic; all layer supports are aperiodic. Apply the known proper-order BGGH bounds and Kneser; convex balancing gives lower bound Z(r-floor((h-1)/2),h), where Z(n,h)=1+(h-v)(F(u)-1)+v(F(u+1)-1), n=h u+v (truncate n below at 0). If this is >=q/h for every proper possible h including h=1, the projection is full. This criterion does not assume a special generating pattern.

## 6. Verification and limits

The main argument above is analytic; [CappedFiberScalar.lean](../sims/CappedFiberScalar.lean) kernel-checks eight integer implications used in sections 3–4 under Lean 4.36.0-rc2 (standard propext and Quot.sound only, no sorry). The group-theoretic proof is not formalized. Exhaustive small examples and random interval-fiber experiments motivated the lemma, but the proof does not rely on them. Vosper is used only with both factors >=2 and sumset size <=p-2; the other cases are explicitly handled.

This theorem applies to any prime kernel even when G is nonsplit, and also to ordinary A+B by replacing A with -A. It is not claimed that the assumptions can simply be dropped: when neither difference side is aperiodic, the erosion expansion argument requires a new step. No claim of external priority is made pending literature review. A full unrestricted BGGH proof still needs the nonpaired/invalid-half and other outstanding branches.
