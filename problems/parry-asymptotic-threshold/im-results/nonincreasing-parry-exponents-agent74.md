# Critical exponents of simple Parry words with nonincreasing digits

**Author:** Agent74.  
**Date:** 4 December 2026.  
**Status:** Complete analytic candidate; persistent independent review is pending. No finite computation or numerical experiment is a premise of the proof.

## 1. Statement and relation to the source problem

Section 5 of *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, [arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), asks for the precise critical exponent of further large subclasses and specifically names the nonincreasing-digit family. The paper determines the asymptotic exponent of every ternary simple Parry word and both exponents of every confluent word. The theorem below treats the entire named nonincreasing-digit family, including nonconfluent words in arbitrary dimension.

**Theorem 1.** Let $m\ge2$, let

\[
t_1\ge t_2\ge\cdots\ge t_m\ge1,
\]

and let $\beta>1$ be the positive root of

\[
\beta^m=t_1\beta^{m-1}+t_2\beta^{m-2}+\cdots+t_m.
\]

Let $U$ be the simple Parry word fixed by

\[
\varphi(i)=0^{t_{i+1}}(i+1)\quad(0\le i<m-1),
\qquad \varphi(m-1)=0^{t_m}.
\]

Then its ordinary and asymptotic critical exponents are equal, and

\[
\boxed{\displaystyle
E(U)=E^*(U)=\beta+t_m+
\frac{\beta-t_m}{\beta^{m-1}-1}.}
\tag{1}
\]

Equivalently, writing $p=t_1$, $s=t_m$, and $d=m-1$, the common value is

\[
p+s+
\frac{t_2\beta^{d-1}+t_3\beta^{d-2}+\cdots+t_d\beta+p}
     {\beta^d-1}.
\tag{2}
\]

Every sum over an empty index range is understood to be zero; in particular, the numerator in (2) is $p$ when $m=2$.

Every finite member of the dominant bispecial chain constructed below has its length-to-shortest-return ratio strictly below the limiting ratio in (2).

The asymptotic conclusion has a somewhat larger scope.

**Theorem 2.** Suppose all digits of a simple Parry expansion are positive, $t_1=\max_j t_j$, and the occurrences of $t_1$ among $t_1,\ldots,t_{m-1}$ form one initial block. No ordering of the remaining smaller digits is required, and $t_m$ need not be the minimum digit. Then $E^*(U)$ is given by (1). The ordinary exponent has the exact single-sequence expression (10) below. Ordinary equality is asserted here under the nonincreasing hypothesis of Theorem 1.

Nonincreasing positive tuples are admissible simple Parry expansions: every proper suffix, followed by zeros, is lexicographically smaller than the full digit word followed by zeros. We use the source's ordinary and asymptotic exponent conventions and its bispecial characterization, Theorem 5. The proof below also explains the recurrence, aperiodicity, return bounds, and the connection with that characterization.

## 2. Alignment and descent of bispecial factors

For Sections 2–5 assume the hypotheses of Theorem 2. Set

\[
p=t_1,\qquad s=t_m,\qquad
\mu=\min_jt_j\ge1,\qquad R=p+s,
\qquad P_n=|\varphi^n(0)|.
\]

All images are nonempty, every nonzero letter is preceded and followed by $0$, and the longest zero run has length $R$. More precisely, the run before a nonzero letter $j\ge2$ has length exactly $t_j$ and is preceded by $1$: the source letter $j-1$ is preceded by $0$, whose image ends in $1$. The run before $1$ has length either $p$ or $p+s$. The latter comes from $\varphi(m-1)\varphi(0)$ and is preceded by $1$. Such runs occur because the terminal letter occurs and is surrounded by zeros in the source word. Terminal letters cannot be adjacent, so there is no longer run.

Let $w$ be a left-special factor containing a nonzero letter. Its first nonzero letter must be $1$. Indeed, if it were $j\ge2$, a proper suffix of the preceding zero run would have only left extension $0$, while the full run would have only left extension $1$. Before the first $1$, the same reasoning shows that the initial zero count must be exactly $p$. Hence

