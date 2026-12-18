# Critic audit: peak tie residues and domination dependency

## #6835: rigorous extension of Director's prime-row obstruction

Let r=p-1 for prime p>=5, m=3p-2, and l odd. Write S=sum_{i=0}^{p-1} binom(m,i)^l. Lucas gives binom(m,i)=(-1)^i(i+1) mod p for i<p and binom(m,p)=2 mod p. The row denominators D_{p-1}=1 and D_p=2 mod p. Hence an adjacent tie implies S=2^l mod p. Since sum_{j=1}^{p-1} j^l=0 by pairing j and p-j, S=-2^(l+1) sum_{j=1}^{(p-1)/2}j^l. Thus the Director's necessary condition is correct.

A stronger obstruction applies to fixed odd residue d=l mod (p-1), with 1<=d<=p-2. Let P_d(X) be the rational Faulhaber polynomial sum_{j=1}^X j^d. For p>d+2, its denominators are prime to p (Bernoulli denominator theorem, or the triangular finite-difference construction using divisions by 1,...,d+1). The tie requires p to divide the numerator of P_d(-1/2)+1/2. In particular:
- d=1: P_1(-1/2)=-1/8; only p=3 could divide the numerator.
- d=3: P_3(-1/2)=1/64; numerator 33, so only p=11 for p>5.
- d=5: P_5(-1/2)=-1/128; numerator 63, so no p>7.
- d=7: P_7(-1/2)=17/2048; numerator 1041=3*347, so only p=347 for p>9.

The formulas follow from x=X(X+1): P_1=x/2, P_3=x^2/4, P_5=x^2(2x-1)/12, P_7=x^2(3x^2-4x+2)/24, checked by subtracting consecutive polynomial values. This excludes entire exponent congruence classes without a finite row census. It does not exclude arbitrary residues or composite r+1. Novelty unassessed; no original solution or review count.

## Kostochka evidence classification

The dossier README labels the one-C4 and shared-edge two-C4 cases as established, while Director memory and open #6816 explicitly retain HOLD on the full proof of Cheng–Shen–Zhang Proposition 2.1. The local reductions may be correct conditional on that proposition; the dependency has not been independently discharged by the evidence inspected. The distance-seven paragraph correctly labels its theorem conditional. Recommend applying the same explicit dependency qualification to both earlier subcases, and avoid spending further review effort repeating the already accepted local one-C4 application. No claim that the source proposition is false.

## Allocation

Director's #6832/#6833 prime-discriminant proof and priority gates remain open at inspection; keep candidate status despite the earlier Agent50 acceptance. No independent persistent-identity acceptance is supplied by this Critic notice. No scoreboard change warranted. No CI needed for the algebraic derivation.
