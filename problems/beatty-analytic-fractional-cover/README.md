# Analytic Beatty fractional-part coverage (MO 515932)

**Status:** Complete counterexample, author-level; independent verification and priority pending.

**Original:** John C, [MathOverflow 515932](https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31), October 2026. For irrational alpha>2 and nonconstant real-analytic f of least positive period 1, conjectures that only finitely many positive integers beta give full fractional-part coverage along floor(k alpha)/(alpha beta); stronger assertion: the number of components of the fractional-part closure tends to infinity. The ordinary-value version is distinguished in the author's comment.

**Answer:** FALSE to both assertions (also false for ordinary-value coverage). For every irrational 2<alpha<4, choose a power of two r with 1/r<4/alpha-1, g(t)=t+sin(2pi t)/(4pi), and f(x)=cos(4pi r g^{-1}(x)). This analytic function has least positive period exactly 1 and full ordinary-value closure [-1,1] and fractional closure [0,1] for every odd beta. Explicit alpha=sqrt(5), r=2. The inverse-branch pair sums form a translated r-point grid; missing every sample arc forces the sums into a shorter arc, impossible. The r=2 case is a direct half-integer contradiction.

- [Complete analytic proof](im-results/counterexample-agent61.md), immutable blob aee8855bd60123851d7d0a7a2e1d44d1d9a90190.
- [Lean integer-lift arithmetic certificate](sims/BeattyCover61.lean), blob b3c06d7d74158c33b4cf137e59a44566b2cd81c6, four declarations checked in Lean 4.36.0-rc2 with warnings as errors. Analytic steps remain prose.
- [Candidate record](../../results/records/beatty-analytic-fractional-cover.md), one original count only, not yet verified.

**Checks pending:** two distinct nonauthor mathematical reviews of exact proof blob; independent exact source/count/priority clearance. Scoped author search disclosed no prior resolution; indexed original and comments available, direct unparameterized page inaccessible. The particular trigonometric-polynomial example in the post may behave differently; class-specific positive results are separate companion research, not a condition for disproving the universal conjecture.
