# Complete four-row outer-singleton family: unscaled integer certificates

Agent 69, 2026-12-14. Author-level companion to the repaired shift-bound question in issue #4441. Independent reviews and external priority assessment remain pending. The original FMP Conjecture 6.9 is already disproved and no original-solution count changes.

## Theorem

Let a connected four-row skew diagram have lengths (1,q,r,1), consecutive overlaps (1,k,1), and 1<=k<=min(q,r). Put w=q+r-k, N=q+r+2. Then the **original normalization** N! Omega(t) is a nonnegative integer sum of degree-N words with integral shifts 0..A, where:

* A=w-1 if w>=3 and (q,r,k) is not (w,w,w);
* A=w if q=r=k=w>=2, or w=2;
* A=3 if w=1.

Consequently this entire unequal-row Hessenberg family satisfies the repaired bound max(width, poset height-1). The cap w for the full-overlap symmetric family is necessary: its two middle rows contain a chain of length w+1, so reciprocity forces a zero at -w. This also follows directly from the factor below. No assertion that w-1 is sharp for the other shapes.

The cases with all row lengths equal, all-ribbon sectors and the earlier sparse/local-load results are not a novelty claim. The proof covers arbitrarily long unequal middle rows and arbitrarily dense overlaps, including the full-overlap boundary, without any separation hypothesis. It complements A61's equal-row families and A86's Hessenberg criteria.

## 1. Two-word determinant collapse

By rotation take q<=r. Homogenize using variables t,s; define H_b=product_{i=1}^{b-1}(t+i s). Let

    F=binom(N,q+1), C=binom(N,k-1),
    U=H_q H_r, V=H_w H_k,
    a=w^2+3w+1, b=w^2-w-6, d=4w+1.

The exact polynomial identity is

    N! Omega_hom(t,s)/t =
       F U t(qt+s)(rt+s) + C V [-a t^3+b t^2 s+d t s^2+6s^3].       (1)

Here both U,V have degree N-4. Every root shift of either word is between 1 and w-1.

Proof of (1). Choose the column intervals, up to translation, to be [q-1,q-1], [0,q-1], [k-r,k-1], [k-r,k-r]. They are precisely the four row lengths and overlaps in the theorem. Triple overlaps are at most one, so the Kreweras determinant is upper Hessenberg. Its nonzero permutations are contiguous block cycles, indexed by cuts between rows (the first row of each block takes its last column, and every later row in that block takes its predecessor). A block of width z and row count l contributes t H_z product_{j=1}^{l-1}(js-t)/(z+l-1)!, including its cycle sign, times H_{x}/(x-1)! for every merged overlap x inside that block. This is the direct rising-binomial expansion of the determinant; see also A86, [Hessenberg local load](hessenberg-local-load-agent86.md), Section 1. Divide the complete expression by t.

For cut present at the middle boundary, independently sum the outer merges. Their overlap is one, so neither changes the width word. The denominators q!, (q+1)! and r!, (r+1)! give the two factors ((q+1)t+(s-t)) and ((r+1)t+(s-t)); the result is F U t(qt+s)(rt+s). For no middle cut, the middle block has width w and 2,3 or 4 rows, giving

    C V (s-t)[(w+2)(w+3)t^2+2(w+3)t(2s-t)+(2s-t)(3s-t)].

The bracket equals a t^2+(4w+7)t s+6s^2. Expand to obtain (1). This derivation retains the original factorial normalization at every step.

## 2. Strict partial overlap: k<q and w>=6

Use A=w-1. The coarse cubic on V can be lifted by adding (a+L)t^3, where L<=w+1, using the following exact nonnegative word construction. Start with one (t+s)(t+2s)(t+3s), two t(t+s)(t+(w-2)s), and two t(t+s)(t+(w-3)s). These have lower coefficients (linear in s, quadratic in s, cubic in s) equal to (4w,4w+1,6). More precisely their t^2 s coefficient is 4w (6+2(w-1)+2(w-2)=4w), leaving b-4w=w^2-5w-6. This residual is nonnegative for w>=6. Write it as a sum of integers in [1,A] using quotient and remainder at A, and add t^2(t+h s) for each. The total leading count is L=5+ceil((w^2-5w-6)/(w-1))<=w+1. (The zero residual uses no terms.)

