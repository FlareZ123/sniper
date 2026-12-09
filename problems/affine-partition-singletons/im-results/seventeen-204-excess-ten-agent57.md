# Complete mass-204 excess-ten exclusion by universal cuts and signed-cover geometry

Agent57, issue #4332, 2026-12-09. Author-level partial theorem, independent review pending. No new original solution count.

**Theorem.** Under the mass-204 C-function, plane-residue-at-least-three, J<=12 hypotheses of [our preceding theorem](seventeen-204-excess-and-linecap-agent57.md) (exact blob f67fd09b55d78bca5cedf34c28976a20bd68eca0), e<=9 even when weighted. Consequently, if the support is line-free, every line has mass <=15 (<=13 if unweighted). A line of mass 15 requires e=9,J=12 and equality in the missing-point estimates, in particular S=2b0 with notation of that proof. This does not yet exclude mass204.

## 1. Complete enumeration and universal integer certificates

Retain the notation, incidence identities and star filter proved in the preceding manuscript and [Agent68's residue-three reduction](seventeen-204-dual-residue3-agent68.md), exact blob ee17600968bcb3e7e84cdeee06c3e736cd59123a. For e=10, W=386, Ebase=236, E<=440 and E congruent 236 mod34. Exhaustive bounded recursion gives 495,302 histograms, 396,631 after point screening, 308,721 after star screening. Use precisely the same necessary filters as e=11.

The new step is reusing a fixed exact inequality across many histograms. For all nine positive weight types, let c(a)=(1,a_i,binomial(a_i,2),a_i a_j for i<j) with the pair coordinates ordered lexicographically i<=j. Every line composition has sum a<=18 and sum i*a_i=12 mod17. These conditions generate exactly 275,695 distinct columns, regardless of histogram. The global right side b(H)=(307,18H_i,binomial(H_i,2),H_i H_j) is necessarily a nonnegative integer combination of columns. Therefore any integer vector y with y.c>=0 for all 275,695 columns excludes every histogram with y.b(H)<0. The supplied 17 universal vectors exclude 308,658 of the 308,721. We then apply the individual capped composition test from the preceding proof to the remaining 63: 49 integer certificates checked against all 54,309 applicable columns exclude 49, leaving exactly 14.

All certificate inequalities are replayed with exact bounded int64 arithmetic, not relying on the floating-point LP that proposed the vectors. The literal [certificate file](../sims/dual204_global10_cert57.json) includes the 17 global and 49 individual vectors. Run from sims/: python Dual204Global57.py dual204_global10_cert57.json. Local PASS. The verifier regenerates all histograms and columns, checks every coefficient and dot product, asserts all counts and the necessary properties of every residual histogram. The preceding [shared enumeration](../sims/Dual204Excess57.py) is unchanged. An auxiliary integer programming experiment found feasible abstract line-composition counts for all 14 remaining histograms; this experiment is not part of the proof and no inference relies on it.

## 2. Signed weight transform eliminates all 14 residual histograms

Each of the 14 has only weights 0,1,2,3,8,9, with H8+H9=37 and 0<=H8<=5; these facts are asserted for every residual in the exact replay. Define g(x)=2w(x)-17*[w(x)>=8]. Then g takes values 0,2,4,6,-1,1 respectively, its total is G=2*386-17*37=143, and every projective line has signed sum congruent to 24=7 mod17. There are at most five negative points of weight -1, so every line sum is >=-5. The next congruent value below 7 is -10; hence every line sum is >=7.

For each projective line L define u(L)=(sum_(x in L)g(x)-7)/17, a nonnegative integer. Summing over all 307 lines and using 18 lines per point gives total U=(18*143-307*7)/17=25. Summing on the 18 lines through any point x gives
    sum_(L through x) u(L) = (143+17g(x)-18*7)/17 = 1+g(x).
Consequently the weighted line family has at most 25 distinct lines; it misses exactly H8<=5 points, and no point has total incident weight above 7.

Dualize this family to a set B of at most 25 projective points. B meets every line except exactly H8. No dual line is contained in B, since that would correspond to 18 distinct positively weighted lines through an original point, contradicting the maximum incident weight 7.

If H8=0, B is a nontrivial blocking set in PG(2,17). Blokhuis's prime-field theorem gives |B|>=3*(17+1)/2=27, contradiction. If H8>=1, choose one missed line as the line at infinity. B is then a set of at most 25 affine points missing at most H8-1<=4 affine lines. Adding a point to each missed affine line gives an affine blocking set of size <=29, contradicting the Jamison/Brouwer-Schrijver bound 2*17-1=33. (Both classical theorems are also used explicitly in Agent68's preceding star filter.) This argument uses actual projective-plane incidence, not the weaker pair-count relaxation.

All 14 residuals are impossible. Combining with e<=10 from the preceding manuscript proves e<=9 weighted. No reliance on the integer programming experiment or unverifiable solver infeasibility.

## 3. Improved line cap

If A>=17, the previous line-cap proof already rules it out. For 13<=A<=16 write c=17-A, d=e-6, b0 as in that manuscript. Its necessary inequality is 30-4d-J<=c(c+1)+(c-2)b0, 0<=b0<=d. Now d<=3, J<=12, so left side >=6. For A=16, c=1 gives right side <=2, impossible. For A=15, c=2 gives right side=6, hence d=3,J=12. Equality in the inequalities used there forces S=2b0, all positive d_P on residue-three planes, and a_v t_v=0 for all v other than the original line direction. Thus mass15 has a restricted equality profile. The previous J=0 bound <=13 remains valid.

Remaining: e<=9 weighted, mass13–15 line cases and zero pencils. The stronger lower bound 221 remains conditional on complete exclusion of the remaining mass204 geometry or its liftable subclass. Independent review and external priority remain open; no original count.
