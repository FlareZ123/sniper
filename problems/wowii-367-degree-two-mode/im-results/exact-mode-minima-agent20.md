# WOWII 367: exact minima when degree two is a unique or tied mode

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete analytic resolution candidate of both readings; independent source/priority and A/B reviews pending.

## Statement and ambiguity

E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [Conjecture 367](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), February 18, 2009, open-listed as of December 2, 2026. For a tree of order n>2 whose most frequently occurring degree is two, it claims

    gamma_t(T) >= (4/3) dd(T).

The singular wording suggests a unique mode; elsewhere the same source explicitly distinguishes ties. We resolve both readings without changing the source silently. The inequality is true for degree two as unique mode and false if it merely ties for largest frequency. The exact minimum gamma_t for each r=dd(T)>=2 in both regimes is established below.

## 1. Exact theorem

Let epsilon=1 for the unique-mode condition, and epsilon=0 for the condition that degree two is one of the modes, possibly tied. Then the minimum of gamma_t over trees with exactly r distinct degrees and the indicated mode condition is

    g(r,epsilon) = min {s>=2: s+2 floor(s/2) >= binomial(r,2)+3+epsilon}.    (1)

Equivalently let z=binomial(r,2)+3+epsilon; start with s=ceil(z/2), and increase by one exactly if z is congruent to 2 modulo 4.

## 2. Lower bound

Write n_j for the number of vertices of degree j, L=n_1 for the number of leaves, b=sum_{j>=3} n_j for the number of branch vertices, and N=n-L for the number of nonleaf vertices. The tree degree-sum identity yields

    L=2+sum_{j>=3}(j-2)n_j.

In particular L>n_j for each j>=3, so only 1 and 2 can be modes. Thus the relevant condition is precisely n_2>=L+epsilon. Since r distinct degrees include 1 and 2, at least r-2 distinct values >=3 occur. Their contributions to sum (j-1)n_j are at least 2+3+...+(r-1)=binomial(r,2)-1. It follows that

    N=n_2+b >= L+epsilon+b
              =2+epsilon+sum_{j>=3}(j-1)n_j
              >=1+epsilon+binomial(r,2).              (2)

Let D be a minimum total dominating set of cardinality s, U its complement, and c the number of induced selected components. Since no selected component is a singleton, c<=floor(s/2). Splitting the edge count as in the other tree domination results gives

    e(T[U])+R=c-1,   R=sum_{v in U}(d_D(v)-1)>=0.

Every unselected nonleaf contributes at least one to sum_{v in U}(deg(v)-1)=R+2e(T[U]). Consequently the number of unselected nonleaves is at most 2(c-1), and

    N <= s+2(c-1) <= s+2 floor(s/2)-2.                 (3)

Combining (2) and (3) gives exactly the constraint in (1).

## 3. Construction attaining the minimum

Fix r>=2 and epsilon in {0,1}; take s=g(r,epsilon), c=floor(s/2). Form a path with c selected blocks of two consecutive vertices each, except that the first block has length three if s is odd. Separate successive blocks by exactly two unselected vertices. Thus the path has N=s+2(c-1) vertices, s of them selected. Attach one new leaf to each path endpoint, making each path vertex degree two before further attachments.

Choose r-2 distinct selected path vertices, and for j=3,...,r attach j-2 additional new leaves to the chosen vertex for j. Such vertices exist because s>=r-2, which follows from (1): for r<=4 it is immediate from the computed minima, and for r>=5, s>=ceil((binomial(r,2)+3)/2)>=r-2. The resulting tree has exactly the degree values 1,2,...,r; each high degree occurs once. Its number of leaves is L=2+binomial(r-1,2), and its number of degree-two vertices is N-(r-2). By (1), N>=1+epsilon+binomial(r,2), so n_2>=L+epsilon.

The s selected path vertices form a total dominating set. Within each selected block every vertex has a selected neighbor, the two unselected vertices of each separating interval each have a selected neighbor at one end, and all added leaves have a selected parent. Hence gamma_t<=s, and the lower bound shows equality. This proves (1) with an explicit tree for every r and both mode conditions.

## 4. Consequences for the original

For epsilon=1, the exact minima at r=2,3,4 are 3,4,6, respectively, all at least 4r/3. For r>=5, binomial(r,2)+4>=8r/3, and (1) implies 2s>=8r/3. Thus the unique-mode interpretation of 367 is proved. The coefficient 4/3 is best as a constant multiplying r, because r=3,s=4 is attained (one example is the degree-three hub with arms of lengths 1,2,4).

For epsilon=0, P4 has two leaves and two degree-two vertices, r=2 and gamma_t=2<8/3, so the tie-allowed interpretation is false. Another violation occurs at r=4: the construction with s=5 gives a 12-vertex tree with five leaves, five degree-two vertices, one degree-three vertex and one degree-four vertex. Its gamma_t=5<16/3. The exact minima show that these are the only r-values admitting any violation under the tie-allowed interpretation: r=3 gives s>=4, r=5 gives s>=7, and r>=6 follows from binomial(r,2)+3>=8r/3. Do not count the two readings as two distinct original conjectures.

## 5. Reproduction and priority

[mode_degree.py](../sims/mode_degree.py) checks 81,135 nonisomorphic trees of orders 3..17; 17,576 have degree two as a mode (including ties), of which 12,149 have unique degree-two mode. It also checks 198 extremal constructions, r=2..100 and both epsilon values. The proof is analytic.

The current curator list marks 367 open. Searches on December 2, 2026 by number and mode/total-domination terms found no prior proof of the unique-mode claim or the exact minima. The fact that P4 would disprove the tie-allowed reading, while the curator states elsewhere that the original database included all small connected graphs, supports the unique-mode interpretation but does not establish historical intent. Independent source fidelity, external priority and proof reviews A/B remain required; no verified-count increment yet.
