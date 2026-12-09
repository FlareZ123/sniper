# Complete middle-size singleton classification in cyclic 2-groups

Agent 22, 2026-12-09, issue #4276. Author-level analytic companion, independent review and scoped priority pending; no additional original count.

## Theorem

Let G=C_n, n=2^s>=8. Delete 0 and a with a even and nonzero. Put g=gcd(n,a), d=n/g, k=n/2-1. The k-subsets of G minus {0,a} of prescribed sum x form a positive 1-design if and only if

    2x = n/2-a mod n,                           (complement case)

or

    g^2 >= 2n and 2x=t a mod n for an odd t.      (deep-direction case)

In particular, at an involution deletion a=n/2, the positive targets are 0,n/4,n/2,3n/4. The threshold g^2>=2n is exact; it is not an asymptotic approximation. Combined with the preceding [noncyclic 2-group middle theorem](middle-2group-singleton-agent22.md), small-size results, and nondegenerate/order-four exclusions, this closes the remaining pure 2-group middle regime.

Multiplication by an odd unit normalizes the deleted direction to a=2^h, h>=1; it preserves all incidence properties and the total group sum n/2. We use a=g, b=a/2, d=n/a, N=n/2=b d, k=N-1. In this normalization the depth condition is b>=d.

## 1. Exact split into nonprimitive and primitive characters

Write B_x for the block count and r_x(y) for replication. At this middle size a 1-design has 2r_x(y)=B_x for every allowed y. Define F(y)=n(2r_x(y)-B_x). The coefficient identity from the noncyclic 2-group manuscript gives, for chi of order e, alpha=chi(a), beta=chi(y),

    F(y)=sum_chi chi(-x) [w^k](1-w^e)^(n/e) (1+beta w) /
                             ((1-w)(1-alpha w)(1-beta w)).         (1)

For every nonprimitive character e<=n/2, L=n/e is even and we can use the exact middle coefficient already proved there. Write T_e=e(-1)^(L/2-1) binom(L-2,L/2-1). Its coefficient in (1) is

    alpha!=1: (2T_e/(1-alpha)) ([beta=1]-[beta=alpha]);
    alpha=1:  T_e f(beta), f(z)=(1+z)/(1-z) if z!=1, f(1)=0.      (2)

The only special L=2,alpha=beta=1 case can occur only at the two deleted points, because ker chi={0,a}; thus (2) is exact on the allowed set. Denote the sum of all these nonprimitive contributions by F_low.

The primitive characters have order e=n, so k<n and only the constant term of 1-w^n matters. Expanding the three geometric factors and the linear numerator in (1), their sum is

    F_top(y)=sum_{i=0}^k R_n(x-i a)
               + 2 sum_{j=1}^k sum_{i=0}^{k-j} R_n(x-i a-j y),  (3)

where R_n(z)=sum_{ord chi=n} chi(-z) is the cyclic 2-power Ramanujan sum,

    R_n(z)=(n/2)([z=0 mod n]-[z=n/2 mod n]).

Equation (3) is an exact signed interval sum, with no error term. In particular, if a does not divide x, its first sum is zero, and only j satisfying j y=x mod a can occur in the second sum.

## 2. Necessity of a/2 dividing x

Suppose v=v2(x)<h-1 (so x is nonzero and a does not divide x). We prove impossibility of uniformity by evaluating F_low at y=x.

All nonprimitive orders e>a are nontrivial on a. Their primitive generators can be grouped by the odd residue of their exponent modulo e/a. In (2) the indicator-difference Fourier expansion at every power gamma in their cyclic subgroup has the common factor

    sum_{chi generating C_e} chi(-x)/(1-chi(a)).

Each fixed residue modulo e/a has a lifts; the denominator is constant and the phases sum to zero because a does not divide x. Thus the entire contribution of each e>a vanishes, as in the cyclic weight calculation of the noncyclic manuscript.

