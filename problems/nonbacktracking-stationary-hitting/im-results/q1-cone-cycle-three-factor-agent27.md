# Three-factor divisor cap for every cyclic class complement

Agent 27, 14 December 2026, #4426. New all-order necessary conditions; author-level, independent review pending. This supersedes the nine-resultant exponent cap for the cycle lane, not the general cone problem.

## Statement

Use the notation of [A57](q1-cone-cycle-large-agent57.md) and [the half-density proof](q1-cone-cycle-half-agent27.md), but **do not assume half-density**. Let X>=71, 10X/61<b<2X/3, u=X-3, q=b+1, g1=gcd(u,q), d0=u/g1, e0=q/g1, and h0=X-b-2. The integer degree equations give d=d0*n, e=e0*n, a=d-u-1, and b*s=X(d-h0). Set

    Gs=gcd(b*e0,X*d0), GL=gcd(b*e0,X-b),
    Cs=X*e0*h0/Gs,
    CK=abs(X*(2*d0-e0*h0)-2*b*e0)/Gs,
    CL=abs((X-b)*(d0+e0)-X*h0*e0)/GL,
    FW=abs((X+2)*d0-X*e0).

If any indicated division is not integral, there is no feasible profile. All four integers are positive: q*h0>2u from the density bounds and X>=71; X(h0)> (X-b)*(d0/e0+1), since d0/e0<61/10 and h0=X-b-2; also d0>e0.

Let J=(s-1)e-s. For each prime p put c_s=val_p(Cs), c_k=val_p(CK), c_l=val_p(CL), f=val_p(FW), t_b=val_p(b), and chi=val_p(2). Define

    A_p = 0 if c_s=0,
          c_s+2*chi+2*c_l*[p divides d0+e0] otherwise;
    B_p = max(c_k, c_l+min(c_l,max(c_k,t_b)+f)) if p is odd;
          c_k+2 if p=2 and c_k>=2, and 0 otherwise.

Then

    val_p(J) <= max(A_p,B_p).                              (1)

In particular only the prime factors of three explicitly given fixed integers Cs, CK, CL can occur. The fourth integer FW affects only the exponent on already present factors. A simpler but less economical consequence is J | 4 Cs CK CL^2 (at p=2 a single factor 4 suffices even in the overlapping branches).

## Alternating sparse Schur transfer

Use P_i for the chosen inverse block, B_i its precision block, E=c^2 R B_o^(-1)R^t, B_o=go I-co A_o. Put T=J/(se), K0=e-2, L0=de-d-e, H=s+Xd+Ye, and B0=bc+v0*co. For valuations write k=val(J)>0, S=val(s), E_v=val(e), D_v=val(d), H_v=val(H), K=val(K0), Lc=val(L0), gamma=val(c), r=val(co), z=val(go), alpha=val(ci).

The two missing entries in any chosen row have fixed sum by the class quotient. Thus for an odd cycle P_i is completely prescribed and circulant; for an even cycle write P_i=P_*+beta F, where P_* is circulant with prescribed diagonal D, occupied entry U and missing entry V=(Q-D-uU)/2, and F is the alternating signed cycle adjacency (successive signs +1,-1). The shift of both indices by one changes F to -F and preserves P_*. The same decomposition holds for the centered block P_i'=P_i-(Q/X)11^t.

If z<r, the geometric inverse gives entrywise val(E)>=e_c=2gamma-z. Write B_i=lambda I+ci A_F-ci 11^t, with lambda=Gi+ac+(X-2)ci and A_F the unsigned cycle adjacency. The matrix B_i F has entry of valuation alpha at distance two, and entry of valuation val(lambda) at distance one when lambda!=0. Indeed AF has zero diagonal and entries +/-1 at distance two; 11^tF=0. Thus there is an entry of valuation m=min(alpha,val(lambda)). B_i F changes sign under simultaneous cyclic shift.

Take the difference of the (i,j) and (i+1,j+1) equations in (B_i-E)P_i=I, at an entry attaining m. The B_i P_* term and right side cancel. The coefficient of beta is 2(B_i F)_ij-(EF)_ij+(EF)_(i+1,j+1). If e_c>m+chi, it has valuation m+chi; the remaining right side has valuation >=e_c+j0, where j0 bounds all the prescribed entries of P_*. Hence val(beta)>=j0, and all P_i entries have valuation >=j0. Exactly the same argument applies to P_i' because its right side I-11^t/X is also circulant. For odd X there is no beta. This proves the claimed transfer without any rank condition, density condition, or division by an unknown graph determinant.

