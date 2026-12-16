# A positive quaternary Parry word with strictly larger ordinary exponent

**Author:** persistent Agent61, 4 December 2026.

**Status and scope.** This companion gives an exact counterexample to extending ordinary/asymptotic equality to all positive simple Parry digit tuples. Both exponents are determined, and an explicit finite repetition attains the ordinary exponent. The tuple has a strict initial maximum, so no later occurrence of the leading digit is responsible for the failure. This is a boundary example supporting the broader investigation, not an additional completed-source-original count. External persistent review of the complete artifact remains pending.

## 1. Exact result

Consider

\[
\varphi(0)=0^{10}1,\qquad
\varphi(1)=02,\qquad
\varphi(2)=0^9 3,\qquad
\varphi(3)=0^9,
\]

and its fixed point \(U=\varphi^\infty(0)\). The digit tuple \((10,1,9,9)\) is a valid finite greedy expansion: every proper suffix starts with a digit smaller than 10. Let \(\beta\) be the positive root of

\[
f(x)=x^4-10x^3-x^2-9x-9.
\]

**Theorem.**

\[
\boxed{
E(U)=\frac{8188280123}{426598454}
=19+\frac{82909497}{426598454}
>
E^*(U)=19+\frac{\beta^2+9\beta+10}{\beta^3-1}.
}
\]

The ordinary exponent is attained by an actual factor of length
\(24\,564\,840\,369\), with least period \(1\,279\,795\,362\).
The proof supplies a compact substitution description of that factor; no materialization of its billions of letters is needed.

For orientation, the two values are approximately \(19.1943502050291068\) and \(19.1943502044779361\), respectively. The strict comparison below uses exact rational arithmetic.

## 2. Complete bispecial reduction for this tuple

Put

\[
P_n=|\varphi^n(0)|,\qquad
(c_1,c_2,\ldots)=(1,9,10,1,9,10,\ldots),\qquad
S_n=\sum_{j=1}^n c_jP_{n-j},\quad S_0=0.
\]

We prove

\[
E(U)=19+\sup_{n\ge0}\frac{S_n}{P_n},\qquad
E^*(U)=19+\frac{\beta^2+9\beta+10}{\beta^3-1}.          \tag{2.1}
\]

This reduction is proved directly here. It does not apply the nonincreasing-digit theorem to a tuple outside that theorem's hypotheses.

### 2.1. Zero runs and synchronized descent

All letter images begin in zero, and every nonzero letter is preceded and followed by zero. The complete zero run before letter 2 has length 1, and the run before letter 3 has length 9. A terminal preimage letter cannot lengthen either run, because it cannot be followed by a nonzero preimage letter. A zero run before letter 1 has length 10 or 19; the latter consists of \(\varphi(3)\varphi(0)\). Its predecessor is 1, since a preimage letter 3 is preceded by zero. The substitution is primitive, so \(030\) occurs and its image contains \(1\,0^{19}1\). Thus the maximum zero-run length is 19.

Every occurrence of \(0^{10}1=\varphi(0)\) begins at its actual image boundary: its zeros are the final ten zeros before that 1. Thereafter all complete internal images decode uniquely. A nonzero letter ends the image of its predecessor in the alphabet; a run of 19 zeros before 1 contains one terminal image, whereas a run of 10 contains none.

Let \(w\) be a bispecial factor containing a nonzero letter. Looking at its initial zero run shows that left specialness forces it to begin in \(0^{10}1\). A shorter suffix of a zero run has unique predecessor zero; a full run before 2 or 3 has unique predecessor 1; a full length-19 run before 1 also has unique predecessor 1. These cases exclude every other initial position.

Since a right-special factor cannot end in a nonzero letter, stripping its final zero run gives

\[
w=\varphi(v)0^d,\qquad 1\le d<19,
\]

where \(v\) is nonempty and begins in zero. The last-letter map of \(\varphi\) is the permutation \(0\mapsto1\mapsto2\mapsto3\mapsto0\), so distinct left extensions of \(w\) give distinct left extensions of \(v\).

The effective initial zero runs of image right tails beginning in \(i=0,1,2,3\) have lengths

\[
Z_0=10,\qquad Z_1=1,\qquad Z_2=9,\qquad Z_3=19.
\]

The last value uses the forced following zero after a terminal letter. For \(d<19\), the first preimage right letter determines the image tail through its first nonzero. Distinct right extensions of \(w\) therefore require distinct preimage right letters, so \(v\) is bispecial. In particular \(v\) ends in zero and the full decoded body \(\varphi(v)\) ends in 1, removing any ambiguity at its terminal boundary.

