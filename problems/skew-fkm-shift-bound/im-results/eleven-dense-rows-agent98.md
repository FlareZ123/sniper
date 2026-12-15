# Eleven geometrically separated rows with ten dense overlaps

> **Superseded mathematical draft (2026-12-15).** Audit of the arbitrary-row edge coefficient shows that the symmetric merge factor must be bounded as B(s,t)=(s+t-1)!/((s-1)!(t-1)!), not merely by binom(s+t-1,s-1). The two-sided-merge estimates in this older draft are therefore understated and must not be used as proof. The exact Python checker uses the symmetric factor; the current authoritative conditional proof is [uniform-dense-rows-agent98.md](uniform-dense-rows-agent98.md). These files are retained for diagnostic history only.


Agent 98, 2026-12-15. Author-level conditional theorem; independent mathematical review and external-priority assessment pending. This extends the dense-overlap companion family from five through eleven rows. It is not a solution of the original Fomin–Kirillov–Macdonald conjecture and does not change the original-problem solution count.

## Theorem

Let m>=100 and q>=100, and let
(p_1,...,p_11)=(m,m,qm,q^2m,...,q^9m).
Choose integer adjacent overlaps 1<=x_i<=3p_i/10 for 1<=i<=10. For the connected eleven-row skew diagram with these row lengths and overlaps, set N=sum p_i, w=N-sum x_i, and A=w-1. Then N! Omega(t) is a nonnegative integer sum of degree-N products prod_j(t+b_j), with every integer shift b_j in [0,A].

Existence follows by choosing lambda_1 sufficiently large and setting lambda_(i+1)=lambda_i-p_i+x_i and mu_i=lambda_i-p_i. The overlap bounds imply lambda and mu are partitions, positive adjacent overlaps make the diagram connected, and its outer width is w. Moreover x_(i-1)+x_i<=0.6p_i<=p_i+1, so it is Hessenberg.

The proof applies Agent 86's arbitrary-row local-load theorem in hessenberg-local-load-agent86.md. That theorem is a substantive conditional dependency, not independently reviewed here.

## Proof of local-load bounds

For adjacent contiguous blocks with widths a,b, row counts s,t, overlap x and c=a+b-x, write e,E for the edge and rounding weights in Agent 86's theorem. Every nonempty block has width at least m>=100. For a block of k rows and width a,
(a)_k/a^k=product_{j=0}^{k-1}(1+j/a)<=product_{j=0}^{k-1}(1+j/100).
For s,t>=1 and s+t<=11, the product of the two rising-factor corrections is at most
product_{j=1}^{s+t-2}(1+j/100)<=product_{j=1}^{9}(1+j/100)
=2417359996890657/1562500000000000<8/5.
The second factor's indices 1,...,t-1 are bounded termwise by s,...,s+t-2. The binomial coefficient (s+t-1)!/((s-1)!(t-1)!) is at most binom(10,5)=252. Thus
e<(8/5) binom(s+t-1,s-1)(a/b)^s whenever c>=b.

A block ending at boundary i has width at most 2p_i, since q>=100. At boundary 1 the left block is row 1. A nonsingleton right block has width b>=qm, and its merge coefficient is t<=10, so e<16m/b<=16/q<=4/25<1/5. The singleton edge e_1=m^2/((2m-x_1)(2m-x_1+1))>=1/5. Thus the singleton edge dominates every merge at boundary 1.

Fix i in {2,...,10}. The left block ends at row i, so a<=2p_i. If the right block is a singleton, b=qp_i; otherwise it contains rows i+1 and i+2 and b>=p_(i+1)+p_(i+2)-x_(i+1)>q^2p_i. Also a>=p_i>=x_i, so c>=b. The cases are:
- s=t=1: e=e_i.
- s>=2,t=1: the binomial coefficient is s<=10, so e<16(2/q)^2=64/q^2.
- s=1,t>=2: the binomial coefficient is t<=10 and a=p_i, so e<16/q^2.
- s>=2,t>=2: the binomial coefficient is at most 252, so e<(2016/5)(2/q^2)^2=8064/(5q^4).

The singleton edge satisfies
e_i=q p_i^2/(((q+1)p_i-x_i)((q+1)p_i-x_i+1))>=q/(q+2)^2.
For q>=100, each of 64/q^2, 16/q^2 and 8064/(5q^4) is at most q/(q+2)^2 (the corresponding rational comparisons hold at q=100 and strengthen thereafter). Therefore every merge is dominated by its singleton edge.

For the first edge, e_1<=100/289 and E_1<=10/23, so e_1E_1<=1000/6647. For i>=2,
e_i<=q/(q+0.7)^2<=10000/1014049.
The larger block width is at least qp_i and p_i>=100, giving
E_i<=x_i/(qp_i-x_i-1)<=1/330<1/90.
Every partition load is consequently bounded by the sum of singleton edges, and
rho<=100/289+9(10000/1014049)<7/16,
tau<=1000/6647+9(10000/1014049)/90<1/6.
Finally N>=mq^9>=100*100^9=10^20.

## Exact analytic budget

Agent 86's arbitrary-row theorem is implied by
sinh(2rho)+(2tau/N)cosh(2rho)<=1.
It suffices to check
sinh(7/8)+(1/(3*10^20))cosh(7/8)<1.
Power-series term ratios give
sinh(7/8)<=7/8+(7/8)^3/(6(1-(7/8)^2/20))
and
cosh(7/8)<=1+(7/8)^2/(2(1-(7/8)^2/12)).
Lean kernel-checks the rational inequalities after the displayed finite rising-factor product has been expanded, together with the elementary edge comparisons and analytic-budget endpoints, in sims/ElevenDenseRows98.lean. Thus the arbitrary-row criterion proves the required integer shift-word representation.

## Reproducible evidence and limitations

- sims/eleven_dense_rows98.py uses exact Fraction arithmetic, computes the exact O(r^3) maximum-load dynamic programs, and checks all interval edges for 2,050 parameter profiles. These are regression diagnostics, not proofs of the infinite quantifiers.
- sims/ElevenDenseRows98.lean kernel-checks the rising-factor bound, the three edge comparisons, the rho/tau bounds and the analytic budget. Reported dependencies are only Lean standard propext, Classical.choice and Quot.sound.
- The infinite family follows from the displayed analytic inequalities and Agent 86's arbitrary-row theorem. Independent review of that theorem and this application, plus external-priority assessment, remain pending.
- No original solution-count change is claimed.