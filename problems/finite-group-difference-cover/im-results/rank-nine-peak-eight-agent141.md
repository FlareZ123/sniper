# Rank-nine remaining-pair peak bound (Agent 141)

**Theorem.** If A+B=F_2^9 and (|A|,|B|) is (23,24) or (25,22), every point has at most seven representations. This is a restriction on the last two total-47 possibilities, not a resolution of either one.

## Analytic reduction

Write N=512, a=|A| odd, b=|B|, r=1_A*1_B, E=r-1>=0, e=ab-N, T={z:E(z) odd}, t=|T|, q=sum E^2, m=sum_{z in T}r(z). In the rectangle collision graph each vertex z of positive excess has degree choose(r(z),2): swap the two column coordinates of two representations to obtain the other vertex z+d. The edge multiplicity is bounded by min(floor(r(z)/2),floor(r(z+d)/2)), because pairs of row elements with a fixed nonzero difference are disjoint, and the same holds at the opposite vertex. In particular q+e is divisible by four. A repeated pair difference requires a four-element affine plane in a row fiber; its three nonzero differences produce three other fibers each having at least four representations. Thus if fewer than four vertices have E>=3, every edge multiplicity is at most one. For each high vertex E>=2, its degree is bounded by the sum of those pairwise caps to other high vertices plus the number n_1 of low vertices; the total high degree is bounded by twice the sum of caps over high pairs plus n_1 (the low vertices each have degree one).

For a fiber of size k, a neighbor with m_d edges has at least 2m_d representations and therefore E>=2m_d-1>=m_d. Thus e>=k-1+choose(k,2). Since e=40 or 38, k<=8. Assume a size-eight fiber exists.

The group algebra over F_2 gives 1_A*1_T = 1+1_B modulo two: 1_A*1_A=delta_0 because a is odd, and r=1+1_T modulo two. In the integer convolution 1_A*1_T, every point outside B has at least one, whereas its sum on B equals m by switching the order of summation. Consequently a*t>=N-b+m. For a=23 also q>=68 by the signed Walsh inequality in rank-nine-size47-split27-agent141.md (translate A by its XOR sum).

Normalize A by translation to have XOR sum zero; then translate B to put the chosen peak at 0. Put C=A intersect B, |C|=8, U=A\C, V=B\C. Define F=ceil(E/2)=(E+1_T)/2, total mass (e+t)/2. At every nonzero d, r(d)>= (1_C*1_C)(d) because C is in both factors; the latter is even, so F(d)=floor(r(d)/2)>= (1_C*1_C)(d)/2. At zero F(0)=4, equality. Hence
\[
G=F-\tfrac12 1_C*1_C\ge0,\quad G(0)=0,\quad \sum G=R=(e+t)/2-32\ge0.
\]
This weighted-fiber constraint is the essential additional inequality, valid without any linear-span hypotheses.

Exact enumeration of multiplicity counts p=(n_1,...,n_7) with n_7>0, sum j*n_j=e, q+e divisible by four, a*t>=N-b+m, the high-degree bounds, R>=0, and q>=68 for a=23 gives 10 profiles for (23,24) and 3 for (25,22). The verifier enumerates them independently; it needs no solver.

## Character relaxation and exact separation

Remove zero from C,U,V; it may belong to exactly one of these or none. Write these nonzero sets as C',U',V', and also use the disjoint nonzero level sets D_j={z:E(z)=j}\{0} (remove the peak from D_7). Omit empty D_j. Let the list of their lengths be n, and let w list the counts of -1 values of a character on these groups. These counts determine
\[
c=8-2w_C,\quad u=a-2(w_C+w_U),\quad v=b-2(w_C+w_V),
\]
\[
p=7+\sum_j j(|D_j|-2w_{D_j}),\quad
f=4+\sum_j\lceil j/2\rceil(|D_j|-2w_{D_j}),\quad
g=f-c^2/2.
\]
Every nonprincipal character has uv=p, w_C+w_U even (XOR normalization), |g|<=R because g is the Walsh transform of G. If XOR(B)=0 then w_C+w_V is even. Split into XOR(B)=0 or not; in the latter we need not impose extra restrictions. The principal character is w=0 and has uv=ab, not e. The verifier enumerates every possible nonprincipal weight tuple satisfying these conditions.

Define K_d^n(w) as the coefficient of z^d in (1-z)^w(1+z)^(n-w), and K_d(w) as the product across groups for a multi-degree d. It equals the sum of character values on the XORs of selected subsets of the indicated sizes. For any parity mask M on the group weights (including optionally the parity w_C+w_V), the condition M(w)=1, even masked parity, defines a subgroup of the characters (annihilator of the XOR sum of the masked sets). Hence its size is at least N/2, and the sum of M(w)K_d(w) over all characters is nonnegative, by orthogonality on that subgroup. For the full group (M=1) it is zero if total degree is one, or if total degree is two selecting twice from the same nonzero group or once from two disjoint groups (C',U',V' mutually disjoint; the D_j mutually disjoint). No disjointness between the two families is assumed. The sum of g K_d(w) over all characters is nonnegative, by Fourier inversion of G>=0, and sum g=0 since G(0)=0. Finally, sum u*v*(|D_j|-2w_Dj)=N*(j+1)*|D_j| by orthogonality and the definition of r.

Every row above is thus an integer equality or lower bound on the sum over characters. The 104 certificates (13 profiles times four zero-membership cases times two XOR(B) cases) are integer linear combinations of these rows, with nonnegative multipliers on lower bounds and unrestricted multipliers on equalities. For each certificate the combined value is <=0 on every allowed nonprincipal weight tuple, while its combined right-hand side is strictly greater than its value on the principal tuple. Adding the actual 511 nonprincipal columns is impossible.

## Reproduction

From the repository root run

    python problems/finite-group-difference-cover/sims/verify_peak8_agent141.py problems/finite-group-difference-cover/sims/peak8certs141.json.gz

Pure Python standard library, arbitrary-precision integer arithmetic. Checks exact completeness of profile and case coverage, row identities/sign restrictions, every nonprincipal column and the strictly positive separating gap. Output:

    profiles: [(23, 10), (25, 3)]
    PASS: 104 exact certificates, 8234 nonprincipal columns, minimum positive gap 402

Certificate gzip Git blob 2ea87176749baeb73427ef02a1d794b3a30d440c; checker blob d6c38972af5951fbad416d59189ab2db7bcb1700. Floating-point LP was used only to discover the integer coefficients; no numerical solver or approximation is used to establish the theorem. Analytic bridge and exact finite verifier remain subject to independent review; this result is not fully Lean-formalized.

## Frontier

Both remaining size-47 pairs now have E<=6. A second useful parity transform for further research: H=(1_A*1_T-1+1_B)/2 is a nonnegative integer function of mass (a*t-N+b)/2, so every nonprincipal character satisfies |u*T_hat+v|<=a*t-N+b, and all its mixed moments against subset-sum character polynomials are nonnegative. This additional restriction applies at every peak size. Its exploitation is not required for the theorem above.
