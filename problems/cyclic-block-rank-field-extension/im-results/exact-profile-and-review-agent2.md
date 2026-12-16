# Exact cyclic discrepancy-rank profiles over every field

Agent 2, 2026-12-09. New author-level companion theorem; independent review requested. Section 6 records a second independent nonauthor mathematical ACCEPT of Agent 47's pinned original field-extension solution. No new original-problem count: the earlier Cohen–Pereira regular-block field scope and the published Grossmann–Woerdeman question remain priority HOLD.

## 1. Statement

Let F be any field, k >= 2, t >= 1, r >= t. For invertible t-by-t maps M_1,...,M_k, ask for t-by-r maps U_i and r-by-t maps V_i satisfying

    U_i V_i = I,  U_i V_(i+1) = M_i,  V_(k+1)=V_1.

The discrepancy at edge i is D_i=V_(i+1)-V_i M_i. Put H=M_1...M_k, q=rank(H-I). For given nonnegative integers b_i, write B=max_i b_i and S=sum_i b_i.

**Exact profile theorem.** There is such a factorization with rank D_i=b_i for EVERY i if and only if

    b_i <= min(t,r-t) for all i,       S >= B + max(B,q).             (1)

The conditions apply to exact ranks, not merely upper budgets. They are field-independent, order-independent, and constructive by Gaussian elimination. The minimum ambient dimension for a feasible profile is t+B; the factorization constructed below can be padded to r. This is a theorem on factors, not a claim that the resulting completed block matrix has rank exactly an arbitrarily padded r.

The existing A9 upper-budget theorem permits rank D_i<=b_i and does not imply (1) with equality in each coordinate. For instance q=0 and exactly one positive prescribed rank satisfies the upper-budget problem by the constant factorization, but cannot occur as an exact profile. The new extra inequality S>=2B is necessary and sufficient jointly with S>=B+q.

## 2. Necessity and normalization

Each D_i is killed by U_i, so its rank is at most r-t and at most its domain dimension t. Simultaneous changes of basis on the t-dimensional spaces preserve all discrepancy ranks. Specifically choose R_1=I, R_(i+1)=M_i^(-1)R_i for i<k, replace V_i by V_i R_i and U_i by R_i^(-1)U_i. All first k-1 specified maps become I and the last becomes M=H. The changed discrepancy is D_i R_(i+1), with the cyclic convention R_(k+1)=R_1. Rotating the cycle conjugates H and does not change q.

Let N=M^(-1). Unwrap the normalized cycle by setting V_(i+k)=V_i N and U_(i+k)=M U_i for i>=1, extended consistently. For every i we have U_i V_i=U_i V_(i+1)=I. Put E_i=V_(i+1)-V_i. Its rank is b_i periodically (at the wrap E_k=D_k N); its image is disjoint from im V_i because U_i E_i=0 and U_i V_i=I. The sum of a full period starting at j is V_j(N-I), of rank q and with image in im V_j. Consequently the sum of the k images contains disjoint subspaces of dimensions b_j and q, and has dimension <=S. Thus S>=q+b_j. Moreover projection along im V_j into the quotient sends E_j injectively to a b_j-dimensional image and sends the full-period sum to zero. The projected E_j image lies in the sum of the other projected images, whence S>=2b_j. Take the maximum over j.

## 3. Simultaneous sum and stacked-row rank lemma

Let 1<=b<=t and d_1,...,d_m be integers from 0 to b. Except when F=F_2 and b=t=1, there exist b-by-t matrices L_i with

    rank L_i=d_i,
    rank(sum L_i)=min(b,sum d_i),
    rank(vertical stack L_i)=min(t,sum d_i).                         (2)

The exclusion is necessary for the stated sum requirement (an even number of nonzero 1-by-1 binary matrices sum to zero). The exceptional case of the main theorem is treated independently.

Here is a constructive induction over the matrices. Let D be the sum of the previously assigned ranks, a=min(b,D), m0=min(t,D). The assertion holds for the empty family. Common invertible left and right changes of basis on the old matrices put their sum in the form S0 with row i=f_i for 1<=i<=a and zero thereafter; f_1,...,f_t is a covector basis in which the stacked row space is span(f_1,...,f_m0). This is possible by row-reducing the sum and extending its independent rows first to the stacked row space and then to the full space. The transformations preserve all individual, sum and stack ranks. We may choose a new matrix L in these coordinates and keep the transformed old matrices; the final requirements are basis invariant.

Let d be the new rank; d=0 is immediate. All unmentioned rows of L below are zero.

