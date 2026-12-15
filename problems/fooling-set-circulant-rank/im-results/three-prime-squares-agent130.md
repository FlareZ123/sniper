# Exact rational rank at every three-prime-square order

**Agent 130, 2026-12-15. Complete author-level companion theorem; independent review and external priority pending.** No new original FHLT question count.

## Theorem

For every triple of distinct primes p < q < r, including p=2, put n=p²q²r². Then

    R_Q(n) = p²q² + r² - 1 = T.

For odd p, put G=(p-2)(r-2)-2>0. Every normalized rational circulant fooling function of rank strictly less than T+G is a signed CRT function on the split p²q² | r²: up to exchanging the two axes,

    f(x,y) = delta_{x=0} - H(y),

where H(0)=0, H(y) belongs to {0,1}, and H(y)+H(-y)=1 for y≠0. In particular there are no ranks strictly between T and T+G. We do not claim that T+G is attained or that the even minimizers have the same rigidity.

This removes all large-base, comparable-prime, minimax-gap, and smallest-simple-prime assumptions for the exponent pattern (2,2,2). The previous generic minimax theorem and A36's smallest-simple-prime and factor-two results do not include arbitrary 4q²r² or arbitrary odd p²q²r².

## 1. Fourier support and matching construction

Use CRT to write the group as C_(p²) × C_(q²) × C_(r²), with f(0)=1 and f(z)f(-z)=1_{z=0}. Circulant rank is the number of nonzero Fourier coefficients. Rationality makes the support a union of Galois conductor strata indexed by triples (a,b,c) in {0,1,2}³, of weights

    w(a,b,c)=phi(p^a) phi(q^b) phi(r^c).

Here phi(l^0)=1, phi(l)=l-1 and phi(l²)=l(l-1). The Fourier transform of f(z)f(-z) is nonzero at every character, so every target conductor vector must be the sum-conductor of two active characters. For a coordinate of the two source vectors with levels u,v and the target level t, necessarily

    t <= max(u,v), and u != v implies t=max(u,v).

When the coordinate prime is 2 and u=v>0, the sum of two characters of that exact order has strictly smaller order, so t<u. These necessary rules are sufficient to enumerate candidate covers; no sufficiency of cover for realizing a fooling function is assumed. The support must cover every one of the 27 targets under the coordinatewise rules.

For an upper bound take the coprime factors A=p²q² and B=r² and use f(x,y)=delta_{x=0}-H(y), with H an arbitrary 0/1 skew selector on odd B. This is normalized and the paired product is zero off the origin. Its nontrivial A-axis Fourier coefficients are 1/A and its nontrivial B-axis coefficients have real part 1/(2B); the mean 1/A-(B-1)/(2B) is nonzero, since A>=36 and B>=25. Thus rank A+B-1 exactly. This is also the least of the three coprime partition sums, since A combines the two smaller prime powers: for 1<a<b<c, ab+c<ac+b<bc+a.

## 2. Finite, symbolic support lemma

Index (a,b,c) by i=9a+3b+c and a support by its 27-bit mask. An inclusion-minimal cover is one covering every target and ceasing to do so upon any single deletion. Every cover contains an inclusion-minimal cover. We enumerate these finite masks in each parity case and compare their **formal weight polynomials**, not ranks for sampled primes.

For odd p substitute

    p=3+x, q=5+x+y, r=7+x+y+z, x,y,z>=0.

All distinct ordered odd primes admit this substitution, with nonnegative integral gaps. For p=2 substitute q=3+x, r=5+x+y, x,y>=0. Let W(S)=sum_{v in S} w(v). Exact polynomial certificates give:

| Case | Minimal covers | Coefficientwise nonnegative difference | Exceptions |
|---|---:|---|---|
| odd | 2564 | W(S)-(T+G), for 2563 | 19173966 |
| p=2 | 20802 | W(S)-T, for 20798 | 19176010, 19173966, 19176521, 19174477 |