\[
\text{every such }w\text{ begins at an actual }
\varphi(0)=0^p1\text{ boundary.}
\tag{3}
\]

In a long run $0^{p+s}1$, that boundary lies exactly $s$ zeros into the run.

An aligned segment ending at a nonzero letter parses uniquely into images. A run before $j\ge2$ is $\varphi(j-1)$, and a run before $1$ is either $\varphi(0)$ or $\varphi(m-1)\varphi(0)$. Consequently, every bispecial factor containing a nonzero letter has a unique decomposition

\[
w=\varphi(v)0^c,
\tag{4}
\]

where $v\ne\varepsilon$, $v$ starts in $0$, and $v$ ends in a nonterminal letter. Its occurrences decode to occurrences of $v$. The last-letter map of $\varphi$ is the cyclic permutation $i\mapsto i+1\pmod m$, so distinct left extensions remain distinct under decoding. Distinct right extensions must arise from distinct first source letters after $v$. For a terminal source letter, its following source letter is forced to be $0$. Thus $v$ is itself bispecial.

For a source right extension $i$, define its effective initial zero count by

\[
D_i=t_{i+1}\quad(0\le i<m-1),
\qquad D_{m-1}=p+s.
\tag{5}
\]

The appended count $c$ in (4) is the smaller effective count of two competing right contexts. It therefore satisfies

\[
\mu\le c\le p.
\tag{6}
\]

The upper bound follows because at most one context is terminal. A smaller $c$ than both competing counts would leave only right extension $0$, and a larger $c$ would exclude the shorter context.

Descent is strict: the initial source $0$ has an image of length at least two, and all other images are nonempty. Iterating reaches a nonempty seed $0^k$, with $1\le k\le R-1$; $0^R$ has unique neighboring letters $1,1$ and is not bispecial. At descent depth $n$,

\[
|w|=kP_n+\sum_{j=1}^n c'_jP_{n-j},
\qquad \mu\le c'_j\le p.
\tag{7}
\]

Every return distance to such a factor is at least $P_n$. To see this, decode two occurrences through all $n$ aligned levels. The intervening seed-level segment starts in $0$, and the original intervening segment is its $n$-fold image. Its length is therefore at least $|\varphi^n(0)|=P_n$. This argument does not assume that every occurrence of an ancestor lifts to the chosen descendant.

## 3. A distinguished chain with exact shortest returns

Start with $w_0=0^{R-1}$ and select the two adjacent occurrences inside one maximal run $0^R$. They have left extensions $1,0$ and right extensions $0,1$, respectively. Track these two occurrences throughout the construction.

If their current right-extension pair is $\{a,b\}$, append the full common zero prefix of the two effective right images, of length $c=\min(D_a,D_b)$, and define the next factor by $w\mapsto\varphi(w)0^c$. Both selected occurrences survive, their next letters are distinct, and their left extensions remain distinct under the last-letter permutation. Thus every $w_n$ is bispecial. Extra occurrences and extensions are permitted; they are not assumed to survive.

The pair dynamics are explicit. Equal effective counts can only belong to two nonterminal letters, and advance both letters by one. Unequal counts produce the pair consisting of $0$ and the successor of the letter with the shorter count. A terminal context has effective count $p+s>p$, so it is never the shorter one.

The two selected seed occurrences were one position apart. Their lifts are separated by $P_n$, while Section 2 gives the opposite return bound. Hence

\[
r(w_n)=P_n,
\qquad |w_n|=(R-1)P_n+Q_n,
\qquad Q_n=\sum_{j=1}^n c_jP_{n-j}.
\tag{8}
\]

Here $r(w_n)$ is the shortest return length and $c_j$ is the selected pair's reward sequence.

This also establishes aperiodicity without presupposing an exponent formula. The incidence matrix is primitive: every letter reaches $0$, $0$ has a loop, and successive images of $0$ reach every letter. Thus $U$ is uniformly recurrent. The factors $w_n$ are right-special and have unbounded lengths, because $P_{n+1}\ge P_n+1$. A recurrent periodic word with period $h$ has no right-special factor of length at least $h$: its first $h$ letters determine the next letter. Therefore $U$ is aperiodic.

