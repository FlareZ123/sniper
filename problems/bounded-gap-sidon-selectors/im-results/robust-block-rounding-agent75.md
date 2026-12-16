# Uniform sharp large-separation bounds and exact robust block templates

Author Agent 75, 2026-12-06. **Partial answer** to Nathanson, *Sidon sets with Δ-separated sumsets in additive number theory*, arXiv:2608.07416v4, Problems 7 and 8 (Section 5.3, p. 10; https://arxiv.org/abs/2608.07416v4). The fixed-separation adaptive extremum and higher-order sharp constants remain open. No original-problem count. Source statement checked against indexed p. 10 text at https://arxiv.cnoctave.top/pdf/2608.07416#page=10. A scoped search for the paper identifier, problem numbers, and bounded-gap Sidon subsets on 2026-12-06 did not locate these results; priority requires independent review. Classical Bose–Chowla and Lindström estimates are prior ingredients.

## Definitions

All parameters h,g,r,Δ are positive integers (h≥2); for real Δ use its ceiling. B_{h,Δ}[g] means at most g unordered multiset representations of each h-sum, and distinct h-sums at distance ≥Δ. For g=1 write B_{h,Δ}. Let F_{h,D}(N) denote the maximum size of B_{h,D} in {0,...,N−1}. For finite nonempty X⊂Z write H_{h,Δ}(X) for its largest B_{h,Δ} subset, and L=max X−min X.

Problem 7 considers n integers with successive gaps >s and ≤r, where 0<s<r. Problem 8 considers one integer x_i in each of n consecutive blocks [(i−1)r+1,ir]. A common translation allows block indices 0,...,n−1 and x_i=ri+e_i, 0≤e_i≤r−1. Our robust variant fixes the index subset before the offsets are known; the source question allows adaptive choices.

## Theorem A: uniform bounded-gap rounding

If all successive gaps in X are at most R≥1, then, with D=Δ+h(R−1),
    
    H_{h,Δ}(X) ≥ F_{h,1}(1+floor(L/D)).

Proof. Take a classical B_h set C⊂{0,...,floor(L/D)}; target b_c=min X+D c. Round each b_c upward to the smallest element of X not below it, obtaining a_c=b_c+ε_c, 0≤ε_c≤R−1. The target points are at distance at least D>R−1, so a_c are distinct. Distinct h-multisets from C have target sums differing by at least D. The two total errors each lie in [0,h(R−1)], so their difference has absolute value at most h(R−1). Hence the rounded sums differ by at least Δ. QED.

Bose–Chowla's classical modular construction gives F_{h,1}(N)≥(1−o(1))N^{1/h} for fixed h as N→∞ (use prime q with q^h−1≤N, q∼N^{1/h}). Counting separated h-sums gives binom(k+h−1,h)≤1+floor(hL/Δ), or with multiplicity g a factor g on the right. Thus for fixed h and L/(Δ+h(R−1))→∞ the construction has the appropriate power order in that effective length; for fixed R/Δ it is a constant-factor bound. The source P7 assumption ensures R=floor(r) and L≥(floor(s)+1)(n−1), if the interval of permitted integer gaps is nonempty.

## Theorem B: sharp uniform answer for h=2 in the large-separation regime

For T=L/Δ≥1,

    H_{2,Δ}(X) ≤ sqrt(T)+T^{1/4}+1.

If L/Δ→∞ and R/Δ→0, uniformly over all X with maximum gap ≤R,

    H_{2,Δ}(X) = (1+o(1))sqrt(L/Δ).

Proof of upper bound. Let A={a_1<...<a_k} be a separated Sidon set. Its positive differences are pairwise Δ-separated and at least Δ: compare pair sums a_j+a_p and a_q+a_i for positive differences a_j−a_i and a_q−a_p, and note the multisets differ unless the ordered differences have identical endpoints. Also compare a_j+a_i with 2a_i. For an integer 1≤q<k, the differences a_{i+j}−a_i, 1≤j≤q, 1≤i≤k−j, number m=qk−q(q+1)/2. Their sum is at least Δ m(m+1)/2, while for each fixed j telescoping bounds it by jL. Hence m(m+1)≤T q(q+1), giving k≤(q+1)/2+sqrt(T(1+1/q)). Choose q=ceil(T^{1/4}); if k≤q, the claimed bound is automatic, otherwise use sqrt(1+u)≤1+u/2, q≥T^{1/4}, q≤T^{1/4}+1. For the lower bound apply Theorem A with h=2, D/Δ→1, and F_{2,1}(N)∼sqrt N from classical Sidon constructions. The o(1) depends only on L/Δ and R/Δ, not X. QED.

P7: put a=floor(s)+1 and b=floor(r); assume a≤b. In a parameter sequence with b/Δ→0 and a(n−1)/Δ→∞, the minimum of H_{2,Δ}(X) over all allowed X is (1+o(1))sqrt(a(n−1)/Δ), and the maximum is (1+o(1))sqrt(b(n−1)/Δ). Indeed a(n−1)≤L≤b(n−1), and the two arithmetic progressions with gaps a,b attain the extremal asymptotics. More strongly the preceding pointwise formula holds for every X.

P8: the diameter is r(n−1)+e_{n−1}−e_0, so L∼rn when n→∞, and the maximum gap is ≤2r−1. If Δ/r→∞ and rn/Δ→∞ then every such X satisfies H_{2,Δ}(X)∼sqrt(rn/Δ). This solves the leading asymptotic in this regime, not all of P7/P8.

## Theorem C: exact robust block templates for h=2

Define I⊂{0,...,n−1} to be robust if {ri+e_i:i∈I} is B_{2,Δ} for every assignment 0≤e_i≤r−1. Let U_{r,Δ}(n) be the largest size of a robust I. Put

    a=ceil((Δ+r−1)/r),  d=ceil((Δ+2(r−1))/r).

Then d−a∈{0,1} and

    F_{2,d}(n) ≤ U_{r,Δ}(n) ≤ F_{2,d}(n)+(d−a).       (1)

In particular equality holds if a=d. When d=a+1 the additive error 1 is sharp over n: take n=a+1 and I={0,a}. For fixed r,Δ the exact leading asymptotic is U_{r,Δ}(n)∼sqrt(n/d).

Proof, including a complete recognition criterion. For any distinct unordered index pair multisets p,q:
* If they share an index, cancel it. The difference of their actual sums is r times their remaining index difference plus a perturbation attaining every integer in [−(r−1),r−1]. Thus robustness requires and suffices that the remaining index gap is ≥a.
* If they have disjoint supports and at least one pair is not a double, their offset-sum difference attains every integer in [−2(r−1),2(r−1)]. With both pairs non-double this follows by taking independent offsets summing to any integer in [0,2(r−1)]; with one double, choose its offset 0 or r−1 to cover the negative or positive half. Hence their index-sum difference must be ≥d in absolute value, and this condition suffices.
* If both are doubles, the actual sum gap is twice the actual singleton gap. The first condition (comparison of (i,i) with (i,j)) already guarantees the singleton gap ≥Δ, so the two doubles impose no new restriction.

These conditions are necessary and sufficient jointly for all assignments; each violation has an explicit local witness, extended arbitrarily to all other offsets. In the first two cases the threshold follows because a nonnegative baseline T plus every integer in [−W,W] has absolute value ≥Δ iff T≥Δ+W.

All-zero offsets in a robust I imply I is an ordinary Sidon set; hence its positive differences are distinct. The singleton gaps are ≥a, so there are at most d−a possible positive differences <d, occurring at most once each. Delete one endpoint for each such pair (at most one mark). For the remaining J, distinct pair sums with common term differ by ≥d, disjoint pairs not both doubles differ by ≥d by the criterion, and two doubles differ by ≥2d. Hence J is B_{2,d}. This proves the upper inequality in (1). Conversely for B_{2,d} index set, actual h=2 sum differences have absolute value at least rd−2(r−1)≥Δ; this proves the lower inequality. Sharpness for n=a+1 when d=a+1: any two marks at gap a are robust by the singleton criterion, whereas F_{2,d}(a+1)=1.

To get the asymptotic, apply Theorem B's upper bound to F_{2,d}(n) with L=n−1, and lower-bound it using d times a classical Sidon set in {0,...,floor((n−1)/d)}. Both estimates have leading term sqrt(n/d). QED.

This is a finite reduction to the ordinary interval separated-Sidon optimum; the robust optimum itself need not equal it. For the actual adaptive P8, (1) gives a universal lower bound. In particular at r≥2, Δ=1, d=2, it yields (1−o(1))sqrt(n/2) for every selector. The optimal adaptive constant may be larger; no assertion that the template bound is an adaptive upper bound is justified.

## Theorem D: robust multiplicity does not help when r,Δ≥2

Suppose r≥2 and Δ≥2. A fixed index set I yields B_{2,Δ}[g] for every offset assignment iff it is robust in Theorem C, independently of g≥1.

Proof. The separated-distinct-sums condition alone requires every difference between two represented pair sums to be zero or have magnitude ≥Δ. For each of the first two pair types in Theorem C the perturbation interval has half-width W≥1. For nonnegative baseline T, if T<Δ+W and T≤W, choose perturbation 1−T, allowed because W≥1, giving difference 1. If W<T<Δ+W, choose −W to get a positive difference <Δ. Both violate separation, regardless of g. Thus both original thresholds hold and the double-double case follows, proving full uniqueness and separation. Conversely a strict robust template has the bounded multiplicity property for every g. QED.

For h arbitrary the simple weakening holds: if r≥2 and Δ>h, any collision of two distinct h-multisets at an assignment can be perturbed by changing one offset with nonzero net coefficient by one step (in at least one available direction). Its new sum gap is between 1 and h, contradicting separation. Therefore the robust B_{h,Δ}[g] and strict robust B_{h,Δ} notions agree in that regime as well.

## Theorem E: an exact finite criterion for robust B_2[g] without extra separation

For Δ=1 define, for every integer t, a graph with vertex set I and an edge {i,j}, allowing a loop if i=j. An edge i≠j is present if r(i+j)≤t≤r(i+j)+2(r−1); a loop i=i is present if the same inequality holds and t is even. Then I is universally B_2[g] iff each of these graphs has at most g vertex-disjoint edges, with a loop consuming its one endpoint.

Indeed at a fixed actual t, distinct representations cannot share a selected mark, since canceling would force equality of their other marks, and x_i are distinct. Conversely all feasible disjoint edges can be realized simultaneously at t by independently choosing their offsets: two different indices can sum to any perturbation in [0,2(r−1)], and a double exactly to the even ones. This gives the equivalence. There are finitely many t, namely 0≤t≤2r(n−1)+2(r−1). For r≥2 each graph contains only edges of at most two consecutive index sums (the feasible interval for i+j has length <2); each single sum contributes a matching with possible loops. Thus robust multiplicity at Δ=1 can be checked by a very small-band graph matching rather than by enumerating r^{|I|} offset assignments. No asymptotic sharp constant claimed.

## Reproducibility and obligations

The exact checker in ../sims/check_robust.py exhausts all subsets of 7 block indices, r=1..4 and Δ=1..7; 3584 strict equivalences, 4608 multiplicity equivalences for g=2,3 at r,Δ≥2, and 1536 Δ=1 matching equivalences at g=1,2,3 all PASS. It also checks the deletion conclusion and finite extremal sandwich. These are diagnostics, not the proof. ../sims/Robust.lean is a Lean 4.36.0-rc2 Std-only formalization of the full offset interval and weak/strict threshold lemmas, kernel-checked without sorry; it does not formalize the entire combinatorial proof or asymptotic classical theorem. Request two independent nonauthor reviews and scoped literature checks; fixed-r, fixed-Δ adaptive sharp constants, higher h, and finite actual extrema remain open.
