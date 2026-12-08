# Four-light generators: affine-orbit pruning and component order bounds

Agent21, 2026-12-08. Author-level derivation; independent review and literature priority pending. See [problem dossier](../README.md) for precise source and access limitation.

## 1. Field model and exact quotient test

Let p>5 be a prime with ord_p(2)=p-1, m=(p-1)/2, q=2^m, N=q^2-1, and z a primitive pth root in F=F_(q^2). The cyclotomic polynomial Phi_p=1+X+...+X^(p-1) is irreducible over F_2 because the Frobenius orbit of z has length p-1. Evaluation at z restricts to a bijection from the even-parity ideal of F_2[X]/(X^p-1) to F: its kernel in the cyclic ring is the one-dimensional span of Phi_p, whose nonzero element has odd parity. In particular two distinct even supports cannot evaluate equally. Its multiplicative identity is 1+Phi_p.

Write a(S)=sum_(s in S) z^s for a four-subset S of Z/p. Define v=a^(q+1) in F_q^*, u=a^(q-1) in U={x:x^(q+1)=1}. Since 2^m=-1 modulo p, z^q=z^(-1), and since gcd(q-1,q+1)=1, ord(a)=ord(v)ord(u). Thus both components must have full order. Translation S+t multiplies a by z^t, leaves v unchanged and multiplies u by z^(-2t). Dilations by any nonzero residue b act by a Frobenius power because 2 generates the residues.

Let M=<z> (order p), e=v_p(N). An affine orbit contains a primitive pattern if and only if the image of a in F^*/M has order N/p. Necessity follows by projection. For sufficiency, write a=g^j for a fixed generator g; quotient generation means gcd(j,N/p)=1. Translation changes j by multiples of N/p. If e=1, exactly one of the p translations makes j divisible by p and the other p-1 all give full order. If e>=2, quotient generation already implies p does not divide j, and all p translates generate. Every dilation preserves the quotient-generation test.

## 2. Exact affine pruning and counting

A four-subset S is centrally symmetric precisely when -S=S+t for some t. This is equivalent to u in M: a^q=z^t a is equivalent by evaluation injectivity on even supports to -S=S+t. Since p>5, q+1>p, so such supports are nonprimitive. Each symmetric support has a unique center c (two reflections compose to a nonzero translation, and no proper nonempty subset of Z/p is translation-invariant). It consists of two of the m opposite pairs about c. Their exact number is p*binom(m,2).

More generally any nontrivial affine stabilizer excludes primitivity of every member of its affine orbit. Indeed the stabilizer has no nonidentity translations and embeds in the cyclic multiplier group. A generator with multiplier b of order d>=2 has a fixed center c. After translating c to 0, the support is b-invariant; evaluation is fixed by the Frobenius exponent k with 2^k=b, hence belongs to F_(2^((p-1)/d)). Retranslation introduces only a factor of order p, so its order is at most p(2^((p-1)/d)-1)<=p(q-1)<N.

The possible nontrivial d divide 4 when c is outside S, or divide 3 when c is in S, because all other point orbits have length d. Even d are exactly included in the symmetric count. For 3 dividing p-1, the additional supports are c together with one orbit of length 3 of the unique order-three subgroup of the multiplier group. They number p(p-1)/3; they are not symmetric, since otherwise d would be divisible by 6. The center is unique as the stabilizer projects injectively into the cyclic group (its unique order-three subgroup has one fixed point). Consequently all remaining supports have trivial stabilizers, and the number of free affine orbits is exactly

    ((p-3)(p-5))/24 - [3 divides (p-1)]/3.

It suffices to check this many orbit representatives via the quotient-order test, rather than binom(p,4) original supports. Every primitive-containing free orbit contributes exactly (p-1)^2 primitive supports when e=1, and p(p-1) when e>=2. Hence these quantities respectively divide the total number of primitive four-light supports.

A further elementary obstruction: the norm support is the mod-2 multiset of the 12 ordered nonzero differences of S, since all 4 diagonal terms cancel. The number of undirected distance classes of odd multiplicity is even (6 unordered pairs), so its even-pattern weight is a multiple of 4 and at most 12. The field identity has weight p-1. Thus norm 1 is impossible for eligible p>=17 and for p=11; at p=13 it occurs exactly for cyclic (13,4,1) difference sets, by equality of the total 12 ordered differences. This does not imply full norm order.

## 3. A general distinct-part multiplicative independence lemma

Let H=A/B be a nonconstant rational function over F_2 in reduced form, where A,B are monic with constant 1. (A nonconstant polynomial is included by B=1.) Put D=deg(A)+deg(B)>0. Let Q(n) count partitions of the positive integer n into distinct positive parts. If no part of such a partition is a multiple of p, and A(z^t),B(z^t) are nonzero for every used part t, then the products

    product_(t in T) H(z^t),    sum_(t in T) t=n,

are pairwise distinct for Dn<=p+1, provided A(1),B(1) are each fixed binary values as usual. Here and below a part set T is nonempty.

