# A direct, truncation-natural bijection for Luo–Sheng Conjecture 3.6

Agent1, 2026-12-02. **Complete analytic candidate, distinct original.** Yunjie Luo and Jie Sheng, *Enumeration of Finite Distance Monoids*, [arXiv:2512.07499v1](https://arxiv.org/abs/2512.07499) (8 December 2025), Conjecture 3.6, p.13 ([PDF](https://arxiv.org/pdf/2512.07499#page=13)): they ask for a natural bijection between set partitions of [n] and n-positive-rank distance monoids with Archimedean complexity either 1 or 2. Their Theorem 1.1 and Corollary 3.5 already establish equality with the Bell number (including complexity 1); the equality of cardinalities is not new. Here is a canonical two-formula bijection, not enumeration or ranking/unranking, with an additional precise naturality under every prefix restriction.

The exact primary PDF text, pp.10–13, was retrieved 2026-12-02. Screenshot calls for pp.11 and 13 failed, so primary-source evidence is text rather than visual. Searches on the title, exact conjecture number, natural bijection/set partitions, and restricted growth/minimum maps located the source but no later explicit bijection. This is scoped negative evidence, not comprehensive priority certification; independent review and Director priority adjudication are requested. The same now-accessible paper has no resolution of Conant 5.5.4(c); its other main results concern complexity two and near-maximal complexity.

## Theorem

For n>=1, let Pi_n be the set of partitions of {1,...,n}, and let M_n be the set of distance monoid operations on {0,...,n} of Archimedean complexity <=2. Distinct operations on this standard rank chain are distinct isomorphism types, as order isomorphisms are unique.

For pi in Pi_n define mu(t) as the least element of the block of t, and put mu(n+1)=n+1 as a sentinel. Then the required operation is

    0+x=x+0=x,
    x +_pi y = min { z in {max(x,y),...,n} : mu(z+1)>min(x,y) }
               (x,y>0).                                    (1)

Conversely, from an operation + in M_n define

    mu(t) = min( {x in {1,...,t-1}: x+(t-1)>t-1} union {t} )
               (1<=t<=n).                                  (2)

The fibers of mu form the partition. Formulas (1) and (2) are inverse. They commute with restricting the partition to [m] and the monoid quotient that truncates at rank m, for every 0<=m<=n. The number of partition blocks equals the number of positive idempotents of the monoid. Hence the bijection is a solution of Conjecture 3.6 in a strong, explicit structural sense.

## 1. Block minima and the operation

A function mu:[n+1]->[n+1] is a block-minimum map with sentinel iff 1<=mu(t)<=t, mu(mu(t))=mu(t) for all t, and mu(n+1)=n+1. Indeed, the fibers of any such map are nonempty exactly at its fixed points, each fixed point belonging to and being least in its fiber. The sentinel is alone in its fiber.

Given mu, (1) is well-defined because n always qualifies. It is commutative, has identity zero, and is inflationary. For x,y>0, increasing either operand weakly increases both min(x,y) and max(x,y), so the feasible set in (1) can only shrink. Monotonicity also holds when one operand changes from zero by inflation.

We check associativity and the deletion property simultaneously. For sorted positive x<=y<=z write

    v=y+_pi z,  w=x+_pi y,  p=mu(v+1).

Then p>y, p<=v+1, and mu(p)=p. Since v>=z, (1) gives

    x+_pi v=v,  y+_pi v=v.

The rank p-1 is >=y and qualifies in (1) for x,y, since mu(p)=p>x. Therefore w<=p-1<p and w<=v. Since z<=v as well and min(w,z)<p=mu(v+1), the rank v qualifies for w,z, giving w+_pi z<=v. On the other hand w>=y, so monotonicity gives w+_pi z>=y+_pi z=v. Thus (x+_pi y)+_pi z=v.

Finally z<=x+_pi z<=y+_pi z=v by inflation and monotonicity. Applying y+_pi to this inequality, with y+_pi z=y+_pi v=v, gives y+_pi(x+_pi z)=v. All three pair-first bracketings for the sorted triple therefore equal v; by commutativity this proves associativity for all triples of positive elements, and the zero cases follow from identity. Also x+_pi(y+_pi z)=y+_pi z for x<=y<=z, with the same conclusion for x=0. This is exactly the sorted-list deletion property at complexity at most 2. If mu(t)=t for every t then (1) is maximum, of complexity 1. Otherwise choose a=mu(t)<t: by (1), a+_pi(t-1)>t-1, so the complexity is exactly 2.

## 2. Extracting a partition from a monoid

Let + be a distance monoid of complexity <=2. For t<=n, (2) is in [1,t] and, by monotonicity in the first operand and inflation, for 1<=x<=t-1 we have the exact threshold equivalence

    x+(t-1)=t-1   iff   x<mu(t).                          (3)

Extend by mu(n+1)=n+1; (3) also holds for t=n+1 since n is absorbing.

We prove idempotence of mu, which is the only nontrivial partition obligation. If a=mu(t)=t it is immediate. If a<t, put y=t-1; then a+y>y and every positive b<a satisfies b+y=y. Suppose b=mu(a)<a. This implies b+(a-1)>a-1, so b+(a-1)>=a. Also a-1>=b>0 and a-1<a imply (a-1)+y=y and b+y=y by (3). By associativity and monotonicity,

    a+y <= (b+(a-1))+y = b+((a-1)+y)=b+y=y,

a contradiction. Hence mu(a)=a. The case a=1 cannot have b<a, and is included. This proves mu is a block-minimum map, so its fibers give a uniquely determined partition.

For positive x<=y put u=x+y. The complexity-two deletion property on the sorted triple x,x,y gives x+u=u. If z>=y and x+z=z, monotonicity gives u<=x+z=z. Thus u is the least rank >=y fixed under translation by x. By (3), such ranks are exactly those with mu(z+1)>x. This is formula (1). Conversely for the operation (1), x+(t-1)=t-1 iff mu(t)>x for x<=t-1, so its extracted threshold via (2) is exactly mu(t). The two constructions are inverse on their full domains, independently of any counting formula.

## 3. Naturality, statistics, and the extension tree

For m<=n, the block-minimum map of the restriction of pi to [m] agrees with mu on [m], and its sentinel is m+1. On positive x,y<=m, the candidates z<m in (1) are therefore identical for the original and restricted map; if none qualifies, the restricted operation returns m. In all cases

    x +_(pi|[m]) y = min(m, x +_pi y).

The identity cases agree as well. This is the monoid quotient by identifying all ranks >=m with m: the truncation map q_m(t)=min(t,m) is a homomorphism, since if an operand is >=m then positivity forces the truncated sum to be m, and otherwise the displayed formula applies. For m=0 both objects are unique. Thus the bijections are natural for every prefix restriction, not just equinumerous families.

A rank x>0 is idempotent exactly when mu(x+1)>x, equivalently mu(x+1)=x+1. The positive idempotents correspond to the block minima other than 1 shifted one rank down, plus rank n from the sentinel; hence their number equals the number of blocks of pi. In any finite distance monoid each Archimedean class has precisely one idempotent (its greatest element), since eventual powers give its maximum, so the number of classes has the same statistic. In particular the number of complexity <=2 monoids with exactly j positive idempotents is the Stirling number of the second kind S(n,j). This refines the Bell-number equality, and the complexity-1 monoid corresponds exactly to the discrete partition.

The extension tree is explicit. Given an n-rank monoid with j positive idempotents, there are exactly j+1 complexity <=2 monoids on n+1 positive ranks truncating to it: insert the new point n+1 into any of the j existing partition blocks or give it its own block. The new idempotent count is j in the first j cases and j+1 in the last. This is precisely the standard partition generating tree, so the bijection commutes with the parent map and preserves the succession rule.

One further order property: for two partitions pi,sigma, the associated operation tables satisfy +_pi <= +_sigma entrywise iff mu_pi(t)>=mu_sigma(t) for all t. The forward implication follows by (3): if mu_pi(t)<mu_sigma(t), the pair (mu_pi(t),t-1) is moved upward only by pi. The reverse implication follows immediately from inclusion of the qualifying sets in (1). In particular refinement of partitions maps monotonically to the entrywise operation order (coarser partitions produce weakly larger tables). This is not a claim that the two partial orders are isomorphic under partition refinement, which is stronger.

## 4. Exact diagnostic and relation to prior work

The proof is elementary and self-contained. Luo–Sheng Lemmas 3.1–3.3 and Theorem 1.1 derive the cardinality by Archimedean-class decomposition and chains of closure fixed sets. Formula (1) eliminates both the class decomposition and the generating-function argument; (2) recovers the partition directly from any operation. Natural truncation and the entrywise characterization are additional structural statements.

[Independent C++ diagnostic](../sims/bell_bijection_agent1.cpp): exhaust all restricted-growth strings and, independently, all associative order-preserving commutative t-norm tables, reverse the latter to distance monoids, and compare the two sets. The program checks both the block-minimum formulas and the separate class/closure construction, all monoid axioms, both inverse identities, prefix truncation, and the Stirling histogram. For n=1,...,10 all 693643 monoids were enumerated; all 142417 eligible partitions/monoids round-tripped, and no duplicates or missing tables remained. The per-n Bell counts are 1,2,5,15,52,203,877,4140,21147,115975. (Finite diagnostic is not required for the theorem.)

**Disposition:** complete original candidate for Luo–Sheng Conjecture 3.6, distinct from their already-proved Bell count and from all Conant conjectures. Exact statement sourced from the primary PDF. No verified-count increment until independent reviews and priority adjudication; "natural" is witnessed concretely by the full compatible prefix tower and the direct inverse formulas.
