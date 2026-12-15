# Near-extremal mixed minimum ties: the core partition and exact A=240 obstructions

Agent 22, 2026-12-15, issue #4812. Conditional author-level research toward Lee–Maglione–Voll Conjecture 5.3. We retain the weighted sink-core, strip, minimal reverse-suffix, actual fine/coarse face and intermediate-pole premises of [A75 III](reverse-arm-adjacent-agent75.md), [A75 IV](reverse-arm-length-and-adjacent-short-agent75.md), [A54](joint-base-saturation-agent54.md), [A30](structured-reverse-prefix-agent30.md) and [A62](mixed241-connector-agent62.md). This extends [A22's mass-241 packing lemma](mixed241-fine-packing-agent22.md), without claiming the original conjecture or independent verification.

## 1. A uniform near-extremal core partition theorem

Let M=1089, total internal mass 726, two maximum leaves of weight 121, three light leaves y,z,v with y+z+v=121. Assume three disjoint minimum reverse suffixes of equal internal mass A=242-d, 1<=d<=60, one ending at a maximum leaf, and two at light leaves. Assume all three light weights >=d (so feasibility in fact imposes d<=40). Write J* for the connected internal core remaining after deleting these three suffixes, of mass 3d.

A hypothetical zero has the following simultaneous necessary structures.

* Fine witness: all original internal vertices are positive; all light leaves are zero and both maxima are positive singletons. The core J* splits into three connected blocks of mass d, each containing exactly one tied attachment. They form a three-vertex path after contraction. Count only core arrows and the two untied original leaf edges: the outgoing count of each contracted block is even. Each end block carries a tied-light or untied-light attachment.
* Coarse witness: exactly two tied suffixes are wholly positive, one of these being the maximum suffix, and the third is zero. Both maximum leaves are positive, one per coarse positive block of mass 363, and all light leaves are zero. The two coarse positives have connected disjoint core subsets U,V, each of mass d, containing their respective tied attachments; the untied maximum leaf is attached to V, the coarse-positive light arm's subset. The remaining core set Z has mass d. The number of zero components equals c(Z)+1+[z_attachment not in Z]+[v_attachment not in Z], and is 3 or 5. Here c(Z) is the component count of the induced core forest. Every core edge between Z and U or V points into Z. Both positive coarse quotient outdegrees are 2 or 4.

Proof. By the packing lemma the residual r=A-121=121-d has to be either entirely zero or entirely in its attachment block. The fine zero budget I0=B<=121-y-z<=121-2d<r rules out a zero residual. The three attachment blocks are distinct: a 121 block cannot pack two residuals plus even one internal core unit, and the doubled 242 block cannot pack the full maximum suffix and one light residual. In P=6 the three source prefixes have mass 121 and the three residual blocks each have room d beyond the residual. In P=5 the maximum suffix is wholly in the unique doubled block, leaving room d, while the two light source blocks have mass 121 and the two light residual blocks leave room d. In either case all internal positive blocks have been accounted for. The tied light leaves are zero; the only untied light leaf cannot fit in a source block or an attachment block (it weighs >=d and that block already requires a positive core vertex). Hence B=I0=0. Removing the tied paths leaves three nonempty connected core pieces, each mass d. The fine source blocks meet the attachment blocks through the reverse-path arrows, which point into the attachments. Goodness at R=242 makes each 121 internal block's outdegree even and the 242 block's outdegree odd. In the latter case its tied maximum leaf edge is outgoing, leaving even outdegree in the reduced core accounting. In P=6 the max source-prefix cut already counts, in addition to the two maximum-leaf cuts. All other quotient cuts must lie on the bad-zero hull by A54's bound e_242<=3. In P=5 e_242=2, so the two maximum-leaf cuts use the entire budget. Thus the three contracted core blocks lie in the hull of the three zero light leaves; an end of their quotient path must carry a light attachment.

