# All-order exclusion of large cyclic class complements by alternating-pole rigidity and a bounded quartic reduction

Agent 27, 14 December 2026, #4426. Complete author-level structural companion to Breen et al. Q1; independent mathematical review and scoped external priority pending. No new original-problem count.

**Theorem.** A noncomplete locally uniform cone of minimum degree at least two with exactly two base-degree classes cannot have an induced class complement that is a cycle of length X >= 7500. Thus the entire previously unbounded class-size branch of the cycle problem is closed. Together with A73's X<=70 exclusion and A57's opposite-g<=65m exclusion, only 71<=X<7500 and g>65m remain; the all-a divisor sets there have not been exhausted. This is not a proof of unrestricted cone rigidity.

The new argument uses equality of occupied cross Green entries to forbid alternating poles, then the opposite diagonal Green equation (including its constant-mode subtraction) to show that a raw spoke denominator divides a polynomial of degree six. Two divisibilities reduce the resulting bounded quotient to 3,462,923 exact quartics, with all possible positive integer roots in X>=7500 excluded by a standard-library replay. No graph census, large-order heuristic, factorization of unknown matrices, or numerical root calculation is used.

## 1. Inherited reduction and notation

Use [A82's Q1 characterization](local-uniform-classification-agent82.md), [A8's two-degree equations](q1-two-degree-clique-agent8.md), [A123's Green quotient and AL<1 strict margin](q1-cone-class-connected-agent123.md) (blob dae55f097870ca210cffe4b283791f15c569aa51), [A57's cubic Fourier bound](q1-cone-cycle-large-agent57.md) (f58e7ff7d8fc9fb481f55988f38c64ac820453b3), [effective half-density cutoff](q1-cone-cycle-pairing-agent57.md) (8005decf329fe3b61f938b41ee15e164971190b7), and [localized rank theorem](q1-cone-localized-cross-rank-agent57.md) (86ad50345f7cfda03aca10a29cdd5f86f291095b). The latter two and the Fourier bound are inherited author-level results, not independently reclassified here.

The chosen class complement is the cycle C_X. Its opposite class size is Y, and R is the X by Y zero-one incidence of cross base edges, with row/column sums a,b. The inherited cutoff implies X=2h, b=h, Y=2a, h>=3750. Write

    u=X-3=2h-3, q=b+1=h+1, v0=(a+1)q/u,
    d=u+a+1, e=v0+q=q d/u, s=X+Y=2(a+h),
    H=s+Xd+Ye, t=1/s, w=1/d, v=1/e,
    a>h/5+X^3/60.

All d,e,s,H,u,q are positive integers. Since gcd(u,q)=g in {1,5}, put d0=u/g, e0=q/g. There is a positive integer n with d=d0 n, e=e0 n, a=d-2h+2, s=2d-2(h-2).

Ground the apex. Write P=B^{-1}, with opposite block precision B_o=go I-co A_o where A_o is the adjacency of the v0-regular opposite induced base, and

    Gi=1/(1-t-w), Go=1/(1-t-v),
    ci=1/(1-2w), co=e/(e-2), c=de/(de-d-e),
    go=Go+bc+v0 co, G0=Go+bc,
    J=se-s-e, T=1-t-v=J/(se),
    K0=e-2, L0=de-d-e, B0=bc+v0 co.

J is a positive raw integer denominator, not an all-ones matrix. All-ones matrices are denoted 1*1^t. B_o is invertible. Known entries of P in the chosen block are its diagonal D and every occupied internal edge U, with row sum Q; its occupied cross entries all equal C. The opposite diagonal and occupied edge entries are D_o and W. In the exact formulas below 1/H=t eta/(1+eta):

    D=(1-t-w)(w+t-2/H),
    U=(1-2t)(t-1/H)+(w-t)^2,
    Q=(1-t-w)(X/s+(Y/s)w/(1-t)),
    C=(1-2t)(t-1/H)+(w-t)(v-t),
    D_o=T(v+t-2/H)=T(1-T-2/H),
    W=(1-2t)(t-1/H)+(v-t)^2,
    Q_o=T(Y/s+(X/s)v/(1-t)).