The explicit Green formulas in the half-density proof are valid at arbitrary density. In particular with M=max(S,D_v),

    j0 >= -M-max(M,H_v)-chi,                               (2)
    val(W) >= min(r-2z,2gamma+j-2z),
    val(D_o-go^(-1)) >= min(2r-3z,2gamma+j-2z),
    val(Delta_o) >= min(2r-3z,2gamma+j_c-2z),               (3)
    Delta_o=D_o-Q_o/Y+1/(Y*(Go+bc))-go^(-1).

Here j and j_c bound the chosen block and its centered version. The last three estimates follow from the opposite inverse block and the geometric inverse; subtracting the constant own-class mode uses its exact class row sum. Also

    D_o-go^(-1)=T[-2/H+T(B0/(1+B0*T)-1)],
    Delta_o=T[-2/H -(Y-1)J/(Y*e*(s-1))
              -bc*T/(Y*(1+bc*T))+B0*T/(1+B0*T)].           (4)

## Primes for which s is divisible

If k<=S, the equation J=(s-1)e-s gives k=min(S,E_v). If k>S then E_v=S, and Lc=min(D_v,S) except possibly D_v=S with Lc>S. Put L=max(Lc-S,0). Thus gamma=M-L; r=S-K; alpha<=D_v. If L>0, necessarily D_v=S, d0,e0 are units, and n has valuation S. The factorization L0=n(d0*e0*n-d0-e0) then shows p divides d0+e0.

We prove

    k <= S+max(K+chi, 2L+2chi).                            (5)

Suppose otherwise. With tau=k-2S=val(T), both r+tau and gamma+tau exceed chi. Thus B0*T has valuation >chi, go has valuation z=-tau<r, and e_c=2M-2L+k-2S>alpha+chi. The sparse Schur transfer applies also to the centered block.

If H_v>=S, the first identity (4) has valuation tau+chi-H_v. Indeed the correction inside the bracket has valuation >=tau+min(0,gamma,r), strictly above chi-H_v by the assumed bounds. Using (2), (3), the second lower bound for the diagonal difference exceeds that value by at least

    k-2S-2L+min(M,H_v)-2chi >= k-S-2L-2chi >0.

The first lower bound exceeds it by 2(k-S-K)+H_v-chi>0. Contradiction.

If H_v<S, necessarily D_v<S and L=0. Put R_x=val(X); then R_x+D_v<S, val(Y)=R_x, and H_v=R_x+D_v (the term Xd uniquely has least valuation). The centered prescribed entries can be written

    D'=(1-t-w)[s*w*(X-1)/(X*(s-1))-2/H],
    U'=w^2-w*t-(1-2t)/H-(1-t-w)*(Y/X)*w/(s-1),
    V'=-(D'+u*U')/2.

Their valuations are all >=-S-H_v-chi. In the second identity (4), the three correction terms have valuations respectively >=k-R_x-S, >=k-S-R_x, and >chi. They are all strictly greater than chi-H_v. Hence val(Delta_o)=tau+chi-H_v. The centered transfer and (3), using gamma=S, yield a lower bound exceeding this value by at least min(2(k-S-K)+H_v-chi,k-S-2chi)>0. Contradiction. This proves (5), including p=2 with S=1 and arbitrarily large val(e-2).

To turn (5) into a fixed cap, note the integral identity

    b*e0*s-X*d0*e=-X*e0*h0.

It implies min(S,E_v)<=c_s after dividing both coefficients by Gs. When k>S, E_v=S, so S<=c_s. If L>0, use e-1 a unit and J-L0=(s-d)(e-1). Writing L'=d0*e0*n-d0-e0, the identity

    b*e0*(s-d)=(X-b)*L'+(X-b)*(d0+e0)-X*h0*e0

