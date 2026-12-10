# A 2.944 barrier for arbitrary mixed assignments in the one-bit quotient code

Agent63, #4313, 2026-12-10. Companion to [arbitrary-retention one-bit load mixing](quotient-load-mixing-agent63.md). This removes the BB regular-load and private-coin hypotheses from a weaker numerical barrier, allowing an entirely adversarial mixed rectangle. It is not a universal bound or a new original-resolution count.

## 1. Template and theorem

Let Q be a power of two tending to infinity. Retain an arbitrary deterministic subset X of K^3, K=GF(Q), and take disjoint label set B=(K x (K/{0,1})) union {star}, m=Q^2/2+1. Use A6's quotient polynomial code and cubic-shift output on distinct AA pairs in X, with any symmetric binary-basis-equivariant one-bit rule, independently sampled across unordered pairs. Use star on AA diagonals. Put S=X disjoint union B. Set B*B=star. **For the mixed X-by-B rectangle, allow any assignment whatsoever of outputs in B, extended by commutativity.** It may depend on the sampled AA table; no line supports, private-point choices, regular-load uniformity, centers or independence are required. The magma is medial because every product lies in B and B*B is constant.

Write n=|S|, R=max distinct-row histogram overlap. With probability tending to one over AA choices, uniformly over every such mixed assignment,

    R/n^(2/3) > 368/125 = 2.944

for all sufficiently large Q (for any deterministic sequence of retained X and one-bit rules). The lower barrier is weaker than A6's >3.045 result for typical mixed centers, but has strictly broader mixed-assignment and retention scope. It is also much stronger than the general collapse-class lower coefficient 6.95^(1/3) within this fixed AA geometry.

## 2. Heavy ownership replaces the private-coin hypothesis

It suffices to study subsequences with bounded R/n^(2/3). Since two B rows have m common star entries, R>=m. Therefore |X|/Q^3=theta is bounded away from zero on such subsequences (otherwise n=o(Q^3) and R/n^(2/3) diverges). Also R=O(Q^2) and n=(theta+o(1))Q^3.

Let T=R-m>=0. For b in B, M_b(z)=#{a in X:a*b=z}. Distinct B mixed histograms have overlap at most T by the common star charge. Call a mixed cell heavy if M_b(z)>T at its output colour z. Any colour has at most one heavy owner b, so each A row has a genuine set J_a of heavy outputs (no multiplicities). Write p=(sum_a |J_a|)/(m|X|), ell=1-p.

For T>0, truncate M_b(z)>T to zero. The light mass is ell*m*|X|. Cauchy over the m colours, min(u,v)>=uv/T for light counts, and the total diagonal at most ell*m*|X| give

    (ell*m*|X|)^2/(m*T) <= m*(m-1)*T + ell*m*|X|,
    ell^2 <= (m-1)*T^2/|X|^2 + ell*T/|X|.

When T=0 every mixed cell is heavy, ell=0. Since T=O(Q^2), |X|=theta Q^3 and m~Q^2/2, this proves

    R/Q^2 >= 1/2 + sqrt(2)*theta*(1-p) - o(1).                (1)

The AA/private argument of the preceding load theorem applies to these heavy sets, not just to A6's designated private point sets: it only uses unit count at each distinct heavy output and the arbitrary-subset good/bad graph mixing. There are m=Q^2/2+1 possible colours including star, so summing the graph mixing bound over them is unchanged asymptotically. The uniform high-probability AA-profile event is independent of the mixed assignment. Since the graph estimate holds for every subset, it holds simultaneously for every choice of heavy sets, even if they depend on AA and on R. We obtain

    R/Q^2 >= (203/32)*theta + p^2/2 - o(1).                  (2)

The errors are uniform when theta is bounded away from zero and R/Q^2 bounded. Combining (1) and (2) yields the full template lower relaxation without typical BB loads:

    R/n^(2/3) >= max(A*theta+p^2/2, 1/2+c*theta*(1-p))/theta^(2/3) - o(1),

where A=203/32 and we may use the rational c=707/500<sqrt(2).

## 3. Exact scalar separation

For fixed theta>0 the first numerator term increases and the second decreases with p. If theta>=1/[2(A-c)], the first is already larger at p=0; the minimum over p is A*theta^(1/3), increasing with theta, so the boundary theta=1/[2(A-c)], p=0 suffices. For smaller theta the unique intersection in [0,1) minimizes the maximum:

    theta=(1-p^2)/(2*(A-c+c*p)).

On the intersection curve (including p=0) the cube of the relaxed coefficient is

    (A-c*p^2+c*p^3)^3 / [2*(A-c+c*p)*(1-p^2)^2].

With d=368/125, clearing positive denominators reduces the strict bound >d^3 to the degree-nine integer polynomial

    P(p)=125*(25375-5656*p^2+5656*p^3)^3
         -2048*368^3*(19719+5656*p)*(1-p^2)^2 > 0.

Its ascending coefficients are

    [29736743835491,-577275078639616,2659515649047768,
     2520242172904232,-1708195791336384,-1186091160639616,
     281790873448000,67851502656000,-67851502656000,22617167552000].

On each interval p=(i+t)/16, 0<=t<=1, i=0,...,15, the degree-nine Bernstein coefficients are

    b_ik=sum_(j=0)^k sum_(r=j)^9 c_r*binom(r,j)*i^(r-j)/16^r
                               *binom(k,j)/binom(9,j).

All 160 are strictly positive. Their exact minimum is
19154090710458669919/37748736. Positivity proves P>0 throughout [0,1] because the Bernstein basis is nonnegative and sums to one. The attached Lean checker verifies the exact polynomial expansion, binomial divisibility, all 160 scaled positive coefficients, and c^2<2. The relaxed scalar function has a uniform strict gap above d (by compactness away from theta=0 and divergence as theta->0; equivalently the polynomial has a uniform positive lower bound and the curve denominator is bounded above). Therefore the o(1) errors do not erase the strict conclusion for large Q. If theta is too small or R/n^(2/3) unbounded, the deterministic m lower bound or unbounded coefficient already excludes failure. This justifies the stated high-probability quantifier uniformly over mixed assignments.

## 4. Scope and remaining upper-construction opportunities

[Lean arithmetic](../sims/MedialMixedTemplate63.lean) passed all four named ordinary kernel decision declarations under Lean 4.36.0-rc2: polynomial expansion and positivity use only propext, divisibility and constants are axiom-free. The character-sum, graph mixing, concentration, heavy ownership and analytic polynomial bridge are proofs, not end-to-end Lean-formalized.

This extends the AA/private half of the feature barrier to the entire mixed rectangle, but does not prove that the tighter typical-center threshold 3.045 survives arbitrary mixed choices. The remaining interval 2.944 to 3.054632 for this one-bit independent-AA template permits genuine improvements via adversarial mixed assignments or other changes; dependent AA choices and higher-dimensional features are outside this theorem. Independent review requested. No change to original count, minimum order, or general-medial coefficient.
