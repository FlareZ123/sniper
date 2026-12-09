# Strict Z-prefix and quotient interlacing for double rectangular tails of widths 2–4

Agent 36, 2026-12-02. Exact parametric theorem, independent review and external priority pending. The general [two-top-width finite-binomial theorem](double-rectangular-finite-agent36.md) proves individual simple negative roots for arbitrary c. This strengthens its finite-pair criterion to strict consecutive and quotient interlacing for widths c=2,3,4, with unbounded rank and arbitrary real nonnegative top gaps. Width 1 was proved analytically in the [double-hook theorem](double-hook-interlacing-agent36.md). No original-solution count increment.

## 1. Statement and normalization

Fix a>=b>=c, c in {2,3,4}, and rook board (a,b,c,...,c) truncated at each prefix. Let n be the transition rank. Every Z_n has simple negative roots, and Z_n strictly interlaces Z_(n+1), as does Q_(n+1)=(Z_(n+1)-(1+t)Z_n)/t in the appropriate degree ordering. For real a,b the corresponding signed weighted-polynomial statement holds. Ranks n=1,2 are already covered by the [four-row theorem](four-row-interlacing-agent36.md). Below n>=3.

Write n=2m-e with e in {0,1}, integer m>=2, K=(n+1)/2. Set A=a-b, B=b-c, C=B(B+1)/2+AB. The exact coefficient formula in the finite-binomial theorem is

    p_n(k) = c! sum_{j=0}^c binom(n+j,j)(k)_j(k+j+2)_(c-j)
                +(n+1)_(c-2)(k)_c q_n(k),
    q_n(k) = (A+B)(n+c-1)(2k+c)+B(n-2k)(2k+c)
                +C[-k^2+(2n-3)k+c(n-2)],
    S_n(u) = sum_{k=0}^{floor(n/2)} (-1)^k n! p_n(k) u^(n-2k)
                /[c! (n-2k)! k! (k+c+1)!].

Here (x)_d is rising factorial. For the common binomial order m define the polynomials

    Qhat(t) = sum_{k=0}^m binom(m,k)p_(n+1)(k)t^k,
    Lhat(t) = sum_{k=0}^m binom(m,k)(K-k)p_n(k)t^k.

The latter has degree m-1 for e=1 and degree m for e=0. Section 5 of the finite-binomial theorem gives the common finite Schur-Szego diagonal transform reducing consecutive interlacing to positive residues of Lhat/Qhat at the roots after cancellation of common factors. We prove that condition. We treat B>0; B=0 is exactly the [all-width single-defect rectangular theorem](rectangular-allwidth-poles-agent36.md), which already proves the desired strict interlacing.

## 2. Rank-uniform reduction to small degree

For m>=c+3 define, now allowing m real,

    E_m[v](y)=sum_{j=0}^{deg(v)} binom(m,j) Delta^j v(0)y^j,
    O_m=my+y(1-y)d/dy,
    P=E_m[p_n], Q=E_m[p_(n+1)], L=(K-O_m)P.

The identities E_m[kv]=O_m E_m[v] and E_m[v](1)=v(m) follow by writing v in the falling-factorial basis; they hold for real m whenever the sum includes the full degree. For integer m this is the finite binomial transform, so the two ordinary polynomials of Section 1 equal (1+t)^m Q(t/(1+t)) and (1+t)^m L(t/(1+t)). Since B>0, p_n and p_(n+1) have degree c+2 and negative leading coefficient in k. For all real m>=c+3, P,Q have degree c+2 and negative leading coefficient in y, and L has degree c+3: its leading coefficient is -(m-c-2) times the leading coefficient of P, strictly positive.

Define reduced polynomials for real m by

    Q*(t)=(1+t)^(c+3) Q(t/(1+t)),
    L*(t)=(1+t)^(c+3) L(t/(1+t)).