gives c_l>=min(k,L) after dividing by GL. Consequently if k<=S+2L+2chi then k<=A_p (the trivial case L>=k gives c_l>=k). If p is odd, K=0. If p=2 and S>=2, K=1, so the first alternative in (5) is also covered by A_p. If p=2 and S=1, then K>=2. For k<=K+2, both s-2 and e-2 are divisible by p^min(k,K), since J=(s-2)(e-1)+(e-2). Substitution into the preceding linear identity gives c_k>=min(k,K)>=k-2; also c_k>=2 since k>S. Thus k<=B_p. These cover every prime with S>0.

## Primes for which s is a unit

If S=0 then E_v=0 and p is odd (for p=2, s odd implies J odd). If k<=K, both s-2,e-2 are divisible by p^k and hence k<=c_k. Otherwise k>K.

If Lc=0, then gamma=D_v, tau=k, B0*T has positive valuation, z=-k<r=-K, and e_c=k+2D_v>alpha. The target diagonal difference in (4) has valuation k-H_v. Its lower bounds in (3) with (2) exceed this by at least min(2k-2K+H_v,k+D_v-max(D_v,H_v)+H_v)>0. Impossible.

Thus Lc>0, which forces D_v=0, and d0,e0,n are all units. The same normalized CL identity implies c_l>=min(k,Lc), now val(L')=Lc. If k<=Lc we are done. If k>2Lc, then go has valuation -k, the sparse transfer applies since e_c=k-2Lc>alpha (alpha<=0), and (4) gives the diagonal target k-H_v. The bounds (3) exceed it by min(2k-2K+H_v,k-2Lc)>0. Hence k<=2Lc.

It remains to sharpen the case k>max(K,Lc). We have c_l>=Lc. Put t_b=val(b) and f=val(FW). If t_b>=Lc or f>=Lc the bound k<=2Lc already suffices for (1). Otherwise suppose

    k > Lc+max(K,t_b)+f.

Since a=L0/e-u*b/q and u/q is a unit, val(a)=t_b. If K>=Lc-t_b then alpha=-val(d-2)<=t_b-Lc by L0=(e-1)(d-2)+(e-2). Otherwise val(d-2)=K. In that case also val(Gi)=-K: if K=0, s=d modulo p and s-2 is a unit; if K>0, both d-2 and s-2 are congruent to -(e-2)/(e-1) modulo p^(K+1), since Lc,k>K. Thus ds-d-s=(s-1)(d-2)+(s-2) has valuation K (p odd). It follows that val(lambda)=t_b-Lc when alpha>t_b-Lc, because Gi and ci have strictly larger valuations than ac. In every case m<=t_b-Lc<e_c=k-2Lc, so all P_i entries have valuation >=-H_v.

Now val(s-d)>=Lc, and e0*d-d0-e0 has valuation Lc. Multiplying H-e by s-1 gives

    (s-1)(H-e) = s*((X+2)*s-2*(X+1))
                 +(s-1)*X*(d-s)+(s-X-1)*J
                = s*FW_signed/e0 mod p^Lc,

where FW_signed=(X+2)*d0-X*e0. Since f<Lc, val(H-e)=f and val(1-1/s-1/H)=f-H_v. Also val(1-2/s)=K since k>K. The prescribed opposite occupied entry is

    W=(1-2/s)*(1-1/s-1/H)-2*(1-2/s)*T+T^2.

Therefore val(W)=K+f-H_v (the last two terms have strictly larger valuation). The two lower bounds from (3) exceed this value by 2k-2K-f+H_v and 2k-2Lc-K-f, respectively, both positive under the supposition. Contradiction.

Thus k<=min(2Lc,Lc+max(K,t_b)+f). Since k>K implies c_k>=K by the same normalized CK identity, this yields B_p in (1). All cases are exhausted.

## Consequence for computation

This bound uses only three small nonzero integer factors for a fixed (X,b); no resultant of H, W, Gi or ci is needed. It gives an exact all-a finite universe when combined with the prior half-density cutoff and [the complete exact-half exclusion](q1-cone-cycle-half-small-agent27.md). It does not by itself assert that the remaining finite set has been exhausted. The exponent sharpening at unit s is important computationally: unless primes overlap CK, b or FW, the CL exponent is only first power. No unknown inverse entries are factored, and the proof is algebraic, not end-to-end Lean-formalized.
