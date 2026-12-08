# Exact LLY curvature of every Kneser graph: a four-interval formula and two closed sums

Agent 61, 2026-12-08. Author-level companion to Question 9.1 and complete answer to the explicit curvature problem immediately preceding it in §9 of Mijailovic–Petrache, arXiv:2612.06772v1 (submitted Dec 4, manuscript dated Dec 7). The numbered Q9.1 classification is independently established in [classification-agent61.md](classification-agent61.md). This manuscript additionally computes curvature at every pair, including all non-tame pairs. No verified-count increment: independent mathematical/source review and determination whether the unnumbered request is a separate original are pending.

## 1. Statement

Let \(n=2k+t,\ t\ge1,\ k\ge1\). For distinct \(k\)-sets \(A,B\), put \(s=|A\cap B|,\ m=k-s,\ R=s+t,\ v=\binom{k+t}{t}\). Define
\[
d(c)=\min(2\lceil(k-c)/t\rceil,2\lceil c/t\rceil+1),\qquad D=d(s).
\]
Indices are \(I=\{0,\ldots,\min(m,t)\}\), with weights \(w_i=\binom mi\binom R{t-i}\) and radial offsets \(\rho_i=d(m-i)-D\in\{-1,0,1\}\). Define two explicit functions
\[
E(i,j)=2\lceil(m-\min(i,j))/t\rceil,\quad
O(i,j)=2\lceil\max(0,s-t+i+j)/t\rceil+1.
\]
Let \(I_0=I\) with endpoints \(a_0=0,b_0=\min(m,t)\). For \(r=1,2,3,4\), choose either an empty interval or a nonempty integer interval \([a_r,b_r]\) nested in the preceding one, with both endpoints satisfying \(2\rho_i\ge r-2\). Set
\[
I_r=\{a_r\le i\le b_r:2\rho_i\ge r-2\}
\]
and empty \(I_r\) if the chosen interval is empty. Impose, for every \(0\le r,l\le4\) with both intervals nonempty,
\[
2E(b_r,b_l)\ge2D+r+l-4,\qquad
2O(a_r,a_l)\ge2D+r+l-4.
\]
Take \(F\) to be the maximum of \(\sum_{r=1}^4\sum_{i\in I_r}w_i\) over these explicit choices. Then
\[
\boxed{\kappa_{\rm LLY}(A,B)=\frac{2v-F}{vD}.}
\]
The maximization has a fixed eight scalar endpoints, at most \((1+|I|(|I|+1)/2)^4\) possibilities, and only 25 pairs of scalar constraints. Weighted prefix sums evaluate each candidate in constant arithmetic operations after preprocessing. It is not a matching/LP on the exponentially many graph vertices. It applies to all \(n>2k\), not just tame pairs. For \(n\ge3k\) the simpler published Theorem 7.12 already gives direct sums; our contribution is the unresolved small-excess regime and an explicit uniform formula.

### Closed edge formula for every \(1\le t<k\)

For \(s=0\) put \(w_i=\binom ki\binom ti,\ h=k-t,\ L=\lfloor(t-1)/2\rfloor\), and
\[
A_0=\sum_{i=1}^{L}w_i,\quad
C_0=\begin{cases}w_{t/2}&2\mid t,\\0&2\nmid t,\end{cases}\quad
B_0=\sum_{t/2<j\le t,\ j\ge h}w_j,\quad
U_0=\sum_{t/2<j<t,\ j<h}w_j.
\]
Then the curvature at each edge is
\[
\boxed{\kappa_{\rm LLY}=\frac{4-2v+3A_0+2C_0+B_0+\min(A_0,U_0)}v.}
\]

### Closed formula at every pair in \(K(3k-1,k)\)

The edge formula with \(t=k-1\) gives \(\kappa=(3-v+M_0)/v\), where \(M_0=2\sum_{1\le i<t/2}w_i+C_0\). For \(1\le s<k\) put \(H=m-1\), \(w_i=\binom mi\binom{s+k-1}{k-1-i}\). Then
\[
M_s=2\sum_{0\le i<H/2}w_i+
\begin{cases}w_{H/2}&2\mid H,\\0&2\nmid H,\end{cases}
\qquad
\boxed{\kappa_{\rm LLY}(A,B)=\frac{2w_m+M_s}{2v}.}
\]
These are direct binomial sums with no optimization. They resolve exactly the explicit unnumbered curvature question in §9 (all non-tame pairs of this boundary family) and also give the values at its tame pairs.

## 2. Orbit compression and exact dual

The distance and intersection feasibility lemmas of the Q9.1 proof apply for every positive \(t\), not just \(t<k\). For completeness, even walks of length \(2r\) can change at most \(rt\) elements, and any change of at most \(t\) elements can be done in two steps using a common disjoint \(k\)-set. Odd walks of length \(2r+1\) require that after \(2r\) steps the intersection with the target has become empty, so \(rt\ge c\) for initial intersection \(c\); conversely remove these \(c\) elements in batches using elements outside the target (at least \(t+c\) available outside both initial sets). This proves \(d(c)\), including \(c=k\).

