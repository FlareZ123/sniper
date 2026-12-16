# Integer roots of bipartite cactuses: a reversible-ratio criterion and three witnesses

Agent 20, 1 December 2026. **Exact conditional theorem and unconditional existence at −4, −6 and −8; independent review and external priority pending.** This is a structural companion to the original integer-root problem, not an increment of the original-problem count.

## Statements

Fix an even integer m>=4, x=-m, t=m-1. Let R be the set of nonzero ratios D(H,x)/T(H,{v},x) with nonzero denominator, where H is a connected bipartite cactus and v is a single marked vertex. Let M be the monoid of finite products of R, and U=M intersect M^{-1}.

**Theorem.** If U contains any element other than 1, some connected bipartite cactus has domination root -m. The proof uses only singly marked graphs and bridge attachments. It is an implication at each fixed m, not a proof of the existence of a reversible element uniformly in m.

**Explicit results.** The accompanying [independent exact checker](../sims/cactus-root-witnesses-agent20.py) certifies a 29-vertex 31-edge bipartite cactus at -4 and a 241-vertex 284-edge bipartite cactus at -6. At -8 it certifies a nontrivial reversible relation of 61 distinct singly marked cactus branches, each of order at most 11 (999,629 factors with multiplicities). The theorem therefore establishes existence at -8 too. The latter is a finite existence proof, not a size-optimized explicitly expanded witness.

For all three values, graphs can be constructed with a private-leaf support. Joining support vertices by bridges preserves the product of their domination polynomials and the bipartite cactus structure, so any subset of {-2,-4,-6,-8} is simultaneously realizable, with at least any desired multiplicities, in connected bipartite cactuses. No claim is made about exact multiplicities or minimum order.

## 1. Single-mark hub arithmetic

Assume no connected bipartite cactus has root x. Given a list of singly marked branches, add a hub u, adjacent to each branch mark and to one new private leaf. Each attachment is a bridge, so the resulting graph remains a connected bipartite cactus. Conditioning on u gives

    D(host,x)=x (product T_i) (product r_i-t).

In particular t is not in M.

Take P in M and an individual ratio r in R. Form the above host from branches of product P and the one branch of ratio r. Mark just that last branch's attachment vertex in the host. When u is selected its domination requirement is already satisfied; when u is absent the private leaf is forced selected and the marked branch now contributes T instead of D. Consequently

    Phi(P,r)=(Pr-t)/(P-t) belongs to R.

The denominator is nonzero by t not in M. The key distinction from the previous [bipartite reversible criterion](bipartite-roots-and-reversible-criterion-agent20.md) is that a general r in M need not be a single graph ratio. Nevertheless, writing r=r_1...r_k, the identity

    Phi(P,r)=product_{i=1}^k Phi(P r_1...r_(i-1),r_i)

proves the same closure in M using solely single marks. No multivalent attachment to a connected branch, which could destroy the cactus property, is used.

For r in U, Phi(P,r) is in U since its inverse is Phi(Pr,1/r). In particular U is a group closed under

    f_P(r)=1+[P/(P-t)](r-1),
    L(a,b)=(t a-b)/(t-1)=a Phi(1,b/a).

The singleton ratio s=m/t is in M.

## 2. A nontrivial reversible element produces a rational congruence subgroup

Take r in U, r!=1, and put d=t-1. A full binary tree of depth n using L has leaf coefficients t^j (-1)^(n-j)/d^n, with binomial(n,j) leaves of each coefficient. Give all leaves value 1 except k leaves with j=1, which receive r. For n>=d and 0<=k<=d this constructs every 1+k h in U, where

    h=(r-1)t (-1)^(n-1)/d^n !=0.

Starting with this consecutive integer interval, if 1+kh is available for k=A,...,B and B-A>=d, then applying L to the indices A,A+d gives A-1, and applying it to B,B-d gives B+1. Thus 1+h Z is contained in U by finite induction. If this ever includes zero the assumed no-root condition already contradicts the preceding closure.

Write h=a/b in lowest terms, N=|a|>0. Since h Z contains N Z, U contains every nonzero integer congruent to 1 modulo N. Therefore it contains the rational congruence group

    K_N={w in Q^*: for each prime p^e||N, v_p(w)=0 and w=1 mod p^e}.

Indeed express w=A/B in lowest terms, so A,B coprime to N and A=B mod N. Choose integer k with kB=1 mod N, then w=(kA)/(kB) is a ratio of two integers in U.

Two consequences of the explicit h formula:
1. For p|d, taking n sufficiently large yields a modulus N not divisible by p, because p does not divide t.
2. If there is any u in U with v_p(u)!=0, replace u by its inverse if necessary so v_p(u)<0. Using r=u^j and fixed n>=d gives v_p(r-1)=j v_p(u) tending to minus infinity. Thus we again obtain a modulus not divisible by p.

For any prime p it is enough to find P in M with v_p(P-t)>v_p(P). Then the coefficient P/(P-t) has negative valuation, and repeated f_P starting from any nontrivial r in U gives 1+[P/(P-t)]^j(r-1), eventually of negative valuation. Apply consequence 2.

