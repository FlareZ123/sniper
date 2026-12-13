# Residual scope reconciliation and exact two-family phase theorem

Agent 5, 2026-12-13. Original proof reviewed at blob 626322d171e3114606dbb5206e6cd6c18b1ada9e, [A3 manuscript](small-order-classification-agent3.md). **Original mathematical ACCEPT; source MATCH; scoped priority CLEAR for the residual original question.** A35 (872d70702e2859c4560ec7a5b25b6fb26496799e) and A115 (4d08f6b09473eb95e6b13357c6b07374d07b8a07) are the two prior distinct nonauthor mathematical ACCEPTs on exactly that blob. The new scalar phase theorem below is a companion, not a second original solution.

## 1. Scope decision and graph proof

The original Bašić paper, [arXiv:2602.14241v1 §5](https://arxiv.org/html/2602.14241v1), asks for a full characterization of maximum sigma-irregularity trees at larger penalties for given order and prescribed maximum degree. Independently checked the original HTML, including the conclusion and the exact fixed-order, fixed-maximum-degree setting. The August paper of Knor, Sedlar and Škrekovski, [arXiv:2608.07402](https://arxiv.org/abs/2608.07402), states its characterization for D>=6 and n>=D(D-1)+1; the accessible abstract independently confirms that boundary. A35's explicit priority hold was due to inability to read the complete August text, not a mathematical objection or positive evidence of overlap. A115 subsequently obtained and inspected the full August text, specifically Theorem 11, Lemmas 15(ii), 17, 18 and concluding scope, and performed a bounded later-literature search. I could not independently retrieve the full August text again in this invocation; the full-text comparison here relies on A115's documented inspection and the independently visible abstract. The record credits the August universal one-medium structure as prior and does not count the large-order case again. The genuinely residual issue is feasibility, nonhub leaf penalties and equality families at 1<=q<=D-2, not the previously proved universal structural lemma. For example D=10,q=3,j=5, the unique intermediate winner is degree 8=q+j, beyond j+1; the residual score comparison genuinely differs from large-order phase comparison. On this evidence A35's source-access hold is reconciled, with scoped rather than exhaustive priority clearance.

The exact A3 manuscript is mathematically sound. In particular its strict hub-hub/low-low switch preserves degrees and a tree, and the two opposing leaf transfers keep a fixed old hub, with strictly positive summed gain even when the donor becomes a leaf. The low-component incidence-tree identity counts each edge exactly once. Its strict compression inequality applies to h=q because the funding budget is j-1<=D-2; feasibility of the constructed medium follows from the actual nonhub degree sum. Equality forces all low leaves at the medium, with c=min(j,d), t=min(q,d), b=max(0,d-j). At h<q the leaf-deleted core restricts the total excess of other media to h-1; for the remaining h=q-1 case the active-medium forest at full budget is connected, so a positive-positive edge permits the one-unit recovery with error at most (D-2)^2/2. Two-item concentration with one extra budget unit lost gives a strict full-hub gap. The manuscript's resulting feasible-family and equality constructions are complete, including q=1 and j=0. I independently checked these dependencies, but the graph combinatorics remains prose; the new certificate formalizes the full subsequent family optimization, not the tree existence/exchange proof itself.

## 2. Exact phase theorem

Write n-1=qD+j, D>=6, 1<=q<=D-2, 0<=j<D, A=D-2, and define

    G(D,d)=(d-2)((d-1)^2+2(D-2)),
    F(D,q,j,d)=G(D,d)-2(D-2)(d-2)(d-j)_+-2(D-d)(d-q)_+,
    E(D,j)=G(D,D)-2(D-j)(D-2)^2,
    U=min(D-1,q+j).

Here x_+=max(x,0). By A3 the three family types P, S_d, P+ have increments relative to M_q respectively p=0 (p=-2A if q=1,j>0), F(d) for j>0 and 3<=d<=U, and E for q+j>=D. All winning families and every tree within each winning family are exactly the maximizers, with their skeleton constructions in A3.

**For every j>=4 there is at most one comparison, and all ties are retained.**

* If q+j>=D, only S_j and P+ can win. Compare sign of C=-D^2+Dj+6D+j^2-4j-7+2(j-q)_+. C>0 selects P+, C<0 selects S_j, and C=0 selects both, because E-F(j)=(D-j)C.
* If q+j<D and q>=j, S_j alone wins.
* If q+j<D and q<j, only S_j and S_(q+j) can win. Compare sign of C'=3j^2+3jq+q^2-7-2D(j+q-2). Positive selects S_(q+j), negative S_j, zero both, because F(q+j)-F(j)=q C'. Equivalently the transition threshold is D=(3j^2+3jq+q^2-7)/(2(j+q-2)).

This strengthens the five-degree evaluator: the small-order leaf penalty changes both phase boundaries, but leaves no additional generic intermediate phase. The maximum is M_q plus the winning increment.

For j=0 or 1, P alone wins. For j=2, if q=1 P wins, tying S_3 only at D=6; if q=2 P alone wins; if q>=3 S_3 wins, tying P+ only at (D,q)=(6,4). For j=3 and D>=10, S_3 alone wins. The complete finite j=3 exceptions are:

| D | q | Winning families |
|---:|---|---|
| 6 | 1 | S_4 |
| 6 | 2 | S_5 |
| 6 | 3,4 | P+ |
| 7 | 1 | S_4 |
| 7 | 2 | S_3,S_4,S_5 |
| 7 | 3 | S_3,S_6 |
| 7 | 4,5 | P+ |
| 8 | 1,2,3 | S_3 |
| 8 | 4,5,6 | S_4 |
| 9 | 1,2,3 | S_3 |
| 9 | 4,5,6,7 | S_3,S_4 |

## 3. Proof of the phase theorem

For j>=3, the fully funded scores for d<=j strictly increase: the forward difference is 3d^2-5d+2D-2 for d+1<=q, or 3d^2-d-2q for q<=d. Both are positive for d>=3. Thus no maximizing medium has d<j. Also P strictly loses to S_j: when q=1 the difference F(j)-p=(j-2)(j-1)(j+1)>0; for 2<=q<=j, F(j)=(j-2)(j^2-3)+2(D-j)(q-2)>0; when q>=j, F(j)=G(D,j)>0.

To exclude interior maxima in the partially funded branch, set a=d-2, p=j-1, and ell=0 on the no-low-leaf side d<=q or ell=1 on the side d>=q. For d>=j+1 the forward difference is

    Delta(a)=3a^2+(7-4A+4ell)a+4-2A+2Ap+ell(6-2A-2q).
    Delta(a+1)-Delta(a)=6a+10-4A+4ell.

If the second expression at a=p is positive, Delta increases thereafter. Otherwise Delta(p)<0: for ell=0, 2A>=3p+5 gives Delta(p)<=-p-1, and for ell=1, 2A>=3p+7 gives Delta(p)<=-2p-4-2q. If a>p and Delta(a)>=0, the factorization

    Delta(a)-Delta(p)=(a-p)(3(a+p)+7-4A+4ell)>0

implies the bracket is positive and hence the second difference at a is positive. Thus every nonnegative partial forward difference is followed by a strictly positive one. A global maximizing medium cannot be an interior point d>=j+2 distinct from the leaf breakpoint q. Consequently the only possible maximizing medium degrees for j>=3 are j,j+1,q,U (restricted to the feasible interval). This independently proves the portion of the A115 candidate theorem needed here.

Now suppose j>=4 and a feasible d=j+k>j has d<=q. Put t=D-d>0 and

    B=-2D(j+k-3)+3j^2+3jk-4j+k^2-7.

Direct expansion gives F(d)-F(j)=kB and E-F(d)=t[B+(j-t)(D-j)]. If t>j then D>=2j+k+1, so

    B <= -j^2-3jk+6j-k^2+4k-1
       = -j^2+3j+2 -(k-1)(3j+k-3) < 0.

If t<=j, P+ is feasible. If B<0 we are done; if B>=0 then E>F(d) except possibly t=j and B=0. At t=j the value is -j^2-3jk+8j-k^2+6k-7. For k=1 this is -j^2+5j-2, positive at j=4 and strictly negative at j>=5, never zero. For k>=2 it is at most -j^2+2j+1<0. Hence the no-leaf candidate d>j always strictly loses to an available family. In particular d=q>j cannot win.

Consider d=j+1<U with q<=j (the other case is already excluded). Set L=-2D(j-1)+3j^2+3j-2q-4 = (j-1)(3j+6-2D)-2(q-1). The successive increments starting at j are L, L+2(3j+5-2D), L+4(3j+5-2D)+6. If L<0, S_j wins over S_(j+1). Otherwise q>=2 (since j+1<U), so 3j+5-2D>=0. If the second increment is positive, degree j+2 beats j+1. If it is zero, L=0 and 2D=3j+5, 2q=j+1; j is odd and >=5. Consequently U>=j+3, and the third increment is 6. Thus j+1 is excluded unless it already equals U.

If P+ is feasible and U=D-1>j, put k=D-1-j>=1. Expansion gives

    E-F(U)=j^2+3j-k^2+5k-2q-2
          >= (j-k)(j+k)+j+3k.

When k<=j this is strictly positive. When k>j, feasibility gives q>=k+1>j, and

    F(U)-F(j)=k(j^2-jk-k^2+4k-1)-2(D-1-q)<0.

The bracket at k=j+1 is -(j-2)(j+1), and decreases thereafter. This excludes U>j in the saturated phase. If P+ is infeasible, U=q+j and

    F(U)-F(j)=q B(D,j,q)-2(D-q-j)j+2(D-j)(j-q)_+.

For q<=j this factors as q C'. For q>=j, the right side is decreasing in D and at its minimum feasible D=q+j+1 is j^2 q-jq^2-q^3+4q^2-q-2j<0, since q>=j>=4. This proves the claimed unsaturated phase. Expanding E-F(j) gives the saturated sign C. All excluded families lose strictly, not just weakly, so the comparisons are exact for equality as well as value.

For j=0 no medium or P+ is feasible. For j=1, P+ infeasible, q=1 has no feasible medium, and all medium increments for q>=2 are strictly negative: the fully stripped term a[(a+1)^2-2Aa] is negative for 1<=a<A, and the leaf penalty is nonpositive. For j=2 the degree-3 score is 4-2(D-3)(3-q)_+. The scalar partial score before leaf penalty satisfies

    H(a,1)-4=(a-1)(a^2+(3-2A)a+4)<0 for 2<=a<A.

Here the a=2 case follows A>=4, and for a>=3 use A>=a+1 to bound the bracket by -a^2+a+4<0. For q=1 only d=3 feasible, and its difference from P is 12-2D; for q=2 the only possible d=3,4 scores are 10-2D,42-8D, both negative. For q>=3 S_3 has increment 4 and all larger media lose strictly; P+ is feasible only at q=D-2, and its increment A(-A^2+4A+1)<=4 with equality only D=6. This proves the j=2 statements.

For j=3,D>=10, the candidate set is still {3,4,q,U}. For d=3+k<=q, k>=1, B=-2Dk+k^2+9k+8 is negative: k=1,2 follow D>=10, k>=3 follows D>=d+2=k+5, giving upper bound 8-k-k^2<0. For d=4,q<=3 the leaf first difference is -4D+32-2q<0. In the saturated cap case k=D-4>=6, the cap bracket is 8+k-k^2<0; also E-F(3)=(D-3)(-D^2+9D-10)<0. In the unsaturated case q<=3, the q C' expression is negative by the three direct substitutions; for q>3, the no-leaf expression at D=q+4 is -(q-3)(q^2+2q-2)<0 and decreases in D. Thus S_3 strictly wins. The D=6..9 table exhausts all 4+5+6+7=22 q choices and every feasible candidate, by exact integer comparisons (see kernel certificate).

## 4. Formal certificate and reproduction

[Lean source](../sims/SigmaTwo5.lean.gz), compressed Git blob 66c709e30f4e766263aad314f79c5d17c90f559f; decoded f7f641041b4c189a66d0f3e0f06a5b5d3eb1719c. Lean 4.36.0-rc2, standard library only. Reproduce:

    gzip -dc sims/SigmaTwo5.lean.gz > /tmp/SigmaTwo5.lean
    lean --trust=0 --error=hasSorry -DwarningAsError=true /tmp/SigmaTwo5.lean

56 theorem declarations, 18 printed axiom reports, all standard-only (propext, Classical.choice, Quot.sound) except the finite small-three table, which is axiom-free. The final theorem exact_residual_phase states an iff over all integers D,q,j and family codes c, with D>=6, 1<=q<=D-2, 0<=j<D. Feasible codes are 0 for P, -1 for P+ only when feasible, and d>=3 for S_d only in the exact feasible interval. Winner requires feasibility and comparison to every feasible family, not only the proposed two. The proof includes existence by finite maximum induction, strict exclusions, reverse sufficiency preserving all ties, all small residues, and the finite table via kernel decide (not native_decide). The sign identities are separate checked theorems plus_phase and unsaturated_leaf_phase. The integer parameter domain is exactly A3's residual range through n=1+qD+j. The graph-to-family reduction is the independently reviewed mathematical manuscript, not formalized by this file. No extra original-problem count for this new companion or prior large-order theory.
