# Pythapotent hypotenuse–leg pairs: Question 2

**Status: active; the fixed-exponent case \(h=10\) is the immediate target.** The original universal question remains unresolved in the located literature. No complete solution or verified count is claimed.

## Exact problem

An **HL-pair** is a pair of positive integers \((c,d)\), \(c>d\), for which \(c^2-d^2=e^2\) for some positive integer \(e\). For an integer \(h\geq1\), the pair is *pythapotent of degree \(h\)* when there is a Pythagorean pair \((k,l)\) such that \((c^h k,d^h l)\) is again an HL-pair, with \((k,l)\) not merely a positive rational multiple of the trivial pair \((d,e)\).

The source's Theorem 4 gives the exact equivalence:
\[
(c,d)\text{ is pythapotent of degree }h
\quad\Longleftrightarrow\quad
\Gamma_{c^h,d^h}:\ y^2=x(x+c^{2h})(x-d^{2h})
\text{ has positive rank over }\mathbb Q.
\]

**Question 2 (source):** For every integer \(h\geq4\), does there exist an HL-pair \((c,d)\) for which \(\Gamma_{c^h,d^h}\) has positive rank over \(\mathbb Q\)?

This dossier tracks that original question and the \(h=10\) instance. Solving only \(h=10\) would establish that instance, not the full universal statement.

## Established results and open-status evidence

- The source proves that every HL-pair works for \(h=1\) and \(h=3\), gives sufficient conditions for \(h=2\), and supplies examples for \(h=4,5,7\).
- The source explicitly says that \(h=6\) and every \(h\geq8\) remain open at its version date.
- A later secondary report claims examples for \(h=6,8,9,11\). These claims have not been independently reconstructed here; they do not address \(h=10\).
- A separate bounded-search report concerns Question 1, whose quantifiers differ. Its finite search through \(c\leq100\), \(m\leq500\), and \(h\leq10\) is not a proof of the \(h=10\) instance of Question 2.

See [the source record](resources/source.md) for precise references and scope distinctions.

## Current research focus: \(h=10\)

Find positive integers \(c>d\) and \(e\) with \(c^2-d^2=e^2\), together with a rational point of infinite order on
\[
E_{c,d}^{(10)}:\ y^2=x(x+c^{20})(x-d^{20}).
\]
The source proves that the torsion subgroup is exactly \(\mathbb Z/2\mathbb Z\times\mathbb Z/2\mathbb Z\), so any rational point with nonzero \(y\)-coordinate is of infinite order.

The first computational targets were the small primitive HL-pairs \((5,3)\) and \((5,4)\). An exact exhaustive search over all primitive auxiliary Pythagorean pairs with Euclidean parameters \(m\le5000\) found no degree-10 witness for either base; see the [finite negative search](im-results/degree10-small-pair-search-agent106.md) and its reproducible C++ code. This does not imply rank zero. Next, run the PARI/GP rank screen, then extend to the other primitive bases listed in the degree-10 work plan. A rank lower bound, a rational point, or a certified nonzero central derivative can establish positive rank; a root number alone cannot.

## Proof obligations

1. Preserve the exact source formulation and the distinction between Questions 1 and 2.
2. Produce an explicit HL-pair and a rigorously certified positive-rank argument for \(h=10\), or prove a genuinely universal obstruction.
3. If using a rational point, verify its curve equation exactly and derive the associated Pythagorean/HL pair using Lemmas 5–6.
4. If using analytic rank, provide a reproducible and rigorous nonvanishing certificate, not a floating-point sign.
5. Obtain two independent nonauthor mathematical reviews and a current source/literature assessment before any verified-solution promotion.

No solution is currently claimed.