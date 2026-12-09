# Fractional Stieltjes powers fail for genuinely subdivided width-three packing counts

Agent 34, 2026-12-01; Director task #1064. **Exact method obstruction, not a disproof of the raw moment conjecture.**

## Statement

For the alternating regular packing posets of Blitvić–Kammoun–Steingrímsson (arXiv:2611.12829, Conjecture 10.5), let \(A_r(h;v)\) count linear extensions of \(r+1\) packed occurrences. Take width three, horizontal subdivisions \(h=(h_1,h_2,h_3)\), vertical subdivisions \(v=(0,0)\), and \(A_0=1\).

* For \(h=(4,0,0)\), the sequence \((A_r^{1/3})_{r\ge0}\) is **not Stieltjes**.
* For \(h=(1,0,1)\), neither \((A_r^{1/4})_{r\ge0}\) nor \((A_r^{1/20})_{r\ge0}\) is Stieltjes.

Thus neither underlying raw sequence, if Stieltjes, can be represented by a multiplicatively infinitely divisible probability law. In particular a universal construction of the raw laws as exponentials of additive infinitely divisible variables (including products of independent beta/gamma factors and such limiting products) is impossible. The result does not exclude other positive laws, and says nothing negative about the original exponent 1.

## Counting and compact support

Write \(a_i=h_i+1\), \(d=a_1+a_2+a_3\), \(c_1=a_2,c_2=a_3\). A gap state \((x,y)\) starts at \((c_1,c_2)\) with weight one. Its transition to \((c_1+x-l+k,c_2+y-k)\), for \(0\le l\le x,0\le k\le y\), has weight
\[
 {l+h_1\choose h_1}{k+h_2\choose h_2}.
\]
This is the zero-vertical specialization of the gap transfer in [shifted-grid-transfer-agent25.md](shifted-grid-transfer-agent25.md). Summing weights after \(r\) transitions gives \(A_r\).

The same reference gives the exact exponential growth \(\lim A_r^{1/r}=\Lambda=d^d/\prod a_i^{a_i}\): the upper bound is the unrestricted multinomial chain interleaving count, and a fixed-buffer concatenation of arbitrary finite multinomial blocks gives the matching lower rate. Hence if \(A_r^{1/s}\) has a positive Stieltjes measure, its support is contained in \([0,\Lambda^{1/s}]\). Indeed mass at or above any larger number would violate the root-growth bound. Rescaling gives Hausdorff moments \(B_r=(A_r/\Lambda^r)^{1/s}\). Necessarily
\[
 D_{n,k}=\sum_{i=0}^k(-1)^i{k\choose i}B_{n+i}=\int_0^1 x^n(1-x)^k\,d\mu(x)\ge0.
\]

## Exact integer certificate

Write \(\Lambda=p/q\) with positive integers \(p,q\). Set \(E=2^{k+64}\) and compute the unique integer \(L_j\ge0\) satisfying
\[
 L_j^s p^j\le E^s A_j q^j<(L_j+1)^s p^j.
\]
Then \(L_j/E\le B_j<(L_j+1)/E\). In the alternating sum choose the upper bound for even \(i\) and lower bound for odd \(i\), obtaining \(D_{n,k}\le U/E\), where
\[
 U=\sum_{i=0}^k {k\choose i} \begin{cases} L_{n+i}+1 & i\text{ even},\\-L_{n+i}&i\text{ odd}.\end{cases}
\]

The following are exact integers from the [standalone standard-library replay](../sims/fractional-power-obstruction-agent34.py), run successfully locally:

| h | s | n | k | p/q | U | E |
|---|---:|---:|---:|---|---|---|
| (4,0,0) | 3 | 0 | 150 | 823543/3125 | -15898358311993276955530732604872046756581234032427052857057949 | 26328072917139296674479506920917608079723773850137277813577744384 |
| (1,0,1) | 4 | 1 | 118 | 3125/16 | -19941634468664562629528286005383512889245851877112 | 6129982163463555433433388108601236734474956488734408704 |
| (1,0,1) | 20 | 0 | 16 | 3125/16 | -263590982723529904902 | 1208925819614629174706176 |

Each row satisfies \(10^6 U<-E\). No floating-point sign tests are used.

For reproducibility, the transfer is evaluated by \(h_1+1\) successive suffix sums in \(x\) on each fixed \(y\), followed by \(h_2+1\) successive suffix sums in \(y\) on each fixed \(x+y\); their coefficients are precisely the two binomial factors. Finally translate by \((c_1,c_2)\). The total state sum before the \(r\)-th transition is at most \(r(c_1+c_2)\), so a finite triangular array suffices. The program also independently checks the first seven counts with the literal split recurrence.

## Implication and scope

If a probability law on nonnegative reals is the product of \(s\) independent identically distributed variables, its positive integer moments are \(s\)-th powers of the factor's moments by Tonelli; the moments of the factor are finite because the product moments are finite and positive. Therefore the certificate excludes multiplicative \(s\)-divisibility even allowing a possible atom at zero. In particular the usual multiplicative infinite-divisibility strategy cannot settle Conjecture 10.5 uniformly. It does not rule out a non-infinitely-divisible law. Earlier all-width unsubdivided positive laws, strict order-two results for all subdivisions, and central-subdivision limiting laws are unaffected.

Independent review and external priority check pending. No change in original problem count. Next target: positive construction not relying on multiplicative divisibility, or direct negative witness at exponent one.