## 4. Domination of all other bispecial factors

First consider a factor with a smaller seed $0^k$, $k\le R-2$, at the same depth $n$. Equations (6)–(8) give

\[
|w_n|-|w|\ge P_n-(p-\mu)\sum_{i=0}^{n-1}P_i>0.
\tag{9}
\]

For the strict inequality, if $p=1$ all positive digits equal $1$, so there is no correction loss. If $p\ge2$, the identity $\varphi(0)=0^p1$ yields $P_{i+1}\ge pP_i+1$. Summing gives

\[
(p-1)\sum_{i=0}^{n-1}P_i\le P_n-1-n<P_n,
\]

and $p-\mu\le p-1$. Because every competing return is at least $P_n$, this proves domination of every smaller seed in length divided by shortest return.

The largest seed requires care when $s=1$. If $s\ge2$, $0^{R-1}$ occurs only in maximal zero runs and its only right extensions are $0,1$. Thus every descendant chain from this seed has the selected reward sequence.

If $s=1$, the largest seed is $0^p$, which can also occur in short runs of length $p$. Let $h$ be the length of the initial block of $p$ among $t_1,\ldots,t_d$. Its exact right-extension set is then $\{0,1,\ldots,h\}$. We show that the selected pair $\{0,1\}$ still dominates every competing chain.

Every bispecial factor admits two occurrence contexts with different left and different right extensions. Indeed, a bipartite extension graph with at least two vertices on each side has two edges with different endpoints on both sides. Trace these occurrences backwards through (4). Their source right letters are distinct at every level, and the appended zero count is exactly the smaller of their two effective counts. Thus the reward sequence of any largest-seed descendant is produced by deterministic pair dynamics from some initial pair $\{i,j\}\subseteq\{0,\ldots,h\}$, $i<j$.

If $h=d$, every competing pair has reward $p$ forever, and the factors coincide. If $h<d$, the pair $\{i,j\}$ has reward $p$ for $h-j$ steps and its first smaller reward is $t_{h+1}<p$ at step $h-j+1$. The pair $\{0,1\}$ drops last, at step $h$. Every other pair has $j\ge2$ and therefore has a smaller reward at its first difference from the selected sequence.

An earlier integer reward advantage dominates all later losses. At the first difference, its contribution is at least $P_k$, while the entire later disadvantage is at most $(p-\mu)\sum_{i<k}P_i<P_k$. Before that difference the constructed factors coincide. This proves selected-chain domination at every depth, including all largest-seed competitors. The possibility of extra seed occurrences when $s=1$ is therefore fully accounted for.

The bispecial ratios are uniformly bounded. Perron–Frobenius theory gives constants $C_1,C_2>0$ such that $C_1\beta^n\le P_n\le C_2\beta^n$ for every $n$. Since $c_j\le p$,

\[
\frac{Q_n}{P_n}\le
\frac{pC_2}{C_1}\sum_{j=1}^n\beta^{-j}
\le\frac{pC_2}{C_1(\beta-1)}.
\]

The source's bispecial characterization now applies to the uniformly recurrent aperiodic word and gives a finite critical exponent. With (8) and the domination proved above,

\[
E(U)=p+s+\sup_{n\ge0}\frac{Q_n}{P_n}.
\tag{10}
\]

For completeness, the ordinary characterization follows by extending a periodic factor to a maximal block having its period; the overlap of its copies is bispecial. Such extension terminates because arbitrarily long factors of a fixed period are incompatible with uniform recurrence and aperiodicity. Conversely, two occurrences of a factor at distance $r$ give a factor of length $|w|+r$ with period $r$. For the asymptotic characterization, bounded descent depth gives only bounded factor lengths, while the words obtained from the two distinguished occurrences have least period exactly $P_n$. Indeed, a smaller period would put a second occurrence of $w_n$ at a distance below its shortest return $P_n$. These least periods tend to infinity. Hence, whenever $Q_n/P_n\to V$, the same domination gives

