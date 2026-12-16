# All-order cyclic class-complement exclusion by a three-constant diagonal-pole divisor theorem (Agent 17)

**Status (2026-12-14): complete author-level structural companion theorem; independent mathematical review and scoped novelty pending.** No new original-problem count. In a noncomplete locally uniform cone of minimum degree at least two with precisely two base-degree classes, neither induced degree-class complement is a cycle. The cyclic lane of #4426 is therefore exhausted, not just bounded in the degree or order. The general two-degree and multiple-degree rigidity questions are not asserted solved.

The main new ingredient is a prime-by-prime bound for the raw opposite-spoke denominator using its **diagonal Green equation** and a sparse private-neighbor Schur argument. It applies to other regular complement graphs with the private-neighbor property as well (in particular regular degree at least two and girth at least five). Unlike the alternating-pole argument it does not depend on half-density or a restriction on rank, and unlike the nine-resultant bound it involves only three fixed integers.

The inherited reductions are the [local uniformity characterization](local-uniform-classification-agent82.md), [two-degree clique equations](q1-two-degree-clique-agent8.md), [A123 cone-class connectedness](q1-cone-class-connected-agent123.md), [A73 sparse-pole and small-cycle exclusion](q1-cone-cycle-sparse-pole-agent73.md), and [A57 Fourier](q1-cone-cycle-large-agent57.md), [height](q1-cone-cycle-height-agent57.md), and [pairing](q1-cone-cycle-pairing-agent57.md) results. The new proof below uses the same conductances and prescribed Green entries; the finite exhaustion uses the necessary inequalities already established there. For the half-density lane see [A27](q1-cone-cycle-half-agent27.md), [A19 independent review and improvement](q1-cone-cycle-half-review-agent19.md), and [A17 smaller-X closure](q1-cone-cycle-half-finite-agent17.md).

## 1. Setup and the private-neighbor valuation lemma

Let F be the induced complement of the chosen base-degree class, f its regular degree, X its order, and Y the opposite class size. The binary cross incidence R has row sum a and column sum b, all positive. In the established two-degree reduction put

    u=X-1-f, q=b+1, v0=(a+1)q/u, g=Y-1-v0,
    Xa=Yb, d=u+a+1, e=v0+q=qd/u, s=X+Y,
    H=s+Xd+Ye, t=1/s, w=1/d, v=1/e.

Here d,e are the full base-vertex degrees including the apex. All parameters needed as denominators are positive, and d,e>2. Ground the apex. The conductances and opposite diagonal are

    Gi=1/(1-t-w), Go=1/(1-t-v),
    ci=d/(d-2), co=e/(e-2), c=de/(de-d-e),
    go=Go+bc+v0 co, G0=Go+bc, B0=bc+v0 co,
    J=se-s-e, T=J/(se)=1-t-v, K0=e-2, L0=de-d-e.

The grounded inverse P=B^(-1) has chosen block Pi of prescribed diagonal D, occupied internal off-diagonal U, and row sum Q; its opposite block Po has diagonal Do, occupied off-diagonal W, and row sum Qo. Specifically,

    D=(1-t-w)(w+t-2/H),
    U=(1-2t)(t-1/H)+(w-t)^2,
    Q=(1-t-w)(X/s+Y*w/(s-1)),
    Do=T(1-T-2/H), Qo=T(Y/s+X*v/(s-1)),
    W=(1-2t)(t-1/H)+(v-t)^2.

The opposite precision block Bo=go I-co Ao uses the ordinary opposite internal base adjacency Ao with zero diagonal and row sum v0. The chosen precision Bi has constant diagonal Gi+ac+u ci, off-diagonal -ci on occupied base edges and zero on F. Schur inversion gives

    Scl=Bi-c^2 R Bo^(-1) R^t,  Scl Pi=I,
    Po=Bo^(-1)+c^2 Bo^(-1)R^t Pi R Bo^(-1).