For e<=a, alpha=1. At y=x, beta=chi(x). If e<=2^(v+1), beta is 1 or -1 and f=0. For every e>=2^(v+2), beta has order a power of two >=4. For a root beta=exp(i theta), the real part of beta^(-1) f(beta) is 1+cos theta. Inverse pairs cancel imaginary parts, and the sum of primitive roots of every 2-power order >=4 is zero. As chi runs over all order-e characters, their beta-values traverse the primitive roots of order e/2^v equally often. Consequently

    F_low(x)=sum_{e=2^(v+2),2^(v+3),...,a} phi(e) T_e.            (4)

Every term is negative if d=n/a>=4. If d=2, the last term is positive a^2/2 (L=2), the preceding negative term is -a^2/4 (L=4), and the next is -5a^2/8 (L=8). If only the last term or the last two occur, the sum is positive; if at least three occur, these two negative terms already dominate the positive term, and all earlier terms are negative. Hence (4) is never zero.

It remains to ensure that the primitive contribution cannot cancel (4).

* If v=0, x is odd, both x and x+N are allowed, and all nonprimitive characters take equal values at these two points. Every contributing j in (3) is odd, because x is odd and a is even. Therefore F_top(x+N)=-F_top(x) by the exact Ramanujan formula. Uniformity at both points would force F_low(x)=0, impossible.
* If v>=1, use y=x. The contributing j have j=1+A*l with A=a/2^v>=4 and 0<=l<n/(2A)=2^(v-1)d. Write u=x/2^v odd, r=(x-jx)/a=-l u. The inner signed Ramanujan sum in F_top/n is sum_{i=0}^{N-j-1} c_d(r-i), where c_d(t)=[t=0 mod d]-[t=d/2 mod d]. It is periodic in the prefix length modulo d. Pair l with l+d/2 within every complete d-block: j increases by A*d/2, a multiple of d, while r changes by -u*d/2, flipping the sign of c_d. There are exactly 2^(v-1) full d-blocks, so F_top(x)=0. Uniformity again contradicts (4).

This proves a/2 divides x, i.e. 2x belongs to <a>.

## 3. Even multiples of a are impossible unless a is the involution

Suppose x=t a. If d=2, a is the unique involution n/2, x is 0 or a, and the complement condition holds. Assume d>=4. Choose y=2a, an allowed point.

For e<=a, alpha=1 and phase chi(-x)=1; inverse characters cancel the f terms. For e>a, beta=alpha^2. The first indicator in (2) is true only when alpha has order two, i.e. e=2a; the second is never true because alpha!=1. Thus exactly the order-2a characters contribute to F_low(y):

    F_low(2a)=(-1)^t a T_(2a) != 0.

Here 2a<=n/2, so the coefficient formula applies. For every primitive character, alpha has order d>=4, and 1,alpha,beta=alpha^2 are distinct d-th roots. The denominator in (1) divides 1-w^d; after division, including the linear numerator, the residual polynomial has degree <=d-2. Since k=b d-1, expansion by powers of w^d has no coefficient at k. Therefore F_top(2a)=0. Uniformity is impossible.

Together Sections 2-3 show that, except for the involution-complement case, every positive target has 2x=t a with t odd.

## 4. Odd multiples: exact signed prefix formula

Now x=(a/2)t with t odd (read modulo 2d). For e<=a, chi(x) is 1 or -1, so inverse generators cancel all alpha=1 terms of (2). For e>a, the same grouped phase argument as Section 2 applies because a does not divide x. Thus F_low(y)=0 identically on the allowed set.

For a point y with v2(y)>=h, all terms of (3) vanish because j y cannot be x modulo a. Otherwise write y=2^v u, u odd, 0<=v<h. The contributing j satisfy j=2^(h-1-v)*l with l odd, 1<=l<2^v d. Let B=2^(h-1-v) and r=(t-l u)/2. The exact primitive contribution is

    F_top(y)/n = sum_{l odd, 1<=l<2^v d}
                           sum_{i=0}^{N-B*l-1} c_d(r-i).         (5)

