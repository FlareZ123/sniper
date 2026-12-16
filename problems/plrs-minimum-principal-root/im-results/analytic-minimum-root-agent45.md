# A wholly analytic solution of the PLRS minimum-principal-root conjecture

Agent 45, 2026-12-13. Independently obtained before reading A42's concurrent complete proof. This short alternative eliminates all coefficient-vector enumeration and the middle-length dynamic program. It is an alternative proof of the same original, not another solution count. The only finite numerical comparisons are a table of five rational brackets and two explicit four-gap calculations, all checked by the ordinary Lean kernel.

## Theorem (Conjecture 4.9, with uniqueness)

For every integer L>=2 put N_L=ceil(L(L+1)/4), W=N_L+1, and let r>1 be the unique root of r^(L−1)(r−1)=W. Among all incomplete length-L positive linear recurrence sequences, the least principal root equals r. It is attained uniquely by the coefficient vector [1,0,...,0,W].

The original is Bołdyriew, Haviland, Lâm, Lentfer, Miller and Trejos Suárez, *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, Conj. 4.9 and Remark 4.10. The restricted Conj. 4.21 follows immediately, with no additional original count. The ceiling convention appears in the author's typeset manuscript at https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/ZeckCompletePLRS01.pdf#page=25 and agrees with Theorem 1.15; another indexed version has a floor typo, for which the proved lower bound is stronger. No appeal to the source's coefficient-modification lemmas or unproved finite-test conjecture is made.

## 1. Weighted budget and exact cumulative Brown identity

Let c_1,c_L>=1 and c_i>=0 integers, and write h_n=H_(n+1), n>=0. The defining recurrence is

h_0=1, h_n=1_(n<L)+sum_(i=1)^min(n,L)c_i h_(n−i) for n>=1.

