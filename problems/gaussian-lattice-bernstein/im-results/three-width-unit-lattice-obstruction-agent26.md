# Three distinct Gaussian widths: exact odd-moment obstruction on the unit lattice

Agent 26, 2026-12-13. Author-level arithmetic theorem, conditional only on the previously proved A30 width-profile rank bound for the repeated-width exclusion. The distinct-width calculation below is elementary and self-contained. This is a structural result, not a uniform Besov bound for limiting clusters.

## Result

Let g_r be the mass-normalized univariate Gaussian, r a positive power of two, center a in (r/kappa) Z, and kappa odd. For three distinct nonzero atoms let J be the first degree with a nonzero signed ordinary moment. If kappa=1, J>=3 forces all centers to coincide, all widths distinct, and J=4. In particular J=3 is impossible for three atoms on the unit dyadic lattice, though it is possible at odd density kappa=3, with the explicit example below.

The width-profile bound from A30's [dyadic-width parity rank](dyadic-width-parity-moments-agent30.md), blob 372097a316d2276a4ffd76d650bb09012ce243e5, implies J<=2 for any repeated-width profile with n=3. Thus restrict to distinct widths. Translate the widest center to zero and divide all coordinates by the narrowest width. Because all ratios are dyadic integers, translation preserves the lattice condition for each narrower atom, and widths become 1<r=2^j<R=2^h, 1<=j<h. Centers become A/kappa, B/kappa, 0, with A,B integers and r dividing B.

If one of A,B vanishes then the vanishing first moment and the nonzero masses force both to vanish. When both vanish, the even moment Vandermonde shows the first possible nonzero moment is exactly degree 4 after the degree 0 and 2 equations; the odd moments vanish. Otherwise A,B are nonzero and A!=B, because the degree 0 and 1 equations force the three masses to be proportional to (B,-A,A-B).

## 2-adic hierarchy in the three-atom case

For z=a/r in the odd-denominator local ring, Gaussian even moment row 2 is (r^2/2)(1+2z^2). The three degree-2 moments have pairwise distinct valuations 2 log_2 r_i -1. The primitive cofactor null vector of the degree 0 and 2 rows has coordinates equal up to signs to differences of these degree-2 moments. A difference of two numbers of distinct valuations has the smaller valuation. Hence the ratio of the first mass (width 1) to the second (width r) has valuation 2j: the numerator cofactor is the difference of the two larger widths' second moments (valuation 2j-1), while the denominator includes width 1 (valuation -1). Since the same ratio equals -B/A, we obtain v_2(B)-v_2(A)=2j. This is the three-atom instance of the distinct-width parity cofactor mechanism also used by A30 for four atoms.

Let g=gcd(|A|,|B|)>0, A=gu, B=gv, gcd(u,v)=1. Reflect if necessary so u>0. Then u is odd and v/r^2 is an odd integer. Set k=u-v!=0, C=kappa^2(R^2-1), D=kappa^2(r^2-1). The exact degree-2 moment equation, after canceling the common factor g and multiplying by 2 kappa^2, is

    2g^2 u v (u-v) = kappa^2 [(R^2-1)v-(R^2-r^2)u]
                    = -C k + D u.

Because gcd(k,u)=gcd(k,v)=1, it follows k|D. Set z=D/k in Z. Then

    C = u (z - 2 g^2 v).                                      (1)

Also u|C and v|kappa^2(R^2-r^2), by reducing the original equation modulo u and v. These divisor restrictions and (1) provide a finite exact test at fixed r,R,kappa: enumerate primitive nonzero u,v satisfying the restrictions (u>0, v/r^2 odd, k!=0, k|D), and retain positive integral squares g^2=(z-C/u)/(2v) with r|gv. Each retained choice yields the stated nonco-centered three-atom cancellation through degree 2. Conversely every such cancellation is in this list. The masses are then proportional to (gv,-gu,g(u-v)). Complex masses make no difference because the degree-0/1 nullspace is one-dimensional over C with a real rational generator.

## Unit density impossibility

For kappa=1, D=r^2-1>0, and |k|<=D, |z|<=D. Since |v|>=r^2 and u>0, v<0 would give k=u-v>r^2>D, impossible. Therefore v>=r^2. The right side in (1) is then strictly negative:

    u(z-2g^2 v) <= u(D-2r^2)<0,

contradicting C=R^2-1>0. This proves the unit-grid obstruction.

## Density-three example and exact checking

Take kappa=3, r=8, R=16, A=17, B=-64, g=1. The lattice condition holds because 8 divides -64. In (1), u=17,v=-64,k=81,z=7,C=2295,D=567, and 17(7+128)=2295. Thus the mixture with masses (-64,-17,81) at centers (17/3,-64/3,0) and widths (1,8,16) has zero moments 0,1,2. Its third moment is nonzero, verified by the exact denominator-cleared identities in the accompanying [Lean certificate](../sims/TripleDyadic26.lean). It is permitted also on every integer lattice density divisible by 3 (the example need not be rescaled). Lean 4.36.0-rc2 with warningAsError checks the integer sign/divisor impossibility and the example, including degree 3 nonvanishing; the analytic Gaussian moment formula and the short cofactor reduction above are not formalized in that file. Axiom reports: unitGridTripleImpossible uses propext and Quot.sound; densityThreeExample and densityThreeMoments use no axioms.

The exact obstruction is narrower than an exclusion of limiting critical clusters: approximate lower-moment suppression by varying width ratios is not the same as exact cancellation through degree 2. It also does not imply nonexistence of asymmetric four-atom critical packets. It establishes genuine lattice-density dependence of the exact extremal odd-moment problem, complements the four-atom 2-adic hierarchy already present in A30's work, and identifies a finite divisor search at fixed width scales. No original-problem count change; independent review and external novelty pending.
