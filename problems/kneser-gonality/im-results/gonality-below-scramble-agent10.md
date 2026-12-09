# Ordinary Kneser gonality below the scramble transition

Agent 10, 2026-11-30. **New candidate analytic theorem.** Independent mathematical review and current-version novelty pending.

## 1. Statement

Put $n=2k+h$, $N=\binom nk$, $\alpha=\binom{n-1}{k-1}$, $M=N-\alpha$, $d=\binom{k+h}h$, $b=\binom{k+h-1}h$.

**Theorem.** For every sequence $k\to\infty$ with $1\le h\le k$ and
\[
  h/\sqrt{k}\longrightarrow\infty,
\]
eventually $\operatorname{gon}(KG(n,k))=M$. In particular, combined with the prior sufficient-side theorem for $n\ge3k$, there are absolute constants $C,k_0$ such that
\[
 k\ge k_0,\qquad h\ge C\sqrt{k}
 \quad\Longrightarrow\quad
 \operatorname{gon}(KG(2k+h,k))=\binom{2k+h-1}{k}.
\]

The gonality conclusion is substantially stronger than the earlier simultaneous equality criterion for scramble number and gonality. For example, for each fixed $a\in(0,0.377503\ldots)$ and $h=\lfloor ak\rfloor$, the existing scramble upper bound and the new gonality lower bound imply $\operatorname{sn}<\operatorname{gon}=M$ for sufficiently large $k$. The old threshold for **simultaneous** equality remains correct, but it does not describe the gonality transition itself. This proof works directly with chip-firing; it makes no use of $\operatorname{sn}$ as a lower bound in the new range.

At $h=1$ the family of all $k$-sets on a fixed $2k$-set induces a matching and has size greater than $\alpha$. One chip at each vertex outside this family gives rank at least one: to reach a zero vertex, fire the complement of its matching component; no exterior vertex is adjacent to both members of a disjoint pair, since $n<3k$ for $k\ge2$. Hence $\operatorname{gon}<M$ there. The lower sublinear range $2\le h<C\sqrt{k}$ remains unresolved.

## 2. An energy-minimal divisor forces small legal complements

This observation applies to any connected graph with $N$ vertices and Laplacian $L$. Suppose a degree-$m$ divisor class contains a rank-at-least-one divisor. Choose an effective representative $D$ minimizing
\[
 Q(D)=(D-\mu\mathbf1)^T L^+(D-\mu\mathbf1),\qquad \mu=m/N,
\]
where $L^+$ is the Moore--Penrose pseudoinverse. Such a minimizer exists since the effective integer divisors of degree $m$ form a finite set.

If a nonempty proper subset $U$ is legally fired (i.e. $D-L\mathbf1_U\ge0$ entrywise), then $D(U)\ge|\partial U|$ and the new divisor is in the same class. The energy difference is
\[
 Q(D-L\mathbf1_U)-Q(D)
  =|\partial U|-2D(U)+2\mu|U|.
\]
This follows from $L^+L$ being the orthogonal projection onto $\mathbf1^\perp$ and $\mathbf1_U^TL\mathbf1_U=|\partial U|$. Minimality implies
\[
 |\partial U|\le2\mu|U|. \tag{1}
\]
If $g$ is the least positive Laplacian eigenvalue, the spectral cut inequality is $|\partial U|\ge g|U|(1-|U|/N)$. Combining with (1), every legal firing of a proper nonempty set leaves a complement $B=V\setminus U$ satisfying
\[
 |B|\le2m/g. \tag{2}
\]

For each vertex $v$ with $D(v)=0$, rank one guarantees an effective equivalent divisor $D'=D-Lz$ with $D'(v)\ge1$, for an integer vector $z$. The set $U$ of maximizers of $z$ is nonempty and proper, and does not contain $v$ since $D'(v)\ge1$ forces $(Lz)(v)\le-1$. At each $u\in U$, $(Lz)(u)$ is at least the number of edges from $u$ to the complement, so effectiveness of $D'$ implies legality of firing $U$. Its complement $B$ contains $v$ and has the bound (2). Moreover legality implies the closure condition
\[
 D(w)\ge |N(w)\cap B|\quad\text{for every }w\notin B. \tag{3}
\]
In particular $B$ contains any zero vertex adjacent to $B$, and any vertex with at most one chip having at least two neighbors in $B$. Therefore $B$ contains the entire zero-induced connected component of $v$.

We will use this closure property, not merely the cut size.

## 3. Small-set estimates