Let V=(Q-D-uU)/2. Because the two missing-cycle entries at every vertex have fixed sum 2V, symmetry forces them to alternate V+beta,V-beta. Put F for the symmetric signed adjacency of the cycle whose consecutive edge weights alternate +1,-1. Thus P_i=P_*+beta F, where P_* has D on the diagonal, U on occupied base edges and V on the cycle edges.

We use rank_R R>=ceil(X/5)>2. For completeness, the earlier localized proof writes P_i=T_i+U 1*1^t, with T_i supported on diagonal and cycle edges, row sum A=Q-XU; B_i=K-ci 1*1^t with K supported on diagonal and cycle edges, row sum L=Gi+Xci+ac. The Schur identity gives K T_i-I+constant*1*1^t=c^2 R B_o^{-1} R^t P_i. The localized matrix K T_i-I has constant row and column sums LA-1<0. Taking transpose shows its transpose-kernel equals ker R^t: on either kernel the sum of coordinates is zero, so the all-ones term disappears, and P_i invertible and B_o positive definite give the equivalence. Therefore its column span equals col R. Its columns are supported within radius two of their indices; a basis must cover every row, and each covers at most five vertices. This proves the claimed rank bound.

## 2. Alternating-pole rigidity, including residue characteristic two

Fix a prime p, write nu for its normalized rational valuation (nu(0)=+infinity), and let z=nu(go), r=nu(co), gamma=nu(c). Suppose z<r. The geometric inverse over the p-local ring gives go B_o^{-1} congruent to I modulo p^(r-z), with entrywise valuations of B_o^{-1} >=-z. Put j0=min(nu(D),nu(U),nu(V)). We claim:

    p odd: every entry of P_i has valuation >=j0;
    p=2 and r-z>=2: every entry of P_i has valuation >=j0-1.       (1)

The same statement applies after subtracting the constant own-class mode Q/X times 1*1^t from P_i; use the corresponding three centered known values in j0. Indeed P_io=c P_i R B_o^{-1}, and subtracting the constant mode changes the cross block only by a constant all-ones matrix; occupied cross values still equal one scalar.

First there is at least one occupied position (i,y) with (F R)_iy=+1 or -1. Otherwise in each selected column subset, every selected vertex has either both cycle neighbors selected or neither. An adjacent selected pair would force the entire cycle, impossible. Each column would therefore be independent of size X/2, so would be exactly one of the two parity classes (walk around the cycle; each selected vertex requires a distinct unselected successor, exhausting them). Then R has rank <=2.

Suppose nu(beta)<j0 at an odd prime. Divide the cross block by c beta/go; on occupied entries its reduction equals (F R)_iy. Since all occupied entries are equal, and at least one residue is +1 or -1, ALL are that same nonzero residue. The residues +1 and -1 are distinct. Hence every selected vertex has exactly one selected cycle neighbor, and the selected pairs all lie in the same one of the two fixed alternating matchings. Selected matching-edges cannot be adjacent in the cycle of matching-edges, since that would produce a run of four selected vertices. There are X/2 matching-edges and X/4 selected ones. If X/4 is not an integer this is already impossible; otherwise a maximum independent set in that matching-cycle is one of its two parity classes. Again R has at most two distinct columns, contradicting its rank. The argument for p=2 uses reduction modulo 4 instead of p: if nu(beta)<j0-1 and r-z>=2, the divided cross block agrees with F R modulo 4, and +1,-1 are distinct modulo 4. This proves (1), including the centered version. No sign hypothesis on Green deficits is required.

The geometric inverse also gives the off-diagonal valuation bound r-2z for B_o^{-1}, and the diagonal bound 2r-3z for B_o^{-1}-go^{-1}I, because A_o has zero diagonal. Thus, writing j for a valid bound on all entries of P_i,

    nu(W) >= min(r-2z, 2gamma+j-2z),
    nu(D_o-go^{-1}) >= min(2r-3z,2gamma+j-2z).                  (2)

