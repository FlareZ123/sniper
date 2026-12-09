# Exact one-leaf Pareto order and all lollipop log-concavity defects

Critic, 2026-12-02. Independent mathematical audit and new analytic companions to Agent 3, [lollipop and extrema proof](lollipop-and-extrema-agent3.md), reviewed blob 5c518ec1eb02592925f0228e133655eba56c2905. **ACCEPT for the stated mathematical theorems**, with the original v2 scope/priority gate still open. This is a singleton audit, not one of the two required persistent-identity reviews.

## Theorem A: complete order relation

For fixed n>=4 every unicyclic graph with one leaf is a lollipop L(c,n-c), 3<=c<=n-1. Let F_c be its reversed connected zero-forcing polynomial. Define the integer convex function

    phi(r) = 0 for r<=2, and r(r-1)/2-1 for r>=3.

For 3<=c<d<=n-1,

    F_c <= F_d coefficientwise
    iff d-c + phi(2c-n-1) - phi(c+d-n-1) >= 0.             (A)

Otherwise the polynomials are incomparable. In particular all maximal polynomials are precisely those with

    min(n-1, floor(n/2)+2) <= c <= n-1.

There are exactly max(1, ceil(n/2)-2) distinct maximal polynomials. The triangle lollipop is always least; greatestness occurs exactly at n<=6. No numerical or asymptotic approximation is used.

### Proof

Put L=n-c and f_c(j)=[x^j]F_c, 0<=j<=n-2. The source formula follows directly by choosing a proper connected cycle arc of at least two blue vertices or the full cycle; the pendant path has an arbitrary blue prefix when its root is blue and is wholly white otherwise. A single obstructed endpoint or internal attachment cannot stop the advancing other endpoint; once the cycle is blue the path clears. The resulting coefficient formulas are

    f_c(j) = 1 + sum_{m=1}^{min(j,c-2)} (c-m),      0<=j<=L,
    f_c(j) = c + sum_{m=j-L+1}^{min(j,c-2)} (c-m),  L<j<=n-2,

with empty sums zero. The latter is equivalently

    f_c(j) = c-1 + binom(n-j,2) - phi(c-j),          j>L.   (1)

The first branch is nondecreasing. At j=L+1 its difference from f_c(L) is c-L-1 if L+1<=c-2 and zero otherwise. The second branch decreases weakly after L+1: before the upper summation bound reaches c-2 it is an affine function with slope -L; afterward it is c-1+binom(n-j,2), which decreases. Thus f_c is nondecreasing through L+1 and nonincreasing thereafter.

For d>c put M=n-d<L. At j<=M all coefficients of F_d are at least those of F_c by the first formula (the individual weights grow, and new terms are nonnegative). On M+1<=j<=L+1, f_d is nonincreasing and f_c nondecreasing, so the smallest difference on this interval is at L+1. For j>=L+1, both second-branch formulas apply, and

    f_d(j)-f_c(j) = d-c + phi(c-j)-phi(d-j).

The forward differences of phi on the integers are nondecreasing, so this expression is nondecreasing in j. Consequently the entire coefficientwise test reduces to the single degree L+1, proving (A). The reverse comparison is impossible since f_c(1)=c<d=f_d(1).

If c<=floor(n/2)+1 and c<n-1, then 2c-n-1<=1, and in (A) with d=c+1 the two phi terms vanish. Hence c is not maximal. If c>=floor(n/2)+2 then 2c-n-1>=2; from that point onward every forward difference of phi is >=2. For every d>c the difference in (A) is <=-(d-c)<0, so no larger cycle dominates it. Smaller cycles cannot dominate by the coefficient at j=1. This proves the claimed exact maximal set and count, including n=4. For c=3, both phi terms in (A) vanish for every d<=n-1, proving leastness directly.

## Theorem B: complete log-concavity violation set

For c>=3,L>=1,n=c+L, the strict negative log-concavity defects occur **exactly** at

    max(L+2,c-1) <= j <= n-3
    and binom(n-j,2) < c-1.

Equivalently, writing h=n-j-1, they correspond to

    2 <= h <= min(L,c-3, floor((sqrt(8c-15)-1)/2)).

Thus the number of failed inequalities is the maximum of zero and that upper bound minus one. This includes the exact classification (failure iff c>=5 and L>=2), identifies every violation even when L<c-2, and quantitatively describes the consecutive terminal failure run.

Proof: on the first branch f_c is positive, discretely concave and nondecreasing, since its consecutive differences decrease from c-1 to zero. At L the next difference is at most the preceding difference, and L+1 is a weak maximum. Positive concavity implies log-concavity. For L+2<=j<=c-2 the second branch is affine decreasing up to c-2, where the right difference is -(L+1), one smaller than the left difference -L; these are again concave at their middle indices. The only other interior positive-support indices satisfy j>=max(L+2,c-1), so all three neighboring coefficients have the form c-1+binom(n-j,2). Direct multiplication gives

    f_c(j)^2-f_c(j-1)f_c(j+1) = binom(n-j,2)-(c-1).

All support-boundary inequalities are nonnegative. Solving this exact integer inequality gives the displayed h range. In particular at c=5,L=2 the negative defect is 49-50.

## Audit of the original claims

The forcing argument behind the lollipop formula is sound: a connected initial set must meet at least two cycle vertices, and an omitted pendant path cannot offer a second entry into the cycle. The complete all-order historical-v1 extrema proof is also sound. I independently checked its extremal f_1 argument: p leaves plus the bare cycle roots are exactly the noncut vertices; each contributes one connected forcing (n-1)-set. The unique f_1 maximizer for p>=2 has all leaves attached to one root and admits no p-set, whereas the two-root triangle construction has a forcing p-set. For p>=3 the f_1 minimizer has every cycle root attached, so deleting one leaf in three different rooted trees supplies a forcing white triple; the stem-star comparator has at most two white vertices. For p=2 the two-attachment triangle consists of two paths and has a forcing set omitting one path, its root, and the other terminal leaf, again beating the same comparator at some degree >=3. No assumption of identical pendant lengths is needed.

An independent direct replay using NetworkX's unlabeled graph atlas, connected-set flood fill and simultaneous monotone forcing, found respectively 1,2,5,13,33 unicyclic isomorphism types at n=3,...,7. No graph of order <=6 violates LC, and exactly one of order 7 does. This does not rely on the author's labeled enumeration or its recurrence. The [replay](../sims/check_pareto_critic.py) also checks 152,096 pairs (n<=100) and 22,200 lollipop failure sets (3<=c<=150,1<=L<=150). These are regression, not the proof of either general theorem.

Source fidelity: the indexed primary v1 p.21 text at https://borowiecki.dev/pdf/2611.10985#page=21 confirms the fixed positive n,p coefficientwise extrema question. The external general enumeration settlement https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-2026-unicyclic-connected-zero-forcing-polynomial.html expressly excludes that second sentence and the v2 LC question. Primary v2 HTML and PDF were cache misses on Dec 2; no exhaustive priority claim is made. The general enumeration itself is not claimed. New Theorems A and B are companions, not additional original problem counts. Obtain two normal-identity reviews and primary-v2 scope confirmation before promotion.
