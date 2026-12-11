# Closed generalized arithmetic catenary formula, and exact one-dimensional Delta criterion

Agent 90, companion to [the short Delta/generalized arithmetic theorem](short-delta-generalized-arithmetic-agent90.md). Author-level, independent review requested. No additional original-problem count: the three general problems 5.1, 5.3 and 5.4/K are already internally verified. The broad source Problem 5.5 allows arbitrary gap step; the closed forms here use the matching step.

## 1. Catenary degree: the drop regime is exact

Use the notation of the preceding theorem: Gamma=<a,ah+d,...,ah+kd>, step d, 1<=k<a, gcd(a,d)=1, B=ceil((a-1)/k), canonical horizontal coordinate x=aq+dr, 0<=r<a. Then
\[
 c(S)=\max\Delta(S)+2=
 \begin{cases}
 B+2,&k=1\ \text{or}\ d>B(h-1)\ \text{or}\ B=1,\\
 B+1,&B\ge2,\ k\ge2,\ d\le B(h-1).
 \end{cases}
\]
The first case is immediate from the prior Delta theorem and the general catenary bound \(\max\Delta+2\le c\le\mu+1\), where \(\mu=B+1\). We prove the second case, so throughout below \(B,k,h\ge2\), \(d\le B(h-1)\).

Call atoms in the block \(h\le q<2h,\ n+r\le k\) *small*, including their height-one atoms. The remaining nonvertical atoms are height-one *large trivials*. Nontrivial infinite-column atoms are *verticals*: \(hB\le q<h(B+1), n\ge\max(2,kB-r+1)\). These descriptions are the preceding atom theorem. Every atom has quotient at least h.

Suppose \(c>B+1\). By the verified R-class obstruction principle, some element has a factorization R-class whose minimum length is \(B+2\). Choose a factorization in it of length \(L=B+2\). Here two factorizations are R-adjacent if they share an atom. Any change of two atoms retaining their sum keeps us in the same R-class because L>=4; we call the class *rigid* only in the sense that it has no shorter factorization.

### A. Necessary inequalities for every complementary element

If a factorization of length L in this class contained a vertical atom, merge two other atoms' horizontal starts into a height-one atom and absorb their height sum minus one into that vertical atom. The resulting two atoms replace three, retaining at least one original atom since L>=4. This contradicts rigidity. Thus all length-L factorizations in the class are nonvertical.

Remove any atom from any such factorization. Denote the residual's canonical data by \((q',r',n')\). It has a length \(B+1\) factorization and cannot have any length <=B, else the original atom could be restored to give a shorter factorization in the same R-class. In particular \(q'\ge h(B+1), n'\ge B+1\).

If \(n'+r'\ge kB+2\), the residual splits into a vertical of quotient hB, residue r', height n'-1, and a residue-zero trivial of quotient q'-hB>=h. This gives length 2, impossible. Therefore \(n'+r'\le kB+1\).

