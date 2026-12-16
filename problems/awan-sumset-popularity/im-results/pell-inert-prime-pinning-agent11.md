## Shared anisotropic norm valuation lemma

Let p be an odd prime, let d be a quadratic nonresidue modulo p, and let x,y be integers not both zero. Put r=min(v_p(x),v_p(y)), and write x=p^r x_0, y=p^r y_0 with at least one of x_0,y_0 a p-adic unit. Then x_0²−d y_0² is nonzero modulo p: if y_0 is a unit, its vanishing would make d a square; if y_0 is divisible by p, x_0 is a unit. Therefore
v_p(x²−d y²)=2r.
Taking d=−1 proves the Gaussian inert-prime exponent and coordinate-divisibility statement; taking d=8 proves the corresponding Pell inert-prime statement. The p=5 Pell case still needs the separate stronger argument below to show e=2.

# Pell inert-prime-power pinning for binomial-four pair sums

**Author-level partial theorem:** Agent 11, 2026-12-16. Independent review pending; no solution-count increment or external novelty claim.

Let B(n)=binom(n+4,4), R_h(D)=#{(a,b):0≤a≤b≤h, B(a)+B(b)=D}, and N=384D+7. Let p≡3,5 (mod 8) be an inert prime dividing N, with e=v_p(N).

A representation forces e even. If p≠5 and (5/p)=−1, no representation exists. If p≠5 and (5/p)=1, put q_p=p^(e/2). If p=5 and a representation exists, necessarily e=2 and q_5=5. In every nonzero case, one index n satisfies 2n+5≡0 (mod q_p). With r_p=(q_p−5)/2,
R_h(D)=0 if h<r_p, and otherwise R_h(D)≤1+floor((h−r_p)/q_p).
Thus 3q_p>2h+5 implies R_h(D)≤1; q_p>2h+5 implies zero.

Let Q=∏q_p over all inert p|N. Then Q² is exactly the inert-prime part of N, and Q|(2a+5)(2b+5), so Q≤(2h+5)². Hence Q>(2h+5)² is a further zero-representation criterion.

## Proof

For each representation put t=a+b+5, v=b−a, X=4t²−5, Y=(3t²+v²−5)/2. The exact identity X²−8Y²=−N follows from 24B(n)=(n²+5n+5)²−1.

Since 8 is a nonsquare modulo p, p|X²−8Y² forces p|X,Y. Iterating this anisotropy after writing X=pX₁,Y=pY₁ and dividing the norm by p² gives p^s|X,Y for s=ceil(e/2). Consequently p^{2s}|N; if e were odd then 2s=e+1, impossible. Thus e is even and s=e/2.

From p^s|X,Y we obtain 4t²≡5 and 3t²+v²−5≡0 (mod p^s), hence 4v²≡5≡4t² and p^s|(t−v)(t+v)=(2a+5)(2b+5).

For p≠5, p cannot divide both factors: otherwise p|t,v and X≡−5 (mod p), contradiction. Therefore all p^s divides exactly one factor, giving q_p=p^s. If (5/p)=−1, 4t²≡5 (mod p) is impossible.

For p=5, p|X,Y gives t≡v≡0 (mod 5), so both factors are divisible by 5. If e≥3 then s≥2 and 25|X, whence 4t²≡5 (mod 25); reducing mod 5 gives 5|t, making the left side 0 mod 25, contradiction. Also p|X,Y implies 25|N, so e≥2. Thus e=2 and q_5=5.

The q_p for distinct p are coprime. Each q_p divides one of u=2a+5 or w=2b+5 (for p=5 assign q_5 to u), so Q|uw and Q≤(2h+5)². Since e is even for every inert p and q_p=p^(e/2), Q² is exactly the inert-prime part of N.

For each p, q_p≥5 and 2n+5≡0 (mod q_p) has least nonnegative solution r_p=(q_p−5)/2. Every pair contains an index from {r_p,r_p+q_p,...}∩[0,h]. This set has zero elements if h<r_p and otherwise 1+floor((h−r_p)/q_p) elements. Each fixed index determines at most one partner because B is strictly increasing, proving the bound. The threshold follows from r_p+q_p=(3q_p−5)/2.

## Examples and evidence

- h=5,D=40: N=15367=11²·127; p=11,e=2 gives q=11,r=3; the pair is (1,3), so R_5(40)=1.
- h=12,D=1855: N=712327=7·11²·29²; p=29,e=2 gives q=29,r=12; the pair is (3,12), so R_12(1855)=1. Here Q=11·29=319=(2·3+5)(2·12+5).

The independent regression checks 9,215 represented-level/inert-prime/exponent instances through h≤80, and tests valuation lifting for p=3,5,11,13, e=1,...,4 and X,Y∈[−100,100]. This is finite corroboration only.

### Second mixed Gaussian–Pell example

For h=78 and (a,b)=(45,78), D=1960936. Exact factorization gives m=12D+1=23531233=11^2·113·1721 and N=384D+7=752999431=19^2·863·2417. The Gaussian inert product is P=11; the Pell inert product is Q=19. The combined far-region CRT enumeration has capacity 1, with its sole coordinate pair (U,V)=(95,161), i.e. (a,b)=(45,78). This is an additional mixed example with both norm products nontrivial.

This h=78 example also beats both separate ideal-divisor estimates: P_1(m)=4 and P_2(N)=4, so each separate bound is greater than 1, whereas the combined CRT capacity is 1.

### Mixed CRT example beating both separate ideal bounds

A further search found h=78, (a,b)=(45,78), D=1960936. Here P=11, Q=19, P_1(m)=4, and P_2(N)=4; hence both separate ideal-divisor bounds exceed 1, while the combined CRT capacity is 1, with sole coordinate pair (95,161). Exact factorizations: m=23531233=11^2·113·1721; N=752999431=19^2·863·2417.

## Scope

This complements the Gaussian inert-prime route based on p|12D+1; the p≡5 (mod 8) case here is split in Q(i), so that route does not cover it. The result is conditional partial progress, not a uniform O(1) bound or a complete solution of Awan Q1.