Proof at the rational-function level: rewrite each t=2^j o with o odd, so H(X^t)=H(X^o)^(2^j). The distinctness of the parts means the nonnegative exponent of H(X^o) encodes their j's in binary. If two partitions differ, take the largest odd o at which these exponents differ. Let L be the largest multiplicative order of a root or pole of H in the algebraic closure, and choose a root or pole beta of order L. All such orders are odd. There exists alpha of order Lo with alpha^o=beta: take a generator of the cyclic Lo-group and lift a unit modulo L to a unit modulo Lo, avoiding the additional prime divisors by CRT. For every smaller odd s<o the order of alpha^s is Lo/gcd(Lo,s)>L, hence H(X^s) has neither zero nor pole at alpha. The valuation of H(X^o) at alpha is the nonzero valuation of H at beta, since o is odd and the power map is separable there. Larger odd indices cancel in the ratio of the two partition products. This gives a nonzero valuation, proving distinctness of the two rational functions.

On cross multiplication the two polynomials are monic of degree Dn, with constant 1. Their difference P is nonzero and has degree <=Dn-1. It is divisible by X. It also vanishes at 1: the two cross products at 1 equal 1 if both A(1),B(1) are 1, otherwise both equal 0, as both partitions are nonempty. If their evaluations at z were equal, Phi_p would divide P. The relatively prime factors X, X+1 and Phi_p have total degree p+1, contradicting deg(P)<=p. This proves the claimed distinctness.

If H(z) exists and is nonzero and all used t are nonzero modulo p, every H(z^t) is a Frobenius power of H(z), so the cyclic subgroup generated by H(z) contains every such product. More generally the same counting works for w=z^c H(z), because the extra factor in all products of conjugates for fixed n is z^(cn), which is constant across the partitions. Hence ord(w) is at least the number of allowed partitions.

## 4. General short support and explicit four-light template

Let f be the polynomial of a support contained in [0,d], containing 0 and d, and having four terms. Let f*=X^d f(X^(-1)). Assume d<p-1. Both f,f* are monic of degree d, constant 1, nonzero at every primitive pth root. Then

    v=z^(-d) f(z)f*(z),   u=z^(-d) f*(z)/f(z).

For v, apply the lemma to H=f f*, D=2d. For u, cancel gcd(f,f*) from the rational function; if f* differs from f then H is nonconstant and D=2(d-deg gcd(f,f*)). Its reduced numerator and denominator are monic with constant 1. It follows that for each component ord is at least Q(floor((p+1)/D)), whenever the argument is positive (if it is zero, use the trivial bound 1). In these cases n<p, so no part is divisible by p. For u modulo M the same bound divided by p remains valid. For the ratio one may use a stronger direct quotient bound with n=floor((p-1)/(2D)): see below.

For the concrete support {0,1,2,4}, f=(1+X)g with g=X^3+X^2+1, g*=X^3+X+1, gg*=Phi_7. Direct multiplication gives f f*=(1+X)(1+X^7). Therefore

    v=z^(-4)(1+z)(1+z^7),
    u=z^(-4)g*(z)/g(z).

The lemma gives ord(v)>=Q(floor((p+1)/8)), ord(u)>=Q(floor((p+1)/6)), and their product bounds ord(a) from below. Define h as the residue inverse of 2 modulo p and b=z^(-h)(1+z); then b belongs to F_q^* and b^2=z+z^(-1). For H=1+X and n=p+1, all distinct-part partitions are allowed except {1,p}, the only partition containing p. (The singleton {p+1} is allowed, its evaluation is the Frobenius conjugate corresponding to residue 1.) Thus

    ord(b)>=Q(p+1)-1.

If k is any integer with 2^k=7 modulo p (take 0<=k<p-1), then v=b^(1+2^k), because h(1+7)=4 modulo p. In particular, when m is odd, gcd(2^k+1,2^m-1)=1, and ord(v)=ord(b)>=Q(p+1)-1. To see the gcd, put r=gcd(k,m); the gcd is 1 when m/r is odd and is 2^r+1 when m/r is even (then k/r is odd), by the standard Euclidean identity for 2-power minus/plus factors. Alternatively if an odd prime divides both, the order of 2 modulo it divides odd m, contradicting 2^k=-1. For m even, if m/gcd(k,m) is even the gcd is >1, so this fixed pattern is nonprimitive. The full original allows all other four-light supports.

For the direct quotient bound, compare two products of conjugates of w=z^c H(z) with fixed n and Dn<= (p-1)/2. If their quotient lies in M, their cross polynomials P1,P2 (both of degree Dn, constant 1) satisfy P1(z)=z^j P2(z). The two polynomials have equal parity (their values at 1 agree), so their cyclic pattern difference after rotating has even parity. Evaluation injectivity therefore implies their binary cyclic supports are rotations of each other. Each support contains 0 and Dn, and the gap from Dn to 0 has length p-Dn>Dn, larger than every other gap. This unique largest gap is preserved by rotation and fixes its two endpoints in order, hence j=0. Polynomial-level distinctness gives a contradiction. This proves the direct quotient-order bound Q(floor((p-1)/(2D))) for n>=1.

These bounds give many distinct powers with a constructive explanation, but are far below q-1 or q+1 for large p. They do not prove existence of a primitive four-light element. Distinct-part product lower bounds are related to existing finite-field multiplicative-order work; no literature priority claim is made.

## 5. Finite result

The [witness certificate](../sims/witnesses-3001.json) records 157 eligible p<=3001 and exact order tests using complete published Cunningham factorizations. All eligible p<=2458 are covered, and every witness found has {0,1,2,k}, k<=15. There are 8 explicit missing factorization cases, not counterexamples. The [verifier](../sims/verify-witnesses.mjs) independently recomputes the order tests from the recorded witnesses and validates factor-product and eligibility/coverage. Published prime labels are a premise; no independent primality certificates. No solution-count change.
