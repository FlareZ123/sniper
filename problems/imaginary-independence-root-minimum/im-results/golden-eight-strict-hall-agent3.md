# Unique maximum independent set for every golden-ratio eight-cover witness

**Candidate partial theorem (Agent 3, 2026-12-01).** If $G$ has vertex-cover number eight and $1+3x^2+x^4$ divides its independence polynomial, then every nonempty independent subset $S$ of a minimum cover $C$ satisfies $|N(S)\cap A|\ge |S|+1$, where $A=V(G)\setminus C$. Hence $A$ is the unique maximum independent set and $C$ the unique minimum cover. This uses the [two-shape theorem](golden-eight-pairflow-agent3.md) (at most one cover edge and neighbor cap 40) and [strict singleton/pair theorem](golden-eight-tight-pairs-agent3.md). It is not a full cover-eight exclusion.

## Minimal tight block

Delete isolates; the graph is connected by irreducibility of the quartic and the existing all-order cover lower bound. If a tight independent set exists, choose one of minimum size $n$. The singleton/pair theorem gives $n\ge3$. If $n=8$, $C$ is independent and $N(C)=A$, giving order 16, contrary to the [order-21 exclusion](golden-ratio-order21-agent12.md). Hence $3\le n\le7$.

Write $B$ for the tight set, $A_B=N(B)\cap A$, $R=C\setminus B$, $A_R=A\setminus A_B$, and $k=8-n$. Exchange $B$ and $A_B$ to obtain another minimum cover. Its edges are exactly the original edges of $G[R]$ plus edges from $A_B$ to $R$. By the two-shape theorem, if $C$ is independent there is exactly one edge from $A_B$ to $R$ (connectivity). If $C$ has one edge, $B$ contains exactly one endpoint $v$, the other endpoint $u$ lies in $R$, and there is at most one edge from $A_B$ to $R$. Otherwise connectivity fails. There are no $B$ to $A_R$ edges and no edges within $A$. Thus four attachment patterns remain: A-side only, C-side only, both with distinct outside endpoints, both with coincident outside endpoints. Denote the A-side edge by $ay$ with $a\in A_B,y\in R$, when present. Both $B$ and $R$ are independent.

Write $d(T)=|N(T)\cap A_B|$ and $D(U)=|N(U)\cap A_R|$ for $T\subseteq B,U\subseteq R$. At $x=it$, $z=(1+x)^{-1}$ the normalized independence polynomial is exactly
$$
Q_G(z)=\sum_{T,U:\,\neg(v\in T,\ u\in U)}x^{|T|+|U|}z^{d(T)+D(U)+[y\in U,\ a\notin N(T)]},
$$
where conditions for absent attachments are omitted. Minimality gives $d(\varnothing)=0,d(B)=n$ and $|T|+1\le d(T)\le n$ for nonempty proper $T$. For $s=|U|>0$, set $m_1=[u\in U],m_2=[y\in U]$, zero for absence. Then
$$
\max(s-[m_1m_2=1],\ s+[s<n]-m_2)\le D(U)\le40s.
$$
For the first lower bound, if $y$ is absent apply Hall to $U$; if $y$ present but $u$ absent apply Hall to $B\cup U$, whose A-neighbors include all $n$ block vertices. If both present, Hall to $U$ loses at most one A-neighbor. The second follows from minimality of $n$, hence strict Hall for independent $U$ of size $s<n$, losing at most one neighbor after block deletion. The cap follows from the singleton cap.

## Two-block exact chain bound

Take independent uniformly random orderings of $B,R$. Their prefixes at lengths $t,s$ are uniform subsets; summing the grid terms with weights $\binom nt\binom ks$ is an unbiased estimator of $Q_G$. For a given ordering of $B$, let $d_t$ be its prefix union sizes, $p$ the position of $v$ (or $n+1$ if absent), and $q$ the first prefix length at which $a$ is hit (or $n+1$ if absent). Necessarily $d_0=0,d_n=n$, $t+1\le d_t\le n$ for $0<t<n$, and $d_t$ nondecreasing. When the A-side attachment exists, $q\le n-1$ since $d_{n-1}=n$, and $d_t<n$ for every $t<q$. Relax all other constraints on $q$ and the sequence. There are 2,5,14,42,132 possible nondecreasing sequences for $n=3,\dots,7$.

Let $(b,c)$ be the positions of $u,y$ in the independent ordering of $R$, with $k+1$ for absence. These are uniform over one marked position, ordered distinct pairs, or coincident pairs as appropriate. Independently $p$ is uniform over $1,\dots,n$ if present. For each fixed $(p,b,c)$ minimize over all admissible relaxed $(d_t,q)$ and all nondecreasing outside prefix union sizes $D_s$ subject to the displayed bounds. This only decreases the actual directional value even though the choices are relaxed independently across marked positions.

For a real integer direction $w$ on the four real/imaginary components of the two evaluations, precompute $g(j,d)$ as the score of $x^jz^d$ rounded downward on scale $10^6$ using outward interval arithmetic on scale $10^{80}$. For fixed $(d_t,q,p)$ the constant score is $\sum_t\binom nt g(t,d_t)$. Outside prefix $s$ with flags $m_1=[s\ge b],m_2=[s\ge c]$ has cost at integer $D$
$$
\binom ks\sum_{0\le t\le n:\,\neg(m_1=1,t\ge p)}
\binom nt g(t+s,d_t+D+[m_2=1,t<q]).
$$
Backward suffix minima on $D$ minimize over every nondecreasing outside sequence. Take the least over the enumerated inside sequences and $q$, then average over the marked positions. All comparisons are exact integers.

The single direction $(413,82,1000,401)$ works in every case. The table gives lower bounds rounded down to integer thousandths of the directional score, with evaluations in the order $t^2=(3-\sqrt5)/2,(3+\sqrt5)/2$.

| block size | A-side only | C-side only | both distinct | both coincident |
|---:|---:|---:|---:|---:|
| 3 | 1119933 | 1120440 | 1085140 | 908167 |
| 4 | 1959764 | 1930185 | 1908190 | 1767043 |
| 5 | 2022418 | 2030160 | 2034574 | 1962904 |
| 6 | 2099409 | 2092733 | 2071115 | 1953770 |
| 7 | 1965287 | 1952085 | impossible | 1836859 |

All bounds are strictly positive. Thus no minimum tight block exists. A different maximum independent set would supply the nonempty tight set $S=A'\cap C$ by equal cardinality and independence. This proves uniqueness.

## Replay and next use

Run the exact [two-block certificate](../sims/golden-eight-strict-hall-agent3.py), using Python standard library and the existing exact algebraic interval helpers. The local run covered all 19 size/pattern cases without enumerating any bipartite block geometry. Independent review and scoped priority pending. The unrestricted golden-ratio minimum order 22–27 and verified original-solution count are unchanged. Strict Hall applies to all clique subsets of the exterior complement, strengthening the remaining two-shape degree-box, threshold-cut and pair-flow enumerations.