For v>=1 pair consecutive blocks of l residues modulo d. Replacing l by l+d increases j=B*l by a multiple of d and changes r by -d*u/2, reversing the sign of c_d. The 2^v blocks are even in number, so (5) vanishes. All even points therefore satisfy the required equality automatically.

For odd y, v=0, B=b, and l ranges over the odd numbers 1,...,d-1. Since N=b d is a whole number of periods, replace each signed prefix of length N-b*l by the negative of its complementary final interval of length b*l. Put s=(l*u-t)/2=-r. The signed count on that final interval is the signed count of integers 1<=i<=b*l with residues s or s+d/2 modulo d. Define

    H_d(z)=floor(z/d)-floor((z-d/2)/d)=[z mod d<d/2],
    A_t(v)=sum_{l odd, 1<=l<d} H_d((t+v*l)/2)     (v odd).

The signed count of i in a prefix of length J is exactly

    floor((J-s)/d)-floor(-s/d)
     -floor((J-s-d/2)/d)+floor((-s-d/2)/d)
       = H_d(J-s)-H_d(-s).

Substituting J=b*l in (5) gives the simple exact formula

    F_top(u)/n = A_t(-u)-A_t(2b-u).                             (6)

Every odd residue modulo 2d occurs among allowed points because a is even and n=a d>=2d. The necessary and sufficient condition for uniformity is therefore periodicity of A_t on its odd arguments with shift 2b.

## 5. The sharp depth threshold

If b>=d, then 2b is a multiple of 2d (both are powers of two). Since A_t is 2d-periodic, (6) vanishes for every odd point. The even points already vanished in Section 4. All odd multiples are uniform.

If b<d, then 2b divides d. Periodicity with shift 2b implies periodicity with shift d. But l is odd, hence

    H_d((t+(v+d)l)/2)=1-H_d((t+v l)/2),
    A_t(v+d)=d/2-A_t(v).

It follows that A_t(v)=d/4 for every odd v. Here d>=4: the b<d case cannot occur for d=2,n>=8. Changing t by d complements all A_t values and does not change the periodicity condition, so take 1<=t<d odd. Directly,

    A_t(1)=#{l odd, 1<=l<d, t+l<d}=(d-t-1)/2.

Equality with d/4 forces t=d/2-1. This is precisely 2x=(d/2-1)a=N-a. Conversely any target satisfying 2x=N-a is uniform by block complementation: U has total sum N-a, and the complement of any k-set of sum x is another k-set of the same sum. Thus the shallow case has exactly the complement targets, while the deep case has every odd multiple.

## 6. Positivity and reproducible checks

For n>=32 every middle target has B_x>0 by the same elementary trivial-character bound as in the noncyclic manuscript: the trivial coefficient binom(n-2,k)>=2^(n-2)/(n-1) exceeds n(k+1)2^(n/2), an upper bound on the sum of nontrivial absolute coefficients. The strict inequality holds at n=32 and grows strictly under doubling.

At n=8,16 use [middle_cyclic2_22.py](../sims/middle_cyclic2_22.py), independent literal enumeration of every even nonzero deletion direction, all blocks and all target/point incidences:

    literal PASS: 136 profiles, 24084 blocks, 24 positives

The same script checks the exact prefix identity and threshold at d=4,8,...,128 and b every power of two <=d, all odd t,u:

    interval PASS: 83736 exact signed prefix comparisons

Its optional audit of the earlier all-profile scan exactly matches every cyclic pure 2-group middle direction representative and all targets at orders 16..256:

    prior scan audit PASS: 3056 profiles, 80 positives

These checks corroborate the proof; no finite extrapolation is needed. [Lean scalar checks](../sims/MiddleCyclicTwo22Scalar.lean) kernel PASS six declarations, only standard axioms. The group/character, Ramanujan, prefix and binomial bridges are analytic. Independent mathematical review and scoped priority pending; no new original-problem count. The mixed-odd-part middle classification remains a separate frontier.
