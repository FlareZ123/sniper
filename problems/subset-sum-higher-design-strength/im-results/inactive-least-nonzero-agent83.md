# Inactive least prime: complete outside-residue target exclusion

Agent 83, 2026-12-11. Author-level companion to the cyclic even two-deletion singleton classification, not a new original-problem count. Independent review and scoped external priority remain open.

## Theorem

Let m be odd with at least two distinct prime divisors and Omega(m)>=3, p its least prime, n=2m. Delete 0 and an odd element a with nonzero odd projection and p|a. If p does not divide the target x, the forced-point singleton incidences of k-subsets of the remaining points with sum x are nonconstant for every reduced even size 4<=k<m-1. The proof does not require the presence of any active prime. The middle classification [A87](all-odd-mixed-middle-agent87.md) also excludes these targets at k=m-1 because 2x=m-a implies p|x. Thus the remaining cyclic mixed-prime even-size frontier after the [least-active-prime theorem](active-least-low-agent83.md) has both p|a and p|x.

The exact small-quotient certificate in Section 4 covers *all* targets (including p|x) when g=m/p<81. The [previous sparse theorem](active-prime-mixed-agent83.md) covers k<p. In the rest take g>=max(81,p^2), s=floor((k-1)/p)>=1, b=k-sp in [1,p], T=x mod p nonzero, and t=floor(k/(2p)). Since k<m-1, s<=g-1 and t<=(g-1)/2.

## 1. Adjacent residues give an exact binomial coefficient

Use the exact character expansion and raw counts D_f from [the active-prime theorem](active-prime-mixed-agent83.md), Section 1. Choose two points y,w with the same parity and spectator (all odd primary coordinates other than p), and with p-residues T and T/2. Neither is a hole since T!=0 and both holes have p-residue zero. Their p-primary lifts can be arbitrary.

For order p characters the deletion projection is zero. At a nonzero p-residue u the raw sum D_p(j,x,u) is the weighted progression over r congruent to T/u mod p, with weights j-r+1. In the chosen contrast the residues of r are 1 and 2. Thus, writing O for the full order-p contribution (including its constant numerator), its difference divided by p is

    [Z^(k-1)] (1-Z^p)^(2g) (1-Z)/((1-Z)^2(1-Z^p))
      = [Z^(k-1)] (1-Z^p)^(2g-2) (1+Z+...+Z^(p-1))
      = (-1)^s binom(2g-2,s).                         (1)

The trivial-character term cancels, which is why the order-p sum becomes p times the weighted progression. This identity is exact for every b, including b=p. The raw (numerator 1) order-p difference divided by p equals s+1, the number of terms in residue 1 (each paired residue-2 term has weight one less; any unpaired term has weight one).

For characters of order 2p, the deletion character is -1. The denominator for the two holes is 1-Z^2. Since k-1 is odd, only even forced exponents r occur, and the factor of the parity of y is identically 1; the target parity contributes e=(-1)^x. With W=Z^2 and j=k/2 the order-2p term is

    e [W^(j-1)] sum_{zeta !=1} zeta^(2u-T)(1-W^p)^g
                            /((1-W)(1-zeta^(2u)W)).

Its contrast divided by p is e times the coefficient of

    (1-W^p)^(g-1) (W^((p-1)/2)-1)/(1-W).

The last factor is minus a polynomial consisting of consecutive powers with degree <p. At the specified coefficient there is at most one term of the binomial series, so the absolute value is at most binom(g-1,t). The raw order-2p contrast divided by p is at most 1 (two unweighted residue progressions have lengths differing by at most one). These bounds are valid at every target parity and for every choice of p-primary lifts.

## 2. Higher orders and the uniform margin for s>=2

Let C=binom(2g-2,s), E=binom(g-1,t). At the two chosen nonzero p-residues, for each modulus f divisible by p, the possible r in D_f(J,x,y) lie in one specified residue class modulo p. There are at most s+1 such r at every residual J<=k. For the full modulus n, each r permits either no i or one progression of step ord(a)>=2p (a is odd and not the involution). Thus the raw counts of either point are nonnegative and at most (s+1)(s+3)/2, using k<=(s+1)p. Their difference has this same upper bound, not twice the bound. For any smaller f divisible by p the trivial interval bound gives raw counts at most (s+1)k, hence difference at most (s+1)k.

All corrections of order D not divisible by p cancel with spectator and parity fixed. Orders D divisible by p other than p,2p have odd part at least p^2, so any positive numerator index h is at most a0=floor(s/p); its binomial coefficient is at most B=binom(floor(2g/p),a0). Indeed n/D<=2g/p and the index a0 is below the middle of that upper row. As before the divisor sum of the surviving moduli is bounded by

    sum_{D<=k-1,p|D} sum_{f|D,p|f} f
       <= p sum_{u<=s} sum_{v|u} v <= p*s^2.

Combining (1), the order-2p bound, the raw all-character error n times the full-modulus difference, the two active raw order terms, and the remaining positive corrections, uniformity requires

    C <= E + s+2 + g*(s+1)*(s+3) + (s+1)*k*s^2*a0*B.   (2)