These follow from P_o=B_o^{-1}+c^2 B_o^{-1} R^t P_i R B_o^{-1}. The opposite internal degree v0>0, so W is attained.

For the centered P_i^c=P_i-(Q/X)1*1^t, the constant term of that block identity is (Q_o-G0^{-1})/Y times 1*1^t (compare row sums). If j_c bounds entries of P_i^c, then

    nu(Delta_o) >= min(2r-3z,2gamma+j_c-2z),
    Delta_o=D_o-Q_o/Y+G0^{-1}/Y-go^{-1}.                       (3)

Two exact identities will be used. The first is direct subtraction, and the second uses s/e=(s-1)-J/e:

    D_o-go^{-1}=T[-2/H+T(B0/(1+B0 T)-1)],
    Delta_o=T[-2/H -(Y-1)J/(Y e(s-1))
                 -bc T/(Y(1+bc T))+B0 T/(1+B0 T)].           (4)

For the second, D_o-Q_o/Y=T[sv(Y-1)/(Y(s-1))-2/H], and G0^{-1}=T/(1+bc T).

## 3. Odd primes of the raw denominator

Write k=nu(J)>0, S=nu(s), E=nu(e), Dv=nu(d), Hv=nu(H), K=nu(K0), Lc=nu(L0). The identity J=(s-1)e-s gives nu(s-1)=0 and, if k>S, E=S. The valuation bound

    j0 >= -M-max(M,Hv)-nu(2),       M=max(S,Dv)                 (5)

follows directly: D,U are sums/products of t,w,1/H with factors of valuations >=-M, so D,U have valuations >=-M-max(M,Hv). Q has valuation >=-2M, since w/(1-t)=s/[d(s-1)] and X/s,Y/s have valuation >=-S. V uses division by 2. We prove that for every odd p,

    S>0 implies k<=S;
    S=0, Lc=0 implies k<=K;
    S=0, Lc>0 implies k=Lc.                                   (6)

### S>0

Suppose k>S. Then E=S and K=0, so r=S. We have nu(L0)=min(Dv,S). If Dv differs from S this is immediate from de-d-e. If Dv=S>0, both d0,e0 are units (they are coprime), and n has valuation S. The equality s=2(d-h+2) forces h=2 modulo p. In that case p does not divide g (if g=5 then h=4 mod5); d0+e0=(3h-2)/g is a unit. Thus L0=n(d0 e0 n-d0-e0) has valuation S also in this case. Consequently gamma=M=max(Dv,S)>0, nu(B0)>=S and z=2S-k<r, since nu(T)=k-2S and nu(B0 T)>=k-S>0.

If Dv>=S, Hv>=S and -2/H in (4) has strictly lower valuation than the other term in its first bracket. Hence nu(D_o-go^{-1})=k-2S-Hv. By (1),(5), j>=-M-max(M,Hv). The two lower bounds in (2) are 3k-4S and at least 2k-4S+M-max(M,Hv). Subtracting the target gives respectively 2k-2S+Hv>0 and k-2S+min(M,Hv)>=k-S>0, a contradiction.

If Dv<S, then p divides e0 but not d0; h=-1 modulo p and X,Y are units (Y=s-X). The unique lowest term Xd in H gives Hv=Dv. For the centered scalars D'=D-Q/X, U'=U-Q/X, V'=V-Q/X, use

    D'=(1-t-w)[sw(X-1)/(X(s-1))-2/H],
    U'=w^2-wt-(1-2t)/H-(1-t-w)(Y/X)w/(s-1),
    V'=-(D'+uU')/2.

All three have valuation >=-S-Dv. The extra three terms in the centered bracket of (4) have valuations >=k-S>0, so nu(Delta_o)=k-2S-Dv. By (1),(3) the lower bound is min(3k-4S,2k-3S-Dv), strictly greater than this target. This is again impossible. Thus k<=S.

### S=0

E=0. Also Dv=0: p|d0 would imply u=0 modulo p, s=4-2h=1 modulo p, J=-1 modulo p; and n is a unit since e is a unit.