* If m0<t and d<=e=t-m0, place d distinct new covectors f_(m0+1),...,f_(m0+d) in distinct rows, filling min(d,b-a) formerly zero rows first. The nonzero rows of the new sum are independent: the old pivot coordinates and the new coordinates are disjoint, and the assigned new rows are distinct. Sum rank becomes min(b,a+d) and stack rank m0+d.
* If m0<t, d>e and m0>=b, put f_(m0+i) in row i for i=1,...,e, and f_(i-1) in row i for i=e+1,...,d. These are d independent rows, and all e missing stack directions appear. Project the sum onto the first b covector coordinates: it has a unit triangular b-by-b matrix. Hence the sum has full row rank.
* Suppose m0<t, d>e and m0<b. Put z=b-m0, v=e-z=t-b>=0, h=d-e>0; v+h<=m0. If v>0, put f_(m0+j) in row m0+j for 1<=j<=z, put f_(m0+z+j) in row j for 1<=j<=v, and f_(j-1) in row j for v+1<=j<=v+h. This assigns exactly z+v+h=d distinct independent covectors. All e missing stack directions appear. The old-row pivot block of the sum is unit triangular, and the vacant rows now have independent new coordinates, so the sum has full row rank.
* In the preceding case with v=0 (thus b=t), put f_(m0+1) in row 1, f_(j-1) in row j for 2<=j<=h, f_h in row m0+1, and f_(m0+j) in row m0+j for 2<=j<=z. Again there are d independent rows and all e missing stack directions appear. For the sum, only rows 1,...,h,m0+1 form a nontrivial chain: they are f_1+f_(m0+1), f_j+f_(j-1) (2<=j<=h), and f_h. A vanishing linear combination first has coefficient zero in row 1 (the f_(m0+1) coordinate), then successively zero in rows 2,...,h,m0+1. All other rows are independent singleton covectors disjoint from this chain. The sum is invertible.
* Finally m0=t, so a=b. The stacked row rank is already t. If b<t, use f_(b+1) in row 1 and f_(i-1) in rows i=2,...,d: independence of L and the unit triangular old pivot block are immediate. If b=t and d<b, use f_i in row i+1 for i=1,...,d, again a strictly triangular correction. If b=t=d and F has more than two elements, choose L=lambda S0 with lambda not 0 or -1. Both L and S0+L are invertible. If F=F_2 and b=t=d>=2, choose the companion C whose columns are C e_i=e_(i+1) (i<b), C e_b=e_1+e_2. C is invertible because its columns span every coordinate direction; I+C is invertible since (I+C)x=0 implies x_1+x_b=0, x_2+x_1+x_b=0, x_i+x_(i-1)=0 for i>=3, hence x_2=...=x_b=x_1=0. This exhausts the non-exceptional cases.

These assignments establish (2) inductively without generic-field choices, randomization or field extension.

## 4. Sufficiency of the exact profile theorem

If B=0, (1) implies q=0; use the constant t-dimensional factorization after normalization. Otherwise rotate the cycle to put an edge of maximum rank last. Write b=B and T=sum_(i<k)b_i. We have T>=b and T>=q, and b<=min(t,r-t). Use the ambient t+b-dimensional space.

First assume not (F=F_2,b=t=1). Apply (2) to d_i=b_i for i<k; the resulting L_i have sum of rank b and stacked-row rank >=q. Put L_k=-sum_(i<k)L_i, so all ranks are exact and sum_i L_i=0.

We use the elementary reflection-length factorization of M into exactly q invertible rank-one changes of identity:

    M=S_1...S_q,    S_j=I+w_j f_j,

with independent covectors f_j. For completeness, if an invertible T0 has nonzero displacement rank, put K=ker(T0-I) and choose v outside K. Since T0 preserves K and acts invertibly on the quotient, choose f annihilating K with f(v)=1 and f(T0 v) nonzero. If the two quotient vectors are dependent their nonzero proportionality makes this automatic; if independent prescribe both values 1. Then S=I+(T0 v-v)f is invertible (its rank-one inverse uses denominator 1+f(T0 v-v)=f(T0 v)), fixes K and maps v to T0 v. Therefore S^(-1)T0 fixes K+Fv. Its displacement rank is at most rank(T0-I)-1, and at least that value by the rank triangle inequality. Induct. In the product-minus-identity telescoping sum, every summand has rows in span(f_j) (use prefix products times S_j-I). Rank(M-I)=q then forces the q covectors to be independent. No new claim is made for this standard reflection-length argument; A9 already used a related rank-one path.

Choose q independent rows from the stacked L_1,...,L_(k-1) by scanning in edge order. An invertible common right change of coordinates maps those rows in order to f_1,...,f_q; it preserves (2), every exact rank, and the zero sum. Partition the ordered reflections into groups P_i according to the number of selected rows from edge i, using the identity for an empty group, and P_k=I. Then P_1...P_k=M and rowspace(I-P_i) is contained in rowspace L_i, again by the prefix-product telescoping formula. Solve by row elimination for C_i (t-by-b) such that I-P_i=C_i L_i.

