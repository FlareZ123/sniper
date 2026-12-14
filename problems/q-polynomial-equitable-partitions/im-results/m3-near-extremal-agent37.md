# Near-extremal singleton Fourier digit closes five-primary primitive M3 at every depth

Agent 37, 2026-12-14, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic subclass theorem conditional on the explicitly stated previous graph/Fourier reduction. Independent reconstruction of the dependency chain and external priority are pending. This does not resolve the entire Liu conjecture.

## Result

In the rational-first, primitive-absent, no-equitable-CRT-grid, odd cyclic two-layer full-Q setting with exactly five distinct primary primes and arbitrary positive exponents, the primitive block cannot be genuinely mixed M3=(3,4), **at any full Q-depth**. This closes the d=6,7 residual of [Agent 2's all-depth private-cover reduction](m3-all-depth-lift-agent2.md) (exact blob `8d80b3a5a94ab306c66a732d7cb3ea99311da8a2`).

The proof uses the near-extremal value 15 in the singleton coatom, not equality of the full residue partitions at 3 and 5. The usual congruence of three-anchor digits bounds the four-anchor digit by 14 even when it does not force exact trace constancy. The one exceptional higher-label crossed pattern is removed by Ramanujan cancellation at a particular spatial order.

## 1. Standing input and notation

Use the A2 all-depth result just cited and its [degree-five closure](disjoint-m3-closure-agent2.md), Section 3 (blob `8ace908c675a1b07bb2d868267afca2ed55022a2`). We take the following established author-level inputs, without repeating their proofs.

* The remaining first-cover masks are disjoint P={p}, Q={u,v}, R={w,z}, with p isolated among all first masks on either sheet. Choose the three genuinely mixed first factors with those masks; each upgrades to a full block at degree two. Their maximum-rank two-factor subwords have pair AB, and the primitive pair is BC. At each unit-containing block every unequal mixed pair has consecutive grades.
* E,A,B,C,D,F,G denote the distinct integral eigenlabels of grades 1,...,7 when present. Put X=A-C, Y=B-C and Z=D-B. The singleton p separates B,C, and X=±15 p^h for h≥1 and p≥7. The small divisors are {u,w}={3,5}, one per complementary pair. Each merges E,A,B,C, but its higher-label classes need not agree with the other's. No assumption is made on whether D or F belongs to these low classes.
* On the entire p-coatom L_p (the other four coordinates unit) the pair alphabet is AB,BC,CD: both projection degrees are between 2 and 4 and both pure degrees between 3 and 5, and comparison to primitive BC modulo p excludes BB,CC. In particular any CD there has D=B modulo p. L_p contains AB from the maximum-rank Q+R word, and BC at the unit p-rank.
* The global degree is at most 7. A17 and A2 excluded M3 at d≤5; only d=6,7 need attention.

For a primary coordinate, rank means the exponent of the character order. Descending rank index i=0,...,e_p means order p^(e_p-i), so i=0 is unit, i=e_p is zero frequency. Odd-primary rank sums have the exact usual property: two copies of a unit orbit can realize any target; one unit occurrence together with nonunit contributions can realize any unit target. CRT choices are independent between primaries. Upgrading one selected mixed first factor gives a full block at one more than the word length.

We use two standard earlier Fourier facts. First, the integer eigenpairs on any fiber differing only in primary q have the same unordered residues modulo q (including all intermediate ranks), by cyclotomic reduction. At adjacent descending indices i-1,i, both characteristic coefficients agree modulo p^i. Where the two roots have distinct residues, this gives full p^i congruence for the matching roots: evaluate the two monic quadratics at one root and cancel the unmatched factor, which is a p-adic unit. See [A30](primitive-principal-arithmetic-agent30.md), Section 3 (blob `eb9767e9a4641f5642c9130d02372816ab756df8`). Second, the trace is the Fourier transform of the ternary within-layer indicator sum; on an entire a-anchor unit slab its complementary inverse coefficients are integers of absolute value at most 2^a. This is the [A39 multi-unit anchor lemma](multiple-unit-anchors-agent39.md) (blob `c48c9f21d1fd9f8d7e5ac7c8779221e810ada10a`). Section 3 recalls its averaging proof.

## 2. A forced singleton digit of magnitude at least 15

Let T_i be the trace on L_p at descending p-rank i. Relative to the primitive trace B+C its value is X,0,Z in states AB,BC,CD respectively. Let a_i, i=1,...,e_p, be the integer four-anchor partial digit at a spatial element of order p^i; put a_(e_p+1)=0. These digits are radial since the trace is integral and Galois invariant. The exact adjacent Ramanujan rows give

    T_i - T_(i-1) = p^i (a_i - a_(i+1)),     |a_i| ≤ 16.

Write s=sign(X), so sX=15p^h. Let b≥1 be the first index carrying AB. The p-residue separation at L_p matches A and C in one root channel, B and any D in the other. The full-power congruence on the transition into AB gives p^b | X, hence b≤h. If the preceding state is BC, |X/p^b|≤32. Otherwise let a<b be the entry into the last consecutive CD run before b. Its predecessor is BC; the two trace jumps imply

    |Z/p^a| ≤ 32,    |(X-Z)/p^b| ≤ 32,
    |X/p^b| ≤ 32 + 32/p.

Either estimate rules out b<h, for then |X/p^b|≥15p≥105. Thus b=h (in particular h≤e_p). No subsequent transition can leave AB, since it would require p^i | X at i>h. All traces after h are constant, so a_(h+1)=0 by the recurrence and terminal zero digit.

If the preceding state at h-1 is BC, then a_h=X/p^h=15s. If it is CD, again let a<h be the entry into its consecutive run. All digits a_(a+1),...,a_h are equal. The two jumps now give

    Z = p^a (a_a - a_h),       X-Z = p^h a_h,
    15 k = (k-1) s a_h + s a_a,    k=p^(h-a)≥7.

Since both signed digits lie in [-16,16], the last equality forces s a_h≥15. Equality would force a_a=a_h, hence Z=0, impossible because B,D are distinct. Therefore s a_h=16 and s a_a=16-k. Substitution yields Z=-s p^h.

We have proved the following strengthened near-extremal assertion:

    |a_h| ≥ 15;
    if the state at h-1 is CD, then Z=-s p^h.

In particular, if either u or w merges D with B, the preceding state must be BC, since that small prime divides Z but cannot divide p^h. In this case every CD occurrence on L_p has descending index i≤h-2. These conclusions require no estimate of Y and no bound on h or e_p.

## 3. Two three-anchor slabs and a stronger bounded-digit observation

Define S_u to have anchors v,w,z unit, with p,u free. Define S_w to have anchors u,v,z unit, with p,w free. On S_u the word P,P,Q,Q,R reaches every frequency (two copies of P and Q allow all free targets; the anchors of Q and R can retain their units). Thus both projections occur by grade five and both pure coordinates by six. If either p or u is unit the corresponding factor needs only one copy, so both projections occur by four and both pure coordinates by five. All these blocks are unit-containing. Consequently the only possible pair involving grade six on S_u is the mixed DF=(5,6), and it can occur only where both p and u are nonunit. Grade seven cannot occur. Similarly DF is the only possible high pair on S_w, and it requires both p and w nonunit.

If DF occurs on S_u, lift the u-coordinate to unit keeping every other coordinate fixed. At the new block grade six is absent and grade five D can occur at most once: it cannot be a diagonal eigenvalue because both projections already occur by grade four. Every other label is among E,A,B,C. Modulo u these four labels have one common residue. The unordered pair congruence therefore forces F into this common class. (If D is also in the class, this follows immediately; otherwise the D residue matches D and F matches the remaining low residue.) In the same way, DF on S_w forces F into the common low class modulo w.

For clarity recall the bounded Fourier digit argument for S_u. The trace T is the Fourier transform of the ternary function C=1_R+1_S of the two within-layer displacement indicators. Partially Fourier transform the three anchored spatial factors v,w,z at any fixed primitive characters. The resulting complementary function f(y_p,y_u) is an algebraic integer. Because the trace is integer and invariant under independent primary unit actions, complementary Fourier uniqueness makes f independent of the primitive anchor choices. Average over those choices: at an anchored primary the average character is 1 at zero displacement, -1/(q-1) at a nonzero element of spatial order q, and zero otherwise. The three-anchor average is an alternating sum of eight averages of ternary digits, four positive and four negative. Thus f is rational, hence integral, and |f|≤8 everywhere.

For any y_p, the four-anchor digit at the corresponding spatial p-element is obtained by additionally taking the primitive u-transform of f. Averaging over primitive u-characters (again allowed by trace invariance) gives the exact formula

    a(y_p) = f(y_p,0) - mean_{ord(y_u)=u} f(y_p,y_u).

If w divides f(y_p,y_u) for all nonzero y_u, then each term in that mean has magnitude at most 6 (the largest absolute multiple of 3 or 5 in [-8,8] is respectively 6 or 5). Hence |a(y_p)|≤8+6=14. The same assertion interchanges u,w using S_w. **Only this bound is needed, not complete trace invariance or divisibility at y_u=0.** In particular it suffices to establish the divisibility at a spatial y_p of order p^h singled out in Section 2.

Whenever the trace on S_u is invariant modulo w along u, that divisibility holds for every y_p. In the complementary inverse sum subtract T at a fixed u-frequency; its transform at nonzero y_u is zero. The remaining values are divisible by w. Multiplication by the free group order (coprime to w) and algebraic integrality show w divides the integer f(y_p,y_u). This argument is also valid for S_w and u.

## 4. Residue partition dichotomy

Let d_u,d_w be 0 if D is in the corresponding EABC class and 1 if it is outside; let f_u,f_w indicate occurrence of DF anywhere on S_u,S_w. Let l_u,l_w indicate that F belongs to the corresponding EABC class. Section 3 proves f_u implies l_u, and f_w implies l_w.

If d_u≥d_w and either f_u=0 or l_w=1, the residue partition modulo u on every label occurring on S_u refines the partition modulo w there. Indeed the common low class maps into the low class, including F when present, and the only possible additional source class is the singleton D. Therefore every u-fiber has the same unordered w-residue pair, so the trace is invariant modulo w along u. Section 3 contradicts |a_h|≥15. Likewise if d_w≥d_u and either f_w=0 or l_u=1, apply the swapped argument.

If neither condition holds, the only possibilities (up to swapping the two pairs) are

    d_u=0, d_w=1, f_u=0, f_w=1, l_u=0, l_w=1.

Indeed if d_u=d_w, both conditions fail only if f_u=f_w=1 and l_u=l_w=0, contrary to the implications. If d_u<d_w, failure of the w-direction condition requires f_w=1,l_u=0, hence f_u=0,l_w=1; the reversed strict inequality is symmetric. We now exclude this last crossed pattern without asserting refinement of any full label partition.

## 5. Localized Ramanujan cancellation in the crossed pattern

Work on S_w with anchors u,v,z and free p,w; its complementary integer digits f(y_p,y_w) satisfy |f|≤8. For fixed p-frequency t, the w-unit fiber endpoint is on L_p and has state AB,BC,or CD. Modulo w the class of D is separate from EABC and F, and DF contains exactly one D residue. The unordered w-fiber congruence therefore shows that DF at any w-rank is possible only if the corresponding L_p endpoint is CD. By d_u=0, the small prime u divides Z, and Section 2 proves the h-1 state on L_p is BC, while every i≥h is AB. Thus every DF on S_w has descending p-index i≤h-2.

All labels on S_w except F lie in the same residue class modulo u (because d_u=0); F occurs only in DF. Let J(t,r) be the indicator of DF at p-frequency t and w-frequency r. For each fixed r, J is constant on every p-order orbit, by integral eigenpairs and independent Galois-unit invariance. Pointwise on the full S_w slab,

    T(t,r) - T(t,r_unit) - (F-C) J(t,r) = 0 (mod u).

Choose a spatial p-element y_p of order p^h. For any fixed r, the p-character sum of J(t,r) against y_p is zero. To see this, on each potentially supported orbit of descending index i≤h-2, the characters at y_p range uniformly over the primitive p^(h-i)-th roots of unity. Their sum is zero for h-i≥2, since the primitive roots at such a prime power split into complete p-term cycles. (If h=1 the support is empty.) This is exact Ramanujan cancellation at the required spatial order, for arbitrary exponents.

Now invert the displayed congruence over the free p,w frequency factors at (y_p,y_w) with y_w≠0. The baseline term T(t,r_unit) contributes zero because it is independent of r. The J term contributes zero by the preceding p-character sum. Hence the free group order times f(y_p,y_w), divided by u, is an algebraic integer. It is rational, and u is coprime to the free group order; therefore u divides f(y_p,y_w) for every nonzero y_w. By Section 3 the four-anchor digit a(y_p)=a_h satisfies |a_h|≤14. This contradicts Section 2.

The symmetric crossed pattern is identical with the names of the two pairs exchanged. This exhausts the possibilities and completes the all-depth M3 exclusion.

## 6. Evidence and scope

[M3NearExtremal37.lean](../sims/M3NearExtremal37.lean) checks five named arithmetic/residue declarations with strict local Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true; all pass. The Boolean partition dichotomy is axiom-free; the other declarations use only standard Lean axioms. The Fourier inversion, graph/grade bridge and inherited A2/A14/A44/A17/A30/A39 chain are analytic proofs in prose, not kernel formalized.

Thus every primitive M3 at five odd primaries is excluded at author proof-chain level, including arbitrary repeated prime powers and d=6,7. No graph-size enumeration, artificial rank sampling, global congruence of higher labels, or assumption of the desired trace constancy is used. Remaining five-primary primitive types (in particular M2 at d5 and scalar C3 at d≥5) and larger-primary cases are distinct open obligations; the original Liu conjecture remains open and no solved-original count changes. Recommend retiring the five-primary M3 construction lane from the large #4375 umbrella, with independent review of the exact all-depth chain and separate bounded tasks for the other primitive shapes.