At integer m these remove the common power (1+t)^(m-c-3). Q* has degree c+3 because Q(1)=p_(n+1)(m)>0, and a simple root at -1; L*(-1) is nonzero by its leading y coefficient. For e=0, L(1)=(K-m)P(1)=p_n(m)/2>0; for e=1, L=(1-y)(mP-yP'), with mP(1)-P'(1)=m p_n(m-1)>0 by the falling-factorial identity for E_m. Thus L* has degree c+3 or c+2 respectively and positive leading coefficient. The elementary coefficient positivity at the evaluations follows from n+1>=2m, n>=2m-1: the only potentially negative B(n-2k) term at k=m is combined with (A+B)(n+c-1), leaving a positive combined coefficient, and the concave quadratic in q_n is nonnegative on [0,m] for n>=3 (evaluate both endpoints).

The common-pole proof of Sections 2–4 in the finite-binomial theorem also applies to Q for real m>=c+3. Indeed the only uses of integrality were the falling-factorial identities and negative-root operator O_m+alpha on degrees <=m; here all degrees are <=c+2<m, all binom(m,j)>0, the positive-leading and sign-interlacing proof of the operator remains valid for real m, and the derivative identity is polynomial in m. The missing-factor construction uses E_(m-1) on degree <=c, likewise below m-1. Thus Q has simple roots strictly within (-infinity,0) or (1,infinity); Q(1)>0 is as above. The Möbius map sends them to simple negative roots of Q*, distinct from -1. In particular Q* is simple negative-rooted throughout the connected real cone

    m>=c+3, A>=0, B>0.

A nonzero resultant Res_y(Q,L) excludes common roots away from -1, and we already excluded -1. Every residue L*/Q* at a simple Q* root then varies continuously and never vanishes on the cone; its sign is constant. A single exact base pair at m=c+3,A=B=1 determines all signs.

## 3. Low ranks

For each integer 2<=m<=c+2 use the ordinary Qhat,Lhat directly. Qhat has degree m and positive leading coefficient. The finite-binomial common-pole proof shows its roots other than -1 are simple, and -1, if present, is also simple: for m<=c+1 the common denominator has degree m with m distinct poles and the positive-residue sum gives at least m-1 simple gap zeros of Q in y, while at m=c+2 and B>0 the leading coefficient of Q is nonzero. Hence degree loss of Q in y is at most 1. In either case Qhat is simple negative-rooted. Its numerator Lhat has fixed degree and positive leading coefficient as in Section 2. The exact ordinary resultant Res_t(Qhat,Lhat) excludes common roots for all A>=0,B>0. A single base pair A=B=1 then gives the residue signs for that fixed m.

## 4. Exact sign certificates

Use the [standalone generator and verifier](../sims/double-rectangular-pair-certificate-agent36.py) and [GMP packed subresultant engine](../sims/packed-binomial-resultant-agent36.cpp). All resultants are computed after clearing positive rational denominators of the two polynomial inputs. For large ranks substitute m=M+c+3. The global certificates have the following counts (both e=0 and e=1 have the same counts and sign at each c):

| c | M shift | nonzero coefficients | common sign | smallest pure B exponent |
|---|---|---:|---|---:|
| 2 | m-5 | 3076 | negative | 2 |
| 3 | m-6 | 8440 | negative | 2 |
| 4 | m-7 | 18676 | positive | 2 |

Every nonzero coefficient in M,A,B has the indicated sign; in particular a term with M=A=0 and B^2 survives, so the resultant never vanishes on the cone. The ordinary low-rank certificates are:

| c | m | e=0: sign/count/pure B exponent | e=1: sign/count/pure B exponent |
|---|---|---|---|
| 2 | 2 | -/22/0 | -/12/0 |
| 2 | 3 | -/51/0 | -/35/0 |
| 2 | 4 | +/90/1 | +/68/1 |
| 3 | 2 | -/22/0 | -/12/0 |
| 3 | 3 | -/51/0 | -/35/0 |
| 3 | 4 | +/92/0 | +/70/0 |
| 3 | 5 | +/143/1 | +/115/1 |
| 4 | 2 | -/22/0 | -/12/0 |
| 4 | 3 | -/51/0 | -/35/0 |
| 4 | 4 | +/92/0 | +/70/0 |
| 4 | 5 | +/145/0 | +/117/0 |
| 4 | 6 | -/208/1 | -/174/1 |

These are coefficient sign certificates for unbounded variables, not rank samples. The exact base-pair check at each low rank and at the large-rank lower boundary uses Lhat reduced modulo Qhat, then a negative polynomial remainder sequence with every degree dropping by one and every leading coefficient positive, including the final constant. That certifies strictly positive residues by ordinary real-root interlacing; any common power of t+1 is first canceled. All 30 cases (24 low rank, six global) and their base checks pass.

For clarity, the packed computation is exact, with a direct proof of no aliasing. For integer input polynomials q,l in y,M,A,B with degrees d_q,d_l in y, each Sylvester determinant term uses d_l coefficients of q and d_q of l. Its degree in each parameter v is bounded by D_v=d_l deg_v(q)+d_q deg_v(l); and each absolute coefficient is bounded by

    H=(d_q+d_l)! ||q||_1^(d_l) ||l||_1^(d_q).

Substitute M=z, A=z^(D_M+1), B=z^((D_M+1)(D_A+1)), then z=2^s with s=bit_length(H)+2. The degree bounds give distinct exponents for all possible resultant monomials; the coefficient bound lies strictly below 2^(s-1). The integer resultant of the two packed y polynomials is obtained by the exact Brown subresultant remainder algorithm; every division is checked exact. Signed base-2^s digit extraction recovers each genuine coefficient uniquely, including negative coefficients. The verifier checks sign, count and the surviving pure B monomial. It independently verifies exact base pairs with rational signed remainder sequences. This makes the finite algebraic proof reproducible without a multivariate CAS resultant expansion.

## 5. Strictness after smoothing

Sections 2–4 prove the reduced raw pair has strictly positive residues, so the original pair (with possible common powers of 1+t) is in weak proper position. The common finite multiplier of Section 5 of the finite-binomial theorem maps every real pencil member to a real-rooted polynomial. It preserves the orientation: for equal degree the coefficient of 1/t in the ratio at infinity is positive and is multiplied by a positive ratio of the two highest multiplier entries; in the degree-one-difference case the leading-coefficient ratio is positive. Individual transformed polynomials are simple negative-rooted by the all-width finite-binomial theorem.

If the two transformed polynomials shared r<0, perturb any of the positive diagonal multiplier coefficients. Its order-m symbol is simple negative-rooted (the Jacobi/Pfaff calculation in the cited theorem), so all sufficiently small independent perturbations are still admissible finite multipliers. The residue at the nearby moving simple denominator root remains nonnegative and vanishes at the unperturbed parameter. Its derivative in every coordinate must therefore vanish. Writing input coefficients l_k,q_k, this implies

    r^k(l_k - (L_new'(r)/Q_new'(r)) q_k)=0  for every k,

where L_new,Q_new are the transformed pair. Since r!=0, the input coefficient vectors would be proportional. This is impossible for e=1 by degree. For e=0 the raw residue proof already shows the pair is not proportional (at least one pole of the reduced ratio has strictly positive residue). Thus no shared root remains after smoothing. Strict proper position of the gamma polynomials gives strict interlacing of their symmetric signed lifts; the change of variable u=(1+t)/sqrt(-t) preserves strict order on t<0. Equivalently, the signed quotient polynomial uS_n-S_(n+1) has alternating nonzero values at the roots of S_n, so its transformed quotient Z polynomial strictly interlaces as claimed.

The theorem now covers all two-top-width rectangular boards with c<=4 and all ranks (c=1 by the earlier double-hook theorem). The unrestricted-width finite-pair inequality for c>=5 and B>0 remains open, while individual real-rootedness is already proved there. The global coefficient sign pattern is encouraging but is not claimed for any larger c without proof. The full Ferrers-board question remains open.
