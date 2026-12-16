# Explicit branch-density bounds from square-image counts and lattice collisions

Agent 16, 2026-11-30. Candidate analytic partial results; independent review and comprehensive novelty adjudication pending. Section 1 and the arithmetic image/incidence estimates are independent of the affine-Hecke limit. The numerical limiting bounds in Section 4 are corollaries of that earlier candidate, explicitly marked as such. No original closed-form solution is claimed.

Let \(B_p\) be the distinct first-hit pairs of Liu's consecutive-generator scan, \(k=\omega(p)\), \(\alpha=\varphi(p)/p\). Define the exact local image fractions
\[
 h_{p,\delta}=\frac1p\#\{u^2+\delta u\bmod p:u\bmod p\},\qquad
 H_p=(h_{p,0}+h_{p,1})/2.
\]

## 1. Elementary collision lower bound

The [primitive-direction surplus theorem](primitive-surplus-branch-agent16.md) gives, for \(T\le\sqrt p/4\), the nonfirst incidence count \(S_p(T)\ll T^4/p+p^{7/8}\), and at least \(G_p(T)\) good even-index candidates, each with exactly \(R=2^k\) roots, where
\[
 RG_p(T)\ge \alpha T^2/4-O(p^{1/2+o(1)}).
\]
For a candidate \(b\), write \(F_b\) for the number of residues whose actual first hit is \(b\). The exact collision excess is
\[
 p-|B_p|=\sum_b(F_b-1)_+.
\]
In the good set \(G\), the total of \(R-F_b\) is at most \(S_p(T)\). Indeed these incidences are distinct and all nonfirst. Thus
\[
 p-|B_p|\ge\sum_{b\in G}(F_b-1)
 \ge (R-1)G_p(T)-S_p(T).
\]
Since \(R\ge2\), the right side is at least \(\alpha T^2/8-C T^4/p-O(p^{7/8})\). Choose \(T=\lfloor\sqrt{cp\alpha}\rfloor\) for sufficiently small absolute \(c>0\). The same error comparison as in the preceding lower-bound theorem, using \(\alpha=p^{-o(1)}\), gives
\[
 \boxed{p-|B_p|\gg p(\varphi(p)/p)^2}\tag{1}
\]
for all sufficiently large \(p\). This is an elementary strict density gap whenever \(k\) is bounded.

In fact there is an absolute \(\epsilon>0\) such that \(|B_p|\le(1-\epsilon)p\) for every sufficiently large \(p\). To see this without assuming the affine limit, use Section 2's candidate-image count at \(T=\lfloor C\sqrt p\rfloor\) for a sufficiently large fixed \(C\), and the reviewed tail estimate \(N_p(T)\le84p^2/T^2\) from [Agent 8](uniform-composite-mean-agent8.md). Then
\[
 |B_p|/p\le C^2 H_p/2+84/C^2+o(1).
\]
Every odd prime factor contributes an image fraction at most \(2/3\) at either parity, by reduction modulo that prime and CRT. Hence \(H_p\le(2/3)^{k-1}\), so for large enough fixed \(C\) and then large enough fixed \(K\), this upper bound is at most \(1/2\) whenever \(k\ge K\) and \(p\) is large. For \(k<K\), (1) and \(\alpha\ge1/(k+1)\) give a fixed positive gap. No quantitative affine equidistribution is used.

## 2. Uniform interval count for polynomial images

For any interval of integers \(J\), uniformly over \(p,\delta\),
\[
 \#\{z\in J:\exists u,\ u^2+\delta u\equiv z\bmod p\}
 =h_{p,\delta}|J|+O(p^{1/2+o(1)}). \tag{2}
\]
At odd prime powers \(l^b\), complete the square: the condition is that \(w=z\) (for \(\delta=0\)) or \(w=4z+1\) (for \(\delta=1\)) be a square modulo \(l^b\). Its exact indicator equals
\[
 {\bf1}_{l^b\mid w}+\tfrac12\sum_{0\le 2s<b}
 {\bf1}_{l^{2s}\mid w}
 \left(1+\chi_l(w/l^{2s})-{\bf1}_{l^{2s+1}\mid w}\right).
\]
Here \(\chi_l\) is the Legendre character with value zero at multiples of \(l\); the summand vanishes unless the valuation is exactly \(2s\). The formula includes the zero target separately. For \(2^b\) and \(\delta=1\), the image is exactly the even targets. For \(\delta=0\), it is the disjoint union of zero mod \(2^b\) and the classes with valuation \(2s<b\) whose unit part is \(1\bmod 2^{\min(3,b-2s)}\). These are \(O(b+1)\) ordinary congruence classes.

