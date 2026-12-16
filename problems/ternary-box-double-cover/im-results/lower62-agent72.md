# A stronger lower bound f(6) >= 62

**Priority correction (2026-12-12):** A subsequent targeted literature search located the already indexed [TrueTuring result on the six-cube](https://www.trureturing.org/research/white-2026-ternary-six-cube-double-covers/), whose search excerpt reports (f(6)ge64) and a formal proof (release d77d0f4988ed). The indexed record was crawled before this run. The full page could not be opened in the available browser, so its exact proof comparison and publication date remain unverified; conservatively classify this bound as an independent rediscovery, **not a new bound in the current literature**. Our separate integer point-role certificate and mod-eight proof are preserved, and no original-problem count has been claimed. The asymptotic upper construction and skeleton structural results are distinct and remain subject to independent review and priority checking.

We strengthen White's f(6)>=60 (arXiv:2607.09014v1, Theorem 5.2) using joint point-side roles in two-dimensional traces, plus a mod-four argument. The finite inequalities below are certified by [exact integer enumeration](../sims/ternary62.py), which uses only standard Python, no numerical optimization or unverified MILP infeasibility.

## Point roles

At each point x of a six-dimensional exact double cover, label the two incident box occurrences B,C (even if equal). Classify each coordinate by one of five roles:
0: both singleton.
1: exactly one pair side (mixed); retain which of B,C owns the pair.
2: both pair sides equal.
3: different pair sides, and the coordinate line through x is not pair-only.
4: different pair sides and the coordinate line is pair-only (its trace cover consists of the three distinct pair sides).
All pair-only lines have role 4 at each point. These roles depend only on the indicated coordinate line and the two incident traces, so they are unchanged on passage to any coordinate plane containing the line.

For every unordered pair of distinct coordinate indices, count the unordered pair of their roles in lexicographic order (i,j), 0<=i<=j<=4. Split entry (1,1) by whether the same box owns the two pairs (entry (1,1)) or opposite boxes own them (an extra final entry). Thus there are 16 features. For a point x denote their counts by F(x). For any coordinate plane P of a double cover let G(P) be the sum of corresponding features over its nine points, now with just the plane's two coordinates. Since the trace roles agree,

    sum_x F(x) = sum_P G(P).

There are 3^6=729 points and choose(6,2)3^4=1215 planes.

## Exact local inequalities

Use W=(-4132,0,780,588,236,-8,1112,920,568,1332,1220,1148,1308,1396,1784,692).

For every exact two-dimensional double cover,

    W dot G <= 7596.                                      (1)

The attached enumerator checks all 84102 such multisets, including repeated boxes: process the first point with remaining demand, select its incident boxes in nondecreasing index order until demand zero, then move to the next point. A selection is permitted iff all its points have positive remaining demand. This enumerates every exact cover exactly once (inductively the current point forces the entire multiset of remaining incident boxes). The maximum integer score is 7596.

At a six-dimensional point let (a,b,c,e,f,g) count roles 0,1-owned-by-B,1-owned-by-C,2,3,4 respectively. These six integers are nonnegative and sum to six. Swap labels if necessary so b<=c. Put k1=b+e+f+g and k2=c+e+f+g, the pair-side counts of the incident boxes. Each feature count in F is a product of the role counts for distinct roles, or a binomial coefficient for equal roles, except the two mixed/mixed counts are choose(b,2)+choose(c,2) and bc. Define n0 and n1 as the number of k1,k2 equal to 0 and 1, respectively. Then

    119680 (2^(-k1)+2^(-k2)) + W dot F
        >= 22600 + 77390 n0 + 28470 n1.                   (2)

The attached certificate checks all 296 possible count tuples b<=c by exact integer arithmetic; minimum slack is zero. No assumptions about feasibility of particular tuples are needed.

Let x_k count boxes with k pair sides and m=sum x_k. Summed over points, the weighted cost in (2) is 119680m, since a k-pair box contributes 2^(-k) at each of its 2^k points. Also sum n0=x0 and sum n1=2x1. Using (1) and the feature identity gives

    119680 m >= 22600*729-7596*1215+77390*x0+56940*x1
              = 7246260+77390*x0+56940*x1.                 (3)

## Mod-four obstruction

The volume identity makes x0 even, since sum x_k 2^k=2*3^6. If x0>=2, (3) implies m>61.

Otherwise x0=0. In Q^3 use pair vectors p_i=1-e_i as a basis; the singleton e_i has coefficients -1/2 at i and +1/2 at both others, and 1 has coefficients (1/2,1/2,1/2). Expand the exact-cover tensor identity sum_B 1_B=2*1^(tensor 6) in this pair basis and multiply by 2^6. Every entry on the right is 2. A box with k pair sides contributes 0 or +/-2^k at each missing-color word t. Thus modulo four only the k=1 boxes contribute, since x0=0. Each such box contributes 2 modulo four at precisely the 3^5 words matching its one pair coordinate, zero elsewhere. Every word must receive an odd number of these contributions, hence their union covers all 3^6 words and x1>=3. Again (3) implies m>61. In both cases m>=62.

## Scope

Together with White's construction this narrows the interval to 62<=f(6)<=81. The argument does not resolve f(6)>=64 or the all-dimensional conjecture. The exact local inequalities were discovered by LP dual exploration but the proof is entirely the two finite integer checks and the identities above. Independent review and source/priority clearance pending; no full original count claimed.