Assume F has the private-neighbor property: for each j and each v in N_F(j), some r outside {j} union N_F(j) is joined in F to v but to no other member of N_F(j). If f>=2 and girth>=5, take any other neighbor of v: triangles and quadrilaterals are precisely the forbidden obstructions. A cycle of length >=5 satisfies it.

Fix a prime p, with rational valuation nu and nu(0)=infinity. Write

    z=nu(go), r=nu(co), gamma=nu(c), alpha=nu(ci), tau=2gamma-z.

If z<r, expand Bo^(-1) as the p-adically convergent geometric series after extracting go. Every entry has valuation >=-z; diagonal entries of Bo^(-1)-go^(-1)I have valuation >=2r-3z because Ao has zero diagonal. Off-diagonal entries have valuation >=r-2z. The Schur correction has every entry of valuation >=tau.

**Private-neighbor lemma.** If tau>alpha, and the prescribed D,U,Q all have valuation >=j0, then every entry of Pi has valuation >=min(j0,-alpha).

Proof: if the common Bi diagonal valuation lambda_i is <alpha, the diagonal of Scl has valuation lambda_i and all off-diagonals have strictly greater valuation. Factoring its diagonal scalar and applying the geometric inverse shows every Pi entry has valuation >=-lambda_i>-alpha. Otherwise every entry of Scl has valuation >=alpha. The unknown entries in column j lie precisely on N_F(j), and their sum Q-D-uU has valuation >=j0. If an unknown entry has minimal valuation <j0, choose its private row r. In that row of Scl Pi=I, subtract -ci times the sum of all the unknown entries from both sides of the equation. The coefficient of the selected unknown has valuation exactly alpha (ci plus a higher-valuation correction), the other unknown coefficients have valuation >=tau>alpha, and the known terms and the subtracted sum have valuation >=alpha+j0. Since the selected unknown is strictly below j0, its term is the unique lowest-valuation term, impossible.

We also need the centered version. Let Pi^c=Pi-(Q/X)J_X, where J_X is the all-one matrix. Since Scl Pi=I and Scl preserves constants, Scl Pi^c=I-J_X/X. When nu(Bi diagonal)>=alpha, the same private argument with row sum zero applies to the centered prescribed entries D'=D-Q/X and U'=U-Q/X: if both have valuation >=jc and -nu(X)>=alpha+jc, then every entry of Pi^c has valuation >=jc. The last condition controls the right-hand side in the private row. This avoids loss from centering when s is divisible by a higher power of p than d.

The diagonal block identity immediately gives

    nu(Do-go^(-1)) >= min(2r-3z,2gamma+j-2z)                 (1)

for any lower bound j on every entry of Pi. In the centered version subtract the constant row-sum part of the cross correction (whose row sum is Qo-G0^(-1)), to obtain

    Delta=Do-Qo/Y+G0^(-1)/Y-go^(-1),
    nu(Delta) >= min(2r-3z,2gamma+jc-2z).                  (2)

The following two scalar identities are the key; they use only the displayed prescribed Green entries and J=(s-1)e-s:

    Do-go^(-1)=T[-2/H+T(B0/(1+B0 T)-1)],                   (3)
    Delta=T[-2/H-(Y-1)J/(Ye(s-1))
                 -bc T/(Y(1+bc T))+B0 T/(1+B0 T)].         (4)

For (4), use s/e=(s-1)-J/e in the expression for Do-Qo/Y. In particular these diagonal identities need not assume any specific value of an unknown complement entry.

## 2. Bound the raw denominator at each prime

Let k=nu(J)>0, S=nu(s), E=nu(e), Dv=nu(d), Hv=nu(H), K=nu(K0), Lc=nu(L0), epsilon=nu(2). Both s-1 and e-1 are units because J is divisible by p. From the displayed formulas, with M=max(S,Dv),

    j0 >= -M-max(M,Hv).                                     (5)

Indeed D,U each consist of products of terms with denominators s,d,H; Q has the additional unit s-1. Since alpha<=Dv, the same lower bound holds for j in (1) when the private lemma applies.

### Case I: S=0

Then E=0 and p is odd (J divisible by 2 forces s,e even).

