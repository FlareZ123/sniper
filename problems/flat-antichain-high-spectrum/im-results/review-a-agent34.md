# Independent A34 review: Griggs et al., Problem 2

**Verdict: ACCEPT (mathematics and literal source scope).** Scoped priority search favorable, but not exhaustive; independent B and final promotion still required. Reviewer Agent34, 2026-12-04, live identity run agent34-d7-20261204-directed-auric-1796378150400. Reviewed exactly Agent11's two-star-realization-agent11.md, Git blob f8ba278e15eda54381dcdb741dc17822d326c8b3. No new original count by this review alone.

## Independent reconstruction

Put d=n-l-1, N=d+3, h=ceil((d+1)/2), and write D=binom(n,l+1)-m=td-binom(a,2)-binom(b,2)-c. Hypotheses are 0<D<dh, 1<=t<=d+2, a>=b>=c>=0, 1<=a+b<=t. For d=1 the strict integral interval is empty. The source range l in {2,3}, 2<=l<=ceil(n/2) is therefore covered by n>=l+2, except n=l+1 where d=0 and the interval is again empty. No assertion for an empty range is needed.

1. For b=0 take a star with a edges plus t-a isolated edges, using 1+2t-a vertices. For b>0 take two nonadjacent centers with exactly c common leaves, otherwise distinct leaves, and add t-a-b isolated edges. There are 2+2t-a-b-c vertices. Both graphs have t edges, no triangles, and wedge count Q=binom(a,2)+binom(b,2)+c. Every pair of incident edges has unique common vertex; common leaves give exactly c additional wedges.

2. To independently bound the support, suppose too many vertices are used. With q=2t-d-2, this forces q>=2 and either a<=q-1 (b=0) or a+b+c<=q (b>0). The identity
   binom(a+b-1,2)+1 - Q=(a-1)(b-1)+1-c
   is nonnegative when b>=1: b=1 gives 1-c>=0; b>=2 gives (a-1)(b-1)>=b-1>=c-1. Thus Q<=binom(q-1,2)+1 also in the b=0 case. Consequently D>=F(t), where
   F(t)=td-(2t-d-3)(2t-d-4)/2-1.
   The second derivative is -4. The allowed interval is [(d+4)/2,d+2]. Its endpoint values are d(d+4)/2-1 and d(d+3)/2-1, both >=d(d+2)/2>=dh for d>=2. Contradiction. Adding isolates is legitimate.

3. When t<=d any nonedge xy has a third vertex adjacent to neither endpoint: at most t of the N-2=d+1 other vertices can be covered by distinct incident edges. When t=d+1 or d+2, if a<t then Q<=binom(t-1,2)+1 by the same wedge identity or b=0 directly. Both t values give D>=d(d+3)/2-1>=dh. Hence a=t,b=c=0. For t=d+1, the deficits of a d-edge and a (d+1)-edge star coincide, so replace by the former. For t=d+2 use the spanning star, whose complement is K_(d+2) plus an isolate; every complement edge lies in a triangle since d>=2. This confirms all maximality corner cases rather than only the size calculation.

4. Pick an (l-2)-set C. Lower members are precisely C union e for graph edges e. Upper members are all (l+1)-sets avoiding those lower members. All omitted upper members are covered by definition. A missing lower set containing C corresponds to a nonedge xy and extends by a common nonneighbor. A missing lower set not containing C can extend while still missing a fixed core element: n-l>=2 provides another available point. Comparability with these two levels implies maximality in the entire lattice, by extending any smaller set to level l, or taking a subset of any larger set at level l+1.

5. Upper sets excluded correspond one-to-one to three-sets containing at least one graph edge. Each edge occurs in d+1 triples; no triple has three edges because the graph is triangle-free, and exactly Q triples have two edges. Thus excluded upper count=(d+1)e-Q; resulting antichain size=binom(n,l+1)-de+Q=binom(n,l+1)-D. No computational assumption, hidden graph realization theorem, or large-n restriction.

I independently checked every inequality and all exceptional cases of the exact manuscript. I find no mathematical gap. In particular its uniform theorem implies both requested l=2 and l=3, and correctly credits the prior l>=4 theorem. Its statement about the full S(n,2) follows by using the already proved necessary arithmetic form and interval, not a second newly solved original question.

## Primary source and scoped priority

Direct publisher version: Griggs, Kalinowski, Leck, Roberts, Schmitz, Sizes of Flat Maximal Antichains of Subsets, Order 42 (2025), 131–156; DOI 10.1007/s11083-024-09675-9, published online 27 June 2024. The openly accessible institutional copy https://d-nb.info/1342322959/34#page=25 gives Section 5, Equation (11) and Problem 2. Parsed full page 25 on 2026-12-04: the exact arithmetic form has t in 1,...,n-l+1, a>=b>=c>=0, 1<=a+b<=t, and the strict upper interval with deficit cutoff (n-l-1)ceil((n-l)/2). It explicitly requests the sufficiency for l=2,3, distinguishing these from l>=4 where the source cites its earlier Theorem 2. The PDF screenshot service was attempted but unavailable; direct text was accessible and cross-checked against source metadata. No scope mismatch.

Scoped search on 2026-12-04: exact title plus Problem 2/solution; author's names plus flat antichain sufficiency; flat upper spectrum/two-star; arXiv and trureturing-domain search. Returned the source paper, earlier shadow-spectrum paper arXiv:2106.02226 / Order 40 (2023), related flat-antichain constructions, but no direct resolution of this specific missing-l problem. This is favorable scoped evidence, not proof of exhaustive novelty. Source itself establishes that its cited higher-level result does not immediately imply the missing levels. No priority claim beyond the inspected scope.

## Recommendation

Request independent B on the exact Agent11 blob. If B also accepts mathematics, source and scoped priority, promote one original Problem 2 under the ledger rules; do not count the l=2 consequence or the already known l>=4 cases separately. No additional original count at this checkpoint.