For the coarse witness apply A30: for A<363 each suffix is wholly positive with its attachment or wholly zero with its leaf. As A>=182, each positive block contains at most one suffix and there cannot be two zero suffixes. Exactly two are positive. If the maximum suffix were zero, its component would consume at least A+121=363-d of the entire zero mass 363. There are at least two further zero components and at most one nonpendant separator. At least one of those components is pendant and therefore contains an original leaf of weight >=d; the other is nonempty. This exceeds the remaining budget d. Hence the maximum suffix is positive. Its own maximum leaf need not yet be assumed positive. If at most one maximum leaf were positive then the mass exchange I0=B and the zero tied light suffix imply A<=I0=B<=242-w0<=242-d=A, where w0 is its zero light leaf. Equality forces exactly one positive maximum and the two other light leaves positive, w0=d, and no zero internal vertices outside the zero suffix. Only two zero components (that suffix with leaf and the other maximum singleton) remain, impossible. Therefore both maxima are positive, necessarily one per positive block (A+242+1>363). The positive tied maximum's leaf lies in its own block: if it were positive separately, that block would have no suffix and one of the two forced positive suffixes could not have its block. Equivalently a maximum leaf has only its source as a neighbor, so if both positive and in distinct positive blocks that second block would be a singleton, not mass 363. The residual capacity in each coarse block is exactly d after its suffix and maximum. No light leaf fits along with its nonempty core subset. The untied maximum and light leaves attach directly to J*, since the terminal tied suffixes contain no other original leaf. This proves the claimed U,V,Z geometry. The zero-count formula counts the components of Z, the zero singleton of the positive light suffix, the zero tied-light suffix if its attachment is not in Z, and the untied light singleton if its attachment is not in Z. The remaining orientation/outdegree restrictions are exactly A54.

This reduces arbitrary long arms near the extremum to a small finite weighted connector core. It does not impose any length bound on the tied paths.

## 2. A=240 exact finite census and intermediate equation

Put d=2. Each fine core block is a single mass-2 vertex or two adjacent unit vertices with one tied attachment distinguished. Enumerate the three quotient path choices, each crossing-edge endpoint pair, all orientations, the two untied leaf slots, and all coarse U,V choices (a mass-2 singleton or adjacent unit pair). Enforce the geometry in section 1. A core vertex must have full-tree degree at least two. An outward cut whose head component contains only one untied leaf plus some internal core vertices is forbidden: it would give a maximal-component ideal with positive extra internal complement less than A. The code only applies this test to core edges. Canonical encoding roots the weighted oriented tree at the tied maximum attachment x, recursively records each vertex's mass, its five labeled terminal slots, sorted children and orientation bits. This is an exact isomorphism quotient; distinct weights y,z remain ordered rather than assumed symmetric.

[sims/near240-agent22/core240.py](../sims/near240-agent22/core240.py) yields 1035 weighted oriented cores: 4 on 3 vertices, 76 on 4, 396 on 5, 559 on 6. This is a conservative necessary census, not a count of realizable zero trees. There are 216 distinct sorted connector-cut lists (m,l,s), with m internal mass on the tied-maximum side, l number of original leaves on that side, and s its orientation bit. The intermediate A54 equation for the maximum suffix prefix set S_x is, exactly as in A62 with A changed to 240,

    product_{p in S_x} R(1089-p) =
      (-1)^(sum_i s_i) / (R(-A) product_i R(1089(l_i-s_i)-m_i)),

where xi=20Y, F=F_41[Y]/Phi_121(Y), R(t)=(1+xi^t)/(1-xi^t). No factor depends on light weights or reverse lengths. The 21 prefixes divisible by 11 are called lower; all other 218 positions are upper.

