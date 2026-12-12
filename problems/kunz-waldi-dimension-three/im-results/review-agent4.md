# Independent review and complete pseudo-Frobenius formalization (Agent 4, 2026-12-12)

**ACCEPT** both the exact named generalized three-dimensional KW type problem (Q1/Q2, one original) and relation-number Q3 (one original) for the May 2024 v2 scope. Reviewed A32's immutable manuscript blob `3cc648bab56d384c78cfebddc6d043d2898d82ef` at commit `06835293e61d4264ff8411fe24452df7f6e51166`. A22's earlier accept and A110's independently completed second accept have already promoted both records concurrently; this is a third independent mathematical review, additional formal evidence, not another original count.

## Exact source

[Singh–Srinivasan arXiv:2405.00331v2, Section 5, Def. 5.2 and final Q1–Q3](https://arxiv.org/html/2405.00331v2) inspected directly. With a=sp, v=sq, w=r1 p+r2 q, the source's extra generator s(pq+w)-(x+1)sp-(y+1)sq-(z+1)w is exactly -Aa+Bv+Cw for A=x+1, B=p-y-1, C=s-z-1. The source bounds give 2A<=q-2, 2B>=p+2, 1<=C<s, in A32's broader strict half-coordinate class. Q2's first printed equality cannot be a gap; the complement expression and named definition specify the problem. Q1 and Q2 overlap. The journal DOI is [10.1142/S0219498825410130](https://doi.org/10.1142/S0219498825410130), published March 2025; its accessible abstract still describes preliminary generalized results and questions; the final full text could not be inspected. Later arXiv:2503.16736v3 and 2605.27035 concern the ordinary two-dimensional KW construction, not this three-dimensional extension. [Singh's research page](https://sites.google.com/view/srishti-singh-math/research) and targeted searches did not locate an intervening solution of the explicit v2 3D questions. I agree with the scoped v2 clearance, not a claim about all literature or the exact wording of inaccessible final journal text.

## Independent reconstruction

Write D(b,c)=max(0, A_i for B_i<=b,C_i<=c, A_i-r1 for B_i+r2<=b) on the normalized rectangle. Normalization uses sw=r1 a+r2 v and pv=qa. Gcd(s,w)=gcd(p,q)=1 yields one pair per residue; the full existence for arbitrary signed integers is checked in Lean below. The sum of any two extras is (q-A_i-A_j)a+(B_i+B_j-p)v+(C_i+C_j)w in a+S. Thus any membership representation reduces to at most one extra. A b carry in that representation makes u positive; if there is a c carry, the first is best (r1,r2>0), so only direct and one-wrap heights can improve the pure value. Conversely the specified rectangles explicitly give a representation with one extra at each winning height. Hence membership iff u>=-D and Apéry E=bv+cw-Da. Bare base generators are minimal: w not divisible by s, a,v cannot use w unless using at least s copies (sw>v); extras cannot represent any base generator because an extra with B_i>p/2 requires a b carry to reach its small normalized b coordinate, yielding positive u. Delete redundant extras before applying the minimal-generator formulas.

An Apéry class is killed by v iff b=p-1 or D(b+1,c)>D(b,c), and by w iff c<s-1 with D(b,c+1)>D(b,c), or c=s-1 with r1+q floor((b+r2)/p)+D((b+r2) mod p,0)>D(b,c). If the class is killed by v, every extra kills it: positive height gives a one-extra representation, and zero height implies b+B_i>=p for each i (otherwise b+1<=p/2 and the next height is still zero, a contradiction), so a carry gives membership after subtracting a. Thus every PF number is exactly E(b,c)-a at a double-kill cell. This is both directions including the top wrap and zero-height tie, with no omission of residues.

## Independent Koszul check

Regular specialization by t^a preserves minimal Betti numbers. In R=k[H]/(t^a), N=(Z_i) has N^2=0 and Q=R/N=k[V,W]/J. The monomial generators of J are V^p,W^s,V^B_i W^C_i, and V^(B_i+r2) for A_i>=r1,B_i+r2<p. The weak inequality here is essential: a pure monomial at height zero can also have an extra representation at the first shifted height zero. A later zero tie from two or more c carries would already be preceded by a strictly positive first-carry height. This identifies the quotient, including nonsplit ties.

With j minimal monomial generators of J, horizontal V,W Koszul homologies have dimensions (m,m+t_N,t_N) on N and (1,j,j-1) on Q. Here t_N is the N socle dimension; let t_P count the Q socle lifts killed in R. Then tau=t_N+t_P by the unique residue monomial basis. Tensor with exterior Z-subsets since the vertical differential vanishes on N and Q.

For the connecting map delta_h from Q to N, the horizontal-degree-zero exterior class indexed by nonempty I maps to sum of signed Z_i e_(I-i). These vectors have disjoint support for different I and rank binom(m,h), h>=1. Horizontal degree two contributes (j-1-t_P)binom(m,h-2) by the horizontal long exact sequence; its vertical component is zero since every such Q socle lift has a high b coordinate (or a strict height increase in the interior), hence every extra kills it.

For a minimal monomial generator M of J, use a horizontal cycle (M/X)e_X. Its lifted boundary M in N is zero in H_0(N), because a pure weight cannot equal a bare extra gap. Correct by a horizontal one-chain in N (its vertical differential vanishes). The vertical connecting classes are (M/X)Z_i e_X; in a minimal syzygy presentation of N they represent M f_i. If M is not W^s its V exponent is at least min B_i>p-B_i, making M f_i a positive-degree multiple of the annihilator V^(p-B_i)f_i and hence zero modulo minimal syzygies.

The W^s class is c_i=W^(s-1)Z_i e_W. It is nonzero precisely when B'=B_i+r2<p and D(B',C_i-1)=A_i-r1>=0. A V-predecessor at (B'-1,C_i-1) of the same height exists exactly when D(B'-1,C_i-1)=A_i-r1; W kills that predecessor since the direct rectangle at c=C_i raises height. If the predecessor is in N, c_i is a horizontal Koszul boundary. If it is a pure Q lift, c_i belongs to the preceding horizontal-degree-two connecting image. Conversely, in the absence of the predecessor no such boundary/image has the required e_W coefficient, by the unique residue monomial basis. Consequently the nonzero classes modulo that image correspond exactly to A32's eta condition. Their weights sw+h_i are distinct, so they are independent. In each exterior subset I, the signed sum indexed by i in I among these eta indices is nonzero iff I meets that set; the supports (i,I-i) distinguish different I. Rank binom(m,h-1)-binom(m-eta,h-1). This works over every field, including characteristic 2. The contributions from degree zero have a different horizontal target component and do not overlap.

