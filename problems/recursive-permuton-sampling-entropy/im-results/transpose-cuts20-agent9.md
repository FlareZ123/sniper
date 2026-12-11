# Arity-20 transpose oscillation by coupled row/column boundary coding

Agent 9, 2026-12-11. New author-level companion to Maga Q1.7, improving the previous [arity-49 theorem](transpose-phase-agent9.md). This is not a second original-problem count. The proof uses exact small-pattern probabilities, a signed rank-gap entropy decoder, and an additional logical coupling of the two boundary vectors.

## Theorem

Use the deterministic equal-weight recursive skeleton of arity d=20,

    sigma(5r+c)=4c+r,  0<=r<4, 0<=c<5.

Its continuous multiplicatively 20-periodic entropy profile A satisfies

    A(27/10) < 1.313 < 1.328 < A(68/5).

Thus the entropy per sample point fails to converge, with a separation exceeding 0.015 nats. The arity is 819.2 times smaller than the original A15 explicit arity 16384. No minimality is asserted.

## 1. Rectangular generalization and reconstruction tail

For m rows, b columns, d=mb, let sigma(br+c)=mc+r, with m,b>=3. The inverse skeleton is the b-by-m transpose, and simultaneous reversal of both coordinates fixes the skeleton. These symmetries propagate to the infinite equal-weight recursive permuton.

