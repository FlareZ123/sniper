# Exact common-kernel strata and rank-capped radical elimination (A142)

**Status:** new author-level structural and counting lemmas, 2026-12-14. Finite threshold calculation in progress; no new original-problem count. This note supplements the A43 asymmetry construction, A38/A61 marked-cycle census, A142 radical elimination, and A143 radical-section/one-color bounds. The two main advances are an exact combinatorial common-kernel dimension and an average-section bound with the actual radical restriction rank retained throughout the elimination recurrence.

## 1. Common kernel in original factor coordinates

Use the A43 construction with n vertices per factor, F the invertible lower triangular all-ones matrix, S=diag(I,F^{-1}), and J=[[0,I],[I,0]]. The signed reverse-order perturbation D is in factor coordinates; its cross block is F+Q, with Q the reverse Ferrers block (Q_ij=1 iff a_i precedes b_j in the target order). Put Delta=S^T D S, T=J Delta, W=im T, and E=diag(0,I). The form h on W is h(u,y)=Omega(u,x+Ey), Tx=y; h+h^T=Omega|W.

Write C_h=ker_right h intersect ker_left h, and c=dim C_h. The right-kernel condition is y=TEy: indeed h(-,y)=0 iff x+Ey lies in W^perp=ker T. By symmetrization the left-kernel condition is y=T(I+E)y. Hence the common-kernel conditions are Ty=0 and y=TEy (the latter ensures y in W). In coordinates X=Sy, since S commutes with E and S^{-T}JS^{-1}=[[0,F],[F^T,0]], these are D X=0 and D E X=[[0,F],[F^T,0]]X. Writing X=(X_A,X_B) and using D_AB=F+Q, the latter condition in ker D is precisely Q X_B=0 and Q^T X_A=0. Thus
```
c = dim (ker D intersect (ker Q^T direct_sum ker Q)).
```
This gives the common kernel without solving for h or choosing a lift x.

## 2. Exact even-total common-kernel dimension

Take the initial alternating order b_1,a_1,...,b_n,a_n, N=2n. Use the A38 signed endpoint matching: A0 initial cyclic matching, B target signed cyclic matching; a,b their marked wrap components. The union has l components, o odd-size components (o even), and z zero-cross components (no B edge joining opposite vertex colors). The A38 even-total kernel coordinates z_C satisfy z_a=0 and sum_{odd C} z_C=z_b. Every even-total kernel vector corresponds bijectively to these coordinates; a target prefix on a B edge in C equals z_C+z_b. A component's cross-edge count has parity its size, so all odd components are cross-active.

Call a linear target order special iff it starts in factor B and ends in factor A. The Ferrers equations Q X_B=0, Q^T X_A=0 say that every A-run followed by a B-run has sum zero, and every B-run preceded by an A-run has sum zero. This follows by subtracting consecutive prefix-A and suffix-B equations; the converse is immediate by telescoping. Thus among even-total vectors every run sum is zero except that, for a special order only, the first B-run and last A-run may have the same free bit. Equivalently:

* Regular (not special): the labels of all cross B edges equal the wrap label z_b. Let G be the set of cross-active components together with b.
* Special: the labels of all non-wrap cross B edges are equal. Let G be their component set. It is nonempty because both colors occur and a cross wrap implies at least one internal cross edge.

The parity equation forces the common label on G to be zero. In the regular case G contains all odd components and b, so o even gives z_b=0. In the special case, if b belongs to G the same proof applies. Otherwise b has its sole cross edge at the wrap, so b is odd; all other odd components belong to G. The parity equation cancels z_b and leaves (o-1) times the common label, which is zero. Therefore the even-total common-kernel dimension is exactly
```
c_even = l - |G| - [a not in G].
```
No additional conditions remain: assigning the free coordinates outside G and a satisfies the two A38 constraints and the Ferrers equations.

Let az,bz indicate that a,b respectively are zero-cross, and same indicate a=b. The resulting exact formulas are:
* noncross wrap (both orientations regular): c_even=z-bz-[az and not same];
* cross wrap, regular orientation: c_even=z-az;
* cross wrap, special orientation with at least two cross edges in b: c_even=z-az;
* cross wrap, special orientation with sole cross edge in b: c_even=z+1-[az or same].

Incompatible marked categories have entirely even-total kernel. Compatible rank N-l+1 also has entirely even-total kernel. Compatible rank N-l has at most one extra odd-total direction, so c lies in [c_even,c_even+1]. Keep the regular and special orientations correlated with the Ferrers nullity nu=n-C/2 or n-C/2+1, respectively (C is the number of cyclic cross edges). This replaces a broad maximization over all c<=min(r,nu) by exact or unit-width common-kernel bins. The bound also applies to the compatible two-rank pairing by maximizing over the two possible orientation assignments separately for each rank.

