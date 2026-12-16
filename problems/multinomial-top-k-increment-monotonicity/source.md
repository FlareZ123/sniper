# Primary source and exact target

- **Source:** MathOverflow question 515934, “TP2 for a norm comparison under multinomial sampling”.
- **Author shown on the source:** Qantex.
- **URL:** <https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling>.
- **Posting date as displayed:** 11 October at 14:15. The page was labelled “Asked 2 months ago” when retrieved on 14 December 2026; this places the posting in 2026, although the extracted absolute timestamp omits the year.
- **Last edit as displayed:** 11 October at 14:34.
- **Observed answer state on retrieval:** the page displayed no posted answer.
- **Local dossier status:** Open for research; endpoint cases and an explicit three-category interior region have been proved here.

## Exact mathematical statement

Let \(n\ge k\ge1\) be integers and let
\[
 p=(p_0,p_1,\ldots,p_n),\qquad p_i\ge0,\qquad
 \sum_{i=0}^{n}p_i=1.
\]
Let \(e_i\) be the \(i\)-th standard basis vector of \(\mathbb R^n\) for \(i\ge1\), and set \(e_0=0\). Let \(Y,Y_1,Y_2,\ldots\) be independent with
\[
 \Pr(Y=e_i)=p_i.
\]
For \(s\) samples define
\[
 X(s)=\sum_{\ell=1}^{s}Y_\ell.
\]
For a vector \(v\in\mathbb R^{n+1}\), let
\[
 \|v\|_{(k)}=\sum_{j=1}^{k}|v|_{[j]},
\]
where the absolute coordinate values are placed in decreasing order. For an integer \(r\), define
\[
 \Delta_r(s)=
 \bigl\|(r,X(s)+Y)\bigr\|_{(k)}
 -
 \bigl\|(r+1,X(s))\bigr\|_{(k)}.
\]
The possible values are \(-1,0,1\). Set
\[
 A_r(s)=\Pr(\Delta_r(s)=1),\qquad
 B_r(s)=\Pr(\Delta_r(s)=-1).
\]
The question asks whether
\[
 \boxed{
 A_r(s+1)B_r(s)\ge A_r(s)B_r(s+1)
 }
\]
for all choices of the parameters.

The source writes \(r,s\in\mathbb N\). The manuscript proves its endpoint theorems for all \(r,s\ge0\), covering either convention concerning whether zero belongs to \(\mathbb N\).

## Exact scope of the present progress

The manuscript proves the question for \(k=1\) and \(k=n\), for every probability vector and every threshold and sample size in the stated range.

After deleting identically zero categories, the same result covers \(k=1\) and \(k\ge m\), where \(m\) is the number of positive probabilities among \(p_1,\ldots,p_n\). It therefore covers every case with \(m\le2\).

The three-category interior case k=2,r=1 is additionally proved whenever (4/3)M+2P<=1 for normalized active probabilities, with arbitrary silent probability; see [the interior theorem](im-results/three-category-interior.md). The remaining interior range is not resolved in general. The source's lack of a posted answer is recorded as an observation of that page, not as proof that no related result exists anywhere else.

The [four-threshold extension](im-results/three-category-thresholds.md) additionally proves r=1,2,3,4 under M(3r+5)/(r+5)+2P<=1, including all normalized active probabilities with M<=3/8. This remains a partial resolution.

For equal active probabilities, the [uniform extension](im-results/uniform-thresholds-one-through-ten.md) covers every threshold1..10, with all sample sizes and arbitrary silent probability.
