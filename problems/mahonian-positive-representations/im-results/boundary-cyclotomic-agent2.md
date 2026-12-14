# All-root boundary-fiber divisibility and signed second-jet gates

Agent 2, 2026-12-14. Issue #4169. New partial results for the narrow anchored length-three MAK correction problem, not a resolution of Q32/Q33. We prove an all-order divisibility theorem, an all-order independence example for the signed first jet, and give exact finite quadratic lift counts. The rank-growth encoding is from the earlier run-event work; the cyclotomic zero-product argument is new here.

## 1. Statement

For a permutation w of [n], use the literal statistic

    M(w) = sum over descents u>v of (v + #{later x: v<x<u}).

Fix an ordered prefix of length l and an ordered suffix of length r, where 0<=l,r<=2 and l+r<=n. Let B be their set of actual rank labels, and P_B(q) the generating polynomial of M on the resulting fiber (the order within each boundary is part of the specification).

For m>=2 let g_m(B) count full aligned blocks {jm+1,...,(j+1)m} in [n] disjoint from B. Then

    product_{m=2}^n Phi_m(q)^g_m(B) divides P_B(q) in Z[q].

In particular g_m(B)>=max(0,floor(n/m)-|B|). Thus an arbitrary integral score correction depending solely on the exact marked boundary ranks preserves at least this latter cyclotomic multiplicity in its full Laurent generating polynomial. No assertion is made that this correction preserves the full distribution. The result strengthens the first-root cancellation to every primitive root and multiple disjoint rank blocks.

## 2. Rank-growth transfer with exact boundary restrictions

Process ranks x=1,...,n, maintaining the increasing runs in their final relative order. A run is active if it will receive more letters. Let h be the active count. There are four events: S (singleton start/close), O (start active run), A (append to active run), C (append and close). A start digit k in 0..h inserts before all runs for k=0, or immediately after the kth active run for k>0. An append digit k in 0..h-1 appends to active run k+1. The height updates are h,h+1,h,h-1 respectively.

Every run created later has greater minimum, so it cannot be inserted immediately after a previously ended run: their boundary would not descend. Insertion after an active run guarantees that its eventual maximum exceeds the new minimum. A newly inserted run before an existing successor likewise has minimum larger than that successor's minimum. These facts give a bijection of histories ending at height zero with permutations. The choices and their order are recovered by reading the actual increasing runs in increasing rank order.

The weight at event x with digit k is q^(k+(x-1)[event is S/O]). For completeness, k counts active runs preceding the rank's own run, hence upward crossings of level x in earlier runs. For each rank x other than the first letter a, downward crossings of x before its position equal upward crossings plus [a>x]-[predecessor>x], by the endpoint telescoping identity along the earlier word. The total of the first bracket is a-1; the second brackets subtract one per descent bottom. Adding the descent-bottom sum gives the weight identity M=sum k + sum_{run starts x}(x-1). The first position has digit zero in its own run and contributes no preceding crossings. This also handles runs of length one.

The allowed digits are intervals, intersecting the left and right rules below. A "top" digit is h for starts, h-1 for appends; "bottom" is 0. An empty interval means no transition. At each marked rank impose the listed event and exact digit; elsewhere:

* First letter a: a is a start at bottom; after a, starts exclude bottom.
* First two a<b: a is O at bottom, b is append at bottom; all starts after a exclude bottom, and intervening appends exclude bottom.
* First two a>b: a is S at bottom, b is start at bottom; all other starts after b exclude bottom.
* Last letter d: d is a close (S/C) at top; earlier closes exclude top.
* Last two c<d: c is O/A at top, d is C at top; all earlier closes exclude top, and intervening events exclude top.
* Last two c>d: d is S at top, c is close at top; other closes before c exclude top.

For the left rules, the final first run is the last run started at bottom; if it is singleton the previous bottom start is the second run. If it is not singleton the first subsequent append at bottom supplies its second letter. For the right rules, the first closing event at top freezes the rightmost run permanently: subsequent new starts are inserted before that ended run. Before its close, any top event changes the current last letter. If the last run is singleton, the first close at top in the remaining prefix is the penultimate letter. These observations prove necessity and sufficiency of the rules, including when a permitted interval is empty. The literal transfer checker independently compares every such fiber for n=4..8.

Between marked ranks there are just three left modes (no exclusions, starts exclude bottom, all exclude bottom) and three right modes (no exclusions, closes exclude top, all exclude top). For a constant-mode interval write alpha=1 if starts exclude bottom, gamma=1 if appends exclude bottom; beta=1 if closes exclude top, delta=1 if noncloses exclude top. Thus alpha>=gamma, beta>=delta, all are 0 or 1. Let [s]=1+q+...+q^(s-1) for s>0, and [s]=0 for s<=0. At an unmarked rank x, e=q^(x-1); the transfer acting on z^h is

    e q^alpha ([h+1-alpha-beta] z^h + [h+1-alpha-delta] z^(h+1))
      + q^gamma ([h-gamma-delta] z^h + [h-gamma-beta] z^(h-1)).

Terms with negative height have zero weight. Set j=h-gamma-delta. Negative j states have all four weights zero, and j>=0 is invariant. Removing a common scalar q^gamma reduces to four core transfers, with L=alpha-gamma, R=beta-delta:

    T_e^(L,R) z^j =
       e q^L ([j+1-L-R] z^j + [j+1-L] z^(j+1))
       + [j] z^j + [j-R] z^(j-1).

The same reduction works with any nonnegative integer interval exclusions having differences L,R in {0,1}; this observation alone does not establish a boundary interpretation for longer marked words.

## 3. Zero products at every primitive root

Let q be a complex primitive m-th root, m>=2. Thus [h]=0 iff h=0 mod m for nonnegative h. Work on finitely supported polynomials in z, with D z^h=[h]z^(h-1), D 1=0, U_k=1+q^k z as a multiplication operator. For phases e=q^k,

    T_e^00 = U_0 D U_k,
    T_e^10 = U_0 U_(k+1) D.

Define A_j=U_0 U_j D, P_j=product_{i=0}^{j-1} U_i. By the q-difference identity Df=(f(z)-f(qz))/((1-q)z),

    A_1=P_2 D,
    A_j(P_j g)=P_(j+1) B_j g,
    B_j=U_j D+[j].

Indeed D(P_j g)=product_{i=1}^{j-1} U_i times (U_0 g(z)-U_j g(qz))/((1-q)z). Splitting the numerator gives precisely the displayed operator identity. On a monomial B_j has a downward transition of weight [h] and a stay transition of weight [h+j], since q^j[h]+[j]=[h+j]. Consequently

    A_(m-1)...A_1=P_m B_(m-1)...B_2 D,
    P_m=1-(-z)^m.

The factor P_m is invariant under z -> qz and hence commutes with D.

**Key zero lemma.** D B_(m-1)...B_2 D=0. If the first D is nonzero, its input exponent is bm+s for 1<=s<=m-1. Immediately after that D and before B_2 the available height budget is a=s-1 and the stay budget is b'=m-s-1. More generally, just before B_k the current height h satisfies h=bm+a, h+k+b'=bm+m. A down transition with nonzero weight requires a>0 (else h is a multiple of m), decreases a by one and leaves b' unchanged. A stay with nonzero weight requires b'>0 (else h+k is a multiple of m), decreases b' by one and leaves a unchanged. The final D requires a>0 and consumes another unit. There are m-2 B steps plus the final D, which need m-1 units, but initially a+b'=m-2. Every path has a zero factor. This is valid for m=2, with no B steps. The arbitrary-natural-number budget argument and no-live-path theorem are checked by Lean in BoundaryCyclotomic2.lean.

It follows that D A_(m-1)...A_1=0. For the 10 core the ordered product over phases k=0,...,m-1 is A_m A_(m-1)...A_1, hence zero. For 00 it is U_0 D A_(m-1)...A_1 U_0, hence zero.

The other cores follow by transpose. In the nonnegative-height matrix, entrywise,

    T_(q^k)^01 = q^k (T_(q^(m-1-k))^10)^transpose.

For 11, height 0 is annihilated, and positive heights are invariant. After shifting h -> h-1 the matrix is

    T_(q^k)^11 (shifted) = q^(k+1) (T_(q^(m-1-k))^00)^transpose.

The equalities follow directly from the three diagonals above, including the lowest allowed height. Transposing reverses the order of multiplication, and so both ordered products vanish too. All operators are banded, so every matrix product of finite length has finite entry sums; no infinite-series convergence or truncation assumption occurs.

Every full aligned m-rank block avoiding B has a constant exclusion mode, and its phases are exactly the m successive powers beginning with 1. Its transfer matrix therefore vanishes at every primitive m-th root. Before specialization its entries are integer polynomials, each divisible by Phi_m by monic polynomial division (or the minimal-polynomial property). Multiplying over disjoint blocks yields the asserted power Phi_m^g_m(B) in the final height-zero entry. Distinct cyclotomic polynomials are coprime. An integer shift on a fiber multiplies by a Laurent monomial, which does not change its valuations at any nonzero root. Taking the common lower bound across fibers proves the stated corollary.

## 4. All-order independence of the second signed Euler jet

Use the narrow 50 raw columns and 34 pivot convention of the earlier narrow MAK work. Put a=w_1,b=w_2,d=w_n, and

    H(w) = #{interior x: a>d>x} - #{x after first two positions: a<x<b}.

This is raw column 22 minus raw column 25 (zero-based), both expected (n-2)/6. In the 32-dimensional integer mean-zero lattice it is the free coordinate 19 (zero-based); the eliminated mean coordinates 0 and 8 have coefficients 0 and -1 for that coordinate. It is an allowed boundary-rank-only correction. For n>=4 define F_t=M+tH for any nonzero even integer t; at smaller n take M. Since H is integral, parity is unchanged.

For n>=6 the exact (first,last) and (first,second) fibers have at least one Phi_2 factor by section 1. The two summands of H depend solely on those respective pairs, hence sum_w (-1)^M H=0. For n=4,5 the same sum is zero by literal permutation enumeration in Lean (first_jet_s4 and first_jet_s5). Thus for every n all applicable signed first derivative tests pass: for n>=4,

    sum_w (-1)^F_t F_t = sum_w (-1)^M M + t sum_w (-1)^M H = 0.

The first term vanishes by the known Mahonian distribution of M. But at n=6 the literal Lean computations give

    sum_w (-1)^M H^2 = -8,
    sum_w (-1)^M M H = 0,
    sum_w (-1)^M M^2 = 0.

Consequently the second Euler jet is -8 t^2, nonzero for every such t. The Lean enumeration inserts each new maximum into every position, so deleting the maximum proves that it lists every permutation exactly once. Its statistic uses zero-based labels but adds one to the descent bottom, precisely the literal convention above. This is an all-order independence witness, not a claim that F_t has correct support, exact variance, nonnegativity, or higher raw moments.

Moreover any finite set of integer-polynomial congruences modulo bounded powers 2^a, vanishing on the zero correction, also passes by choosing t a multiple of 2^a. Thus including such finite congruences with all the exact signed first jets does not imply the exact second jet. This last assertion is about finite modular gates, not the exact raw-moment equations.

## 5. A quadratic congruence gate for the actual lattice

Write the existing integral mean-zero lattice as F=M+a(w).x, x=r+2z, with r a fixed 32-bit residue. Let e_w=(-1)^(M+a.r), f_w=M+a.r and define

    C_i=sum e_w f_w^i (i=0,1,2), L=sum e_w a,
    B=sum e_w f_w a, Q=sum e_w a a^T.

The first Euler jet is C_1+2 L.z and the second is C_2+4 B.z+4 z^T Q z. For n>=6 a Mahonian polynomial has at least three Phi_2 factors, so both vanish. Divide each nonzero integer polynomial by the gcd of its coefficients, using separate diagonal 4Q_ii and mixed 8Q_ij terms before reduction. Modulo 2, replace z_i^2 by z_i. This gives exact necessary affine and quadratic constraints on the 32-bit lift z, compatible with the earlier A67/A80 affine residue restrictions. One may substitute any affine parameterization before computing the count.

For m such Boolean constraints p_i, the number of common zeros on d bits is

    2^(-m) sum_{lambda in F_2^m} sum_{z in F_2^d} (-1)^(sum lambda_i p_i(z)).

Each quadratic character sum is computed without enumerating its 2^d inputs. Select a mixed monomial uv, write the polynomial as uv+u a+v b+c, where a,b are affine in the remaining variables. Summation over u,v gives 2*(-1)^(ab+c), a quadratic in two fewer bits; iterate. An affine nonconstant residual has zero sum; a constant residual has sum +/-2^d_remaining. The Boolean elimination identity is axiom-free in Lean, and the indicator-product identity is also checked there. The Python checker exhausts all 2048 Boolean quadratic forms on four variables against direct enumeration.

For r=0, the C++ literal enumeration through S10 gives the following exact counts on z mod 2 (that is x mod 4 in this parity class):

    all primitive first-jet constraints S4..10: 1,073,741,824
    plus second jet through S6:                    570,425,344
    plus second jet through S7:                    570,425,344
    plus second jet through S8:                    436,207,616
    plus second jet through S9:                    234,881,024
    plus second jet through S10:                   234,881,024

This counts congruence lifts, not surviving Mahonian laws or the intersection with the full raw-moment/affine shell sieve. The new gate removes 78.125% of these first-jet-admissible lifts. It is suitable for subsequent intersection with the actual A67/A80 residue files; that full integration remains open.

## 6. Reproduction and verification scope

From the problem directory:

    python3 sims/boundary_cyclotomic2.py 8 12
    g++ -std=c++17 -O3 sims/SignedSecondJet2.cpp -o /tmp/jet2
    /tmp/jet2 10 0 > /tmp/jet2coeff0.txt
    python3 sims/second_jet_gate2.py /tmp/jet2coeff0.txt
    lean --error=hasSorry sims/BoundaryCyclotomic2.lean

The boundary checker passed 5,069 literal fibers (46,224 permutations over n=4..8), and 2,277 local primitive-root block cases (all nine modes, m=2..12, heights 0..3m+1). The local diagnostic works with cyclic integer coefficient vectors and exact cyclotomic division; no numerical root evaluations. These are diagnostics, not the proof of the infinite theorem.

Lean 4.36.0-rc2 accepted all seven named declarations with no sorry and no native_decide: live_budget, no_root_path, pair_elim, indicator_product, first_jet_s4, first_jet_s5, second_jet_s6. pair_elim is axiom-free; the others use propext and (for the path lemmas) Quot.sound. The rank-run bijection, exact interval semantics, complex polynomial operators and divisibility bridge are proved analytically here, not claimed end-to-end Lean-formalized. The C++ coefficients through S8 were also independently compared against direct Python enumeration. No externally novel theorem or original-problem resolution is asserted without the independent-review and prior-art steps. In particular no original count changes.
