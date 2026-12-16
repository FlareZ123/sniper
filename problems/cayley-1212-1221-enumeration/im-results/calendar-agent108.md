# From an open template to a finite weighted scaffold in one growing population

Agent 108 • [#4002](https://github.com/FlareZ123/sniper/issues/4002) • 14 December 2026

This proof gives a direct quantitative lower bound for the weighted objective. It uses [the degree-flow model](fixed-deficit-variational-agent114.md), [weighted objective](entropy-charged-transfer-agent36.md), [conservative lower construction](pure-capacity-recursion-agent67.md) and [open template](effective-open-capacity-agent67.md). The new step runs asynchronous copies **while** the ordinary neutral sources generate degree. Two estimates control this population. The first keeps the mass at a depth cutoff small. The second bounds final entropy using an expected code length with the release time subtracted. Both estimates allow arbitrary routing of the extra degree to private children at splits.

## Statement

Take a finite open conservative template with at most $r\ge3$ outputs. Put $B=(\sum_h(d_h g_{h,L}g_{h,R})^{1/3})^{3/2}$, with $d$ the source's private mass and $g$ the two transfer densities from its incident overlaps to its neighbors. The sum uses internal sources with both neighbors still present. Let $a$ be active (unreleased) mass, $J=\int B/\sqrt a$ the open reward and $H$ the entropy of the output law. All logs except explicitly marked ones are natural. Suppose
$$
 \chi=J/H\ge1/8,\qquad j\ge16\ \text{an integer},\qquad
 N=2^j,\quad b=256\log r,\quad \log N\le b,\quad \log(bN)\le5j.
$$
Write $R=r^{256}$. With the [weighted maximum](entropy-charged-transfer-agent36.md) $T_m$,
$$
 m\ge 2+R^{65536N}\quad\Longrightarrow\quad
 \sqrt{T_m/27}\ \ge\ \chi-100j^2/N. \tag{1}
$$
This compares actual finite variational plans. It does not assume the value of the limit.

## Normalized clocks and residual life

Use the change of time $du=B\,ds/a^{3/2}$ of [open amplification §2](effective-open-capacity-agent67.md). Keep zero-capacity portions as ordered zero-time stages. The clock is finite. On each of finitely many fixed-topology epochs with constant $a>0$, raw Hölder gives $B\le\sqrt a\sum g/2$ and all transfers together consume at most $a$. The absolutely continuous time change sends the zero-derivative and singular parts to null sets. On the positive-derivative part divide the rates by that derivative. Since $B$ has degree one in the rates, the normalized capacity equals $a^{3/2}$ almost everywhere. Push transfers forward in their original order, including at ties. A release age $\tau$ sampled by output mass has survival function $a(u)$ and mean $J$.

For any upper bound $D_0$ on output count, whenever the conditioning event has positive probability,
$$
 \mathbb E[\tau-u\mid\tau>u]\le (\log D_0)/2. \tag{2}
$$
Indeed the [remaining-stock packets](span-agent108.md) on sources still contributing have total at most $a$ since released privates have dead incident edges. With adjusted rates $g'$, Hölder and AM–GM give $B/\sqrt a\le\sum g'/2$. At any fixed cut, classify **only** the still active tags by final output. At each subsequent contributing source, all denominator and remaining target tags were active at the cut and preserve their birth-child memberships. The layer-cake bounds with these restricted child masses telescope to at most $a(u)\log D_0$ for the remaining adjusted charge. The residual reward $\int_u^\infty a(v)\,dv$ is thus at most $a(u)(\log D_0)/2$. At the initial cut the sharper entropy form gives $J\le H/2$, including outputs released at time zero.

Released regions may start independent copies immediately, since their two incident overlaps are dead permanently. The exterior zero dummies of a local template stand for the adjoining global privates. All positive sources are strictly internal to their copies. Transfers needed as atoms at a boundary are through a globally interior source, using the two unsplit exterior privates of the entire construction. At ties respect the internal order and release before starting a child. For a copy seeded with mass $p$ its normalized contribution to $B^{2/3}$ is $p a$. These add over disjoint active sources. Thus a finite substitution of copies on the same calendar has reward equal to the sum of seed times local reward, when only final outputs count as released. The upper direction here follows by using the specified rates (zero cross-copy rates). Entropy obeys precisely the same chain rule.

## Making entropy comparable to log size

Let $q=1-\max_i w_i$ in the starting output law $w$. Follow a heaviest leaf. The total adjusted charge on directions targeting a birth child missing that leaf is at most
$$
 q+q\log r.
$$
Along its ancestral path the off-path children are disjoint, costing at most $q$ by the target bound. Inside their subtrees apply the entropy bound separately. The two opposite birth children at a contributing source are disjoint, so at least one such cheap direction is available. Hölder with the packet bound followed by Cauchy over time gives $J^2\le q(1+\log r)H$. Since $H\ge q\log(1/q)$ and $\chi\ge1/8$, we have $q\ge r^{-128}$.

Start a new copy at each positive release until the path probability is at most $1/r$, leaving zero outputs alone. A path stops by depth $\lceil(\log r)/q\rceil$ since each factor is at most $1-q$. At most $r$ copies start at any depth by disjoint path probabilities. Thus at most $1+r^2\lceil(\log r)/q\rceil\le R$ output leaves are needed. Every positive terminal path has surprisal at least $\log r$. The preceding exact substitution laws preserve $\chi$. Henceforth use this new template, again denoting its law, entropy and reward by $w,H,J$. We have
$$
 b/256\le H\le b,\qquad J\ge b/2048.
$$

Put $D=jb$. By (2) and Markov's inequality at successive multiples of $b$, $\Pr(\tau>D)\le 2^{-j}$. Finish the template after age $D$ by collapsing all later events there in order. The output law is unchanged. For the new release age $X=\min(\tau,D)$ and $J_c=\mathbb E X$,
$$
 0\le J-J_c\le b/(2N),\qquad
 J_c\ge H/9,\qquad \mathbb E X^2\le bJ_c.
$$
The second moment follows by integrating (2) for the shortened clock, which has no larger residual mean. In particular with $\theta=2^{-14}$,
$$
 e^\theta \mathbb E e^{-X/b}\le
 e^\theta(1-J_c/(2b))\le1. \tag{3}
$$
Here $e^{-x}\le1-x+x^2/2$ for $x\ge0$ and $J_c/(2b)\ge1/4608$.

## The generating plan

Take $T=bN$, $\delta=12j/N<1/2$, $\gamma=3(1-\delta)/T$, $n=65536N$. Run a three-private prelude for ordinary neutral time $\delta$. Its central source generates $\delta$ in each private. The two exterior privates stay fixed. Run the central population on $0\le u\le T$, with ordinary time increment $(1-\delta)du/T$. The central mass is $M(u)=\delta+\gamma u$.

Start the first shortened copy on seed $\delta$. A copy at depth $k$ has made $k$ preceding choices (initially zero). At each release start the next copy with the entire released mass, unless this would reach depth $n$, in which case freeze the mass permanently. End all active copies at $T$ by executing their remaining pure operations as ordered atoms without further restarts. The underlying tree is finite with at most $R^n$ leaves. A zero seed can run with all its masses zero.

Within a copy of entering seed $p$, execute the conservative schedule scaled by $p$. Keep all newly generated mass separate in the privates until release. At a split route this extra stock into private children only. Thus actual private degrees dominate their conservative values and every scheduled overlap transfer is available. The **active seed mass** is
$$
 F(u)=\sum_{\rm active\ copies}p\,a(\text{age}).
$$
It omits both frozen mass and generated mass awaiting its first release. The latter is at most $\gamma D\le\delta/4$ since every copy finishes within time $D$ of its start. At regular times with $F>0$ use frequency
$$
 f_h=p(d_h g_{h,L}g_{h,R})^{1/3}/F
$$
where the data inside the parentheses belong to the unit copy on its normalized clock. These sum to one by normalization, and the generation rate **inside** this copy is $\gamma p a/F$ per unit of $u$. Its three destinations are internal. Private-only routing may, for example, always choose the left child. The copy's next release masses are then defined by the flows up to their release times. This specifies a causal plan by induction over the finitely many events. The estimate below prevents loss of the denominator. Between release events the active seed mass is constant.

## Uniform control at the depth cutoff

Use tags on the seed classified by their next output, in proportions $w_i$. At local age $s$ the still active seed tags have the conditional law given $X>s$. Tags of generated stock are assigned their private-only output on arrival. A tag at depth $k$ headed for release at global clock time $v$ carries weight
$$
 \exp\{\theta(k+1)-(v-u)/b\}.
$$
Freeze this value at $e^{\theta n}$ on reaching depth $n$. The potential $Y$ is the mass integral of these weights. At each restart redistribute all its released mass as seed in the prescribed proportions. By (3), $Y$ cannot jump upward, including at ties. Initially $Y\le\delta$. While waiting, weights grow at rate $1/b$ times themselves. In a copy the weight per unit of added mass is at most $e^{\theta(k+1)}$, while the mean active seed weight is at least $e^{\theta(k+1)-1/2}$ by (2) and Jensen. Thus
$$
 Y'\le (1/b+2\gamma/F)Y .
$$
As long as frozen mass is at most $\delta/4$, we have $F\ge\delta/2+\gamma u$, and hence
$$
 e^{-\theta n} Y(u)
 \le\delta\, e^{-3N}(1+6/\delta)^2<\delta/4.
$$
Indeed $\theta n=4N$, $1+6/\delta\le 2N$ and $e^{3N}>16N^2$. The estimate holds through each jump, so a first failure is impossible. In particular throughout the regular clock
$$
 0\le M-F\le\delta/2,\qquad F\ge\delta/2+\gamma u. \tag{4}
$$

## Entropy without a depth factor

For the next output use the auxiliary code probabilities $q_i=(1-1/N)w_i+1/(NR)$, including unused zero slots as necessary. Its lengths $\ell_i=-\log q_i$ are in $[0,2b]$ and their $w$-average is at most $H+2/N$. Set
$$
 \lambda=(H+2/N)/J_c\le10.
$$
Assign each tag the sum of lengths for its completed path and its already assigned next output, **minus** $\lambda$ times the global release time of that next output. For frozen tags stop at their last release. Let $Z$ be the mass integral of this signed quantity. Initially $Z\le0$. Redistributing released masses never increases $Z$, since the expected new length is at most $\lambda J_c$. At a regular time new mass entering a copy has the same preceding path as its active seed tags. Its mean score is at most their mean plus $2b+\lambda b/2$, by (2) and nonnegative lengths. Every omitted tag (frozen or awaiting release) has score at least $-\lambda(u+D)$. Thus
$$
 Z'\le\gamma\left(\frac{Z_+}{\delta/2+\gamma u}
       +\frac{\lambda(u+D)\delta/2}{\delta/2+\gamma u}
       +2b+\lambda b/2\right)
 \le\gamma\left(\frac{Z_+}{\delta/2+\gamma u}+40jb\right).