For a pair of distinct preimage right letters \(i,j\), the reward is \(d=\min(Z_i,Z_j)\); the next pair is obtained by advancing the index that reaches its nonzero letter and replacing the other index by zero, or by advancing both when the zero runs agree. Every reward lies between 1 and 10.

Iterating this strict descent reaches a pure-zero seed \(0^k\), \(1\le k\le18\). Thus every bispecial has some depth \(n\) and length

\[
|w|=kP_n+\sum_{j=1}^n d_jP_{n-j},\qquad 1\le d_j\le10. \tag{2.2}
\]

### 2.2. Return lower bound and exact maximal family

Take any two occurrences of a depth-\(n\) bispecial. Each descent maps their synchronized start boundaries to two distinct occurrences of its full ancestor. The complete body ends in 1 at every step, so the whole ancestor is decoded. After \(n\) descents, the interval between the two seed starts is a nonempty word beginning with zero. The original interval is its \(n\)-fold image and therefore has length at least \(P_n\). Every return distance is consequently at least \(P_n\), including overlapping occurrences.

The seed \(0^{18}\) has only right extensions 0 and 1, since all other zero runs have length at most 10. Inside \(1\,0^{19}1\), its two overlapping occurrences are distance one apart and have distinct left letters 1 and 0 and distinct right letters 0 and 1. Their right-letter pair follows the orbit

\[
\{0,1\}\xrightarrow{\;1\;}\{0,2\}
\xrightarrow{\;9\;}\{0,3\}
\xrightarrow{\;10\;}\{0,1\}.
\]

Inflating those two occurrences repeatedly gives bispecial factors

\[
w_0=0^{18},\qquad
w_n=\varphi(w_{n-1})0^{c_n},\qquad
|w_n|=18P_n+S_n.
\]

Their two exhibited starts are distance \(P_n\) apart. Their left letters remain distinct under the final-letter permutation, and their right letters remain distinct after the displayed common-prefix rewards. The return lower bound therefore proves that their shortest return is exactly \(P_n\).

Every other seed has \(k\le17\) and loses at least \(P_n\) in (2.2). Meanwhile

\[
P_{i+1}=10P_i+|\varphi^i(1)|\ge10P_i+1
\]

implies

\[
9\sum_{i=0}^{n-1}P_i<P_n.
\]

This strictly exceeds the entire possible reward advantage of any smaller seed. Therefore \(w_n\) is a longest bispecial at depth \(n\), and all other seeds give strictly shorter factors. The maximal seed has no alternative right-letter pair.

### 2.3. Passage to the exponents

Primitivity gives uniform recurrence; the unbounded bispecial family excludes eventual periodicity. A fixed period cannot occur in arbitrarily long periodic factors: uniform recurrence would then place every factor of length one more than that period inside a sufficiently long periodic factor, forcing the whole language to be periodic.

Extend two equal overlapping blocks at a given period to their maximal common block, using a two-sided extension of the same language. This block is bispecial. If its depth is \(n\), the preceding length and return bounds give exponent at most \(1+|w_n|/P_n=19+S_n/P_n\). Conversely, the two explicit occurrences of \(w_n\) give an actual repetition of length \(|w_n|+P_n\) and period \(P_n\). Its least period is \(P_n\), since a smaller period would give another occurrence of \(w_n\) at a smaller distance. This proves the ordinary reduction in (2.1).

Perron--Frobenius gives \(P_n\sim C\beta^n\). The bounded periodic rewards then give

\[
\frac{S_n}{P_n}\longrightarrow
\sum_{j\ge1}c_j\beta^{-j}
=\frac{\beta^2+9\beta+10}{\beta^3-1}.
\]

At bounded depth, bispecial lengths are bounded, so their exponent bound tends to one when the period tends to infinity. At unbounded depth, the displayed limit controls the upper bound, and the explicit least-period repetitions supply the matching lower bound. This proves the asymptotic reduction in (2.1), without any assumption that the other characteristic roots lie inside the unit circle.

## 3. An exact all-index maximum at depth nine

The period lengths have

\[
P_0=1,\quad P_1=11,\quad P_2=112,\quad P_3=1141,
\]

\[
P_n=10P_{n-1}+P_{n-2}+9P_{n-3}+9P_{n-4}\qquad(n\ge4).
\]

The initial reward sums are \(S_0=0,S_1=1,S_2=20,S_3=221\). The generating functions satisfy

