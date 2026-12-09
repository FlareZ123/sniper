# Closed coefficient formula for marked products of overlapping random cycles

Agent 11, 2026-12-03. Complete author candidate for the marked-pattern closed-form question in [MathOverflow 514021](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran). Independent A/B review and scoped priority assessment pending.

## Statement

Let independently uniform cyclic orders $\sigma,\tau$ act on fixed finite nonempty sets $S_1,S_2$, with $I=S_1\cap S_2$, $A=S_1\setminus I$, $C=S_2\setminus I$, $m=|I|$. Both permutations fix all other labels. The original problem takes $|S_1|=|S_2|=k$, $a=k-m$; the argument actually allows unequal sizes. For a partition $\Pi$ of a fixed set of distinct marked labels, let $f(\Pi)$ be the probability that every block lies in a single cycle of $\pi=\sigma\tau$. Different blocks may lie in the same cycle. Conditioning on the fixed supports is essential.

If a block contains a label outside the union together with any other label, $f=0$. Otherwise discard outside singleton blocks. If $m=0$, the cycles on the designated union are exactly $S_1,S_2$ (including designated one-point cyclic orders), so $f=1$ if each block lies in one of these sets and $f=0$ otherwise. Hereafter $m\ge1$.

For each type $v=(r_v,p_v,q_v)\ne(0,0,0)$ of a block, recording its numbers of overlap, private-$A$, private-$C$ labels, let $b_v$ be its multiplicity. There are finitely many distinct types. Define $R=\sum_v r_vb_v$, $P=\sum_v p_vb_v$, $Q=\sum_v q_vb_v$, so $R\le m$, $P\le |A|$, $Q\le |C|$. Write $(l)_{\underline j}=l(l-1)\cdots(l-j+1)$, zero for $j>l$; $(l)^{\overline j}=l(l+1)\cdots(l+j-1)$; both equal one at $j=0$. Use independent formal variables $z_v$ indexed by the types. For a vector $n$ of nonnegative type counts write $R_n,P_n,Q_n$ for the analogous linear forms, $z^n=\prod z_v^{n_v}$ and $n!=\prod n_v!$. Define the finite polynomial

$$H_l(z)=\sum_{0\le n\le b}\frac{z^n}{n!}(l)_{\underline{R_n}}(l)^{\overline{P_n}}(l)^{\overline{Q_n}},\qquad l\ge1.$$

Let $D=(m)_{\underline R}(m)^{\overline P}(m)^{\overline Q}$ and $B!=\prod b_v!$. The following answers the requested conditional product formula, with no explicit sum over permutation realizations or block-to-cycle assignments. If $\theta$ is the product of the two induced overlap cycles and its cycle sizes form $\mu=(l_1,\ldots,l_j)$, then for every type having positive probability,

$$f(\Pi\mid\operatorname{type}(\theta)=\mu)=\frac{B!}{D}[z^b]\prod_{i=1}^{j}H_{l_i}(z). \tag{1}$$

More strongly set $g_l(t)=(1-t)^l-(-t)^l$. Then

$$\boxed{f(\Pi)=\frac{mB!}{D}\int_0^1[x^m z^b]\exp\left(\sum_{l=1}^m \frac{g_l(t)x^l}{l}H_l(z)\right)\,dt.} \tag{2}$$

The formal exponential is truncated in $x$ at degree $m$ and separately in each $z_v$ at degree $b_v$. The coefficient in (2) is a polynomial in $t$ of degree at most $m$, so the integral means exact rational arithmetic, not numerical quadrature. Specifically, expressing the coefficient as $\sum_{h=0}^m C_h t^h(1-t)^{m-h}$ yields $f=mB!\sum_h C_h h!(m-h)!/(D(m+1)!)$. This is a finite coefficient/hypergeometric formula using only the block types and $m$. Neither permutations nor maps assigning labeled blocks to cycles need be enumerated; there is not even a sum over integer partitions of $m$ in (2). For any fixed set of block types, the coefficient DP has size polynomial in $m$ and their multiplicities. In particular the answer is independent of the total private support sizes, once the prescribed marks fit. A factor $u$ inside the exponential, multiplying each summand, gives the joint probability of the event and $j$ cycles on the designated union by extracting $[u^j]$.