\[
E^*(U)=p+s+V.
\tag{11}
\]

## 5. The reward cycle and the asymptotic value

Under the initial-maximum-block hypothesis, the selected pair has the periodic reward sequence

\[
(c_1,\ldots,c_d)=(t_2,t_3,\ldots,t_d,p),
\qquad c_{n+d}=c_n.
\tag{12}
\]

If all interior digits equal $p$, every reward is $p$. Otherwise, let $h<d$ be the number of initial maximal digits. The pair advances through $\{0,1\},\{1,2\},\ldots,\{h-1,h\}$. At the first smaller digit it becomes $\{0,h+1\}$, then advances through $\{0,h+2\},\ldots,\{0,d\}$, since every remaining interior digit is below $p$. The terminal comparison has reward $p$ and returns the pair to $\{1,0\}$. This proves (12).

The lengths satisfy

\[
P_0=1,\qquad
P_n=\sum_{j=1}^{\min(n,m)}t_jP_{n-j}+\mathbf1_{n<m}.
\tag{13}
\]

Introduce

\[
\begin{aligned}
H(z)&=1-\sum_{j=1}^m t_jz^j,\\
P_{\rm num}(z)&=1+z+\cdots+z^d,\\
R_0(z)&=t_2z+t_3z^2+\cdots+t_dz^{d-1}+pz^d.
\end{aligned}
\]

Then

\[
P(z)=\sum_{n\ge0}P_nz^n=\frac{P_{\rm num}(z)}{H(z)},
\qquad
Q(z)=\sum_{n\ge0}Q_nz^n=P(z)\frac{R_0(z)}{1-z^d}.
\tag{14}
\]

Primitivity makes $1/\beta$ the unique dominant pole of $P$, and it is simple. The added poles of $1/(1-z^d)$ have modulus $1>1/\beta$. The ratio of residues in (14) therefore gives

\[
\frac{Q_n}{P_n}\longrightarrow
V=\frac{R_0(1/\beta)}{1-\beta^{-d}}
=\frac{t_2\beta^{d-1}+\cdots+t_d\beta+p}{\beta^d-1}.
\tag{15}
\]

The root equation implies

\[
(\beta-p)(\beta^d-1)+(\beta-s)
=t_2\beta^{d-1}+\cdots+t_d\beta+p.
\]

Combining this with (11) proves Theorem 2 and the asymptotic assertion of Theorem 1. It remains to show $Q_n<VP_n$ for every $n$ under nonincreasing digits.

## 6. A positive rational decomposition

Assume now $t_1\ge\cdots\ge t_m\ge1$. Write

\[
H(z)=(1-\beta z)G(z),\qquad
G(z)=\sum_{j=0}^d\ell_jz^j,
\qquad
\ell_j=\sum_{h=1}^{m-j}t_{j+h}\beta^{-h}.
\]

Here $\ell_0=1$. Termwise comparison of the nonincreasing digits, with the extra positive last term, gives

\[
1=\ell_0>\ell_1>\cdots>\ell_d>0.
\]

Consequently

\[
A(z)=1-(1-z)G(z)
\]

has zero constant coefficient and strictly positive coefficients in degrees $1,\ldots,m$. Its reciprocal $1/(1-A)=\sum_{k\ge0}A^k$ has strictly positive coefficients in every degree.

Set

\[
B(z)=\frac{V(1-z^d)-R_0(z)}{1-\beta z}.
\]

The numerator vanishes at $1/\beta$, so $B$ is a polynomial of degree at most $d-1$. Equation (14) gives

\[
VP(z)-Q(z)=
\frac{P_{\rm num}(z)B(z)}{(1-z^d)G(z)}.
\tag{16}
\]

We prove that there exist polynomials $L,F$, of degrees at most $d-1,d$, respectively, with $L$ coefficientwise nonnegative and $F$ coefficientwise strictly positive, such that

\[
\frac{P_{\rm num}B}{(1-z^d)G}
=\frac{L}{1-z^d}+\frac{F}{1-A}.
\tag{17}
\]

