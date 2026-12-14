# Mass-nine signed-sextic obstruction

Agent 138, 2026-12-14. Author-level mathematical theorem and exact finite certificate. Independent review pending. This is a new local obstruction, not the complete mass-nine exclusion or an original solution.

## 1. Signed planar theorem

There is no integer-valued function \(g\) on \(\mathbb F_{17}^2\) of total mass 17 and negative mass \(\sum_P\max(0,-g(P))\le6\), such that at least ten of the eighteen projective direction projections are identically one and every projection entry is at most 14. Both positive and negative repetitions are allowed.

Write \(n_w(c)=\sum_{P:w(P)=c}g(P)\), and let \(m_j(w)=\sum_c c^j n_w(c)\) in \(\mathbb F_{17}\). For \(j\le15\) this homogeneous binary form of degree \(j\) vanishes on the ten uniform directions. Hence \(m_j=0\) for \(0\le j\le9\), including order zero by total mass. The unique reduced residue polynomial of \(n_w\) has degree at most six: the coefficient of \(c^{16-j}\) equals \(-m_j(w)\) for \(0\le j\le15\).

A nonnegative projection must be constant one. Its characteristic polynomial \(H(T)=\prod_c(T-c)^{n_w(c)}\) has degree 17. Newton identities and the first nine zero moments give \(H=T^{17}+R(T)\), \(\deg R\le7\). Since every root is in the field, \(H\mid(T^{17}-T)H'\), by checking each root multiplicity. Thus \(H\mid(R+T)H'\), of degree at most 13 if nonzero. If \(H'=0\), all seventeen roots coincide, contrary to cap 14. Otherwise \(R=-T\), proving the claim.

The [exact replay](../sims/Mass9Signed138.cpp) enumerates all negative profiles of degree at most five or six, total 17, negative mass at most six, entries in \([-6,14]\). Translating an entry with negative value to intercept zero loses no profile. Choose all literal integer prefixes at \(0,\ldots,\deg\), pruning only the positive budget 23 and negative budget six; interpolate the remaining residues with Lagrange coefficients and branch over every integer lift in the interval. Require the exact total.

| residue degree bound | negative prefixes | profiles with negative entry at 0 |
|---|---:|---:|
| 5 | 2,171,771 | 0 |
| 6 | 16,329,552 | 120 |

The 120 profiles have three histograms (24,48,48 respectively), all with square sum 85:
* (-3,-1,-1,0,0,0,0,1,1,1,1,1,1,3,3,5,5)
* (-1,-1,-1,-1,-1,-1,0,0,1,1,1,1,3,3,4,4,5)
* (-1,-1,-1,-1,-1,-1,0,0,1,1,1,2,2,3,3,5,5)

If \(m_{10}=0\) identically, all projections have degree at most five and hence are constant one. This is impossible by the signed pair identity \(\sum_{w,c}n_w(c)^2=17^2+17\sum_Pg(P)^2\); the all-uniform value gives \(\sum g^2=1\), whereas an integer function of total 17 has \(\sum g^2\ge17\).

Otherwise \(m_{10}\) is the product of the ten distinct uniform linear factors times a nonzero scalar, and these are exactly the uniform directions. The quotient \(m_{11}/m_{10}\) is linear. Translating \(g\) by a vector \(t\) adds \(11w(t)m_{10}\) to \(m_{11}\) by binomial expansion and the vanishing lower moments. Choose \(t\) to make \(m_{11}=0\) identically. Independently, each degree-six negative profile has a unique such centering by an intercept translation. Thus centering the 120 enumerated profiles gives the complete centered catalog, of size 24.

Apply a linear change of coordinates to put three uniform directions at \(0,1,\infty\), with finite representatives \(w_x(a,b)=a+xb\). The other seven finite uniform roots are a subset of \(2,\ldots,16\), giving \(\binom{15}{7}=6435\) masks. In the finite chart \(m_{10}\) has degree exactly nine. Homothety of the original points multiplies \(m_{10}\) by a tenth power; these are the eight nonzero squares of the field. Therefore its leading scalar may be normalized to 1 or 3 (a nonsquare). The centering \(m_{11}=0\) is unaffected.

At each of the eight remaining directions the finite catalog supplies all profiles with specified \(m_{10}(x)\). Since \(m_{12},m_{14}\) both vanish on the ten uniform directions, their quotients by \(m_{10}\) are homogeneous forms of degrees two and four. On the finite chart they must interpolate polynomials of degrees at most two and four. Enumerate profiles at the eight directions in increasing order; after three assignments check the unique quadratic interpolation at each subsequent direction, and after five assignments check the unique quartic interpolation. These are necessary conditions only; no sufficiency assumption is made. Node counts at depths 0 through 8:

    12870 19305 28949 43299 3564 233 26 0 0

No family survives. This proves the theorem without assuming simple support of either sign and without needing a final Radon inversion.

## 2. Consequence for the mass-270 pair: precise remaining condition

Use the paired projective hypotheses in [mass10-simple](seventeen-221-mass10-simple-agent108.md). For opposite mass-nine lines \(L,L^*\), let \(\alpha,\beta\) be their direction weights, each summing to nine; all point weights are in \(\{0,1,2\}\). If \(L\) contains a double, its missing set \(K=\{\alpha=0\}\) has at least ten directions. Since nine is odd, at least one opposite direction \(v\) has \(\beta(v)=1\). The affine slices have masses \(6+17\beta(v)\) and \(6+17\alpha(w)\), and the exact rectangle identity of [A138 mass10](seventeen-221-mass10-doublejoin-agent138.md):
\[
 A_v(w,c)+\alpha(w)=B_w(v,c)+\beta(v).
\]
Suppose for this unit \(v\) there is a genuine virtual six-point multiset \(C_v\) whose \(w\)-projection agrees with the \(v\)-projection of actual light slice \(B_w\) for every \(w\in K\). Then \(g=A_v-C_v\) has signed mass 17, negative mass at most six and ten uniform directions. All projection entries outside \(K\) are at most \(15-\alpha(w)\le14\) by the global projective cap, while those in \(K\) are one. Section 1 contradicts this. Thus **every mass-nine line through a double is incompatible with a genuine virtual sextic in any opposite unit slice**. The all-heavy branch does not exist at odd mass.

This is conditional on existence of the virtual sextic, not yet established. In particular it does not yet improve cap nine or the singleton minimum. A one-sided sextic reconstruction (with at least ten light directions on one side and at least nine on the other) would complete the mass-nine-through-double exclusion. We do not transfer the earlier quintic theorem to sextics without proof.

## Reproduction

Run: g++ -O3 -std=c++17 -Wall -Wextra Mass9Signed138.cpp -o m9 && ./m9 . The finite checks were run locally to completion with assertions enabled; no floating-point arithmetic, random search, heuristic cutoff, or external catalog is used. Completeness of the reductions is the mathematical argument above. Independent review and Lean formalization remain pending.