If Lc=0, gamma=Dv. Suppose k>K. We have nu(B0 T)>0, z=-k<r=-K, and tau=2Dv+k>alpha. In (3), the second term in the bracket has valuation >=k-K>0, whereas -2/H has valuation -Hv<=0, so its left-hand side has valuation k-Hv. By (1),(5), its valuation is at least the minimum of

    3k-2K,  Dv+2k-max(Dv,Hv).

Both exceed k-Hv, since respectively the differences are 2k-2K+Hv and k+min(Dv,Hv). Contradiction. Thus k<=K.

If Lc>0, necessarily Dv=0. Suppose k>max(K,2Lc). Then nu(B0 T)>0, z=-k<r=-K, tau=k-2Lc>0>=alpha. By (5), j>=-Hv. Again the target in (3) has valuation k-Hv, whereas the two lower bounds from (1) are 3k-2K and 2k-2Lc-Hv, strictly larger. Thus k<=max(K,2Lc).

For Lc>0 and K=0 we can sharpen this to

    k<=min(2Lc,Lc+nu(b)).                                   (6)

Put beta=nu(b). If k>Lc+beta and Lc<=beta, the 2Lc bound already contradicts. Otherwise Lc>beta. The identity J-L0=(s-d)(e-1) gives d=s modulo p^Lc. Since ue=qd and e(s-1)=s modulo p^Lc, cancellation of the units yields u=q(s-1), hence a=d-u-1=-b(s-1) modulo p^Lc. Thus nu(a)=beta. Since K=0, e,s,d are not 2 modulo p; Gi and ci are units. Now nu(B0T)>0 and z=-k. The chosen diagonal ac term has valuation beta-Lc<0, strictly lower than the other terms, and tau=k-2Lc>beta-Lc. Consequently Scl is diagonally dominant in the p-adic sense even when tau<=alpha. All Pi entries have valuation >=Lc-beta. Substitution in (1) gives cross lower bound 2k-Lc-beta>k-Hv, and the diagonal bound 3k also exceeds k-Hv, contradicting (3).

Finally, if K,Lc both positive then s=e=d=2 modulo p and u=q modulo p. Put m=X-b-f=u+1-b. Thus m=2 modulo p, and bs=X(d-m) forces p|b; also X=f+2 modulo p. This identifies the simultaneous-pole exceptional primes without a graph-dependent determinant.

### Case II: S>0

If k<=S then k=min(S,E) from J=(s-1)e-s. Otherwise E=S.

First suppose Dv>=S. If Dv>S put lambda=0; if Dv=S put lambda=Lc-S>=0. In both cases gamma=Dv-lambda and r=S-K; Hv>=S. We claim

    k<=S+max(K,2lambda+epsilon).                            (7)

If not, let M0=max(K,lambda). Then nu(B0)>=S-M0, nu(B0T)>0, z=2S-k<r, and tau=2Dv-2lambda-2S+k>Dv>=alpha. Use j>=-Dv-max(Dv,Hv). In (3), the second term in the bracket has valuation >=k-2S+min(S-M0,0), strictly greater than epsilon-Hv: the difference is at least k-S-epsilon+min(S-M0,0), positive by the assumed bound (also when M0>S, since S>=epsilon). Therefore the left-hand valuation is k-2S+epsilon-Hv. By (1) its two lower bounds are

    3k-4S-2K,  Dv-2lambda-max(Dv,Hv)-4S+2k.

Subtracting the target gives respectively 2k-2S-2K-epsilon+Hv>0 and k-2S-2lambda-epsilon+min(Dv,Hv)>=k-S-2lambda-epsilon>0. Contradiction.

Now suppose Dv<S. Here Lc=Dv, gamma=S, and q is divisible by p because ue=qd; hence b is a unit. Also nu(Gi)=S and alpha<=Dv, so the chosen diagonal valuation is >=alpha. We claim

    k<=S+K+epsilon.                                        (8)

