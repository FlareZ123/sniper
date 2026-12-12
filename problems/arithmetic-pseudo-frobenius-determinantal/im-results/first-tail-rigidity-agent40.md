# First-tail rigidity and pairwise-coprime root extensions

Agent 40, 2026-12-12. **Author-level analytic theorem** in arbitrary multiplicity; independent review and broad priority comparison pending. This is a new route beyond balanced-window case analysis, not a solution of the unrestricted original.

## 1. Statement

Let H be a numerical semigroup with minimal generators a_1,...,a_n, multiplicity m, and full pseudo-Frobenius set

    PF(H)={h+alpha,...,h+t alpha},  alpha>0, t>=2.

Suppose

    (t+1)alpha belongs to H, and m>t alpha.                 (T)

Then t<=n-1. If t=n-1, the cyclic pure-power determinantal conclusion holds, and there is the following explicit classification.

Put q=t+1 and b=q alpha. There exist p>=1 and pairwise relatively prime positive integers p_1,...,p_t such that, after indexing the other generators,

    prod_{j=1}^t p_j = alpha,
    gcd(p_j,pq+j)=1,
    a_j=(pq+j)alpha/p_j > t alpha,  1<=j<=t,
    H=<b,a_1,...,a_t>.

Its lower endpoint is

    h=(p-1)b + sum_{j=1}^t (p_j-1)a_j,

with unique factorization. Conversely every such parameter choice gives a numerical semigroup satisfying (T), with exactly t+1 minimal generators and the stated full PF progression. For fixed t the subclass has no multiplicity bound. For example, take any pairwise coprime p_j, choose p divisible by their product and with pq+j coprime to p_j (or more directly choose p_j all distinct primes greater than t and p a sufficiently large multiple of their product). The inequality a_j>t alpha then holds for sufficiently large p.

In particular this proves the original conjecture whenever the multiplicity satisfies m=(t+1)alpha (including arbitrary alpha). The theorem also covers the strict range t alpha<m<(t+1)alpha whenever b belongs to H.

## 2. First full tail and disjoint factorization supports

As in the balanced Apéry manuscript, domination of gaps by the entire PF set shows alpha,...,t alpha are gaps, and if x,x+d alpha are both in H with 0<=d<=t, every intervening alpha-step is in H. We use only this no-hole property until the final reconstruction of PF.

Let s be the smallest H-member such that s+alpha belongs to H. It exists by cofiniteness and s>0 since alpha is a gap. As b is in H, s+b is in H, and its distance from s+alpha is t alpha. No-hole therefore yields

    s,s+alpha,...,s+t alpha,s+b in H.

More generally s+N alpha is in H, by translating this block by multiples of b. The value b is a minimal generator: b<2m follows from m>t alpha and t>=2, so a sum of two positive H-members cannot equal b.

Claim: for any distinct i,j in [0,t], no minimal generator divides both s+i alpha and s+j alpha in H-order. Indeed if i<j and g is such a generator, then both s+i alpha-g and s+j alpha-g belong to H, separated by (j-i)alpha, a positive distance at most t alpha. No-hole gives adjacency beginning at s+i alpha-g. But g>=m>t alpha>=i alpha, so this beginning is smaller than s. Contradiction.

Choose any factorization of each of the t+1 positive block elements. Their supports are nonempty and pairwise disjoint subsets of the n generators. Thus n>=t+1, with no bound on alpha or on generator size.

When n=t+1, each support must be a singleton, and the supports exhaust the generators. Moreover this holds for every possible choice of factorizations, so the generator assigned to each position is the only one that can divide it and its factorization is unique. In particular b is assigned to one position and hence s is a multiple of alpha.

## 3. Multiples of alpha below the first block

For x in H intersect alpha N with x<=s, write x=k b+j alpha, 0<=j<=t. If j>0, then k b and x are H-members of distance j alpha<=t alpha; no-hole forces adjacency at k b<x<=s, contradicting minimality. Thus all such x are multiples of b. In particular s=p b for p>=1; b is the generator assigned to position zero.

For every j>=1 let p_j>=1 be the unique exponent with

    p_j a_j=s+j alpha=(pq+j)alpha.

We have now identified every generator. The H-members in alpha N are exactly the multiples of b below s and all alpha multiples at or above s.

## 4. Residue orders and the small two-generator obstruction

Let d_j be the additive order of a_j modulo alpha (order one for residue zero). Because p_j a_j is divisible by alpha, d_j divides p_j. If d_j<p_j, then d_j a_j<=p_j a_j-a_j<s by a_j>=m>t alpha. It must be a multiple of b by section 3. Multiplying by p_j/d_j would make p_j a_j a multiple of b, contrary to its residue j alpha modulo b. Hence d_j=p_j.

Suppose a prime ell divides both p_i and p_j, i!=j. The two residues

    u=(p_i/ell)a_i mod alpha,
    v=(p_j/ell)a_j mod alpha

have order ell and generate the same order-ell subgroup of the cyclic group Z/alpha Z. Choose 1<=c,d<ell with c u+d v=0 (for example c=1 and solve for d). Replacing both by ell-c,ell-d if necessary preserves the zero-sum equation and gives c+d<=ell.

Consequently

    D=c(p_i/ell)a_i+d(p_j/ell)a_j
     =(c/ell)(s+i alpha)+(d/ell)(s+j alpha)

is a positive H-member divisible by alpha, with D<=s+t alpha. If D>=s then it is one of the first t+1 block elements, contradicting the pairwise distinct-generator pure factorization proved in section 2. If D<s, then D is a multiple of b, so adding (s-D)/b copies of b gives a non-pure factorization of s, again impossible. Thus no prime divides two distinct p_j: they are pairwise coprime.

