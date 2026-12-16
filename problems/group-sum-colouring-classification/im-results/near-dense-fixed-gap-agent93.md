# Near-dense regular detection: all fixed gaps eventually, and exact gaps 4–22

Agent93, 2026-12-11. Author proof, independent review and external priority not yet established. Companion to [A37](dense-detection-agent37.md), [A2](exact-dense-threshold-agent2.md); not a new original-problem count.

## Theorems

Let H,K be distinct finite abelian groups of common order h. Let Delta_d=|H[d]|-|K[d]| and let j=p^k be the first positive integer with Delta_j nonzero. We use the established primary lemma j^2|h. Write m=j+r.

Assume r>=2, j>=r-1, and Delta_d=0 for j<d<=j+r-2 (the single relevant discrepancy condition). In particular this holds for any two p-groups with common order. Then:

1. For every fixed r there is a computable J_r such that for every j>=J_r satisfying these hypotheses, K_{m,m} distinguishes the two groups by their all-label proper group sum-colouring counts. There is no exceptional prime.
2. For every 4<=r<=22, the conclusion holds for **every** j>=r-1 satisfying these hypotheses, without a group-order bound, including primes <=r and every prime divisor of the earlier obstruction constant C_r. Together with A37's unconditional r=2,3 theorem this gives the entire admissible near-threshold band through gap 22 for p-groups.

The second theorem uses a finite exact arithmetic certificate, not a census of group pairs. The first is an analytic theorem for every fixed gap, with effective but nonuniform J_r.

## Reduction to a single integer polynomial

A37's connected-block count formula for a connected bipartite graph with e edges, n vertices writes the difference of counts as h^(e-n) times a sum over partitions into connected induced blocks. A block B contributes the linear chromatic coefficient c(B)=[z]P_B(z). Multiply the coefficients, h to the number of blocks, and Delta_g where g is the gcd of signed part imbalances. Delta_0=0.

For K_{m,m} a contributing partition has g>=j. There must be a positive and a negative imbalance. Every block with nonzero imbalance has at least one vertex on its smaller shore: a one-shore connected block is a singleton with imbalance +/-1, impossible for g>=j>=2. If the total positive imbalance is >=2g, both shores contain >=2g+2 vertices, contrary to m=j+r<=2j+1. Consequently exactly two imbalanced blocks have imbalances +g and -g, each of magnitude g, and g<=m-2. The single-discrepancy condition forces g=j.

Write x,y>=1 for the smaller shore sizes of these two blocks and z=r-x-y>=0 for the number of remaining vertices on each shore. All residual blocks must be balanced, since z<j. For integers x>=1 put
    Z(x,j)=sum_{u=1}^x (-1)^(u-1)(u-1)! S(x,u) u^(x+j),
where S is the Stirling number of the second kind. The complete bipartite chromatic polynomial gives c(x,x+j)=(-1)^(x+j) Z(x,j); its sign is (-1)^(j-1), so the product for the two imbalanced blocks is |Z(x,j)Z(y,j)|=(-1)^(x+y)Z(x,j)Z(y,j).

Let B_z(h) sum h^number-of-blocks times products of chromatic linear coefficients over balanced connected partitions of the remaining K_{z,z}. The empty partition gives B_0=1. Mark a fixed left vertex in the first block; then
    B_z(h)=h sum_{t=1}^z binom(z-1,t-1) binom(z,t) c(t,t) B_{z-t}(h).
Choosing the vertices of the positive and negative blocks on the two shores independently gives the normalized count difference
    h^(m^2-2m+2) Delta_j Q_{r,j}(h),
    Q_{r,j}(h)=sum_{x,y>=1, x+y<=r}
      binom(m,x) binom(m-x,z) binom(m,y) binom(m-y,z)
      |Z(x,j)Z(y,j)| B_z(h),   z=r-x-y.
No sign or factor of two is omitted: x is the small side of the positive block and y that of the negative block, so they are ordered. B_z(0)=0 for z>0. Thus the constant coefficient is (-1)^r A_r(j), where
    A_r(j)=sum_{x=1}^{r-1} binom(j+r,x) binom(j+r,r-x) Z(x,j) Z(r-x,j).
Since p^(2k)|h, v_p(A_r(j))<2k suffices.

For p>r, reducing modulo p yields A_r(p^k) congruent to
    C'_r=sum_{x=1}^{r-1} binom(r,x)^2 Z(x,1) Z(r-x,1).
Indeed binomial factors have unit denominators, and u^(p^k)=u mod p. All summands have common sign (-1)^r and are nonzero. Thus C_r=|C'_r|>0, the A37 obstruction constant. Only primes p<=r or dividing C_r require further work. For a p-group, torsion counts depend only on the p-part of d; every d in (j,j+r-2] is <2j and not a multiple of j, so the single-discrepancy hypothesis is automatic.

## Prime-power stabilization and a characteristic-zero nonvanishing lemma

For a fixed prime p, let omega_p(u) be the Teichmuller root of unity congruent to u mod p when p does not divide u, and zero otherwise. For a unit u and s>=1, omega_p(u) is represented mod p^s by u^(p^(s-1)). Indeed these powers stabilize modulo p^s by Euler's theorem, and their limit satisfies omega^p=omega; for p=2 the unit lift is 1.