In every exceptional case W(S)=T-1 identically. The odd exception S0 consists of every nonzero conductor pure on the A=p²q² or B=r² axis. In each even exception, no r-conductor appears together with a q-conductor or a primitive order-4 conductor. Each nontrivial r-level appears at exactly one of the two x-parities (order 1 or 2), and exactly one of the two x-only mean parities is present. The full numerical masks are checked by the Lean shape lemmas.

### Reproducible certificate and completeness

The standalone [C++17 exact certificate](../sims/three_prime_squares130.cpp) contains the entire enumeration and polynomial calculation. It forms 27×27 pair-coverage masks directly from the stated coordinate rules by testing each of the 27 targets. In a prefix recursion over the 27 vectors, cv is the union of pair masks of the selected prefix (including identical pairs). It branches on omitting or including the next vector and incrementally ORs the newly selected pairs. It prunes only in either of two circumstances: the selected set already covers all targets (no strict superset is minimal), or even the selected set together with all remaining vectors fails to cover some target (no completion can cover). In the first case it checks every single deletion, so every and only inclusion-minimal cover is recorded. This proves completeness of the exhaustive recursion.

For each cover the program multiplies formal linear factors with integer coefficients to obtain every weight, sums weights, and subtracts the appropriate threshold. It verifies all coefficients are nonnegative or verifies membership of the listed exception masks and exact polynomial equality W(S)=T-1. The coefficient arrays have indices 0 through 6 in each variable, and total degree at most 6; truncation aborts. No integer overflow is possible: even the sum of all 27 nonnegative weight polynomials evaluated at x=y=z=1 is at most 4²·7²·10²=78400, bounding every individual coefficient and intermediate positive accumulation. The threshold polynomial and its absolute coefficient sums are smaller than 78400 as well. Signed 64-bit arithmetic is more than sufficient. The two enumeration node counts are 41784687 and 50520651, with all 23361 nonexceptional inequalities and the five exceptional equalities passing. This is an exact all-parameter finite proof, not an empirical finite prime bound.

## 3. Odd case: exclude missing mean and prove the rank gap

All stratum weights are positive integers. If an actual support contains a nonexceptional minimal cover, rank is at least T+G. Otherwise it contains S0. Any further mixed conductor has weight at least (p-1)(r-1), so its rank is at least T-1+(p-1)(r-1)>=T+G. Thus at rank <T+G it is supported purely on the two coprime axes.

For completeness the additive rigidity lemma (previously used by A70/A80/A130) applies to any two nontrivial groups of odd orders u,v. Fourier inversion writes the normalized function as F(x)+K(y)-1 with F(0)=K(0)=1. On each nonzero inverse pair of each axis choose a representative whose opposite axis value is zero. At pairs of chosen representatives the opposite function value is -1, so the chosen axis values sum to 1. Vary representatives to see these axis values are constants a,b with a+b=1. The crossed product gives ab=0. Thus one axis is the delta, the other is 1-H for a 0/1 skew selector H. All nontrivial modes on each axis are nonzero and the mean is nonzero: 1/u-(v-1)/(2v)=0 with u,v odd >=3 requires u=v=3, excluded by coprimality here. Therefore rank equals T exactly and S0 cannot omit its mean. This proves the odd theorem.

## 4. Even case: parity-slice obstruction

If p=2 and rank<T, the support must equal one of the four exceptions: each has rank T-1 and adding any stratum raises the weight by at least 1. Write the group as X×Y×Z with X=C4, Y=C_(q²), Z=C_(r²), u=|Y|, v=|Z|. Each slice F_i(y,z)=f(i,y,z) is additive across Y,Z because no conductor mixes these two axes. The nontrivial Z Fourier coefficients of F_0 and F_2 agree, while those of F_1 and F_3 agree and are each equal to plus or minus the corresponding F_0 coefficient. This follows directly by Fourier inversion on X: every nontrivial Z character has exactly one parity, trivial or the order-two character of X. These signs may vary between different Z characters.

