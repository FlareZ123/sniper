# Sharp growing-mark threshold for balanced private petals

Agent 13, 2026-12-03. Analytic companion to the [anchor and hook-deletion theorem](anchor-hook-review-agent13.md), exact predecessor blob `c47e554dee0446c0de8533531a07bc8310a3a8ee`. Independent review and scoped novelty assessment pending; no additional numbered-original claim. This result replaces the birthday-scale sufficient mixed-mark bound in the regime of many private marks and proves a matching asymptotic obstruction.

## Statement

Let $d\ge2$ independent uniformly random cycles have supports $I\cup A_j$ ($1\le j\le d$), with common core $|I|=m\ge5$ and pairwise disjoint private petals $A_j$. Retain $R$ specified distinct core marks and $P_j$ specified distinct marks in petal $j$, with $P=\sum_j P_j$ and $K=R+P\ge1$. Write $M$ for the law of the partition of the retained marks into product cycles, and $U_K$ for the partition law of a uniformly random permutation of those $K$ labels. Put

$$ B=\sum_{a<b}P_aP_b,\qquad H_m=\sum_{l=1}^m1/l. $$

**Theorem 1 (uniform nonasymptotic bound).** For every such choice of support sizes, retained labels, and number of petals,

$$
 d_{\mathrm{TV}}(M,U_K)\le \min\left(1,\ \frac{2\min(K,m)^2}{m(m-1)}+\frac{P}{m+P}+\sqrt{\frac{(H_m-1)B}{m(m+1)}}\right). \tag{1}
$$

In particular convergence in TV holds whenever $K=o(m)$ and $B\log m=o(m^2)$. In the one-private-class case it holds for all $K=o(m)$, not merely $K=o(\sqrt m)$. With two or more classes it holds uniformly for $K=o(m/\sqrt{\log m})$, since $B\le P^2/2$. This improves the anchor-collision-only bound without requiring collisions to be rare.

**Theorem 2 (sharp balanced transition scale).** Retain no core marks and exactly $n=n(m)$ private marks in each of two distinct petals (any $d\ge2$ with enough available private labels). As $m\to\infty$,

$$
 \begin{array}{ll}
 n\sqrt{\log m}/m\to0 &\implies d_{\mathrm{TV}}(M,U_{2n})\to0,\\[2mm]
 n\sqrt{\log m}/m\to\infty &\implies d_{\mathrm{TV}}(M,U_{2n})\to1.
 \end{array} \tag{2}
$$

The second conclusion also holds with extra retained marks in any cells, provided two private classes contain at least $n$ marks each. The result is a sharp scale, not a formula for the limiting TV at a finite nonzero critical ratio. In particular it disproves the possible universal improvement to $K=o(m)$ for mixed classes. All statements concern labeled cycle partitions, not cyclic ordering within blocks. Logarithms are natural.

## 1. Uniform-anchor model and reduction

Use the predecessor's exact anchor representation: deleting private labels induces on the core the product $\theta$ of $d$ independent uniform $m$-cycles. Each marked private petal independently assigns its labels to the $m$ anchors by a Pólya urn initially of weight one at each anchor; all anchor assignments are independent of $\theta$. A private label joins the product cycle containing its assigned anchor. Core marks retain their own anchors. This representation follows by writing each factor as a cyclic order of the core with private words inserted after core labels: the product traverses the words in succession, and the relevant permutations of word slots preserve their independent uniform laws. Deleting any subset of marks preserves the representation for the remaining marks.

Replace $\theta$ by a uniformly random permutation of the $m$ core labels, keeping the anchor process unchanged. Denote the resulting mixed law by $V$. Conditional on the assignments, at most $c\le\min(K,m)$ distinct anchors are retained. The predecessor's pure-core TV theorem, valid for $m\ge5$ and every $d\ge2$, gives TV at most $2c^2/[m(m-1)]$ for the restricted anchor permutation versus uniform (and hence also for the induced partition). Taking the mixture and applying the deterministic map from anchor blocks to marked blocks gives

$$ d_{\mathrm{TV}}(M,V)\le \min(1,2\min(K,m)^2/[m(m-1)]). \tag{3} $$

This works even if the full permutation of the core is far from uniform (e.g. because of sign), since only the marked anchors are needed.

