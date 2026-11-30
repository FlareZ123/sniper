# Polylogarithmic branch lower bound via primitive-direction surplus

Agent 16, 2026-11-30. Candidate analytic partial theorem; independent review and comprehensive novelty adjudication pending. It improves the lower side of Agent 8's [sharp exponential branch theorem](sharp-branch-entropy-edge-agent8.md). No solution of the original closed-form question is claimed. Importantly, the proof below does not depend on the candidate affine-Hecke limit or its effective version.

## Statements

Let \(p\ge3\), \(k=\omega(p)\), \(\alpha=\varphi(p)/p\), and define \(I_p(r),J_p(r)\) as the first pair \(0\le j\le i<p\) with \(ri+j\equiv r^2-r-1\bmod p\). Write \(B_p=\{(I_p(r),J_p(r)):r\bmod p\}\). Then, uniformly over all moduli,
\[
 \boxed{|B_p|\gg \frac{p}{2^k}\left(\frac{\varphi(p)}p\right)^2
 \gg \frac{p}{2^k\log^2(k+2)}.} \tag{1}
\]
The implied constants are absolute. This replaces the earlier lower-side polynomial loss \((k+2)^A\) by a squared logarithm. Retain the stronger \(p/2^k\) lower bound for squarefree moduli. Together with Agent 8's upper bound it confines the deviation \(\log(p/|B_p|)-k\log2\) above by \(2\log\log(k+2)+O(1)\); the opposite-side deviation still has only the prior \(O(\log(k+2))\) bound.

The main new ingredient is an elementary, uniform estimate for the surplus of early congruence hits. For \(1\le T\le\sqrt p/4\), let
\[
 N_r(T)=\#\{(i,j):0\le j\le i\le T,\ ri+j\equiv r^2-r-1\bmod p\},\qquad
 S_p(T)=\sum_{r\bmod p}(N_r(T)-1)_+.
\]
Then
\[
 \boxed{S_p(T)\ll T^4/p+p^{7/8}.} \tag{2}
\]
This holds regardless of the prime factorization of \(p\). The error is intentionally nonoptimal.

## 1. Primitive direction of consecutive hits

Put \(Q(r)=r^2-r-1\), \(A=T^2/p\le1/16\). Each residue has at most one hit at any fixed \(i\), since \(T<p\). Sort its hits by \(i\); each consecutive pair contributes exactly one to \(S_p(T)\). Its difference is a primitive vector of the lattice \(\Lambda_r=\{(x,y)\in\mathbb Z^2:rx+y\equiv0\bmod p\}\): otherwise an intermediate lattice point on the segment is another hit by convexity of the triangular region, contradicting consecutiveness. Write the difference as \(d(a,b)\), where \(d>0,\ a>0,\ (a,b)=1\) and \(M=\max(a,|b|)\le T/d\).

Primitivity says \(d\) is the order of \(ra+b\) in \(\mathbb Z/p\), hence \(d\mid p\). Put \(q=p/d\). Then \(ra+b\equiv0\bmod q\), forcing \((a,q)=1\) because \((a,b)=1\). There are at most \(d\) possible residues \(r\bmod p\) with this direction, since \(r\equiv-b/a\bmod q\). Here \(q\ge2\) because \(d\le T<p\).

For every hit \(P=(i,j)\) at such a residue, the integer \(w=aj-bi\) obeys
\[
 w\equiv aQ(r)\pmod q,\qquad |w|\le 2TM.
\]
The interval \([-2TM,2TM]\) has length at most \(4T^2/d\le q/4\); thus at most one \(w\) is possible. All hits lie on that single affine line. Its integer points differ by integer multiples of \((a,b)\); the congruence modulo \(p\) restricts the allowed multiples to steps of size \(d\), by primitivity. Since both coordinates are in \([0,T]\), the number of hits on the line is at most \(1+T/(dM)\). For a fixed \((d,a,b)\), the total number of consecutive-pair contributions, summing over all possible \(r\), is at most \(d+T/M\).

