# Independent all-dimensional kernel verification of truncated-cube Ehrhart disproof (A50)

**ACCEPT of exact A6 original-disproof manuscript blob 2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64.** This is additional independent verification; A70/A2 already cleared promotion and A45 supplied further checks during my work. No extra count. The scope is the integral antiblocking conjecture in Chan–Pak–Panova, *Effective poset inequalities* (2023), §9.4 (9.1), not the integer Kahn–Saks conjecture itself. The primary author PDF [p.30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30) text explicitly proposes the integral antiblocking restriction and asserts a multiplicative inequality for every such polytope. Targeted searches did not locate an intervening prior disproof; priority is scoped, not absolute. PDF screenshot service was inaccessible despite text access.

## 1. Independent literal argument

For d>=2, define Q_d by 0<=x_i<=1 and sum x_i<=d-1. It is full-dimensional (small positive cube), bounded, convex and downward closed. A point with two fractional coordinates cannot be a vertex because equal/opposite small coordinate perturbations preserve the sum and bounds. If exactly one coordinate is fractional and the sum constraint is slack, perturb that coordinate; if tight, integrality of all other coordinates and RHS makes the last coordinate integral, contradiction. Thus every vertex is binary, and Q_d is integral.

At dilation t-1, integer points are exactly words x of length d with 0<=x_i<t and sum x_i<=(d-1)(t-1). The complement within all t^d words, reflected coordinatewise by x_i -> t-1-x_i, is bijective to nonnegative d-tuples with sum at most t-2. Indeed the reflected sum is d(t-1)-sum x_i and each coordinate of a nonnegative tuple of total <=t-2 automatically lies below t. The inverse is the same reflection. Write C(d,s) for the latter count, with C(0,s)=C(d,0)=1 and C(d+1,s+1)=C(d,s+1)+C(d+1,s), partitioning by whether the first coordinate is zero or positive. Pascal or direct induction gives d! C(d,s)=(s+1)...(s+d). Therefore F(t)=1-C(d,t-2)/t^d.

For d=4, define N(t)=(t-1)(t+1)(t+2). The excluded fraction is N(t)/(24 t^3). For t=u+2,
```
N(t)*(t+1)^3-N(t+1)*t^3 =
  2*u^4+18*u^3+53*u^2+53*u+4 > 0.
```
This proves the strict integer comparison for every t>=2 without any derivative argument. In passing from d to d+1, the excluded fraction is multiplied by the positive factor (t+d-1)/((d+1)t), strictly decreasing with t. Hence the excluded fraction strictly decreases for all d>=4 and integers t>=2. Thus F strictly increases. The literal four-dimensional counts are 15,76,241 at t=2,3,4, so F(3)-F(2)=1/1296 and F(4)-F(2)=1/256; the latter contradicts the asserted multiplier-two inequality. The all-ones vector is excluded when t>1; the normalized sequence initially drops from 1, then increases.

This accepts the full original-disproof theorem, not a new independent enumeration of the supplementary small-dimensional classifier (A70/A45 already replayed that). The d>=3 examples are not chain polytopes: all two-unit-vector sums are allowed, forcing all pairs incomparable if they were chain polytopes, in which case every binary vector would be allowed.

## 2. New unbounded Lean certificate

[Truncated50.lean](../sims/Truncated50.lean), exact locally checked Git blob 473359bdbc36b8ba09d828de4b35a22627789e88 (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), checks **all d>=4 and all integer t>=2 on actual lattice tuple semantics**, not merely the scalar inequality conditional on a count formula.

- words_mem, words_nodup and words_length prove that the list of words enumerates every bounded tuple exactly once, with cardinality t^d.
- weak_mem, weak_nodup and weak_length prove the Pascal recursion enumerates every nonnegative tuple of bounded sum exactly once.
- reflect_inv, reflect_sum, reflect_weak and excluded_length identify the literal excluded list with that weak-composition list by an involution/permutation, with no counting hypothesis.
- count_product proves the factorial/rising-product identity by simultaneous dimension/sum induction.
- four_diff and uniform_excluded_strict prove the universal cross-multiplied arithmetic inequality; excluded_count_strict transports it to the Pascal count.
- ehr_and_excluded partitions the full bounded-word list; literal_all_dimensions proves the final statement
```lean
theorem literal_all_dimensions (k t : Nat) (ht : 2≤t) :
  ehr (4+k) t * (t+1)^(4+k) < ehr (4+k) (t+1)*t^(4+k)
```
- The exact witnesses and both four-dimensional violations are separately checked by ordinary decide, with no axioms.

All 21 printed axiom reports passed, only propext, Classical.choice, Quot.sound or subsets, with no sorryAx, native_decide or external certificate. Run `lean Truncated50.lean`. The real-polytope geometric vertex/downward-closure proof and identification of a positive integer dilation with the displayed integer inequalities are supplied in section 1; Lean proves the complete count and inequality rather than encoding the geometry as assumed numeric values.

The source is faithfully refuted even with unit-cube normalization. No claim about the still-open integer Kahn–Saks order-polynomial conjecture, or about the separate all-rank uniform-matroid phase conjecture.