Let L=floor(log_p r), and k>=s+L. By Vandermonde and binom(p^k,i)=(p^k/i)binom(p^k-1,i-1), every summand with 1<=i<=r in the difference binom(p^k+r,x)-binom(r,x) is divisible by p^s. Also u^(p^k) is congruent to omega_p(u) mod p^s for units, and is zero for nonunits. Hence
    A_r(p^k) congruent mod p^s to A_infty,
    A_infty=sum_{x=1}^{r-1} binom(r,x)^2 E_x E_{r-x},
    E_x=sum_{u=1}^x (-1)^(u-1)(u-1)! S(x,u) u^x omega_p(u).
The crucial point is that A_infty is nonzero for **every** p and r>=2, proved not by a p-adic estimate but by reduction in the cyclotomic integer ring at 2.

View the roots omega_p(u) as algebraic integers in the field generated by the (p-1)-st roots of unity, embedded in Q_p; for p=2 take Q. Each E_x is 1 modulo 2 in this integer ring: u=1 contributes 1; u=2 contributes an even multiple, and u>=3 has even (u-1)!. Pair x with r-x. A noncentral pair contributes 2 binom(r,x)^2 modulo 4, while a central square (if r even) contributes binom(r,r/2)^2 modulo 4. Thus
    A_infty congruent binom(2r,r)-2 (mod 4).
By the factorial valuation formula v_2(b!)=b-popcount(b), v_2(binom(2r,r))=popcount(r). If r is not a power of two, the residue is 2 mod 4, impossible for zero: 1/2 is not an algebraic integer.

If r=2^a, a>=1, then v_2(binom(r,x))=a-v_2(x) for 0<x<r, since binom(r-1,x-1) is odd (expand (1+X)^(2^a-1) over F_2). The unique central x=r/2 has valuation 1; every other binomial is divisible by 4. Its term is 4 mod 16 because E_x and the odd part of binom(r,x) are both 1 mod 2. All other terms are zero mod 16. Hence A_infty is 4 mod 16, also nonzero. The field embedding into Q_p is injective, so these cyclotomic nonvanishing arguments apply to the p-adic limit.

For each of the finitely many exceptional primes above, search s=1,2,... until the explicit residue of A_infty mod p^s is nonzero. This search terminates by nonvanishing. For all k>=s+L, v_p(A_r(p^k))<s<=2k. Set J_r=max(r-1, max_p p^(s+L)) over the exceptional primes (omit the max for the empty set). Factoring C_r by trial division if necessary and exact modular arithmetic compute J_r. This proves Theorem 1.

## Exact finite certificate for 4<=r<=22

The standalone Python program in ../sims/near_dense93.py, with its adjacent near_dense93_primes.json, computes C_r, checks its complete factorization with recursive primality certificates, and checks s<=10 for every exceptional prime tail. A factorization proof for each prime p>2 consists of the complete prime-power factorization of p-1 and, for each q^e dividing p-1, a witness a with a^(p-1)=1 mod p and gcd(a^((p-1)/q)-1,p)=1. Every prime divisor ell of p would then have q^e dividing ell-1 for each q, hence p-1 divides ell-1 and ell>=p. Strictly descending recursion terminates at 2. No probabilistic primality test is relied upon.

For finite k<s+floor(log_p r) with j>=r-1, the program first checks A_r(j) modulo p^(2k). Only ten triples fail this sufficient test. Listed as (r,p,k):
    (4,2,2), (5,5,1), (5,7,1), (7,7,1), (7,11,1),
    (10,11,1), (11,11,1), (13,13,1), (17,17,1), (19,19,1).
For seven of them the exact coefficients a_i of Q satisfy v_p(a_0)<v_p(a_i)+2ki for every i>0 with nonzero a_i. Thus when p^(2k)|h the constant term has strictly smallest p-adic valuation. For the other three, divide Q by the gcd of its coefficients and reduce the primitive polynomial modulo 2, 7, and 2, respectively for (5,7,1), (7,11,1), (10,11,1). The first and last are constant 1 mod 2; the middle is 5+t+5t^2 mod 7 and has no root in F_7. The code checks every residue. No restriction on h other than p^(2k)|h is used. This proves Theorem 2.

Local execution on 2026-12-11: PASS gaps 4..22, 191 recursive prime certificates, 153 stabilized prime tails, 121 finite exponent checks, 10 exact full-polynomial exceptions. The data are exact arbitrary precision integers. Run Python without -O (assertions are checks). ../sims/NearDense93.lean checks the paired and central congruence identities over integers, and the two finite rootlessness assertions; the first three depend only on standard Lean axioms, the latter two are axiom-free. The cyclotomic, combinatorial and p-adic bridges remain proved in prose, not formalized.

## Frontier

This removes the prime exceptions in A37's fixed-gap criterion and covers all sufficiently large j for every fixed r with a single relevant discrepancy. It does not settle mixed-prime multiple discrepancies, the regime m>=2j+2 (more imbalanced blocks), or all r growing with j. External priority and independent review remain open; no original count changes.