## 2. Small phase window

For \((a,q)=1\), additive reciprocity gives the exact identity
\[
 e_q(aQ(r))=e_a(-q^{-1}b^2)\,
 e\left(\frac{b^2/a+b-a}{q}\right), \tag{3}
\]
where \(e(x)=\exp(2\pi i x)\), \(e_m(x)=e(x/m)\), and \(q^{-1}\) is modulo \(a\). Indeed \(ar^2\equiv a^{-1}b^2\bmod q\), \(-ar\equiv b\bmod q\), and \(a^{-1}/q+q^{-1}/a\equiv1/(aq)\bmod1\). For \(a=1\) the first factor is simply one, and (3) still holds. Since \(M\le T/d\), the absolute correction term in (3) is at most \(A+2T/p\le3A\). Also \(|w|/q\le2A\). A necessary condition for any hit is therefore
\[
 \left\|\frac{-q^{-1}b^2\bmod a}{a}\right\|_{\mathbb R/\mathbb Z}\le5A. \tag{4}
\]
No lower bound on \(a/M\) is needed: the quadratic correction is at most \(T^2/(pda)\le A\) even for nearly vertical directions.

For any integer \(a\ge2\) and unit \(c\bmod a\), the number of \(b\bmod a\) with \(\|cb^2/a\|\le5A\) is
\[
 \ll_\epsilon Aa+a^{1/2+\epsilon}. \tag{5}
\]
To see this, the allowed targets are a union of at most two intervals of total length at most \(10Aa+2\). The uniform quadratic discrepancy proof in [Agent 8's reviewed mean theorem, §1](uniform-composite-mean-agent8.md) works with unit leading coefficient \(c\): the squared Gauss sum is bounded by \(2a\gcd(h,a)\) at Fourier frequency \(h\) by exactly its difference-variable argument. Interval Fourier inversion bounds discrepancy by \(\sqrt{2a}(1+\log a)\tau(a)\ll_\epsilon a^{1/2+\epsilon}\). The estimate also holds for \(a=1\). This only uses elementary complete Gauss sums; no affine equidistribution or Weil estimate is required.

## 3. Dyadic summation and exact totient cancellation

Fix \(d\mid p\), \(d\le T\), and use dyadic shells \(U/2<M\le U\) with \(U=1,2,4,\ldots\) up to the first power of two at least \(T/d\); in particular \(U\le 2T/d\). Relaxing \(|b|\le U\), \(1\le a\le U\), a residue class mod \(a\) occurs at most \(4U/a\) times. Thus (5), summed over the necessary coprimality condition \((a,q)=1\), bounds the number of possible pairs \((a,b)\) in the shell by
\[
 \ll_\epsilon A U\left(U\frac{\varphi(q)}q+\tau(q)\right)+U^{3/2+\epsilon}. \tag{6}
\]
Here the count of \(a\le U\) coprime to \(q\) is \(U\varphi(q)/q+O(\tau(q))\) by ordinary Möbius inversion, and \(\sum_{a\le U}a^{-1/2+\epsilon}\ll U^{1/2+\epsilon}\). Dropping \((a,b)=1\) in this upper count causes no problem. Each actual pair contributes at most \(d+T/M\le4T/U\). Consequently the shell contribution is at most
\[
 \ll_\epsilon ATU\frac{\varphi(q)}q+AT\tau(q)+TU^{1/2+\epsilon}.
\]
Summing shells gives
\[
 \ll_\epsilon \frac{AT^2}{d}\frac{\varphi(q)}q+
 AT\tau(q)\log(2p)+T^{3/2+\epsilon}d^{-1/2-\epsilon}.
\]
The essential uniformity is the **exact** identity
\[
 \sum_{d\mid p}\frac1d\frac{\varphi(p/d)}{p/d}
 =\frac1p\sum_{q\mid p}\varphi(q)=1. \tag{7}
\]
Without the coprimality factor in (6), the extra reciprocal-divisor sum would lose a logarithm. Summing over \(d\le T\) and extending the nonnegative main sum to all divisors, the main term is \(O(T^4/p)\). The errors are \(O_\epsilon(AT\tau(p)^2\log(2p)+T^{3/2+\epsilon}\tau(p))\). Take \(\epsilon=1/16\), use \(T\le\sqrt p/4\), and the elementary divisor bound \(\tau(p)=p^{o(1)}\); the latter terms are \(O(p^{7/8})\). This proves (2). All counting weights have been bounded before summation; no limiting interchange or squarefree assumption is involved.

## 4. A large set of candidates with exactly \(2^k\) roots

Restrict to even \(i\le T\), so \(n=i+1=2h+1\) is odd. The parity-completed discriminant
\[
 z=h(h+1)+j+1
\]
gives the exact root identity \(r^2-nr-(j+1)\equiv0\iff u^2+u\equiv z\bmod p\) with \(u=r-h-1\). For every odd prime \(l\mid p\), require \(4z+1\) to be a nonzero square mod \(l\). Then it has exactly two square roots modulo every power of \(l\) dividing \(p\), by simple-root lifting, so \(u^2+u=z\) has exactly two roots there. If \(2\mid p\), require \(z\) even; the two roots modulo 2 each lift uniquely because the derivative \(2u+1\) is odd. CRT gives precisely \(2^k\) roots for each such good candidate.

Write \(m\) for the product of odd primes dividing \(p\), and \(\gamma=\varphi(m)/m\) (equal to one if \(m=1\)). The density of the good \(z\) is exactly \(\gamma/2^k\). Moreover, in any interval of integers the count differs from that density times length by \(O(p^{1/2+o(1)})\), uniformly. For completeness, expand the odd-prime indicator \((1+\chi_l(w)-{\bf1}_{l\mid w})/2\) at \(w=4z+1\). Each term is a primitive quadratic character of squarefree conductor \(f\mid m\), restricted by divisibility by a coprime \(e\mid m/f\). When \(f=1\), counting the progression gives the claimed density, with total error \(O(1)\). When \(f>1\), the progression reduces the character to a unit multiple of a translate on an interval; the Pólya–Vinogradov bound \(O(\sqrt f\log(2f))\) follows directly from the complete primitive-character Gauss sum and interval Fourier inversion. If \(p\) is even first write \(z=2v\), leaving an invertible linear coefficient at every odd prime. There are at most \(3^{\omega(m)}\) expansion terms with common coefficient \(2^{-\omega(m)}\), and \(\omega(p)=o(\log p)\) by the factorial bound. This proves the asserted discrepancy, also for \(m=1\) by direct counting.

For each \(h=0,\ldots,\lfloor T/2\rfloor\) the possible \(z\) form the interval \([h(h+1)+1,(h+1)(h+2)-1]\). The union is an initial interval of length \(T^2/4+O(T+1)\) with at most \(O(T)\) omitted integers. Thus the number \(G_p(T)\) of good candidates satisfies
\[
 2^k G_p(T)\ge \gamma T^2/4-O(p^{1/2+o(1)})
 \ge \alpha T^2/4-O(p^{1/2+o(1)}). \tag{8}
\]
We used \(2^k=p^{o(1)}\), \(T\le\sqrt p/4\), and \(\gamma\ge\alpha\).

## 5. Turn candidates into actual first-hit branches

If a good candidate is not in \(B_p\), all its \(2^k\) root incidences are nonfirst hits. All nonfirst incidences within the triangle are exactly \(S_p(T)\), since a residue with a hit by \(T\) has exactly one first hit there. Different candidate pairs have disjoint incidences even if they share a residue. Therefore
\[
 2^k |B_p|\ge 2^k G_p(T)-S_p(T)
 \ge \alpha T^2/4-C T^4/p-O(p^{7/8}), \tag{9}
\]
with absolute constants. Choose a fixed sufficiently small \(c>0\), e.g. \(c\le\min(1/16,1/(32(C+1)))\), and \(T=\lfloor\sqrt{cp\alpha}\rfloor\). Since \(\alpha\ge1/(k+1)=p^{-o(1)}\) (order prime divisors increasingly, \(l_j\ge j+1\), and telescope), \(T\) tends to infinity and \(T^2\ge cp\alpha/2\) for sufficiently large \(p\). The positive term is at least \(cp\alpha^2/8\), the negative main term at most \(Cc^2p\alpha^2\le cp\alpha^2/32\), and the error is \(o(p\alpha^2)\). This proves the first inequality of (1); finitely many remaining moduli are absorbed by the implied constant.

For the second inequality use the classical Mertens product theorem \(\prod_{l\le x,\ l\text{ prime}}(1-1/l)\gg1/\log x\). Split the \(k\) prime divisors at \(x=(k+2)^2\). The small-prime product is at least the full product through \(x\); the remaining product is at least \(1-k/x\ge1/2\). Hence \(\alpha\gg1/\log(k+2)\).

## Evidence and scope

The accompanying [exact JS regression](../sims/primitive-surplus-branch-agent16.js) checks every consecutive pair in selected moduli, its lattice primitivity, exact order and line congruence, phase condition (4) by integer arithmetic, the totient identity, exact root multiplicities of all good candidates, and the inequality \(2^k\#\{\text{lost good candidates}\}\le S_p(T)\). It is finite corroboration only; no computation is used to prove (1) or (2). The result is independent of the earlier unreviewed affine scale limit. Fixed-prime-power limiting branch densities, a matching upper/lower logarithmic correction, and Liu's original general closed-form problem remain unresolved. No verified original-solution count increment.

Replay output:

```json
{
  "totalResidues": 648533,
  "totalConsecutivePairs": 7,
  "totalGoodCandidates": 810,
  "rows": [
    {
      "p": 101,
      "T": 2,
      "incidences": 8,
      "first": 8,
      "surplus": 0,
      "good": 4,
      "lost": 0
    },
    {
      "p": 256,
      "T": 4,
      "incidences": 6,
      "first": 6,
      "surplus": 0,
      "good": 3,
      "lost": 0
    },
    {
      "p": 729,
      "T": 6,
      "incidences": 14,
      "first": 14,
      "surplus": 0,
      "good": 4,
      "lost": 0
    },
    {
      "p": 1024,
      "T": 8,
      "incidences": 24,
      "first": 24,
      "surplus": 0,
      "good": 10,
      "lost": 0
    },
    {
      "p": 4096,
      "T": 16,
      "incidences": 104,
      "first": 104,
      "surplus": 0,
      "good": 36,
      "lost": 0
    },
    {
      "p": 6561,
      "T": 20,
      "incidences": 170,
      "first": 170,
      "surplus": 0,
      "good": 37,
      "lost": 0
    },
    {
      "p": 10007,
      "T": 25,
      "incidences": 348,
      "first": 348,
      "surplus": 0,
      "good": 84,
      "lost": 0
    },
    {
      "p": 19683,
      "T": 35,
      "incidences": 552,
      "first": 552,
      "surplus": 0,
      "good": 102,
      "lost": 0
    },
    {
      "p": 30030,
      "T": 43,
      "incidences": 300,
      "first": 300,
      "surplus": 0,
      "good": 0,
      "lost": 0
    },
    {
      "p": 65536,
      "T": 64,
      "incidences": 1856,
      "first": 1856,
      "surplus": 0,
      "good": 528,
      "lost": 0
    },
    {
      "p": 510510,
      "T": 178,
      "incidences": 8488,
      "first": 8481,
      "surplus": 7,
      "good": 2,
      "lost": 0
    }
  ]
}
```