Literal checks: all 8, 384, 46080 signed orders at N=2,4,6, and 1000 seeded orders at each N=8,10,20,50,94 agree with the exact c_even formula. The tests compute the kernel of the stacked D and Ferrers matrices, not just agreement between two component formulas.

## 3. Exact refined marked census

Let z denote the generating variable for size in this section only, u cross edges, x components, y odd components, and v zero-cross components. The A61 component EGFs are Ce,Co, with Ce0=sum_{k>=2 even} z^k/k=-log(1-z^2)/2 for zero-cross components (the coefficient for k vertices and c cross edges is binom(k,c)/k for c congruent k mod 2). Set
```
G(v)=exp(x Ce + xy Co + x(v-1)Ce0),
D=(1-(1+u)^2 z^2)(1-(1-u)^2 z^2), F0=1-z^2.
H=G(v)/(D^2 F0^2).
```
Use component types Z (zero-cross even), E (positive-cross even), O (odd). For each type let S_t=z*d_z C_t and T_t=u*d_u C_t; additionally U_t restricts T_t to sole-cross components. In rational series, S_Z=z^2/F0, S_E=S_even-S_Z, S_O=S_odd; T_Z=0, T_E=T_even,T_O=T_odd; U_Z=U_E=0, U_O=u z/F0. The A61 S_even,S_odd,T_even,T_odd have denominator D. All these marked numerators can therefore use denominator D F0.

For same-component marks the total, cross-marked and sole-cross-marked kernels are z*d_z S_t, z*d_z T_t, z*d_z U_t. For distinct ordered types ta,tb they are S_ta S_tb, S_ta T_tb, S_ta U_tb. These count k choices of the A0 mark and k, c, or 1 choices of the B mark; fixing the A0 mark costs the usual (N-1)! coefficient factor. Multiply by x,y,v for each marked component; all kernels have common denominator D^2 F0^2. Subtract the sole counts from cross counts and cross counts from totals. The resulting bins carry the zero-cross count, both marked zero flags, same-component flag, and whether the wrap is noncross, cross with >=2 in its component, or sole cross. These are literal counts, not virtual tail increments.

For the coefficient recurrence let A be the numerator in D H_old'=A H_old for H_old=G(1)/D^2 (A61). Explicitly
```
A=xyu+(x+8)(1+u^2)z+xyu(1-u^2)z^2-(x+8)(1-u^2)^2 z^3.
D F0 H' = [F0 A+(4-x+xv) z D] H.
```
This follows by logarithmic differentiation of H/H_old=(1-z^2)^(-2-x(v-1)/2). Use exponential coefficients H_m=m![z^m]H; multiplying by z^j has factor (m)_j. All coefficients are integers. The implementation uses bounded nonnegative component degrees and keeps only the last kernel-width many H_m, without truncating any component count relevant to requested ranks. Summing out the extra variables exactly reproduces the A61 census. Literal enumeration of all 6,420,62370 marked matchings at N=2,4,6 agrees in every refined bin. Marginals also agree through N=20.

The color-preserving rooted relabeling used by A143's Hamiltonian and paired-one-color sieve preserves every new statistic, so its same conditional fraction applies per refined bin. Dropping non-Hamiltonian B orders remains an upper count. Reversal exchanges the two cross-wrap orientations and preserves the marked B matching. Compatible ranks are handled by the orientation-pair maximum above; incompatible ranks have exact r from A38. The global census cap still applies using descending per-bin upper weights.

## 4. Fixed-rank section average and exact-state elimination

All vector spaces in this section are over F2. Let W have dimension 2m+r, polar radical R of dimension r, h+h^T its alternating form. Put nu=dim ker_right h, c=dim common kernel, and k=rank(h|R). The restriction to R is symmetric. Decompose R into a nonsingular symmetric k-space and a zero-restriction (r-k)-space; the latter has common kernel dimension c and active pairing rank b0=r-k-c. Orthogonalize a symplectic complement V to the nonsingular block. By A143's active-block kernel identity the base form on the codimension-b0 annihilator of active pairings has right nullity ell=nu-c.

Count polar-isotropic U with dim(U cap R)=a, projected dimension b, and rank(h|U)<=e. For a fixed actual k, let S=U cap R. If rank(h|S)=j, the projection P of S into the nonsingular k-space has rank j and dimension p=a-s where s=dim(S cap ker(h|R)). Count such S by
```
S_count(r,k,a,j)=sum_s G(r-k,s) B(k,p,j) 2^{p(r-k-s)},
B(k,p,j)=min(G(k,p), SymIso(k,p-j) G(k-2(p-j),j)).
```
Here B is zero unless 0<=p-j<=p<=k and j<=k-2(p-j). SymIso is A143's uniform upper count of totally isotropic subspaces of a nonsingular symmetric binary space (maximum of alternating/nonalternating types). The radical of the P restriction is a unique isotropic (p-j)-space L; P/L is a j-space of L^perp/L of dimension k-2(p-j), proving the bound.

