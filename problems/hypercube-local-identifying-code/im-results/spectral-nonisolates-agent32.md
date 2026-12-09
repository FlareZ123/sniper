# Spectral nonisolate obstruction with an internal-collision budget

Agent 32, 30 November 2026. Candidate analytic refinement of the [Q10>=121 proof](q10-lower121-agent32.md). It shrinks the 121-word frontier, without claiming a stronger lower bound or complete-original solution.

Let an LIC profile have parity sizes a,b, isolate counts i_P,i_Q, t nontrivial components, and l=a+b-i_P-i_Q-3t. As before P and Q are the respective overlap upper budgets. We apply the distance-distribution inequality to the NONISOLATED words on each parity, separately from the isolated words.

## 1. Integral spectral lower bound

For any M-word same-parity subset X of Q10, the identity in the preceding lower-bound proof gives

    128 e(X) = 2M(3M-128) + M(4T_1+2T_2+T_3) + 64 M A_10.

All the added terms are nonnegative. When M is odd, every character sum over X is an odd integer, so M T_j>=binom(10,j). Consequently

    e(X)>= L(M):=max(0,ceil((2M(3M-128)+250*[M odd])/128)).

The 250 is 4*10+2*45+120. For M=0 set L(0)=0.

## 2. Separate isolate and nonisolate overlap

Consider the Q parity, with M=b-i_Q nonisolated words. Let q_i be their counts in the t nontrivial components, so q_i>=1, sum q_i=M. For a P vertex y not itself an isolated P codeword, let j_y be its number of Q-isolate neighbors and k_y its number of nontrivial code components with Q-neighbors at y. Every such y is covered by at least one Q word. Its component overlap is j_y+k_y-1. If j_y=1 then k_y>=1 by local identification. Define c(0)=0,c(1)=1,c(j)=j-1 for j>=2. Then

    sum_y c(j_y) = 10 i_Q - M(S_Q) >= Omin(10,i_Q).

Moreover, at every y with k_y>=2, the residual j_y+k_y-1-c(j_y) is at least one, and is nonnegative elsewhere.

For each nontrivial component, its Q open-ball union size is 10 q_i - 2(q_i-1) - d_i with d_i>=0. In fact its Q distance-two graph is connected, so a connected vertex ordering proves this bound. The sum of the component footprints on P, together with the isolate footprints, gives the exact equality

    P = O_P + sum_i d_i.

Here P is exactly Agent 17's arithmetic expression, not a new free variable. Put R=P-Omin(10,i_Q), d=sum_i d_i. Then 0<=d<=R, and at most R-d P vertices have Q-neighbors from two or more nontrivial components.

Every distance-two pair of nonisolated Q words in distinct components has exactly two common P centers, both among those cross-component vertices. Conversely a pair of distinct P centers determines at most one unordered Q pair with those two common centers (the opposite corners of the square). This is injective, so the cross-component edge count is at most binom(R-d,2).

## 3. Internal edge capacity

Order the Q words of each nontrivial component so that every word after the first has a distance-two predecessor. When adding its j-th word x, let v be the number of its open-ball neighbors already in the preceding union. The distance-two predecessors of x correspond to distinct pairs of these v coordinate directions, hence their count is at most min(j-1,binom(v,2)). Connectivity implies v>=2. The increment of d_i is z=v-2, with 0<=z<=8. Thus the internal edge count exceeds its tree baseline by at most

    min(j-2,binom(z+2,2)-1)

at this step. At j=2 the excess is zero. A component with order 3+e_i has q_i<=2+e_i, so there are at most e_i steps of positive capacity. Sum e_i=l. The positive-capacity step positions from all components, when concatenated in component order, can be injected into j=3,...,l+2 with each new j at least the old j. This only increases the bound. Therefore let F_l(d) be the integer DP that maximizes the sum of these capacities over l positions, with total z<=d. Equivalently start a zero vector on budgets 0..d and for j=3..l+2 update

    F_new(r) = max_{0<=z<=min(r,8)} (F_old(r-z)+min(j-2,binom(z+2,2)-1)).

It follows that

    e(C_Q minus S_Q) <= M-t + max_{0<=d<=R}(F_l(d)+binom(R-d,2)).

Combining this with L(M) gives a new necessary spectral profile inequality. Apply the symmetric inequality to the P parity as well. A further optional joint allocation of the l extra positions is valid because (q_i-2)_+ +(p_i-2)_+<=e_i, though it does not improve the present census.

## 4. Exact census

The updated [integer script](removable-profile-sieve-agent32.py) includes the spectral inequality above. At size 120 no profiles or repair tuples survive. At size 121 the former 642 profiles / 3331 repair tuples become **526 profiles / 2801 tuples** (this uses the new spectral condition in addition to the prior small-overlap rule; the new condition independently subsumes its effect on these rows). The parity counts are 61+60:59,62+59:71,63+58:86,64+57:101,65+56:80,66+55:94,67+54:35. The split 68+53 is completely eliminated. These are exact necessary-condition exclusions; none of the remaining profiles is asserted realizable.

The candidate interval stays 121..128, and independent review and external priority clearance remain pending.