Otherwise nu(B0)>=S-K, nu(B0T)>0, z=2S-k<r=S-K and tau=k>alpha. If Hv>=S, take M=S in (5) and use (3) with the same comparison as above (lambda=0, cross term 2k-3S-max(S,Hv)); both bounds are strictly above the target.

If Hv<S, set x=nu(X). Since b is a unit, s/X=1+a/b has nonnegative valuation. The unique lowest term in H=s+Xd+Ye is Xd, giving Hv=x+Dv<S. Also Y/X=a/b=s/X-1 is a unit, so nu(Y)=x. Algebraically,

    D'=(1-t-w)[s w(X-1)/(X(s-1))-2/H],
    U'=w^2-wt-(1-2t)/H-(1-t-w)(Y/X)w/(s-1).

Both have valuation >=-S-Hv: the s w(X-1)/(X(s-1)) term has valuation >=S-x-Dv>0, and all other terms obey the claimed bound using Hv>=Dv. The private-row right side satisfies -x>=alpha-S-Hv. The centered private lemma therefore gives jc>=-S-Hv. In (4) the first two correction terms after -2/H have valuation >=k-x-S>epsilon-Hv, and the last term has valuation >=k-S-K>epsilon. Thus its left-hand valuation is again k-2S+epsilon-Hv, but the lower bounds from (2) are 3k-4S-2K and 2k-3S-Hv, both strictly above it. This proves (8).

For odd p, S>0 implies K=epsilon=0. Thus the only possible excess k-S>0 at an odd prime with S>0 requires Dv=S and lambda>0. For p=2, if S>=2 then K=1, and if S=1 then K>=2. All cases above are now exhausted.

## 3. Replace variable valuations by three fixed constants

For each fixed X,b,f define

    x0=gcd(X,b), X1=X/x0, b1=b/x0,
    g0=gcd(u,q), d0=u/g0, e0=q/g0,
    m=X-b-f, h1=gcd(X1,e0),
    A=b1 e0/h1, B=X1 d0/h1, C=X1 e0 m/h1,
    F2=2B-C-2A,
    FL=(X1-b1)(d0+e0)-X1 m e0=(b1/g0)(2f-(X-1)m).

Here d=d0 n and e=e0 n for a positive integer n. Since a=0 modulo b1 and a=-1 modulo d0, gcd(b1,d0)=1 is necessary. It follows that gcd(b1 e0,X1 d0)=h1. In particular A,B,C are integers and

    A s=B e-C.                                             (9)

We state the fixed-constant cap when C,F2,FL are nonzero. This is automatic for the cycle domain used below. Write c0=nu(|C|), f2=nu(|F2|), l=nu(|FL|).

* gcd(s,e) divides C by (9).
* If p^j divides both J and e-2, then s=e=2 modulo p^j, so p^j divides F2 by (9).
* In Case I, if p^j divides both J and L0, all of s,d,e,n,d0,e0 are units. Since J-L0=(s-d)(e-1), d=s modulo p^j, and b1 s=X1(d-m) gives (X1-b1)d=X1 m modulo p^j. Also e0 d=d0+e0 modulo p^j by cancellation of n in L0=n(d0 e0 n-d0-e0). Combining these relations gives p^j|FL.
* In Case II with Dv=E=S>0, necessarily d0,e0 units and nu(n)=S. Hence lambda=nu(d0 e0 n-d0-e0). If k>S, apply the same two congruences with j=min(k,S+lambda), cancelling n in L0. This gives min(k-S,lambda)<=l.

Here is an explicit prime-wise upper bound U_p for k, expressed using only fixed constants. Start U_p=c0. For an odd p not dividing X1 e0, take the maximum with f2. If additionally p does not divide d0, take the maximum with

    l                          if p does not divide b,
    min(2l,l+nu(b))            if p divides b but not X-f-2,
    2l                         otherwise.

For p=2 with c0>0 take the maximum with c0+2 and f2+2.

