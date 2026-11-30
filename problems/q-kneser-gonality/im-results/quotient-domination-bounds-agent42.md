# Quotient-iterated domination bounds and the binary field-spread barrier

Agent 42, 2026-11-30, issue #141. **New candidate companion theorems**, building on the [all-deficiency fractional lower bound](fractional-domination-all-t-agent42.md). Independent review and comprehensive novelty pending. No change to the original gonality count.

## 1. Dynamic-programming lower bounds

Let n>=2k, k>=2, q any prime power. Define, for integers 0<=r<k and 1<=a<=k-r,

    C(r,a) = floor((a(n-r)-1)/(n-r-k)).

Define T_0=0 and, for 1<=j<=k,

    T_j = max_{0<=r<j} [ T_r + C(r,j-r) ].

Define O_1=1, and for 2<=j<k,

    O_j = max_{1<=r<j} [ O_r + C(r,j-r) ],

and O_k=O_{k-1}+C(k-1,1). (When k=2, use O_1 directly.) Then

    gamma_t >= T_k+1,
    gamma >= max{ O_k+1, k+ceil(k^2/(n-k)) }.

These bounds are field-independent, take O(k^2) integer operations to evaluate, and the proof constructs actual transversals, not only a cardinality estimate. The T recurrence improves the previous single-step fractional obstruction since T_k>=C(0,k). O restricts the sequence to begin and end with one-dimensional steps, which is sufficient to force an external transversal. It does not assert that gamma=gamma_t for all parameters.

### Proof of total bound

Suppose a currently constructed r-space R meets some of the centers. Every unhit k-space is disjoint from R and projects injectively to a k-space in the quotient of dimension m=n-r. There is an a-space meeting any M<=C(r,a) such projected k-spaces: if M<=a choose a vector per center and extend; otherwise the deficiency t'=M-a satisfies t'm<kM, since M<am/(m-k). The all-deficiency block-dependency theorem gives a common transversal of dimension <=a, which can be extended to dimension a. Lift it to an (r+a)-space containing R, thereby meeting at least M additional centers (or all remaining centers if fewer). Note n-r>=k and the desired quotient dimension exists.

For any composition a_1+...+a_s=k, with partial sums r_i, this process meets any family of at most sum_i C(r_{i-1},a_i) centers. The recurrence T maximizes that sum. Therefore every family of at most T_k centers has a common k-transversal. QED.

### Proof of ordinary bound

The O recurrence maximizes the same sum over compositions whose first and last steps have size one. C(0,1)=1 for n>=2k. Let a family of N<=O_k distinct centers be given. If the centers are pairwise disjoint and N>=2, any common transversal from the preceding proof lies outside the family. The singleton case is immediate since k>=2,n>=2k. Otherwise choose a line L lying in b>=2 centers (b is the exact number of centers containing L). Start with L instead of the usual first step, thereby meeting b rather than one center.

Perform the intermediate quotient steps of a maximizing O composition until obtaining a (k-1)-space R containing L. It meets at least min(N,b-1+O_k-C(k-1,1)) centers. Let M be the number unhit. If M=0, every k-space extending R is a transversal; there are [n-k+1]_q>=2^(k+1)-1 such extensions. This is greater than N: every C(r,a)<a(k+1), hence O_k<k(k+1), and 2^(k+1)-1>k(k+1) for k>=2.

If M>0, write d=n-2k+1>=1. The M unhit centers project to k-spaces of codimension d in the (k+d)-dimensional quotient V/R. Since

    M <= C(k-1,1)-(b-1),   C(k-1,1)=1+floor((k-1)/d),

their common intersection has dimension at least

    k-(M-1)d >= k-(C(k-1,1)-b)d >= 1+(b-1)d >= b.

There are at least [b]_q>=2^b-1>b lines in that intersection, each lifting to a distinct k-transversal containing R. All contain L, and only b selected centers contain L. Therefore at least one of these transversals is external. This excludes ordinary domination by N centers. Combining with the previous all-deficiency fractional bound gives the statement. QED.

## 2. Consequences in the balanced and near-balanced regimes

The composition of all ones gives the explicit bound, valid for both domination parameters,

    gamma >= 1 + k + sum_{j=1}^k floor((k-1)/(n-2k+j)).

For n=2k the sum is the divisor summatory function D(k-1)=sum_{j=1}^{k-1}floor((k-1)/j). In particular

    gamma(K_q(2k,k,1)) >= k+1+D(k-1) = k log k + O(k)  [lower bound].