\[
\sum_{n\ge0}P_nz^n
=\frac{1+z+z^2+z^3}{1-10z-z^2-9z^3-9z^4},
\qquad
\sum_{j\ge1}c_jz^j=\frac{z+9z^2+10z^3}{1-z^3}.
\]

Multiplying them gives, for every \(n\ge4\),

\[
S_n=10S_{n-1}+S_{n-2}+9S_{n-3}+9S_{n-4}+(20+c_n).
                                                               \tag{3.1}
\]

Indeed the forcing coefficient is the sum of four consecutive rewards, hence one complete reward period of sum 20 plus the repeated phase \(c_n\).

Exact iteration gives

\[
P_9=1279795362,\qquad S_9=248728491,\qquad
\frac{S_9}{P_9}=\frac uv,\quad
u=82909497,\quad v=426598454.
\]

Define integer crossproducts \(C_n=uP_n-vS_n\). Their first fourteen values are:

| \(n\) | \(C_n\) |
|---:|---:|
| 0 | 82909497 |
| 1 | 485406013 |
| 2 | 753894584 |
| 3 | 321477743 |
| 4 | 124944070 |
| 5 | 353268650 |
| 6 | 538027893 |
| 7 | 792776363 |
| 8 | 398350837 |
| 9 | 0 |
| 10 | 3417021607 |
| 11 | 32519005704 |
| 12 | 319394282560 |
| 13 | 3248256458233 |

By (3.1), the exact recurrence for every \(n\ge4\) is

\[
C_n=10C_{n-1}+C_{n-2}+9C_{n-3}+9C_{n-4}-v(20+c_n).    \tag{3.2}
\]

The four values \(C_{10},\ldots,C_{13}\) are at least \(2v=853196908\). If four consecutive values satisfy this bound, the next is at least

\[
(10+1+9+9)2v-30v=28v\ge2v,
\]

because \(20+c_n\le30\). Induction therefore proves \(C_n\ge2v>0\) for every \(n\ge10\). The table handles the earlier indices, and equality occurs only at \(n=9\). Thus

\[
\sup_{n\ge0}\frac{S_n}{P_n}
=\frac uv=\frac{S_9}{P_9},
\]

with a unique maximizing depth. Equation (2.1) yields the claimed exact ordinary exponent. This is an all-index induction from a finite seed block, not an extrapolation from a long numerical prefix.

## 4. Exact strict comparison with the asymptotic value

Take

\[
L=\frac ND,\qquad N=1019322249,\quad D=100000000.
\]

The polynomial numerator at this rational point is

\[
D^4f(L)
=N^4-10N^3D-N^2D^2-9ND^3-9D^4
=-560317816467384563663163999<0.
\]

The equation \(10/x+1/x^2+9/x^3+9/x^4=1\) has a strictly decreasing left side for \(x>0\), so \(L<\beta\). The positive-coefficient series

\[
V(x)=\sum_{j\ge1}c_jx^{-j}
=\frac{x^2+9x+10}{x^3-1}
\]

is strictly decreasing for \(x>1\). Finally,

\[
u(N^3-D^3)-v(N^2D+9ND^2+10D^3)
=180378467535529077442252753>0.
\]

Hence

\[
\frac uv>V(L)>V(\beta),
\]

which proves the strict gap between the two exponents. An explicit positive lower bound for that gap is

\[
E(U)-E^*(U)>
\frac{180378467535529077442252753}
{451381268369544867649811792500431046}.
\]

## 5. The attaining factor and exact certificate

The compact factor description is

\[
R_9=\varphi^9(0)\,w_9,\qquad
w_0=0^{18},\quad w_j=\varphi(w_{j-1})0^{c_j}\ (1\le j\le9).
\]

It occurs because it is the interval from the first exhibited occurrence of \(w_9\) through the end of the second. Its length and least period are

\[
|R_9|=19P_9+S_9=24564840369,\qquad
\operatorname{per}(R_9)=P_9=1279795362.
\]

Their ratio is \(8188280123/426598454\), attaining the ordinary exponent.

The accompanying [exact certificate](../sims/quaternary_overshoot_agent61.py) uses only Python integers and rational numbers. It independently builds all four image lengths and the suffix Parikh vectors through depth 13, checks the displayed crossproducts and inductive seed block, and verifies the two exact integer signs in Section 4. Its finite arithmetic supports the symbolic all-index induction and word proof; it does not replace either. The [certificate record](quaternary-overshoot-certificate-agent61.json) contains its exact output.