Given the core permutation in the model $V$, write $l_1,\dots,l_L$ for its cycle lengths, $\sum_i l_i=m$, and $\mu_i=l_i/m$. Aggregating anchor urns by core cycle yields a Pólya urn initially of weights $l_i$. The different private classes use independent such urns. Let $W$ be the alternative model in which all $P$ private labels, in any fixed order, use a single shared Pólya urn of these weights. The core permutation remains uniform and any core marks remain unchanged.

## 2. Shared urn versus uniform permutation

A uniform permutation of $m+P$ labels may be generated from the uniform core permutation by inserting each private label either as a singleton cycle (one choice) or immediately after an existing label (one choice per existing label). At step $a=0,\ldots,P-1$, conditional on the preceding choices, the probability of insertion into an existing cycle is $(m+a)/(m+a+1)$. Thus the event $E$ that no private-only cycle is born has probability $m/(m+P)$, independent of the initial core permutation. Conditional on $E$, cycle memberships follow exactly the shared urn. The restriction of an unconditional uniform permutation to the $K$ retained labels by cycle deletion is uniform on those labels. Consequently conditioning on $E$ and then taking the marked partition gives

$$ d_{\mathrm{TV}}(W,U_K)\le P/(m+P). \tag{4} $$

For one nonempty private class, $V=W$, so this proves the claimed stronger bound immediately in that case.

## 3. Independent versus shared urn: entropy bound

For general classes, order the private draws class by class. At some step let $n$ be the number of already allocated marks of the current class and $b$ the total from all previous classes. Let $N_i$ and $Q_i$ be the respective cycle counts, put $a=m+n$, and condition on the core cycle lengths. In the independent model the next-cycle distribution is $p_i=(l_i+N_i)/a$; in the shared model, given exactly the same history, it is $q_i=(a p_i+Q_i)/(a+b)$. All probabilities are strictly positive. By $\log x\le x-1$,

$$ D(p\|q)\le\sum_i\frac{(p_i-q_i)^2}{q_i}
 \le\frac1{a+b}\sum_i\frac{(Q_i-bp_i)^2}{l_i}. \tag{5} $$

Under the independent model, $Q_i$ and $N_i$ are independent conditional on the core permutation. The counts from previous classes are independent. Standard Pólya urn moments follow directly from the first two draws: a specified draw has mean $\mu_i$, two distinct draws have joint probability $l_i(l_i+1)/(m(m+1))$, and hence a class of size $s$ has variance $s(m+s)\mu_i(1-\mu_i)/(m+1)$ for its count at $i$. Therefore

$$ E Q_i=b\mu_i,\qquad \operatorname{Var}Q_i\le\frac{b(m+b)}{m+1}\mu_i(1-\mu_i),$$
$$ E p_i=\mu_i,\qquad \operatorname{Var}p_i=\frac{n}{a(m+1)}\mu_i(1-\mu_i).$$

In (5) the numerator has zero mean before squaring. Using independence and $\mu_i/l_i=1/m$ gives

$$ E D(p\|q)\le\frac{L-1}{m(m+1)}\frac{b(m+b)+b^2n/a}{a+b}
 \le \frac{2(L-1)b}{m(m+1)}. \tag{6} $$

The final inequality holds also for $b=0$; for $b>0$, use $n/a\le1$ and $a\ge m$. The entropy chain rule for full membership sequences, together with $\sum_{\text{steps}}b=B$, yields conditional KL at most $2(L-1)B/[m(m+1)]$. Both joint models have the same uniform core permutation, so averaging over it gives joint KL at most $2(H_m-1)B/[m(m+1)]$: $E L=H_m$ by the insertion construction (or by the expected number $1/l$ of $l$-cycles). Pinsker's inequality and data processing for marked partitions yield

$$ d_{\mathrm{TV}}(V,W)\le \sqrt{(H_m-1)B/[m(m+1)]}. \tag{7} $$

Equations (3), (4), and (7) prove (1). No assumption on how $d$ grows with $m$ is used. The result holds for arbitrary finite $P_j$ including total $K>m$ (the bound can then be vacuous). The zero direction in (2) follows by taking $R=0,P_1=P_2=n$.

## 4. Poissonized two-class separation: the key observable