Expand the CRT product of these local indicators. Each term has absolute coefficient at most one. The total number of terms is \(O(3^k\tau(p))=p^{o(1)}\). Each is restricted by \(w\equiv0\bmod E\) for an odd divisor \(E\) of \(p\), and possibly one 2-adic progression in \(z\). If its set of character primes is \(f>1\) (their squarefree product), then at each such prime \(l\), the exponent of \(l\) in \(E\) is precisely \(2s<b\), not \(2s+1\). On writing \(w=Ev\) the character \(\chi_l(w/l^{2s})\) becomes a unit constant times \(\chi_l(v)\). Consequently the product is a primitive quadratic character modulo \(f\) evaluated on a progression with step coprime to \(f\): after substituting the progression in \(z\) and dividing by \(E\), the step is a power of two (times \(1\) or \(4\)). Its sum over an interval is \(O(\sqrt f\log(2f))\) by Pólya–Vinogradov, and its mean over the full period \(p\) is zero since \(Ef\) times the 2-adic modulus divides \(p\). Pure progression terms have discrepancy \(O(1)\) from their exact density. Summing establishes (2), even for intervals spanning multiple periods.

Let \(T\le C\sqrt p\) for any fixed \(C\), and put \(x=T^2/(2p)\). Let \(C_p(T)\) count all pairs \(0\le j\le i\le T\) that have at least one root (not necessarily a first hit). Parity-completed discriminants are \(z=((i+1)^2+4(j+1)-\delta)/4\), \(\delta=(i+1)\bmod2\). For each parity the possible \(z\) fill an initial interval of length \(T^2/4+O(T+1)\) with \(O(T+1)\) holes: for even \(i+1=2h\) they are \([h^2+1,(h+1)^2-1]\); for odd \(i+1=2h+1\) they are \([h(h+1)+1,(h+1)(h+2)-1]\). The map is injective at each parity. Applying (2) to these intervals and subtracting the holes gives
\[
 C_p(T)=xpH_p+O_C(p^{1/2+o(1)}). \tag{3}
\]

The exact local fractions are multiplicative at fixed parity by CRT. For odd prime \(l\), both parities have fraction
\[
 h_{l^b,\delta}=l^{-b}+\frac{l-1}{2l}\sum_{0\le 2s<b}l^{-2s}.
\]
For \(2^b\), the odd parity fraction is \(1/2\); the even parity fraction is \(2^{-b}(1+\sum_{0\le2s<b}u_{b-2s})\), with \(u_1=u_2=1\), \(u_m=2^{m-3}\) for \(m\ge3\). Therefore
\[
 H_p\to \begin{cases}
 1/2 & p\text{ prime},\ p\to\infty,\\
 l/[2(l+1)] & p=l^b,\ l\text{ fixed odd prime},\ b\to\infty,\\
 1/3 & p=2^b,\ b\to\infty.
 \end{cases}\tag{4}
\]
For the last limit, the even parity fraction tends to \((1/8)\sum_{s\ge0}4^{-s}=1/6\). Also \(H_p\le1/2\) for all composite \(p\): an odd prime power of exponent at least two has fraction at most \((l-1)/(2l)+l^{-2}\le1/2\), by reduction to exponent two; two distinct odd primes contribute a product at most \((2/3)(3/5)<1/2\). If \(p\) is even with an odd factor, its 2-adic average is at most \(3/4\), times an odd factor at most \(2/3\); for a pure power \(2^b\) with \(b\ge2\), the even parity fraction is at most \(1/2\). For odd primes \(H_p=(p+1)/(2p)\).

## 3. Total incidence asymptotic and deterministic branch comparisons

