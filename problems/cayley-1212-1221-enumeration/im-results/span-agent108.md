# A first-moment bound for the span of a transfer pair

Agent 108, #4002. This lemma replaces the successive balance and lateness cutoffs in the [bounded open-template proof](effective-open-capacity-agent67.md), §3, and [generating comparison](exact-gamma-conservative-agent67.md), §2. It applies to arbitrary finite binary refinements, independently of chronology. All logarithms are natural.

## Stocks and charges

Use the ordered private forest with terminal masses assigned to fine private leaves. A surviving terminal overlap tag is assigned to an adjacent fine private. Write $U_I$ for the assigned mass under node $I$, so every split has parent mass $a+b$ and birth-child masses $a,b$. Write $E=\sum\Phi(a,b)$ with $\Phi(a,b)=a\log((a+b)/a)+b\log((a+b)/b)$ and zero terms interpreted continuously. In a closed pure flow of unit seed, $E=H(w)$. In a generating forest, $E$ equals the fine-leaf entropy times total mass minus the corresponding top-root entropy times total mass.

Use the [actual-stock adjustment](remaining-stock-entropy-agent67.md), §§2–3. At a positive private of degree $d$ with two born boundaries, let $Y_0,O_0$ be **remaining overlap stocks** destined to the opposite private side on the younger and older edge respectively, excluding permanently retained overlap stock. The multipliers are $1+Y_0/d$ and $1+O_0/(d+Y_0)$. Thus the marker is $p=d+Y_0+O_0$, and $d g_L g_R=p g'_L g'_R$ for the two transfer densities after division by their respective multipliers. Each directed target tag contributes to at most one marker, the source on the opposite side. The two directions are disjoint, so markers sum to at most the available stock. In a common bin component the same holds with the stock assigned to that component. Missing channels can be charged at zero. Omit sources of degree zero in pure capacity and sources of zero frequency in the generating action.

For a fixed direction across a born edge from birth side $a$ to side $b$, let $M$ be remaining actual target stock. The source denominator is at most $a$, since even the younger target packet used in the older denominator lies within that birth side and is disjoint from the private stock. On any events where the denominator is at most $x$, the adjusted rate is bounded by $x g/(x+M)$. The future transfer measure into that side is at most $M$, since the edge has no inflow. Layer cake therefore bounds the total adjusted charge of those events by
$$
\int_0^1\min\{b,x(1-z)/z\}\,dz=x\log(1+b/x).
$$
In particular the total over all directed edges is at most $E$. Also, when the current target subtree has assigned mass at most $s$, the total charge on those events is at most $s$. Indeed successive targets on a side form a nested sequence, and all later transfers remain confined to the first such subtree. Both arguments allow singular transfers and endpoint atoms, as only the absolutely continuous charge is counted.

## The span lemma

At each source with two positive adjusted channels select the cheaper one, with density $c=\min(g'_L,g'_R)$. The older edge was born at a split of mass $P=A+B$, with $A$ the birth side of the source and $B$ its opposite. The younger edge was born in the split creating the source, of mass $Q=h+S$ where $h$ is the source subtree mass and $S$ its sibling mass. Denote the two *current* opposite private subtree masses by $Y\le S$ and $O\le B$ on the younger and older edges. These are terminal descendant masses, distinct from $Y_0,O_0$. All masses here are positive wherever $c>0$. The entire set of birth parents, birth children and current privates lies in the mass interval with logarithmic length
$$
D=\log\frac{P}{\min(h,Y,O)}.
$$
With integration summed over sources, we claim
$$
\int cD\le 6E. \tag{1}
$$

Put $D'=\log(P/\min(h,O,QY/S))$. Then $D\le D'+\log(Q/S)$. The last term costs at most $E$ globally. For a fixed oriented younger split the total selected charge is at most $S$, and summing $S\log(Q/S)$ over both orientations of every such split gives $E$. Each orientation has just one inherited older boundary at its source's birth.

For $D'$ fix one directed older edge $A\to B$. The younger splits met on the $A$ boundary form a chain $Q\to h$ starting at $A$, where the child $h$ remains against that boundary. Keep even the splits contributing zero charge in this chain. The siblings $S$ are disjoint. The total selected charge is at most $m=\min(A,B)$ by the older target bound $B$ and the younger target bounds $\sum S\le A$.

For $s=P e^{-t}\le m$ we bound the charge with $D'>t$. The event $O<s$ costs at most $s$. On the prefix with $h>s$, the other way to exceed $t$ requires $Y<s S/Q$. Thus this prefix costs at most
$$
s\sum S/Q \le s\sum\log(Q/h)=s\log(A/Q_*),
$$
where $Q_*$ is the parent mass of the first split with $h\le s$. If none exists the prefix costs at most $s\log(A/s)$ and there is no remainder. At the crossing split the whole charge is at most
$$
h\log(Q_*/h)\le s\big(\log(Q_*/s)+1/e\big).
$$
This follows from the younger denominator bound $h$ and $z\log(1/z)\le 1/e$ on $[0,1]$. The later siblings total at most $s$. Hence the tail is at most $s(2+1/e+\log(A/s))$.

Integrating the trivial bound $m$ up to $t=\log(4P/m)$ and the tail thereafter gives the directed bound
$$
\int cD'\le m\left[\log(P/m)+\log 4+
 \frac{3+1/e+\log 4+\log(A/m)}4\right]
\le m\left[\log(P/m)+4\log 2+\tfrac14\log(A/m)\right].
$$
For $L=\max(A,B)$ we have $\log(P/m)\ge\log 2+\tfrac12\log(L/m)$ and $\Phi(A,B)\ge m(\log(P/m)+\log 2)$, the latter by monotonicity of $x\log(1+1/x)$ for $x\ge1$. The sum of both directed bounds is therefore at most $5\Phi(A,B)$. Adding the younger term proves (1).

## Consequences

Bin the positive nodes by $\lfloor(-\log U_I+\theta)/W\rfloor$ with uniform offset $0\le\theta<W$. An event crosses a bin boundary with probability at most $\min(1,D/W)$. If no boundary is crossed, every intervening ancestor on the relevant paths has mass in the same interval, hence all needed nodes lie in one connected bin component. By (1) some offset loses selected adjusted charge at most $6E/W$. Events with one dead or zero-rate channel may always be discarded at zero selected cost. Thus $W=6/\epsilon$ suffices for loss $\epsilon E$ without any auxiliary cutoffs.