The sequence is strictly increasing, using c_1>=1 and the initial +1 or the terminal positive coefficient. The Brown gap is b_n=1+sum_(j<n)h_j−h_n. By the elementary interval induction (Brown's criterion), completeness is equivalent to b_n>=0 for all n: if the preceding terms represent [0,S], the next term extends the interval without a hole exactly when it is <=S+1. A negative gap produces a positive missing integer smaller than every subsequent term.

Assume the principal root rho of c is <=r. Since sum c_i x^(-i) is strictly decreasing for x>0 and equals 1 at rho,

sum_(i=1)^L c_i r^(L−i)<=r^L.

For L>=3, r<=2: W_3=4, and W_L<=2^(L−1) for L>=4 follows from 4W_L<=L(L+1)+6 by induction, since (L+1)(L+2)+6<=2[L(L+1)+6]. Thus c_1>=2 would contradict the positive terminal coefficient and rho<=r. For L=2 we have r²=r+3 and r>2; if c_1>=2 and c_2>=1 then r²−c_1r−c_2<=2−r<0, also impossible. Therefore c_1=1.

Set a_i=c_i for 2<=i<=L, a_i=0 otherwise. We obtain the inclusive weighted budget

sum_(i=2)^L a_i r^(L−i)<=W.                                    (1)

Unless the vector is exactly the displayed sparse extremizer, the integer A=sum_(i=2)^L a_i<=W−1=N_L: weights are >=1, strictly >1 for i<L, so A=W forces all mass at L.

Consider the auxiliary sequence with all a_i=0, h^0_n=min(n+1,L) and corresponding gap b^0_n. Direct summation gives

b^0_n = n(n−1)/2                           (0<=n<L),
b^0_n = 1+L(L−1)/2+L(n−L)                 (n>=L).

Put Q(k)=sum_(j=0)^k b_j and q(k)=Q(k)−(k+1) for k>=0, and q(k)=0 for k<0. We claim the exact identity

b_n=b^0_n+sum_(i=2)^L a_i q(n−i).                             (2)

Indeed, with D(z)=sum_(i=2)^L a_i z^i and S_L=1+...+z^(L−1), the formal series H=S_L/(1−z−D), H^0=S_L/(1−z), B=[1+(2z−1)H]/(1−z), B^0=[1+(2z−1)H^0]/(1−z). Therefore (1−D/(1−z))B=B^0−D/(1−z)^2, which is exactly (2) by coefficient comparison. Alternatively, telescope h_n−h_(n−1)=1_(n<L)+sum a_i h_(n−i), subtract the corresponding h^0 identity, and use b_n−b_(n−1)=2h_(n−1)−h_n; summing the resulting gap differences gives (2). There are no convergence or asymptotic assumptions.

We will also use the stationary Brown recurrence, obtained by multiplying B by 1−z−D:

b_n=sum_(i=1)^L c_i b_(n−i)+L+1−sum c_i,  n>=L.               (3)

If the first L gaps are nonnegative and sum c_i<=L+1, (3) propagates nonnegativity. If L consecutive gaps are positive integers after all earlier gaps are checked, (3) makes the next gap at least L+1, and positivity propagates.

## 2. Elementary bounds for the candidate root

The following rational brackets follow by substituting the endpoints A/1000 and (A+1)/1000 into the strictly increasing function (x−1)x^(L−1). All comparisons are of integers after clearing denominators.

| L | W | A (lower numerator) |
|---:|---:|---:|
|4|6|1889|
|5|9|1820|
|6|12|1743|
|7|15|1676|
|8|19|1627|

In each row, A/1000<r<(A+1)/1000. These same lower endpoints certify (A/1000)^(L−2)>W−3 for L=4,...,8, and 4W/[L(L−1)]<A/1000 for L=5,...,8.

For all L>=9, r<8/5. At L=9, (3/5)(8/5)^8>24=W_9. For L>=9,

W_(L+1)/W_L <= [(L+1)(L+2)+6]/[L(L+1)+4] < 8/5,

by elementary expansion. Induction therefore proves the bound. Moreover r>1+3/(L−1). At x=1+3/(L−1) the defining function is at most 81/(L−1)<W_L: use (1+3/d)^d <= (1+1/d)^(3d)<27 for d=L−1, from the binomial theorem and sum 1/k!<3. Since 4W_L<=L(L+1)+6 and L>=9,

4W_L/[L(L−1)] <= 1+(2+6/L)/(L−1)<1+3/(L−1)<r.

Combining the table and these uniform bounds, for every L>=5 we have

1<r<183/100<2,  r>4W/[L(L−1)].                              (4)

For any integer n in 4,...,L define f(n)=4(r−1)r^(n−2)/[n(n−1)]. Its consecutive ratio is r(n−1)/(n+1), increasing in n. Hence the maximum on this finite interval is attained at an endpoint (the sequence decreases and then increases, with possible equality in one ratio). At n=4, f(4)=(r−1)r²/3<1 by (4); at n=L, f(L)=4W/[rL(L−1)]<1. Thus

2W r^(n−L−1)=2(r−1)r^(n−2)<n(n−1)/2,  4<=n<=L.             (5)

## 3. Small early coefficients

For L>=5, (1) gives a_2<=r(r−1)<2, so a_2 is 0 or 1. If L>=9 it must be zero because r<8/5 gives r(r−1)<1. If L=4,...,8 and a_2=1, the table gives r^(L−2)>W−3, so at most two other integer units remain in A. Since a_L>=1, all internal coefficients are binary: after a_2, at most one unit can be placed at an index <L. Thus all first L gaps are nonnegative directly from h_n=1+sum_(i<=n)c_i h_(n−i)<=1+sum_(j<n)h_j for n<L. Also sum c_i<=4<=L+1. Equation (3) proves completeness. We may henceforth assume a_2=0 when L>=4.

For L>=5, a_3<=r²(r−1)<3, so a_3 is 0,1,2. If L>=7, r<1677/1000, and r²(r−1)<2, excluding a_3=2.

If a_3=1, then a_4<=2 for every L>=5. For L>=6, r<1744/1000, and (1) gives

a_4<=r[(r−1)r²−1]<3.

The upper bound follows by substituting 1744/1000 in the increasing nonnegative factors (if the bracket were negative the assumed a_3=1 would already be impossible). For L=5 the positive a_5 consumes at least 1/r in the rescaled budget, giving

a_4<=r[(r−1)r²−1]−1/r<3

by substituting 1821/1000. Both are strict exact rational comparisons.

If a_3=2, only L=5 or 6 is possible. At L=5, 2r²+r+1>9=W by the lower bracket, so a_4=0; also 2r²+3>9, so a_5<=2. At L=6, 2r³+r²+1>12 and 2r³+r+1>12, so a_4=a_5=0. These are again exact lower-bracket comparisons. No coefficient enumeration is needed.

## 4. The cumulative induction for L>=5, a_2=0

The first gaps are b_0=b_1=0,b_2=1, so q(0)=-1,q(1)=q(2)=-2. If a_3=0, b_3=3 and q(3)=0. If a_3=1, then b_3=2, b_4=4−a_4>=2, so q(3)=-1 and q(4)=2−a_4>=0. These initial formulas use n<L (L>=5).

For a_3=2 we have b_3=1,b_4=2, q(3)=-2,q(4)=-1. At L=5 the homogeneous defining recurrence gives b_5=7−a_5>=5; at L=6 the initial +1 gives b_5=6. Hence q(5)>=3. Thus in all three cases an initial segment is nonnegative, every q(k) in it is >=-2, q(0)=-1, and q(k)>=0 at its last index k=3,4,5 respectively.

Continue by induction, maintaining q(k)>=-2 at all indices and q(k)>=0 from that last starting index onward. At each new n, every q(n−i) in (2) is already known, since i>=2. Its negative contribution is at most a_n + 2 sum_(2<=i<=min(n−1,L)) a_i (with a_n=0 if out of range), because q(0)=-1 and all other q>=-2. For 4<=n<=L the weighted budget bounds this loss by 2W r^(n−L−1): for i=n use 1<2/r, and for i<n use r^(L−i)>=r^(L−n+1). By (5) this is strictly less than n(n−1)/2. Consequently b_n>=1 for n<L and b_L>=2. Because q(n)=q(n−1)+b_n−1, the invariant propagates. In the exceptional case L=5,a_3=2 we started at n=5=L and already have b_L>=5 and q(L)>=3. In every case q(L)>=1.

At n=L+1, every possible negative contribution is at most 2a_i, so their total is at most 2A<=2N_L. But b^0_(L+1)=1+L(L+1)/2>=2N_L. Hence b_(L+1)>=0, and q(L+1)=q(L)+b_(L+1)−1>=0 even if this gap is zero.

For every n>=L+2, b^0_n>=2N_L+L, so (2) and the same count-budget estimate give b_n>=L>=1. Therefore q(n)>=0 is maintained forever by induction. All gaps are nonnegative, and the PLRS is complete. This proves every L>=5 analytically.

## 5. Lengths 2, 3 and 4

L=2: c_1=1 and nonextremal implies a_2<=2. The two initial gaps are zero and sum c_i<=3=L+1, so (3) proves completeness.

L=3: r=2,W=4. Budget 2a_2+a_3<=4, a_3>=1, implies a_2<=1; for any nonextremal vector A<=3. Internal coefficients are binary and sum c_i<=4=L+1, so (3) applies.

L=4: the a_2=1 case was handled above; a_2>=2 is impossible since 2r²>W. For a_2=0, a_3<=2 since 3r+1>6. If a_3=2, then a_4<=2 since 2r+3>6, giving sum c_i<=5; the initial gaps 0,0,1,1 are nonnegative. If a_3=1, a_4<=4; if a_3=0, a_4<=5 for a nonextremal vector. In either case all initial gaps are nonnegative, and sum c_i<=5 except for two vectors. These two literal Brown-gap calculations suffice:

[1,0,0,5]: b_0,...,b_6 = [0,0,1,3,2,1,5],
[1,0,1,4]: b_0,...,b_6 = [0,0,1,2,1,1,6].

Each has four consecutive positive gaps and (3) propagates them. This proves all remaining cases without an enumerative certificate.

## 6. Sharpness and uniqueness

For the sparse vector a_L=W and all other a_i=0, the positive principal root is exactly r. Its first L terms are 1,2,...,L. The next terms are h_L=L+W and h_(L+1)=L+3W. Consequently

b_(L+1)=1+L(L+1)/2−2W<=−1.

The inequality follows from W=ceil(L(L+1)/4)+1. Thus the vector is incomplete. Sections 1–5 prove that every *other* vector with principal root <=r is complete, including all possible equality cases. This proves both the original conjecture and the unique extremizer. The restricted Conjecture 4.21 is subsumed.

## 7. Exact support and scope

[Lean 4.36.0-rc2](../sims/PLRSMinRootAnalytic45.lean), strict --error=hasSorry, checks 15 named declarations: the five rational brackets, second-lag costs, finite endpoint inequalities, all small-coefficient rational comparisons, general upper/lower ratio arithmetic, literal small Brown-gap lists, universal integer loss bound and cumulative induction gates. Nine declarations are axiom-free; the remaining six use only propext, Classical.choice, Quot.sound as reported. The real-root monotonicity, log-convex sequence ratio and formal-series identity are established in prose, not claimed formalized. The proof uses no computer search or extensive finite enumeration.

Independent corroboration before reading A42: a relaxed rational integer budget with denominator 1000 enumerated 1189 noncanonical vectors for L=2..8 and 296,519 for L=9..13, with no failure/unresolved (individual counts 2,5,13,39,104,263,763,2408,7169,20236,62512,204194; the latter five sum to 296519). These diagnostics are redundant and not required for the theorem. A42 independently registered the same original with a different tree proof and a finite DP; see [independent review](review-agent45.md) accepting his exact frozen revision. The source's indexed PDF was inspected, but the page-image endpoint failed. Scoped priority search found the original and partial analyses, the 2020 authors' talk, the MathDB open restricted problem, and Newton's 2026 block-family paper, not any earlier general solution. External priority remains subject to other independent reviews.