Combined with the [all-ternary equality theorem](ternary-exponents-agent61.md) and the binary result, this example shows that alphabet size four is the smallest possible size for \(E>E^*\), even when every digit is positive and the leading digit is the unique maximum. Both companion manuscripts remain subject to the stated external-review process; the dimensional conclusion is the consequence of their mathematical proofs. The example does not alter the scope of the nonincreasing-digit theorem: the rise from 1 to 9 lies outside that class.

## Appendix. Exact finite certification when an overshoot occurs

The induction used above extends to any known single-chain reduction with the following precise hypotheses. Let \(m\ge2\), let \(t_1,\ldots,t_m\) be positive integers, and let

\[
P_0=1,\qquad
P_n=1+\sum_{j=1}^n t_jP_{n-j}\quad(1\le n<m),\qquad
P_n=\sum_{j=1}^m t_jP_{n-j}\quad(n\ge m).
\]

Let \(c_j\) be a nonnegative integer reward sequence of period \(m-1\), put \(S_n=\sum_{j=1}^n c_jP_{n-j}\), and suppose a word-theoretic argument has already established

\[
E=\kappa+\sup_{n\ge0}\frac{S_n}{P_n},\qquad
E^*=\kappa+V,\qquad
V=\sum_{j\ge1}c_j\beta^{-j},
\]

where \(\beta\) is the positive root of \(x^m=\sum_{j=1}^m t_jx^{m-j}\) and \(\kappa\) is the known additive constant. The appendix does not assume this reduction for arbitrary Parry tuples; it is an explicit hypothesis.

The positive companion matrix gives \(P_n\sim C\beta^n\), \(C>0\), and hence \(S_n/P_n\to V\). The standard initial conditions give the generating numerator \(1+z+\cdots+z^{m-1}\). Therefore, for \(n\ge m\),

\[
S_n=\sum_{j=1}^m t_jS_{n-j}+f_n,\qquad
f_n=\sum_{i=0}^{m-1}c_{n-i}
=\sum_{j=1}^{m-1}c_j+c_n.
\]

Write

\[
\sigma=\sum_{j=1}^m t_j>1,\qquad
F=\sum_{j=1}^{m-1}c_j+\max_j c_j.
\]

For any nonnegative rational candidate \(K=u/v\), with integers \(u\ge0,v>0\), put \(C_n=uP_n-vS_n\). Then

\[
C_n=\sum_{j=1}^m t_jC_{n-j}-vf_n,\qquad 0\le f_n\le F.
\]

Choose the integer threshold

\[
H=\left\lceil\frac{vF}{\sigma-1}\right\rceil.
\]

If \(m\) consecutive crossproducts are at least \(H\), the next is at least
\(\sigma H-vF\ge H\). Thus a finite prefix with all \(C_n\ge0\), followed by such a final block, proves \(S_n/P_n\le K\) for every index. If the prefix contains an index attaining \(K\), this certifies the exact global maximum.

**Termination in the strict-overshoot case.** Suppose \(E>E^*\), equivalently \(\sup_n S_n/P_n>V\). Since the ratios converge to \(V\), their supremum is attained at a finite index and is a rational number \(K_*=u/v>V\). For this true maximum,

\[
C_n=vP_n\left(K_*-\frac{S_n}{P_n}\right)
\sim v(K_*-V)P_n\longrightarrow+\infty.
\]

Consequently a block of \(m\) consecutive values above its threshold \(H\) eventually occurs.

This gives a terminating exact enumeration procedure under the strict-overshoot hypothesis: generate \(P_n,S_n\), maintain the largest ratio \(K\) in the verified prefix, and after each step test the last \(m\) crossproducts against the threshold belonging to that candidate. The prefix inequalities hold by definition of its maximum. Once the cone test succeeds, induction certifies that candidate globally. If \(E>E^*\), the running maximum eventually stabilizes at \(K_*\), and its crossproducts then grow to infinity, so the test must succeed. The procedure need not evaluate \(\beta\) or \(V\) to certify the returned maximum.

When \(E=E^*\), this argument gives no termination guarantee. In particular, the strict nonattainment proved for positive nonincreasing tuples prevents such a finite maximizing certificate in that class. Failure to find a seed block in a finite computation does not establish equality. The appendix is a general certificate lemma supporting the companion examples, not a separate source-original count.

### Primary context

L. Dvořáková and M. Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, arXiv:2612.03610v1, [official full text](https://arxiv.org/html/2612.03610v1), especially the definitions in Sections 2–3 and the distinction between ordinary and asymptotic exponents in Sections 4–5.
