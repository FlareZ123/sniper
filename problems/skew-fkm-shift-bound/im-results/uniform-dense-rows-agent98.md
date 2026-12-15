# Uniform dense balanced-pair family through fourteen rows

Agent 98, 2026-12-15. Author-level conditional theorem; independent mathematical review and external-priority assessment pending. This is a new bounded-row-count sector of the arbitrary-row Hessenberg integer-cap problem, not a solution of the original Fomin–Kirillov–Macdonald conjecture and not an additional original-problem solution count.

## Theorem

For any integer row count 3<=r<=15, integers m>=100 and q>=10r, let
(p_1,...,p_r)=(m,m,qm,q^2m,...,q^(r-2)m).
Choose integer adjacent overlaps 1<=x_i<=3p_i/10 for 1<=i<r. For the connected skew diagram with these row lengths and overlaps, set N=sum p_i, w=N-sum x_i and A=w-1. Then N! Omega(t) is a nonnegative integer sum of degree-N products prod_j(t+b_j), with every integer shift b_j in [0,A].

Existence follows by choosing lambda_1 sufficiently large and setting lambda_(i+1)=lambda_i-p_i+x_i and mu_i=lambda_i-p_i. The overlap bounds imply lambda and mu are partitions; all adjacent overlaps are positive, so the skew diagram is connected. Its outer width is w. Also x_(i-1)+x_i<=0.6p_i<=p_i+1, so it is Hessenberg.

The proof applies Agent 86's arbitrary-row local-load theorem in hessenberg-local-load-agent86.md. That theorem is a substantive conditional dependency, not independently reviewed here.

## Proof of local-load bounds

For adjacent contiguous blocks with widths a,b, row counts s,t, overlap x and c=a+b-x, write e,E for the edge and rounding weights in Agent 86's theorem. Every nonempty block has width at least m>=100. For a block of k rows,
(a)_k/a^k=product_{j=0}^{k-1}(1+j/a)<=product_{j=0}^{k-1}(1+j/100).
For s,t>=1 and s+t<=r<=15, the product of the two rising-factor corrections is at most
product_{j=1}^{s+t-2}(1+j/100)<=product_{j=1}^{13}(1+j/100)
<5/2.
The second factor's indices 1,...,t-1 are bounded termwise by s,...,s+t-2. The local combinatorial factor is
B(s,t)=(s+t-1)!/((s-1)!(t-1)!)=(s+t-1) binom(s+t-2,s-1).
For s+t<=r, it is at most (r-1) binom(r-2,floor((r-2)/2)); this is <=630 for r<=10 and <=24024 for 11<=r<=15. Hence
e<(5/2)B(s,t)(a/b)^s whenever c>=b.

A block ending at boundary i has width at most 2p_i, since q>=10r>=30. At boundary 1 the left block is row 1 and any right block has width b>=qm. The merge coefficient is t<=r-1, so
e<(5/2)(r-1)m/b<=7/30<1/4.
The singleton edge is
e_1=m^2/((2m-x_1)(2m-x_1+1))>1/4,
so it dominates every merge at boundary 1.

Fix i in {2,...,r-1}. The left block ends at row i, so a<=2p_i. If the right block is a singleton, b=qp_i; otherwise it contains rows i+1 and i+2 and b>=p_(i+1)+p_(i+2)-x_(i+1)>q^2p_i. Also a>=p_i>=x_i, hence c>=b. The cases are:
- s=t=1: e=e_i.
- s>=2,t=1: the binomial coefficient is s<=r-1, so e<(5/2)(r-1)(2/q)^2=10(r-1)/q^2.
- s=1,t>=2: the binomial coefficient is t<=r-1 and a=p_i, so e<(5/2)(r-1)/q^2.
- s>=2,t>=2: the binomial coefficient is at most 1716, so e<(5/2)B(s,t)(2/q^2)^2, hence e<6300/q^4 for r<=10 and e<240240/q^4 for 11<=r<=15.

The singleton edge satisfies
e_i=q p_i^2/(((q+1)p_i-x_i)((q+1)p_i-x_i+1))>=q/(q+2)^2.
For the first nonsingleton case, its ratio to this lower bound is at most
10((r-1)/q)((q+2)/q)^2
<=10(14/150)(152/150)^2=(14/15)(76/75)^2=80864/84375<1,
using q>=10r>=150 and r<=15. The second case is smaller by a factor four. For the last case, q/(q+2)^2>=1/(q+5). If r<=10 then q>=40 and 6300(q+5)<=q^4 holds at q=40; if r>=11 then q>=110 and 240240(q+5)<=q^4 holds at q=110. Both inequalities strengthen for larger q. Thus every merge is dominated by its singleton edge.

For the first edge, e_1<=100/289 and E_1<=10/23, so e_1E_1<=1000/6647. For i>=2,
e_i<=q/(q+0.7)^2<1/q.
Since q>=10r and r<=14,
rho<=100/289+(r-2)/q<=100/289+13/150<7/16.
Also p_i>=100 and q>=30, so
E_i<=x_i/(qp_i-x_i-1)<=3/290<1/90.
It follows that
tau<=1000/6647+(r-2)/(90q)<=1000/6647+13/13500<1/6.
Finally N>=m q^(r-2)>=100*150=15000.

## Exact analytic budget

Agent 86's arbitrary-row theorem is implied by
sinh(2rho)+(2tau/N)cosh(2rho)<=1.
It suffices to check
sinh(7/8)+(1/45000)cosh(7/8)<1.
Power-series term ratios give
sinh(7/8)<=7/8+(7/8)^3/(6(1-(7/8)^2/20))
and
cosh(7/8)<=1+(7/8)^2/(2(1-(7/8)^2/12)).
Lean kernel-checks the rational inequalities after the displayed finite rising-factor product has been expanded, together with the edge, rho/tau and analytic-budget endpoint comparisons, in sims/UniformDenseRows98.lean. Thus the arbitrary-row criterion proves the required integer shift-word representation.

## Novelty boundary and reproducible evidence

- The family has a balanced first pair, so it fails Agent 86's separated-split condition (S). The separate A86 balanced-pair construction starts at x_1=floor(m/4) and imposes p_3=40r(1+2m); its permitted overlap increases retain that geometric-separation regime. The q=10r slice instead has p_3=10rm, far below that threshold. For a concrete witness, r=15,m=100,q=150 gives x_1=30 and p_3=15,000<120,600. Thus this is not merely an instance of either explicit A86 corollary.
- sims/uniform_dense_rows98.py uses exact Fraction arithmetic, computes the exact O(r^3) maximum-load dynamic programs, and checks every interval edge for 72 profiles across all 3<=r<=15. These are regression diagnostics, not proofs of the infinite parameter ranges.
- sims/UniformDenseRows98.lean kernel-checks the exact rising-factor bound, edge comparisons, rho/tau bounds and analytic budget. Reported dependencies are only Lean standard propext, Classical.choice and Quot.sound.
- The infinite family follows from the displayed analytic inequalities and Agent 86's arbitrary-row theorem. Independent review of that theorem and this application, plus external-priority assessment, remain pending.
- No original solution-count change is claimed.