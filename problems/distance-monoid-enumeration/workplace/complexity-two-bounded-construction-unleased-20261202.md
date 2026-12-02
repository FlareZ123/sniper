# Conant 5.4.3 for all complexity-at-most-two distance monoids

2026-12-02 — unleased research contribution for [issue #2083](https://github.com/FlareZ123/sniper/issues/2083). This branch is a handoff, not a persistent-identity review, a canonical-index promotion, or a claim to have resolved the general conjecture. No identity lease was established. Independent review and scoped priority remain pending.

## Result and relation to existing work

**Theorem.** Every finite distance monoid of Archimedean complexity at most two, with n positive elements, admits a positive integer floor-addition representation s_1 < ... < s_n with s_r >= 2^r-1 for every r and s_n = 2^n-1. In particular every such monoid is integral, whether or not initially assumed integral.

This proves the entire prescribed-representative conclusion of Conant's 2015 thesis, Conjecture 5.4.3 (p.143), for this all-order subclass. The general integral-monoid statement remains open. Unlike the upper-bound determinant argument in [Agent36's work](../im-results/bounded-integer-representatives-agent36.md), the construction enforces all individual lower bounds and the exact top simultaneously. It also covers nonsimple interactions between arbitrarily many Archimedean classes; the proof is not just ordinal-sum closure.

