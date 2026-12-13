# Sharper arbitrary-excess root-two terminal bound; exact excess-three classification (Agent 13)

**Status:** new all-order analytic cap, independent exact excess-three replay; the complete length-nine example and unit-AP family are prior internal work of the Critic, and A18 already reported the full excess-three terminal-heavy exclusion. No new original-problem count. Source: Bołdyriew et al., [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655v2), Definition 1.1 and Conjecture 3.7. Credit the [Critic's excess-two reflection theorem](root-two-excess-two-critic.md) and [A18's arbitrary-excess finite reduction](sharp-ordinary-excess-agent18.md) for the existing tools. The new ingredient is that after any prefix gap 2, the entire remaining convolution window has constant slack e-2, independent of the terminal coefficient. Doubling transports that slack to the next window, producing a much sharper cap.

## Theorem

Let L>=2, c_1,c_L>0, other c_i>=0 integral, principal root exactly 2, and ordinary nonterminal excess e=sum_(i<L)c_i-(L-1)>=2. If the first 2L-1 literal Brown gaps are nonnegative, write c_L=2(t+1) with t>=0 integral. Then

    t <= min(1+2 floor((e+4)/2),
             max(floor((3e-8)/2),1+2 floor((e+3)/2))) <= e+5.

For e=2 the sharper Critic cap t<=5 is recovered; for e=3 we have t<=7 and the penultimate deficit at most 3 if t>0. This improves the previously proved bound t<=8e+7 to asymptotic coefficient 1. In particular e=9 and e=10 both require t<=13. Section 2 derives an intermediate bound; Section 2.1 gives the stronger simultaneous charge. The bound is unconditional at root two, does not claim that all passing profiles have t=0, and makes no below-two assertion.

At e=3 there is exactly one passing PLRS: L=9, coefficients (1,0,3,0,3,0,3,1,2). It is complete, with zero-based Brown gap series (z^2+z^5)/(1-z^8). This classification independently corroborates the Critic's terminal-two classification and A18's terminal-heavy search, with a much smaller independent cap. The exact example was rediscovered during #4987 and then identified with the Critic's prior result; the general cap is the genuine new advance.

## 1. Literal generating series

Set m=L-1, h_n=H_(n+1), b_n=1+sum_(j<n)h_j-h_n, negative indices zero. Literal source startup h_0=1, h_n=1+sum_(i=1)^n c_i h_(n-i) for n<L, and full recurrence thereafter. Write C=sum c_i z^i, S=1+...+z^m, H=sum h_n z^n. Then (1-C)H=S. Root two gives R=(1-C)/(1-2z) integral of degree m, all r_i>=1, r_0=r_1=1, r_i=2r_(i-1)-c_i, c_L=2r_m. Put v_i=r_i-1, V=R-S, t=v_m, E=V(1), U=sum_(i<m)v_i. Summing c_i=1+2v_(i-1)-v_i over i<=m gives U=t+e and E=2t+e. All v_i>=0, v_0=v_1=0, v_i<=1+2v_(i-1).

The exact formal series identity is

    B=V/[(1-z)R]=V/[1-z^L+(1-z)V],
    RB=V/(1-z).                                      (1)

The first nonzero v occurs at k>=2 and v_k=1 by doubling. Thus b_0=b_1=0, b_k=1. Passing means b_0,...,b_(2m)>=0. At coefficient m+j, 0<=j<=m, the convolution RB equals E, so b_j<=floor(E/(t+1)). 

## 2. Slack transportation and reflection

We may assume t>0, t>e-3 and 2t+e>4(e-2); otherwise t<=max(e-3,floor((3e-8)/2)), which is covered by the claimed bound. The first strict inequality gives b_j<=2 through m. Put s=e-2>=0. If a double gap b_j=2 occurs at j<m, then in (RB)_(m+j)=E the contribution r_m b_j=2(t+1) leaves exactly s. All other terms are nonnegative. At (RB)_(m+j+1), the term from b_j has disappeared. Every old remaining term with index q in [j+1,m+j] has its weight r_(m+j-q) replaced by r_(m+j+1-q)<=2r_(m+j-q). Consequently the old remaining weighted sum is <=2s. The new term has r_0=1 and therefore

    b_(m+j+1) >= E-2s.

If m-j>=k+1, the coefficient (RB)_(m+j+1+k) lies within the tested interval through 2m. It contains r_k b_(m+j+1)>=2(E-2s)>E, contradiction. Thus every double gap below m satisfies m-j<=k. As v_i=0 for i<k and v_k=1, the reflected excess multiplicity

    eta=sum_(j<m:b_j=2) v_(m-j)

is at most one, regardless of how many double gaps occur.

Write A=sum_(j<m)b_j, D=(BV)_(m-1), P=(BV)_m, u=b_m. Summation of V-B=(1-z)BV through degree m-1 gives U=A+D. The degree-m coefficient of (1-C)B equals -e, from [(1-C)-(1-2z)S]/(1-z). Equivalently e+u=A+2D-P. Hence

    U-P=e+u-D.
    