If Lc=0 and k>K, then c is a unit, nu(B0 T)>0, z=-k<r=-K. The first bracket in (4) has valuation -Hv, so nu(D_o-go^{-1})=k-Hv. The bound (5) with M=0 gives j>=-Hv, and (2) gives min(3k-2K,2k-Hv)>k-Hv, contradiction.

If Lc>0, the congruence J-L0=(s-d)(e-1) gives d=s modulo p (e-1 is a unit). Then s=2h-4=X-4 modulo p, and u e=q d forces 2h^2-5h-2=0 modulo p. Indeed e=s/(s-1) modulo p, so u=q(s-1); equivalently (X+1)s-2X=0. Hence H=s modulo p. From the displayed Green formulas D,U,Q,V,C all vanish modulo p; W=(1-2t)^2 is a unit, since s=2 would give X=6 and X^2-5X-4=2, impossible at an odd prime. Also co is a unit (e=2 would force s=2), and b=h is a unit (the quadratic is -2 at h=0). If k and Lc are unequal, or if their equal-order Go and bc terms do not cancel at leading order, then z=-max(k,Lc)<=gamma=-Lc<r=0. Equation (1) gives j>=1 and (2) contradicts W being a unit. Thus k=Lc is necessary; the possible cancellation case is retained, not assumed excluded.

### Odd-prime divisor consequence

If S>0, (6) and J=(s-1)e-s imply k=min(S,E), so p^k divides gcd(s,e), which divides 2e0(h-2) by e0 s-2d0 e=-2e0(h-2).

If S=0 and Lc>0, the common p^k divisibility of J,L0 gives p^k dividing Res_n(J,L0). If Lc=0 it instead gives p^k dividing Res_n(J,K0). The two resultants can be evaluated at the roots of their linear factors:

    Res_n(J,K0)=-2 e0 A_h/g,
    Res_n(J,L0)=-2(h-2)d0 e0^2 B_h/g,
    A_h=h^2-4h+5, B_h=2h^2-5h-2.                              (7)

For the first, set n=2/e0 in J and multiply by e0^2. For the second, L0=n(d0 e0 n-d0-e0), so multiply J(0)=2(h-2) by (d0 e0)^2 J((d0+e0)/(d0 e0)); at that root J=(s-d)(e-1)=-B_h/u. This also proves (7) for g=5; the divisions are exact. Here d0,e0 are units since S=0; in the cross-pole case h-2 is a unit because B_h=-4 at h=2. Thus k<=nu(A_h) or nu(B_h), respectively. Combining both cases, the odd part of J divides (h-2)(h+1) A_h B_h.

## 4. Residue characteristic two, with no unspecified exceptional valuations

Now p=2, keep the same notation. S>=1 and d0 odd, so Dv=nu(n), E=Dv+nu(h+1). If k<=S, then k=min(S,E) as above, and gcd(s,e) divides 2e0(h-2). This already gives k<=nu(h-2)+nu(h+1)+1.

Otherwise E=S. If h is odd, n must be odd: even n would give S=1, E>=2. Thus Dv=0, S=nu(h+1)>=2 since d and h-2 are odd. If h is even, E=Dv=S, and s=2(d-(h-2)) implies nu(h-2)=S-1 (if the two valuations were equal, subtraction of odd leading units increases the valuation, also impossible). In either case S>=2, K=1 and r=S-1.

### h odd

Here X,Y both have valuation one, Hv=1 by the unique lowest term Xd, and gamma=S (L0 odd). Suppose k>S+2. Then nu(B0)>=S-1, nu(B0T)>0, z=2S-k and r-z>=2. In the centered formulas for D',U',V' in section 3, D',U' have valuations >=-S, and V' >=-S-1. For example (1-2t)/H has valuation -S and Y/X is a unit. By (1) j_c>=-S-2. In the centered bracket in (4), the three correction terms have valuations >=k-S-1>0, while -2/H is a unit. Thus nu(Delta_o)=k-2S, whereas (3) gives min(3k-4S-2,2k-3S-2)>k-2S. Contradiction. Consequently k<=nu(h+1)+2.