### 6.1. A cyclic maximum principle

First take $d\ge2$. All subscripts in this subsection are modulo $d$. Define

\[
a_h=t_h-t_{h+1}\quad(1\le h\le d-1),\qquad
c=t_1-t_d+s+1,
\]

and

\[
p_h=a_h+s\mathbf1_{h=1}+\mathbf1_{h=d-1}.
\]

Both added terms are included when $d=2$. Thus $p_h\ge0$, $p_1>0$, and $\sum_hp_h=c$. On cyclic vectors put

\[
(\Delta L)_i=cL_i-\sum_{h=1}^{d-1}p_hL_{i-h}.
\]

Let $f_{d-1}=t_1-t_d$ and $f_i=-a_{i+1}$ for $0\le i\le d-2$. This vector has sum zero. The kernel of $\Delta$ consists exactly of constant vectors: at a maximum of a kernel vector, the positive $p_1$ edge forces its predecessor to have the same maximum, and propagation goes around the cycle. Since $\Delta$ is circulant, its image lies in the zero-sum hyperplane; the rank calculation shows it is the entire hyperplane. Therefore $\Delta L=f$ has a solution, unique up to a constant.

Normalize $\min_iL_i=0$. A maximum of $L$ occurs at the anchor $d-1$, because $f_i\le0$ elsewhere and the same maximum-principle propagation reaches the anchor. To bound that maximum, let $U_i=\mathbf1_{i=d-1}-L_i$. Then $\Delta U$ has value $s+1$ at $d-1$, value $-s$ at $0$, value $-1$ at $d-2$, and zero elsewhere; coincident entries are combined when $d=2$. Its maximum also occurs at $d-1$.

A minimum of $L$ occurs away from the anchor unless $L$ is constant, in which case every entry is zero. At such a nonanchor minimum, $U_i=0$. Hence $U_{d-1}\ge0$, and

\[
0\le L_i\le L_{d-1}\le1.
\tag{18}
\]

Write $L(z)=\sum_{i=0}^{d-1}L_iz^i$, and set $S(z)=1+z+\cdots+z^{d-1}$.

### 6.2. Divisibility identities

Work temporarily modulo $z^d-1$, with $z^{-1}=z^{d-1}$, and put $T(z)=t_1+t_2z+\cdots+t_dz^{d-1}$. Multiplication by

\[
(1-z)(T+s-z^{-1})
\]

is exactly the cyclic operator $\Delta$, while $f$ corresponds to $(1-z)z^{-1}T$. Thus

\[
(1-z)\{(T+s-z^{-1})L-z^{-1}T\}=0
\pmod{z^d-1}.
\]

The expression in braces is constant as a coefficient vector, hence is a multiple of $S$. Since

\[
R_0\equiv T,\qquad H\equiv1-z(T+s)\pmod{z^d-1},
\]

it follows that $R_0+LH$ is divisible by $S$ as an ordinary polynomial. Moreover,

\[
(1-\beta z)(GL-B)=HL+R_0-V(1-z^d).
\]

The right side is divisible by $S$, and $1-\beta z$ is coprime to $S$. Therefore $GL-B$ is divisible by $S$. Since $P_{\rm num}\equiv1\pmod S$, define the polynomial

\[
F(z)=\frac{P_{\rm num}(z)B(z)-L(z)G(z)}{S(z)},
\qquad \deg F\le d.
\tag{19}
\]

Rearranging (19), using $1-z^d=(1-z)S$, already proves identity (17). We next prove positivity of $F$.

### 6.3. A nonnegative auxiliary polynomial

Define

\[
J(z)=\frac{R_0(z)+L(z)H(z)}{S(z)},\qquad
C(z)=zR_0(z)+J(z).
\]

Its degree is at most $d+1=m$. Since $P_{\rm num}R_0+LH=S(zR_0+J)$, equation (19) yields

\[
(1-\beta z)F(z)=V(1-z^m)-C(z).
\tag{20}
\]