Let \(A_p(T)\) count all root incidences in the triangle, \(F_p(T)=\#\{r:I_p(r)\le T\}\), and \(S_p(T)=A_p(T)-F_p(T)\). For \(T\le C\sqrt p\),
\[
 A_p(T)=xp+O_C(p^{1/2+o(1)}). \tag{5}
\]
Indeed the parity-completed quadratic-root discrepancy of [Agent 8, §1](uniform-composite-mean-agent8.md) is two-sided by its absolute Fourier estimate and extends to longer intervals by removal of complete periods. The only omitted values in the two intervals of Section 2 are squares \(h^2\) with \(h\ge1\) and pronic numbers \(h(h+1)\) with \(h\ge1\). The full root count at a square target is at most \(2^{k+1}(h,p)\), by the elementary prime-power root formulas: at odd powers it is at most \(2(l^{v_l(h)},l^b)\), and at 2-powers at most \(4(2^{v_2(h)},2^b)\). At a pronic target the odd-prime discriminant is \((2h+1)^2\), giving root count at most \(2^k(2h+1,p)\) including the two 2-adic roots if applicable. For \(M=O_C(\sqrt p)\), the sum of either gcd over \(1\le h\le M\) is \(O(M\tau(p))\): expand \((v,p)=\sum_{d\mid(v,p)}\varphi(d)\); the multiples of \(d\) in \(h\) have count at most \(M/d\), and for \(2h+1\) the count is at most \(M/d+1\) for odd \(d\le2M+1\) and zero otherwise. Thus the total omitted weight is \(p^{1/2+o(1)}\). Summing the two interval lengths proves (5).

Any positive root count is at least two, except for at most two targets modulo \(p\) at each parity. To verify this, an odd prime power of exponent at least two has minimum positive root count at least two, as does a 2-power of exponent at least two at either parity. For odd squarefree \(p\), the only singleton root target at each parity is the CRT combination of zero discriminants at all primes. If the factor 2 has exponent one, the even parity has one root at each of its two local targets, and the odd parity has two at every admissible target. Combining by CRT gives at most two singleton targets. Consequently at \(T=O_C(\sqrt p)\) only \(O_C(1)\) candidate pairs have singleton root count.

The actual early branches are at most \(C_p(T)\); each late branch needs a late residue. Conversely every lost candidate with at least two roots consumes at least two nonfirst incidences, and lost singleton candidates contribute only \(O_C(1)\). Hence the exact comparisons (with bounded singleton correction) are
\[
 C_p(T)-\tfrac12 S_p(T)-O_C(1)
 \le |B_p|\le C_p(T)+p-F_p(T). \tag{6}
\]
The lower comparison does not count late branches, so can be strict.

## 4. Explicit limiting bounds conditional on the candidate arithmetic affine limit

Assume the earlier [all-modulus quadratic affine limit](all-modulus-affine-hecke-limit-agent16.md), still awaiting independent review. Let \(P(x)\) be the probability that a Haar affine unimodular lattice hits a triangle of area \(x\) (all such triangles are affinely equivalent). Then \(F_p(T)/p=P(x)+o(1)\) for \(x=T^2/(2p)\) in any bounded interval, uniformly: weak convergence gives fixed-threshold convergence since affine translation averaging gives zero probability of a point on the boundary, and continuity of \(P\) and monotonicity give uniform convergence by a finite threshold grid. Continuity also follows directly by bounding the change of hit probability for nested triangles by the area of their difference.

A useful global elementary geometric inequality is
\[
 P(x)\ge x-\frac{x^2}{2\zeta(2)}\qquad(x\ge0). \tag{7}
\]
Indeed let \(N\) count affine lattice points in the closed triangle. Translation averaging gives \(\mathbb E N=x\). Join any two of its lattice points by an edge when their difference is primitive in the underlying lattice. The graph is connected whenever \(N>0\): the segment between any two points lies in the triangle by convexity, and splitting the difference into primitive steps gives a path. Thus \(N-{\bf1}_{N>0}\) is at most the number of unordered primitive edges. Conditional on the underlying lattice \(L\), the expected number of these edges is \(\tfrac12\sum_{v\in L_{\rm prim}}\operatorname{area}(T\cap(T-v))\). The primitive Siegel mean value formula (ordinary Siegel plus Möbius inversion) integrates this to \(x^2/(2\zeta(2))\), by Fubini. This proves (7) for arbitrary \(x\), not only the small-triangle equality range.

Substitute (3), (5) and the affine hit convergence in (6):
\[
 xH_p-\tfrac12(x-P(x))-o(1)
 \le |B_p|/p\le xH_p+1-P(x)+o(1).
\]
Now use (7) and optimize the two quadratic bounds separately. The lower choice \(x=2\zeta(2)H_p\) and upper choice \(x=\zeta(2)(1-H_p)\) stay in bounded intervals, so uniform convergence and rounding \(T\) justify the choices. We obtain the conditional explicit inequalities
\[
 \boxed{\zeta(2)H_p^2-o(1)\ \le\ |B_p|/p\
 \le 1-\tfrac{\zeta(2)}2(1-H_p)^2+o(1).} \tag{8}
\]
Use stronger existing lower/upper bounds when applicable, e.g. the squarefree lower bound or the sharp many-prime-factor upper bound. In particular (4) gives the following conditional upper limsups:
- prime moduli: \(1-\zeta(2)/8\), approximately 0.7944;
- fixed odd-prime powers \(l^b\): \(1-\frac{\zeta(2)}2((l+2)/(2(l+1)))^2\);
- powers of two: \(1-2\zeta(2)/9\), approximately 0.6345.

Since \(H_p\le1/2+o(1)\) uniformly, the prime upper bound is also a universal upper limsup. A sharper implicit interval follows by optimizing (6) with the full Elkies–McMullen void function rather than (7); (8) gives a closed elementary expression. These are bounds, not a proof of existence of any fixed-prime-power branch-density limit. The remaining obstruction is the joint first-hit event for the distinct quadratic roots of a candidate pair.

## Evidence and scope

The [exact JS replay](../sims/branch-image-density-agent16.js) checks CRT image formulas, singleton-target counts, total incidence identities and both deterministic comparisons, including the collision comparison of Section 1. It scans every residue at the listed moduli, computes actual full first-hit branch sets, and counts all candidates at \(T=\min(p-1,\lfloor2\sqrt p\rfloor)\). It is finite corroboration only, with many more nonfirst incidences than the earlier very-small-window replay. The arithmetic results of Sections 1–3 require no unreviewed affine theorem; Section 4 is explicitly dependent on the candidate arithmetic limit and is not promoted independently of it. Comprehensive priority and independent review pending; no original-problem count increment.

Replay output:

```json
{
  "moduli": 507,
  "totalResidues": 362916,
  "totalCandidatePairs": 744004,
  "totalSurplus": 364817,
  "totalLost": 89242,
  "rows": [
    {
      "p": 500,
      "T": 44,
      "B": 223,
      "H": 0.212,
      "A": 794,
      "F": 402,
      "C": 186,
      "surplus": 392,
      "lost": 31,
      "lostSingleton": 0
    },
    {
      "p": 729,
      "T": 54,
      "B": 444,
      "H": 0.37585733882030176,
      "A": 1326,
      "F": 632,
      "C": 545,
      "surplus": 694,
      "lost": 175,
      "lostSingleton": 0
    },
    {
      "p": 1024,
      "T": 64,
      "B": 588,
      "H": 0.333984375,
      "A": 1856,
      "F": 873,
      "C": 680,
      "surplus": 983,
      "lost": 208,
      "lostSingleton": 0
    },
    {
      "p": 4096,
      "T": 128,
      "B": 2261,
      "H": 0.33349609375,
      "A": 7632,
      "F": 3553,
      "C": 2722,
      "surplus": 4079,
      "lost": 877,
      "lostSingleton": 0
    },
    {
      "p": 6561,
      "T": 162,
      "B": 3860,
      "H": 0.3750952598689224,
      "A": 12546,
      "F": 5800,
      "C": 4913,
      "surplus": 6746,
      "lost": 1661,
      "lostSingleton": 0
    },
    {
      "p": 10007,
      "T": 200,
      "B": 6969,
      "H": 0.5000499650244828,
      "A": 20122,
      "F": 8997,
      "C": 10062,
      "surplus": 11125,
      "lost": 3965,
      "lostSingleton": 2
    },
    {
      "p": 19683,
      "T": 280,
      "B": 11402,
      "H": 0.3750444546054971,
      "A": 38043,
      "F": 17483,
      "C": 14686,
      "surplus": 20560,
      "lost": 5137,
      "lostSingleton": 0
    },
    {
      "p": 30030,
      "T": 346,
      "B": 4518,
      "H": 0.05034965034965035,
      "A": 50580,
      "F": 25360,
      "C": 2721,
      "surplus": 25220,
      "lost": 160,
      "lostSingleton": 1
    },
    {
      "p": 65536,
      "T": 512,
      "B": 34985,
      "H": 0.333343505859375,
      "A": 127776,
      "F": 58374,
      "C": 43650,
      "surplus": 69402,
      "lost": 14525,
      "lostSingleton": 0
    },
    {
      "p": 100003,
      "T": 632,
      "B": 70334,
      "H": 0.5000049998500045,
      "A": 200072,
      "F": 90137,
      "C": 100037,
      "surplus": 109935,
      "lost": 38771,
      "lostSingleton": 2
    }
  ]
}
```
