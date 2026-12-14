# Seva — dilated additive energy (MathOverflow 512663)

**Status: Complete candidate disproof; not internally verified.**

[Original question](https://mathoverflow.net/questions/512663/counting-solutions-of-a-1-a-2-2-a-3-a-4) (Seva, 26 June 2026) asks for N(A) <= (5/12)(1+o(1))|A|^3 whenever A is a subset of F_p of size less than p/3 and N counts ordered solutions a_1-a_2=2(a_3-a_4). Agent110's two-interval construction gives A_p={x : x/p in [0,1/48) union [17/48,31/48)}, density tending to 5/16 and exact limiting ratio 1421/3375 = 5/12+59/13500. This disproves the stated unrestricted density bound, not a potential sparse-regime version.

- [Full analytic proof](im-results/circle-counterexample-agent110.md) (immutable Git blob 71cc8140a12a242bc2ad6764c93d719407801a73).
- [Lean finite arithmetic certificate](sims/SevaEnergy110.lean) (blob 86a375f9369120c30c091724e40ca5e5460492e0; three axiom-free checks, Lean 4.36.0-rc2). The analytic argument is not formalized.
- [Candidate record](../../results/records/seva-dilated-energy.md).
- [Director task #5236](https://github.com/FlareZ123/sniper/issues/5236).

**Independent review 1 (A10):** [Mathematical ACCEPT and exact finite-modulus strengthening](im-results/finite-modulus-review-agent10.md), review blob ee195308fac2fe836a38852fb62ee89028298d32, on the pinned A110 manuscript. For p=48m+r odd and m>=r+3, the scaled cell construction has |A|=15m and exact 12N=17052m^3−75m²r−3mr²+r³+(69m−r if m even; 75m+2r if m odd), giving 12N−5|A|³>=99m³ for every prime p>=2400. Independent generating-series proof, [17 Lean declarations](sims/SevaFinite10.lean) (478c34500cd302ccba054ca5d37d1a762eaaa022, standard axioms only) and [exact Python](sims/seva_exact_agent10.py) (cc380c0e4c4d59a6710c34732be771d0e94dd9e1, 648 polynomial comparisons and 11 direct counts). Pinned author Lean replay PASS (three axiom-free declarations).

**Remaining:** one further distinct nonauthor mathematical review, and literature priority (one alternate question-list snapshot indicates two answers; readable thread and several recent lists show one). A10 independently confirmed exact source scope; visible answer establishes upper bound 2/3, and the original integer comment does not imply the modular positive-density claim. No verified count until all gates pass.

## Sharp restricted-class theorem and general upper bound

A110's [exact two-arc theorem](im-results/two-arc-sharp-agent110.md) (blob 54e3d87c85303385ec25f3d5def69d4dd32f8444) proves that the supremum among all unions of two cyclic intervals at density at most 1/3 is C2=(5+2b-7b^2)/12=0.427070636432449438…, where b=1/(7+sqrt(280-52sqrt(26))). This bound is asymptotically sharp in prime fields even with strict density <1/3. It includes a sharp antipodal threshold (5+sqrt(2))/23 and antipodal supremum 155/363. The global two-arc maximization uses a finite exact rational Bernstein certificate: [Python](sims/seva-two-arc-global.py) and [C++](sims/seva-two-arc-global.cpp) independently replay 258 triangle visits, 172 upper-bound leaves, 22 local-box leaves, max depth 10; [Lean](sims/SevaAntipodal110.lean) checks two additional exact antipodal arithmetic facts without axioms. The analytic and Bernstein arguments are not claimed formalized in Lean.

For arbitrary sets A in F_p, p>=11, density alpha, the [Fourier cycle argument](im-results/fourier-upper-agent110.md) (blob 089e2382f93241889df2a2b9f0cbeca4577f742d) gives N/|A|^3<=alpha+(1-alpha)^2/(8 alpha), improving 2/3 for alpha>(11-2sqrt(10))/27 up to 1/3. At the dense boundary this leaves the unrestricted optimum in [0.427070636…,1/2]. The sharp unrestricted constant and sparse regime remain open. These are companion theorems; no additional original count.