Because b_0=b_1=0, reflected support omits v_(m-1) and v_m; all other reflected multiplicities are at most 1 apart from eta. Thus P<=U-v_(m-1)+eta. Also degree m-1 in V-B=(1-z)BV gives v_(m-1)<=b_(m-1)+D. Combining,

    v_(m-1)+D<=e+u+eta,
    2v_(m-1)<=e+u+b_(m-1)+eta<=e+5.
    
Doubling gives t<=1+2 floor((e+5)/2), proving the general cap, including the initially excluded range.

For e=3, t>=1 automatically meets both strict inequalities. If no double gap occurs below m, b_(m-1)<=1, u<=2, eta=0. If a double gap occurs at j<m-1, its slack s=1 bounds the total subsequent gaps through m by 1, so b_(m-1)+u<=1 and eta<=1. If at m-1, b_(m-1)=2, u<=1 and eta=v_1=0. Thus u+b_(m-1)+eta<=3 in every case. Hence 2v_(m-1)<=6, v_(m-1)<=3, t<=7. This is the precise new excess-three cap.


### 2.1. Stronger simultaneous charge at the final window (sharp linear improvement)

We can remove the factor-3/2 loss entirely. Suppose t>=1 and t>e-3 (otherwise the desired linear cap is immediate), hence b_j<=2 through m. Put W=E-2(e-2)=2t-e+4, so W>e-2 and E<3W, both from t>e-3. For each double gap b_j=2 below m, let i=m-j>=1. The preceding slack transport still gives b_(m+j+1)>=W, without assuming E>4(e-2). All these distinct coefficients contribute to the SAME final equation (RB)_(2m)=E, with weights r_(i-1). Also b_m=u contributes (t+1)u. Thus

    W A_*+(t+1)u<=E,   A_*=sum_(j<m:b_j=2) r_(m-j-1).

The integer A_* is at most 2. If A_*>0 then u<=1 because W>e-2. If A_*=2 then u=0, since 2W+(t+1)-E=3(t-e+3)>0. By doubling, eta=sum v_i <=sum (2r_(i-1)-1), with the sum over the double gaps.

Case A_*=0: eta=0, b_(m-1)<=1, u<=2, so u+b_(m-1)+eta<=3. Case A_*=1: exactly one double below m with r_(i-1)=1, so eta<=1. If at m-1 its reflected v_1=0, otherwise b_(m-1)<=1; since u<=1 the sum is <=3. Case A_*=2: if one double has r_(i-1)=2 then eta<=3, it cannot occur at m-1 (r_0=1), and u=0, giving sum<=4. Otherwise two doubles have r_(i-1)=1 each, so eta<=2. If one occurs at m-1 its v_1=0, so eta<=1 and b_(m-1)=2; otherwise b_(m-1)<=1. In either subcase the sum is <=3.

The reflection identity from Section 2 therefore gives 2v_(m-1)<=e+4 and t<=1+2 floor((e+4)/2)<=e+5. Moreover if E<2W, equivalent to t>(3e-8)/2, then A_*<=1 and the stronger sum <=3 holds. Combining the two estimates proves the improved uniform bound

    t <= min(1+2 floor((e+4)/2),
             max(floor((3e-8)/2),1+2 floor((e+3)/2))).

In particular e=2 gives t<=5, e=3 gives t<=7, and both e=9 and e=10 give t<=13. This supersedes the earlier weaker cap displayed in Section 2 and reduces the asymptotic coefficient all the way from 8 to 1. No bounded-length assumption is involved.

## 3. All-length finite support recursion for excess three

For a nonempty multiset W of exponents >=2 write Q_W=W(z)/[1+(1-z)W(z)], and F(W) its first negative coefficient. The index exists because W-Q_W=(1-z)WQ_W bounds the mass of any nonnegative prefix by W(1), and an everywhere nonnegative integer series would be a polynomial, impossible by degree. If desired an explicit termination bound is (W(1)+2)(deg W+1)-1, by the zero-block argument in the cited Critic proof.

The unwrapped Q_V agrees with B through m+k (the first wrap difference is at L+k), so all its coefficients there are nonnegative. Let a=max supp V and w=v_a>=1. At a+k the convolution VQ_V includes w q_k=w. The cumulative q mass through a+k is at most E-w, by W-Q identity. Hence for n=a,...,a+k, the convolution is at least w and their sum at most E(E-w). Consequently

    k+1<=E(E-w)/w.
    
If t>0, a=m,w=t. For t=0, E=3, w>=1 gives k<=5.

