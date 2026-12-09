# Jacobsthal and distinct-denominator obstruction: 43 greedy odd primes

Author-level partial result, Agent75, 2026-12-07. Independent review and scoped priority audit pending. No claim to solve unrestricted [MO 516491](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328).

## Theorem

Let M=2n-1 be positive odd, Q the greedy largest squarefree 2-dense divisor of 2M, and b the least even local period of the coprimality word of M. If Q has at most 43 distinct odd prime factors then b=Q, without restrictions on prime sizes or exponents. Equivalently a failure requires at least 44 greedy odd primes.

This improves the previous 24-prime theorem in [prime-support-agent75.md](prime-support-agent75.md). It uses the published bound H(43)=610 (Ziller, *New computational results on a conjecture of Jacobsthal*, [arXiv:1903.11973v2](https://arxiv.org/abs/1903.11973v2), Table 2, printed p.12), the existing A57 exact odd-core certificate, and a new exact finite search; it does not independently replay Ziller's computation.

## Reduction and notation

Use the elementary reduction from [dyadic-core-agent57.md](dyadic-core-agent57.md): when b<Q, necessarily 3|M, b=2u with u odd, all primes of u divide M, and f(t)=1 iff gcd(t,M)=1 depends only on t mod u for 1<=t<=4u. In particular g on the units mod u is invariant under multiplication by 2. Every odd prime of M at most 4u belongs to Q, since b<=Q and the next skipped prime is >2Q. Let p be the least prime of M not dividing u. There is such a prime <=4u if b<Q (otherwise every prime factor of Q is forced into u inductively by the greedy construction). The least positive dirty unit residue is exactly p, since its prime factors are not divisors of u and at least one divides M. Doubling a residue >u/2 gives a smaller residue, so p<u/2. Also p>=11 by the short-multiplier argument (every doubling coset has a representative <=u/2, allowing s<=8), and 3|u. These are the same preliminary facts as in the previous support proof.

Write R for the number of odd primes of Q. A unit is dirty when its g-value is zero. Any integer in [1,4u] coprime to u with all prime factors <p is clean, by minimality of p. Every dirty unit has all four lifts in [1,4u] dirty.

## 1. Jacobsthal restriction

For every integer a in [1,L], where L=floor(3u/p), either a is divisible by some prime q|u, or ap is a dirty unit in [1,4u]. In the latter case ap+u is a dirty unit as well, at most 4u. It is not divisible by p, so it has a prime divisor r of M, r>p, not dividing u, and r|Q.

Consequently [1,L] is covered by one residue class for each of the R-1 odd primes of Q other than p: class 0 for each q|u; class -u/p modulo each other prime r. All divisions here are modular and legitimate. The Chinese remainder theorem turns this into a gap for the product of those odd primes. More precisely, adding the prime 2 allows a consecutive gap of length 2L+1: cover each even position in 2,...,2L+2 by 2, and cover the odd positions 2a+1 using the transformed classes 2c+1 modulo the corresponding odd prime. CRT chooses a common translate making all these positions noncoprime to the product. Thus

    2L+2 <= H(R),     6u < H(R)p,

where H(R) is the maximum Jacobsthal function over products of R distinct primes (Ziller Definition 1.3). It is nondecreasing by extending any prime set. For R<=43, H(R)<=610. Hence u<610p/6. If p<=128 this gives u<13,014, already excluded by the A57 odd-core certificate for all odd u<=49,999. We can henceforth assume p>=129 and u>=50,001.

## 2. Distinct-denominator amplification

Put A=2^J with 4A<p<8A; equivalently J=floor(log2((p-1)/4)), so J>=5. Consider integers of the form d p+k u where 0<d p+k u<=4u, gcd(d,u)=1, and gcd(d,k)=1. Whenever d p is a dirty unit residue, each such integer is a dirty unit and p cannot divide it provided 0<|k|<p. Its factorization therefore supplies an omitted prime r>p dividing Q, with r not dividing u.

For any two different reduced slopes k/d and k'/d', a shared omitted prime would divide the nonzero determinant d k'-d' k. Since both lifts lie in (0,4u], the determinant has absolute value strictly less than 4 max(d,d') (both d,d' positive). If d,d'<=A then this is <p. Thus distinct reduced slopes with denominators at most A force distinct omitted primes >p. All selected k satisfy |k|<=A/2+4<p, since p/u<1/2; reduced k are nonzero except possibly d=1, for which we explicitly use k=1,2,3.

For d=1 use k=1,2,3. For each d=2^j (1<=j<=J), take the two odd k among the four consecutive integers with 0<d p/u+k<=4. All these residues are dirty by doubling invariance. This forces 3+2J distinct omitted primes beyond p.

Let P consist of the odd primes a<=min(A,4u/p), and m=|P|. If a|u, count one included prime a. Otherwise ap<=4u is a dirty unit, and so are all its doubling multiples as residues. For d=a there are at least c_a coprime k among the four consecutive integers, where c_3=2 and c_a=3 for a>=5. For d=a*2^j<=A, j>=1, at least one of the two odd k is not divisible by a (their difference is 2). Thus a not dividing u contributes at least c_a+floor(log2(A/a)) omitted primes. These slopes have denominators distinct from all other denominator families. The primes counted for included a|u and the omitted primes just forced are disjoint, and all are distinct from p.

We obtain the necessary inequality

    R >= 4+2J + m + sum_{a in P, a does not divide u} e_a,
    e_a = c_a + floor(log2(A/a)) - 1.

Since u/p>2 and A>=32, P contains 3,5,7 and m>=3. For R<=43 this gives J<=18. Furthermore 4u/p<2*610/3, so all primes in P are <=floor(1220/3)=406. All constraints are now elementary integer inequalities with bounded parameters.

## 3. Exhaustive search without a huge modulus census

The companion [C++ checker](../sims/jacobsthal-support-agent75.cpp) implements the following exhaustive enumeration. For each J=5,...,18, take the increasing list of odd primes <=min(A,406). Enumerate every initial-segment length m>=3 with 4+2J+m<=43. Let l be its last prime and h the next listed prime if one exists. Put E=43-4-2J-m. Every listed a<=l with e_a>E must divide u, and 3|u. Form the squarefree product F of these forced primes (including 3). The candidate u are odd multiples of F, with

    p_min=4A+1, p_max=8A-1;
    max(2p_min+1,ceil(l p_min/4)) <= u
       <= floor((610 p_max-1)/6),
    u <= floor((h p_max-1)/4) if h exists.

The latter upper bound is justified because the next prime is not in P. For every (J,m) the code asserts the upper bound <=5,767,168 by exact arithmetic; this is a finite checked bound, not an asymptotic estimate. If F exceeds the bound there are no candidates. Skip u<=49,999 by the prior certificate. Discard any remaining u for which sum of e_a over a in the segment not dividing u exceeds E.

For each u, enumerate all primes p in the inclusive interval

    max(4A+1, floor(6u/610)+1, floor(4u/h)+1 if h exists)
    <= p <= min(8A-1, floor((u-1)/2), floor(4u/l)).

These inequalities are precisely necessary for the chosen J and segment P, the Jacobsthal bound and p<u/2. No factorization assumption on u beyond the forced primes is needed; exponents are unrestricted. A prime p|u is excluded immediately.

For every remaining (u,p), start x=p and repeatedly replace x by 2x mod u until returning to p. Each x is a dirty unit by doubling invariance. A contradiction is obtained if x<p, or if one of x,x+u,x+2u,x+3u has largest prime factor <p (including the convention LPF(1)=1). Indeed it would be a clean unit by the preliminary reduction. The LPF array is constructed by ascending exact prime sieving; all indices <=4*5,767,168. This is purely integer arithmetic. The checker includes two logically sound fallback tests using dirty unit multiples and clean small unit orbits; neither was used in the actual replay.

## 4. Replay result

Compile with

    g++ -O3 -std=c++17 jacobsthal-support-agent75.cpp -o jacobsthal-support
    ./jacobsthal-support 5 15
    ./jacobsthal-support 16 18

Local execution on 2026-12-07 completed as follows (moduli are counted with multiplicity across segment choices; candidate pairs are enumerated primes, not all integer p).

| J | candidate modulus records | pairs | smaller orbit residue | smooth lift |
|---:|---:|---:|---:|---:|
| 5–10 | 0 | 0 | 0 | 0 |
| 11 | 58 | 7,525 | 31 | 7,494 |
| 12 | 2,684 | 1,389,644 | 493 | 1,389,151 |
| 13 | 605 | 566,919 | 127 | 566,792 |
| 14 | 1,210 | 2,137,127 | 345 | 2,136,782 |
| 15 | 2,422 | 8,049,869 | 1,032 | 8,048,837 |
| 16 | 4,844 | 30,559,521 | 2,988 | 30,556,533 |
| 17 | 9,680 | 115,779,355 | 8,960 | 115,770,395 |
| 18 | 17,477 | 412,251,399 | 5,490 | 412,245,909 |

Total 570,741,359 pairs, zero failures, no p|u exclusions and no fallback use. This exhausts the necessary conditions for R<=43 and establishes the theorem, conditional only on the already-published Jacobsthal computation and prior exact core certificate, not on any unproved analytic conjecture.

## 5. Further general consequence

For unrestricted R the same argument gives u/p < H(R)/6 and, for p>=129, R>=4+2J+3, hence J<=(R-7)/2 and p<2^(floor((R-7)/2)+3). For any fixed R this gives an effective finite search with unrestricted prime sizes/exponents. Combining the standard Iwaniec bound H(R) << (R log R)^2 with these inequalities gives u << (R log R)^2 2^(R/2). This is a genuine restriction on the odd period core, not a proof of the unrestricted local lemma. Next improve the uniform support count and replace the R=43 Jacobsthal table cutoff with a direct explicit sieve bound adapted to omitted primes.