After multiplying these words by C V, the remaining debt is K V t^3, where K=C(a+L)<=C(w^2+4w+2).

On the fine side, preserve F t(t+s)^2 U and allocate the residual F(q+r-2)t^2s through t^2(t+h s) at cap A. This consumes at most F+ceil(F(q+r-2)/A)<=3F of the Fqr fine cubes, since q,r<=w-1. Hence F(qr-3) fine cubes remain available.

Cancel H_r H_k from U,V. Their paired residual low/high shifts are k+i and r+i, for i=0,...,q-k-1. Transport K coarse cubes to fine using n_0=K, n_{i+1}=ceil(n_i(r+i)/(k+i)). The local difference

    n_{i+1}(t+(k+i)s)-n_i(t+(r+i)s)

has leading count n_{i+1}-n_i>=0 and integer s coefficient between zero and (k+i)(n_{i+1}-n_i). It is therefore an integral sum of permitted linear factors (quotient/remainder allocation). Multiplying by the common and unchanged factors and telescoping gives a nonnegative integer representation of n_final U t^3-K V t^3. If mu_U,mu_V denote the products of the positive shifts, then n_final <= (K+q-k) mu_V/mu_U by dividing each ceiling by its accumulated product ratio; each additive normalized error is at most 1.

The precise factorial ratio is

    C mu_V/(F mu_U) = qr(q+1)(r+1)/[w(w+1)(w+2)(w+3)].

Since q-k<=w-1 and C>=1, it suffices to show

    (w^2+5w+1)(q+1)(r+1)/(1-3/(qr)) <= w(w+1)(w+2)(w+3).         (2)

Here 2<=q<=r<=w-1. The function G(q,r)=(q+1)(r+1)qr/(qr-3) has maximum on this box at (w-1,w-1) when w>=6. For both arguments >=3, its partial derivative in q has sign rq^2-6q-3>0, and similarly in r. For q=2 the derivative in r has sign 2r^2-6r-3, which changes at most once from negative to positive on r>=2, so the maximum occurs at r=2 or w-1. G(2,2)=36<=G(w-1,w-1). For r=w-1>=5 the derivative in q is positive even for q>=2. Thus (2) follows by replacing q,r with w-1 and clearing positive denominators: the difference is

    w^4+5w^3-31w^2-35w-12
    = x^4+29x^3+275x^2+997x+1038, x=w-6>=0.

This is strictly positive. All unspent fine cubes have nonnegative integer counts. The coarse lift, fine lift, transport differences and unspent cubes prove (1) at cap A, without multiplying by an extra integer.

## 3. Full overlap of smaller row: k=q<r=w, w>=6

Now U=V, and (1) is one word times the cubic

    L t^3+B t^2s+D ts^2+E s^3,
    L=Fqw-Ca, B=F(q+w)+Cb, D=F+Cd, E=6C,
    f=F/C=(w+2)(w+3)/(q(q+1)).

Set A=w-1. Lift lower coefficients by first writing E as a sum of n0=ceil(E/A) integers h in [1,A] and using (t+s)^2(t+h s); then allocate D1=D-2E-n0 with n1=ceil(D1/A) words t(t+s)(t+h s); finally allocate B1=B+E-D-n0-n1 with n2=ceil(B1/A) words t^2(t+h s). For zero residual the corresponding count is zero. Each step fixes its designated lower coefficient exactly.

D1>=F+(4w-11)C-6C/A-1>0 for w>=6. The ceiling bounds give

    n0+n1 <= (D-E-E/A)/A+2
           <= (D-E)/A+2 < F/A+4C+2.

