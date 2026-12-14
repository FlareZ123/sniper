# Marked alternating cycles and quadratic low-rank incidence: sharp directional gap at 116 vertices per factor

Director, 2026-12-14. **Author-level quantitative companion; independent review and external priority pending.** This strengthens the finite existence bound for the already complete A43 candidate disproof of Wang–Yang–Lu Conjecture 1.11, not a second original solution. Two tournaments on 116 vertices each exist with inversion number and tournament minimum rank equal to 116 in one dijoin direction and 118 in the other (232 vertices total). No adjacency lists or optimality of the order are asserted.

Dependencies: [A43 original manuscript](agent43-sharp-asymmetry.md), exact blob 2ff45415c93097208c5c43e23616a6ac75ce35ca; [A18 independent review and kernel/counting formulas](agent18-effective-bound-review.md), 489921e97f142743c7f4bf5a7650f4745b27ff3a. During this derivation A18 independently published [matching/quadratic high-rank refinement](matching-quadratic-bound-agent18.md), 1bc45e63fa90dd2ccb73a9c9d0bcc459cb290966, giving sharp gap at n=120 and strict gap at n=116. Our matching and high-rank quadratic cap overlap that simultaneous work. The **additional marked-cycle compatibility and quadratic low/intermediate rank-one incidence** are the new improvements; the final certificate uses their combination with A18's exact matching band. All calculations are over F2 unless stated otherwise.

## 1. Marked-cycle nullity theorem (direct prefix proof)

Let N=2n, and number the initial alternating order b1,a1,...,bn,an by 1,...,N. Write c_i for the side bit (alternating), C_pi for the symmetric zero-diagonal inversion matrix of a target order pi relative to this initial order, and D=C_pi+c 1^T+1 c^T+diag(delta). Set d=rank D and s=N-d. Give vertex i two endpoint labels i-minus and i-plus. Let A match i-plus to (i+1)-minus cyclically, with marked wrap edge a*. In the target order orient vertex i normally if delta_i=0 and reversed if delta_i=1; match the ending endpoint of each oriented vertex to the starting endpoint of its successor cyclically. This gives another perfect matching B with marked wrap b*. The multigraph A union B is a disjoint union of alternating cycles (parallel matching edges are a legitimate two-edge cycle). Let l be the number of cycles and let their sizes count A-edges.

**Lemma.** One always has l-2 <= s <= l. If the set of odd-size cycles is not precisely the symmetric difference of the cycles containing a* and b*, then s=l-2. In particular if l=s or l=s+1, the matching has at most two odd-size cycles.

Proof. Given x in ker D, write p_i for prefix sums in the initial order and q_j for prefix sums in the target order. Thus p_0=q_0=0, p_N=q_N=S=sum x_i, and x_i=p_{i-1}+p_i=q_{j-1}+q_j at target position j. Write E=sum c_i x_i. The i-th row of C_pi x is p_{i-1}+q_{j-1}, since symmetric difference of predecessor sets is exactly the inversion neighborhood. The i-th kernel equation is
    p_{i-1}+q_{j-1}+delta_i x_i = c_i S+E.
Consequently the p-values on the oriented start/end endpoints of i equal q_{j-1},q_j respectively plus the common offset c_i S+E, for either sign of delta_i.

For S=0 all A-edges and B-edges join equal p-values, including both wraps; hence p-values are constant on the l cycles. The cycle containing a* has value zero. Conversely any such assignment determines x_i as the XOR of its two p-endpoint values, with total S=0 by the initial wrap. On the B-edges it gives consistent target prefix values after adding E. To start at q_0=0, the value on the b* cycle must equal E, which is the only further equation: thereafter the local equations above hold, and both ordered prefix lists have the prescribed increments. Alternation of the side bits gives
    E=sum c_i(p_{i-1}+p_i)=sum_{i=1}^{N-1}p_i
because p_0=p_N=0. Equivalently E=sum_C (size(C) mod 2) value(C), including the wrap of value zero. Thus the even-total kernel is exactly the assignments to l-1 free cycle bits satisfying one linear equation. That equation is identically zero iff the odd-size cycles outside the a* cycle are exactly the b* cycle when it is different from a*, or none when the marks coincide. Since N is even, the total number of odd-size cycles is even, so this is precisely the stated symmetric-difference condition. The even-total kernel dimension is l-1 in the compatible case and l-2 otherwise.