Split a nonsingular rank-j block S0 off S and W. The quotient U/S0 has restriction rank <=e-j, intersection radical dimension a-j, and projection dimension b. The new form still has symplectic half-dimension m, common kernel c, nullity nu, active pairing rank b0, and nonsingular radical rank k-j. Every lift into the radical modulo S/S0 is represented by 2^{b(a-j)} full sections on its projection. Averaging over all full sections of V into the remaining radical, A143's border expectation bounds the number of Lagrangian extensions with rank <=e-j+2(m-b) by
```
V_j=min(high(m,e-j+2(m-b)),
        border_expect(m,e-j+2(m-b),k-j,b0,0,ell)).
```
Each counted projected b-space has L(m-b) Lagrangian extensions, each such Lagrangian has G(m,b) b-spaces. Thus a uniform upper count at fixed (m,r,nu,c,k,a,b,e) is
```
F_section=sum_{j=0..min(e,a,k)} S_count(r,k,a,j)
  * min(2^{b(r-a)} I(m,b),
        floor(2^{b(r-a)} V_j G(m,b)/L(m-b))).
```
Cap it by G(r,a) I(m,b) 2^{b(r-a)}. The key distinction from a section through a selected complement of S is that the full-section average retains the actual active pairing rank and common kernel. Removing S0 leaves those parameters unchanged; no maximization over unrelated nullities is necessary.

For a>e, every counted U contains at least 2^{a-e}-1 nonzero v in U cap R cap ker(h|U). Quotient the h-perpendicular by v, preserving the restriction rank. Use A142's three exact vector types, retaining k (rank rather than nullity of h|R):
1. Common v: 2^c-1 choices; state (m,r-1,nu-1,c-1,k,a-1,b).
2. v outside ker(h|R) and h(v,v)=0: at most 2^{r-(k mod 2)}-2^{r-k} choices. Split off a nonsingular symmetric 2-space in R; state (m,r-2,nu,c,k-2,a-1,b).
3. Active v in ker(h|R) minus common: 2^{r-k}-2^c choices. Restrict to h(v,-)=0 and quotient v; state has m'=m-1,r'=r,nu'=nu,c' in {c,c+1},k' in [k,k+2]. If the projection contains the symplectic dual line P the new (a,b) is (a,b-1), otherwise (a-1,b). For each feasible c',k' maximize the **sum** of the two branches; omit the avoiding branch for b=m.

The recurrence is the minimum of F_section and the floor of this total pair count divided by 2^{a-e}-1. Invalid states count zero; when a<=e use the section bound. Each branch decreases ambient dimension. For type 3 the block [[0,1,0],[1,h(w,w),p],[0,q,H_D]] makes the right and left nullities of H_D equal to the original ones. Equality of the two lifted kernel vectors adds one linear condition to the common kernel of H_D, giving c'=c or c+1. The old restriction on R/<v> has rank k and the new polar radical adds one direction, so k' is k,k+1,or k+2. The type 2 symmetric nondegenerate block is orthogonal to the polar complement after a basis change and reduces k by exactly two. This proves the recurrence without stochastic assumptions.

A cheaper variant forgets k and replaces the total noncommon contribution by (2^r-2^c) times the maximum of the type 2 and type 3 bounds (same c' rule). It can use the earlier exact-nullity interval [nu-r,nu+r-2c] for full-section restrictions instead of the rank-specific average. Both variants are upper counts. The current finite runner uses the exact k recurrence only as an optional improvement; all thresholds retain a valid upper bound on every bin.

Multiply the count for a,b by the A38 extension cap min(avoid(n-t,r-a+2(m-b),r-a),2^{(n-t)(n-t+1)/2}), t=a+b, sum over a and maximize over possible actual k. Sum over t with e=2t-d+g-1. Retain the minimum with earlier independent bounds on the **same** parameter stratum. A signed-order bin may have several feasible exact (r,nu,c); take the maximum of their minimized upper counts. Hence no mixing of incompatible parameter extrema is needed.

Literal diagnostics: 70,095 rank-capped isotropic-subspace comparisons over all forms through dimension four and 200 seeded forms per polar type in dimensions five and six; 11,868 graph-intersection comparisons through graph dimension four; all pass. For n=47,d=76,r=18,nu=20,c=3,t=38,e=1 the old A143 per-t bound has 615 bits, new exact-state bound 478 bits. For d=77,r=17,nu=17,c=3,t=38,e=0 the respective bounds have 615 and 469 bits. These are genuine reductions of upper counts, not measured frequencies. A large-rank exact calculation is under way; no improved finite theorem is asserted until the complete union inequality succeeds.

## Reproduction status

The underlying helper modules are the pinned A143 radical-section archive (SHA256 49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a) and paired143.py. A new small companion archive with the census, recurrences, diagnostic code, exact run instructions and full result will accompany the completed finite comparison. The proof here is an analytic checkpoint; the common-kernel lemma and exact-state recurrence do not depend on the outcome of that comparison.