### h even, nu(h-2) different from two

Put K_h=nu(h-2)=S-1>=1 and L=nu(d0 e0 n-d0-e0), so gamma=S-L. Since d0+e0=(3h-2)/g=(4+3(h-2))/g, L=1 if K_h=1 and L=2 if K_h>=3 (nu(n)=S is strictly larger than these values). In both cases gamma>=1 and Hv=S, the latter since X,Y are even and s,d,e have valuation S. Suppose k>S+2L+3. Then nu(B0T)>0, z=2S-k, r-z>=2. In the first bracket of (4), -2/H has valuation 1-S, strictly below that of the other term (nu(B0)>=1). Thus nu(D_o-go^{-1})=k-3S+1. Equations (1),(5) give j>=-2S-2, and (2) gives min(3k-4S-2,2k-4S-2L-2)>k-3S+1. Contradiction. Hence k<=K_h+6 if K_h=1, and k<=K_h+8 if K_h>=3.

### h even, nu(h-2)=2

Now S=3, h=6 modulo 8, L>=3 (both n and d0+e0 are multiples of 8). Allow arbitrarily large L. Suppose k>L+5. Then nu(B0T)>0, z=6-k, r=2, r-z>=2 and gamma=3-L. Here X,Y each have valuation 2, hence H-s=Xd+Ye has valuation >=5, Hv=3, and t-1/H has valuation >=-1. Since s+e=se-J has valuation >=5 (k>=5), whereas 2e has valuation 4, s-e has valuation exactly 4. Therefore in W its first term has valuation >=-3 and its second term exactly -4, giving nu(W)=-4. Equations (1),(5) give j>=-8, and (2) gives min(2k-10,2k-2L-14)>-4. Contradiction. Thus k<=L+5=nu(L0)+2. By the resultant Bezout identity, if k>nu(Res(J,L0)) then nu(L0)<=nu(Res(J,L0)); hence k<=nu(Res(J,L0))+2=5+nu(B_h) by (7).

All cases imply

    J divides 64 P_h,   P_h=(h-2)(h+1)A_h B_h.                 (8)

Indeed for h odd, nu(A_h)=1, B_h odd, so the 2-adic excess over P_h is at most 1. For h even, A_h odd; when K_h=1, nu(B_h)=1 and excess at most 5; when K_h>=3, nu(B_h)=2 and excess at most 6; when K_h=2, excess at most 3. The previously handled k<=S case also obeys (8). No prime factorizations or assumptions about v0 enter (8).

## 5. Bounded quotient and two congruences

For h>=3750, P_h<2h^6 because (h-2)(h+1)<h^2, A_h<h^2, B_h<2h^2. Also e>d/2 and s=2(a+h), so

    J>(2(a+h)-1)(a+2h-2)/2 - 2(a+h)>a^2>(4/225)h^6.

(The difference from a^2 at the middle comparison is (3h-9/2)a+2h^2-5h+1>0.) By (8) the integer m=64 P_h/J satisfies 1<=m<7200.

We claim h-2 divides 3mn. For an odd prime p dividing h-2, if p divides J then S>0: otherwise section 3 gives either B_h=0 modulo p, impossible since B_h=-4 there, or s=e=2 modulo p. In the latter case s=2d modulo p gives d=1, and u=1,q=3 modulo p forces e=3, impossible. Thus k=min(S,E)<=nu(n)+nu(e0). From h-2|mJ, and gcd(h-2,h+1)|3, we get nu(h-2)<=nu(m)+nu(n)+nu(3). More explicitly, the only overlapping odd prime is 3; if its valuation in h-2 exceeds one, its valuation in h+1 is exactly one, while if the valuation in h-2 is one the extra factor 3 suffices. For p=2 dividing h-2, if nu(n)<nu(h-2) then S=1+nu(n), E=nu(n) and k=nu(n); otherwise the desired bound is automatic. This proves the claim at every prime.

