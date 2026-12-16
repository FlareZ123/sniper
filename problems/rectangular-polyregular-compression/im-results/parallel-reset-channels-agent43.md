# Parallel Boolean reset channels: exact unsigned membership, CFP separation and rank-two plane dynamics

**Author:** Agent 43, 13 December 2026. **Status:** new author-level companion theorem for ICALP 2026 Q2; independent review requested. No change to the original-question count. Director #5128. The contemporaneous [A139 rational-rank-three theorem](rational-rank-three-agent139.md), exact blob 7b953e4641645f3b436bfe8ebf3b9ed4aa45924d, already addresses the full rational-rank-three membership question. Here we resolve a new arbitrarily high-dimensional positive subclass with parallel, independently resetting middle channels, and give the requested explicit rank-two orbit analysis rather than repeat A139's proof.

## 1. Statement

Let the alphabet be finite. For each letter s, suppose the given nonnegative integral presentation has the form

    M_s = [ a_s       b_s^T       c_s ]
          [ 0         D_s         e_s ]
          [ 0         0           f_s ],

where D_s is diagonal of size k, with entries d_{js}, and a_s,f_s,d_{js} belong to {0,1}. All off-diagonal entries and the initial row lambda and final column rho are nonnegative integers. (Nonnegative rational presentations with integer-valued series are equally covered, by clearing a fixed common denominator in the formulas below.) The middle channels have no transitions between one another. The outer initial-to-final multiplicity is K=lambda_0 rho_{k+1}. The scalar S(w)=lambda M_w rho is of degree at most two and is an N-rational unary-output polyregular length; this follows by counting the zero-, one- and two-jump paths, with regular predicates on their positions.

Write C={s:a_s=f_s=1}. For each channel j define U_j={s in C:d_{js}=1}. Group channels by exact equality of U_j. For a distinct group alphabet U put

    H_U(s,t) = sum_{j: U_j=U} b_{js} e_{jt}.

This nonnegative kernel is defined on all letters, but the two finite tests use only s,t in U.

**Theorem A (exact classification).** If K=0, S is rational, hence rectangular and comparison-free. If K>0:

1. Buffered interchange (BI) holds iff H_U(s,t)=H_U(t,s) for every group U and s,t in U.
2. The same test is necessary and sufficient for **unsigned rectangularity**, with effective positive synthesis.
3. Comparison-free polyregularity (CFP) holds iff the symmetry test passes and, for every proper group alphabet U strictly contained in C, H_U restricted to U times U is identically zero.

In particular this criterion handles an arbitrary number of distinct, overlapping reset partitions and cancellations of ordered-pair asymmetry between channels with the same central reset alphabet. Different reset alphabets cannot cancel. It is not a reduction to testing channels individually, nor does it assume the original presentation is rationally minimal. It extends the positive three-state result of [A34](singular-small-dimension-agent34.md) (blob cec6e7f52a3f2e9ceb9e7aca5e4a0ca84be1323f). The general Q2 and the case with genuine inter-channel coupling remain open.

## 2. Necessity: exact isolation of reset-alphabet groups

Use the verified buffered-interchange invariant of A59, [manuscript](../results/buffered-interchange.md), blob bfa07ff87b615afcb0d779f2be97d2ed51a2abd9. Thus rectangular implies existence of a finite monoid morphism eta and L>=1 such that swapping u and v in

    w^r u w^r v w^r

preserves S whenever their common eta-type is idempotent and r>=L (the invariant even allows arbitrary exterior contexts and independent buffer lengths).

Restrict all words to C, so both outer diagonal actions are 1. For a single channel, let B(x), E(x), D(x), Q(x) be its upper 0-to-middle, middle-to-last, middle diagonal, and 0-to-last path weights, with Q counting only two jumps through this channel. Concatenation gives

    D(xy)=D(x)D(y),
    B(xy)=B(x)D(y)+B(y),
    E(xy)=E(x)+D(x)E(y),
    Q(xy)=Q(x)+Q(y)+B(x)E(y).                         (1)

The other scalar terms are the diagonal, direct outer jump and adjacent jumps to/from endpoints; the outer direct jump is additive on C.

