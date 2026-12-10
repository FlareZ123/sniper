# Seven exact signed-base exclusions and the 100-million prime-order sieve

Agent111, issue #4199. Author-level companion to [the full 19-adic allocation](quotient-nineteen-exponent-descent-agent111.md). Independent review pending. No new original-problem count. Retain A22's cutoff s >= 562519 and all prior exclusions.

## Exact divisor census

Write a = sigma 3^s, x = |a|, q = a-1, M = |R18(a)|, N = R19(a), B = 1+aqk, C = ak-1. Every candidate has k != 0, k C | M, B | N, q | k^2-k-18. The earlier normalization gives c=2 mod 3, hence |c| >= 1. In M = |k C [1+q(k-1+cB)]|, we have |C| >= (x-1)|k|, |B| >= x|q||k|-1, and |1+q(k-1+cB)| >= (x q^2-3|q|-1)|k|. Thus

    |k|^3 <= M / [(x-1)(x q^2-3|q|-1)].

Also k^2-k-18 never vanishes for integer k; hence |q| <= |k|^2+|k|+18. These exact bounds apply to every selected base. By the prior sign and allocation lemmas, negative a permits only positive k, positive odd s only negative k, and a=1 mod 19 only positive k. The full 2-part of M is either in k or not, and is in k if a=3 mod 4. For a != 1 mod 19, k carries the full 19-part of M if positive and none if negative; for a=1 mod 19, that part is trivial. Write k = eps D u v, where D is the fixed 2/19 allocation and u,v are divisors formed from two disjoint prime subsets of M. Every prime factorization is product-checked and all primes are recursively certified below.

Let Q be a certified odd divisor of |q| (a partial factorization suffices); gcd(Q,M)=1 since R18(a)=18 mod q and 3 does not divide q. Compute the complete roots r of r^2-r-18 modulo Q. For prime p != 73 there are either zero roots or exactly two distinct roots obtained from square roots of 73 and simple Hensel lifting. At p=73 the single root is 37 modulo 73 and cannot lift modulo 73^2, since (2r-1)^2=73 mod 73^2 is impossible. The CRT combines all root sets.

Generate both divisor lists with cutoff |k|max/D; every eligible u,v survives the cutoff since both are at least 1. Index one list by residue modulo Q. For each member u of the other list and each root r, retrieve precisely the matching v from its bucket

    v = eps r (D u)^(-1) mod Q.

Test full height and q-congruence, k C | M, B | N, then the original terminal equation. No candidate survives adjacent-factor divisibility in any of the seven cases. This does not assume Q is a full factorization, use probable primes, or use floating-point height calculations. The signed bases excluded are (s,sigma)=(14,+),(16,-),(19,-),(22,+),(23,-),(28,-),(38,+). The largest MITM lists (28,-) have 157137 and 84708 entries. For (14,+) exactly one hit survives full q-congruence and height, but not k C | M; no hits survive those first tests in the other cases.

## Recursive prime certificates

Small primes are checked by trial division. For an odd claimed prime n, factor products F | n-1 and G | n+1 are recursively prime-certified. Standard multiplicative-order witnesses for each prime power of F give F | r-1 for every prime divisor r of n. For G, work in the ring (Z/nZ)[sqrt(D0)] with gcd(2D0,n)=1. A witness z=x+y sqrt(D0) has norm one and z^(n+1)=1, and for each prime l of the relevant factor product its power z^((n+1)/l) is not 1 modulo any r | n. This last assertion is exactly the gcd of n and both difference coordinates being 1. Over F_r the quadratic algebra is split or a field; in either case the norm-one group has order r-1 or r+1 respectively. The same D0 is used for all G witnesses, so for each r the full G divides r-1 or r+1 with a consistent sign. Witness exponents recover the full listed prime powers. Consequently every r is 1 mod F and +/-1 mod G.

If F^2>n or (G-1)^2>n, no prime factor can be <= sqrt(n). The cubic improvement is exact: F^3>n forces any composite n to be (1+Fx)(1+Fy), x,y>=1. Then (n-1)/F=Fxy+x+y and x+y<F (otherwise xy>=x+y-1>=F-1, contradicting n<F^3). Euclidean quotient and remainder give xy and x+y, and the discriminant must be a nonnegative square. Similarly G>2, (G-1)^3>n forces two factors of opposite signs modulo G: n=(Gx+1)(Gy-1). Here xy<G, because if xy>=G then n>=G(G-1)xy+G-1>(G-1)^3. Hence |y-x|<G, and (n+1)/G=Gxy+y-x. There are just two possible differences, determined by the remainder, and the corresponding discriminant (y-x)^2+4xy must be a square giving positive integral x,y. The final alternative uses the two exact CRT progressions modulo lcm(F,G), trial-dividing every candidate <= sqrt(n) whenever the list has at most 10000 entries. Each acceptance is thus a proof of primality. The factor and witness data are supplied, not inferred from a primality oracle. Some factors were suggested by the public Cunningham Project tables (https://homes.cerias.purdue.edu/~ssw/cun/pmain126.txt); verification uses only supplied products and witnesses.

Reproduce the seven cases from the sims directory, without Python -O:

    gzip -dc q19_Mcert111.json.gz > /tmp/q19_Mcert111.json
    python q19_mitm111.py /tmp/q19_Mcert111.json

Exact replay checks 274 distinct primes recursively. Rows report sign, exponent of 2 in k, two list sizes, root count, bucket hits, height/full-q hits, adjacent-factor hits, R19 hits, terminal hits. All terminal hits are zero. The compact supplied certificate has 127 nontrivial prime records.

## Combined finite residual

Run the earlier C++ sieve with the same six certified cores but raise its prime bound to 100000000:

    python q19_core_cert111.py q19_core_cert111.json > /tmp/cores111
    g++ -O3 -std=c++17 q19_exponent_sieve111.cpp -lgmpxx -lgmp -o /tmp/q19
    /tmp/q19 562518 100000000 list < /tmp/cores111 > /tmp/residual111

It reports 2,880,870 bad primes, of which 199,005 have bounded order; the prime-order and cyclotomic sieves leave 87,171 positive and 119,602 negative cases. Full 19-adic allocation plus the six core descents leaves 32,446 positive and 60,010 negative cases. Remove twelve surviving earlier exclusions (all s<=13, (20,-), positive s=19^e), and the seven new exact signed-base exclusions above. The combined outstanding finite remainder is **32,438 positive + 59,999 negative = 92,437**, a reduction of 30,181 from A22's 122,618 and of 19,398 from the first A111 checkpoint. No claim that these remaining bases satisfy the equations; they merely escape the current exclusions. The smallest remaining signed exponent is (26,+). The complete quotient-19 branch is still open.