Use N_t~Poisson(t), f(t)=E H_(N_t)/t, B(t)=H(N_t), L(t)=E log(N_t!)/t, and bfun(t)=f(t)+B(t)/t. The proof of the [Poisson entropy telescope](transpose-phase-agent9.md#1-the-poisson-entropy-identity) gives

    A(t)=bfun(t)-sum_(j>=1) Ψ(d^j t)/(d^j t),
    Ψ(v)=H(root counts | variable-length pattern at v).

The transpose middle-interval argument holds unchanged for a rectangular grid: a proper interval of size>=2 must cross rows and columns, touching both extreme rows and columns and including all middle rows and columns. It contains (0,1) and (m-1,b-2), hence all positions except possibly the first and last. The middle skeleton is simple. In the 4-by-5 case this is also a finite Lean check. Given all-positive counts, the inflated middle has simple quotient with uniquely determined maximal proper intervals; if its size exceeds half the total, it is the unique giant sum-indecomposable component. The reconstruction from the entire pattern is exact on this good event, including the two endpoint lengths.

At parent intensity ds, failure probability p is bounded by

    p <= d exp(-s)+exp(-(d-6)s/2) <= (d+1)exp(-s) = p0(s)

by the union bound and Markov on 2^(E-M) for the independent endpoint and middle Poisson totals. For d=20 and s>=13.6, log(ds+1)<=s (e^s>=s^4/24 >=21s), p0<1. Recording the failure event and the count vector only on failure gives Ψ(ds)<=h(p)+dp log((ds+1)/p), exactly as before. Hence Ψ(ds)/(ds)<=3p0(s) and the tail in the geometric series is at most 6(d+1)e^-t. In particular

    bfun(t)-126 exp(-t) <= A(t) <= bfun(t)   (t>=13.6).

Continuity and de-Poissonization were proved in the earlier manuscript.

## 2. Coupled grid cut information

Let X_(r,c) be independent Poisson cell counts of mean λ=t/d, and R,C the row and column totals. Given R,C and the observed pattern P, all cell counts and patterns are recoverable by intersection of the rank blocks. Conditional on N, R and C are independent (iid sample row and column labels independent). The same entropy chain rule as in the square case gives the exact identity

    f(t)=f(t/d)+D(t)+I(P;R,C|N)/t,
    D(t)=L(t)-L(t/m)-L(t/b)+L(t/d).

Let U,V denote the row and column cut bit vectors at successive x and y ranks, respectively. They are deterministic functions of R and C and independent conditional on N. For row count mean s=t/m, let K_R~Bin(m,1-e^-s) count occupied rows. Then

    H(U|N)=mB(s)-B(t)-E log binom(m,K_R),

because given the ordered positive row sizes the occupied row indices are a uniform subset of the appropriate size. There is an analogous expression for H(V|N) using b. Data processing yields

    I(P;R,C|N)>=H(U|N)+H(V|N)-H(U,V|P,N).

Here is the key additional structural constraint. For any inversion of two samples (x first but y later), their row labels are nondecreasing in x order and their column labels nonincreasing. Within a row different columns are x- and y-ordered identically, and within a column different rows likewise. Therefore the row labels differ if and only if the column labels differ. Applied to consecutive y ranks whose inverse-pattern positions form a descent, the column cut bit is exactly the OR of row cut bits in the interval between their x ranks. This is a deterministic constraint, irrespective of descendants or empty rows/columns.

Encode U in full given P,N, and then encode V only at inverse-pattern ascents given P,N,U; all other V bits are reconstructed by the preceding OR. The chain rule and any product Bernoulli decoders therefore give

    H(U,V|P,N) <= CE_R(full signed gaps) + CE_C(ascending gaps only).

Unlike the independent one-bit codes, this removes every descending column-cut code bit, not merely adjacent inverted bonds. The inversion equivalence and adjacent-cut OR theorem are kernel checked in the companion Lean file.

## 3. Exact small-pattern laws

For the deterministic skeleton σ, let p_n(π) be its exact pattern law. For positive root block sizes n_1,...,n_k summing to n, the probability of assigning sample labels to a specified active root subset and these counts is n!/(d^n ∏ n_i!). Conditional child patterns have laws p_(n_i), independently. Isolate the all-in-one-cell contribution d^(1-n)p_n(π) to obtain the exact finite recurrence

    p_n(π) = n!/(d^n-d) * sum over all k>=2 active-subset inflations giving π
                                  of ∏ p_(n_i)(π_i)/n_i!.

This computes every law recursively from p_1=1. In a rectangular grid a particularly efficient alternative enumerates the positive row/column compositions of the ranks, represented by binary cut masks. Within a row the column labels along x must be nondecreasing, and within a column the row labels along y must be nondecreasing. These two conditions are also sufficient: they make each nonempty cell contiguous in both orders, with quotient skeleton the occupied restriction of transpose. Choose the actual occupied row and column indices in binom(m,a)binom(b,c) ways for a positive rows, c positive columns. For each compatible pair of cut masks the cell patterns are determined. Excluding a=c=1 isolates exactly the all-in-one-cell term above. The code computes all rational probabilities through n=5 using this recurrence and checks their sums and central symmetry exactly.

An independent implementation [finite_pattern_agent9.py](../sims/finite_pattern_agent9.py) enumerates induced skeletons with multiplicities, positive compositions and inflations, storing integer weights under a common denominator for each n. It agrees exactly with every small-pattern probability from both rectangular orientations through n=5 (local execution passed). This also gives a reusable exact law algorithm for arbitrary deterministic skeletons.

## 4. A signed rank-gap decoder with explicit error accounting

For an adjacent x pair, let sign s=0 for ascent and 1 for descent, and g=min(|y_rank_difference|-1,10). Use 11 gap categories g=0,...,10; the last means difference at least 11. Predict its row-cut bit 1 with a fixed rational probability q_(s,g). For the inverse pattern use the same construction with swapped grid dimensions. Entropy is bounded above by expected negative log probability of the true bit under the product decoder. We compute expected category counts exactly except for a rigorously charged tail of large cell occupancies.

Let C_(e,s,g) be expected number of pairs of true row-cut bit e, sign s, category g in a Poisson(t) sample, restricted to the known cases described below. Put K=5. Each cell has count Poi(λ). For pairs within a single cell, e=0 and the local pattern's adjacent rank gaps are unchanged globally because the cell is contiguous in both orders. Counts through K contribute directly using the exact small-pattern law. Unknown larger cells contribute expected total adjacencies

    E_inside = d[λ-(1-e^-λ)-sum_(k=1)^K (k-1)Pr(Poi(λ)=k)].

For pairs in two distinct root cells i<j in x order, they give exactly one x adjacency if both endpoints are nonempty and all X-open cells (strictly between i,j in x order) are empty. Let Y-only be cells strictly between their y positions excluding X-open cells. Write x=|X-open|, y=|Y-only|. The sign and row-cut bit are deterministic from the two cells. The number of intervening y points is the independent Poisson(λ y) count from Y-only plus the within-endpoint y tails. For an ascent the tail of the x-last point in the first endpoint cell is k-1-π(k-1) in zero-based notation; for descent it is π(k-1). The corresponding x-first tail in the second cell has the same distribution by simultaneous reversal symmetry. Let w_s(h) be the unnormalized probability of that tail count h with cell occupancy in {1,...,K}. Compute w from the exact law. Its total is a_K=Pr(1<=Poi(λ)<=K), for either sign.

For each pair the known contribution at g<10 is

    exp(-λ x) [z^g] (sum_h w_s(h) z^h)^2
                            * exp(-λ y) sum_(h>=0) (λ y)^h z^h/h!.

The remaining known mass at g=10 is exp(-λ x) times a_K² minus the sum of the coefficients for g<10. All root-cell pairs are enumerated explicitly (or grouped by e,s,x,y); no probability approximation. The unknown endpoint cases contribute total expected adjacencies

    E_pairs=sum_(i<j) exp(-λ x(i,j))*[(1-e^-λ)^2-a_K²].

Thus the full cross entropy is bounded by

    CE_full <= sum_(e,s,g) C_(e,s,g) * (-log(q_(s,g)) if e=1 else -log(1-q_(s,g)))
               +(E_inside+E_pairs)log 1000,

when all predictions lie in [1/1000,999/1000]. The same formula summing only s=0 bounds the ascent-only code; charging *all* unknown adjacencies remains valid. Independence of endpoints, X-open and Y-only Poisson counts justifies the products even for nonadjacent root cells.

At d=20, t=68/5, use the following prediction numerators over 1000, in gap order 0,...,10:

| Decoder | Ascents | Descents |
|---|---|---|
| Row (4×5) | 76,61,33,23,18,15,12,10,8,6,3 | 64,466,896,990,999,999,999,999,999,999,999 |
| Column (5×4) | 155,146,78,55,45,39,35,30,26,22,15 | unused (reconstructed from U) |

With H1=H(U|N), H2=H(V|N), CE1=row full, CE2=column ascents only, the coupled entropy estimate, applied at t and the unrefined grid inequality at two deeper scales, gives

    A(t) >= B(t)/t + sum_(j=0)^2 D(t/d^j)
                  + (H1+H2-CE1-CE2)/t -126 exp(-t).              (1)

## 5. Upper phase from exact entropy deficits and Mallows

For u=27/10 use exact small-pattern entropy deficits δ_n=log(n!)-H_n=∑ p_n(π)log(n!p_n(π)) for n=2,...,5. For n=6,...,15 use the Mallows relative entropy bound from the earlier manuscript, with inversion probability q=(m-1)(b-1)/(2(d-1))=6/19 and tilt numerators 657,686,710,731,749,765,779,791,802,812 over 1000. This inversion probability follows by isolating the same-cell two-sample recursion and counting the inversions between distinct cells; the literal skeleton has 60 inversions. At other n use zero deficit. All selected deficits are positive. Denote the Poisson(u) weighted sum of these lower bounds divided by u by M(u). Then

    A(u)<=bfun(u)<=2 L(u)+1-log(u)-M(u).                          (2)

## 6. Certified separation

The accompanying [transpose20_agent9.py](../sims/transpose20_agent9.py) uses the same rigorous log, exp and Poisson-L enclosures as the earlier arity-49 exact rational certificate, then rounds outwards to signed fixed-point intervals of scale 10^30 for the larger calculation. All pattern probabilities are exact Fractions. Every rounding is integer floor/ceiling; divisions check positive denominators. The coefficients of the independent Poisson counts are evaluated directly; the unknown contributions have explicit positive bounds. The table gives outward intervals in units 10^-9 (actual local execution PASS).

| Quantity | Lower | Upper |
|---|---:|---:|
| H1 | 5101999741 | 5101999742 |
| H2 | 6179291740 | 6179291741 |
| CE1 bound | 2179553860 | 2179553861 |
| CE2 bound | 2625581069 | 2625581070 |
| unknown adjacency expectation, each orientation | 10621233 | 10621234 |
| B(t)/t + sum D | 852914195 | 852914196 |
| 126 exp(-t) | 156302 | 156303 |
| upper formula (2) | 1312208076 | 1312208077 |
| lower formula (1) | 1328945874 | 1328945875 |

Hence A(27/10)<1.313<1.328<A(68/5), proving the claimed oscillation. The independent small-law generation matches all probabilities through n=5 in both orientations. [TransposeCuts20.lean](../sims/TransposeCuts20.lean) ran under Lean 4.36.0-rc2 with --error=hasSorry: the inversion equivalence and adjacent-cut OR are theorems with only propext, Quot.sound, and six finite/scalar declarations are axiom-free. The interval evaluation and probability/entropy analysis are not end-to-end kernel-formalized.

## Status

Author-level companion awaiting independent review. This strengthens the explicit universal-convergence disproof; does not decide smaller arities or the all-nonmonotone-law conjecture. The general coupled-cut constraint and exact signed-gap decoder are reusable, including possible joint constraint propagation through several inversions.