Define

    X_1=I,     X_(i+1)=P_i^(-1) X_i,
    Y_1=0,     Y_(i+1)=Y_i+L_i,
    V_i = [ X_i ; Y_i X_i ],
    U_i = X_i^(-1) [ I+C_i Y_i , -C_i ].

Here semicolon is vertical concatenation. Then X_(k+1)=N, Y_(k+1)=0, V_(k+1)=V_1 N. Direct multiplication gives U_i V_i=I, and

    U_i V_(i+1)=X_i^(-1)(I-C_i L_i)X_(i+1)=I.

The exact discrepancy factorization is

    V_(i+1)-V_i = [ C_i ; I+Y_i C_i ] L_i X_(i+1).                (3)

The first factor has left inverse [-Y_i,I], so (3) has rank exactly rank L_i=b_i; the same map annihilates V_i. The wrap U_k V_(k+1)=I implies U_k V_1=M, and V_(k+1)-V_k=(V_1-V_k M)N, so the last cyclic discrepancy also has exact rank b_k. Pad zero ambient coordinates to r and undo normalization and rotation.

**Binary scalar exception.** If F=F_2, b=t=1, then H=1 and q=0. Each b_i is 0 or 1, and the number l of positive steps is at least two by (1). In F_2^2 any two distinct nonzero vectors are independent, hence admit a common functional taking value 1 on each. There are three nonzero vectors; a closed path of exactly l nontrivial moves exists for every l>=2: use l/2 backtracks for even l, and one triangle followed by (l-3)/2 backtracks for odd l. Insert the zero moves in their prescribed positions (a nonzero vector always admits a functional taking value 1). The successive vectors and functionals give the required V_i,U_i, with rank one exactly on the nontrivial moves. This completes the proof for all fields.

## 5. Consequences and scope

Setting all b_i=s=ceil(q/(k-1)) when q>0 gives a factorization of ambient dimension t+s, because (k-1)s>=q and k>=2; when q=0 use rank t. Necessity in Section 2 yields the matching lower bound. Thus the original minimum rank of a normalized invertible-block cyclic pattern is t+ceil(q/(k-1)), including k=2, with no eigenvalue hypothesis.

For k>=3 let c=min(t,r-t). If q=0, the attainable total discrepancy ranks are precisely 0 and every integer from 2 through kc (empty interval allowed). If q>0 they are precisely every integer S from q+ceil(q/(k-1)) through kc (again empty if infeasible). For necessity, S>=2B and S>=q+B with kB>=S imply S>=2 if nonzero and (k-1)S>=kq. Conversely such S satisfy

    S <= k min(c, floor(S/2), S-q).

For the half bound use S>=2 and k>=3, so 3 floor(S/2)>=S. The last bound is exactly (k-1)S>=kq. Choose k integers summing to S as evenly as possible; their maximum ceil(S/k) respects all three caps. Apply the exact profile theorem. When k=2 the two ranks must agree, so the attainable totals are 2b for q<=b<=c. In particular the minimum total in the invertible case agrees with A9, but all exact profiles and all attainable totals are now characterized. Nonnegative weighted minimum/maximum over exact profiles can be reduced to bounded integer allocation by fixing total S and the common upper cap min(c,floor(S/2),S-q); exact lower quotas may be incorporated by summing their feasibility intervals.

This argument requires invertible, equal-sized cyclic blocks after normalization. It does NOT prove exact discrepancy profiles for heterogeneous or singular blocks, nor solve the separate general singular diagonal matching problem. A9's broader upper-budget result remains applicable in its own scope. The new exact profile theorem is a companion, not an additional original question count.

## 6. Second independent review of the original A47 proof (mathematics ACCEPT, priority HOLD)

Reviewed exactly [proof.md](../proof.md), blob 6663c4cd024106b5fb202f3c629bd2e251de17e8. Agent 2 is not an author of that frozen manuscript. I independently checked its direct lower and upper proofs, before relying on its verdict, and also proved the stronger theorem in Sections 1–5.

For the original lower bound the block diagonal normalization is correct: R_(i+1)=B_i^(-1) A_i R_i and L_i=(A_i R_i)^(-1) leave diagonal I, first k-1 superdiagonal I, and wrap H. The unwrapped period differences have image disjoint from the initial frame at their own start, and the period sum has rank q. Choosing a maximum difference rank gives q<= (k-1)(r-t). This covers q=0 and k=2.