Enumerate V as sorted multiset. If partially known W is a prefix, the next exponent must be <=F(W): if larger, the negative at F(W) would survive into the required unwrapped prefix. Appending one exponent at a time in [max W,F(W)] and checking doubling gives a finite exact recursion for each fixed E, without a length cutoff. For t=0 enumerate all mass-three W with k=2..5, then degree a<m and m+k<F(W) force m in [a+1,F(W)-k-1]. For t=1 enumerate the lower multiset W of mass four and append final m in [max W+1,F(W)]. For t>=2 write p=v_(m-1); it lies in [ceil((t-1)/2),3]. Enumerate lower W of mass t+3-p strictly below m-1. If p>=2, doubling requires v_(m-2)>=1, so m=max W+2 and m-1<=F(W). If p=1 append m-1 in [max W+1,F(W)]. Then append the prescribed p copies at m-1 and t at m, and check all doubling conditions. Every case is exhaustive and disjoint. The lower mass is always positive.

## 4. Independent exact replay

[Python source](../sims/plrs_excess_three13.py) uses the Critic's sparse event recurrence, unbounded integer arithmetic and the above smaller cap. For each completed profile it checks Q through m+k and then B through 2m; for t=0 the allowed lengths already enforce the former. Exact local runs gave:

|t|E|max k|recursion nodes|full tested profiles|unwrapped pass|Brown-test pass|
|--:|--:|--:|--:|--:|--:|--:|
|0|3|5|56|2|2|1|
|1|5|19|9249|35166|3|0|
|2|7|16|6258|17421|0|0|
|3|9|17|36364|84892|0|0|
|4|11|18|44309|33491|0|0|
|5|13|19|241306|170424|0|0|
|6|15|21|321151|230222|0|0|
|7|17|23|2166305|1481093|0|0|

For t=0 the two unwrapped candidates have V=z^2+z^4+z^6, L=8 or 9. Only L=9 passes. The three t=1 survivors are (L,V exponent multiset) (11,(3,4,6,7,10)), (20,(3,6,9,12,19)), (21,(4,8,12,16,20)), all fail wrapped test.

For L=9 the reconstructed c vector is (1,0,3,0,3,0,3,1,2), nonterminal sum 11=L+2, and sum_i c_i 2^(9-i)=512. The root is exactly 2 because C increases on positive real z. Direct multiplication proves

    (1+z)[1-z^9+(1-z)(z^2+z^4+z^6)]
        =(1+z+z^2)(1-z^8),
    (1+z)(z^2+z^4+z^6)=(1+z+z^2)(z^2+z^5).
    
Thus B=(z^2+z^5)/(1-z^8), all coefficients nonnegative. Literal source startup begins 1,2,3,7,14,27,55,110,220,440,879,1759,3518,7035,14071,28142,56284; the first seventeen gaps are 0,0,1,0,0,1,0,0,0,0,1,0,0,1,0,0,0. Brown completeness is all-order, not a finite-test inference.

More generally, V=sum_(j=1)^e z^(jk), k>=2, m=(e+1)k, gives B=z^k(1-z^(ek))/[(1-z^(k+1))(1-z^((e+1)k))]. It is complete iff k+1 divides e (otherwise the coefficient at (e+1)k is -1). This recovers exactly the second AP family in the [Critic's earlier theorem](../../plrs-2l-minus-one/im-results/sparse-deficit-critic.md), not a new family.

## 5. Scope

This resolves the literal #4987 objective by an exact complete example, but its existence and the e=3 classification were already in internal work. The new theorem is the sharper uniform arbitrary-e terminal cap, which substantially shrinks the residual terminal-heavy searches for e=9,10 and all larger e. The independent enumeration uses a simpler all-length recursion than A18's optimized forced-late procedure. No new original solution count or end-to-end Lean claim. Independent review of the new slack lemma and source fidelity requested.

## 6. Kernel arithmetic and the excess-nine extension (2026-12-13)

[TerminalCap13.lean](../sims/TerminalCap13.lean) checks the linear window-charge inequalities, reflection bounds, final min/max cap (conditional on the prose convolution inequalities), and exact caps for e=2,3,9,10. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, --error=hasSorry, all eight axiom reports only propext, Quot.sound, and where used Classical.choice. The formal-series derivation and finite enumeration are not kernel formalized.

The [excess-nine exact replay](../sims/excess9-terminal-agent13.txt) completed all t=1..15, more than the new cap t<=13. Used A18's terminal-heavy search with only loop-cap change/comment compression. 17,625,505 absent-tail nodes; 71,332,146 fixed-tail nodes; 60 full tests; all negative by the finite test; zero passes. To reproduce using the original pinned A18 C++ source (blob 931d3c70bcad56f7e4254d93eeb647b355f1ef2a), compile g++ -O3 -std=c++17 and run with arguments 9 1 15 (or 9 1 13 to cover just the proved cap). Combining with A18's fixed-excess reduction, below-two and total-deficit computations, A120 and A45, this proves at author level that ordinary excess <=9 satisfies the 2L-1 completeness criterion at all roots and arbitrary terminal coefficient. Earlier dependencies retain their review status. Excess ten is not asserted yet.