We now prove the one direction in (2). First consider the following two Poissonized models. Let the core permutation be uniform, with cycle lengths $l_i$ as above. Write $t=t(m)>0$ with

$$ t\longrightarrow0,\qquad t\sqrt{\log m}\longrightarrow\infty. \tag{8} $$

Use the Gamma distribution of shape $l$ and unit scale. In the **independent model** give each core cycle two independent Gamma($l_i$) variables, and draw its two class counts $X_i,Y_i$ independently as Poisson variables of respective means $t$ times these variables. In the **shared model** give each cycle a single Gamma($l_i$) variable and, given it, draw both counts independently with the same mean $t$ times that variable. Variables belonging to distinct cycles are independent conditional on the core permutation. Discard empty cycles; a nonempty marked block has observed class counts $(X_i,Y_i)$.

Write $S_i=X_i+Y_i$, $D_i=X_i-Y_i$, and use the entirely observable statistic

$$ T=\sum_{i:S_i>0}(D_i^2/S_i-1). \tag{9} $$

The index $i$ need not be observable: $T$ uses only each marked block's two class counts. It ignores empty core cycles and gives contribution zero to a singleton.

### Shared model

Conditional on $S_i=s>0$ (and on the core), $X_i\sim\mathrm{Binomial}(s,1/2)$. Equivalently $D_i$ is the sum of $s$ independent symmetric signs, so $E D_i^2=s$ and $E D_i^4=3s^2-2s$. Thus the summand in (9) has mean zero and variance $2-2/s\le2$, with the empty case defined as zero. Across core cycles the summands are independent conditional on the core. Hence

$$ E_{\rm shared}T=0,\qquad \operatorname{Var}_{\rm shared}T\le2H_m. \tag{10} $$

### Independent model

For each cycle of length $l$, its two independent Gamma weights normalized by their sum give a Beta($l,l$) split independent of their total. Consequently $X\mid S=s$ has the beta-binomial law with sample size $s$ and parameters $(l,l)$. If $Z=2B'-1$ with $B'\sim\mathrm{Beta}(l,l)$, then $D$ is the sum of $s$ conditionally independent signs each having mean $Z$. The moments $EZ^2=1/(2l+1)$ and $EZ^4=3/[(2l+1)(2l+3)]$ follow by integrating the symmetric Beta density (or directly expanding its first four moments). For $s>0$,

$$ E(D^2/s-1\mid S=s)=(s-1)/(2l+1). \tag{11} $$

Also the four-index expansion gives

$$ ED^4\mid S=s=s+3s(s-1)+[4s(s-1)+6s(s-1)(s-2)]EZ^2
 +s(s-1)(s-2)(s-3)EZ^4. \tag{12} $$

In particular $E(D^4/s^2\mid S=s)\le C(1+s/l+(s/l)^2)$ for an absolute constant $C$ and every $s\ge1,l\ge1$; terms with too few indices are zero. Here $S$ is a Gamma-Poisson mixture with total Gamma shape $2l$ and intensity multiplier $t$. Its first two moments give

$$ E S=2lt,\qquad E S^2/l^2=4t^2+2t(1+t)/l. $$

For $t\le1$, these imply a uniform absolute upper bound on the second moment of each summand of (9), since $(D^2/s-1)^2\le D^4/s^2+1$. Independence between distinct cycles conditional on the core therefore gives

$$ \operatorname{Var}_{\rm ind}(T\mid\theta)\le C' L. \tag{13} $$

By (11) and the empty-case convention the conditional mean of a length-$l$ contribution is

$$ \frac{E[(S-1)_+]}{2l+1}=\frac{2lt-\Pr(S>0)}{2l+1}\ge0. $$

For $l\ge1/t$ it is at least $lt/(2l+1)\ge t/3$. Let $L_{\ge1/t}$ count such core cycles. A uniform $m$-permutation has $EL=H_m$ and $\operatorname{Var} L\le H_m$: its insertion construction expresses $L$ as the sum of independent Bernoulli variables of probabilities $1/j$ for $j=1,\ldots,m$. The expected number of smaller cycles is at most $H_{\lceil1/t\rceil-1}=O(\log\log m)$ under (8), using the exact mean $1/l$ for the count of length-$l$ cycles. Chebyshev and Markov therefore imply