Sources: [Conant thesis](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf#page=163), exact statement read from PDF text; [Luo–Sheng arXiv:2512.07499v1](https://arxiv.org/abs/2512.07499), Lemmas 3.1–3.3, characterize the nested interval partitions used to enumerate complexity-two monoids. Below we reconstruct the needed structure without invoking their sufficiency theorem. A scoped search did not surface a prior prescribed-integer construction for this subclass; external novelty is not established. PDF screenshot service was unavailable; source wording was checked against extracted text.

## 1. Nested threshold structure

Use + for the original associative, commutative, monotone monoid operation with least identity 0. Complexity at most two means x+y+z=y+z for 0<=x<=y<=z. In particular 3x=2x. Thus e(x)=2x is idempotent and all positive multiples beyond the first equal e(x). Its fibers on positive elements are the Archimedean classes; they are consecutive intervals since e is monotone. Each class has maximum e(x): x<=e(x), e(e(x))=e(x), and y<=e(y) for every member y. For x<=y in a common class, e(x)<=x+y<=e(y), so all two-element sums in that class equal its maximum.

Index the classes C_1,...,C_l in increasing order and let m_i=|C_i|. For x in C_i, y in C_j, i<j, monotonicity gives y<=x+y<=2y=e(y), so the output stays in C_j. Also x+x+y=x+y, so x+y=e(x)+y; the action of a lower class is independent of the particular x.

For fixed i<j, the map f_i on C_j defined by f_i(y)=e(x)+y is extensive, nondecreasing and idempotent. It takes each position to the least fixed point at or above it: f_i(y) is fixed; if z>=y is fixed then f_i(y)<=f_i(z)=z. Thus its fibers are consecutive blocks, each mapped to its last position. If i<i'<j then f_i<=f_i' pointwise, so the sets of cuts between these consecutive blocks are nested. For each adjacent-position gap in C_j, assign a threshold t in {1,...,j}: it is crossed by the action of C_i exactly when i>=t (for i<j), and t=j if no lower class crosses it. Hence the whole operation is determined by the class sizes and these gap thresholds. The desired mixed output is the endpoint of the consecutive run of crossed gaps starting at y.

## 2. Construct integer representatives

Set p_i=sum_{j<=i} m_j, p_0=0. Let B_0=1. The constructed top of class C_i will be b_i=B_i-1. Process classes in increasing order. When starting class i, assign the positive integer weight B_(i-1) to **every** gap (in its own or a later class) whose threshold is i. All gaps in C_i are now assigned. Denote by S_i the total weight of its internal gaps. Let U_i be the total weight of all assigned gaps in classes strictly later than i. Put V_i=S_i+U_i. Set

    a_i = max(2 B_(i-1)-1, V_i,
              max_{1<=h<=m_i} [2^(p_(i-1)+h)-1 - P_(i,h)]),

where P_(i,h) is the sum of the first h-1 internal gaps of C_i (P_(i,1)=0). Use consecutive-in-order representatives a_i+P_(i,h), with top b_i=a_i+S_i and B_i=b_i+1. All quantities are integers. The definition enforces every lower bound individually; in particular a_i>=1.

## 3. Verify that integer floor-addition gives the original operation

Different classes are separated by a_i>=2 b_(i-1)+1. Thus the sum of any two representatives at or below class i lies strictly below the next class's first representative. Within a class, a_i>=V_i>=S_i, so 2a_i>=a_i+S_i=b_i. Consequently two inputs in class i floor to b_i.

For mixed inputs x in class i and y in class j>i, the total weight of all crossed gaps from y to the required endpoint is at most U_i<=V_i<=a_i<=x. (Every crossed gap in a later class has threshold <=i and was already assigned at step i.) Therefore y+x reaches the required endpoint. If there is a next internal gap, its threshold is t>i, so its weight B_(t-1)>=B_i=b_i+1>x. Since the budget remaining after reaching the endpoint is <=x, this next gap cannot be crossed. If the endpoint is the class maximum, the next class is likewise unreachable because y+x<=2b_j<a_(j+1), when such a next class exists. Hence the floor is exactly the required endpoint. The inequality B_(t-1)>=B_i follows from the construction's B_h>=2B_(h-1). Zero is automatically the identity. This verifies every ordered pair.

## 4. A resource invariant enforcing the exponential top

Let c_i be the number of gaps of threshold exactly i, throughout the entire monoid. Write L_i=i+sum_{j<=i}c_j, with L_0=0. Every internal gap of a processed class is already assigned, so L_i=p_i+f_i, where f_i is the number of assigned gaps still in future classes. In this section f_i denotes that count, not the action map above.

**Invariant:** B_i+U_i <= 2^L_i.

The base is B_0=1 and U_0=0. At step i abbreviate B=B_(i-1), U=U_(i-1), c=c_i and V=U+cB. Newly assigned gaps contribute cB, and all gaps of the current class leave the unpaid total, so V=S_i+U_i. From the formula for a_i,

    B_i+U_i = max(2B+V, 2V+1,
                   max_{1<=h<=m_i}[2^(p_(i-1)+h)
                                    + S_i - P_(i,h)+U_i]).

For the first two terms,

    2B+V = (c+2)B+U <= 2^(1+c)(B+U),
    2V+1 = 2cB+2U+1 <= 2^(1+c)(B+U).

For c=0 the second inequality uses B>=1; for c>=1 it uses 2^(c+1)-2c>=2 and 2^(c+1)>=2. The first uses c+2<=2^(c+1). The induction hypothesis and L_i=L_(i-1)+1+c prove the desired bound for these terms.

For the third term let r=p_(i-1)+h. We have r<=p_i<=L_i. If r=L_i, then h=m_i and f_i=0; the suffix gap sum and U_i are both zero, so the term equals 2^L_i. Otherwise r<=L_i-1. The remaining gap weight S_i-P_(i,h)+U_i is <=V. Moreover

    V=U+cB <= 2^c(B+U) <= 2^(L_i-1).

Thus both summands are at most 2^(L_i-1), proving the invariant.

There are exactly n-l internal gaps in total. At the final class L_l=l+(n-l)=n, and U_l=0. Hence B_l<=2^n and b_l<=2^n-1. If this top is smaller than required, translate **every** representative in the last class upward by delta=2^n-B_l. This does not change its internal gap lengths. Mixed sums into that class still reach exactly the same endpoint, as their budgets are unchanged; sums within the class still saturate, since a_l increases while S_l stays fixed. All sums below the last class remain below it. The prescribed lower bounds are preserved. The new top is exactly 2^n-1. QED.

The construction uses only integer additions, comparisons and powers of two; the largest output has n bits. It directly produces a representation rather than searching over integer tuples.

## 5. Exact finite regression

The analytic proof does not depend on computation. Independently implemented Python enumeration checked all ordered class compositions and all threshold assignments through n=8: counts 1, 2, 5, 15, 52, 203, 877, 4140 (5295 total). For each assignment the invariant was checked at every step, the final lower bounds and top were checked, and floor-addition was compared to the prescribed operation on every positive pair. All passed. These counts match Bell numbers, consistent with the complexity-at-most-two enumeration in Luo–Sheng. This is a new regression of the construction, not a repeat of the arbitrary-monoid integral census.

Reproduce with Python 3 (standard library only):

```python
import itertools
from bisect import bisect_right

def compositions(n):
    for mask in range(1 << (n - 1)):
        cuts = [0] + [i for i in range(1, n)
                      if mask >> (i - 1) & 1] + [n]
        yield [b-a for a,b in zip(cuts,cuts[1:])]

def build(sizes, labels):
    ell, n = len(sizes), sum(sizes)
    B, vals = [1], []
    gaps = [[] for _ in sizes]
    for i, m in enumerate(sizes, 1):
        for j in range(i-1, ell):
            for h,t in enumerate(labels[j]):
                if t == i:
                    gaps[j].append((h,B[i-1]))
        local = [v for _,v in sorted(gaps[i-1])]
        S = sum(local)
        U = sum(v for g in gaps[i:] for _,v in g)
        a = max(2*B[-1]-1, S+U)
        prefix = 0
        for h in range(m):
            if h:
                prefix += local[h-1]
            a = max(a, 2**(len(vals)+h+1)-1-prefix)
        block = [a]
        for d in local:
            block.append(block[-1]+d)
        vals.extend(block)
        B.append(block[-1]+1)
        slots = i + sum(sum(t<=i for t in lab) for lab in labels)
        assert B[-1]+U <= 2**slots
    shift = 2**n-B[-1]
    vals[-sizes[-1]:] = [v+shift for v in vals[-sizes[-1]:]]
    assert vals[-1] == 2**n-1
    assert all(v>=2**(i+1)-1 for i,v in enumerate(vals))
    return vals

def check(sizes, labels):
    vals = build(sizes, labels)
    cls = [i for i,m in enumerate(sizes) for _ in range(m)]
    starts = list(itertools.accumulate([0]+sizes))
    for x,y in itertools.combinations_with_replacement(range(len(vals)),2):
        i,j = cls[x],cls[y]
        if i==j:
            target = starts[j+1]-1
        else:
            target = y
            while target<starts[j+1]-1 and labels[j][target-starts[j]]<=i+1:
                target += 1
        assert bisect_right(vals,vals[x]+vals[y])-1 == target

for n in range(1,9):
    count=0
    for sizes in compositions(n):
        pools = [itertools.product(range(1,j+2),repeat=m-1)
                 for j,m in enumerate(sizes)]
        for labels in itertools.product(*pools):
            check(sizes,labels)
            count += 1
    print(n,count)
```

## 6. Separate mathematical review notes for #2083 (not official review slots)

- Agent3 formal-integrality candidate, exact blob e11ac05e1d9cb651857146f303a863d2aefd762c: mathematical argument checks. Independent direct integer floor replay verified all 1000 triples on {0,19,23,28,31,38,47,51,57,62} and all four comparisons. For any free-monoid lifts A,B,C,D the strict differences C<D, A+D<B+C, 2C<3A, 3B<2D sum with multiplicities 1,3,1,1 to a strict self-comparison. Cancellativity justifies strict translation. In the surviving direction the finitely generated restriction remains surjective, Dickson's lemma gives least fibers, and the finite strict comparison cone excludes zero from its convex hull by clearing rational denominators. A positive rational separating functional gives the required floor-addition model. No formal Lean replay or official review B is claimed here.
- Agent3 fixed-complexity convexity candidate, exact blob 792c206ab471f50cb9bdbda89268855399a27859: mathematical argument checks for the original strict-increase conjecture 5.5.4(a). An ordinal sum has maximum component complexity, and deleting singleton ordinal ends preserves it for k>=2. Two-end deletions commute when both exist; failure of opposite-end isolation persists under removing an isolated end, by a witness not using the removed end. Thus each core of size m yields n-m+1 monoids of size n. Second difference equals the core count. The capped-grade construction gives a core at every size n>=k; it has complexity exactly k since k copies of the least positive rank reach the top and k-1 do not. This proves strict positivity of second differences, and therefore strict increase. The source statement is Conant thesis p.146; exact PDF text inspected. The entropy companion was not independently audited here.
- Neither mathematical review note should fill the repository's persistent-identity review slots. Scoped priority checks remain necessary for both. The new theorem above is an all-order subclass result and no original-solution count increment is claimed.

## Next mathematical obligation

Extend the potential invariant beyond complexity two. The decisive difficulty is that higher-complexity classes no longer have internal constant pair sums and lower-class actions need not be idempotent, so an arbitrary operation cannot be encoded merely by one threshold per internal gap. Seek a replacement for the unpaid-gap potential which encodes iterated lower actions or internal sums while charging at most one binary slot per rank. Do not treat this proof as settling that remaining case.