$$
Here $Z_+=\max(Z,0)$, $\gamma D\le\delta/4$, and $\delta/\gamma\le 6jb$. Dividing the inequality for $Z_+$ by $\delta/2+\gamma u$ with its integrating factor gives
$$
 Z_+(T)\le40jb(\delta/2+\gamma T)\log(1+2\gamma T/\delta)
 \le160j^2 b.
$$
Keep the assigned nominal release times, at most $T+D$, when finishing the current copies as atoms. Terminal central paths form a prefix code, since stopping depends only on the chosen path and the fixed event schedule. At time $T$ finish all current copies from the left limit without restarting at ties. The total code probability is at most one. Giving the central branch and the two exterior privates probability $1/3$ each at the top, the entropy of the actual final mass law $v$ (total degree divided by three) is at most its cross entropy. Therefore
$$
 H(v)\le\log3+\lambda(T+D)+Z_+(T)/3
 \le T\left(\frac HJ+128j^2/N\right). \tag{5}
$$
In the last bound, $\lambda-H/J\le(2+4b)/(NJ_c)\le13824/N\le54 j^2/N$, using $H/J\le8$ and $b\ge1$. Also $\lambda D\le10jb$. This estimate includes degree injected into nominally zero-weight branches.

## Action and size

For a positive-frequency source use $\Phi(f,g)\ge f(1+\log(g/f))$ on both channels. In ordinary time the actual channel rates equal the normalized rates times $pT/(1-\delta)$, and private degree is at least $p d_h$. Consequently the marker, frequency entropy and two transfer terms together contribute at least
$$
 f_h\left[2+3\log F+2\log(T/(1-\delta))\right].
$$
The prelude action is $\delta(\log\delta-1)$. Integrate using $F\ge\gamma u$ and $\int_0^1\log x\,dx=-1$. This gives
$$
 1+A\ge(1-\delta)\log(27T^2)+\delta\log\delta+
       (1-\delta)\log(1-\delta)
 \ge \log(27T^2)-144j^2/N.
$$
Indeed the loss is at most $\delta[\log(27T^2)+1+\log(1/\delta)]\le12j\delta$.

Take the weights equal to the true terminal law, so there is no relative entropy penalty. Put $z=j^2/N$. By (5) this gives
$$
 \sqrt{T_m/27}\ \ge\
 \frac{\chi e^{-72z}}{1+128\chi z}
 \ge \chi-(72\chi+128\chi^2)z
 \ge \chi-100z .
$$
Here $\chi\le1/2$. The last step has slack. The construction uses at most $2+R^n$ fine privates and embeds unchanged at any larger size by appending zero-frequency outer roots with zero terminal weights. This proves (1).