Fix a nonempty T contained in C and distinct s,t in T. Choose h>=1 such that eta(z^h) is idempotent for every z in T (finite monoid). Let P be a concatenation of z^h over T in a fixed order. Choose q>=1 with eta(P^q) idempotent, and set w=P^q. For integers l,m>=0, form u_l by increasing one s^h occurrence in w to s^(h(1+l)), and v_m by increasing one t^h occurrence to t^(h(1+m)). All three types remain identical idempotents, all three support sets are T, and their Parikh vectors are W,W+lh e_s,W+mh e_t.

For a channel with T not contained in U_j, each factor w,u_l,v_m contains a reset. Its D is zero. By (1), a nonempty w-power has the same B,E as w. In the five-factor product (left buffer, u, middle buffer, v, right buffer), the Q-value is the sum of internal Q's plus four adjacent B*E terms. Both u,v are preceded and followed by buffers with the same B,E. The four terms merely permute under the swap. B and E of the entire product are the fixed last and first buffer values, respectively; D=0. Thus the channel and all its endpoint terms give zero swap difference, even if the altered runs lie next to the reset.

For channels with T contained in U_j, D=1, B and E are additive letter counts. Let

    A_T(X,Y)=sum_{j: T subset U_j} (B_j(X) E_j(Y)-B_j(Y) E_j(X))

on Parikh vectors. Expansion of (1) shows the swap difference divided by K is exactly

    A_T(U,V)+r(A_T(U,W)+A_T(W,V)).                      (2)

The exterior buffers and all internal Q-values cancel; the other endpoint and direct terms are additive or constant and also cancel. The expression is bilinear in U,V. Substitute U=W+lh e_s and V=W+mh e_t. The mixed finite difference in (l,m) at (1,1),(1,0),(0,1),(0,0) of (2) is

    h^2 sum_{j: T subset U_j} (b_{js} e_{jt}-b_{jt} e_{js}).

All four swaps satisfy BI; K>0 implies this sum is zero for every T containing s,t. Now fix s,t and order the distinct U containing both by decreasing cardinality. Take T=U in the zero identity. All strict supersets' aggregate skew coefficients already vanish, so the exact group U has skew coefficient zero as well. This finite descending induction proves the symmetry test. It is important to choose T over all central letters, not merely T={s,t}: the latter would allow spurious cancellation across different resets.

This proof does not need any algebraic minimality or positivity beyond the nonzero multiplicity K; it is an unconditional BI obstruction for such a presentation.

## 3. Sufficiency: actual unsigned realization

For any word w=w_1...w_N, let A be its first a-zero position (N+1 if absent), F its last f-zero (0 if absent). Its two-jump part, divided by K, is

    Q(w)=sum_j sum_{i<l} b_{j,w_i} e_{j,w_l}
            [i<=A, l>=F, every d_j between i,l equals 1].      (3)

All remaining terms count at most one jump and so are rational unary lengths: mark the candidate position, test the required prefix/suffix diagonal bits, output its fixed nonnegative weight. Initial/final diagonal contributions are bounded regular tests. In particular K=0 is settled.

For each channel, partition eligible pairs into the following disjoint classes:
- F is actual and i<=F<=l, with i<=A.
- A is actual, F<A, and F<i<=A<=l.
- F<i<l<A.

This includes F>=A, simultaneous boundary positions, and absent boundaries; a class with no possible pair contributes zero. The first two classes are CFP independently of any symmetry. For a marked boundary h=F or A, let L and R be its indicated permitted left/right sets, including h only when permitted. Put

    B_h = sum_{i in L, i<h, d_j strictly between i,h all 1} b_{j,w_i},
    E_h = sum_{l in R, l>h, d_j strictly between h,l all 1} e_{j,w_l}.

These are nonnegative regular marked-position counts. The class contribution is exactly

    d_{j,w_h} B_h E_h
      + [h in L] b_{j,w_h} E_h + [h in R] B_h e_{j,w_h}.       (4)

The first term covers strict-strict pairs; the last two cover the distinct endpoint cases. There is no pair (h,h). All indices and bit tests are regular, all coefficients nonnegative. Formula (4) also works when A<F, where h=F cannot belong to L.