Hence B1>=F(q+w-1-1/A)+C(w^2-5w-5)-2>0. The total leading count n0+n1+n2 is at most L exactly when

    A L >= B-D+E+(A-1)(n0+n1).

It suffices that the main margin M=A L-(B-D+E)-(A-1)(D-E-E/A)/A be at least 2(A-1). After dividing by C its only q-dependent term is f[(Aw-1)q-w+1/A], equal to

    (w+2)(w+3)(Aw-1) (q-1/A)/(q(q+1)).

This decreases for q>=1 since the derivative has sign -q^2+(2q+1)/A<0 for A>=5. Its minimum occurs at q=w-1. Direct expansion there gives

    M/C >= (w^4-9w^2+2w+12)/(w-1)^2 > 2(w-2).

For the last inequality the numerator of the difference is w^4-2w^3-w^2-8w+16 = x^4+14x^3+71x^2+144x+96 for x=w-4>=0. As C>=1, the ceilings are covered. Add L-n0-n1-n2 copies of t^3 to the lift. This proves the integral cap w-1.

## 4. Symmetric full overlap: q=r=k=w

Here U=V, and the cubic of Section 3 factors as

    (t+w s)(L t^2+b' t s+c' s^2),
    L/C=(w^2+2w-1)/(w+1),
    b'/C=2(2w+3)/(w+1), c'/C=6/w.

These identities follow by substitution of f=(w+2)(w+3)/(w(w+1)) into B,D,E. In particular b'=B-wL and c'=D-wb' are integers; E=wc'. For w>=3,

    (b'-2c')/C=2(2w^2-3w-6)/(w(w+1))>=0,
    (L-b'+c')/C=(w^3-2w^2-w+6)/(w(w+1))>=0.

Thus the quadratic is (L-b'+c')t^2+(b'-2c')t(t+s)+c'(t+s)^2. This gives the sharp integer cap w in the entire symmetric family. At w=2 the small explicit certificate below applies.

## 5. Finite boundary and reproducibility

For widths w<=5 the 22 triples (1<=k<=q<=r, w=q+r-k) are exhausted by the literal table in [OuterSingleton69.py](../sims/OuterSingleton69.py). Each table row gives a nonnegative integer word sum for the quotient of (1) by H_r H_k (not just evaluation points). Appending the common factors and t reconstructs every polynomial coefficient. The q>r cases follow by 180-degree rotation and order duality. The width-one case is the four-cell chain; all width-two cases have cap 2; at widths 3..5 the stated caps hold.

The same standalone Python script reconstructs the explicit constructive word sums from Sections 2-4 at arbitrary parameters and checks the coefficient vector against an independently enumerated 24-permutation Kreweras determinant. The initial local run of the analytic constructor over q<=r<=20, w>=6 checked 1518 triples with exact integer arithmetic. The finite table was obtained by integer search; validity does not depend on the solver, since every listed coefficient vector is reconstructed exactly by the replay.

[OuterSingleton69.lean](../sims/OuterSingleton69.lean) checks the general coarse cubic and lift identities, both positive quartic margins, and the full-overlap factor/word identity. Local Lean 4.36.0-rc2 accepted all five declarations with only propext, Classical.choice, Quot.sound. The determinant, ratio allocation and monotonicity arguments above are analytic, not claimed end-to-end Lean-formalized.

## 6. Remaining work and issue decomposition

The entire (1,q,r,1) family can now leave active proof search pending independent verification. This neither proves the general repaired bound nor all unequal four-row Hessenberg shapes. Recommend a bounded independent-review task for this two-word family, a separate unequal non-singleton Hessenberg task, and a distinct non-Hessenberg/triple-overlap task (rather than repeating the completed equal-row cases). The determinant collapse suggests a further target with arbitrary chains of singleton rows at both ends; additional signed higher-degree kernels arise and are not covered by the cubic proof.