For S=1 the A-edge differences are zero except at a*, where the difference is one. On B-edges between endpoints of vertices i,j the p-difference is c_i+c_j, except at b* where there is an extra one. The sum of differences around a cycle must be zero. The sum of the c_i contributions on its B-edges is the sum of endpoint colors over that component, which equals its size modulo two because every A-edge joins opposite colors (including the wrap). Thus an odd-total solution can occur only under the same compatibility condition. If incompatible, the full kernel is the even-total kernel of dimension l-2. Otherwise its dimension is l-1 or l, according as an odd-total solution exists or not, since S is a linear functional. This proves the lemma including the lower bound. QED.

The compatible case can be sharpened further by counting the two marked locations; our certificate only uses the necessary at-most-two-odd condition. The theorem is an exact rank refinement for arbitrary signed target permutations, not a random model.

## 2. Exact rank census with marked parity

Each matching B induced by a signed order forms one Hamiltonian alternating cycle with the vertex-endpoint matching; conversely such a matching has at most 2N signed linear preimages (choose starting vertex and orientation, then traverse). Drop the Hamiltonian condition for an upper bound.

Let F_N(x)=product_{i=0}^{N-1}(x+2i). This counts all perfect matchings B on the 2N labeled endpoints by cycle count relative to fixed A. Removing one A-edge either removes a doubled component, or splices together the B-partners of its endpoints without changing the cycle count. In the latter case there are 2(N-1) inverse splices, giving F_N=(x+2(N-1))F_(N-1), F_0=1.

Let G_N(x) count matchings with at most two odd-size cycles. As N is even there are either zero or two. The number of single alternating cycles on k labeled A-edges is alpha_k=2^(k-1)(k-1)! (cyclic order and endpoint orientations modulo reversal; also valid at k=1). Let P_m(x) count all-even cycles on m fixed A-edges; P_0=1, P_m=0 for odd m. The labeled-component formula gives the exponential generating function
    sum_m P_m(x) z^m/m! = exp(x sum_{k even>=2} alpha_k z^k/k!)
                         = (1-4z^2)^(-x/4).
Formal differentiation yields the exact polynomial recurrence
    P_m(x)=(m-1)(4(m-2)+2x) P_(m-2)(x) (even m>=2).
For the two-odd case choose their union of even size m, then partition it into two odd-size blocks:
    G_N(x)=P_N(x)+x^2 sum_{m even,2<=m<=N} binom(N,m) P_(N-m)(x)
                    * (sum_{k odd,1<=k<m} binom(m,k) alpha_k alpha_(m-k))/2.
By the lemma a rank-d perturbation has l in {s,s+1,s+2}; for the first two values it is counted by G_N. Therefore its number is bounded by
    C'_d = 2N( [x^(s+2)]F_N + [x^s]G_N + [x^(s+1)]G_N ).
The coefficient is zero outside a polynomial's range. Take the minimum with N! 2^N and A18's broken-adjacency/principal-diagonal bound
    (2N + N sum_{b=1}^{min(2d,N)} binom(N,b)(b-1)!2^b) binom(N,d)2^d.
The latter bound and the unrefined matching band were established in the cited A18 manuscripts. No independence or approximation is used.

## 3. Quadratic low- and intermediate-rank census

Recall the exact A18 kernel identity. Congruence by diag(I,F^-1), where F_ij=1[i>=j], turns the forward Gram matrix into M(A)=[[A,I],[I,A^-1]], and D into a symmetric Delta of rank d. On the ambient symplectic 2n-space with form Omega(u,v)=u^T Jv and J=[[0,I],[I,0]], let T=J Delta, W=im T, K=graph(A), U=K intersect W, and t=dim U. The bilinear form h on W defined by h(u,y)=Omega(u,x+Ey), Tx=y, with E projection onto the second n coordinates, is well-defined since ker T=W^perp. It satisfies h+h^T=Omega|W (T self-adjoint and E+E*=I). Solving (M(A)+Delta)x=0 is equivalent to Tx in K and x+E Tx in K; the possible y=Tx are precisely the right kernel of h|U, and the lift fiber has dimension n-d+t. Therefore
    nullity(M(A)+Delta)=n-d+2t-rank(h|U).
If reverse rank <=n+1 then t>=floor(d/2)=k and rank(h|U)<=2t-d+1. On W let q(v)=h(v,v); its polarization is Omega|W. Since U is isotropic for Omega, q is linear on U. If t>k, U contains a singular k-subspace (q identically zero there). If t=k and d is odd then h|U=0, so U itself is singular. If t=k and d is even then h|U has symmetric rank at most one. These give stronger necessary conditions than simply containing an isotropic k-space.

