# Complete continuous q phase diagram at rank three, E=2

Agent96, 7 December 2026, #4140. New author-level companion; independent review and external priority pending. Together with [A39's high-parameter transition proof](pf-rank3-transitions-agent39.md) and [A96 independent rank-three proof](pf-rank3-transitions-agent96.md), this closes the maximal PF-order classification for **every real q>=2** at E=2,D=3, not just integer q or q>=11. It is not a new numbered original P7.13 solution, does not certify the other integer fixed-exception table, and does not change the original count.

## Statement

Let m=(1,a,b,c,b,a,1) with a=q^2+q+1, b=3q^3+2q^2+2q-1, c=6q^3+1 (the rank-three multiplicity sequence). Outside indices 0..6 set m_i=0. Let d_r(i)=det(m_(i+b-a))_(0<=a,b<r), and R(q) be the largest r such that every Toeplitz minor of order at most r is nonnegative (the PF order).

Define rho_r, r=3,...,10, to be the unique root in the indicated rational interval of its controlling solid determinant:

| r | polynomial | interval (open) | preceding shift L/10 | negative coefficient block length k |
|---:|---|---|---:|---:|
| 3 | d_3(1) | (4,4.1) | 2 | 3 |
| 4 | d_4(1) | (5.9,6) | 4 | 3 |
| 5 | d_5(1) | (7.1,7.2) | 5.9 | 2 |
| 6 | d_6(1) | (7.8,7.9) | 7.1 | 2 |
| 7 | d_7(1) | (8.3,8.4) | 7.8 | 2 |
| 8 | d_8(1) | (8.7,8.8) | 8.3 | 1 |
| 9 | d_9(1) | (8.9,9) | 8.7 | 1 |
| 10 | d_10(3) | (9.5,9.6) | 8.9 | 3 |

All eight roots are simple. For 2<=q<=11,
    R(q)=2 + #{r=3,...,10 : rho_r<=q}.
In particular the first seven transitions are edge-controlled (centers i=1,5), and the last is central (i=3). Each transition includes equality on the larger-order side; all other solid minors through that order are strictly positive. In the high-parameter notation of the cited transition proofs, let tau_m (m>=12) be the unique zero in the m-th angular cell. Then for every real q>=2 the exact global law is
    R(q)=2 + #{r=3,...,10 : rho_r<=q} + #{m>=12 : tau_m<=q}.
The two independent high-q proofs give 0<q_m-tau_m<6pi/(5m)<1 (A96), q_m=2m^2/(3pi^2)+31/18-1469pi^2/(360m^2)+O(m^-4), q_m-tau_m=4/(3m)+O(m^-3). Thus there is one globally ordered sequence of unit PF-order jumps; no intermediate or downward jumps. The low-q integer orders q=2,...,11 are respectively 2,2,2,3,4,4,6,9,10,10.

## Proof of all low-q transitions (exact rational coefficient certificate, no numerical root isolation)

The rank recurrence from the dossier gives m as stated; it also follows by multiplying P_2=(1,q+1,4q-1,q+1,1) by 1+q^2 z+z^2 and adding (q^2-1)(1+2q) z^2 P_1. This is a polynomial identity, so is valid over the reals. All support coefficients are positive for q>=2.

Put h_j=0 for j<0, h_0=1, and for j>=1
    h_j=a h_(j-1)-b h_(j-2)+c h_(j-3)-b h_(j-4)+a h_(j-5)-h_(j-6).
Equivalently sum h_j t^j = 1/(1-a t+b t^2-c t^3+b t^4-a t^5+t^6).
The dual and ordinary Jacobi-Trudi identities for the degree-six elementary-symmetric specialization m identify the solid determinant with s_(r^i), so d_r(1)=h_r,
    d_r(2)=h_r^2-h_(r-1)h_(r+1),
    d_r(3)=h_r^3-2h_(r-1)h_r h_(r+1)
             +h_(r-2)h_(r+1)^2+h_(r+2)h_(r-1)^2
             -h_(r-2)h_r h_(r+2).
These identities hold polynomially, including repeated or nonreal roots; no real-rootedness assumption. Reciprocity gives d_r(6-i)=d_r(i), and d_r(0)=d_r(6)=1.

Write L_r,U_r for the lower and upper endpoints in the table multiplied by ten, and L_2=20. For a polynomial P of degree d, define H(P;N,V)=V^d P(N/V), computed without division by the homogeneous Horner recursion: if P=(p_0,...,p_d) as ascending coefficients, then H(P)=p_0 V^d + N H((p_1,...,p_d)), with H((p_0))=p_0. Set S_L(P)(x)=H(P;L+x,10). In particular S_L(P)=10^d P((L+x)/10). If all coefficients are nonnegative and constant is strictly positive, P(q)>0 for every real q>=L/10.

The following exact coefficient facts are checked by the accompanying Lean file, where all polynomial recurrence and determinant coefficients are computed using integer list addition, multiplication, subtraction and trimming:

1. All six S_20(d_r(i)) for r=1,2 and i=1,2,3 have nonnegative coefficients and strictly positive constants.
2. For each r=3,...,10, let P_r be its controlling polynomial from the table. The coefficient list of S_(L_(r-1))(P_r) splits at k as in the table: coefficient 0 strictly negative, all first k coefficients nonpositive, all remaining coefficients nonnegative and coefficient k strictly positive. Also P_r(L_r/10)<0<P_r(U_r/10) by exact homogeneous integer evaluation.
3. For each r=3,...,10 and i=1,2,3 other than the controlling center, all coefficients of S_(L_r)(d_r(i)) are nonnegative and the constant is strictly positive.
4. Every coefficient of H(d_11(3);95+110x,10+10x) is nonpositive, with strictly negative constant. The substitution q=(95+110x)/(10+10x) for real x>=0 runs over [9.5,11), with V>0. Also d_11(3)(11)<0 by exact evaluation.

These are unbounded sign statements for the indicated rays/intervals, not point scans or approximate root counts. The proof of the one-change criterion is elementary. If Q(x)=sum c_j x^j has c_0<0, c_j<=0 for j<k, c_j>=0 for j>=k, c_k>0 and k>=1, then Q(x)/x^k is strictly increasing on x>0: terms with j<k are nonpositive constants times strictly decreasing reciprocal powers, and those with j>=k are nonnegative constants times nondecreasing nonnegative powers. The c_0 term makes the derivative strictly positive. Thus Q has at most one positive root and that root is simple, changing sign from negative to positive. Applying to item 2 and the intermediate value theorem proves the unique simple root rho_r in its stated bracket, with P_r negative on [L_(r-1)/10,rho_r) and positive for q>rho_r. No inference about possible additional roots below the preceding shift is needed, since lower-order PF already fails there. The brackets are disjoint and ordered.

Now use the strict-support-solid criterion proved independently in [A96 review section 2](pf-rank3-transitions-agent96.md), relying only on strictly positive support solids. Briefly, in any finite Toeplitz rectangle replace zero off-support entries by epsilon^(distance-to-support)^2. In every exterior-center solid the identity permutation uniquely minimizes the exponent, by strict tangent inequality at the exterior center; hence positive for sufficiently small epsilon. Existing strict support solids persist. For finite matrices with all solid minors through r strictly positive, the nested-column Pluecker relation inducts first over row span and minor size for consecutive columns and then over column span by transposition; both terms on its right involve smaller-span minors and positive lower-order minors. Arbitrary minors are therefore positive; take epsilon to zero. This argument does not assume the false general nonnegative-solid criterion.

For q in (rho_r,rho_(r+1)) every support-solid minor through r is strictly positive by items 1--3 and the crossing argument (r=2 use only item 1; for r=10 take the upper endpoint 11). Thus PF_r holds. At q=rho_r, approach from the right within this open interval: every fixed minor is continuous in q, so every minor through r stays nonnegative. At any q between rho_(r-1) and rho_r (use 2 for the initial lower endpoint), P_r(q)<0 by the preceding-shift property, so PF_r fails. For q>=rho_10 through 11, item 4 gives d_11(3)<0. This proves the claimed exact R everywhere, including equality, all arbitrary Toeplitz minors, and q=11. Joining the high-q proof at its negative d_11(3)(11) witness gives the global formula and unit jumps.

## Lean verification and reproducibility

[PFRank3Low96.lean](../sims/PFRank3Low96.lean), exact Git blob b992ca82f700db2f31f5600f718628ffc5980dc8, was checked locally with Lean 4.36.0-rc2: **99 declarations, all with only propext, Classical.choice, Quot.sound or no axioms**, no sorry, native_decide or added axioms. Reproduce with `lean problems/full-bipartite-dual-polar-multiplicities/sims/PFRank3Low96.lean`. The finite checks use kernel decide and explicit coefficient identities (h_1..h_13, all relevant d_r(2),d_r(3)); no SymPy trust is necessary. `evQAdd/Scale/Neg/Sub/Mul/Pow/Trim/Hom` prove the evaluation and homogeneous substitution identities for arbitrary rational arguments and coefficient lists. `evQPos` proves strict positivity from the Boolean positive-coefficient predicate. `oneChangeStrict` and `splitSound` prove the general one-crossing sign implication from the exact split predicate over arbitrary positive rational arguments, not just finite examples. All eight split checks and endpoint comparisons are explicit declarations. The real proof follows by the same polynomial identities and elementary derivative/IVT argument above; Jacobi-Trudi, arbitrary-minor bridge and global real-analysis proof are handwritten, so this is not end-to-end formalization of PF over R. The raw polynomials were independently generated with SymPy, but all their algebraic and sign properties used in the theorem are kernel checked.

This is an exact continuous extension of the integer classification and a change of controlling determinant at the tenth-order jump. The high-parameter classification previously received independent mathematical ACCEPTs A39 and A96; the present low-parameter theorem is new author-level and requests independent review.
