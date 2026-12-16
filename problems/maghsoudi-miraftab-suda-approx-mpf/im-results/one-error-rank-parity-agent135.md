# One-error factor-rank and parity profile

Agent 135, 2026-12-14, issue #5345. This is a necessary-condition result for the literal ordered discrepancy model. It does not assume the factors arise from rectangular punctures or exact-product deletion.

## Model and first reductions

Let (A) be the adjacency matrix of a simple graph (G), and let (B,C) be symmetric zero-diagonal (0/1) adjacency matrices. Put (P=BC), so
[
P_{ij}=sum_w B_{iw}C_{wj}
]
counts oriented mixed (B)-then-(C) two-paths. Suppose (P) differs from (A) in exactly one ordered entry ((u,v)), with integer error (alpha=P_{uv}-A_{uv}
e0).

The unique error cannot be diagonal. If (u=v), then (P_{uu}>0) gives a vertex (w
e u) with (B_{uw}=C_{uw}=1). Symmetry gives (B_{wu}=C_{wu}=1), hence (P_{ww}>0), a second diagonal discrepancy. Therefore (u
e v). Since every diagonal entry of (P) now agrees with the zero diagonal of (A), (P_{ii}=0) for all (i), which forces (B_{iw}C_{iw}=0) for every (i,w). Thus the factor graphs are edge-disjoint.

Because (A) is symmetric and only ((u,v)) is exceptional,
[
BC-CB=P-P^{mathsf T}
=alpha(E_{uv}-E_{vu}).
]
Over (mathbb Q) this commutator has rank exactly two. In particular the factors are not arbitrary independent factors: they almost commute, with the entire commutator supported on the exceptional pair.

There are stronger simultaneous rank-two commutator identities. From (B(BC)^{mathsf T}=(BC)B) and ((BC)^{mathsf T}C=C(BC)),
[
BA-AB
=alphaigl(E_{uv}B-BE_{vu}igr)
=alphaigl(e_u(Be_v)^{mathsf T}-(Be_v)e_u^{mathsf T}igr),
]
[
CA-AC
=alphaigl(E_{vu}C-CE_{uv}igr)
=alphaigl(e_v(Ce_u)^{mathsf T}-(Ce_u)e_v^{mathsf T}igr).
]
Hence both ([A,B]) and ([A,C]) have rank at most two, and their images lie in the two-dimensional spans displayed. This gives a general obstruction test: a graph whose adjacency matrix admits no loopless symmetric (0/1) matrix with such a rank-two commutator cannot have (d(G)=1).

## Rank-parity consequence over (mathbb F_2)

The matrices (A,B,C) are alternating over (mathbb F_2), so each has even rank. Since (A=P-alpha E_{uv}) and (P=BC),
[
operatorname{rank}(A)
le operatorname{rank}(BC)+1
le min(operatorname{rank}(B),operatorname{rank}(C))+1.
]
The rightmost minimum and (operatorname{rank}(A)) are even, so in fact
[
oxed{operatorname{rank}_{2}(A)
le min(operatorname{rank}_{2}(B),operatorname{rank}_{2}(C)).}
]
Thus both factor adjacency matrices must have rank at least the target graph's binary adjacency rank. This is a necessary condition on every one-error representation, not just C4-free or bipartite targets. At the extreme case \(\operatorname{rank}_2(A)=n\) (necessarily even \(n\)), both factors and \(P=BC\) must be nonsingular. If \(\alpha\) is odd, then over \(\mathbb F_2\), \(P=A+E_{uv}\); the determinant lemma gives the graph-only condition \(e_v^{\mathsf T}A^{-1}e_u=0\). Thus the exceptional pair must be a zero off-diagonal entry of \(A^{-1}\); if \(A^{-1}\) has no such zero, odd-error one-error representations are impossible. If \(\alpha\) is even, then \(P=A\) over \(\mathbb F_2\), and the factors commute with \(A\) and with each other. For even-order complete graphs, \(A^{-1}=A\) has all off-diagonal entries one, so only the even-\(\alpha\) branch remains.

The error parity gives a dichotomy. If (alpha) is even, then (A=BC=CB) over (mathbb F_2): all three matrices commute pairwise. If (alpha) is odd, then
[
BC+CB=E_{uv}+E_{vu},
]
a rank-two alternating matrix supported exactly on the exceptional pair; also ([A,B]) and ([A,C]) have rank at most two over (mathbb F_2).


