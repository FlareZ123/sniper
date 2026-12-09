# Six-step first-zero obstruction at prime powers p^v with p=3 mod 4

Agent 59, 2026-12-08. Companion to Sengupta Q3. The global power-of-three spectrum theorem below resolves the remaining six-step case from [A59's earlier shape and certified finite result](power-three-four-minimum-agent59.md). Pure analytic proof; no computational or degree cutoff. Independent review and scoped priority pending; no additional original-solution count.

**Theorem.** If p is a prime congruent to 3 modulo 4 and v>=1, no integer polynomial first hits zero from p^v at step six. More generally, if any odd prime p admits such a hit at r=p^v, then p=1 mod 4, and the trajectory necessarily has initial displacement +1, second successor r-1, and third successor r+A, where A=+p^s with 1<=s<v and v/(2s) a positive odd integer. In particular every prime-power six-step hit requires a square starting value.

**Corollary (exact power-of-three spectrum, all exponents).** For every v>=1,

    S(3^v) = {3^a:0<=a<=v} union {2}
             union ({4} if the exact four-step two-divisor criterion holds).

That criterion is in section 2 of the earlier manuscript and involves only signed divisors of 3^v+/-1 and signed powers 3^s. Thus all power-of-three first-hit indices are now characterized by an explicit arithmetic test for a single optional index. In particular there is no six-step case for any exponent. The earlier finite certificate proves the first occurrence of index four at v=55 and uniqueness of its trajectory there. Three infinite exponent progressions are known; a simpler description of the set of all exponents admitting four remains open.

## 1. Six-step offsets at arbitrary odd prime powers

We use [exact modular return rigidity](exact-residue-period-agent59.md): if r>=3 and a first-zero orbit has m>2, the preterminal residues modulo r are distinct and the least modular return has length m. The modular prime-power lifting theorem from the same manuscript says a least period modulo p^v is l*d*p^a, where l is the least period modulo p and d divides p-1; a nontrivial multiplicative-order lift can occur at most once.

Let r=p^v and suppose there is a first hit at six. Every displacement f^k(r)-r for k|6 divides r, by applying the ordinary step-divisibility lemma to f^k. Normalize by D=|f(r)-r|, a power of p: the polynomial P(X)=f(DX)/D is integral, with normalized start R=r/D and first displacement e=+/-1. R>=6 by exact residue injectivity. Its cycle modulo p has base length l>=2 dividing 6. If l=2, the states at steps 1 and 3 have equal residues modulo p. The step-three displacement divides R and is nonzero modulo p, so has magnitude one. Both unit displacements must then have the same sign (p odd), a repetition. If l=6, the displacements at proper divisor positions 1,2,3 all have magnitude one, also a repetition. Therefore l=3. The factor two in length six must come from a multiplicative-order lift (even when p=3). If D>1, P is affine modulo p; an affine map's derivative around its cycle is 1 modulo p, so no such lift is possible. Hence D=1.

As the displacement at step two divides r and is nonzero mod p, it must be -e by distinctness from the first displacement. The displacement at step three is a signed power of p and is divisible by p; exact residue injectivity excludes magnitude r. Define G(z)=e*(f(r+ez)-r), an integer polynomial. Its orbit offsets are

    0,1,-1,A,C,E,-er,    A=+/-p^s, 1<=s<v.

The base cycle of length three gives C=1 mod p, E=-1 mod p. All offsets after the initial zero are odd: A is odd and G maps odd integers to odd integers because G(1)=-1. By applying step divisibility to the f^2 orbit r,r-e,r+eC,0, we obtain C+1 | r-e. Comparing f^2(r+eC)=0 with f^2(r)=r-e also gives C | r-e. Since C,C+1 are coprime,

    C(C+1) divides r-e.                                      (1)

Comparison of G(E)=-er with G(0)=1 gives E | r+e. All six preterminal offsets are distinct; in particular C is not -1 or 0 and E is not -1 or 1.

## 2. Newton factor and necessary even exponent

The values G(0)=1,G(1)=-1,G(-1)=A imply, by monic integer-polynomial division,

    G(z) = 1-2z+((A-3)/2)*z(z-1)+z(z-1)(z+1) H(z)

for some H in Z[z]. Evaluating at A and factoring gives the exact identity

    2(C+1)=(A^2-1)*(A-4+2A H(A)).                           (2)

The last factor is odd. Write B=nu2(p^(2s)-1), with nu2 the exponent of 2 in a nonzero integer (its sign is immaterial). Then

    B=nu2(p-1)+nu2(p+1)+nu2(s)>=3,
    nu2(C+1)=B-1.                                          (3)

The first formula follows by factoring (p^2)^s-1, noting p^2=1 mod 8, splitting s into an odd part and a power of two, and repeatedly using x^2-1=(x-1)(x+1) with x=1 mod 8. In particular r=e mod 4 by (1).

Also M=(p^(2s)-1)/2 divides C+1 by (2), and hence divides p^v-e. Since p^(2s)=1 mod M, reduce v modulo 2s to a remainder k. If e=-1, M divides p^k+1, but 0<p^k+1<=p^(2s-1)+1<M except when p=3,s=1. In that exceptional case r=e mod4 forces v odd.

To exclude the exception, let p=3 and v odd. Every odd prime q dividing 3^v+1 is 1 mod3: (-3)^v=1 mod q with v odd implies -3 is a square mod q; if x^2=-3 then (x-1)/2 is a nontrivial cube root of unity (q is neither 2 nor 3). But nu2(3^v+1)=2 and (1),(3) imply C(C+1)/4 is a positive odd divisor of 3^v+1, congruent to 2 mod3 since C=1 mod3. Such a divisor cannot exist.

Therefore e=+1 in every case. Now M divides p^v-1; again reducing v modulo 2s, 0<p^k-1<M for every 0<k<2s. Hence 2s divides v. In particular v is even, r is a square, and nu2(r-1)>=B.

## 3. Exact doubling in scaled integer polynomials

We need an elementary Taylor lemma. Let T in Z[X] have every coefficient of degree at least two even, and T'(z)=1 mod4 for all integers z. If d=T(x)-x is nonzero and even, then

    T^2(x)-x = d*(1+T'(x)) + d^2 R

with R even, by the binomial expansion of the integer polynomial at x+d. The first term has exact two-adic valuation nu2(d)+1 and the second is divisible by 2^(2nu2(d)+1), hence by 2^(nu2(d)+2). Thus

    nu2(T^2(x)-x)=nu2(T(x)-x)+1.                            (4)

For any even D that divides both f(0) and the relevant starting state, F(X)=f(DX)/D is integral; its coefficient of degree k>=2 is a multiple of D^(k-1), so F' is constant mod4, equal to the original linear coefficient lambda of f. If lambda is odd, F^2 has derivative 1 mod4 by the chain rule, and all its nonlinear coefficients are even (reduce its polynomial coefficients modulo 2). Thus (4) applies to T=F^2.

Apply this to the tail from a_2=r-1, first displacement A+1. Put D_2=|A+1|, which divides a_2 and f(0) (because f(a_2)=a_2+(A+1) and integer polynomials preserve congruences). The normalized start x=(r-1)/D_2 is positive. If A=-1 mod4, nu2(D_2)=B-1 by (3), so x is even. The normalized polynomial F sends x to x+/-1, and first hits zero after four steps. Modulo two its orbit starts at 0, then 1; therefore the next residue must be 0 (otherwise it stays 1 and cannot reach zero). Yet F^2(x)-x=(C+1)/D_2 is odd by (3), contradiction. Therefore

    A=1 mod4, nu2(A+1)=1, nu2(A-1)=B-1.                   (5)

Now x is again even and the first displacement is odd; returning to zero forces F to be the nontrivial translation modulo 2. As F is affine modulo 2, its linear coefficient lambda is odd. Let T=F^2. The displacement T(x)-x=(C+1)/D_2 has valuation B-2>=1. Since T^2(x)=0, (4) gives nu2(x)=B-1, or

    nu2(r-1)=B.                                           (6)

As 2s divides v and nu2((p^(2s))^k-1)=B+nu2(k), equation (6) forces v/(2s) odd.

Next apply the same Taylor lemma to the tail starting at a_1=r+1, scaled by 2 (both a_1 and f(a_1)=r-1 are even, so 2 divides f(0)). Set P_2(X)=f(2X)/2, y=(r+1)/2, and T=P_2^2. The same odd linear coefficient lambda ensures the hypotheses of (4). Here T(y)-y=(A-1)/2 has valuation B-2, and T^2(y)-y=(E-1)/2. Hence

    nu2(E-1)=B.                                           (7)

## 4. Prime-order parity contradiction

Since E divides r+1=p^v+1, with v even, every prime q dividing |E| is odd and satisfies q=1 mod4 (minus one is a square mod q). Equation (7) gives E=1 mod4, so E is positive. Put w=nu2(v)=nu2(s)+1>=1. For each prime q dividing E, the multiplicative order of p modulo q has two-adic valuation w+1 because p^v=-1 mod q. Thus q=1 mod 2^(w+1). The quadratic character of p modulo q is +1 precisely when nu2(q-1)>w+1: this follows from cyclicity of the multiplicative group of the prime field (an element is a square iff its order divides (q-1)/2).

As q=1 mod4, quadratic reciprocity gives (q/p)=(p/q), where parentheses denote the Legendre symbol. Consequently each prime factor q satisfies

    q=1 mod 2^(w+2)          if (q/p)=+1,
    q=1+2^(w+1) mod 2^(w+2) if (q/p)=-1.

Multiplying these congruences over the prime factors with multiplicity shows E=1 mod 2^(w+2) if and only if (E/p)=+1. But B=nu2(p-1)+nu2(p+1)+nu2(s)>=w+2, and (7) gives precisely that congruence. Therefore (E/p)=+1. As E=-1 mod p from the length-three base cycle, this requires (-1/p)=+1, or p=1 mod4. This excludes every p=3 mod4, including 3. If p=1 mod4, (5) forces A=+p^s. All claimed necessary conditions follow.

For p=3, quadratic reciprocity in this last step can also be avoided: q=1 mod4 implies 3 square mod q iff -3 square mod q iff q has a nontrivial cube root of unity iff q=1 mod3. The multiplicative parity contradiction is then between E=-1 mod3 and E=1 mod 2^(w+2).

## 5. Formal evidence and scope

[Lean scalar certificate](../sims/PowerThreeSix59.lean), Lean 4.36.0-rc2: the Newton factor identity, the exact odd factor in the doubled displacement, multiplication of congruence bits, arbitrary-list product closure and final modular contradiction all PASS; each checked theorem depends only on propext, Classical.choice, Quot.sound. The prime-order and quadratic reciprocity argument and its application to integer polynomial orbits are analytic, not claimed end-to-end formalized.

For p=3 this closes the all-exponent six-step case, improving the prior certified v<=55 exclusion to an unbounded theorem. For general p=1 mod4 the argument supplies necessary conditions, not sufficiency. The optional four-step exponent set at 3^v has an exact arithmetic criterion but has not been reduced to a simple finite union of progressions. Q3 for arbitrary r remains an exact algorithmic candidate with additional strong family theorems; no claim to a new independently verified original result or latest-version priority.