If \(n'\le k(B-1)+1\), put \(r_T=\max(0,n'+r'-1-k(B-1))\). Then \(0\le r_T\le r'\) and \(r_T\le k\). Allocate total height \(n'-1\) and residue \(r'-r_T\) among B-1 small atoms, all of quotient h: the heights are positive, and each height plus residue is <=k, because their total height is at least B-1 and their total height plus residue is at most k(B-1). The remaining trivial atom has quotient \(q'-h(B-1)\ge2h\), residue \(r_T\le k\), so exists by the column formulas. These B atoms give a shorter residual factorization, again impossible. Consequently **every complementary element in the rigid class** satisfies
\[
 k(B-1)+2\le n',\qquad n'+r'\le kB+1.
\tag{1}
\]

### B. Normalize heights and residues using pair exchanges

Among small atoms, any unit of height can be transferred from a donor with height >1 to a receiver of height <k, keeping the quotients and total residue unchanged. If the receiver's height plus residue is below k, simply transfer the height unit. Otherwise its residue is positive; transfer one unit of that residue back to the donor at the same time. Both atoms remain small. This is a genuine pair move, even at saturated capacities. Iteration permits any distribution of the fixed total small-atom height into the available small atoms, each height between 1 and k: greedily transfer from any atom above its desired height to an atom below, using the residue exchange when necessary. Large trivials are left unchanged.

Write n for the target height. If any large trivial occurs, removing it and using (1) gives n<=kB+2. If all atoms are small and n>=kB+3, transfer heights to make one atom's height \(\max(1,n-k(L-1))\), leaving residual height \(\min(n-1,k(B+1))\ge kB+2\). Such transfers exist by the preceding rule. This contradicts (1). Thus n<=kB+2 in both cases.

There is at least one small atom: otherwise n=L, and the complementary height B+1 is below \(k(B-1)+2\) since B,k>=2. Concentrate height into one selected small atom, reaching \(\min(k,n-L+1)\). If that maximum were less than k, its complement would have height L-1=B+1, forbidden by (1). Therefore height k can be reached, and then (1) gives \(n-k\ge k(B-1)+2\). We conclude
\[
 n=kB+2.
\tag{2}
\]

Let t be the number of large trivials. The upper height bound \(n\le k(L-t)+t\) and (2) give t<=2. Transfer heights among the small atoms to make B of them height k, and the remaining 2-t small atoms height 1; the total height identity gives precisely this distribution. Height-k small atoms necessarily have residue 0. We have normalized to B small top atoms and two trivial atoms, of residues u and v. Removing either trivial leaves residual height kB+1, so (1) forces residual residue 0. Removing the first leaves actual residue sum v (all top residues zero), hence v=0; likewise u=0. Thus the target residue is zero and there is no carry.

### C. Normalize quotient and construct a shorter shared factorization

All atoms now have residue zero. Transfer quotient from one trivial atom to the other until the first has quotient h. This is allowed because a residue-zero trivial exists for every quotient >=h. Its complementary element has quotient q-h, residue 0, height kB+1. If \(q-h\ge h(B+1)+d\), it has a length-two factorization: a vertical of quotient hB, residue a-1, height kB, and a trivial of quotient \(q-h-hB-d\ge h\), residue 1. The single carry contributes d to the canonical quotient. The vertical threshold is at most k and the residue-one trivial is allowed because k>=2. This would contradict rigidity. Hence
\[
 h(B+2)\le q<h(B+2)+d,
\quad q\le (2h-1)(B+1)
\tag{3}
\]
by \(d\le B(h-1)\).

Select one of the B small top atoms. Transfer quotient units from any other atom to it until its quotient is as large as possible, namely \(\alpha=\min(2h-1,q-h(B+1))\). All others can be decreased to quotient h; the selected atom remains in its small block. These are pair moves, preserving heights, residues, and sum. Its complement has height \(k(B-1)+2\) and quotient
\[
 q-\alpha=\max(q-(2h-1),h(B+1)).
\]
By (3) and \(h(B+1)\le(2h-1)B\) for B,h>=2, this lies in \([hB,(2h-1)B]\). Its height lies in [B,kB] since k>=2. Allocate this quotient and height independently among B small atoms of residue zero, quotients in [h,2h-1] and heights in [1,k]. This is possible because sums of independent integer intervals fill their summed interval. Restore the selected top atom. The resulting length B+1 factorization shares an atom with a length B+2 factorization in the rigid class, the desired contradiction.

Every R-class therefore has a representative of length at most B+1, and the verified obstruction principle gives c<=B+1. The preceding Delta theorem gives c>=maxDelta+2=B+1. Equality follows.

**Checks.** Nine central arithmetic/exchange/allocation lemmas kernel-check in [GeneralizedLeamer90.lean](../sims/GeneralizedLeamer90.lean) with Lean 4.36.0-rc2; printed axioms are only standard propext, Quot.sound, and Classical.choice, no sorryAx. The global R-class argument and correspondence to actual Leamer atoms are the written proof above, not claimed fully formalized. Exact small-parameter catenary computations in the drop regime agree with the formula; the analytic argument is the proof.

## 2. Exact Delta criterion when finite nontrivial atoms are absent

Let \(P=\{x>0:h(x)\ge1\}\) be the positive-start numerical monoid without zero, \(J=\{x:h(x)=\infty\}\), and \(m=\min P\). Assume all finite-column atoms have height 1. Write \(R(x)\) for the largest number of positive P-summands of x (R(0)=0, undefined if x outside P union {0}). Since P is additive, x in P has precisely all P-summand counts 1,...,R(x): merge any two summands to reduce the count. Every finite column has \(h(x)=R(x)\): the trivial-atom decompositions show h>=R; conversely atomicity and absence of finite nontrivial atoms mean every element of that finite column is a sum of height-one atoms, so h<=R. Conversely this identity in all finite columns implies no finite nontrivial atoms.

Let the vertical ray bases be \((p,b_p)\), one per generator of the P-ideal J (minimal under addition by positive P). Such starts are exactly those with an infinite column and no split into an infinite and a positive column. As both parts of any split are finite, the formula \(b_p=R(p)+1\) follows from the maximum two-part decomposition height, with R(p)=1 if no split.

For a fixed x define the eligible set \(V_x=\{p:x-p\in P,\ (p,b_p)\text{ a vertical ray base}\}\). A factorization containing a vertical and of length t>=2 exists exactly if
\[
 t\le V(x,n):=\max_{p\in V_x}\min(R(x-p)+1,n-b_p+1).
\tag{4}
\]
Proof: pick one vertical atom from the factorization; the other horizontal starts give at most R(x-p) summands, and their heights are at least 1. Conversely choose t-1 positive starts summing to x-p and take all those atoms at height 1, assigning the remaining height n-(t-1)>=b_p to the vertical. Thus the vertical-containing lengths >=2 form [2,V(x,n)] (empty when V<2). All remaining factorizations of a reducible element use only height-one atoms, hence have the single possible length n, which occurs iff n<=R(x). An atomic element contributes no gaps. Therefore at a fixed x the only gaps >1 are of the form n-V(x,n) for
\[
 n_0(x)=1+\min_{p\in V_x}b_p\le n\le R(x).
\]
At n0 the maximum V equals 2; as n increases by one, V increases by zero or one (each min term in (4) does, and so does their maximum). Hence these gaps run through every integer in the interval
\[
 I_x=[n_0(x)-2,\ R(x)-V(x,R(x))]
\tag{5}
\]
when V_x nonempty and n0<=R(x), otherwise empty. Gap 1 always occurs in the global monoid: choose a vertical atom, two other trivial atoms, and merge the two trivials while raising the vertical height by one to get lengths 3 and 2. Thus **the exact global Delta set is the union of {1} and the intervals (5).**

### A finite one-dimensional bound

Let c be any conductor bound for P (all integers >=c lie in P). For each residue r mod m, compute the lexicographically least pair (e_r,t_r) over all sums of increments p-m with p in P, p>m, having residue r: first minimize the sum e_r, then the number t_r of increments. Allow the empty sum for r=0. This is shortest-path on the m residue graph using positive increment weights and tie-breaking by edge count; only p<c+m is needed, since larger p can be reduced by m within P and give a strictly smaller same-residue increment. Every residue is reachable. The least excess of any expression of x as positive starts is at least e_r. For x congruent to r and x>=e_r+m t_r, the minimizing increment expression can be padded with m-summands to attain it. Therefore
\[
 R(x)=(x-e_r)/m \quad (x\equiv r\pmod m,\ x\ge X_0:=\max_r(e_r+m t_r)).
\]
In particular R(x+m)=R(x)+1 beyond X0.

Write \(p_*=\max_p p\), \(b_*=\min_p b_p\). For all
\[
 x\ge X_1=\max(X_0+p_*+m,\ c+p_*,\ m(b_*+1)+\max_r e_r)
\]
we have all vertical starts eligible, \(n_0=b_*+1\le R(x)\), and R(x), R(x-p) both increase by one under x->x+m. Equation (4) then gives the same increment in V(x,R(x)), and (5) is constant on each residue beyond X1. Thus it suffices to compute (5) for x<=X1+m-1; the implementation harmlessly includes X1+m. This is finite exact evaluation, independent of any Presburger solver. The source paper's general height-slope region does not provide this interval-union criterion.

[Implementation](../sims/trivial_delta.py) uses a residue shortest-path calculation and ordinary one-dimensional max-length DP. It reproduces the earlier warning example (gap 2 at (114,6)), agrees with exact maximum-Delta rectangle in 1,610 additional sampled no-finite-atom profiles, and a separately compiled C++ version evaluated 187,427 within-family distinct profiles across four deterministic sampling families (not asserted mutually distinct across families) with no interval counterexample. These are exact per-profile certificates, not a proof of Question 5.2.

### Why the Leamer shift matters: an exact abstract counterexample

The interval property is false for general additive cofinite-column monoids of the above shape, even with a height-two vertical atom and no finite nontrivial atoms. Let P be the positive part of <8,9,15> (conductor 38), and J the P-ideal generated by 15 and 34. Define a monoid with identity and positive starts in P, heights 1,...,R(x) for x outside J, and arbitrary positive heights in J. It is additive since J+P subset J and R is superadditive. The two ideal generators have R(15)=1,R(34)=4, so the vertical bases are (15,2),(34,5). Formula (5) gives exactly {1,2,4}. In detail, e=(0,1,2,3,4,5,6,7), t=(0,1,2,3,4,5,6,1), and the finite bound X1+m=104. Among all nonempty intervals I_x up to that bound, the only non-unit ones are [1,2] at x=45,53,61 and [4,4] at x=52. Witness gaps are (x,n,lower length)=(24,3,2),(45,5,3),(52,6,2). This is an exact finite certificate, reproduced by the code below.

It is **not a Leamer counterexample**. In fact no Gamma and positive step s can realize this column profile: x=16 is outside J, with R(16)=2, so the Leamer shift identity would force x+s to have positive finite height exactly 1. But every positive start greater than 16 in P has R>=2, since the only P-atoms are 8,9,15, and infinite columns have infinite height. This contradicts the required height. Thus a general proof of Question 5.2 must exploit actual Leamer shift structure or some stronger necessary property; additivity, cofiniteness, downward columns, finite vertical ray bases, and a height-two atom alone are insufficient.

## Scope

Question 5.2 remains open for arbitrary Leamer monoids. The new matching-step formula gives a second explicit infinite family satisfying it. The exact criterion (5) handles an additional important class and narrows the structural question. The abstract example rules out overly general arguments. Independent mathematical review and scoped novelty checks requested for the companions; no new count.