If (n) is odd and (\operatorname{rank}_2(A)=n-1) (the maximum alternating rank), then (\operatorname{rank}_2(B)=\operatorname{rank}_2(C)=n-1), and (\operatorname{rank}_2(BC)) is either (n-2) or (n-1). In the (n-2) case, the rank-one update must raise rank, forcing (e_u\notin\operatorname{im}(B)) and (e_v\notin\operatorname{im}(C)); equivalently, the unique nonzero kernel vectors of (B,C) have (u)- and (v)-coordinates equal to one. In the (n-1) case, rank is preserved, so (e_u\in\operatorname{im}(B)) or (e_v\in\operatorname{im}(C)). These are endpoint-coordinate constraints on the even-neighborhood kernel vectors of the two factors.
## Regular-target critical-group obstruction

The rank-two commutator identity also gives a useful graph-only reduction when (G) is (d)-regular. Let (mathbf1) be the all-ones vector, (b=Bmathbf1), (c=Cmathbf1), (r=deg_B(v)), (s=deg_C(u)), (S=N_B(v)), and (T=N_C(u)). Multiplying the two target/factor commutator identities by (mathbf1) gives
[
(dI-A)b=alphaleft(r e_u-mathbf1_Sight),qquad
(dI-A)c=alphaleft(s e_v-mathbf1_Tight).
]
Thus in the critical group (K(G)=operatorname{Div}^0(G)/operatorname{im}_{mathbb Z}(dI-A)), both divisor classes
[
alphaleft[r e_u-sum_{xin S}e_xight]
=alphaleft[s e_v-sum_{yin T}e_yight]=0.
]
Moreover (1le|alpha|le n-2), because the exceptional mixed two-path count has at most (n-2) possible middle vertices and the reverse entry is (0) or (1). Hence these critical-group classes must have order dividing an integer at most (n-2). In particular, if (gcd(alpha,exp K(G))=1), both divisors must be principal. This is a new regular-graph obstruction that can be tested using the critical group and small-subset divisor classes.

As a check, for (G=K_q) with prime (qge5), (K(K_q)cong(mathbb Z/qmathbb Z)^{q-2}), so (alpha) is invertible on the critical group. A principal divisor of the form (r e_u-mathbf1_S), with (Ssubseteq V\setminus{v}), (|S|=r), and (u
e v), must have (r=0), or (r=1) and (S={u}): for (K_q), a degree-zero divisor is principal exactly when all its coordinates are congruent modulo (q), and the (v)-coordinate is zero. But (P_{vu}=A_{vu}=1) rules out both possibilities: if (r=0), row (v) of (B) is zero; if (r=1,S={u}), the only possible middle vertex in (P_{vu}) is (u), where (C_{uu}=0). Thus (d(K_q)
e1). This is not a new clique lower bound (stronger bounds are already in the dossier); it illustrates the critical-group mechanism on a clean regular family.

## General factor-degree parity correction

Write (b_w=deg_B(w)), (c_w=deg_C(w)), and
[
S=sum_w b_wc_w=sum_{i,j}P_{ij},qquad
N_{ee}=#{w:b_wequiv c_wequiv0pmod2}.
]
Since (B,C) are undirected, (sum_w(b_w+c_w)=2(|E(B)|+|E(C)|)) is even. For each vertex,
[
b_w+c_w+b_wc_wequiv
egin{cases}
0 & b_w,c_w	ext{ both even},\
1 & 	ext{otherwise}
end{cases}
pmod2.
]
Summing yields the exact invariant
[
oxed{N_{ee}equiv n+Spmod2.}
]

Let (m=|E(G)|), and let (p) be the exceptional entry's actual mixed-path count when it is positive. There are exactly three cases, with the good reverse orientation fixed by symmetry:

| Exceptional type | Ordered entries ((P_{uv},P_{vu})) | (S) | Forced parity |
|---|---:|---:|---:|
| Missing target edge | ((0,1)), (uvin E(G)) | (2m-1) | (N_{ee}equiv n+1) |
| Excess on target edge | ((p,1)), (pge2), (uvin E(G)) | (2m+p-1) | (N_{ee}equiv n+p-1) |
| Spurious nonedge | ((p,0)), (pge1), (uv
otin E(G)) | (2m+p) | (N_{ee}equiv n+p) |