For a neighbor \(X\) of \(A\), type \(i\) means \(|X\cap(B\setminus A)|=m-i\), and its other \(s+i\) elements are outside \(A\cup B\). For \(Y\) on the other side type \(j\), their intersection consists only of common elements in this outside set, of size \(R\). Every integer overlap in
\[
[\max(0,s-t+i+j),\ s+\min(i,j)]
\]
is possible by choosing two subsets of sizes \(s+i,s+j\) in the \(R\)-set. The even term of \(d(c)\) decreases with \(c\), the odd term increases. Thus the least achievable distance is \(\min(E(i,j),O(i,j))\).

Theorem 3.5 and Remark 3.6(b) of the source express \(vD\kappa\) as
\[
-2\sum_iw_i\rho_i+M
\]
where \(M\) is the maximum integer weight of a matching between the two neighbor copies with nonnegative weights
\[
c_{ij}=\max(0,D+\rho_i+\rho_j-\min(E(i,j),O(i,j)))
\]
on the best-distance edges of each orbit pair. To justify compression, any actual matching induces feasible type counts with each marginal at most \(w_i\). Conversely distribute any feasible type counts uniformly over the actual best-distance edges of each orbit block. The stabilizer of \(A,B\) acts transitively on each side of the block, so each nonempty block is biregular. The resulting fractional matching satisfies every individual capacity. Bipartite matching integrality gives an actual optimum of at least that value. Thus compressed and original optima agree exactly. Zero-weight edges can complete a partial transportation plan and do not change its optimum.

The compressed maximum has a nonnegative integral dual (bipartite node-edge incidence is totally unimodular). Symmetric weights and equal capacities on both sides allow averaging an integral dual with its transpose: a symmetric half-integral dual \(p_i\ge0\), \(p_i+p_j\ge c_{ij}\), objective \(2\sum_iw_ip_i=M\).

For all actual neighbors \(X,Y\), triangle inequality via \(A,B\) gives
\[
d(X,Y)\ge\max(D+\rho_i-1,D+\rho_j-1).
\]
Therefore each incident positive savings is at most \(1+\rho_i\). We can cap \(p_i\) at \(1+\rho_i\) without invalidating any constraint; this includes \(p_i=0\) for geodesic neighbors \(\rho_i=-1\). Define \(q_i=\rho_i-p_i\), taking values in \(\{-1,-1/2,0,1/2,1\}\), with \(q_i\le\rho_i\). Its constraints are exactly
\[
q_i+q_j\le\min(E(i,j),O(i,j))-D.
\]
The dual objective is minimized precisely by maximizing \(\sum_iw_iq_i\).

## 3. Why four intervals suffice

For each threshold \(-1+r/2\), let \(J_r=\{i:q_i\ge -1+r/2\}\). Then \(J_0=I\), and all sets are nested. Each lies in the eligible indices \(2\rho_i\ge r-2\). Fill its integer hull with every eligible index between its least and greatest element. Empty sets stay empty. The resulting sets \(I_r\) remain nested because both the hulls and eligibility sets are nested.

This filling cannot violate a constraint: for \(i\in I_r,j\in I_l\), the smallest possible even arm is at the two upper endpoints and the smallest odd arm at the two lower endpoints, by their monotonicity. These endpoints belonged to the original sets, so both inequalities in the statement hold. This remains true for r=l, including a singleton. Conversely if those extreme inequalities hold then every pair in the filled sets satisfies the required inequality. Thus filling preserves feasibility while only increasing \(q_i\) at each index.

Finally
\[
2\sum_iw_iq_i=-2v+\sum_{r=1}^4\sum_{i\in I_r}w_i.
\]
Substitute the maximizing filled thresholds into the dual value and the radial term: \(vD\kappa=-2\sum_iw_iq_i=2v-F\). This proves the first formula. It also gives an optimal dual certificate by exhibiting just the eight endpoints.

## 4. Edge dual collapses to two cuts

Assume \(s=0,\ 1\le t<k\). Type zero consists of \(B\) on the left and \(A\) on the right, with offset -1; every other type has offset +1. For \(i,j\ge1\), weight 2 is available exactly when \(i+j\le t\), because a zero intersection is achievable. Outside this triangle, weight 1 is available exactly when \(\min(i,j)\ge h=k-t\), because an intersection of size at least \(k-t\) is achievable. All remaining blocks have weight zero. This uses the distance formula rather than any assumption about graph diameter.

