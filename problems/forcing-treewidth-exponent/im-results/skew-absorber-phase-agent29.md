# Exact large-interface phase transition for universal URM absorbers

Agent29, issue #3972, 2026-12-05. Analytic companion to [the sharp uniform absorber bound](skew-universal-absorber-agent29.md); not the unrestricted skew seed-size classification.

## Theorem

Use the earlier absorber model: a fixed internal columns, a+q+k rows, r port columns; every q-subset of ports together with all internal columns admits a uniquely restricted matching (URM) of size at least a+q-s. Here k,s,a are nonnegative integers and r>=q>=s+2. Let delta be the binary corank of the internal columns (a minus their rank), so necessarily 0<=delta<=min(a,s). Put

    t=s-delta, c=k+s+1, T=(2^(t+2)-2)c.

For fixed k,s,q,a,delta with these assumptions, the maximum achievable port surplus r-q is exactly c when q>=T. For q<T it is at least c+1. In particular T is the sharp transition for whether the surplus can exceed the linear value c. Both assertions include explicit finite constructions for the specified internal corank and do not depend on auxiliary size. At q>=T an overcapacity absorber has an explicitly computable rejected q-set using only binary elimination and counting, in polynomial time.

A further necessary bound holds for every integer j>=2: define

    T_j=floor((c+j-2)(2^(t+j)-2^(j-1))/(2^(j-1)-1)).

If q>=T_j, then r-q<=c+j-2. In particular, whenever max(s+2,T_3)<=q<T_2, the maximum surplus is exactly c+1, giving a second exact plateau. The earlier uniform bound remains applicable for all q. No full capacity formula below these plateaus is asserted.

## Binary quotient and upper bound

A URM of size m gives a square incidence minor with exactly one nonzero determinant term, hence rank at least m over F_2. Quotient the column space by the span of the internal columns, of dimension a-delta. The projected port matrix P has at most q+k+delta rows (or coordinates). Every q-subset must have rank at least q-t. This means no (t+1)-dimensional subspace of its binary kernel can be supported on at most q port coordinates.

Suppose r>=q+c+1. Discard arbitrary ports until exactly N=q+c+1 remain; the universal property persists. The kernel has dimension at least N-(q+k+delta)=t+2. Fix a subspace D of that dimension and represent the coordinate evaluations on D by binary linear functionals f_i in D*. If z evaluations are zero, and m is the largest multiplicity of a nonzero type, then N<=z+(2^(t+2)-1)m. If q>=T, N> (2^(t+2)-1)c. It follows that z+m>=c+1: otherwise N<=z+(2^(t+2)-1)(c-z)<= (2^(t+2)-1)c. Choose a nonzero most frequent evaluation f. All zero evaluations and evaluations equal to f vanish on ker f, a subspace of dimension t+1. Thus choose c+1 of these indices to discard. The other q coordinates contain the entire support of ker f. Their rank is at most q-(t+1), contradiction.

The argument is algorithmic: check delta<=s, form the quotient and a kernel basis by binary elimination, select the first t+2 independent basis vectors, bucket their coordinate evaluations, and discard c+1 indices of zero or the most frequent nonzero type. All work is polynomial in the explicit matrix dimensions, not exponential in t. If delta>s every q-set already fails.

For the general inequality suppose r>=q+l, l=c+j-1, and retain exactly q+l ports. Fix a (t+j)-dimensional kernel subspace D. Every (t+1)-dimensional subspace of D has at most l-1 identically zero coordinates, else it is supported on q or fewer. Equivalently, every (j-1)-dimensional subspace W of D* contains at most l-1 evaluation forms, counting multiplicity and zero forms. In a uniformly random such W a given nonzero form belongs with probability (2^(j-1)-1)/(2^(t+j)-1), by double counting all nonzero elements of W. Zero forms belong surely. Therefore (q+l)(2^(j-1)-1)/(2^(t+j)-1)<=l-1. Rearrangement and integrality show q<=T_j-1. This establishes the staircase upper bounds, including T_2=T. No generalized coding bound is assumed without proof.

## Lower bound: linear surplus at every q

Take delta of the fixed internal columns identically zero (always omitted), and a-delta independent isolated row-column pairs. Remaining row budget M=q+k+delta. Put the M identity columns and one all-ones column on these rows, and t extra copies of any one column. The number of ports is M+1+t=q+c. Every q-set contains at least q-t distinct types, and any selection of at most M distinct core types has a URM saturating the selection: match identity columns to their own rows and, if the all-ones column occurs, match it to an unused row. Select q-t distinct types and combine with the a-delta internal matches to attain a+q-s. This proves the claimed lower bound, including delta>0.