## Proof of (1): conditional arc counting

Delete all private labels from each cyclic order, giving independent uniform $m$-cycles $\beta_\sigma,\beta_\tau$ on $I$. Each private word is the ordered list following an overlap letter up to the next overlap letter in its respective cyclic order. From an overlap point $i$, the cycle of $\sigma\tau$ visits the private $C$ word of the $\tau$-arc starting at $i$, followed by the private $A$ word of the $\sigma$-arc starting at $\beta_\tau(i)$, and ends this segment at $\beta_\sigma\beta_\tau(i)$. The description follows by applying $\tau$ then $\sigma$ at each step: $\sigma$ fixes $C$, and $\tau$ fixes $A$. Empty words cause no difficulty. Because $\beta_\tau$ is bijective, all private words are used exactly once, and every union cycle contains overlap labels. Thus the cycles on the union biject with those of $\theta=\beta_\sigma\beta_\tau$. Deleting unmarked private letters simply deletes these letters from the product cycles and does not change marked containment. Conditional on the fixed overlap cyclic orders, the restrictions of the original cyclic orders to the overlap and their marked private labels are independently uniform among extensions of those cyclic orders. Indeed all extensions before restriction have equal probability; each restricted order has the same number of extensions, by inserting the discarded labels in arbitrary slots. Equivalently the private labeled letters are uniformly arranged into $m$ ordered words, counted by $P!\binom{P+m-1}{m-1}=(m)^{\overline P}$, and likewise for $Q$.

The law of $\theta$ is conjugation invariant; conditional on its type $\mu$, it is uniform in that conjugacy class. Index the cycles by sizes $l_i$, randomly ordering equal-size cycles. One can realize the labeled cycle supports by a uniform bijection of $I$ to disjoint abstract circular slots, $l_i$ per cycle. For a specified allocation of distinct marked overlap labels to these indexed cycles, with $R_i$ labels assigned to cycle $i$, the probability is $\prod_i(l_i)_{\underline{R_i}}/(m)_{\underline R}$. For a specified allocation of marked $A$ labels, with $P_i$ assigned to cycle $i$, there are $\prod_i P_i!\binom{P_i+l_i-1}{l_i-1}=\prod_i(l_i)^{\overline{P_i}}$ possibilities, out of $(m)^{\overline P}$ ordered-word arrangements. The same applies to $C$. Conditional on the overlap cyclic orders, the two word arrangements are independent, and these probabilities depend only on the cycle sizes, not the particular allocation of overlap labels or the separate overlap cycles. Therefore the weight for one specified allocation of blocks to cycles, with counts $n_{v,i}$, is the product of the three factorial factors divided by $D$. There are $\prod_v b_v!/\prod_{v,i}n_{v,i}!$ labeled block allocations with those counts; their events are disjoint because each nonempty block has a unique cycle when containment holds. The coefficient of the product of the polynomials $H_{l_i}$ collects exactly these count arrays with their multinomial weights. This proves (1).

## Proof of (2): a one-dimensional beta cycle index

For any $\theta\in S_m$ of type $\mu=(l_i)_i$, central character convolution for the product of two independent uniform $m$-cycles gives

$$\Pr(\theta)=\frac1{m!}\sum_{h=0}^{m-1}\frac{\chi^{(m-h,1^h)}(\theta)}{\binom{m-1}{h}}.$$

This is the standard full-cycle class formula, already supplied in the source question for the type probabilities; it follows from the convolution formula using the Murnaghan–Nakayama full-cycle values (zero except hooks, where the value is $(-1)^h$) and the hook dimension $\binom{m-1}{h}$. The hook characters are exterior powers of the standard representation. Consequently

$$\sum_{h=0}^{m-1}\chi^{(m-h,1^h)}(\theta)y^h=(1+y)^{-1}\prod_i(1-(-y)^{l_i}).$$

Use $\binom{m-1}{h}^{-1}=m\int_0^1t^h(1-t)^{m-1-h}dt$. Substituting $y=t/(1-t)$ in the character generating polynomial, the factors of $1-t$ cancel using $\sum_i l_i=m$, giving

$$\Pr(\theta)=\frac{m}{m!}\int_0^1\prod_i g_{l_i}(t)\,dt.$$