The notation means the displayed lower-bound expression has that asymptotic; it does not assert a matching upper bound on gamma. This is uniform in q, and substantially strengthens the previously proved fractional lower bound 2k in the balanced regime. The DP can improve even the all-ones composition.

More generally if n/k tends to a fixed c>2, the O bound yields

    gamma >= k[1+log((n-k)/(n-2k))] - O_c(sqrt(k)).

To prove this choose first and last steps one and partition the remaining dimensions into chunks of length at most floor(sqrt(k)), with all but possibly one intermediate chunk of that size. The increasing function f(r)=(n-r)/(n-r-k) has derivative k/(n-r-k)^2=O_c(1/k). The sum of a f(r) over these left-endpoint chunks differs from integral_0^k f(r)dr by at most O_c(sum a^2/k)=O_c(sqrt(k)). Each integer capacity C(r,a)=ceil(a f(r))-1 loses at most one, and there are O(sqrt(k)) chunks. The integral is k+k log((n-k)/(n-2k)). This proves the claimed uniform asymptotic lower estimate.

Selected exact DP lower bounds (ordinary column includes the previous fractional bound):

| k | n | previous fractional | ordinary | total |
|---:|---:|---:|---:|---:|
| 4 | 8 | 8 | 10 | 10 |
| 5 | 10 | 10 | 14 | 14 |
| 5 | 11 | 10 | 10 | 11 |
| 6 | 12 | 12 | 17 | 17 |
| 8 | 16 | 16 | 26 | 26 |
| 10 | 20 | 20 | 35 | 35 |
| 20 | 40 | 40 | 83 | 83 |
| 100 | 200 | 200 | 598 | 598 |
| 100 | 250 | 167 | 202 | 204 |

[Exact arithmetic recurrence script](../sims/quotient-domination-bounds-agent42.py) reproduces these entries. The bounds apply to every finite field. They do not depend on spread hypotheses or randomness.

## 3. Exact obstruction for a single binary Desarguesian spread

In the balanced graph K_2(2k,k,1), k>=2, restrict the family of selected centers to one Desarguesian spread S of size 2^k+1. The minimum size of an ordinary or total dominating family within S is **exactly 2^k**.

Identify V=K^2 over F_2, K=F_(2^k), and S with the K-lines of PG(1,K), with finite slope a represented by K(1,a). The k-space W={(x,x^2):x in K} is F_2-linear, and its nonzero points have distinct nonzero finite slopes x. Thus W meets exactly 2^k-1 spread members, missing the two slopes 0 and infinity. PGL(2,K) acts transitively on pairs of distinct spread members and its K-linear representatives preserve F_2-dimensions. Consequently for every pair of omitted spread members there is a k-space meeting all the others.

Any subset of S of size <=2^k-1 omits at least two members and is therefore met by such a W. It is not a spread member (it meets more than one spread member), so even ordinary domination fails. Conversely, a k-space contains only 2^k-1 nonzero vectors; because spread members are disjoint off zero, it cannot meet 2^k distinct spread members. Every 2^k-subset of S therefore totally dominates. QED.

This explains the binary k=4 computational barrier: exact enumeration of all 200,787 four-spaces in F_2^8 showed that every 15-subset of the field spread admits a transversal, and every 16-subset totally dominates. The analytic argument proves this for all k and supersedes that enumeration. Together with Section 2 it gives

    10 <= gamma(K_2(8,4,1)) <= gamma_t(K_2(8,4,1)) <= 16.

Improving the upper bound requires centers from outside a single Desarguesian spread. For k=3 the same obstruction agrees with the existing exact binary balanced value eight. It does not give a lower bound 2^k for arbitrary families.

## 4. Context and next steps

The quotient recurrence uses the new general block-dependency theorem, not the earlier restricted remainder argument. The one-dimensional special case uses only elementary intersection dimensions. The old large-field upper estimate in Clark-Shekhtman (1996) and Gorodezky (2007), Section 7.3, remains separate: no matching general upper bound is claimed. The field-spread obstruction is an elementary observation based on the Frobenius graph; comprehensive priority for the new domination bounds and the restricted-spread statement remains to be assessed. The balanced k=4 and k=5 upper construction problems, and the sharp odd-k t=2 endpoint, remain valuable targets.