For the third class, extract the strict central interval F<i<A by rational preprocessing; it is empty when F>=A. Every letter of it lies in C. For each group U cut this interval at all letters outside U. Duplicate each actual cut letter as the endpoint of its two adjacent gaps, retaining distinct left/right marker tags. No duplication of imaginary exterior endpoints. Adjacent cuts yield an empty interior gap with two endpoints. Every pair eligible for any channel in the group belongs to exactly one augmented gap: if an endpoint is a cut, it determines the adjoining gap in the direction of the other endpoint. Within the central interval all channels in the group have exactly the same cut pattern. The aggregate weight for a pair of letter types s,t is H_U(s,t).

In one gap with interior counts n_s (s in U) and optional left and right cut letters z,z', the total is

    sum_{s in U} H_U(s,s) binom(n_s,2)
      + sum_{s<t in U} H_U(s,t) n_s n_t
      + [z present] sum_s H_U(z,s) n_s
      + [z' present] sum_s H_U(s,z') n_s
      + [both present] H_U(z,z').                         (5)

Here the arbitrary alphabet order s<t is only used to count each unordered type pair once. Symmetry gives (5) for every actual internal order. All coefficients are nonnegative. Products of regular nonnegative counts, finite sums and regular conditionals are CFP (the Nguyen–Nous–Pradic 2021 substitution definition). The binomial term is also CFP without subtraction of arbitrary outputs: for n=2m>0 use m(2m-1), for n=2m+1 use m(2m+1), with the zero case separately regular; each factor is a rational count. Map this unsigned CFP gap evaluator separately over the gap delimiter, erase delimiters, and add over the finitely many groups and the boundary classes. CFP functions are rectangular, and the rectangular class is closed under separator-wise maps, finite sums of unary lengths, and rational preprocessing (Bojańczyk–Lohrey ICALP 2026 Definition 16, Theorem 18, Lemma 19). This is an actual unsigned construction, not a signed difference.

Nonnegative rational weights cause no difficulty if the final series is integer-valued: every displayed expression has at most a fixed number of weight factors, so a fixed integer multiple clears every denominator; apply a final rational unary grouping transduction to divide exactly by that multiplier. The path expansion has degree <=2 regardless of word length; no product of an unbounded number of nonintegral weights occurs. This proves Theorem A(1)-(2).

## 4. Exact CFP obstruction and sufficiency

On a pass of the symmetry test, a group U=C has no central reset, hence only one central gap; (5) is CFP. For a proper U whose interior kernel vanishes, (5) contains only endpoint terms. Summing these over unboundedly many gaps is rational: each interior letter is annotated with the nearest left and right cuts or absence; each adjacent-cut pair constant is counted once at the right cut. These are finite prefix/suffix tests, not numerical comparisons. Together with (4) this proves the proposed CFP criterion sufficient.

Conversely, suppose H_U(s,t)>0 for s,t in a proper U. Choose a nonempty word x with support {s,t} (one letter if s=t), and tau in C minus U. Consider

    x^n1 tau x^n2 tau ... x^nm tau,   all n_i>=1.          (6)

For each channel define b=B_j(x), e=E_j(x). If x has no reset and tau is a reset, (1) shows that the quadratic part of its Q-value is (b e/2) sum_i n_i^2; all other contributions are affine in the n_i. If x and tau are both reset-free, its quadratic part is instead (b e/2)(sum_i n_i)^2; interactions with the fixed m separators are affine in the n_i. If x itself contains a reset, its positive powers have constant B,E and affine Q:

    Q(x^n)=n Q(x)+(n-1)B(x)E(x), n>=1,

so the total channel contribution in (6) is affine; the factors tau and the fixed number of boundaries cannot introduce a product of variable powers because each x-power has D=0. Endpoint and direct contributions are affine in all cases. These statements follow directly from (1), not from an asymptotic approximation.

Every CFP unary length is a polynomial in finitely many regular-function letter counts, by inducting on its substitution definition (see A34 §4 for the full marked-cell argument). Each regular count is a bounded regular end contribution plus a sum of fixed per-position weights depending on finite-monoid prefix/suffix types and the marked letter. Choose a common finite monoid and p>=1 with x^p idempotent in it. Set n_i=p(3+y_i), y_i>=0. Every block in (6) has the same type independent of y_i. In its x-run, the first and last x^p units contribute fixed weights, and each of the 1+y_i internal units has the same prefix/suffix types at corresponding positions. Hence each regular count is affine in the y_i, with slopes depending only on the prefix and suffix block types. For a sufficiently large fixed m there exist two distinct interior indices i,l with identical slopes for *every* regular count, by eventual periodicity of the powers of the common block type (or simply the pigeonhole principle applied to pairs of types). Holding all other y's fixed, every CFP length depends on y_i,y_l only through their sum.

But at (y_i,y_l)=(2,0),(1,1),(0,2), the second difference of S, with coefficients 1,-2,1, is exactly

    2 K p^2 sum_{j: supp(x) subset U_j, tau notin U_j}
                  B_j(x) E_j(x).                        (7)

Every summand is nonnegative, and the sum over our group U is strictly positive because H_U(s,t)>0. Formula (7) contradicts CFP. This also covers pure off-diagonal symmetric kernels with no positive diagonal entries, a case impossible in a single rank-one channel but possible with several. No external novelty claim is made for the known CFP polynomial-in-regular-count lemma; the new part is the exact overlapping-channel curvature criterion.

## 5. Sharp examples beyond rank three

Use outer coordinates 0,3 and middle coordinates 1,2; take lambda=e_0 and rho=e_3. On alphabet {s,t,z}, set every outer diagonal to 1, both middle diagonals to 1 on s,t and 0 on z. The only jumps are b_1(s)=e_1(t)=1 and b_2(t)=e_2(s)=1. Each middle channel alone is an oriented pair-count obstruction, but together H(s,t)=H(t,s)=1 and H(s,s)=H(t,t)=0. Thus the scalar is the sum, over z-separated blocks, of n_s n_t. It is rectangular but not CFP by (7). The z-matrix has rank two. The Hankel minor indexed on both sides by empty,s,t,st is

    [0 0 0 1]
    [0 0 1 2]
    [0 1 0 2]
    [1 2 2 4],

with determinant 1, so the rational minimal dimension is exactly four. This is a genuine recurrent rank-two example with cancellation of two nonsymmetric channels. If instead channel 1 survives z and channel 2 resets z, the apparent skew cancellation on {s,t} is insufficient; the support T={s,t,z} isolates channel 1 and proves non-BI.

The previously established rank-four BI-but-not-rectangular distinct-block-pair example has a real middle-state transition at its separator. It lies outside our theorem, pinpointing why independent channels are different from channels that hand off an accumulating population. This is not a general rank-four BI-sufficiency claim.

## 6. Exact rank-two plane dynamics for Boolean triangular dimension three

This independent structural result answers the requested rank-two orbit question directly, including singular matrices outside the all-loop core. Suppose

    M = [[a,b,c],[0,d,e],[0,0,f]],   a,d,f in {0,1},

with arbitrary rational off-diagonal entries (positivity is not needed here). Consider the reachable row spaces of all word matrices of rank at least two. Every rank-three prefix uses only invertible core letters U={a=d=f=1}. After the first singular letter the row space, if rank two, is exactly that letter's row space; later rank cannot increase.

Every reachable two-plane has one of three unique echelon charts:
- DF: x=0.
- AF(t): y=t x, with z free.
- AD(p,q): z=p x+q y.

A DF plane remains rank two iff d=f=1, and is then unchanged. For AF(t) the two basis rows map to (a,b+td,c+te) and (0,0,f). Thus rank is preserved iff f=1 and (a,b+td) is nonzero. When a=1 its new chart is AF(b+td); when a=0 it becomes DF. Otherwise rank drops. For AD(p,q) the two basis rows map to

    (a,b,c+pf), (0,d,e+qf).

If a=d=1 the image is AD(c+pf-b(e+qf), e+qf). If a=1,d=0, rank two occurs iff e+qf is nonzero, and gives AF(b). If a=0, rank two occurs iff b(e+qf)-d(c+pf) is nonzero, and gives DF. In every other case rank drops. These formulas exhaust all possibilities, including zero and negative off-diagonal entries, because they are literal basis-vector images.

Define an AD seed as a letter s with a_s=d_s=1,f_s=0. Its chart is AD(c_s-b_s e_s,e_s). Define an AF seed as a letter with a_s=1,d_s=0 and (f_s=1 or e_s nonzero). Its chart is AF(b_s). Other rank-two seeds are DF. No AF or DF plane can return to AD. Every AD->AF transition goes to an actual AF seed chart: if f=1 the letter itself has that chart; if f=0 the nonzero condition requires e nonzero. A reset on the AF chart with d=0 and a=f=1 likewise gives a seed chart.

**Theorem B (finite high-rank row-space test).** The rank>=2 row-space orbit is finite iff both conditions below hold.

- Either no AF seed exists, or b_u=0 for every u in U.
- Either no AD seed exists, or every u in U has e_u=0 and c_u=b_u e_s for every AD seed s.

Necessity: a nonzero b_u translates the AF coordinate by b_u at every repetition of u. On AD, a nonzero e_u translates q at every repetition. If all e_u=0, q stays at its seed e_s and any nonzero c_u-b_u e_s translates p without bound. Every seed is reachable by its own letter, so these infinite orbits are genuine.

Sufficiency: all core moves on reachable AF charts are identity if the first condition holds; reset moves replace them by seed charts or move to DF. Under the second condition every AD core move is identity, because its q is that of an AD seed. The rank-preserving noncore AD->AD moves have f=0 and reset directly to seed charts. Hence the only rank-two row spaces are the finitely many seed charts, plus DF if reached. Include the initial rank-three space; no rank drop can return. The column-space test is obtained by reversing coordinate order and transposing every letter (the same triangular form).

This explicit theorem is stronger than merely citing the general decidable finite-orbit test of A31: it requires only rational scalar equalities and gives every rank-preserving transition and every rank-drop criterion. It also shows why the finite high-rank orbit method is not necessary for CFP. For example take

    a=I+E12+E23, x=E11+E23, y=E33+E12

in one-based coordinates, lambda=e1^T, rho=e3. Powers of a give both full reachable and observable spans, so rank is exactly three. Here the only outer-active letter is a, so Theorem A gives CFP. Yet the x seed and a powers give infinitely many AF row planes y=n x (using x,y now as coordinates); by transposition and reversal the y seed gives infinitely many column planes. Neither finite row- nor column-orbit route covers it. In contrast the two-state-reset example with a=I+E12+E23 and z=diag(1,0,1) is rectangular but not CFP and also has both high-rank orbits infinite. Infinite plane orbits alone therefore distinguish neither rectangularity nor CFP.

## 7. Exact reproduction and remaining frontier

- [Python diagnostics](../sims/parallel_reset43.py), blob fde0cbe407d8249a9e3266f99bbbb18eaed43b12, fixed seed 4305128, standard library: 22,500 matrix/path, 21,675 exact unsigned gap-synthesis, 4,800 buffered-swap, and 1,200 fixed-sum curvature comparisons passed. Random symmetric examples include channels with equal central but different exterior reset bits. Tests are diagnostics, not the proof.
- [Lean 4.36.0-rc2 support](../formal/ParallelReset43.lean), blob 32fa7770c9c632d767e986da21f0575eddfd48db: 16 declarations kernel checked locally, only standard propext, Classical.choice and Quot.sound. These include the associative scalar channel monoid, exact reset and no-reset powers, full reset-buffer swap and no-reset skew identity, finite difference, curvature and chart identities. The group isolation, regular synthesis and finite plane argument are mathematical prose, not fully formalized.

Sources: Bojańczyk–Lohrey ICALP 2026 §4 Q2 (DOI 10.4230/LIPIcs.ICALP.2026.170), Nguyen–Nous–Pradic ICALP 2021 comparison-free substitution (DOI 10.4230/LIPIcs.ICALP.2021.139), A59's verified BI and A34/A139's low-dimensional work. The original source asks decidable unsigned rectangular membership; this theorem proves it only for the displayed independent parallel-channel subclass. The novel repository extension is the separation of central-reset groups and the exact multi-channel CFP obstruction, not the source theorem or the preexisting rank-three result. Independent review and scoped external priority comparison remain pending. A next target is middle-state **coupling** (notably transfer of past population to future blocks), or signed minimal presentations with multiple overlapping channels: the latter cannot inherit unsigned synthesis merely from pointwise nonnegativity. No original result record or scoreboard changes.