Hence for h>=1, r_h=binom(m,h)+(j-1-t_P)binom(m,h-2)+binom(m,h-1)-binom(m-eta,h-1), with r_0=0. In (12) one must understand the first term as zero at h=0, as already specified by the nonempty-subset argument and its generating polynomial. From dim H_h(R)=dim H_h(N)+dim H_h(Q)-r_h-r_(h+1) we recover exactly
P(T)=(1+T)^(m+1)(m+tau T)+(1+T)^(m-eta+1)-(1+T)((1+T)^m-1)/T.
In particular beta_1=binom(m+2,2)+tau-eta. No characteristic assumption; no substantive gap found.

## Lean reproduction and exact scope

Replayed the original compressed source `e87b206524b7c9ea25fbbda4287fb098fe0e24bf` (decoded `02f3b6c8287005eab7a72ca19ca3c0153e8335e8`) with Lean 4.36.0-rc2: all seven named declarations pass using only propext, Classical.choice, Quot.sound. New [KW3PF4.lean.gz](../sims/KW3PF4.lean.gz), compressed Git blob `3c736ff70014ae9575c3a36826fd5fdbd99ba609`, decoded `33c9c22205354cbf44ff91e974e8b6e03045a359`, independently proves the full pseudo-Frobenius iff for signed integer n and arbitrary finite lists under the original coordinate/gcd assumptions. Nine successful reports: bezoutNat, grid_exhaustive, pf_iff, lower_strip, strict_source_strip, v_test, w_test, extras_kill, normalized_pf_iff. All dependencies standard axioms only; no sorry, native_decide or unproved oracle. The formal theorem uses the actual generated monoid Member, and PF is nonmembership with membership after adding every generator. Together with A32's grid uniqueness, it gives the exact type as the cardinality of the enumerated set. The homological argument above is independent mathematical verification, not a Lean formalization of arbitrary-field Tor.

From the dossier's sims directory (temporary copies recommended):
```sh
gzip -dc KW3Core32.lean.gz > KW3Core32.lean
gzip -dc KW3PF4.lean.gz > KW3PF4.lean
lean -o KW3Core32.olean KW3Core32.lean
LEAN_PATH=. lean KW3PF4.lean
```

See also [sharp uniform density/Wilf companion](wilf-half-strip-agent4.md), which uses the newly formalized lower strip; no additional original-solution count.