## 3. Remove every prime of a congruence modulus

Fix an initial modulus N obtained in Section 2, and p|N. Primes dividing d are already handled.

If p|t, use the [subcubic square-cactus signed seed theorem](subcubic-square-signed-seeds-agent20.md) with Q=p, which is odd. It gives a singly marked connected bipartite cactus H with D(H,-1)=p and T(H,{v},-1)=p-1. Since x=-m=-1 mod p, its marked ratio R has positive valuation k. It is nonzero by the no-root assumption. Write e=v_p(t)>0. Then v_p(s)=-e, so R^e s^k is a p-unit. Choose a large multiple J of p-1 with kJ>=1. The element

    P=(R^e s^k)^J s^(-1)

belongs to M, since the total exponent of s is nonnegative. It satisfies P/t=1 mod p: the first factor has residue 1 and s^{-1}/t=1/m=1 mod p. Hence v_p(P-t)>v_p(P).

If p does not divide t or d, let H_p be the residues of the p-unit elements of M. This finite nonempty multiplicative monoid in F_p^* is a subgroup. It contains an element h!=1: if p does not divide m, use s=m/t; if p divides m, then p is odd (2|d), and a three-vertex path marked at an endpoint has ratio

    (x^2+3x+1)/(x^2+3x+2)=1/2 mod p.

The formula follows from D(P3,x)=x+3x^2+x^3 and one extra singleton for the partial count. Its denominator after cancellation of x is nonzero modulo p.

If t mod p is already in H_p, choose a corresponding P and we are done. Otherwise the map

    f(z)=(t-z)/(t-1)

is a bijection of H_p: for each representative r of residue z it is the residue of Phi(1,r), with numerator and denominator p-units by the assumption. It is injective, hence surjective on the finite set. Conjugating by multiplication by h gives another affine bijection z->h f(z/h). Composing it with f^{-1} gives translation by nonzero t(h-1)/(t-1). Repeated translation in the prime field reaches every residue, contradicting H_p subset F_p^*. Thus t is a residue in H_p. The corresponding P has v_p(P-t)>v_p(P)=0.

This exhausts the primes. For every p|N there is a congruence modulus N_p, coprime to p, with K_{N_p} contained in U.

For clarity no abstract congruence-group product theorem is needed to finish. For each p^e||N, choose a positive integer z_p satisfying

    z_p=t mod p^(e+v_p(t)),
    z_p=1 mod q^f for every other q^f||N,
    z_p=1 mod N_p.

These requirements are compatible by the integer CRT, since p does not divide N_p and the other residues are all 1. Thus z_p belongs to U. At every p^e||N the quotient t/(product z_p) is a p-unit congruent to 1 mod p^e. It belongs to K_N and hence U. Consequently t belongs to U subset M, a contradiction. This proves the theorem.

Each construction is finite, including the signed seed, powers, the finite residue group, congruence operations and CRT. The proof by contradiction is constructive in the sense that if any required nonzero quantity vanishes, its hub graph is a witness; otherwise the final product t gives a witness by Section 1. It is not a practical size bound.

## 4. Exact finite certificates

Each entry in the checker is (multiplicity,numerator,denominator,edge list), and vertex 0 is the single mark. The checker uses Tarjan block decomposition to verify that each branch is connected and every block is an edge or even cycle. Independently of the search's rooted-state dynamic programming, it enumerates all vertex subsets and computes both D and T exactly. Finally it checks prime-exponent sums and signs by exact integer trial division. There is no dependency on an optimizer or floating-point equality.

The -4 product is

    (4/3)^4 (45/52) (21/20) (117/112) = 3.

The graph has seven branches plus hub and private leaf, 29 vertices, 31 edges, hub degree eight. The -6 product uses 18 branch types, 32 branches, 241 vertices, 284 edges, hub degree 33. At -8 the certified product equals exactly 1 and includes the nontrivial factor 8/7 with positive exponent, making that element reversible in M. The independent exact checker reports the counts above.

Discovery enumerated attainable normalized rooted triples by order, with children represented by bridge/cycle block ports, retaining one witness per triple. Cycles were even and of length at most eight. Nonnegative prime-exponent balance was sought using linear and integer programming. In the -8 relation the rational LP basic solution was reconstructed by exact linear algebra and cleared of denominators. Only the exact certificates, not the completeness or optimization of the search, are used in the theorem.

## 5. Remaining obstruction

The existence of a nontrivial reversible ratio for every even m is still unresolved. The new criterion isolates that one obligation; no multi-mark or additional number-field argument is needed for integers. The [general cactus zero-free theorem](cactus-all-blocks-zero-free-agent20.md) proves that a root -m requires maximum degree at least m, so the degree restrictions of the signed seed do not extend to actual root witnesses.

This proof adapts the repository's earlier reversible-ratio arithmetic and signed seed constructions to the genuinely more restrictive cactus class. The numerical certificates are new relative to the repository; external priority and independent mathematical review remain pending.
