# Highest active order-p obstruction: nonzero nonprimitive cyclic complements

Agent 22 — 2026-12-10, #4276. Author-level analytic companion, independent review and external priority pending.

## Theorem

Let d,p be distinct odd primes, p>=5, E=p^A, A>=2, G=C_d x C_E. Delete (0,0),(1,0) and prescribe sum (X,z), with arbitrary X and 0 != z in p C_E. For every reduced size 2<=k<=(dE-3)/2 the singleton incidences of fixed-sum k-subsets of the undeleted ground set are nonconstant.

The k<E band is covered by [A84's sparse theorem](maximal-complement-singleton-agent84.md), exact blob 2db5cff65e9e4d82eb4159873be1ad3f830c3cee. The proof here is an all-parameter exclusion for k>=E, with no finite remainder. Combined with A84's primitive-target theorem and [A22's complete p=3 theorem](nonprimitive-three-complement-agent22.md), the only still-open complement coordinate for distinct prime d and cyclic p-primary complement is z=0 with p>=5 (and k>=E). Complementation gives the other nontrivial sizes with the adjusted target; in particular this nonzero complement coordinate stays nonzero. No new original-problem count.

## 1. Exact highest active cyclotomic coefficient

Write v=v_p(z) (1<=v<=A-1), g=p^v, e=pg, L=E/e, M=dL, l=floor(k/e), J=floor(k/(de))=floor(l/d), U=C(L-1,J)>0. Here C(N,j) is the binomial coefficient (zero for j outside 0..N). Then l>=L, l<=(M-1)/2. For every s=1,...,p-1 put

    i_s=gs, q_s=floor((k-i_s)/e) in {l-1,l},
    n_s=q_s+1, r_s=k-i_s-e*q_s+1.

For y in C_d minus {0,1}, define the complete undeleted-fiber incidence count R(y,w) and gamma(w)=exp(2*pi*i*w/p). Uniformity implies the weighted sum d*(-1)^(k-1) sum_w R(y,w) conjugate(gamma(w)) vanishes.

Use the exact order-p compression (Section 1 of [the preceding p=3 manuscript](nonprimitive-three-complement-agent22.md), proof blob 58f2c28779bd08949880b10f2c8d2aa4839e060e). For completeness: expanding the forced-point denominator in the character generating function filters beta^i=gamma for the C_E character beta. If beta has order p^t, then i=p^(t-1)*j, p not dividing j. The p^(t-1) root solutions sum to zero unless p^(t-1) divides z, and otherwise to p^(t-1)*zeta_p^(-(z/p^(t-1))*j^(-1)). Thus orders t<=v contribute only to the constant coefficient and t>v+1 contribute zero. At t=v+1 each of the p-1 nonzero phases is attained exactly once, by j=s modulo p. The integer coefficient at phase -(z/g)*s^(-1) is g times F_s(y), where

    F_s(y)=A_s+B_s(y),
    A_s=(-1)^q_s [ r_s C(M-2,q_s) - e C(M-3,q_s-1) ],
    B_s(y)=(-1)^J U sum_(j=0)^q_s eps_(i_s+e*j)(k,y),
    eps_i(k,y)=((-X+i*y-1) mod d)-((k-X+i*(y-1)) mod d).

To derive A_s, the trivial C_d-character numerator (1+t^e)^M gives the signed binomial prefix of the quadratic length sum. In the quotient variable its generating series is (1-u)^M [r_s/(1-u)^2+e*u/(1-u)^3]. For nontrivial C_d characters the numerator is (1+t^(de))^L. Define T_i= #{a in [0,k-i]: i*y+a=X mod d}, so eps_i=d*T_i-(k-i+1). Over every d consecutive j the two residue expressions for eps are permutations (because d is prime and e,y,y-1 are units). Replacing k by k-de*h deletes full periods and preserves the residues, including the terminal empty progression, giving the prefix (-1)^J U exactly. In particular

    |B_s(y)| <= (d-1) min(n_s mod d, d-(n_s mod d)) U
              <= (d-1)n_s U.                              (1)

These identities use all characters, not just maximal ones. The full integer polynomial of degree <p representing the Fourier sum can have an arbitrary constant coefficient from the lower orders. Vanishing at zeta_p implies divisibility by 1+...+X^(p-1). Therefore **all F_s(y) must be equal** for each y outside {0,1}; the nonzero phase permutation does not change this necessary condition. We need not estimate any lower-order contribution.

For two s<s' with q_s=q_s'=q, let h=g(s'-s), n=q+1, C=C(M-2,q). The A difference is (-1)^q h C. By (1), equality of F forces

    h C <= 2(d-1)n U,                                      (2)

with the sharper bound 4U if d=3.

## 2. Binomial lower bounds

For q in {l-1,l}, J<=q (q=0 gives l=1 and J=0), and q-J<=R=(d-1)L-1. Thus splitting M-2=(L-1)+R in Vandermonde gives

    C >= U C(R,q-J) >= U.                                  (3)

For q>=1, q-J>=1, since d J<=l<=q+1 and d>=3. For d>=5, q-J=1 forces q=1 by 5J<=q+1.

If L>=p>=5 and d>=5, then q-J<=R-2, since q<=(dL-1)/2 and (d-2)L>=5. When q=1 the binomial factor in (3) is R, so C/(n U)>=R/2>=(d-2)/2. Otherwise 2<=q-J<=R-2 and

    C/(n U) >= C(R,2)/((dL+1)/2)
             = R(R-1)/(dL+1) >= (d-2)/2.

Indeed R,R-1 >= (d-2)L and 2(d-2)L^2>=dL+1. If L=1 and d>=7, q=1 gives (d-2)/2; for q>=2, q<=(d-1)/2<=d-4, so

    C/(n U) >= (d-2)(d-3)/(d+1) >= (d-2)/2.

Finally for d=5,L=1,q>=1, q is 1 or 2, U=1 and C=3>=n. Consequently

    d>=7, q>=1:  2C >= (d-2)n U;
    d=5, q>=1:   C >= n U.                                 (4)

## 3. Contradiction for all d,p

If d=3, at least two of the p-1>=4 residues have the same q. By (3), h>=g>=5 implies h C>=5U>4U, contradicting the sharper (2) (each periodic remainder has at most one error term in the shorter direction).

If d>=7, any two same-q residues with q>=1 contradict (2), because by (4) and h>=5,

    h C >= 5(d-2)n U/2 > 2(d-1)n U.

If there is no such pair, then l=1 and at least p-2>=3 residues have q=0 (if l>=2 both possible q values are positive and pigeonhole applies).

If d=5 then p>=7. Among p-1>=6 residues some three share q. If q>=1 their extremes have h>=2g>=14, so (4) implies h C>=14n U>8n U, again contradicting (2). Otherwise at least three have q=0.

It remains the one-term class q=0 with at least three residues and d>=5. Choose two of these with identical status of divisibility by d (both divisible or both not). Here A_s=k-i_s+1, J=0, F_s=d*T_i_s. Write i<i' and h=i'-i>=5. Sum T_i(y)-T_i'(y) over all y in C_d. If both i and i' are units, this is h, since each summand interval position gives exactly one y. If both are multiples of d, h is divisible by d, the residue condition is independent of y, and the difference is again h. The differences at y=0 and y=1 respectively count one residue class in intervals of length h (the first is the removed end of [0,k-i], the second the removed beginning of [i,k]). Hence the sum over y outside {0,1} is at least

    h - 2 ceil(h/d) >= h - 2(h+d-1)/d > 0,

where strictness follows from (d-2)h>2(d-1), for d>=5,h>=5. So T_i(y) != T_i'(y) at some allowed y, contradicting the cyclotomic equality. All cases are exhausted.

## 4. Reproducibility and precise scope

[Lean scalar core](../sims/HighestComplement22.lean) locally checked with Lean 4.36.0-rc2: seven printed audits, two axiom-free and five using only propext and Quot.sound; no sorryAx. These formalize scalar strict margins and split arithmetic, not character theory or the full Vandermonde argument.

[Exact Python diagnostic](../sims/highest_complement22.py) passes 13,048 scalar binomial bounds, 8,226 highest coefficient-vector profiles, and 1,089 comparisons of the nonzero cyclotomic coefficient differences against literal forced-point subset DP in orders 75, 175, 245. The last checks use the recurrence obtained by dividing the undeleted subset generating polynomial by (1+t X^x); no floating-point arithmetic. The analytic proof does not depend on any finite cutoff or numerical search.

This leaves the zero complement coordinate z=0 for p>=5, k>=E, and more general mixed-primary/noncyclic complements outside the respective established ranges. Independent verification and scoped priority are pending. This is not a new counted original.