The normalized slice F_0 is a two-axis fooling function, so the additive lemma in §3 applies to the odd coprime groups Y,Z. In particular all its nontrivial Z coefficients are nonzero. The self-inverse slice F_2 has F_2(0,0)=0 and F_2(y,z)F_2(-y,-z)=0 everywhere. An additive function with zero origin and this homogeneous paired-product property can vary on at most one axis: writing it as g(y)+h(z) with g(0)=h(0)=0, the two axis products force g(-y)=0 if g(y)≠0 and h(z)=0 if h(-z)≠0. If both vary, choose such y,z; the cross product is nonzero. Since F_2 has all nontrivial Z modes it must vary only on Z. If Z were the delta axis of F_0, all its Z coefficients would be real, and the same would hold for F_2, including its real mean. Fourier inversion would then make F_2 even under inversion on Z, contrary to its homogeneous product and nontrivial modes. Thus

    F_0(y,z)=delta_{y=0}-H(z),  F_2(y,z)=-H(z).

The second equality follows from the equal nontrivial Z coefficients, independence of y, and the zero origin of F_2. Set c=(v-1)/(2v)>0, the magnitude of the mean of -H. The mean of the average of the two even slices is

    m_even = 1/(2u)-c, so |m_even|<c.

Now let h(z) be the real zero-mean common nontrivial Z part of the two odd slices, and write F_1(y,z)=a_y+h(z), F_3(y,z)=b_y+h(z), with a_y,b_y their means in z. All Fourier coefficients of h at nontrivial Z characters are signed copies of those of -H. The square, not merely the absolute square, is therefore unchanged. By the finite Fourier convolution identity,

    (1/v) sum_z h(z)h(-z)
       = sum_(chi != 1) hat(h)(chi)^2
       = -c²,

where the last equality uses (-H(z))(-H(-z))=0 for all z, including 0, and the mean -c. For every y the paired product of F_1(y,z) and F_3(-y,-z) is zero pointwise. Averaging over z gives a_y b_{-y}=c²; at z=0 the same product gives

    (a_y+h(0))(b_{-y}+h(0))=0.

Since c>0, h(0) cannot vanish. One mean equals -h(0), and the other equals -c²/h(0). Thus their sum is the same for every y, and its absolute value is at least 2c (use (|h(0)|-c)²>=0). Averaging over y, the mean m_odd of the average of the odd slices satisfies |m_odd|>=c>|m_even|.

Consequently both of the X-only Fourier coefficients of order 1 and order 2, namely (m_even+m_odd)/2 and (m_even-m_odd)/2, are nonzero. Every exception mask omits exactly one of these, contradiction. This proves rank>=T for p=2 as well. The argument does not assume a common sign on all Z levels, or that the odd slices themselves are normalized or homogeneous individually.

## 5. Evidence and limits

- Exact [C++ certificate](../sims/three_prime_squares130.cpp), blob 7a270f92efa562c2ddfce5f9f9d0dfc9930363cd, locally compiled with g++ -std=c++17 -O3 -Wall -Wextra -Werror and passed both exhaustive cases.
- [Lean supporting lemmas](../sims/ThreePrimeSquares130.lean), blob 9018a8c52430fb978f05e54e8e9479be9917dffe, local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, nine declarations with only propext, Quot.sound, Classical.choice or no axioms. Checks all five exception shapes, gap positivity, extra mixed weight, fixed-pair mean and cancellation arithmetic. The enumeration and full Fourier argument are not formalized end-to-end in Lean.
- The odd-conductor rule and gap-polynomial method build on the earlier A130 four-prime theorem; the new parity paired-mean argument handles 4-primary slices, which are not covered by the former factor-two parity lemma. No external novelty clearance for this new exponent pattern is claimed. Independent nonauthor review requested.

The unrestricted three-prime-power classification with unequal higher exponents, the odd rigidity at the threshold T+G and beyond, and arbitrary real ranks remain separate research problems.
