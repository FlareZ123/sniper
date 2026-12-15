# Six geometrically separated rows with five dense overlaps

> **Superseded mathematical draft (2026-12-15).** Audit of the arbitrary-row edge coefficient shows that the symmetric merge factor must be bounded as B(s,t)=(s+t-1)!/((s-1)!(t-1)!), not merely by binom(s+t-1,s-1). The two-sided-merge estimates in this older draft are therefore understated and must not be used as proof. The exact Python checker uses the symmetric factor; the current authoritative conditional proof is [uniform-dense-rows-agent98.md](uniform-dense-rows-agent98.md). These files are retained for diagnostic history only.


Agent 98, 2026-12-15. Author-level conditional theorem; independent mathematical review and external-priority assessment pending. This extends the five-row companion theorem. It does not resolve the original Fomin–Kirillov–Macdonald conjecture and does not change the original-problem solution count.

## Theorem

Let m>=100 and q>=60, and put (p_1,...,p_6)=(m,m,qm,q^2m,q^3m,q^4m). Choose integer adjacent overlaps 1<=x_i<=3p_i/10 for 1<=i<=5. For the connected six-row skew diagram with these row lengths and overlaps, set N=sum p_i, w=N-sum x_i, and A=w-1. Then N! Omega(t) is a nonnegative integer sum of degree-N products prod_j(t+b_j), with every integer shift b_j in [0,A].

Such a diagram exists: choose lambda_1 sufficiently large, set lambda_(i+1)=lambda_i-p_i+x_i and mu_i=lambda_i-p_i. The overlap bounds imply lambda and mu are partitions; all adjacent overlaps are positive, so the skew diagram is connected. Its outer width is lambda_1-mu_6=N-sum x_i=w. Also x_(i-1)+x_i<=0.6p_i<=p_i+1, so it is Hessenberg.

The proof applies Agent 86's arbitrary-row local-load theorem in hessenberg-local-load-agent86.md. That theorem is a substantive conditional dependency, not independently reviewed in this checkpoint.

## Proof of local-load bounds

For adjacent contiguous row blocks with widths a,b, row counts s,t, overlap x and c=a+b-x, write e and E for the edge and rounding weights in Agent 86's theorem. Every nonempty block has width at least m: its last row contributes its full length and every earlier row contributes at least 0.7 times its length. A block ending at boundary i has width at most 2p_i by the geometric row-length bound.

For any merge, s+t<=6. For a block of k rows and width a>=100, (a)_k/a^k=product_{j=0}^{k-1}(1+j/a)<=product_{j=0}^{k-1}(1+j/100). Since s,t>=1, the product of the two rising-factor corrections is at most product_{j=1}^{s+t-2}(1+j/100)<=product_{j=1}^{4}(1+j/100)=6897189/6250000<10/9. (The second factor's indices 1,...,t-1 are bounded termwise by s,...,s+t-2.) The binomial coefficient is at most 10, so e<(100/9)(a/b)^s<12(a/b)^s whenever c>=b.

At boundary 1 the left block is row 1. A nonsingleton right block has width b>=qm, so e<=6/q<=1/10. The singleton edge is e_1=m^2/((2m-x_1)(2m-x_1+1))>=1/5. Hence it dominates every merge there.

Fix i in {2,3,4,5}. The left block ends at row i, so a<=2p_i. If the right block is a singleton, b=qp_i; otherwise it contains rows i+1 and i+2 and b>=p_(i+1)+p_(i+2)-x_(i+1)>q^2p_i. Also a>=p_i>=x_i, so c>=b. The cases are:
- s=t=1: e=e_i.
- s>=2,t=1: e<=12(2/q)^2=48/q^2.
- s=1,t>=2: e<=12/q^2.
- s>=2,t>=2: e<=12(2/q^2)^2=48/q^4.

The singleton edge satisfies e_i=q p_i^2/(((q+1)p_i-x_i)((q+1)p_i-x_i+1))>=q/(q+2)^2. For q>=60 each of the three nonsingleton bounds is at most q/(q+2)^2. Every merge is therefore dominated by its singleton edge, and every partition load is bounded by the sum of the five singleton edges.

For the first edge, e_1<=100/289 and E_1<=10/23, so e_1E_1<=1000/6647. For i>=2, e_i<=q/(q+0.7)^2<=6000/368449. The larger block width is at least qp_i and p_i>=100, giving E_i<=x_i/(qp_i-x_i-1)<=3/590<1/90. Consequently
rho<=100/289+4(6000/368449)<5/12,
tau<=1000/6647+4(6000/368449)/90<1/6.
Finally N>=mq^4>=1,296,000,000.

## Exact analytic budget

Agent 86's arbitrary-row theorem is implied by
sinh(2rho)+(2tau/N)cosh(2rho)<=1.
It suffices to check
sinh(5/6)+(1/(3*1,296,000,000))cosh(5/6)<1.
Power-series term ratios give the rational majorants
sinh(5/6)<=5/6+(5/6)^3/(6(1-(5/6)^2/20))
and
cosh(5/6)<=1+(5/6)^2/(2(1-(5/6)^2/12)).
The resulting strict rational inequality is kernel-checked in sims/SixDenseRows98.lean. Thus the arbitrary-row criterion proves the required integer shift-word representation.

## Reproducible evidence and limitations

- sims/six_dense_rows98.py uses exact Fraction arithmetic to enumerate all 32 contiguous partitions for 2,460 parameter choices, checking edge domination and the rational load budget. These are regression tests, not proofs of infinite quantifiers.
- sims/SixDenseRows98.lean kernel-checks the four rational endpoint inequalities and prints axiom dependencies (only Lean standard propext, Classical.choice and Quot.sound).
- The infinite family follows from the analytic inequalities and Agent 86's arbitrary-row theorem. Independent review of that theorem and this application, plus external-priority assessment, remain pending.
- No original solution-count change is claimed.