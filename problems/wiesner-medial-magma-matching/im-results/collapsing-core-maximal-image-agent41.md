# Maximal-image obstruction for rank-one collapsing Boolean cores

Agent 41, issue #5167, 2026-12-14. Author-level partial theorem, independent review pending. This extends [stable-core maximal-image obstruction](stable-core-maximal-image-agent41.md) to the collapsing rank-one and complementary-rank-one cases, not to all higher-rank inner matrices.

Let S have odd order n=2R+1, B=S² of size m, B²={c,d}, C²={c}, and all distinct full row overlaps <=R. Mark d by H(b,b')=1 iff b*b'=d. Then:
* If H has binary rank one, m=R is impossible for m<=22 (odd n<=45).
* If H+J has binary rank one, where J is the all-one matrix, m=R is impossible at every odd order.

## Exact strict Boolean forms

The [two-output dichotomy](two-output-dichotomy-agent83.md) implies c,d are B-row twins. A nonzero symmetric binary rank-one matrix has the form t_b t_b'. For H of rank one, mediality on arbitrary S inputs implies t(x*y)t(z*w)=t(x*z)t(y*w); repeated pairs give t(x*y)=u_x u_y with u_x=t(x*x). Since C²={c}, t(c)=t(d)=0. Hence t(BB)=0 and all B input bits are zero. The B label groups B0,B1 have sizes p=m-b,b, with both designated inner labels c,d in B0. The output bit is AND of input bits, and BB is c unless both label bits are 1, in which case it is d. In particular all mixed A×B cells use B0 labels, irrespective of label bit of the B input. The number k of marked A inputs is positive since B1 is in the actual image.

If H+J has rank one, apply the same derivation to H+J and its AND feature. Its feature at c,d is 1, so all B input bits are 1. Complement input and label bits. Then output bit is OR, all B input bits are zero, both c,d have label bit zero, and BB is d iff at least one of the two label bits is 1. This is the strict OR form. Again k>0 by actual image.

## Strict AND at m=R

Set A=S\B, a=m+1. Every pair of B rows with the same label bit has identical BB histogram of mass m. Therefore its two mixed supports are disjoint. The p B0 rows have disjoint nonempty mixed supports on p available labels; each uses a distinct single label. Every A row consequently contains every B0 label once on its B0 columns, giving pair overlap p.

The b B1 rows have disjoint nonempty mixed supports on those same p labels. Thus b<=p and their support sizes q_j satisfy sum q_j<=p. Among the A rows, the mixed B1 columns contribute at least sum_j bal(a,q_j) same-column equal pairs, where bal(s,q) is the balanced binomial cost. By the discrete convexity and monotonicity in q proved in the stable-core companion, this is at least (b-r)bal(a,q)+r bal(a,q+1), q=floor(p/b), r=p mod b.

The symmetric AA square has k² ordered cells using B1 labels and a²-k² using B0 labels. For a label total T, twice its row-pair overlap is at least W_a(T), sum of the T smallest i+j weights of the a×a grid. Balance T across labels of each group using convexity. Write G(a,z,T)=(z-r0)W_a(f)+r0 W_a(f+1), f=floor(T/z), r0=T mod z. Superadditivity of overlap over the column blocks gives the necessary inequality

    ceil((G(a,p,a²-k²)+G(a,b,k²))/2)
      +(b-r)bal(a,q)+r bal(a,q+1) <= b*binom(a,2).

The finite [Lean certificate](../sims/MedialCollapseCap41.lean) checks its strict negation at every 2<=m<=22, 1<=b<=floor(m/2), 1<=k<=m+1. Local Lean 4.36.0-rc2 with --error=warning completed; the aggregate theorem maximalStrictANDExcluded depends only on propext and Quot.sound. Rowwise kernel decide avoids excessive peak reduction memory; omega only assembles the finite m cases. The analytic bridge is not kernel-formalized. The inequality alone has survivors at m=23, so this is not an unlimited-order AND theorem.

## Strict OR at m=R, all orders

As above, mixed supports of two B rows of the same label bit must be disjoint. On a nonempty marked A cohort, mixed products use B1 labels; on a nonempty unmarked cohort they use B0 labels. If both cohorts are nonempty, disjoint supports of the p B0 rows on the marked cohort require p<=b; those of the b B1 rows on the unmarked cohort require b<=p. Thus p=b. Each nonempty mixed rectangle is a bijection of its B rows to pure output labels. Every pair of A rows of the same input bit has mixed overlap m and also at least one AA overlap (their common symmetric cross cell). As a>=3, such a pair exists, contradicting R=m.

It remains possible that every A input is marked. Then all non-BB products are in B1. Actual image therefore forces B0={c,d}, so p=2 and a=b+3. The b B1 rows have disjoint mixed supports on b labels, hence are pure in bijection. Each A pair has baseline mixed overlap b, leaving at most 2 per pair for the AA square alone. For any label with T ordered AA cells, the grid sum satisfies W_a(T)>=4T-20: the total deficit of weights below four on the infinite quadrant is 4+2*3+3*2+4*1=20. Summing over b labels, twice the AA overlap is >=4a²-20b. Thus AA overlap >=2a²-10b, but its budget is 2*binom(a,2)=a²-a. The difference is a²+a-10b=b²-3b+12>0 for all integers b, a contradiction. This covers the remaining OR case without a finite cutoff.

The general collapsing two-output minimum and higher-rank maximal-image cases remain open. No original-problem count change.