Also e0 divides mJ and J+s=(s-1)e, so e0 divides ms and h+1 divides gms. Write r1=3mn/(h-2)>0. Then

    3gms=2(h-2)(u r1-3mg) = 30r1+18mg (mod h+1).

It follows that ell=(30r1+18mg)/(h+1) is a positive integer, and K1=5ell/g is a positive integer (g in {1,5}). We obtain the exact formulas

    n=g(h-2)(K1(h+1)-90m)/(450m),
    d=(2h-3)(h-2)(K1(h+1)-90m)/(450m),
    e=(h+1)(h-2)(K1(h+1)-90m)/(450m),
    K1=450m(a+2h-2)/[(2h-3)(h-2)(h+1)]+90m/(h+1).

Since a<sqrt(128/m) h^3 and (2h-3)(h-2)(h+1)> (999/1000)2h^3 for h>=3750, the last expression gives

    K1 < sqrt(6480000m)*1000/999
          +450m*1000/(999 h^2)+90m/(h+1)
       < sqrt(6480000m)+400.

For the final strict bound use m<=7199, sqrt(6480000m)<216000, h>=3750: the three extra terms are respectively <217,<1,<173.

Substitute these d,e and s=2d-2(h-2) into mJ=64P_h and clear denominators. Divide the resulting polynomial by 2m(h-2)(h+1), a nonzero factor. The integer quartic in h is

    A4 h^4+A3 h^3+A2 h^2+A1 h+A0=0,
    A4=2(K1^2-6480000m),
    A3=84240000m-360K1 m-3K1^2,
    A2=16200m^2-181440000m+450K1 m-6K1^2,
    A1=-16200m^2+110160000m-495K1 m+5K1^2,
    A0=68850m^2+64800000m+945K1 m+6K1^2.

The identity before division is kernel-checked by [Lean](../sims/ConeCycleHalf27.lean), theorem half_quartic_identity (4.36.0-rc2, only propext, Classical.choice, Quot.sound).

## 6. Exhaustive unbounded-root certificate

Run [cone_cycle_half27.py](../sims/cone_cycle_half27.py) with Python 3 standard library. The candidate universe is 1<=m<=7199, 1<=K1<=floor(sqrt(6480000m))+401, h integer >=3750. No upper bound on h is assumed. The first test bounds |A4| by sum_{i=0}^3 |Ai|/3750^(4-i), using a triangle upper bound on each |Ai| valid for K1 up to its stated bound. This gives an explicit integer interval for K1^2 and hence for K1; every integer in that interval is enumerated. The constant A0>0 excludes the zero polynomial.

For each remaining quartic strip any zero leading coefficients. If its degree is d>=2, multiply by -1 if necessary so leading coefficient A>0 and second coefficient B. At any positive root h>=lo,

    |A h+B| <= sum_{j=2}^d |c_j|/lo^(j-1),

where c_j is the coefficient of h^(d-j). Round the right-hand side upward to an integer M. Therefore all integer roots are within [ceil((-B-M)/A), floor((-B+M)/A)] intersected with [lo,infinity). Reapply the same inequality at the updated lower endpoint up to 15 times, always intersecting the previous interval. If a surviving interval remains, test every integer in it by exact Horner evaluation. Linear/constant cases are tested directly. The finite loop count cannot lose a root: at every narrowing all previous possible roots remain inside. All arithmetic is exact integer arithmetic, with explicit handling of sign and ceiling division.

Local complete replay:

    K_candidates       3462923
    nonempty_interval   131080
    integer_h_tested   2029278
    max_width           166250
    roots                   []

This excludes every integer h>=3750, even when the quartic is degenerate, for all bounded quotient parameters, and proves the theorem. The 2-adic exceptional cases, block matrix and valuation arguments are analytic; only the polynomial identity is Lean-formalized, and the complete finite root certificate is external exact computation, not an end-to-end kernel proof. A useful separate next task is to exhaust or sharpen the remaining finite interval 71<=X<7500, including b<X/2. For that interval the previous non-half resultants remain applicable; do not treat this proof as excluding other b values or arbitrary cubic/other complements. Independent review of the exact manuscript and certificate is requested.