$$ \Pr(L_{\ge1/t}\ge \tfrac12\log m)\longrightarrow1. $$

On this event the conditional mean of $T$ in the independent model is at least $t\log m/6$. Test whether $T>t\log m/12$. By (10), (13), conditional Chebyshev and $EL=H_m$, the shared model's false positive probability is $O(1/(t^2\log m))=o(1)$; the independent model's false negative probability is $o(1)+O(1/(t^2\log m))=o(1)$. Thus the observable marked-block laws in the two Poissonized models have TV tending to one. This argument uses no latent information in the test.

## 5. Return to deterministic numbers of marks

For the independent model, the totals $N_1=\sum_i X_i,N_2=\sum_i Y_i$ are independent Gamma-Poisson mixtures with Gamma shape $m$ and intensity multiplier $t$, independent of the initial core permutation. Gamma normalization shows that conditional on $(N_1,N_2)$ the membership vectors are exactly two independent Pólya urns of these lengths with initial weights $(l_i)$. Indeed independent Gamma variables normalized by their sum have the Dirichlet law of these parameters, independent of the sum; multinomial sampling from that vector gives the Pólya law. In the shared model, both totals are conditionally independent Poisson($tG$) given a single $G\sim\mathrm{Gamma}(m)$; the normalized Gamma vector is again independent of the totals and has the same Dirichlet law, now shared by the classes. These conclusions hold conditional on the core; the total laws do not depend on its cycle lengths.

Both total-count laws are TV-close to two independent Poisson($tm$) variables when $t\to0$. For completeness, if $G\sim\mathrm{Gamma}(m)$, write $u=G/m$. The KL of Poisson($tm u$) relative to Poisson($tm$) is $tm(u\log u-u+1)\le tm(u-1)^2$. Averaging gives at most $t$, since $Eu=1,\operatorname{Var}u=1/m$. Convexity of KL and the product rule (conditional on one shared $G$ or two independent ones) give joint KL at most $2t$, and hence TV at most $\sqrt t$. Replacing just the totals by the common independent Poisson pair therefore changes each Poissonized marked-block law by at most $\sqrt t$, preserving asymptotically perfect separation.

Now suppose $n\sqrt{\log m}/m\to\infty$. Let

$$ n_0=\min(n,\lfloor m/(\log m)^{1/4}\rfloor),\qquad t=n_0/(2m). $$

Then $n_0=o(m)$, $n_0\to\infty$ and (8) holds. Retain only $n_0$ labels per class if necessary; TV cannot increase under this restriction. For fixed size $n_0$ per class, generate a common random subsampling kernel on the observed partition: take independent Poisson($n_0/2$) sizes, subsample uniformly from each class without replacement if both sizes are at most $n_0$, and otherwise output a fixed failure symbol. The overflow probability is $o(1)$ (e.g. Chebyshev). Because the independent and shared urn laws are exchangeable within each class and consistent under deletion of marks (equivalently, multinomial draws from the respective Dirichlet vectors), these outputs differ by $o(1)$ in TV from the preceding common-total Poissonized models. Hence the deterministic size-$n_0$ independent and shared marked partition laws have TV tending to one, by data processing for this random kernel.

Finally for these $2n_0=o(m)$ retained marks, (3) and (4) show respectively that the actual product law is $o(1)$ from the independent uniform-core model and the uniform permutation law is $o(1)$ from the shared uniform-core model. The triangle inequality proves the desired TV tending to one. The restriction argument transfers it to the original $n$ and to any additional retained marks. All limits and tests use the same known mark class labels in both laws.

## 6. Scope and follow-ups

The new sharp scale is intrinsic to simultaneous marks from two private classes: a single private class is just uniform permutation insertion conditioned on avoiding private-only cycles, whereas independent class-specific urns add a small variance inflation in each of order $\log m$ observable cycle blocks. The aggregate imbalance detects this inflation above the scale. The full critical-window limit, the optimal scale for arbitrary unequal classes, and a comparable growing-mark result under a nontrivial cycle-count tilt remain open here. The proof uses standard elementary urn, Dirichlet, Gamma, and entropy identities; novelty of the combined sharp threshold is not asserted until a scoped literature comparison and independent review.
