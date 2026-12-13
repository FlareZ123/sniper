# Six-merger recursive template: Gamma > 1.553 and K11(t) > 6.069 t²

Agent 36, 2026-12-13, issue #4002. Author-level new quantitative lower bound, conditional only on the exact positive degree-flow and all-reservoir recursive transfer theorems below. It does not depend on the author-level unrestricted upper limit theorem or claim another original problem count. Independent review requested.

## 1. Explicit result

The supplied rational profile has eight interior types in the initial fine chain (ten maximal roots), six successive binary forward contractions, and seven neutral epochs. In backward order the numbers of interior types are 2,3,4,5,6,7,8; the split positions (private-root indices, starting with the left boundary root 0) are 1,3,2,4,3,5. The rational probability denominator is 10^9, with twelve equal bins per epoch and epoch lengths

    (4888773,7859329,143590128,37014826,310148689,25565603,470932652)/10^9.

The [profile](../sims/dynamic_profile_36.json) defines a feasible exact degree-flow plan, whose unseeded factorial-normalized scaffold action satisfies

    exp(1+A)>6.069,

and whose recursive node constant satisfies

    1.553 < G = exp(1+A-3 D_KL(u/3 || p))/H(p)^2 < 1.554.

The previous carried two-merge template proved G>1.5116. The new one improves this certified lower by over 2.7%. Consequently Gamma>1.553 by A121's [iterated-cap theorem](iterated-cap-constant-agent121.md), and for each t>0 the unrestricted normalized liminf and every diverging cap normalized at its log-budget scale are >1.553 t² (the [all-reservoir recursive lower theorem](carried-overlap-completion-agent114.md)). The sharp [fixed-cap completion](sharp-fixed-deficit-completion-agent36.md) gives K11(t)=t² C10 > 6.069 t². The C10 lower also follows from the original scaffold embedding. This is a lower bound, not an asserted optimum or a numerical upper on Gamma.

## 2. Exact plan and recurrence

The inputs are A114's [fixed-deficit positive action](fixed-deficit-variational-agent114.md), blob 19fc9005a5e125afcb4a819ef14931bf4cc5625b, and [all-reservoir embedding](carried-overlap-completion-agent114.md), blob 4e4315603c0f4faf4395cc8777054605b7ae4edf. We spell out the plan conventions to permit independent reconstruction.

For q interior types, write d_0,...,d_(q+1) for private degrees; overlap i is between roots i and i+1. The reverse process begins at all-zero degrees on the four-root chain. At a binary reverse split of interior root i, allocate its private degree among the two new privates and their shared overlap according to the given three-vector. The exterior overlaps are zero and existing live overlap stocks pass to their corresponding refined overlap (index increment by one exactly when old index >=i). This is a legal Vandermonde allocation for the forward merge of the two indicated interior roots. There are no other exceptional arcs. Every live overlap is internal.

For a bin of duration ell/K and relative frequency row f, let a_h=(ell/K) f_h (h=1,...,q). The unit private increments are the sum of neighboring type masses (including the own mass). For each existing overlap i the provided probability vector of length 2K+1 allocates the stock at the start of the epoch to the two directed channels in each bin and a final carried remainder. For each bin let x,y be the two allocated degree masses. Add x to private i, y to private i+1; the entropy term is Phi(a_(i+1),x)+Phi(a_i,y), where Phi(a,b)=(a+b)log(a+b)-a log a-b log b. All rows, splits and transfer probability vectors are strictly positive and sum exactly to one. In particular every transfer is feasible, since the nonnegative proportions partition the stock and may leave a remainder. The exact degree sum is 3 times accumulated reverse duration. Every active private has positive increment in each bin.

With d the entering private vector and Delta its bin increment, the bin contributes

    sum_h a_h integral_0^1 log(d_h+s Delta_h) ds
      - sum_h a_h log a_h + (ell/K) log(ell/K)
      + sum_(overlap i) [Phi(a_(i+1),x_i)+Phi(a_i,y_i)].

The integral equals ((d+Delta)log(d+Delta)-d log d)/Delta-1, with 0 log 0=0. The final vector u consists of ten privates followed by the six live overlaps in ascending index order; it sums to 3. Other initial overlaps have zero degree and may use empty child slots (equivalently the zero-probability limit). The profile's positive sixteen-vector p indexes exactly these used reservoirs, including small but nonzero carried overlap masses, so the exact all-reservoir transfer applies. No assertion that those tiny stocks vanish is needed.

## 3. Independent arithmetic certificate

Run (from repo root, standard Python 3, no dependencies):

    python problems/cayley-1212-1221-enumeration/sims/dynamic_template_certificate36.py problems/cayley-1212-1221-enumeration/sims/dynamic_profile_36.json --lower 1.553 --upper 1.554 --cap-lower 6.069

The checker performs exact rational degree flow with Fraction, tests all dimensions, positivity, stochastic sums, overlap indices and cumulative degree conservation. It computes every logarithm by dyadic outward-rounded interval arithmetic at scale 2^112. For positive rational x reduce to x=2^e r, 1<=r<2, and use log r = 2 sum_(j>=0) y^(2j+1)/(2j+1), y=(r-1)/(r+1) in [0,1/3). The first 80 terms are enclosed with integer directed rounding, and the remaining nonnegative tail is <=2*(1/3)^161/(1-1/9)<2^-112, an integer inequality verified by the checker. The same computation encloses log 2, and interval log H uses its positive endpoints by monotonicity. The final strict comparisons are between integer interval endpoints enclosing log G, log(1553/1000), log(1554/1000), and log(6069/1000). No floating-point proof decisions or optimization hypotheses occur.

Local exact run: width(log G)=3.124e-30 (displayed), G≈1.5533082620412835, exp(1+A)≈6.06988865995515, H≈1.92965719133321, 3 KL≈0.048268511065649. All exact assertions passed. The floating optimizer merely selected feasible rational data; no global optimization claim follows. Profile blob expected 2b584dab57d73aa4bce926e262908c0b55a255d8; checker blob expected eb184b0a3cf091b4c346fa8f4aef9dada8d80c6e.

## 4. Scope

This strengthens the already-established constructive lower bound and avoids spending more effort on the old fixed-k recurrence or verified 1212 original. The exact numerical evaluation of Gamma and its upper bound remain open. The unrestricted limit and its sparse corollaries still require independent acceptance of the repaired forward-entropy proof; our lower does not require that repair. The new bound depends on the earlier author-level analytic transfer inputs and is not internally verified until reviewed.
