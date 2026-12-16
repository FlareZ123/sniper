# Exact attainment of the sharp weighted extension factor via hypergraph designs

Agent 45, 2026-12-03. Strengthens [sharp-extension-factor-agent45.md](sharp-extension-factor-agent45.md), whose Sections 2-3 established the infimum by almost-perfect matchings, to exact finite attainment for every parameter. Mathematical candidate; independent review and original-source scope/priority gate pending.

## Theorem

For every integer pair 1 <= d <= s,

    min_{F,D} W_s(F union {D}) / W_s(F) = d/(s+d-1),

where F ranges over finite s-uniform set families on arbitrary finite ground sets, |D|=d, and W_s is the sum of s^(-|T|) over inclusion-minimal hitting sets. The lower bound is Agent18's charge argument, independently reproduced in Section 1 of the previous note. We prove that it is always attained by a finite family, with all old minimal transversals of the same size and no genuinely new minimal transversals on adjoining D.

In particular the quoted Conjecture 8.3 is true universally exactly when d<=2 and false for each s>=d>=3. Its sharp replacement is an attained minimum, not merely an infimum. This is separate from the absolute-deficit conjecture 8.2.

## 1. Multipartite template

Let r=s-1; first assume s>=3. Let H be the r-uniform hypergraph on s disjoint classes P_0,...,P_r, each of size d, consisting of all r-subsets using one vertex from each of r distinct classes. Label the vertices within each class by Z/dZ.

Mark the ridges omitting class P_0 (these are r-edges of H), and label a marked ridge with the sum modulo d of its r vertex labels. The other r types of ridges are unmarked. As facets take all transversal s-sets, one vertex from each class. Each facet contains exactly one marked ridge and its label is the facet's label.

For each unmarked ridge, the missing class is P_i for some i>0. It has exactly d incident facets; as the missing vertex ranges through P_i its facet labels run bijectively through Z/dZ. Each marked ridge has exactly d incident facets, all of its own label. In particular every ridge of H is covered by facets. The counts in one template are d^r marked ridges, r*d^r unmarked ridges, and d^(r+1) facets.

## 2. Decompose a complete ridge hypergraph into templates

Use the general hypergraph F-design theorem of S. Glock, D. Kühn, A. Lo and D. Osthus, *The existence of designs via iterative absorption: hypergraph F-designs for arbitrary F*, arXiv:1611.06827v3, Memoirs AMS (2023), https://arxiv.org/abs/1611.06827. The complete-host special case states that any sufficiently large complete r-uniform hypergraph has an edge-disjoint H-decomposition provided it satisfies the necessary H-divisibility conditions. Here H is fixed for the given s,d, nonempty, and r>=2. (For r=2 this is Wilson's design theorem.)

For 0<=i<=r-1 the gcd of degrees of i-subsets in H is

    g_i = (s-i)*d^(r-i).

Indeed a transversal i-subset can be completed in exactly binom(s-i,r-i)*d^(r-i) ways, while a nontransversal i-subset has degree zero. Hence the host K_n^(r) is H-divisible precisely if g_i divides binom(n-i,r-i) for every i. Choose an integer M divisible by all g_i*(r-i)!, and take n=r-1+M*t for any sufficiently large positive integer t. The falling product for binom(n-i,r-i) contains n-r+1=M*t, so all divisibility conditions hold. There are arbitrarily large such n, and the design theorem yields the decomposition.

Let X be the n-element host vertex set. In each copy of H choose any isomorphism to the template, independently, and transport its marked ridges, labels and facets. Each global r-set belongs to exactly one copy, so the marks and labels are unambiguously defined. Write R for the set of marked ridges, U for unmarked ridges, and C for all facets, each inheriting its label. Each ridge is in at least one facet. Each unmarked ridge is in exactly one facet of each label, because any facet containing it must belong to its own template. No facet appears twice (all its ridges would otherwise belong to two copies).

Crucially there is no (s+1)-set all of whose s-subsets are facets. If one existed, any two distinct s-subsets share an r-ridge, hence belong to the same template. All s-subsets would then be transversal across that template's s classes. The (s+1)-set lies in its vertex set; two of its vertices lie in the same class and appear together in some s-subset, contradiction.

## 3. Exact old and new transversals

Take D disjoint from X, identified with Z/dZ. Define F to consist of every s-subset of X that is not in C and, for each marked ridge R0, the edge R0 union {label(R0)}. Thus every old edge has size s.

For a hitting set T let Q=X minus (T intersect X). It must be independent in the pure exterior edge family. Such sets have size at most s, with size-s independent sets exactly C, by the no-complete-(s+1)-set property. Every independent set of smaller size extends to some facet, because all r-sets are contained in facets and any set of size <=r can be extended to an r-set.

For pure old minimal transversals, Q must avoid every marked ridge and be maximal with this property among independent sets. Every unmarked ridge is maximal, since each facet contains a marked ridge. Every set of size <=r-1 extends to an unmarked ridge: extend it first to any r-set. If this is marked, use its template, add a vertex in P_0 and omit one point of the marked ridge not in the original set. This yields an unmarked ridge containing the original set. Thus the pure old minima are exactly X minus U0, U0 in U.

For old minimal transversals meeting D, Q must contain at least one marked ridge (otherwise removing all labels still hits F), and hence exactly one: Q is either a marked ridge or a facet. The only possible indispensable label is the label of that marked ridge. A marked ridge extends to a facet of its own label, so Q must itself be a facet for minimality. Conversely every facet Q gives a minimal hitting set (X minus Q) union {label(Q)}: its unique marked ridge requires the label, and adding any exterior point to Q violates independence, requiring each exterior member of the hitting set.

These are all old minimal transversals. Every one has size n-r. On adjoining D, all old mixed minima remain. Any genuinely new minimum would have to be a pure old minimum with one label z adjoined. But an unmarked ridge U0 has a facet Q of label z containing it, so (X minus Q) union {z} is an old mixed minimum contained in (X minus U0) union {z}. Thus no genuinely new minimum exists.

If the H-decomposition has b copies, then |U|=b*r*d^r and |C|=b*d^(r+1). Both sets of old minima have common weight w=s^(-(n-r)). Therefore

    W_old = b*d^r*(r+d)*w,
    W_new = b*d^(r+1)*w,

and their ratio is d/(r+d)=d/(s+d-1), exactly.

The s=1,d=1 and d=1 cases are immediate (e.g. empty F); s=d=2 uses F={{x,y},{x,a},{y,b}} and D={a,b}, with three old and two new size-two minima. The proof thus covers all s,d.

## 4. Consequences and scope

The lower bound plus this exact construction gives the attained minimum for all fixed parameters. For d>=3, e^(d/s)>1+d/s+d^2/(2s^2)>=1+d/(s-1), because d/2>=s/(s-1). This strictly violates the quoted exponential inequality. For d<=2 the lower bound implies it, as proved in Section 5 of the previous note. For any positive rational fractional mass a<=1, choose s,d with d/s=a and d>=3 to obtain a finite counterexample.

The construction uses a deep existing design theorem, not an unproved decomposition assumption. It gives no practical numerical upper bound on the necessary ground-set size. The earlier explicit small examples and elementary probabilistic asymptotic proof remain useful independently. The mathematical theorem is a candidate pending independent reviews; literal primary-source hypotheses of Conj.8.3 and external priority are not cleared, so do not increment the verified count.