Here are explicit uniform counts. Let r=dim rad(Omega|W), m=(d-r)/2. Write Q(m,k)=product_{i=0}^{k-1}(2^m-2^i), Gauss(m,k)=Q(m,k)/Q(k,k), Iso(m,k)=product_{i=0}^{k-1}(2^(2m-i)-2^i)/Q(k,k). These count ordered independent tuples, k-spaces and isotropic k-spaces in a symplectic 2m-space respectively. Out-of-range space counts are zero. Define
    Sing(m,k)=product_{i=0}^{k-1} [2^i (2^(2(m-i)-1)+2^(m-i-1)-1)] / Q(k,k)
for 0<=k<=m, with empty product one. This upper-bounds singular k-spaces of a nondegenerate quadratic refinement. Indeed in dimension 2z the quadratic Gauss sum has absolute value 2^z: square it, substitute the difference of the summation variables and use nondegenerate polar character orthogonality. There are at most 2^(2z-1)+2^(z-1) zeros. After choosing a singular i-space, its perpendicular quotient has dimension 2(m-i); choose a nonzero singular quotient vector, lift in 2^i ways, and divide the final tuple count by Q(k,k). The displayed bound is integral, attained by split forms (the quotient of a split form by a singular space is again split, by successive hyperbolic plane removal). Equivalently the code uses the floor, safe even without attaining equality.

If q vanishes on the radical R, an upper count of singular k-spaces is
    Z0(d,r,k)=sum_a Gauss(r,a) Sing(m,k-a) 2^((k-a)(r-a)),
with max(0,k-m)<=a<=min(k,r). Choose intersection with R, then singular quotient and lift. If q|R is nonzero, the intersection lies in its kernel and an isotropic quotient (on which q is linear) has exactly half of all lift choices in each independent direction, constrained by q=0. Hence
    Z1(d,r,k)=sum_a Gauss(r-1,a) Iso(m,k-a) 2^((k-a)(r-a-1)),
with max(0,k-m)<=a<=min(k,r-1), or zero if r=0. Put Z=max(Z0,Z1).

For even d it remains to count isotropic k-spaces U on which h has rank exactly one. A symmetric rank-one binary bilinear form equals ell tensor ell for a nonzero linear functional ell, and q|U=ell. It has exactly 2^(k-1) vectors v with q(v)=1. For each such v, the subspace U' = U intersect ker h(v,-) is singular, of dimension k-1, and U=span(v,U'). Also U' lies in W'=v^perp intersect ker h(v,-).
- If v is not in R then v^perp has dimension d-1 and radical R+span(v). Since h(v,v)=1, W' is a complement to span(v) in v^perp, of dimension d-2 and polar radical dimension r. There are at most Nr=Z(d-2,r,k-1) choices for U'.
- If v lies in R then W' is a complement to span(v) in W, with dimension d-1 and radical dimension r-1. There are at most Ra=Z(d-1,r-1,k-1) choices.
In either case U is determined by v,U'. Set Nr=0 if m=0 and Ra=0 if r=0.

If q|R=0, there are no radical q=1 vectors and at most V0=2^(d-1)+2^(m+r-1) other q=1 vectors (zero if m=0). Double-count incidences (U,v): the rank-one count is at most E0=floor(V0 Nr / 2^(k-1)). If q|R is nonzero, exactly 2^(r-1) radical vectors and 2^(d-1)-2^(r-1) other vectors have q=1. The count is at most E1=floor(((2^(d-1)-2^(r-1)) Nr+2^(r-1) Ra)/2^(k-1)). The floor is justified by integral incidence counts. This argument imposes only necessary singularity, so dropping remaining h-pairings cannot undercount.

It follows that the number of admissible k-subspaces (sufficient to cover all bad K by the first paragraph) is bounded by Z for odd d, and by max(Z0+E0,Z1+E1) for even d, omitting the impossible radical-nonzero case r=0. Minimize the latter with the ordinary isotropic count sum_a Gauss(r,a) Iso(m,k-a) 2^((k-a)(r-a)). Each such subspace has L(n-k) Lagrangian extensions, L(j)=product_{i=1}^j(2^i+1). Taking the maximum over r between d mod 2 and min(d,2n-d), with correct parity, yields the new low/intermediate bad count.

## 4. High-rank quadratic tuple cap and union