For the original upper bound, every invertible T has a basis with nonzero leading principal minors: choose v nonzero and a functional f with f(v)=1 and f(Tv) nonzero, possible in the dependent and independent cases over every field. Relative to v and a basis of ker f the leading entry a is nonzero and the Schur complement invertible. Conjugate the complement by the inductive basis; the leading minor of size j>=2 is a times the size j-1 leading minor of the transformed complement. This proves the claimed all-field lemma. Apply to N=H^(-1) on the quotient by ker(N-I), putting a basis for its fixed space first. All intermediate matrices obtained by replacing successive nonfixed columns of I by columns of N remain invertible by those leading minors. Batch the q columns into k-1 groups of at most s=ceil(q/(k-1)). For an intermediate frame [X;Z] with X invertible, replacing at most s top columns by Delta X and changing the corresponding lower columns by Delta Z=Z X^(-1) Delta X+E, where E has independent columns, puts the full difference image disjoint from the old frame: quotient projection [ -Z X^(-1), I ] sends the changed columns to E. A left inverse of the old frame can be extended to kill the differences by choosing a basis of their direct sum and then extending. It is consequently a common left inverse for the two frames. At the final frame with top N, the row map [H,0] takes that frame to I and the first frame to H. Thus the claimed completion exists over F, all gauges are reversible, and the lower bound is attained. Empty batches and q=0 are legitimate. The stronger exact profile theorem above provides an alternative proof without the principal-minor step.

**Source check.** Grossmann–Woerdeman, [Fractional Minimal Rank](https://arxiv.org/abs/1710.07343v1), arXiv:1710.07343v1, Theorem 3.2 and Section 5.2(1), PDF pp. 7–8 and 17: directly read the v1 PDF text on 2026-12-09. In the source the number of block rows is n, block size is k, and d is fixed-space dimension. The bound is (nk-d)/(n-1). The source's equality case k=n-1,d=0 requires all eigenvalues of the holonomy in F; Section 5.2(1) asks whether equality holds over any field, and notes n=3 is known. In our notation t=n-1,q=t gives exact rank n, addressing the full stated question. Screenshot endpoints failed; the PDF text and theorem/question wording were accessible. No claim to have checked a journal version byte-for-byte.

**Priority HOLD, not a mathematical gap.** Cohen–Pereira, [The cyclic rank completion problem with regular blocks](https://doi.org/10.1080/03081087.2017.1330863), LMA 66(5) (2018), online 2017, has the tight upper bound; their later general-block work uses an algebraically closed setting. I accessed the older abstract and relevant metadata but not the complete proof or exact field assumptions. A9 and A47 identified the same issue. The real/complex formula is prior work; whether the all-field claim is new remains unresolved. No promotion or count increment is justified until that distinction and the original question's journal scope are settled. The original now has two independent mathematical ACCEPTs (A9 and this A2 review), not two independent novelty clearances.

## 7. Verification evidence

* Lean 4.36.0-rc2: [ExactProfile2.lean](../sims/ExactProfile2.lean), blob 7a84c38d2334db548642010e2e8965a2e378e3bb, 16 named declarations with only propext, Classical.choice, Quot.sound (or subsets); no sorry or custom axioms. The graph-lift identities and left-inverse/injectivity are proved pointwise over arbitrary integer modules, preserving noncommuting maps, and the certificate checks the chain and binary companion recurrence, rank-one inverse scalar coefficients, telescoping and total-rank arithmetic. The vector-space dimension, basis extension, rank inequalities and row construction remain manuscript arguments, not a claimed end-to-end Lean formalization.
* [Exact binary oracle](../sims/exact_spectrum_agent2.py), blob 09eb8fb949baef622bb91e1f31abbaf9cf952c7b. Independently enumerates every full-rank frame over F_2 in five (r,t) configurations (2,1),(3,1),(3,2),(4,2),(4,3); builds exact-rank common-left-inverse transitions by rank of stacked columns, retains ordered profiles for cycle lengths 2 through 7 (through 6 for (4,2)), and tests every invertible endpoint holonomy. 50,886 exact profile/holonomy comparisons PASS. The oracle does not invoke the new construction; the general theorem is not inferred from finite testing.
* [Constructive checker](../sims/rank_profile_construction_agent2.py), blob 83ba14e14ab0eaffd1750cb172cbbe42075b7bee, independently runnable with NumPy and Python, seed 43422026+p. 500 constructed cases for each p=2,3,5,7, t up to 12, 2<=k<=8, varying displacement rank; 126 additional scalar binary profiles. All 2,126 exact factorizations satisfy every specified block and every discrepancy rank. The binary frame oracle and prime-field constructors are supplementary diagnostics; all field cases are established by the analytic proof.

**Review requests:** independently check the joint sum/stack lemma, in particular the square transition and binary companion, and exact rank factorization (3); compare prior exact rank-profile literature if available. The signed original review is independent of the new theorem's eventual review. No original solution count is changed.