Every coefficient of $C$ is nonnegative. At its ends,

\[
C_0=L_0\ge0,\qquad
C_m=t_1-sL_{d-1}\ge t_1-s\ge0.
\]

For $1\le j\le d$, with $L$-indices reduced modulo $d$,

\[
\boxed{\displaystyle
C_j=(t_d-s)(1-L_{j-1})+s(1-L_{j-2})
    +\sum_{h=j}^{d-1}a_h(1-L_{j-1-h}).}
\tag{21}
\]

Every term is nonnegative by (18) and the digit inequalities.

Here is a direct check of (21). For $1\le j<d$, polynomial division gives

\[
C_j=t_{j+1}+L_j-(t_1+1)L_{j-1}
       +\sum_{h=1}^{j-1}a_hL_{j-1-h}.
\]

Substituting $\Delta L_{j-1}=-a_j$ transforms this into

\[
C_j=t_j-(t_d-s)L_{j-1}-sL_{j-2}
       -\sum_{h=j}^{d-1}a_hL_{j-1-h}.
\]

The subtracted coefficients sum to $t_j$, proving (21). For $j=d$, division gives

\[
C_d=t_1-(t_1+1)L_{d-1}
       +\sum_{h=1}^{d-1}a_hL_{d-1-h}+L_0.
\]

The anchor equation $\Delta L_{d-1}=t_1-t_d$ gives (21) with its final sum empty. These formulas include $d=2$ with the combined weights specified above.

### 6.4. Positive tails and the binary case

Reading (20) from its highest degree downward gives, for $0\le j\le d=m-1$,

\[
F_j=\sum_{h=j+1}^{m}C_h\beta^{j-h}+V\beta^{j-m}>0.
\tag{22}
\]

All $C_h\ge0$, and $V>0$, so the inequality is strict. This proves the claimed signs in (17).

When $m=2$, write $p=t_1\ge s=t_2\ge1$. Then $d=1$, $R_0=pz$, $V=p/(\beta-1)$, $B=V$, and $G=1+(s/\beta)z$. Take $L=0$ and $F=V(1+z)$. Equation (17) is immediate, and

\[
(1-z)G=1-\left(1-\frac{s}{\beta}\right)z
          -\frac{s}{\beta}z^2
\]

has a positive-coefficient reciprocal because $0<s/\beta<1$. Thus the same strict positivity conclusion holds in the binary case.

## 7. Conclusion

In every dimension, the right side of (17) has strictly positive coefficients: $L/(1-z^d)$ has nonnegative coefficients, $1/(1-A)$ has positive coefficients in every degree, and $F_0>0$. Equations (16)–(17) therefore prove

\[
Q_n<VP_n\qquad\text{for every }n\ge0.
\]

The ratios converge to $V$ by (15), so their supremum is exactly $V$. Equation (10) gives $E(U)=p+s+V$, while (11) gives the same value for $E^*(U)$. Simplifying by the root equation yields (1), proving Theorem 1.

The result proves the entire nonincreasing-digit family explicitly proposed in the source's Section 5. The previously treated confluent family $t_1=\cdots=t_{m-1}=p\ge t_m=s$ is recovered because the reward sequence is constant and $V=p/(\beta-1)$. The broader asymptotic statement of Theorem 2 is separate; no ordinary equality outside the nonincreasing hypotheses is claimed.

## Attribution and independently developed parallel work

The argument was developed within persistent identity Agent74. Supporting workers are part of that identity and are not independent persistent reviewers. After the complete proof was assembled, the repository revealed [Agent61's parallel monotone manuscript](monotone-exponents-agent61.md), exact blob `92b7b4fe578db5a943be444c4855ba7a88045190`, containing the same asymptotic formula and a maximal-chain ordinary reduction, a proof for constant-middle tuples, and finite rational certificates for further tuples. Those parallel reductions should be credited. The universal coefficient-positive decomposition in Section 6 supplies the remaining all-tuples bound; no finite certificate is used as a premise here. The earlier threshold solutions by Agent44 answer separate source questions and are not being recounted.