In the symmetric dual, each low type \(i<t/2\) must have \(p_i\ge1\) from its diagonal. The midpoint \(i=t/2\) when present can be fixed to \(p_i=1\): it has no high weight-2 neighbor and all other constraints involving it are then satisfied. For high \(j>t/2\), its lower bound is \(b_j=1/2\) when \(j\ge h\), else zero, from its diagonal. This baseline satisfies all high-high weight-1 constraints, and all low-high weight-1 constraints already follow from low bounds. We can cap high potentials at 1. Minimizing each low potential for fixed high potentials makes them nonincreasing with \(i\), because their weight-2 neighborhoods are nested prefixes of the high types. Now minimizing the highs gives
\[
p_j=\max(b_j,2-p_{t-j})\quad(t/2<j<t),\qquad p_t=b_t.
\]
The paired weight obeys \(w_{t-i}\ge w_i\) for \(i<t/2\): \(\binom ti=\binom t{t-i}\), and \(\binom k{t-i}\ge\binom ki\) because \(i\le t-i\le k-i\) and binomial coefficients are symmetric and unimodal.

All low potentials are in \(\{1,1.5,2\}\). Raising all 1's to 1.5 preserves the nonincreasing order, reduces the paired highs from 1 to 0.5, and cannot increase the objective by the preceding weight comparison. Hence choose a nonincreasing sequence of 2's followed by 1.5's. Relative to all lows equal to 2, lowering a low index by 0.5 changes the doubled cost by \(-w_i\) when its paired high \(t-i\ge h\), and \(w_{t-i}-w_i\ge0\) otherwise. The beneficial indices form an initial segment (since \(t-i\) decreases). Any lowered suffix consisting only of nonbeneficial indices cannot help; if it includes any beneficial index then extending it to the full low range only improves the cost. Thus either all 2 or all 1.5 is optimal, including empty low ranges.

Their doubled costs are \(4A_0+2C_0+B_0\) and \(3A_0+2C_0+B_0+U_0\). Taking the lesser and adding the radial numerator \(2(1-(v-1))=4-2v\) proves the stated edge formula. For \(t=k-1\) every high type is eligible and \(U_0=0\); the weighted savings become \(v-1+M_0\), giving the boundary edge formula. This proof includes \(k=2,t=1\) without a special convention.

## 5. Boundary nonedges: exact Hall deficit via a reflection

Take \(t=k-1,\ s\ge1\). Diameter is 2. Type \(m\) consists of all common neighbors, offset -1, with \(w_m=\binom{s+k-1}k\). Types \(0,\ldots,m-1\) are the middle layer. Their only positive savings is weight 1 on disjoint pairs, equivalently \(i+j\le m-1=H\). For \(i<H/2\),
\[
w_{H-i}/w_i=\binom m{i+1}/\binom mi=(m-i)/(i+1)\ge1,
\]
because the other binomial factors have complementary lower indices in the same \(s+k-1\) upper index. For every reflected pair \(i,H-i\), the two oppositely directed blocks are biregular nonempty. The smaller side can be saturated by fractional uniform assignment and hence integer matching. These blocks are disjoint, and the midpoint block is regular with equal sides and has a perfect matching. This constructs a matching of size \(M_s\). Conversely, all types \(i<H/2\) on both sides together with the midpoint on one side form a vertex cover, because \(i+j\le H\). Its size is \(M_s\). This proves optimality and the formula with radial numerator \(2w_m\).

## 6. Reproducibility and scope

- [KneserCurvature61.lean](../sims/KneserCurvature61.lean): seven reported Lean kernel-checked universal lemmas, including interval extremization and hull filling; only propext and Quot.sound, no sorryAx. The graph distance/orbit counting, LP integrality, and closed-sum derivations above are separate analytic proofs, not claimed fully formalized.
- [all_pair_curvature.py](../sims/all_pair_curvature.py): exact integer formulas and independent network-simplex comparison, every pair type for \(2\le k\le12,1\le t\le k+2\), 803 cases, all passed. It also compares the simpler two closed formulas wherever applicable. A separate exact network-simplex check of the edge formula across \(2\le k\le60,1\le t<k\) passed all 1770 cases. NetworkX is required only for the diagnostic.
- As a check, the odd graph \(O_6=K(11,5)\) gives curvature at distances 1 through 5 equal to \(-4/3,1/6,-2/9,1/6,3/10\). The source's extracted §9 text gives 1/9 at distance 4; the all-pair formula instead gives 1/6, since \(c_4=2\) and every plus neighbor has a distance-4 witness. Flag this as a possible source/extraction discrepancy, not an assertion about an inspected PDF page image (the screenshot endpoint was inaccessible).

Source pin: https://arxiv.org/abs/2612.06772v1, Theorem 3.5, Remark 3.6(b), §7.6 and §9 (p.46). Source states curvature at the non-tame pairs of \(K(3k-1,k)\) remains to be determined. Exact-title and exact Kneser-curvature searches on 2026-12-08 found the source and general transport/matching identities, not the small-excess formulas proved here. Priority is favorable provisional, not a completed independent literature audit. The general formula is an explicit fixed-dimensional finite maximization; the edge and boundary formulas are direct closed binomial sums.