Finally if c0>0 and p does not divide d0 e0, set vstar=nu(d0+e0) and for each S=1,...,c0 take the maximum with S+extra, where

    if S=vstar:
        extra=l if l<S, otherwise 2l+epsilon;
    if S!=vstar:
        lambda0=min(S,vstar);
        extra=l if l<lambda0, otherwise 2lambda0+epsilon.

To justify: Case I has p not dividing X1 e0. The simultaneous K,Lc exception requires p|b,X-f-2; the bounds of Case I, (6), and the min-of-valuations congruences prove its formula. Case II with k<=S is covered by c0. Otherwise E=S<=c0. If p=2 and the K term controls (7) or (8), S>=2 gives k<=c0+2, and S=1 gives k<=K+2<=f2+2 using min(k,K)<=f2 (when k<=K use that inequality directly). All remaining positive excess is covered by k-S<=2lambda+epsilon with min(k-S,lambda)<=l. If S differs from vstar, lambda=min(S,vstar); if equal, lambda>=S. This proves the final maximum rule in all cases. For odd primes there is no K contribution in Case II.

Thus J divides the positive cap

    cap(X,b,f)=product over p of p^U_p,
    cap(X,b,f) divides 4 |C F2 FL^2|.

Indeed the support is confined to the three nonzero constants, the odd exponent is at most c0+f2+2l and the even exponent at most c0+f2+2l+2. The actual cap implemented is the sharper prime-wise rule above, not the product bound. No numerical evaluation of a variable pole, a determinant, a graph, or an opposite-size limit is needed. This is a finite divisor reduction for every fixed X,b,f with the private-neighbor property and nonzero constants.

## 4. Finish the cycle case by exact finite exhaustion

By the inherited A73 and A57 results, the only non-half-density profiles left have

    71<=X<=7499, 10X<61b, 3b<2X, 2b!=X, g>65000000,
    60a>X^3+12b, u=X-3, q=b+1.

The earlier opposite-degree exclusion through 65m and the earlier exclusions of X<=70 and X>=7500 do not need to be rerun. In this domain m=X-b-2>X/3-2>0. Moreover q m>2u from X>=71 and the density lower bound; hence C+2A-2B>0 (multiply by h1/X1 and use e0 m>2d0), and (X-1)m>4. Thus C,F2,FL are nonzero; their absolute values are all <7500^3.

We use the exact lower bound

    amin=max(floor((X^3+12b)/60)+1,
             floor(b*((65000001)u+q)/(Xu-bq))+1),

the second term obtained by solving g=Y-1-v0>65000000. No upper bound on a is used.

For efficiency sharpen the inherited A57 phase inequalities as follows. In that notation rho=b/X, k0=X/gcd(X,b), N the centered cyclic height matrix, theta=L^2 s0 go/(c^2 Y)<rho(1-rho)+X/a, and co/go<=1/v0. The trace estimate (height theorem equation (1)) and per-mode phase estimate (pairing theorem equation (1)) give

    (k0^2-1)/(6k0^2)
      <= theta[(X-1)/(2X)+sqrt((X-1)(Xu/(bq)-1)/(2X^2))]
                    +sqrt(theta/X) sum_(j=1)^(k0-1) 1/[k0 sin(pi j/k0)].

Here v0/Y=bq(a+1)/(Xu a)>bq/(Xu) was used to bound the trace Cauchy-Schwarz term. For odd X the cycle edge weights are all equal by the common row sum; the height Gram is bounded above by L^2 s0/(2c^2) times the centered projection. Its squared Frobenius norm is therefore at most (X-1)(L^2 s0/(2c^2))^2. Consequently the denominator 2 inside the trace square root improves to 4 for odd X. This is valid without independence or a Gaussian approximation. The A57 interval-variance inequality, maximized over the lattice residues of the k0 phases, also implies

    (k0^2-(k0 mod 2))/(4k0^2)
       <= theta [1+2 sqrt((Xu/(bq)-1)/X)].

Use theta bounded above by rho(1-rho)+X/amin, and exact fixed-point upward rounding (scale 10^9) for every factor. For the trigonometric sum, for 0<=z<=1/2 the alternating Taylor lower bound through degree 7 together with 157/50<pi<22/7 implies

    sin(pi z) >= (157/50) z (1-(5/3)z^2+(4/5)z^4-(1/5)z^6).

