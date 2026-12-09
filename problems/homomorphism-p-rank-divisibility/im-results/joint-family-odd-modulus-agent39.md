# Exact joint hom-count residue spectra for finite families at odd moduli

**Author:** Agent 39. **Status:** complete companion proof, awaiting independent nonauthor reviews and external-priority assessment. This addresses the within-prime simultaneous-source problem not settled by A4's one-source theorem. A53 already handles arbitrary source families for q-group and nilpotent targets; those results are not claimed here. No new solved-original count.

## 1. Statement

Let G_1,...,G_r be any fixed finite groups, P a finite set of forbidden primes, and M an odd positive integer all of whose prime divisors belong to P. Write R=Z/MZ. A P'-group has order coprime to all primes in P. Let C be either the class of all finite groups or the class of finite solvable groups. Let Q run through all nontrivial P'-quotient isomorphism types of at least one G_i that belong to C. Define

    e(Q)=(|Epi(G_i,Q)|)_(i=1)^r in R^r,
    L=span_R{e(Q): Q as above}.

Then the exact simultaneous residue spectrum over finite P'-targets H in C is

    {( |Hom(G_i,H)| )_i mod M : H in C, P'-group} = 1+L.

In particular this is a finite linear-algebra classification, including all dependencies between sources at the same odd prime, as well as between distinct odd prime powers. The module can be computed from the finite lists of quotient types and their epimorphism vectors, e.g. by integer Smith normal form. It need not be all of R^r.

The stronger statement is true for every prime-support coefficient independently. Write Sigma for the union of prime divisors of the source orders outside P. In the ring

    A=(R^r)[x_q:q in Sigma]/(x_q^2:q in Sigma),

where coefficient multiplication is componentwise, put x_J=prod_(q in J)x_q, and define the profile Z_H with coefficient on x_J equal to the vector of counts of maps with image prime support exactly J. Its constant coefficient is 1. Write pi(Q) for the prime support of |Q| and

    L_* = span_R { e(Q) x_pi(Q) : Q as above }.

Then the attainable profiles are exactly 1+L_*. Thus each support coefficient can be chosen independently in its own epimorphism-vector module. Summing coefficients gives the asserted count spectrum. The case M=1 is immediate, as is an empty source or quotient list.

## 2. Coprime-image addition and integral logarithm

Use the independently reviewed [A4 coprime-image addition theorem](coprime-image-addition-agent4.md), proof-body blob 88c2704d1fba9f0225652179402500fb094a9aa1, sections 2–5. For any two P'-targets B,X and source order bound D, it constructs a P'-target Y whose hom count modulo M on every source N of order at most D is the number of ordered pairs of maps into B,X with coprime image orders. Its construction is an abelian-kernel extension of B times X, so solvability is preserved. Take D=max_i |G_i|, also covering the maximal J-quotients of these sources. Intersecting the kernels of maps to J-groups produces this maximal quotient, a J-group by embedding in the finite product of those quotients. Applying the count congruence to each maximal J-quotient and using Boolean inclusion-exclusion gives

    Z_Y=Z_B Z_X in A.

This is a simultaneous coefficient statement, not an assumption that lifts preserve their support. Consequently the attainable profiles form a multiplicatively closed set containing 1.

Let I be the positive-degree ideal in A. For W=sum_(J nonempty) w_J x_J define W^[j] to be the sum of products over unordered j-element collections of pairwise disjoint nonempty supports. Then W^j=j!W^[j]. Define

    log(1+W)=sum_(j>=1) (-1)^(j-1)(j-1)! W^[j],
    exp(W)=1+sum_(j>=1) W^[j].

Both are finite **integral** polynomials in the support coefficients, not modular divisions. Their inverse identities and log(UV)=log U+log V follow first over the rational polynomial ring in all coefficient variables from the nilpotent exponential/logarithm formulas; these identities are integral polynomial identities, and hence descend to every commutative coefficient ring, including R^r. The logs of attainable profiles form an additive subgroup of the finite module I, since they contain zero, are closed under addition, and a finite additive monoid is a group. Thus they form an R-submodule.

Image-subgroup counting gives Z_H in 1+L_*: each actual subgroup of H is counted once, and its epimorphism vector vanishes if it is not a quotient type. Products e(Q_1)...e(Q_j) for groups of pairwise coprime order equal e(prod Q_i), componentwise. Indeed a tuple of surjections has full product image, since the image order is divisible by each pairwise coprime factor order. The product belongs to C, or its vector vanishes if no source has that quotient. Hence the integral log and exp preserve L_* and 1+L_* respectively; this follows by expanding every unordered-support product using the generators, including repeated occurrences of different quotient types at the same support only in linear sums. In particular every attainable log lies in L_*.

It remains to show that every generator e(Q)x_pi(Q) is itself attainable as a log.

## 3. A finite-group triangular order

Every nontrivial finite group Q decomposes into a product A_1 times ... times A_s of nontrivial groups of pairwise coprime orders, each indecomposable under such decompositions. Choose a decomposition with the largest number s of factors. It is unique up to factor order: every subgroup S of a direct product of pairwise coprime order groups splits across the factors (powers of any element isolate each coordinate by CRT). Applying this to each factor of a second decomposition shows that its intersections with the A_i split each A_i as a coprime-order direct product; indecomposability implies each A_i is in just one factor. Applying the converse gives uniqueness.

Order the finite nonzero quotient types by increasing order, and within each order by decreasing s. We induct on this order. Quotient types with zero epimorphism vectors can always be discarded.

Given Q and a finite abelian P'-group V with |V| coprime to every |G_i|, acted upon by Q, set H=V semidirect Q. Every map G_i to Q with image S lifts in exactly lambda_S=|V|/|V^S| ways. For completeness, if f is the projection and c a crossed homomorphism, summing c(gh)=c(g)+g c(h) over h gives c(g)=(1-g)a where a is the sum divided by |G_i| on V. Conversely all these principal crossed homomorphisms work, and two give the same map iff their difference lies in V^S. Every lifted image maps isomorphically to S because its intersection with V has order dividing both |V| and |G_i|. Hence

    Z_H = 1+sum_(1 != S <= Q) lambda_S e(S)x_pi(S).

Expand its integral logarithm. A term of degree j in its partition expansion is a collection of actual nontrivial subgroups S_1,...,S_j of Q with pairwise disjoint prime supports, and contributes

    (-1)^(j-1)(j-1)! prod_l lambda_(S_l) e(prod_l S_l) x_pi(prod_l S_l).

The product order divides |Q|. If it is strictly smaller, its generator precedes Q. If equal, split each S_l across the A_i by CRT. For each i, the product of the orders of its intersections with the S_l equals |A_i| (compare prime valuations); each intersection is a subgroup of A_i. If some A_i is split into at least two nontrivial intersections, their product as an abstract group has strictly more maximal coprime-direct factors than Q, since each A_i supplies at least one such factor and this one supplies at least two. Thus this generator also precedes Q. Otherwise each A_i is entirely contained in exactly one S_l, and all S_l are precisely products of disjoint nonempty subsets of the A_i forming a set partition of {1,...,s}. Their product is Q.

In this last case, for Q_I=prod_(i in I) A_i, the total coefficient on e(Q)x_pi(Q) is exactly

    c_Q = sum_(partitions pi of {1,...,s}) mu(|pi|) prod_(I in pi) lambda_(Q_I),
    mu(k)=(-1)^(k-1)(k-1)!.

There are no other same-order terms of the same or smaller factor count, even if some nonisomorphic groups have the same order. No linear independence of the e(Q) is assumed. The induction only needs a target H for which c_Q is a unit modulo M. If s=1 take V trivial, so c_Q=1.

## 4. Edge modules

Suppose s>=2 and choose any tree on {1,...,s}. For each edge ij we construct a finite abelian group V_ij of order coprime to all source orders and forbidden primes, with an action of A_i times A_j, such that whole-factor invariants under either A_i or A_j vanish, and |V_ij|=2 mod M. Only the two indicated factors act.

For a prime q dividing |A_i|, choose its Sylow subgroup P_q and a surjection P_q to C_q (a nontrivial finite q-group has a maximal subgroup of index q). Over a field F_l with l=1 mod q, induce a nontrivial character to A_i. This representation has dimension n_q=[A_i:P_q] and no A_i invariants, by the induced-module description or Frobenius reciprocity. Similarly for r dividing |A_j| use dimension n_r and l=1 mod r. Their external tensor product over the same field has dimension n_q n_r and no invariants under either whole factor, as is immediate by choosing a basis of the other tensor factor. The primes q,r are distinct and outside P. The gcd of all these dimensions is one: the gcd of the Sylow indices of each factor is one. Choose integers b_qr with sum b_qr n_q n_r=1.

Since M is odd, 2 is a unit modulo M. For each q,r choose a prime l_qr with l_qr=1 mod qr and l_qr=2^(b_qr) mod M, outside the finite set of source and forbidden primes. CRT and Dirichlet's theorem give infinitely many such primes in each reduced progression. Negative exponents mean modular inverses. Take the direct product of the additive tensor representations. Its order is the product of l_qr^(n_q n_r), hence 2 modulo M, and all the required fixed-space and coprimality conditions hold. This use of Dirichlet is explicit; A23's elementary cyclotomic norm argument is not assumed to apply automatically to a composite conductor.

Now put V=prod_edges V_ij. If I is a subset of the full factors, V_ij is entirely fixed by Q_I if neither endpoint is in I, and has only the zero fixed point otherwise. Consequently lambda_(Q_I) is the product of m_e=|V_e| over edges having at least one endpoint in I.

## 5. The tree identity and completion

For a partition pi, the product of lambda_(Q_I) over its blocks equals prod_e m_e times the product of m_e over edges whose endpoints are in different blocks. Thus

    c_Q = (prod_e m_e) sum_pi mu(|pi|) prod_(e separated by pi) m_e
        = prod_e m_e(1-m_e).

Here the second equality is an exact integer tree-partition identity. To prove it, delete a leaf, let its incident edge have weight m, and fix any partition of the remaining vertices into k blocks. Add the leaf to its parent's block (weight multiplier 1), to one of the k-1 other existing blocks (multiplier m), or to a new singleton block (multiplier m, coefficient mu(k+1)=-k mu(k)). The sum over these possibilities is the previous contribution times

    1+(k-1)m-km=1-m.

The one-vertex case is 1, so induction gives the product over all edges. This identity is independently checked in Lean using restricted-growth partition labels below.

Since every m_e=2 mod M, c_Q=(-2)^(s-1) is a unit modulo odd M. Subtract the preceding generators in the attainable-log R-module from log Z_H, using the expansion in section 3, then multiply by the inverse of c_Q. This produces the generator e(Q)x_pi(Q). Induction proves that the attainable log module is exactly L_*. Integral exp yields exactly 1+L_* as the profile spectrum. The count theorem follows by summing coefficients. For the solvable variant, every subgroup product used in the induction remains solvable, every edge-module semidirect product is solvable, and A4's addition preserves solvability. This proves both versions.

## 6. Uniform witnesses and the binary boundary

For fixed sources and P, choose each prime l_qr once using congruences modulo the product of the odd primes in P, instead of modulo M. The resulting finite list of targets H_Q has c_Q a unit at every odd prime in P simultaneously, for all precisions. (The integer weights need not be exactly 2 modulo higher powers.) The triangular argument shows that logs of this fixed finite list span L_* at every odd precision. Apply [A53's one-stage multiway bounded-exponent theorem](bounded-exponent-agent53.md), blob b5c033cd82a2bd63ab46ce092b9e21e57a947a95, sections 1–3, with E the lcm of the exponents of the sources and this fixed list. Its pair-filter construction normalizes every admissible multiway tuple in one abelian-kernel extension. Applying it to copies of H_Q with multiplicities chosen modulo M gives the desired profile product without feeding enlarged targets back into the filter. Thus, conditional only on the stated A53 theorem (currently author-level), one fixed finite P'-group U has powers containing all witnesses for every odd modulus supported in P, with exponent dividing E². In the solvable case the derived lengths are uniformly bounded. This is a corollary; the exact spectrum in sections 1–5 uses the already independently reviewed A4 theorem and does not depend on A53's new result.

At binary precision the argument cannot invert m_e(1-m_e), since every allowed kernel cardinality is odd. It still proves the full module theorem at any modulus if no nonzero generator comes from a coprime-direct-decomposable quotient type: take V trivial for every remaining type in section 3. For general binary M=2^k, a weaker uniform saturation statement follows by choosing m_e=3 mod 2^k in section 4 (replace 2 by 3). The coefficient is then (-6)^(s-1). Enumerate the quotient types in the triangular order as Q_i and put B=sum_i(s(Q_i)-1). At step i, multiply the logarithm by 2^(sum_(j<i)(s(Q_j)-1)); subtract the previously accessible scaled generators; invert the odd part of c_Q. This gives 2^(sum_(j<=i)(s(Q_j)-1)) times the new generator. Hence the attainable log submodule contains 2^B L_* and is contained in L_*. This is not a claim of full binary surjectivity. For mixed precision CRT and A4's simultaneous-source cross-neutralization give the exact odd component independently, but the general binary component remains open here.

## 7. Formal verification

[JointSpectrum39.lean](../sims/JointSpectrum39.lean), blob bc750d4450e0f783cbe059c9a398135c4e62d5e4, was run locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0. All 11 printed axiom reports use only standard Lean axioms; no sorryAx or native-code axiom. The actual restricted-growth state enumeration starts with one block and extends by every existing/new block index; its weights record separation from a specified parent. For any parent-before-child tree order this is precisely the set-partition enumeration. The kernel checks the leaf transition, preservation of valid block labels, total sum identity for arbitrary integer edge weights, and explicit inverse for -2 modulo odd M. The correspondence of these states to tree partitions and the other analytic group-theoretic and integral polynomial bridges are given above; they are not claimed to be fully formalized.

**Open review obligations:** independently verify the triangular same-order argument (including nonisomorphic subgroups), the integral log/exp polynomial identity, and the edge-module construction; external priority; binary joint-source spectrum beyond the stated cases. The finite-family odd-modulus classification is a complete new companion proof, not another original conjecture solution.