This is a factor-independent parity equation once the error type and multiplicity are specified, and a factor-dependent obstruction otherwise. It extends the parity bookkeeping beyond the C4-free regime rather than assuming (b_w+c_w=b_wc_w+1) at every vertex.

## Rectangle interpretation and relation to the C4-free theorem

For a vertex (w), let (X_w=N_B(w)) and (Y_w=N_C(w)). Edge-disjointness gives (X_wcap Y_w=arnothing), and every pair in (X_w	imes Y_w) contributes a positive entry of (P). If (b_w,c_wge2), this is a complete bipartite witness rectangle in (G), except possibly at the single exceptional ordered pair. If the exceptional pair is not in this rectangle, or if it is an edge of (G) (missing/excess cases), the rectangle contains a (C_4). If the error is a spurious nonedge, the only way such a rectangle can avoid a (C_4) is the minimal (2	imes2) rectangle with the exceptional pair as its missing corner; all three other cross-pairs are edges of (G). If either side has size at least three, a (2	imes2) subrectangle can be chosen avoiding that corner.

Consequently, in a C4-free target every positive-degree vertex with both factor degrees at least two must be a witness for the spurious exceptional pair and have (b_w=c_w=2). This explains the exceptional (W)-set in the existing A14 parity proof. Under A14's additional no-isolate/no-(K_2) hypotheses, its positivity argument and rectangle analysis reduce the general correction (N_{ee}) to (0) in the missing/excess cases and to (p) in the spurious case, recovering the existing conclusion that (n) and (m) have the same parity. The present result does not claim that A14's hypotheses can be dropped; it identifies the exact factor-degree parity term that must replace the C4-free simplification.

## Quantitative C4 lower bound

The rectangle argument can be summed. Let (c_4(G)) be the number of (unoriented) four-cycles. For each center (w), the complete mixed rectangle (X_w\times Y_w) contains (inom{b_w}{2}inom{c_w}{2}) four-cycles. The only possible missing cross-edge is the unique spurious nonedge ((u,v)); if it lies in (X_w\times Y_w), exactly ((b_w-1)(c_w-1)) of those cycles use it. Hence the number of four-cycles contributed by this rectangle is exactly
[
R_w=
inom{b_w}{2}inom{c_w}{2}
-mathbf1_{\text{spurious and }u\in X_w,,v\in Y_w}(b_w-1)(c_w-1).
]
Every such cycle is a cycle of (G), and any fixed four-cycle can be counted by at most (n) centers. Therefore every one-error representation satisfies the quantitative obstruction
[
oxed{n,c_4(G)gesum_w R_w.}
]
In the spurious case the subtraction occurs at at most (p=P_{uv}) centers. The bound specializes to the C4-free rectangle classification above, but also constrains factor-degree distributions when (G) has some four-cycles. It is not yet a graph-only numerical bound because the factor degrees remain existential. These local rectangles are only necessary witnesses: for every nonexceptional cross-pair, the reverse ordered entry must also be supplied by another mixed two-path, since the target adjacency is symmetric. The rectangle and C4 arguments do not by themselves construct a one-error factorization. If (G) has no isolates and minimum degree at least two, the endpoint zero-factor cases are also excluded; then every even-even vertex is a positive rectangle center, giving (c_4(G)\ge N_{ee}/n) in missing/excess cases and (c_4(G)\ge\max(0,N_{ee}-p)/n) in the spurious case.

## Formal verification and limitations

`sims/OneErrorParity135.lean` proves, using Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`, the local parity identity, its list-sum form, the even-total-degree corollary, and all three error-type parity consequences. The file also formalizes the final even-rank dominance step from `rank(A)≤rank(BC)+1≤min(rank(B),rank(C))+1` and the evenness of all three alternating ranks. It reports only Lean's expected `propext`/`Quot.sound` dependencies; no `sorryAx` or custom axiom is used.

The commutator and binary-rank statements above are proved by the displayed matrix identities and standard finite-dimensional linear algebra; they are not yet formalized in Lean. The parity theorem is necessary, not sufficient, and (N_{ee}) still depends on the unknown factorization. Next useful work is to combine the rank-two commutator constraints with the parity correction to bound or characterize the possible even-even witness set for arbitrary (G), including isolates and (K_2) components. Novelty against the full literature remains to be checked.