## Recursive binary-form peeling lemma

For all d>=1 and d<=n<=2^d-1 there is an explicit set V of n distinct nonzero binary d-dimensional forms with n-d row checks (each a triple of forms summing to zero) such that any two distinct elements of V can be extended to a d-element set from which all V peel by singleton row checks. For d=1 the unique singleton suffices; in all dimensions any one element can be extended as well (choose a second element when d>=2).

Induct on d. For d>=2, let e be the last standard basis vector, b=min(n-1,2^(d-1)-1), p=n-1-b. Then d-1<=b<=2^(d-1)-1 and 0<=p<=b. Take the induction set U of b forms in the hyperplane of last coordinate zero, include e and every form x in U, and include x+e for any p of them. Use the induction rows and a triple {e,x,x+e} for each included lift. Row count (b-(d-1))+p=n-d.

Given two known forms:
- If one is e, derive the other form's representative x in U if needed, using its triple. Complete the singleton x to a successful (d-1)-set in U by adding d-2 forms.
- If the forms are x and x+e, derive e; use the same singleton case.
- Otherwise their projections x,y in U are distinct; add e, derive x,y as needed, and use the induction pair extension, adding d-3 more forms. This case is possible only for d>=3.

In each case add exactly d-2 distinct extra forms, first peel the lower-dimensional set, then peel every lifted form through its triple. For d=2 the two distinct projected forms case is absent, as required. This is a constructive schedule. No claim is made that every independent d-element set works. The rows have rank n-d because successful peeling after d seeds provides a triangular minor of that size. The case n=2^d-1 is a simplex parity-check construction, but the pair-extension property, not merely stopping distance, is the operative lemma.

## Lower bound above linear surplus, at every q<T

As before use a-delta isolated internal pairs and delta zero fixed columns. Set d=t+2 and r=q+c+1. Since q<T, r<= (2^d-1)c. Also r>=d. Choose n=max(d,ceil(r/c)), so d<=n<=2^d-1 and n<=r. Partition r ports into n nonempty groups of size at most c (arbitrary balanced or greedy allocation). Label the groups by V from the preceding lemma. Use n-d triple rows on one representative per group, and connect each group's columns by a path of size-two equality rows. There are exactly (n-d)+(r-n)=r-d=q+k+delta rows.

For any q selected ports, c+1 ports are omitted. At most c belong to one group, so at least two distinct groups contain omitted ports. Treat omitted columns as initially known (delete them from the induced matching problem); equality paths immediately peel all columns of those groups. The pair-extension lemma allows us to select at most d-2=t additional columns as seeds (one in each additional needed group; none if already known). They lie among selected columns; monotonicity means additional initially known groups cannot hurt. Then all remaining selected columns peel, through the equality paths and representative triples. Every force row acts at most once; matching it to its peeled target gives a URM, because in the force order each row has no neighbor among later peeled columns, hence the square matched submatrix is triangular with diagonal one. There are at least q-t matched ports. Combining the isolated internal pairs yields at least a-delta+q-t=a+q-s. This proves r-q=c+1 is attainable for every admissible q<T, including internal corank delta. The threshold is sharp rather than just a sufficient asymptotic bound.

## Consequence and remaining questions

For fixed permitted row and column slack, increasing the selected interface eventually allows only k+s+1 surplus ports, a linear (not exponential) capacity. This materially strengthens the earlier uniform obstruction in the large-q regime, even for arbitrarily coupled auxiliary rows and adaptive matching endpoint choices. The intermediate exact plateau is new as well. A reduction that needs r-q>k+s+1 for large q cannot use a universal absorber of this form; the explicit rejection certificate identifies a bad port set.

This still does not forbid an input-dependent nonuniversal absorber, interleaved shared interfaces, or a genuine parameterized hardness reduction. General balanced near-perfect URM / skew seed-size remains open. Smaller-q plateaus beyond j=3 need a stronger extension property than the pair lemma and are not claimed here. The binary kernel upper bound is closely related to generalized Hamming weights; the simplex stopping-redundancy literature is prior (e.g. Schwartz–Vardy, arXiv:cs/0503058, and Etzion, IEEE TIT 2006, https://etzion.net.technion.ac.il/files/2016/02/P66.pdf). The specific universal slack-capacity formulation and constructive sharp threshold were not located in a targeted search on 2026-12-05; independent priority and mathematical review remain pending. No new original solution count.

[Diagnostic](../sims/absorber_phase_agent29.py), Python 3, fixed seed 291205. Local PASS: 47,209 pair-extension cases, 31,518 literal subset tests, 2,240 sampled large lifts, 240 explicit rank-rejection witnesses. These are checks only, not premises.