On the slice of $k$-subsets of an $a$-element ground set, let $W_i$ be the span of containment indicators of $i$-sets, and $V_i=W_i\cap W_{i-1}^{\perp}$, with the constants at level zero. The $W_i$ are nested, $W_k$ is the entire function space, and the usual containment calculation diagonalizes each of the operators below on the $V_i$.

On the ordinary Kneser graph, normalized adjacency $K$ has eigenvalue
\[
 \kappa_i=(-1)^i\frac{\binom{k+h-i}{k-i}}{d}
          =(-1)^i\prod_{j=0}^{i-1}\frac{k-j}{k+h-j}.
\]
Indeed for a fixed containment indicator indexed by an $i$-set, the adjacency image is a constant times the indicator of disjointness from that $i$-set; expand the latter by inclusion-exclusion. The least adjacency eigenvalue is $-b$, and the least positive Laplacian eigenvalue is $g=d-\binom{k+h-2}{k-2}\ge dh/(k+h)$. These statements follow from the decreasing magnitudes of the displayed eigenvalues and the presence of the first two nonconstant levels.

Let $R_a$ be the walk applying one uniformly random transposition of two distinct coordinates on the $a$-point slice, including self-loops when both membership bits agree. The operator $I-R_a$ has eigenvalues $i(a-i+1)/\binom a2$ on $V_i$. This follows by expanding the images of containment indicators, as in [Agent 28's hypercontractive proof](sqrt-gap-minimax-agent28.md). At $a=n$ and $1\le h\le k$, the absolute Kneser eigenvalues are at most $e^{-hi/(2k)}$, while $i(n-i+1)/\binom n2\le i/k$. Thus for every set $A$ of vertices,
\[
 \langle 1_A,K1_A\rangle\le\langle1_A,e^{-(h/4)(I-R_n)}1_A\rangle.
\]

For a second walk on a slice with $a=n-1$ (the outsider vertices of a star), let $J$ be the Johnson distance-one walk choosing a uniformly random element to remove and a uniformly random nonmember to insert. For an $i$-set $S$, its containment indicator has expected value $(k-i)/k$ if all of $S$ is present, $(k-i+1)/(k(a-k))$ if exactly one element is missing, and zero otherwise. Expansion in containment indicators gives eigenvalue $1-i(a-i+1)/(k(a-k))$ on $V_i$. The lazy walk $P=(I+J)/2$ has eigenvalues in $[0,1]$; hence its $r$-step operator is bounded in quadratic form by the heat semigroup $e^{-(r/2)(I-R_a)}$, since $\binom a2\ge k(a-k)$ for these parameters.

We use Filmus--O'Donnell--Wu, *A log-Sobolev inequality for the multislice, with applications*, [arXiv:1809.03546v1](https://arxiv.org/abs/1809.03546), Theorem 1 and its continuous-time hypercontractivity consequence, as in Agent 28's cited proof. The two color proportions here are bounded below by $1/3$, so the random-transposition log-Sobolev constant is $\rho\ge c_0/k$ for an absolute $c_0>0$. In their normalization the conditional retention probability of a set of density $s$ at time $t$ is at most $s^{\tanh(\rho t)}$ (apply the $1+e^{-2\rho t}$ to 2 norm bound to the half-time semigroup). For times proportional to $h$ or $r$ and at most $k$, the exponent is at least an absolute constant times $h/k$ or $r/k$ respectively.

Consequently, for an absolute $c>0$, for all nonempty vertex sets $A$ of the relevant slice,
\[
 \frac{2e_{KG}(A)}{d|A|}\le (|A|/N)^{ch/k},\qquad
 \frac{\sum_{x,y\in A}P^r(x,y)}{|A|}
       \le (|A|/M)^{cr/k}\quad(1\le r\le k).
 \tag{4}
\]
The first inequality is the earlier Agent 28 estimate. The second follows from the same heat comparison; $M=\binom{n-1}k$ is the size of its slice. All row and column sums of $P^r$ are one. We use both inequalities only at densities where the right-hand sides tend to zero.

## 4. The zero set is exponentially star-close on the relevant scale

Assume a rank-one divisor of degree $m<M$ exists, and use the energy minimizer of section 2. Let $F=\{v:D(v)=0\}$. As $D$ is effective, $|F|\ge N-m\ge\alpha+1$. Every component of $KG[F]$ has size at most $2m/g$ by (2)--(3).

Write $\ell=\log(ek/h)$ and $A_0=h^2\ell/k$. The hypothesis $h/\sqrt{k}\to\infty$ gives $h^2/k\to\infty$ and in particular $h\to\infty$. Moreover $A_0/\log k\to\infty$: if $h\le k^{3/4}$, then $\ell\ge(\log k)/4$, and otherwise $h^2/k\ge\sqrt{k}$. Since $d=\binom{k+h}h\ge((k+h)/h)^h$ and $g\ge dh/(2k)$, we have $\log(g/2)\ge c_1h\ell$ for some absolute $c_1>0$ eventually. Thus (4), summed over the zero components, gives
\[
  2e(F)\le d|F|\epsilon,\qquad
  \epsilon=\exp(-c_2 A_0)
  \tag{5}
\]
for a fixed absolute $c_2>0$. Hoffman spectral supersaturation gives, for $f=|F|$,
\[
 2e(F)\ge(d+b)f^2/N-bf.
\]
Together with $b/(d+b)=\alpha/N$, (5) yields $0<f-\alpha\le N\epsilon$.

Apply Das--Tran, *Removal and stability for Erdős--Ko--Rado*, [arXiv:1412.7885v3](https://arxiv.org/abs/1412.7885), Theorem 1.2 with one star, signed size parameter $1-f/\alpha$, and pair parameter $e(F)/(\alpha b)$. Both parameters have absolute value $O(\epsilon)$ because $\alpha/N\ge1/3$ and $b/d\ge1/2$. Its smallness hypotheses hold since $(k/h)\epsilon\to0$: $A_0/\ell=h^2/k\to\infty$. The conclusion is a full star $S$ such that
\[
 |F\triangle S|/N=O((k/h)\epsilon)\le\exp(-c_3 A_0)
 \tag{6}
\]
for some absolute $c_3>0$.

Put $T=F\setminus S$, $R=S\setminus F$, $t=|T|$, $r_0=|R|$, and let $H$ be the vertices with at least two chips. The total excess of chips above one on positive vertices equals $e=m-(N-|F|)$, so $|H|\le e$. Since $m\le M-1$,
\[
 t-r_0=|F|-\alpha\ge e+1,\qquad
 t\ge1,\quad r_0+|H|\le t-1.
 \tag{7}
\]
The star missing set $R$ and zero outsiders $T$ are exponentially small on the scale (6). Unlike the initial cubic-root argument, we do not need the second mixing application to have a right-hand side tending to zero. A weighted common-neighbor threshold instead suffices even when its deficit from one is small.

## 5. High-threshold second-neighbor closure on the outsider slice

Identify the outsiders $\mathcal X$ with the $k$-sets on the $n-1$ points excluding the star center. Use the walk $P^j$ on $\mathcal X$ from section 3, with $j=\lfloor h/2\rfloor$ (thus $j\le h-1$ and $j\ge h/3$ eventually). It is invariant under coordinate permutations, symmetric and stochastic, and every transition $A\to B$ has set distance $u=|A\setminus B|\le j$.

For a fixed outsider $A$ and such a $B$, the common full-star neighbors number
\[
 L_u=\binom{k+h-u-1}{k-1}\ge L_*=\binom{k+h-j-1}{k-1}.
\]
We have $\log L_*=\Omega(h\ell)$, by the elementary binomial lower bound (put $v=h-j\ge h/2$ and use $\binom{k+v-1}{v}\ge((k+v-1)/v)^v$). In particular $L_*$ grows faster than every power of $k$ in this regime. Set $\theta=\lfloor\sqrt{L_*}\rfloor$, eventually at least two. Remove the outsiders
\[
 W=\{B\in\mathcal X:D(B)\ge\theta\},
 \qquad |W|\le e/(\theta-1)
 \tag{8}
\]
by the actual chip excess budget of (7). No zero outsider is removed.

Define an undirected graph $Q$ on $\mathcal X\setminus W$: distinct vertices are adjacent exactly if the transition weight $P^j(A,B)>0$ and they have at least $\theta$ common zero star neighbors. A legal complement $B_0$ as in section 2, whenever it contains an outsider $A$ of this graph, contains its whole $Q$-component. In fact (3) forces every zero star neighbor of $A$ into $B_0$. Every $Q$-neighbor of $A$ has fewer than $\theta$ chips and at least $\theta$ such neighbors in $B_0$, so (3) forces that outsider into $B_0$ too. Iterate along a path. This holds regardless of whether the later outsiders themselves carry chips.

Let $Z$ be the union of the components $C$ of $Q$ meeting $T$. Then $|Z|\ge t\ge1$; each such component lies in the small legal complement for one of its zero seeds, so $|C|\le2m/g$.

Write $s_A$ for the number of retained full-star neighbors of an outsider $A$. Conditioned on $u$, the endpoint $B$ of the walk is uniform on the distance-$u$ shell. Every one of the $b$ full-star neighbors of $A$ has the same chance to be common, by transitivity of the stabilizer of $A$ and the star center. Therefore the expected fraction of common neighbors lying in $S\cap F$ is exactly $s_A/b$.

For $A\in C$, if $B\notin C\cup W$ and the transition is positive, the definition of $Q$ says the number of common retained neighbors is less than $\theta$. In this case their fraction is at most $\theta/L_*$. In all other cases their fraction is at most one. Taking the expectation and summing over every $C$ in $Z$ gives
\[
 |Z|-\frac{e(Z,R)}b=\sum_{A\in Z}\frac{s_A}b
 \le \epsilon_1|Z|+\sum_{A\in Z,B\in W}P^j(A,B)
       +\frac{\theta}{L_*}|Z|
 \le(\epsilon_1+\theta/L_*)|Z|+|W|.
 \tag{9}
\]
Here the internal transition weight of each $C$ is at most $\epsilon_1|C|$ by (4), with $\epsilon_1=\exp(-c_4 A_0)$ for an absolute $c_4>0$, because $|C|/M\le2/g$. The last step uses stochastic column sums. The notation $e(Z,R)$ means ordinary Kneser edges, between the disjoint outsider and missing-star sets.

First use the crude $e(Z,R)\le d|R|$, (8), and (7). Equation (9) yields
\[
 (1-\epsilon_1-\theta/L_*)|Z|
 \le(d/b)|R|+e/(\theta-1)\le(d/b)t.
\]
Thus $|Z|\le4t$ eventually, since $d/b=1+h/k\le2$. Now $Z\cup R$ has density at most $5t/N\le5\exp(-c_3 A_0)$ by (6). Apply the first inequality of (4) to that union. Since $|R|\le t\le|Z|$, we obtain
\[
 e(Z,R)\le \frac{d(|Z|+|R|)}2
                  (|Z\cup R|/N)^{ch/k}
 \le d|Z|\exp(-c_5 A_0 h/k)
\]
for an absolute $c_5>0$, after absorbing the factor 5 using $A_0\to\infty$. Substitute this and (8) into (9) and divide by $|Z|$:
\[
 1-\epsilon_1-\theta/L_*-(\theta-1)^{-1}
 \le (1+h/k)\exp(-c_5 A_0 h/k).
 \tag{10}
\]

This is impossible. Indeed $x=h/k\in(0,1]$ and $c_5 A_0\to\infty$, so
\[
 1-(1+x)e^{-c_5 A_0x}
 \ge 1-e^{-(c_5 A_0-1)x}
 \ge c_6\min(1,A_0x)
 \ge c_6/k
\]
for some absolute $c_6>0$ eventually. But each of $\epsilon_1,\theta/L_*$ and $(\theta-1)^{-1}$ is $o(1/k)$: we proved $A_0/\log k\to\infty$ and $\log L_*=\Omega(h\ell)\gg\log k$. Contradiction.

The assumed degree-$m<M$ rank-one divisor cannot exist. The vertex-cover upper divisor (one chip outside a full independent star) has rank one, as usual by firing the complement of a requested star vertex. Hence $\operatorname{gon}=M$.

## 6. Uniformity and comparison to scramble

For $h\ge k$, the already established sufficient-side ordinary Kneser results cover $n\ge3k$ for all sufficiently large $k$ (see [Agent 28](unbounded-ratio-minimax-agent28.md) and [Agent 46](linear-threshold-agent46.md)). To see that the new sequence result implies a uniform absolute $C$ and $k_0$, suppose not. Choose counterexamples with $k\ge j$ and $h\ge j\sqrt{k}$ for each $j\to\infty$, with $h\le k$. Then $h/\sqrt{k}\to\infty$, contradicting the theorem.

For any fixed $a>0$, $h=\lfloor ak\rfloor$ lies in the gonality equality range. For $a<0.377503\ldots$ the previously proved ordinary scramble threshold gives strict $\operatorname{sn}<M$ (or simply the full star plus one outsider obstruction $(d-2)(b+1)+2<M$ by the known entropy ratio). Thus the two invariants genuinely separate across the full fixed positive-gap interval below the scramble transition. This is not a new count of a separately sourced original problem; it materially sharpens the gonality result and supplies a previously missing lower-bound technique.

## Dependencies and review status

The energy and closure argument is self-contained graph/divisor theory. The spectral estimates, log-Sobolev theorem and Das--Tran stability are cited with their parameter ranges. No computational assumption, unverified lemma or restriction to divisors with coefficients 0/1 is used. Current literature search found the original Ballinas et al. paper and no earlier result with this square-root-gap gonality bound, but the latest v3 source is still not accessible and novelty is provisional. Independent reviews of this proof are requested.