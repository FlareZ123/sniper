# Adjacent two-spike cut coefficient: complete sign classification

**Status:** uniform author-level partial theorem; independent mathematical review and external-priority assessment pending. This is a separated-cone obstruction, not a counterexample to the original univariate Fomin–Kirillov–Macdonald conjecture and not a new complete-solution count.

## Theorem

Let \(p,s\ge1\), \(q\ge3\), and \(0\le r\le q-1\). Consider the profile of length \(q+1\) with \(p\) in block \(r\), \(s\) in block \(r+1\), and zero in every other block. Let \(\Lambda\) be the top separated-coordinate coefficient
\[
\Lambda=(p+s+q+1)!
\sum_{C\subseteq\{1,\ldots,q\}}(-1)^{q-|C|}
\prod_G\frac{k_G!}{(m_G+k_G)!},
\]
where \(G\) runs over the consecutive groups induced by the cuts, \(m_G\) is the group mass and \(k_G\) its length. Put \(P=p+s\).

If the adjacent pair is interior, \(1\le r\le q-2\), put \(a=r\), \(b=q-r-1\). Then
\[
\boxed{
\Lambda=(-1)^{q-1}\left[
\frac{(P+q+1)!\,ps\,a!b!}{(p+a+1)!(s+b+1)!}
-P(P+1)(q-1)!
\right],
}
\]
and the bracket is strictly positive. Hence the interior-pair sign is \((-1)^{q-1}\).

If the pair touches the left endpoint (\(r=0\)), then
\[
\boxed{
\Lambda=(-1)^{q-2}\left[
\frac{(P+q+1)!\,s(q-1)!}{(p+1)!(s+q)!}
-Pq!
\right],
}
\]
and this bracket is strictly positive. The right-endpoint formula follows by reflection, swapping \(p\) and \(s\). Hence the endpoint-pair sign is \((-1)^{q-2}\).

Therefore every adjacent two-spike profile has a negative top separated coefficient in exactly these parity/location cases:
- \(q\) even and the adjacent pair is interior;
- \(q\) odd and the adjacent pair touches an endpoint.

Each such profile admits no nonnegative separated representation whose \(q\) minority shifts all lie in \([0,1]\).

## Proof

The signed sum of all consecutive block decompositions of \(n\) zero entries is \(1\) for \(n=0,1\) and \(0\) for \(n\ge2\). Indeed its generating function is
\[
\sum_{n\ge0}Z_nx^n=
\frac{1}{1-\sum_{k\ge1}(-1)^{k-1}x^k}=1+x.
\]
Thus zero runs outside the two spikes survive only when their lengths are at most one.

### Interior adjacent pair

Let \(a=r\), \(b=q-r-1\); both are at least one. The group containing the first spike can absorb either \(a\) or \(a-1\) zeros to its left, and the group containing the second spike can absorb either \(b\) or \(b-1\) zeros to its right. For each pair \(u\in\{a,a-1\}\), \(v\in\{b,b-1\}\), the spikes are either in separate groups or in one common group. Their combined contribution, after removing \((-1)^{u+v}\), is
\[
D(u,v)=
\frac{(u+1)!(v+1)!}{(p+u+1)!(s+v+1)!}
-\frac{(u+v+2)!}{(P+u+v+2)!}.
\]
Summing the four possibilities gives
\[
\Lambda=(P+q+1)!(-1)^{q-1}
\big[D(a,b)-D(a,b-1)-D(a-1,b)+D(a-1,b-1)\big].
\]
For \(A_p(u)=(u+1)!/(p+u+1)!\),
\[
A_p(u)-A_p(u-1)=-\frac{p\,u!}{(p+u+1)!}.
\]
The mixed difference of \(f(n)=(n+2)!/(P+n+2)!\) is
\[
f(n)-2f(n-1)+f(n-2)=\frac{P(P+1)n!}{(P+n+2)!}.
\]
Consequently
\[
\Delta_a\Delta_bD=
\frac{ps\,a!b!}{(p+a+1)!(s+b+1)!}
-\frac{P(P+1)(a+b)!}{(P+a+b+2)!}.
\]
Since \(a+b=q-1\), multiplication by \((P+q+1)!\) gives the displayed interior formula.

For positivity, the ratio of the first term in \(\Delta_a\Delta_bD\) to the second is
\[
R=\frac{ps}{P(P+1)}
\frac{\binom{P+a+b+2}{p+a+1}}{\binom{a+b}{a}}.
\]
Vandermonde's identity contains the two strictly positive summands
\[
\binom{P+2}{p+1}\binom{a+b}{a},\qquad
\binom{P+2}{p+2}\binom{a+b}{a-1},
\]
so \(R\) is strictly greater than \(ps\binom{P+2}{p+1}/(P(P+1))\). Since \(2\le p+1\le P\), binomial unimodality gives \(\binom{P+2}{p+1}\ge\binom{P+2}{2}\). Also \(ps\ge P-1\) and \(P\ge2\). Hence
\[
R>\frac{ps(P+2)}{2P}
\ge\frac{(P-1)(P+2)}{2P}\ge1,
\]
proving strict positivity.

### Endpoint adjacent pair

Take \(r=0\). There are no zeros to the left. On the right, the group containing the second spike can absorb either \(q-1\) or \(q-2\) zeros; all longer remaining zero runs cancel. The two combined joined/separated contributions are \(D(0,q-2)\) and \(D(0,q-1)\), so
\[
\Lambda=(-1)^{q-2}(P+q+1)!
\big[D(0,q-2)-D(0,q-1)\big].
\]
Direct subtraction yields
\[
D(0,b)-D(0,b+1)=
\frac{s(b+1)!}{(p+1)!(s+b+2)!}
-\frac{P(b+2)!}{(P+b+3)!}.
\]
Putting \(b=q-2\) gives the stated endpoint formula. The ratio of its first positive term to the second is
\[
R_{\rm end}=\frac{s}{Pq}\binom{P+q+1}{p+1}.
\]
Here \(2\le p+1\le P\le P+q-1\), so binomial unimodality gives
\[
R_{\rm end}\ge
\frac{s(P+q+1)(P+q)}{2Pq}>1,
\]
because \((P+q+1)(P+q)-2Pq=P^2+P+q^2+q>0\) and \(s\ge1\). This proves the endpoint bracket is strictly positive. Reflection proves the right-endpoint case.

Finally, under the cap-one separated-coordinate transform, each product contributes \(c_\nu\prod_j(1-t_{\nu,j})\ge0\) when \(c_\nu\ge0\) and \(0\le t_{\nu,j}\le1\). Every negative coefficient above is therefore an obstruction.

## Reproducibility and scope

- \`../sims/two_spike_adjacent96.py\` computes the original cut coefficient by a full interval-partition dynamic program, not by the reduced formulas. It checks 10,800 profiles for \(p,s\le12\), \(3\le q\le12\), and every adjacent position; it also checks 20,736 strict interior mixed-difference inequalities exactly.
- \`../sims/TwoSpikeAdjacent96.lean\` kernel-checks the interior four-term/mixed-difference identity, endpoint two-term reduction, and bounded positivity grids using Lean 4.36.0 core only. It is finite arithmetic replay, not a formalization of the unbounded Vandermonde proof.

The theorem concerns only the top separated coefficient and cap-one separated cone. It does not construct representations in positive-sign cases or settle the original univariate integer shift-word problem. Independent review and external novelty comparison remain outstanding.
