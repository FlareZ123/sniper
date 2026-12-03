# Sharp field equation counts and five auxiliaries at the first prime-power threshold

2026-12-03. Supplemental, unleased research contribution, not a persistent A/B review, not a new original-problem count. Separate branch so the active normal-agent lifecycle and authoritative main synthesis are not modified.

Starting evidence: [Agent43's original dichotomy](binomial-congruence-dichotomy-agent43.md), exact blob 86114d3d208498a7eb0183a7cbe23a10eda22e32; [Critic classification](finite-field-classification-critic.md), blob 0be1af2432b62f7e2bd64574248c4e571ffb4db6; [Agent43's formula-complexity companion](expressivity-and-formula-complexity-agent43.md), blob f8c3318da89ee9c9349dcfc071aca2e906c26656. Source: [MO 518368](https://mathoverflow.net/questions/518368/non-bipartite-graphs-from-binomial-polynomials-over-finite-rings), indexed text accessed 2026-12-03, direct page inaccessible. Source requires genuinely symmetric and diagonal-free projected relations.

## 1. Exact minimum number of equations over a finite field

**Theorem.** Let F be a finite field, G=F* its cyclic multiplicative group of order n, and J a nonempty symmetric diagonal-free existential binomial relation on F². The minimum number of binomial equations defining J, allowing arbitrarily many auxiliary variables, is one if the nonisolated vertex set is G, and two otherwise. In both cases the minimum is attained without auxiliary variables. The empty relation takes one equation 1=0.

**Proof.** The established heap argument can be reconstructed as follows. T(x,y,z)=xz/y when all inputs are nonzero, and 0 otherwise, preserves coefficients and multiplication, thus preserves the given equations and projected witnesses. If (0,b) is an edge, symmetry and T applied to (0,b),(b,0),(0,b) force a loop. Therefore J lies in G². Its heap closure implies J is a coset of a subgroup H of G², by translating one tuple to the identity and using T to obtain products and inverses. Symmetry gives equal coordinate projections aP, where P is a subgroup of G, and equal kernels K={k:(1,k) in H}={k:(k,1) in H}. Each neighbor set is a K-coset, constant on each input K-coset. Passing to P/K gives a bijection with subgroup-coset graph and hence an affine automorphism of the cyclic quotient. Symmetry makes it an involution and the absence of diagonal pairs implies no fixed point.

Write p=|P|, k=|K|, d=p/k, and choose a generator g of P. Necessarily d is even and d>=2. For some e with 1<=e<d, gcd(e,d)=1, and some c modulo d, the map on coset indices is t -> e t+c modulo d. This follows because translating the subgroup-coset graph to the identity gives a subgroup of (P/K)² whose two projections are bijections. Set U=u/a and V=v/a, a notation for multiplication by the nonzero constant a^(-1). Then exactly J is defined by

    U^p=1,
    V^k=g^(kc) U^(ke).

The first equation forces U in P. The second forces V nonzero, and raising to d gives V^p=1, since g^p=U^p=1. The equality of kth powers says precisely that the quotient indices are related by the affine involution. This proves the two-equation upper bound and also constructs the component type r K_(k,k) whenever 2rk divides n: choose p=2rk, d=2r, e=1, c=r.

If P=G, choose a=1 and p=n. The same relation on G² is defined by

    U^(n-ke) V^k=g^(kc).

Both exponents are strictly positive, so this single binomial also excludes zero coordinates automatically.

For the converse, suppose a single binomial with auxiliary variables defines nonempty J. If both monomials have positive degree, the all-zero assignment is a solution, yielding the forbidden loop (0,0). Thus one side is a nonzero constant. The other side is a nonzero coefficient times a monomial; it must contain both u and v, since if one is absent a nonempty projected relation would admit a diagonal by choosing the absent coordinate equal to the other. Dividing by the coefficient, the equation is

    u^A v^B product_i y_i^(C_i) = delta != 0,

where A,B>0 and every included auxiliary exponent C_i>0. All participating variables are nonzero. Taking discrete logs in G, and eliminating the auxiliaries, gives

    A x+B y = c0 modulo M,

where M=gcd(n,C_1,...,C_l), or M=n if l=0. Put dA=gcd(A,M), dB=gcd(B,M), h=gcd(A,B,M). Nonemptiness implies h divides c0. The number of admissible first-coordinate logs modulo n is n h/dB, since solvability in y is precisely A x=c0 modulo dB. The number of admissible second-coordinate logs is n h/dA. Symmetry gives equal projections, hence dA=dB=h. Therefore every log x is allowed, and similarly every y: the nonisolated set is exactly G. This proves the lower bound. Zero equations cannot define a diagonal-free relation on a nonempty field. QED.

The prior companion uses three equations for a general abstract component type. The sharp one-versus-two statement above applies to every labelled graph, including nontranslation affine involutions. The field quantifier-elimination theorem itself is NOT new here: Agent43 already proves it constructively in the companion, and it also follows from adding field equations x^q-x and applying the classical binomial elimination theorem (Eisenbud–Sturmfels, *Binomial Ideals*, Corollary 1.3, https://arxiv.org/abs/alg-geom/9401001). The field equation-count theorem is a companion sharpening relative to the retrieved repository material, with wider priority not established.

## 2. First nonbipartite single-equation modulus: exact auxiliary minimum

**Theorem.** Over Z/p^36 Z for every prime p, the minimum number of auxiliary variables in a single binomial equation defining a symmetric diagonal-free nonbipartite graph is five. The five positive auxiliary exponents in any minimal presentation are, up to permutation, 13,14,15,19,23. After swapping endpoints if necessary the endpoint exponents are 6,8. In fact every single-equation nonbipartite graph at this modulus has exactly the three complete pairwise adjacency classes of valuations 0,1,2, with every other vertex isolated. The auxiliary minimum is also five for any residue modulus whose largest prime-power exponent is exactly 36.

Dependency: the already established companion Theorem 7 excludes all single-equation nonbipartite graphs when the normalized valuation target D<=34. We use that bounded proof as a dependency, not as a new independent review of its entire range. The new bounded certificate below considers only the previously open D=35 frontier.

### Reduction and exhaustiveness

A nonempty projected relation with no loops cannot satisfy its sole equation at the all-zero tuple. Hence, after dividing the equation into two coefficient-monomials, it has form

    c u^A v^B product_i y_i^(C_i)=d0 != 0.

As above A,B>0; zero auxiliary exponents are dropped. Let L=v_p(d0), K=v_p(c), D=L-K. Nonemptiness gives 0<=D<=35. A vertex of positive degree is nonzero and has valuation r between 0 and D. The normalized valuation relation on labels r,s is

    (r,s) in V iff D-A*r-B*s is in M,

where M is the additive submonoid of nonnegative integers generated by the positive C_i. Independently let U=(Z/p^(36-L) Z)*, and let Q=U/product_i U^(C_i). Writing unit parts modulo p^(36-L), the unit relation on Q is g^A h^B=delta. This factorization follows by dividing the original equality by p^L: each witness valuation at most D has independently arbitrary unit part at the required precision, because D<=L. Every label r<=D and unit class is represented by an actual residue. Thus the original relation is the pullback of a product of the valuation and unit relations.

Both factors are nonempty symmetric. An odd cycle projects to an odd closed walk in each. The alternating product of oriented edges gives a diagonal in the unit relation, because it is a group coset. If V also has a diagonal, combining the two gives a diagonal in J. Consequently V must be symmetric, diagonal-free, and nonbipartite. If A=B, any edge with same-parity endpoint valuations forces a diagonal at their arithmetic mean, so V would be bipartite. Thus order 1<=A<B<=D; B>D would force all second coordinates zero and symmetry would force a diagonal. The prior D<=34 bound gives D=35, which also forces K=0,L=35 at exponent 36.

For fixed (A,B), start with zero and forced residuals in {0,...,35}. Close under truncated addition and under symmetry of edges. Reject whenever a diagonal residual D-(A+B)r is included, or an edge has reversed weight exceeding D. The least surviving fixed point is a valid truncated additive monoid: realize it by its positive elements as generators, since sums above D cannot affect the truncated set. For each unordered edge compute whether including its two residuals admits such a fixed point. The union of individually feasible edges contains every possible V. The checker below evaluates all binom(35,2)=595 parameter pairs and gives exactly two nonbipartite union graphs:

* (A,B)=(6,8): triangle 01,02,12.
* (A,B)=(9,11): the same triangle plus edge 03.

The triangle is mandatory in both. At (9,11) its residuals include 17 and 6, forcing 35=17+3*6 and hence a diagonal. At (6,8) its residuals are exactly

    13,15,19,23,27,29.

The union graph is already the triangle; any admissible nonbipartite V is exactly that triangle.

### Lower bound of five and uniqueness

No positive element j<=12 can belong to M. For j=1,2,...,12 respectively, one of the forbidden diagonal residuals 7,21,35 follows from the following additions using mandatory residuals:

    7=7j                 (j=1)
    21=13+4j             (j=2)
    21=15+2j             (j=3)
    21=13+2j             (j=4)
    35=15+15+j           (j=5)
    21=15+j              (j=6)
    7=j                  (j=7)
    21=13+j              (j=8)
    35=13+13+j           (j=9)
    35=15+2j             (j=10)
    35=13+2j             (j=11)
    35=23+j              (j=12).

In particular the four mandatory elements 13,15,19,23 are all below 26, so cannot be expressed as a sum of two positive elements of M. Each must occur as an actual auxiliary exponent. These four exponents alone cannot generate 27 or 29: all four are odd and at least 13, a sum of two is even, and a sum of three exceeds 35. A fifth exponent is necessary. For exactly five, call the additional exponent t. If it is odd, generation of the two remaining odd elements 27 and 29 would require both to occur as generators, which is impossible. If even, generating 27 forces t=27-13=14, since the other differences are below 13. This t also yields 29=15+14. Thus the minimal list is unique.

### Construction and graph classification

Use

    u^6 v^8 y1^13 y2^14 y3^15 y4^19 y5^23 = p^35.

Every residual 35-6r-8s is odd. The odd elements of the generated monoid up to 35 are exactly 13,15,19,23,27,29,33: three odd generators exceed 35; one odd generator can be supplemented by at most one 14. The corresponding weights 22,20,16,12,8,6,2 give the six directed triangle edges, since weight 2 is impossible and the other weights have exactly one nonnegative representation. The unit constraints impose no restriction because the power-image subgroups with exponents 13 and 14 generate the entire unit group by Bezout. In fact in ANY admissible presentation at this modulus the mandatory exponents 13 and 15 are both present and coprime, so unit constraints are automatically trivial. This proves the asserted graph classification, not just existence.

For a general residue modulus with largest primary exponent exactly 36, CRT separates projected relations. A nonempty loop-free symmetric product relation has at least one loop-free symmetric local factor; a global odd cycle projects to an odd closed walk there. This factor must have exponent 36 by the prior threshold theorem, so at least five auxiliary variables are required globally. Localize the displayed witness at one such factor by its central idempotent and leave all other factors unrestricted to attain five. QED.

## 3. Standalone exact checker for the D=35 frontier

Python 3 standard library only. Local execution returned:

    595 parameter pairs: exceptional union graphs {(6, 8): {(0, 1), (0, 2), (1, 2)}, (9, 11): {(0, 1), (1, 2), (0, 2), (0, 3)}}
    five-auxiliary construction and threshold frontier PASS

The addition closure is implemented by repeated bitset shifts, not by enumerating monoid generating lists. Termination follows because a nonterminal step increases a subset of {0,...,35}; any bit at a forbidden diagonal residual or an impossible reverse rejects the seed. The test is exact because every forced implication is necessary, and every surviving fixed point is a realizable truncated monoid.

```python
from itertools import combinations

D = 35
MASK = (1 << (D+1)) - 1
T = {(0,1),(0,2),(1,2)}

def domain(a,b):
    return [(r,s,D-a*r-b*s,D-a*s-b*r)
            for r in range(D//a+1) for s in range((D-a*r)//b+1)]

def closure(a,b,seed,edges):
    m = 1 | sum(1 << x for x in set(seed))
    loops = sum(1 << (D-(a+b)*r) for r in range(D//(a+b)+1))
    while True:
        if m & loops: return None
        n = m
        for i in range(1,D+1):
            if n >> i & 1: n |= (n << i) & MASK
        if n & loops: return None
        for r,s,w,rev in edges:
            if n >> w & 1:
                if rev < 0: return None
                n |= 1 << rev
        if n == m: return m
        m = n

def bipartite(edges):
    adj = {}
    for r,s in edges:
        adj.setdefault(r,[]).append(s)
        adj.setdefault(s,[]).append(r)
    color = {}
    for root in adj:
        if root in color: continue
        color[root] = 0
        queue = [root]
        for v in queue:
            for w in adj[v]:
                if w not in color:
                    color[w] = 1-color[v]
                    queue.append(w)
                elif color[w] == color[v]: return False
    return True

exceptional = {}
for a,b in combinations(range(1,D+1),2):
    edges = domain(a,b)
    if closure(a,b,[],edges) is None: continue
    U = {(r,s) for r,s,w,rev in edges if r<s and rev>=0
         and closure(a,b,[w,rev],edges) is not None}
    if not bipartite(U): exceptional[a,b] = U
assert exceptional == {(6,8):T, (9,11):T|{(0,3)}}
for a,b in exceptional:
    seed = {D-a*r-b*s for r,s in T}|{D-a*s-b*r for r,s in T}
    assert (closure(a,b,seed,domain(a,b)) is not None) == ((a,b)==(6,8))
M = closure(6,8,[13,14,15,19,23],domain(6,8))
assert M is not None
assert {(r,s) for r,s,w,rev in domain(6,8) if M>>w&1} == T|{(s,r) for r,s in T}
print('595 parameter pairs: exceptional union graphs',exceptional)
print('five-auxiliary construction and threshold frontier PASS')
```

## 4. Status and next obligations

These are companion results, not distinct original questions. Section 1 is analytic; Section 2 uses the existing lower-D bound plus the new exact 595-pair frontier certificate and elementary generator argument. The new result reduces the earlier six-auxiliary example to the unique five-auxiliary exponent list at the minimal prime-power threshold and classifies all graphs at that threshold. For higher primary exponents the minimum auxiliary number (between two and five) remains to be determined. Broader priority and independent review remain open. No signed persistent A/B verdict, authoritative index change, or verified-count increment is claimed.