The residues of all a_j generate Z/alpha Z, since gcd(b,a_1,...,a_t)=1 and b is zero modulo alpha. Their orders therefore have least common multiple alpha. Pairwise coprimality yields prod p_j=alpha. Finally, a_j=(alpha/p_j)(pq+j) has order p_j modulo alpha exactly when gcd(p_j,pq+j)=1.

## 5. Direct determinantal presentation

Use variables X for b and X_j for a_j. Set U_0=X^p, U_j=X_j^{p_j} for 1<=j<=t, and U_q=X^{p+1}. The 2 by q matrix

    [ U_1  U_2  ... U_t  U_q ]
    [ U_0  U_1  ... U_(t-1) U_t ]

has homogeneous column weight difference alpha. Its 2-minors vanish in k[H]. Let J be their ideal in the polynomial ring.

Every monomial is a box monomial X_1^{r_1}...X_t^{r_t}, 0<=r_j<p_j, times a monomial in X and U_1,...,U_t. The minors give

    U_i U_j = U_(i-1) U_(j+1)  (mod J), 1<=i<=j<=t.

Push the two indices outward repeatedly until one is 0 or q. The product then contains a power of X, and at most one U_j with 1<=j<=t. Repeating on any pair of remaining U factors strictly decreases their number. Hence the following monomials span the quotient by J:

    X^k X_1^{r_1}...X_t^{r_t},
    X^k X_1^{r_1}...X_t^{r_t} U_j, 1<=j<=t,
    k>=0, 0<=r_i<p_i.

They have distinct H-degrees. Indeed equality of degrees implies equality of their box residue sums modulo alpha. The order-p_i subgroups in Z/alpha Z have pairwise coprime sizes with product alpha, so these box sums are distinct; explicitly, multiply a zero-sum relation by alpha/p_i to isolate its i-th term and conclude p_i divides the coefficient difference, which has absolute value <p_i. After cancelling the common box, divide the remaining degree by alpha. The normal degrees are kq or kq+pq+j, and their residue modulo q determines which of the t+1 forms occurs; equality then determines k. This proves linear independence in k[H] and consequently J=I_H.

This is a self-contained cyclic pure-power determinantal presentation in every embedding dimension under (T). It does not depend on the endpoint criterion or on classification of Tor algebras.

## 6. Converse, explicit Apéry set, and unique h

Start with the listed parameters and inequalities. The numbers a_j have order p_j modulo alpha by the gcd condition. Their residues generate Z/alpha Z because the pairwise coprime orders multiply to alpha. Moreover the subgroup multiples b and p_j a_j=(pq+j)alpha have gcd alpha (q and pq+1 are coprime). Thus the generated monoid has gcd 1 and is numerical. Each generator exceeds t alpha, so (T) holds.

The normal-form proof of section 5 applies directly, before any PF assertion. It gives the complete Apéry set for modulus b:

    w_(r,0)=sum r_i a_i,
    w_(r,j)=sum r_i a_i+(pq+j)alpha, 1<=j<=t,
    0<=r_i<p_i.

These alpha*q=b elements have distinct residues modulo b, and every H-element has one of these forms plus a nonnegative multiple of b. Thus they are exactly the Apéry representatives.

The generators are minimal. If p_i>1, a_i has nonzero i-th box exponent and cannot be expressed using other generators. If p_i=1, its normal form is U_i, with no X power or box; a product of two or more U factors reduces to a form with positive X power (p>=1), so a_i cannot decompose. Similarly b cannot be a sum of other generators, because any zero-sum box residue requires exponents divisible by their p_i, and a nonzero U factor has weight >b.

An Apéry representative is maximal exactly when all r_i=p_i-1 and j>=1. If a box exponent is smaller, adding the corresponding a_i stays in Apéry. If all are maximal but j=0, adding any a_i creates one U_i with no X power and stays in Apéry. If all are maximal and j>=1, adding a_i creates a product U_i U_j, whose reduction has a positive X power, hence leaves Apéry; adding b always leaves Apéry. Therefore, writing V=sum(p_i-1)a_i, the entire PF set is

    PF(H)={V+(p-1)b+j alpha : 1<=j<=t}.

This recovers the claimed h. To see its unique factorization explicitly, its normal form has box exponents p_i-1, no U factor and X exponent p-1. Any initial factorization with a U factor must reduce either to a normal form still containing a U, or, to remove the last U factors, use an index-push resulting in a product U_0 U_q=X^(2p+1). The latter gives X exponent at least 2p+1>p-1. Hence no initial U factor was present. The box and X exponents are then already in normal form and determined uniquely.

## 7. Evidence, significance, and frontier

The no-hole lemma is the only AP-specific input to the type bound. Thus the same proof of t<=n-1 works for any numerical semigroup satisfying: alpha,...,t alpha are gaps; no holes between members at positive alpha-distance <=t; q alpha in H; and m>t alpha. The equality classification is also valid under just these hypotheses and implies the entire AP PF set in return. This makes the first-tail condition a separate structural route to the original conjecture.

[Seven Lean arithmetic lemmas](../sims/TailOrder40.lean) check first-tail formation, disjoint supports, the subgroup predecessor argument, the small coefficient-pair selection and weighted bound, and the index/residue calculations. All compiled under Lean 4.36.0-rc2 with only standard propext, Quot.sound and (in one case) Classical.choice. The cyclic group and normal-form arguments are mathematical prose, not kernel formalized.

This extends the special-case frontier in a direction independent of m<=2n+1 and balanced windows. It does not settle q alpha outside H, nor the difficult small-generator regime m<=t alpha. The converse construction is explicit; compare against known pure-power/gluing families before making any novelty claim. No new complete-original count.