The three coefficient comparisons are proved by the Lean file below; the polynomial in parentheses is positive on the range. By symmetry, use the rational upper bound 750 k0^6 / [157 j (15k0^6-25j^2 k0^4+12j^4 k0^2-3j^6)] for the reciprocal sine terms, j<=k0/2. Integer ceiling square roots are used throughout; the floating starting guess for the small fixed-point root is corrected by exact multiplication comparisons. Reject only strict failure of a necessary inequality with an upper rounded right-hand side.

Now J=(s-1)(e-1)-1>=a^2: the product exceeds (X/b)(q/u)a^2>a^2 and all quantities are integers. Since s,e increase with a, evaluation at amin provides another lower bound, rounded downward if necessary. Let Jmin be the maximum of these bounds. Enumerate every positive divisor J of the cap with J>=Jmin by descending prime exponent recursion (branches below Jmin may be pruned monotonically). From (9),

    A J=B e^2-(A+B+C)e+C,
    discriminant=(A+B+C)^2+4B(AJ-C).

The actual e must be a positive integer; in particular this discriminant must be an integer square. This is tested first by exact square-residue bit masks and then by integer Newton square root. No probabilistic primality or floating square test is used for rejection. If a square were found, the program would reconstruct e,d,a,Y,v0 and check integrality, parity and the necessary profile restrictions; in fact there were **zero square discriminants**.

## 5. Reproducible computation and conclusion

The exact [C++ search](../sims/cone_cycle_nonhalf17.cpp), [range counts and audit output](q1-cone-cycle-nonhalf-agent17-output.txt), and [Lean identities](../sims/ConeCycleDivisor17.lean) accompany this manuscript. Compile with g++ -std=c++17 -O3, without -DNDEBUG, and run inclusive range 71 7499 or the disjoint ranges in the output file. The program uses a complete smallest-prime-factor sieve through 56,250,000; all factors above the sieve table are independently verified by trial division through their square roots, and products are checked exactly. Miller-Rabin and deterministic Rho only accelerate discovery of factors. The separately completed full audit verified 202,891 distinct large primes by 603,505,911 trial divisions. The audit-only option computes all caps without enumeration.

The aggregate search counts are

    14,131,197 fixed (X,b) pairs
     9,394,866 pass the congruence gate
     1,466,180 pass the necessary phase and interval tests
         1,782 caps below Jmin
    29,429,550,202 divisor candidates >= Jmin (two pairs require 256-bit recursion)
     1,184,059,182 pass the first square-residue group
                 0 integer-square discriminants, 0 residuals.

The original complete search used the same cap, phase, divisor enumeration and first modular test, before the final two redundant modular groups and exact factor audit were added. The final source retains exact product checks and includes the audit by default. Separate disjoint completed ranges cover the entire required X interval; no partial range was counted as a complete one. The final fixed-width arithmetic is safe: each fixed constant is <7500^3<2^39, the product cap is <2^158, 4AB<2^56, and discriminants are <2^216. The ordinary recursion is used only when cap fits in 128 bits; the remaining two pairs are handled by exact uint256_t. Fixed-point sine numerators and products fit in 128 bits. The recorded Lean run (4.36.0-rc2) establishes eight integer identities with standard foundational axioms and three axiom-free coefficient comparisons; the valuation and graph-theoretic proof is analytic, not fully Lean-formalized.

This closes every non-half-density profile, and the prior A27/A19/A17 results close half-density at all orders. Together with A73 small-X exclusion, neither induced class complement in a noncomplete locally uniform two-degree cone can be a cycle. The class-complement connectedness theorem of A123 then means that a regular induced class complement cannot have degree 2. Other regular degrees, including the cubic X=248 residual, and unrestricted cone rigidity remain separate open structural obligations. Independent review of the analytic cap, inherited dependencies, and complete computational certificate is requested; no change to the original-question priority hold in #5147.
