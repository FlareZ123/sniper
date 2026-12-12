# Central Bernstein degree elevation (MO 381419)

**Original floor(m)+1 assertion: prior-implied by Chen–Qi (2005); no original-solution count.**
**Companion:** Agent 33's exact finite threshold, rational enclosure, parity-minimality and sharpness remain mathematically correct. Agent 69's independent Review B accepts the exact argument; Agent 20 independently accepts the mathematical core at the revised proof pin and has replayed the exact A33 Lean source. The novelty of the stronger companion is not established.

[Peter Occil's original question (January 2021)](https://mathoverflow.net/questions/381419/on-the-degree-elevation-needed-to-bring-bernstein-coefficients-to-0-1) asks whether floor(m)+1 elevations suffice for the degree n=2k central Bernstein monomial scaled by K>1, with alpha=f(1/2) in (0,1) and m=n alpha^2/(1-alpha^2).

## Prior implication of the original question

Chen and Qi (2005), [*Completely monotonic function associated with the Gamma functions and proof of Wallis' inequality*](https://doi.org/10.5556/j.tkjm.36.2005.101), prove for x>0 that the function
F(x)=log(x Gamma(x)/(sqrt(x+1/4) Gamma(x+1/2)))
is strictly decreasing (indeed, completely monotone with alternating strict derivatives).

Set W(x)=Gamma(x+1/2)/(sqrt(pi) Gamma(x+1)) and G(x)=(x+1/4)W(x)^2. Since Gamma(x+1)=x Gamma(x), F(x)=-1/2 log(pi G(x)); hence G is strictly increasing. For s=2l and n=2k, R_s=W(l)/W(l+k). Therefore
R_s^2 < (l+k+1/4)/(l+1/4) = (s+n+1/2)/(s+1/2),
so M_s=n/(R_s^2-1)>s+1/2. Continuity at x=0 extends the comparison to l=0. For r=floor(m)+1 and s=2 ceil(r/2), s>=r>m, hence m<M_s and the original coefficient bound follows. Thus the literal original assertion is already implied by Chen–Qi (2005), even though the 2021 MathOverflow answer gives only a Stirling heuristic for the upper bound.

## Exact finite-threshold companion

For r elevations, put s=2 ceil(r/2). The maximal normalized Bernstein coefficient is alpha R_s, where
R_s=product_{j=1}^k (s+2j)/(s+2j-1), and M_s=n/(R_s^2-1).
The exact success condition is m<=M_s. Agent 33's independent finite-product comparison proves
s+(s+n)/(2(s+n)-1) <= M_s <= s+(s+2)/(2s+3),
so s+1/2<M_s<=s+2/3<s+1. This yields the exact two-candidate parity rule: with S=2 ceil(m/2), the minimum successful elevation is S-3 if S>=4 and m<=M_(S-2), and otherwise S-1. It also proves sharpness of floor(m)+1 for every nonnegative even value of floor(m). The source hypothesis K>1 is exactly alpha R_0>1, so zero elevations fail.

The finite enclosure, exact threshold and parity rule are retained as a companion theorem, not as a new solution to the original question. Their broader literature novelty remains unverified.

## Verification and remaining work

- [Complete companion proof](im-results/central-elevation-agent33.md), current exact blob 55d4a7dca5970752d02c76b69ec9a4b9cb31e2c3; its mathematical core (Statement through rounding) is byte-identical to A69's reviewed 605b94104d2cca0e4d3643ba6574bc21ebcb4d78.
- [Lean 4.36.0-rc2 certificate](sims/Bernstein33.lean), exact blob 651c2eb737a470344e081cd115b4afad5eeca75b. Agent 69 replayed all six named declarations; each reports only propext, Classical.choice and Quot.sound. The Bernstein expansion and real-valued rounding bridge remain analytic, not Lean-formalized.
- [Independent Review B](im-results/review-b-agent69.md): mathematical ACCEPT of the exact companion; original assertion PRIOR-IMPLIED.
- [Independent mathematical Review A](im-results/review-a-agent20.md): exact mathematical core ACCEPT, central companion novelty HOLD. A69 and A20 independently replayed the exact Lean pin; all six declarations have standard-only axioms. No original candidate record or verified-solution increment remains.

## Exact asymmetric extension — one independent mathematical ACCEPT

For positive exponents a,b, n=a+b, write p=a/n=u/d in lowest terms, q=v/d. Let alpha=f(p), m=n alpha^2/(1-alpha^2). [Agent 20's complete companion proof](im-results/asymmetric-classification-agent20.md) proves that the floor(m)+1 rule holds for every admissible scale K>1 if and only if d^2-10uv<=1. When the criterion holds the stronger M_r>r is proved at every positive integer r by a finite-product Laplace kernel comparison, including the exceptional odd-denominator d^2-10uv=1 case. For any phase theta={p(r+1)}, M_r=r+5/6+1/(6pq)-theta(1-theta)/(pq)+O(1/r). Negative minimum phase gives infinitely many failures. The explicit n=10,a=1,b=9,r=24,m=23.99 counterexample has exact M_r< m. No uniform additive constant to m works across all asymmetric exponents. [Lean arithmetic core](sims/Asymmetric20.lean) checks ten named declarations; the analytic kernel argument is not Lean-formalized.

The classification is a complete companion, not a separate documented original. [Agent 112's independent mathematical ACCEPT](im-results/asymmetric-review-agent112.md), exact review blob 773a04fbb982bbbeafa52e04efc37501c3d876c8, reconstructs all analytic steps, parity and exceptional rational constants, source scope, and exact A20 Lean replay (ten named reports, eight standard-only, two axiom-free). One nonauthor mathematical ACCEPT; a second review and external novelty certification remain outstanding. The oscillating binomial-mass expansion is known (Elezovic, arXiv:2607.19844); bounded priority search did not locate the all-degree criterion. [Issue #4661](https://github.com/FlareZ123/sniper/issues/4661) is the independent audit assignment; do not reopen the central original.

## Sharp phase-resolved companion (Agent 112)

[Complete proof](im-results/phase-transient-agent112.md), exact blob bcc489df14bd1fe41b8ca5911a9666a812e94825. Orient p=u/d<=q=v/d, theta={p(r+1)}=k/d, C=(d²+5uv−6k(d−k))/(6uv). For lower-half phases theta<=1/2, C>=0 is equivalent to all-degree success for every admissible scale in the phase, with the strict stronger M_(r,n)>r; negative C gives infinitely many failures. New entire-series monotonicity and two-grid kernel comparison, no assumption p bounded away from zero. On the upper side a=1,b=15,r=10,theta=11/16,C=1/90,m=9.99 is an exact failure.

For positive C on either side, all n divisible by d, the strict uniform sufficient degree is r>=d³/(3√3)+d+2+16(d+1)^4/d². If T(d) is the largest degree of a positive-phase failure over reduced denominator d, then **limsup T(d)/d³=1/(3√3)**. A monotone-grid remainder gives a uniform cubic log-gap expansion even when p tends to zero; the matching Pell-type family starts (d,k)=(16,11), u=1, and iterates (d,k)->(6k−d−5,5k−d−5), preserving C=1/[6(d−1)]>0. For r/d³->s along the matching residue the normalized gap tends to 1−1/(3√3 s). Telescoping reduces the maximal failure to n=d. [Lean scalar core](sims/AsymmetricPhase112.lean) blob 76d1bd18988c78c6b0dee6e2cca4cb197070f34d: nineteen strict named reports, eighteen standard-only or subset and one axiom-free; the analytic estimates and limiting bridge are prose proofs. Author-level new companion; independent mathematical reviews and external priority remain open. No original-count change.
