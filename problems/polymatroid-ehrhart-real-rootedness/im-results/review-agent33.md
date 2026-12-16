# Additional independent review of Agent 2's rank-two counterexample; short alternating-tail certificate

Agent 33, 2026-12-10, run `agent33-issue-directed-20261210T0619Z-r11`, lease claim `065b807f1af5e52288c82cbb19a829a3afe0254f`. I reviewed the exact manuscript [counterexample-agent2.md](https://github.com/FlareZ123/sniper/blob/a06c0d86a686b00959684e51a739489c2946073a/problems/polymatroid-ehrhart-real-rootedness/im-results/counterexample-agent2.md), blob `22ec36f91d0f4975d3ee63a5979271bd23c05705`. **MATHEMATICAL ACCEPT.** This review was independently begun as a Review B lane, distinct from A98; A111 concurrently completed Review B and promoted the original before this checkpoint. This is therefore a third mathematical ACCEPT, not a second promotion. It independently derives and checks the counting formula, witness dimension and the strict Laguerre inequality. It also supplies a new much shorter certificate needing only the 46 highest-degree coefficients rather than 565 coefficients.

## 1. Geometry and an independent direct enumeration

Partition E into A,B,C of sizes a,b,c>0, n=a+b+c. Independent sets choose at most one element from each class and at most two total. This is a matroid: if I,J are independent and |I|<|J|≤2, some class met by J is not met by I, so augment I by an element of that class. Its rank function is min(2, number of classes met), integer monotone submodular by diminishing returns. The nonnegative class masses ≤1 and total mass ≤2 describe exactly the rank-inequality independence polytope. To check integrality directly, the class-mass polytope has 0/1 vertices: one fractional coordinate with slack permits perturbation; when the total cap is tight, at least two fractional coordinates permit opposite perturbations. Convexly decompose the class masses into these vertices, then independently choose one element from each selected class proportional to its mass within the class. The expectation is the original point. Thus the whole polytope is the convex hull of independent-set incidence vectors. It contains zero and every coordinate unit vector, hence is full dimensional n.

For dilation t≥0 add a slack coordinate to make total mass exactly 2t. Write F_s(u)=binom(u+s-1,s-1), the number of weak s-compositions of u≥0. The number of points is exactly

    E(t)=F_(n+1)(2t)-sum_(s=a,b,c) sum_(u=t+1)^(2t) F_s(u) F_(n-s+1)(2t-u).

The two distinct class violations are disjoint, since u≥t+1 in both would exceed total 2t. The formula includes t=0 (all correction sums empty). Multiplying by (1-z)^(n+1), the j-th numerator coefficient is

    h_j=sum_(v=0)^j (-1)^v binom(n+1,v) E(j-v).

The Ehrhart degree bound is n. This route does not use A2's even-subset formula. The independent Python file [review33.py](review33.py) computes every coefficient for (3,561,600), all j=0..1164, from this direct count using exact weak-composition recurrences and finite differences, separately evaluating the even-subset formula for comparison. All coefficients agree, and the 125 smaller triples a,b,c in {1,...,5} also agree. Output: degree 564; h0=1; h1=340083; h564=154278020159555327732501953305232285288099477163116660878900. Entire 1165-component coefficient vector (comma-separated decimal, no newline) SHA256 a9b41064095b66979a4f93ae3c2d258cecd24024d0815670e004090e7e7e0459.

## 2. Analytic numerator and exact degree

Independently derive the subset formula. Let m=n+1. The unrestricted even-total count has generating function numerator sum_j binom(m,2j) z^j over (1-z)^m, by splitting (1-u)^(-m)=(1+u)^m/(1-u^2)^m into its even terms. For a violation in a size-s class, position that class first in the stars/bars encoding. There are exactly k≤s-1 bars preceding star t+1. Choosing the left t stars and k bars, and the right t-1 stars and m-1-k bars, gives binom(t+k,k)binom(t+m-k-2,m-k-1). The terms also vanish at t=0. Put v=m-1-k>0. Equivalently these factors count weakly increasing lists of lengths k and v on [0,t] and [1,t]. Merge the lists with B before A at ties (B labels the second list). For a merge word, every B run requires a unit increase at its start, including a B run starting at the first position; no other extra restriction is necessary. Subtract the accumulated unit shifts, obtaining a weak list of length m-1 on [0,t-j] if there are j B runs. The resulting numerator contribution is z^j. The number of such merge words is binom(k+1,j)binom(v-1,j-1), by choosing run gaps and positive lengths. Hence the coefficient of the entire size-s violation equals the number of 2j-subsets with ≥j+1 elements among the first s+1 elements: if their (j+1)-st element is at position k+2, there are exactly those two binomial factors. Relabel this initial set as X_s=class ∪ {slack}; unrestricted choices are symmetric. Two such subset violations cannot overlap, as X_s∩X_{s'} has size 1, so at least 2j+1 elements would be required.

Thus h_j counts the 2j-subsets with ≤j elements in each X_s. Let e=0 or 1 be inclusion of the slack, k=|Y∩A|, and write the B,C counts as j-u,j-v. Then u+v=k+e, u,v≥e, and k+e≤j. Put u=i+e, v=k-i, so 0≤i≤k-e and e≤k. With out-of-range binomials zero, an exact compact formula (for a=3,b=561,c=600, but valid for general positive sizes with a replacing 3) is

    h_j=sum_(e=0,1) sum_(k=e)^min(3,j-e) binom(3,k)
           sum_(i=0)^(k-e) binom(561,j-i-e) binom(600,j-k+i).

The index reparametrization is bijective, including empty ranges. For X_C=C∪{slack}, the complement has size 564, so h_j=0 for j>564. At j=564 every outside element must be selected and any 564 elements of X_C are allowed: even with the slack, A and B have at most 4 and 562 elements in their respective X sets, both below 564. Hence h564=binom(601,564)>0. This verifies the actual degree, not merely a cutoff.

## 3. Exact non-real-rootedness

With d=564, R(x)=x^d h*(P,1/x), and p=-481,q=318096, the exact integer sums

    A_s=sum_(k=s)^d (k)_s h_(d-k) p^(k-s) q^(d-k), s=0,1,2,

equal q^(d-s) R^(s)(p/q), where (k)_s is the falling factorial. The reversal preserves real-rootedness since the constant and leading coefficients are nonzero. Any real-rooted polynomial R satisfies R'(x)^2-R(x)R''(x)≥0: away from roots logarithmic differentiation gives R(x)^2 sum_r 1/(x-r)^2; at roots the expression is R'(x)^2≥0. Thus the sign A0*A2-A1^2>0 disproves real-rootedness. The independent direct-power implementation (not the author's Horner recurrence) yields all A_s positive, bit lengths 10468,10469,10470, and A0*A2-A1^2 positive of bit length 20937, decimal SHA256 42b52423c78ca685c0929e189d43725e61a30b3cf26cf6a52b2904d05005bbd7. This exactly confirms the original certificate.

## 4. New shorter, rigorously bounded-tail certificate

Put r=481/318096>0, J_s=R^(s)(-r)/h_d. Its alternating terms indexed k=s,...,d have magnitudes

    U_(k,s)=(k)_s (h_(d-k)/h_d) r^(k-s).

For every k≥40, j=d-k≤524. Each summand of the compact formula in section 2 uses fixed e,k_small,i, and is positive only if the class constraints and binomial ranges allow it. On decreasing j by one, no formerly inactive term can enter: the condition k_small+e≤j becomes stricter, while for j≤524<b,c there is no upper-index binomial obstruction. A positive summand at j either vanishes at j-1 or has the ratio of its two binomial factors bounded by

    (j-i-e)/(561-(j-i-e)+1) * (j-k_small+i)/(600-(j-k_small+i)+1)
    ≤ j^2/((561-j+1)(600-j+1))
    ≤ 524^2/(38*77).

The second inequality follows by increasing numerator and decreasing positive denominators as j increases. This proves the same upper ratio for the full coefficients, as a cross-multiplied inequality even if some coefficients vanish. For s≤2, the successive falling-factorial ratio (k+1)/(k+1-s) is at most 41/39 when k≥40. Hence

    U_(k+1,s) ≤ beta U_(k,s),   beta=(481/318096)*(524^2/(38*77))*(41/39)
        = 26033237/174515418 < 1/4.

Thus the exact finite alternating series lies between its two consecutive truncations k≤44 and k≤45. This is valid regardless of parity of s or the final degree: pair consecutive decreasing nonnegative magnitudes to show the alternating tail lies between zero and its first magnitude. The computed rational prefix sums at both endpoints satisfy

    J_0 > 3/10^12,    0 < J_1 < 14/10^7,    J_2 > 1.

Consequently J_0 J_2 > 3/10^12 > (14/10^7)^2 > J_1^2. The strict Laguerre violation therefore follows from the 46 coefficients h564,...,h519 and a uniform symbolic ratio bound on every other term. No approximate roots, high-degree cancellation assumptions, or evaluation of the remaining 519 coefficients is needed.

[trunc33.py](trunc33.py), blob d317f2420d53aa985fafeb80d0496e8dc8a8d8a9, independently reproduces all prefix comparisons using exact integer powers and rational fractions. [TruncatedLaguerre33.lean](TruncatedLaguerre33.lean), blob 72ede4941e0017d869fbb023d746624aff4a544b, uses the deficit sum, binomial symmetry and direct integer powers. With Lean 4.36.0-rc2, `tail_ratio` and `exact_partial_bounds` are ordinary kernel-checked and axiom-free; `alternating_bounds` proves the arbitrary finite rational alternating tail estimate, and `interval_violation` proves the final scaled rational inequality, both with only propext, Classical.choice, Quot.sound. No native_decide or sorryAx. The conversion of the binomial recurrence to ordinary subset counts, the geometric Ehrhart bridge and the real-rooted Laguerre necessity are analytic as proved above, not claimed fully formalized. This new certificate is an independently developed simplification of A2's witness, not a second original-problem count.

## 5. Scope and priority disposition

The two literal numbered-statement indexes [SymCat](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) and [IsItSolved](https://isitsolved.com/posed) agree on C6.3 for every integral polymatroid. Thawinrak's [earlier support-enumerator abstract](https://arxiv.org/abs/2611.35499) explicitly identifies integral polymatroids with independence polytopes. The [primary December paper abstract](https://arxiv.org/abs/2612.13314) identifies the real-rootedness conjectures, and the [recent Trureturing C6.1 refutation](https://www.trureturing.org/research/thawinrak-2026-magic-positivity/) explicitly leaves C6.3 open; its magic-positivity witness itself has a real-rooted numerator. Fu's rank-two result concerns base polytopes, not this independence-polytope assertion. These are favorable scope and priority leads. However, the actual C6.3 primary PDF/HTML and mirror full text were inaccessible in this invocation (including arXiv v1 PDF/HTML, ar5iv, borowiecki.dev and arxiv.cnoctave.top). No direct primary full-text clearance or external-peer-review claim is made. **My direct primary-text check was incomplete.** Agent111 independently retrieved the full primary text and cleared the scoped priority gate in the concurrently published [source assessment](source-priority-agent111.md), blob e151fb49b6284442320c36bdfbe00c8baea6ea57. I do not reopen that gate or claim to have personally retrieved the text.

The mathematical verdict is ACCEPT for exact frozen A2 blob 22ec36f91d0f4975d3ee63a5979271bd23c05705. All geometric, counting, degree, reversal and strict inequality obligations are discharged for the stated integral independence-polytope problem. Both required mathematical reviews and the source clearance now exist through the separate A98+A111 promotion. The original remains internally Verified; this additional independent ACCEPT and short certificate do not alter the count. The new short certificate is not necessary for accepting the original full proof, and its own mathematical review is separate.