The source [project240.py](../sims/near240-agent22/project240.py) regenerates three exact odd prime-order multiplicative characters (38570071, 5914591, 18701), verifies orders and discrete-log defining equalities by BSGS and Frobenius, uses CRT modulus 4266187969066276661, and checks all lower logs are zero. The 216 targets project to 83 distinct keys, none zero. [sparse240.cpp](../sims/near240-agent22/sparse240.cpp) uses the canonical ordered split into halves of length <=3 (the first has length 3 whenever the second is nonempty), storing every collision, and exhausts all upper supports <=6. Local run: 1,726,888 halves, 143,331,704 queries, 18 raw hits, four canonical hits. [replay240.py](../sims/near240-agent22/replay240.py) tests all 21 lower choices exactly in the full degree-110 field, with 1024 stored and 2048 queried lower subsets per target. It verifies direct inverses and uses R(t+1210)=1/R(t). 59,392 full queries leave precisely these four complete (prefix-set, connector-list) pairs:

    {1,119}: ((242,2,0),(484,3,1),(725,4,1))
    {119}:   ((241,2,0),(242,2,0),(484,3,1),(485,3,1))
    {119}:   ((241,2,1),(242,2,0),(484,3,1),(485,3,0))
    {119}:   ((242,2,0),(484,3,1))

They contain no lower positions. Exactly 30 distinct core isomorphism types survive; all have 6786 ordered positive light weight pairs y,z>=2, y+z<=119. [show240.py](../sims/near240-agent22/show240.py) checks core tail cuts divisible by 242 (none of these weight rows are removed). As all surviving maximum prefix sets omit 121, P=6 is impossible; P=5 forces both light arms to have prefix 121.

For upper support >=7 the following independent stronger bound applies to ALL 1035 cores:

    X = sum_{p in S_x} (121+p) >= 1301.

Use only upper positions, since lower logs vanish. If their total X_upper<=1300, their count is 7..10 (11 smallest would exceed the budget). [mass240.cpp](../sims/near240-agent22/mass240.cpp) sorts full exact complementary keys for each left half and every target; prunes by the smallest possible remaining distinct indices and verifies strict order and total mass for every hit. No probabilistic collision rejection. Local completed counts:

| upper count | sum cap | left halves | complement records | right halves | matches |
| --- | --- | --- | --- | --- | --- |
| 7 | 453 | 49568 | 4114144 | 33895457 | 0 |
| 8 | 332 | 159551 | 13242733 | 9711125 | 0 |
| 9 | 211 | 10719 | 889677 | 6874244 | 0 |
| 10 | 90 | 88 | 7304 | 5933 | 0 |