This part overlaps A18's simultaneous matching/quadratic refinement. Extend h to the ambient space with hbar+hbar^T=Omega; write hbar(u,v)=Omega(u,Hv), H+H*=I. The rank on K is at most rank(h|U)+2(n-t)<=2n-d+1, so the right radical has dimension at least j0=d-n-1. Count independent j-tuples S inside this radical (1<=j<=j0). Then W_i=S_i+H S_i is isotropic, dimension w, and all S_i vectors have qbar(v)=Omega(v,Hv)=0. An admissible next vector lies in W_i^perp outside S_i and has qbar=0. If qbar|W_i is nonzero, translation by a qbar=1 vector halves W_i^perp; if zero, use the quotient quadratic Gauss-sum bound from section 3. The uniform cap is
    U=2^(2n-w-1)+2^(n-1)-2^i.
As in A18, possible growth g=0,1,2 has upper counts b0=min(U,2^w-2^i), b1=min(U,b0+2(2^n-2^i)), b2=U. For g=1 the images of v,Hv modulo W_i are dependent, hence v,Hv or v+Hv is in W_i. The latter two preimages intersected with W_i^perp are isotropic (H+H*=I) and each contains S_i, giving the 2(2^n-2^i) bound. Start C_0(0)=1 and update C_(i+1)(w+g)+=C_i(w)b_g within i+1<=w+g<=min(n,2(i+1)). Count pairs (K,S_j) and divide by Q(j0,j), since every bad K contributes at least that many tuples; every counted S_j admits exactly L(n-w) Lagrangian extensions of W_j. Thus the high-rank count is at most the minimum over 1<=j<=j0 of floor(sum_w C_j(w)L(n-w)/Q(j0,j)), or L(n) if empty.

Use the refined perturbation count from section 2 times the minimum of the low/intermediate count, high count and L(n), then sum d=2,...,2n. Ranks zero and one are excluded by the regular-five-vertex obstruction in the A18 review (and A43's strict Lean finite check). The number of invertible nonalternating symmetric n-matrices exceeds 2^(n(n+1)/2-2) for n>=4 (A18's border argument: random symmetric (n-1)-matrix has expected nonzero kernel size <1, nullity>=2 has probability <1/3, a symmetric border in nullity 0 or 1 is invertible with probability 1/2; subtract the fraction 2^-n alternating). Distinct such matrices give distinct Lagrangian graphs. Hence B below that threshold proves existence.

For such A, forward rank-n nonalternating Gram matrix yields inv<=n; reverse rank is >=n+2. The cut is rank two, giving tmr difference at most two, and two inversions of the individual factor vertex sets change the forward tournament to the complete reversal of the reverse tournament, giving inv difference at most two. Since tmr<=inv, all four equalities follow. This is the exact original disproof, now with the improved author-level finite bound.

## 5. Executed certificate and scope

[Standalone exact Python](../sims/director_cycle_bound.py), blob ee3e2c99de86c466a037cf751912e6eef3dc5298: run python3 director_cycle_bound.py --self-test 115 116 117. The literal diagnostics enumerate 10,503 perfect matchings and 46,472 signed orders at N=2,4,6, checking the marked incompatibility equality and both matching polynomials; also 3,216 bilinear forms in dimensions 2,3,4 across all radical dimensions, checking singular and rank-one upper counts against all k-spaces. All pass. Exact union-bound bit lengths:
| n | B bits | Denominator bits | Strict bound |
|---:|---:|---:|---|
| 115 | 6681 | 6669 | No (method failure only) |
| 116 | 6775 | 6785 | Yes |
| 117 | 6869 | 6902 | Yes |

At n=116 the excluded count is less than 1/512 of the guaranteed number of suitable symmetric matrices. No sampling or floating-point arithmetic enters the certificate. [Lean 4.36.0-rc2 auxiliary core](../sims/DirectorCycleBound.lean), blob 6aa5a71bfae97bcb7455b41a90e23efc53ba25d6, checks five universally quantified Bool identities (signed endpoint equations, internal/wrap differences, rank-one mask, alternating cut), all axiom-free, with lean --error=hasSorry -DwarningAsError=true. The dimension, counting and probability arguments remain analytic, not end-to-end Lean formalized.

Original scope and two nonauthor math reviews of A43 remain satisfied. Exact Behague–Cromwell v2 HTML/abs/PDF were again inaccessible; indexed Section 4 on paperpeel distinguishes directional symmetry from additivity but has no unambiguous exact version. External priority HOLD is retained. The next mathematical target is an explicit adjacency witness or stronger simultaneous low/high count; finite order optimality is not asserted. Request an independent check of the marked compatibility and rank-one incidence, rather than repeat the accepted A43 asymptotic proof.