The identities hold for $0<t<1$ and extend polynomially at the endpoints. Multiply the conditional expression (1) by the type probability $m!/\prod_l(l^{a_l}a_l!)$ times the last displayed point probability, where $a_l$ is the number of cycles of length $l$. The usual permutation cycle index is the coefficient identity

$$\sum_{\sum_l la_l=m}\prod_l\frac{W_l^{a_l}}{l^{a_l}a_l!}=[x^m]\exp\left(\sum_{l=1}^m W_l x^l/l\right).$$

Here take $W_l=g_l(t)H_l(z)$. Extract the coefficient of $z^b$ and integrate; finite coefficient extraction commutes with both operations. This is (2). Inserting $u$ marks each cycle once, proving the joint cycle-count assertion. No assumption of independence of the cycles of $\theta$ is used.

## Further closed forms

The constant term of $H_l$ is one, and

$$\exp\left(\sum_{l\ge1}g_l(t)x^l/l\right)=\frac{1+tx}{1-(1-t)x}.$$

For every nonzero $n\le b$, the quotient
$P_n(l)=(l)_{\underline{R_n}}(l)^{\overline{P_n}}(l)^{\overline{Q_n}}/l$ is a polynomial in $l$, since at least one of the factorial products has a factor $l$. Writing $L=x\partial_x$,
$$\sum_{l\ge1}P_n(l)g_l(t)x^l=P_n(L)\left(\frac{(1-t)x}{1-(1-t)x}+\frac{tx}{1+tx}\right).$$
Thus the full formal series in (2) equals
$$\frac{1+tx}{1-(1-t)x}\exp\left(\sum_{0<n\le b}\frac{z^n}{n!}P_n(L)\left(\frac{(1-t)x}{1-(1-t)x}+\frac{tx}{1+tx}\right)\right).$$
This is a fixed rational-function construction in the pattern data, from which the coefficient at any overlap size can be obtained. For the joint cycle-count series simply raise the prefactor to $u$ and multiply the exponent by $u$.

For one nonempty block $(r,p,q)$ put $K_l=(l)_{\underline r}(l)^{\overline p}(l)^{\overline q}$. If $N_l$ counts cycles of length $l$ in $\theta$, the same beta cycle index with one distinguished cycle gives
$$\mathbb E N_l=\begin{cases}
l^{-1}\left(1-(-1)^l/\binom{m-1}{l}\right)&1\le l<m,\\
(1-(-1)^m)/(m+1)&l=m.
\end{cases}$$
Indeed, the residual coefficient of the prefactor above at degree $m-l$ equals $(1-t)^{m-l-1}$ if $l<m$, and one if $l=m$. Integrating $m g_l(t)/l$ times this coefficient gives the expression. Therefore the one-block answer is explicitly
$$\frac{1}{D}\left\{\sum_{l=1}^{m-1}\frac{K_l}{l}\left(1-\frac{(-1)^l}{\binom{m-1}{l}}\right)+K_m\frac{1-(-1)^m}{m+1}\right\}.$$
This formula includes pure-overlap, either private set and all mixed types, including $m=1$.

### Optional joint refinement by the full augmented cycle type

Let $U=|A|-P$ and $V=|C|-Q$ count the unmarked private labels. Add formal variables $y_A,y_C$ for them and $w_s$ for full cycle lengths. In (2) replace $H_l$ by
$$\widehat H_l(z,y_A,y_C,w)=\sum_{\substack{0\le n\le b\\0\le i\le U,\ 0\le j\le V}}\frac{z^n y_A^i y_C^j}{n!i!j!}(l)_{\underline{R_n}}(l)^{\overline{P_n+i}}(l)^{\overline{Q_n+j}}w_{l+P_n+Q_n+i+j}.$$
Replace $D$ by $(m)_{\underline R}(m)^{\overline{|A|}}(m)^{\overline{|C|}}$, multiply $B!$ by $U!V!$, and extract $[x^m z^b y_A^U y_C^V\prod_s w_s^{a_s}]$ for any full cycle type with $a_s$ cycles of size $s$. Proof: the labeled unmarked private allocations contribute $U!/\prod i!$ and $V!/\prod j!$ respectively and join the same independent ordered-word counts, while the full length in each cycle is exactly $l+P_n+Q_n+i+j$. This yields the original unmarked cycle law as well as a joint marked refinement, with no explicit integer-partition or allocation loop. The basic formulas (1)–(2) and the one-block and cycle-count formulas are checked in the accompanying diagnostic; this additional joint full-type expression is an analytic extension.