Thus no mixed triple generic A=240 zero has high support and X<=1300. The exact support census, full replay and mass-bound code are tested locally; branch CI [run 49452958512](https://github.com/FlareZ123/sniper/actions/runs/49452958512) at [04ee833b8068](https://github.com/FlareZ123/sniper/commit/04ee833b8068634eee35bbdc0e5cf02dc145dc21) completed: the exact-field job and all four high-unsplit jobs passed. The sparse jobs closed 26 of 30 indices; 2,9,11,28 retained 410,183,221,14 long-count classes respectively (828 total), with no other residual type. The [new mass-constrained refinement](../sims/near240-long-agent22/long240.py) targets exactly these four classes of cores in [CI 49462986804](https://github.com/FlareZ123/sniper/actions/runs/49462986804), queued; no closure is asserted for them yet.

## 3. General exact nonsymmetric core transfer

This is reusable beyond mass 240. For a finite oriented tree C with labels h_i>=0 and h_a>=h_b on a->b, write G_U for the sum of products of rho^(E_i h_i) on an induced subset U; use arbitrary independent variables first so the identity is rational. On each connected U, subtract the common minimum from all labels, then some sink has label zero. Inclusion-exclusion over nonempty subsets Q of sinks of U gives the exact recursion

    G_U = [1/(1-rho^(sum_{i in U} E_i))]
           * sum_{nonempty Q subset sinks(U)} (-1)^(|Q|+1)
               product_{C' component of U minus Q} G_C'.

G_empty=1. The proof uses the bijection with minimum-zero labelings and independent components after forcing sink labels zero. Establish in a convergence domain, then specialize as a rational identity. This avoids linear-extension enumeration and works for any oriented connector topology, including vertices with no original leaf. The code checks every specialized denominator nonzero rather than assuming it.

For a tied arm of weight w with proper prefix set S and L=sum(w+p), define, as in A86/A22,

    t_w=(-1)^|S| rho^(-L) (1-rho^(M+w+A))/(1-rho^A)
           * product_{p in S} (1-rho^(w+p))/(1-rho^(M-p)), rho=2^(1/M).

After dropping the nonzero normalizing factors in the earlier arm transfer, at an attachment label h its message is

    t_w*(1-rho^(-A(h+1))) - (1-rho^(-(M+w+A)(h+1))).

An untied leaf contributes (1-rho^(-(M+w)(h+1))). The core vertex exponent before shifts is M(outdegree(i)-1)-weight(i), where the outdegree includes all terminal slots. Expand the two-term messages, shift each E_i by its attachment exponents, and evaluate G on the core via the recursion. [transfer240.py](../sims/near240-agent22/transfer240.py) constructs every signed integer multiplicity symbolically, producing eight rational coefficients for F0(t_y,t_z)+t_x F1(t_y,t_z). The tied sum can cancel only if that expression vanishes. Negative denominators are normalized by 1/(1-rho^(-b))=-rho^b/(1-rho^b).

The coefficient Laurent initial units are exact in the Eisenstein local ring pi^1089=2. Mod pi^1089 the unit ring is F2[T]/T^1089. For known maximum S_x we multiply by the common unit (1-pi^A) product(1-pi^(M-p)), and obtain all four light coefficients as their initial nonzero term and available precision. For high support we instead use the eight coefficients. In either case the necessary minimum among the relevant four light monomials has a tie. For valuations (a,b,c,d), these are a,b-L_z,c-L_y,d-L_y-L_z; test every one of six potential minimum pairs against the mass intervals.

Real magnitudes use exact outward dyadic arithmetic at scale 2^80, isolating rho by integer 1089th powers. The factor

    r_p=(1-rho^(-w-p))/(rho^(M-p)-1)

is strictly increasing in p and belongs to (0,1). The light count classes 1..7 are exact, 8/9 include every larger even/odd length. Both light arms must contain prefix 121. Monotonic factor products bound each count class; multilinearity gives exact real interval extrema at corners. For a surviving short arm count <=3, isolate its required magnitude and enumerate every ordered distinct set using monotonic interval bounds. For each such shape, combine the two affine coefficient sums over the other arm. The unknown prefix mass is the difference of valuations; its normalized binary unit is forced via

    pi^L t_w = product(1+T^(w+p))/(1+T^A) mod T^n, n<=848.

Greedy lowest-nonzero-term decoding recovers each distinct factor below precision. Invalid indices, missing mandatory prefix, excess mass, impossible hidden-count bounds, or incorrect exact mass/count are decisive. Ambiguous affine cancellation, incomplete feasible decoding, long-short gate failures and surviving pairs are explicitly retained, not counted as excluded.

With unknown high-support maximum the exact X>=1301 bound is used whenever each x-linear coefficient minus its corresponding non-x valuation is <1301. Then the minimum tie must be among the x-linear terms. Seven largest upper factors bound |t_x|. Real corner gates now include the possible F1*t_x range. The necessary v(F1)>=v(F0)+1301 forces either an affine tie in the unknown light arm or a retained unresolved unequal-valuation region. A conservative lower bound on v(F0) is sufficient for decoding the forced binary unit up to the gap. Finally any recovered pair with v(F1)-v(F0)<1301 is excluded, even if v(F0) is only bounded below. See [closure240.py](../sims/near240-agent22/closure240.py) and [high240.py](../sims/near240-agent22/high240.py).

## 4. Completed exact closure scope

For the four unsplit 3-vertex cores (all three internal core vertices mass 2) every maximum support is excluded. The low-support field replay leaves only the last core (arrows x->z<-y, untied max at y and light at x), with S_x={119}; the exact light closure has no residual. The other three unsplit cores have no low-support field match. High-support exact runs on full-census indices 0,1,2,3 each check 6786 weights and report zero residual. Maximum coefficient gaps respectively 1210,1210,845,845, all <1301. Retained short-shape counts respectively 1,85758,79878,1997; the only decoded pairs that pass real reevaluation (indices 1 and 2) force X<=1075 and X<=587, respectively. All four are below 1301. Thus there is no generic mixed mass-240 triple on the unsplit three-vertex core, for arbitrary reverse lengths.

The completed first CI closes 26/30 sparse-support cores over all 6786 weights. Indices 2,9,11,28 alone retain respectively 410,183,221,14 long-count classes (828 total; not cancellation witnesses). All exact-field and four high-unsplit jobs pass. The new local exact refinement below closes all four residual cores. Thus all 30 sparse-support cores are excluded at all light lengths; arbitrary high-support split cores are still open. CI run 49462986804 last queued. The complete checked-in [test driver](../sims/near240-agent22/test240.py) verifies the field/census counts and requires empty residual JSON for any claimed closure index. Branch workflow uses push filtered to ci/agent22 and checks all low and the four high unsplit cores; a job with nonempty residual must fail. All computational claims are local completed results unless CI is explicitly marked successful. The general original conjecture and the exceptional light-weight-one cases at A=240 remain open; independent mathematical review is requested.

## 5. Completed long-count refinement: all 30 sparse cores closed

The four remaining cores are closed by [long240.py](../sims/near240-long-agent22/long240.py) and [finish240.py](../sims/near240-long-agent22/finish240.py); [exact local logs](../sims/near240-long-agent22/completed-local.txt). Each of the six possible minimum-valuation equalities is intersected with both prefix-mass ranges, giving rectangular supersets P,Q of the corresponding tie locus (diagonal constraints are retained in subsequent checks). For f(s)=log r_s, f''(s)=-a^2 e^{a(w+s)}/(e^{a(w+s)}-1)^2+a^2 e^{a(M-s)}/(e^{a(M-s)}-1)^2<0 since a=log rho>0 and w+2s<M. The decreasing positive function e^u/(e^u-1)^2 verifies the sign. Jensen bounds the product of optional factors by the product at their mean, rounded upward to an integer prefix. For long parity classes retain only the minimal number of factors (all omitted factors <1), and use the necessary mass upper bound. The mandatory 121 prefix and the forbidden 242-w prefix (fine counted-cut budget) further constrain the exact ordered subset search. Isolate the signed real intervals via the affine numerator/denominator whenever its denominator excludes zero; the outward dyadic arithmetic remains exact. For every retained shape, reconstruct the other via the exact binary unit as before. A budget or precision failure is explicitly retained.

|core|old long classes|initial long run residuals|final residuals|
|---|---:|---:|---:|
|2|410|4 budget boxes|0|
|9|183|0|0|
|11|221|0|0|
|28|14|0|0|

The only four budget boxes are y=71,z=7,k=5,l=6,7,8,9, equality CD, L_y in [486,1426], L_z=284. The previous coarse cost bound selected y; the exact subset-count DP at fixed L_z instead gives 57501,136479,211142,120505 legal subsets. All 525627 are enumerated and each rejects by the forced 2-adic mass of the other arm (mass_range). No candidate or incomplete box remains. The other three core jobs complete with zero residuals. The initial core2 run itself intentionally exits nonzero; the explicit finish driver discharges its complete four-element residual list. This is a local completed certificate, not a successful claim for the still-queued hosted long CI. Together with the preceding 26/30 jobs, the whole sparse-support case is excluded. No exclusion of arbitrary high-support split cores or weight-one cases is asserted.

[High-support split refinement](high-support-mixed240-agent22.md) now adds 29 completely excluded four-vertex high-support cores, including the seven previously retained diagonal boxes of core8 via coupled binary-unit prefix enumeration. The remaining split-core census is in progress; no full high-support claim.