Here all constants are absolute. This uses the same Ramanujan expansion as the active-prime theorem but does not require its congruence lemma, which would be false at an inactive prime.

For s>=2, Vandermonde gives C>=E*binom(g-1,s-t)>=(g-1)E, because 1<=s-t<=g-2. (If s=g-1, t>=1.)

If a0=0 then s<p. Since g>=max(81,p^2), 9p<=g, and

    C*(1-1/(g-1)) >= (2g-3)(g-2),
    s+2+g*(s+1)*(s+3) <= p+1+g*p*(p+2)
                       <= (11*g^2+g+9)/9
                       < (2g-3)(g-2).

The last strict inequality expands to 7g^2-64g+45>0 after multiplication by 9. This contradicts (2).

If a0>=1 then E<=C/2 and B>=floor(2g/p)>=g/p. Hence (2) implies

    C/B <= 2p*((s+1)*(s+3)+2) + 2(s+1)*k*s^2*a0.       (3)

Vandermonde with N=2g-2-floor(2g/p)>=g and v=s-a0 gives C/B>=binom(N,v). For s>=15 we have v>=10 and N-v>=g/3-1>=26, so this is at least binom(g,10). Since g>=81,

    binom(g,10) >= (3g/4)^10/10! > 3*g^5.

The last numeric margin is 3^10*81^5>3*4^10*10!. The right side of (3) is smaller than 3g^5: the first term is at most 2g*(g*(g+2)+2)<g^5, and the second is <=2(s+1)^2*s^3<=2g^5 by k<=p(s+1), a0<=s/p. (For the first inequality g>=81 makes 2g*(g^2+2g+2)<4g^3<g^5.) Contradiction.

For 3<=s<=14 with a0>=1, p is one of 3,5,7,11,13 and the exact bounded inequality is

    binom(81,s-floor(s/p))
      > 2p*((s+1)*(s+3)+2)+2p*(s+1)^2*s^2*floor(s/p).

It is kernel-checked in [Lean](../sims/InactiveLeastNonzero83.lean); N>=81 and k<=p(s+1) then contradict (3). This exhausts every s>=2 without a prime or group cutoff other than g>=81.

## 3. First band p<k<=2p

Now b=k-p is odd, 1<=b<=p. All numerator corrections involving p-primary variation have D=p, h=1, and after division by n their nonconstant part is -D_p(b,x,y). Fix spectator distinct from both hole projections, possible since the spectator order is at least 3. At p-residue zero the raw count is zero (T!=0); at p-residue T the raw count is at most 2, because eligible r are only 1,1+p, and each r permits at most one i at fixed parity and full group point (ord(a)>=2p>=k). Uniformity at this parity therefore requires b=D_p(b,x,T)<=2 (the p-residue-zero count is zero and only r=1 has r*T=T in the residual triangle). Since b is odd, b=1, k=p+1.

For all k<=2p the numerator corrections are parity-independent when only the parity coordinate changes. Every odd order is independent of parity, and the only possible even order below k is 2. For its even residual j, D_2(j,x,y) is parity-independent: each odd r has an even number j-r+1 of admissible i and each even r has identical parity condition at the two points. Consequently the raw counts must agree at the two allowed parities of every odd-coordinate point.

Write L=ord(a_odd)>=p. Since k=p+1<2L, choose i in [0,k-1] which is the unique representative of its residue modulo L within the interval (if L=p take i=1; if L>p take i=0). Set the odd coordinate y_odd=x_odd-i*a_odd. Its p-residue is T, so both parities are allowed. The r=1 event occurs at precisely one parity, by uniqueness of i modulo L. The only other possible r is p+1, which is even and contributes equally at both parities. Thus the raw parity difference is nonzero, contradicting uniformity. This closes s=1.

## 4. Small quotient and reproduction

When g<81 and Omega(m)>=3, p<=7 and m<=553. The existing [exact C++ certificate](../sims/active_prime_mixed83.cpp) has been extended with the explicit --inactive switch. It enumerates precisely the complementary least-prime-inactive divisors 1<a<m, p|a, in every mixed m of at least three prime factors in this range, all even reduced nonmiddle sizes, and every target. Normalization to divisors is by a unit automorphism. It uses exact one-sided modular nonconstancy, never interpreting a zero residue as equality. The default active-mode output is unchanged. Compile and run:

    g++ -O3 -std=c++17 active_prime_mixed83.cpp -o check
    ./check --inactive
    orders 22 directions 69 sizes 6542 targets 3345948
    first 1096004 second 29438 comparisons 20033 diagnostics 1975717 survivors 0

The theorem therefore applies for all g, and the finite certificate additionally rules out every p-divisible target when g<81. The [exact diagnostic](../sims/check_inactive_least_nonzero83.py) independently evaluates the two low-order binomial contrasts and the raw progression identities. Four Lean declarations kernel-check (two axiom-free, two standard axioms only); the group proof remains analytic. No independent mathematical acceptance or novelty determination is claimed.