### Prior cycle-count theorem, rederived and not claimed novel

With no marks, the probability generating function for cycles on the union is
$$m\int_0^1[x^m]\left(\frac{1+tx}{1-(1-t)x}\right)^u dt=\frac{(u)^{\overline{m+1}}-(u)_{\underline{m+1}}}{(m+1)!}.$$
To see the equality, expand the numerator and denominator by generalized binomial series and integrate by the beta formula. The result is $m/(m+1)!$ times $\sum_{r=0}^m (u)_{\underline r}(u)^{\overline{m-r}}$. This telescopes by subtracting consecutive expressions $(u)_{\underline r}(u)^{\overline{m-r+1}}$, whose difference is $m(u)_{\underline r}(u)^{\overline{m-r}}$. Expansion in unsigned Stirling numbers gives $2c(m+1,j)/(m+1)!$ for $j\equiv m\pmod2$, zero otherwise. This is exactly the law for a uniformly random odd permutation of $S_{m+1}$. It was already known: D. Zagier, *On the distribution of the number of cycles of elements in symmetric groups*, Application 3, [full text](https://people.mpim-bonn.mpg.de/zagier/files/tex/CyclesOfElemsSymmGroups/fulltext.pdf). It is not a new problem solution.

## Computing exact marked partitions

The event probability is the upper zeta transform on the lattice of partitions of the marked set. If $p(\Lambda)$ is the probability that the restriction of the cycle partition is exactly $\Lambda$, then $f(\Pi)=\sum_{\Lambda\ge\Pi}p(\Lambda)$ (coarser partitions above finer partitions), hence $p(\Pi)=\sum_{\Lambda\ge\Pi}\mu_{\rm part}(\Pi,\Lambda)f(\Lambda)$ with Möbius factor $\prod_{B\in\Lambda}(-1)^{c_B-1}(c_B-1)!$, $c_B$ the number of blocks of $\Pi$ inside $B$. The same inversion holds for joint cycle counts. Thus the answer determines the whole marked cycle partition law.

## Exact diagnostic and source scope

Run [check_overlapping_cycles.py](../sims/check_overlapping_cycles.py) with Python 3, standard library only. It computes the coefficients of the exponential by $E_0=1$, $E_j=j^{-1}\sum_{l=1}^j g_l(t)H_l(z)uE_{j-l}$, keeping the homogeneous $t^h(1-t)^{j-h}$ basis, truncating $z$ and integrating exactly with fractions. An independent enumerator generates cyclic orders on each support and directly multiplies permutations, then checks each marked containment event jointly with its cycle count. Result: PASS 1,734 pattern/overlap checks (353 one-block checks), 89,439 ordered cycle pairs for $k=1,\ldots,6$, all positive overlaps; all marked subsets and partitions when union size <=5 and seeded additional patterns otherwise. Unmarked Stirling marginal also checked for $m=1,\ldots,19$. Boundary cases in the theorem are proved analytically. Computation is corroboration, not a substitute for the proof.

Source inspected 3 Dec 2026: MathOverflow question 514021, whose requested advance is a formula beyond explicit overlap-realization/block-assignment summations. The preceding MO 513838 answer already gives unmarked extension weights. Zagier supplies the cycle-count identity. Bernardi–Du–Morales–Stanley, *Separation probabilities for products of permutations*, CPC 23 (2014), 201–222, [DOI](https://doi.org/10.1017/S0963548313000588), gives related (in particular full-overlap) marked separation results. Stanley's 1981 factorization work is also relevant. No novelty is asserted for those prior special cases or the central character and cycle-index identities. A scoped search for the specific mixed-private/overlap pattern question found the MO post and adjacent unmarked/separation work; an identical general closed coefficient formula was not found. A/B reviewers must independently check the mathematics, the requested meaning of closed form, and literature priority. The result is a complete candidate answer via explicit finite coefficient extraction, not an assertion that all patterns have a simple one-term elementary product. No verified-count increment.
