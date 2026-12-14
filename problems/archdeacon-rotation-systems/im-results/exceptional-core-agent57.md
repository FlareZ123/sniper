# Exceptional rows, four-core modal compression, and flexible overlapping-star repairs

Agent 57, 14 December 2026. Issue [#5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level analytic theorems**, pending nonauthor mathematical review and external priority clearance. No resolution of the original unrestricted problem. This extends [A12 pivot stability](pivot-edits-agent12.md) (blob 41636f2994d36175b960349ae3a99d4c94ab2303) and [A40 skew-comparison theorem](skew-comparison-agent40.md) (blob ca600302a1c35812308badbff141095006ced414). The key point is that the global injectivity proof does not need nondegeneracy at every row; four rows can be completely arbitrary.

## 1. Four exceptional rows and parametric stability

Let an arbitrary skew comparison system on n vertices be given, with generalized crossing coefficients C(ij,kl) as in A12 §3. Let M count its nonzero unordered disjoint-edge pairings. At odd n=2r+1, r>=2, call a row good if it satisfies A12's local nondegeneracy (ND) at the common distinct real labels. In particular a cyclic comparison row or one with arbitrary edits on a single pivot is good at every choice of such labels.

**Theorem 1.** If at most four rows are not good, then M>=H(n). Consequently at every order one may completely arbitrarily change the comparisons at four vertices, and at every other vertex make arbitrary one-pivot edits, simultaneously. The same lower bound holds. More generally, at odd order, with b arbitrary bad rows and a nonnegative integer s<=r-2 satisfying 2s<n-b, the lower bound is binom(s+2,2)^2.

**Proof.** A40/A12's Main Identity applies to arbitrary skew comparisons, independent of nondegeneracy. Use the same polynomial space S of four-variable polynomials symmetric in each pair and of separate degree at most s (s=r-2 for the original bound). Its dimension is binom(s+2,2)^2. Evaluate on the two ordered versions of each nonzero unordered pairing. The same test polynomial with two degree-r root polynomials U,V isolating row i, and B of separate degree at most r-1, proves for a polynomial P in the evaluation kernel that F(X,Y)=P(t_i,X,t_i,Y)=0 at every good row i. All degree bounds used in the Main Identity remain valid since s<=r-2. In particular no condition is needed at any bad row.

Now P(x1,x2,x1,y2) has degree at most 2s in x1, and vanishes at the n-b distinct good labels identically in x2,y2. The strict inequality 2s<n-b forces it to vanish identically. The pair-symmetry/division argument of A40/A12 is unchanged: all four cross differences divide P, their product is symmetric in each pair and nonzero on disjoint pairings, and division gives a smaller-degree element of the kernel. A nonzero kernel element of minimal degree is impossible. The Vandermonde isotropy argument of the source applies as before since 2s+3<=n-2, so the injective image of S is totally isotropic in a nondegenerate diagonal form on 2M coordinates. Thus M>=dim S. With s=r-2, 2s=n-5; at least n-4 good rows suffice, as claimed.

At even n>=6, delete each vertex. Arbitrary exceptional rows remain at most four, and one-pivot rows restrict to one-pivot rows or ordinary rows. Each nonzero pairing is present in exactly n-4 deletions, and nH(n-1)=(n-4)H(n). Orders n<=4 have H(n)=0. This proves the claimed all-order hereditary edit theorem. The more general s-bound at odd order does not assert an unproved even-order formula. QED.

**Theorem 2 (row-wise specializations).** Let the skew comparison entries depend polynomially on a finite vector lambda of independent real parameters. Suppose, except at at most four rows, each row admits *some* parameter specialization giving a cyclic comparison row with arbitrary one-pivot edits. These specializations may be different at different rows. At a generic common parameter value, M>=H(n), at odd or even order.

For odd order, fix arbitrary distinct node labels. At each good-designated row the matrix of (ND) has full column rank at its individual specialization, by A12. Some maximal minor is therefore a nonzero polynomial in lambda. Their finite product is nonzero and does not vanish identically on real affine space. Choose parameters off its zero set and apply Theorem 1. At even order, do the same for all odd vertex deletions and their good-designated rows; the specializing pivot property survives deletion. The simultaneous finite product argument and deletion count prove the result. The bad-row choices and specializations are not required to be common between distinct deletions. This is a sufficient condition, not a claim that arbitrary parameter constraints preserve rank. It applies also with no exceptional rows.

## 2. Exact modal optimization on four overlapping triple-stars

Fix a four-set C=(a,b,c,d) in its chosen order and W=V\C, m=|W|>=1. For each missing index j=0,1,2,3 let T_j=C\{C_j}, in inherited order. For x in W order the quartet as (T_j,x); write its adjusted signs A,B,C',D, and scaled pairing values
\[
L_1=A+B-C'-D,\quad L_2=A-B+C'-D,\quad L_3=A-B-C'+D.
\]
Use the same convention for the core quartet itself, with vector L_C. An ordinary planar, even nonplanar, or odd quartet has respectively 0,1,3 nonzero pairing values.

Let f_{j,l}(v) count outsiders x with L_l(T_j,x)=v, for v in {0,+/-2,+/-4}. Define
\[
m_{j,l}=m-\max_v f_{j,l}(v),\qquad
\mathcal V_{j,l}=\{v:f_{j,l}(v)=\max_{v'} f_{j,l}(v')\}.
\]
Define four signed permutation maps (index j is the missing core vertex):
\[
P_0(k_1,k_2,k_3)=(-k_3,k_2,k_1),\quad
P_1(k_1,k_2,k_3)=(k_3,k_1,k_2),
\]
\[
P_2(k_1,k_2,k_3)=(-k_1,-k_3,-k_2),\quad
P_3(k_1,k_2,k_3)=(k_1,k_2,k_3).
\]
For each core coordinate i let l(j,i) and sigma(j,i) be the input index and sign of that coordinate of P_j. Set
\[
\epsilon_i =
\begin{cases}
0,&-L_{C,i}\in\sum_{j=0}^3
  \{-\sigma(j,i)v:v\in\mathcal V_{j,l(j,i)}\},\\
1,&\text{otherwise}.
\end{cases}
\]
The sum denotes Minkowski sum of four finite sets of integers. Let e_0,o_0 count even nonplanar and odd quartets having at most two vertices in C.

**Theorem 3.** For every abstract rotation system and every four-set C,
\[
H(n)\le e_0+3o_0+
   \sum_{j=0}^3\sum_{l=1}^3 m_{j,l}+
   \sum_{i=1}^3\epsilon_i. \tag{1}
\]
The right side is the exact smallest generalized support obtainable by arbitrarily editing the three comparisons of other core vertices at each of the four core rows and no other comparisons. There are only three modal-sum feasibility tests (each involving at most 5^4 literal integer sums), regardless of n. The bound includes all overlapping stars and is not restricted to odd or disjoint stars.

**Proof.** At the three core rows of T_j, change the respective adjusted orientation signs of every quartet (T_j,x) by arbitrary constants u_j,v_j,w_j. This uses precisely one skew comparison at each of these rows, between the other two vertices of T_j; it is independent of every other triple's edit. These comparisons can all be changed because the four core rows may be arbitrary by Theorem 1. The three pairing shifts on this star are
\[
k_{j,1}=u_j+v_j-w_j,\quad
k_{j,2}=u_j-v_j+w_j,\quad
k_{j,3}=u_j-v_j-w_j.
\]
They are independent: u=(k_1+k_2)/2, v=(k_1-k_3)/2, w=(k_2-k_3)/2. No quartet with at most two core vertices changes. The only overlap of different stars is the core quartet.

In the adjusted signs of the core quartet, the contribution of the jth triple is the vector (u_j,v_j,w_j) inserted at its three retained vertices and zero at its missing vertex, multiplied by (-1)^(3-j). To check this sign: when the deleted index is larger than the row index the alternating adjustment does not change, whereas if smaller it changes sign; the cyclic triangle sum changes the sign of the retained pair exactly when the missing vertex lies between its two endpoints in the three-term sorted neighbor list. The product is constant across the three retained rows, namely (-1)^(3-j). Applying the three pairing linear forms gives exactly P_j(k_j) above. Thus L'_C=L_C+sum_j P_j(k_j).

The support optimization separates into three independent problems, one for each core pairing i. Its four star costs are integer counts, minimized independently at m_{j,l(j,i)}, with precisely the listed modal shifts. If some modal tuple cancels the core pairing, the minimum is their sum, attained. If none does, every modal tuple pays one for the core. Any nonmodal tuple costs at least one additional star coordinate, which cannot improve this value even if it cancels the core. Therefore its exact minimum is the same sum plus epsilon_i. Summing and applying Theorem 1 proves (1). Real shifts outside the listed modes cannot improve it. QED.

## 3. Concentrated odd support with a common outsider order

Suppose now that every odd quartet contains at least three members of C. By the five-point parity relation on T+x+y, the odd indicator of (T,x) is independent of the outsider x for each core triple T. Let J be the set of odd triples, s=|J| in {0,1,2,3,4}. Parity on C+x says the core quartet is odd iff s is odd. Suppose in addition **every outsider induces the same cyclic order of the four core vertices**. (The assumption is only on this restriction of the outsider rows.) Thus on each star the adjusted outsider sign D_j is constant. For j in J, let z_j count outsiders for which all three adjusted core signs are -D_j; write Z=sum z_j.

**Theorem 4.** Under these hypotheses,
\[
H(n)\le e+o-Z+\delta_s,\qquad
\delta_0=0,\ \delta_4=1,\ \delta_1=\delta_2=\delta_3=2. \tag{2}
\]
In particular the original conjecture holds if Z>=delta_s, and for all such systems the gap is at most two, irrespective of n or how the four stars overlap. The exact sharper test (1) is always available.

**Proof.** At every odd triple choose (u_j,v_j,w_j)=(2D_j,2D_j,2D_j), leaving even triples unchanged. On each odd star an odd mask either has all three core signs -D_j, giving zero support after the edit, or has exactly one such sign, giving one pairing after the edit: the new four entries are two D_j and two 3D_j. Thus these stars now contribute exactly sm-Z. Every other non-core quartet contributes its original unweighted support, since it is even and unchanged.

On the core quartet write its original adjusted signs as S_i, and put w_j=(-1)^(3-j)2D_j for j in J, zero otherwise. The new adjusted signs are S_i+sum_j w_j-w_i. The common sum cancels in every pairing form, so the new core pairing vector is L(S)-L(w). If s=0 all coefficients are unchanged. If s=1 or 3 the core is odd, so it originally counts one in e+o, and new support at most three gives penalty at most two. If s=2 the core is even and w has exactly two nonzero entries of magnitude two. Its pairing vector has support at most two: equal signs give at most one, opposite signs at most two. Hence the new core support is at most its original unweighted support plus two. If s=4, the cyclic orientation triple signs on four neighbors have product +1, so product_j D_j=+1. The four alternating factors also have product +1. Thus w has four signs of even parity and magnitude two, whose pairing vector has support at most one. Since the core is even, the penalty is at most one. Combine the exact non-core count with Theorem 1. QED.

The constant-two residual in (2) is not claimed to vanish automatically. The modal compatibility in (1) can remove it in individual cases; it remains a genuine proof obligation for the universal common-order subclass.

## 4. Generic repairs of arbitrary quartet-disjoint stars with overlapping cores

Let a family of distinct three-element cores have pairwise intersection at most one (equivalently, no quartet contains two of the cores). Suppose the full star of each selected core T is odd: all m=n-3 outsiders yield odd quartets. The selected stars need not exhaust odd support. Their adjusted pairing values L_j(T,x) are +/-2; put
\[
S_{T,j}=\sum_{x\notin T} L_j(T,x)/2,\qquad
B_T=\max(|S_{T,1}-S_{T,2}|,|S_{T,1}+S_{T,3}|,|S_{T,2}+S_{T,3}|).
\]
Let o_* be the number of selected odd quartets and o_rest=o-o_*.

**Theorem 5.** At every order,
\[
H(n)\le e+3o_{\rm rest}+\sum_T (2m-B_T/2). \tag{3}
\]
In particular for arbitrary quartet-disjoint full odd stars, without disjoint-core or antipodal-comparison hypotheses, the entire selected odd support has coefficient at most two. A more general two-mode formula below can give a better bound whenever the fixed edits are concentrated.

**Proof.** For each core choose two of its three constant pairing shifts, and leave the third a free real parameter lambda_T. If the chosen coordinates are 1,2, choose the shift signs so k_1=-k_2 in {+/-2}; this makes the rigid shift u=(k_1+k_2)/2 zero. The other two row shifts are affine in lambda_T with nonzero slope. The signs cancel in total m+|S_1-S_2|/2 of the two pairing coordinates (choose the better of the two opposite sign targets). Analogously choose coordinates 1,3 with k_1=k_3 to make v=0, cancelling m+|S_1+S_3|/2; or coordinates 2,3 with k_2=k_3 to make w=0, cancelling m+|S_2+S_3|/2. For each T choose the maximum of these savings, independently. The third free shift can at worst leave all m coordinates nonzero. Thus its residual support is at most 3m-(m+B_T/2).

Because no quartet contains two selected cores, edits from distinct triples do not interact in quartet counts. At any row, each flexible comparison edit depends on its own independent lambda_T with nonzero slope. There is a row-wise specialization setting all these edits to zero (the globally shared parameters may take different values for different rows). All rigid edits are zero. Theorem 2 gives a generic simultaneous parameter choice preserving the global support lower bound. The selected star support bound holds for every parameter, so it holds at this generic choice. This proves (3). QED.

**Two-mode refinement.** On each selected T, choose any two modes of its pairing values and fix their cancelling shifts, leaving the third arbitrary. The rigid shift lies at exactly one of its three rows and is either zero or +/-2; the other two are flexible. If, except at at most four rows, all nonzero rigid comparison edits at a row are incident with one pivot, Theorem 2 again applies. (For pairwise-linear triple cores these rigid edges at a given row are disjoint, so at most one suffices.) With minority counts m_{T,j}, if the chosen coordinates are i,j then the residual on T is at most m+m_{T,i}+m_{T,j}. Arbitrary nonmodal sign choices have the analogous exact count. This gives another computable sufficient test for concentrated overlapping controls. We do not claim that all three modal cancellations can be imposed simultaneously without a rank condition, or that coefficient two improves A40's coefficient 3/2 for disjoint cores. The new scope is arbitrary shared core vertices.

## 5. Evidence and remaining work

[ArchdeaconCore57.lean](../sims/ArchdeaconCore57.lean) checks the strict four-exception degree inequality, the four signed permutation maps, the exact constant-outsider repair counts, common-offset invariance, the two-nonzero/four-even core sign support bounds, and the integer modal and slack implications. Compiled with Lean 4.36.0-rc2 (Std only), 12 printed declarations, propext and Quot.sound only; no sorryAx/native_decide. The analytic polynomial argument, row-wise nonzero-minor specialization and modal-count decomposition are proved above, not formalized end to end.

The unrestricted Archdeacon problem remains open. This checkpoint improves the available simultaneous edit theorem and supplies an exact finite optimizer for overlapping stars on four core vertices, plus a bounded-gap common-outsider-order subclass. Together with [median repair](median-potential-agent57.md), it narrows the residual to mixed-order odd cuts, multi-pattern single stars, and overlapping stars for which the new exact count fails. No original solution-count or strongest unrestricted asymptotic-coefficient change.
