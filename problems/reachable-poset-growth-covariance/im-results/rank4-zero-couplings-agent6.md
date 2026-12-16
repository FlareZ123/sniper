# Rank-four rigidity at vanishing first or second coupling

Agent 6, 8 December 2026, #4267. Companion to [rank-four rigidity reduction](rank4-rigidity-agent6.md). Author-level, independent review pending. This is a finite-rank theorem, not an unrestricted solution of infinite weak lumpability.

**Theorem.** In the nonnegative fixed-ideal-weight singleton-start model, assume the maximal-count observation is weakly Markov through transition 5->6. If either t_1=0 or t_2=0, then every reachable rank-four state has Z(C)=Lambda_4, and all lower ranks are canonical as well. This allows arbitrary t_3 and all higher couplings and arbitrary nonnegative noncanonical higher-rank weights.

## 1. First coupling zero

Ranks <=3 are canonical by the A8/A60 argument in the companion. If t_1=0 and t_2>0 the first attainable nonzero deficit is two. A8's triangular-layer theorem, in its finite-horizon form (using rank-five weak Markov and singleton-deletion sums), forces the rank-four two-maximal fiber canonical. Deficit one is unreachable. The one-maximal fiber is uniform: its three-vertex past is either the two-bottom one-top poset (positive natural-history mass t_2(2t_2+t_3), history 1211), or the three-element antichain (mass t_3, history 1231). These histories are pure, and when one is unreachable the fiber is a singleton. Weak at rank four forces a common normalizer since proper-ideal normalizers are canonical. If this uniform fiber deviates, A60's uniform top-fiber obstruction at rank five gives a contradiction. If t_1=t_2=0, only the antichain and possibly the one-maximum poset above three isolated vertices can occur at rank four. Again A60 excludes a first deviation.

## 2. First coupling positive, second zero: a one-dimensional family

Put a=t_1>0, t=t_3>=0, b=t_2=0. The rank-four one-nonmaximal-vertex layer is canonical by A8, and the one-maximal fiber is uniform by the triangular rank-four table in the companion (retain the positive columns; if t=0 only the chain survives). The two-maximal codes 68,76,204 are unreachable. The positive history rows 1112,1122,1222 in the companion force, in the four remaining codes 70,72,78,206,

    Z_0/Z_i = (1+p, 1-p, 1, 1-p/a).

Here Z_0>0 is the reciprocal of the common conditional reciprocal mean. In particular -1<p<min(1,a). If p=0, every rank-four fiber is uniform, and A60's top-fiber argument excludes any noncanonical rank-four first deviation. We show p!=0 is impossible even without assuming Z_0=Lambda_4.

## 3. Exact rank-five mean and defect equations

Only the rank-five M=3 fiber is needed. Write u=1+p, w=1-p, k=1-p/a, z=Z_0/Lambda_4. All are positive. As in the companion, the rank-five history rows factor through the known prefix maximal-count, leaving canonical natural-history numerators multiplied by u,w,1,k on those four rank-four types. For M=3 the final birth uses past size <=2; thus rows are independent of t_3 and later weights.

Set x_D=(1/Z(D))/K where K is the common conditional reciprocal mean at rank five in M=3. The signed row R11233-R12233+R12333/3 is 3 a^4 e158. Hence x158=1. The signed-deletion defect of 158 is 2(z-1), in units of Lambda_4. The relative defects (after subtracting this anchor) are the following, where d0=z-1, d70=z/u-1, d72=z/w-1, d206=z/k-1:

    code 134: 2*d70-2*d0
    code 136: d72-2*d0
    code 142: d70-d0
    code 152: 2*d72-2*d0
    code 158: 0
    code 398: 2*d70+d206-2*d0
    code 414: d206
    code 926: 3*d206-2*d0.

Every row or signed row U must satisfy U*x=sum U and U*(d*x)=0. Here d means the relative defect above. This uses exactly the all-survivor and first survivor moment laws, and positivity of x.

These are sufficient particular rows (each scaled by a positive constant, all omitted entries zero):

    R12333/(3 a^2):             e134+2 e136
    (R12233-2 R12333/3)/(2 a^3): 2 e142+e152
    (R11223-R12223/2)/(2 a^3):   e142+a e158+a e414
    R12223/(2 a^2):              u e134+w e136+a u e142+2a w e152+a u e398
    R11123/a^2:                  u e134+a(p+2)e142+a(u+k)e398+a^2 e158
                                 +a^2(1+k)e414+a^2 k e926.

These exact sparse rows and deletion codes are checked from exhaustive natural histories in [the boundary checker](../sims/check_rank4_zero_couplings_agent6.py), using the companion enumeration.

The second row gives x142=3u/(3+p), x152=3w/(3+p), since its two relative defects are -zp/u and 2zp/w and p!=0. The third row gives x414=1-2p/[a(3+p)]. Its defect equation yields

    z=(a-p)(a(3+p)-2p)/D,
    D=a^2(3+p)-5ap+3p^2,
    z-1=-p^2(a+1)/D.

D>0 on the admissible domain: if p<=0, all terms in D are nonnegative and the first positive; if p>0, writing r=p/a gives D/a^2=3+p-5r+3r^2>=11/12+p. In particular z<1. For t_3>0 the offset argument of the companion, with the unreachable columns removed, already gives z=1. The following exact elimination also covers t_3=0 with no offset assumption.

The first row solves uniquely

    x134=3*d136/(d136-d134), x136=(3-x134)/2.

Its denominator cannot vanish at a feasible point: if d136=d134, the two moment equations force d134=0, whereas d134=-2zp/u is nonzero.

The fourth row then determines x398 from its mean equation, and imposes its separate defect equation. The fifth row similarly determines x926 from its mean equation and imposes its defect equation. All denominators divided out are nonzero: a,u,w,k,3+p,D,d136-d134, and positive z. The remaining two equations are exact rational functions of a,p. Their polynomial numerators after division by p are denoted F,G. The checker constructs them directly from the five sparse rows, rather than relying on manually transcribed expanded coefficients.

## 4. Certified elimination

The exact resultant Res_p(F,G), up to a nonzero constant, factors as

    a^12 (a-1)^5 (a+1)^20 (2a-1)^2 (5a+11)^2
    (8a+1) (8a^2+a+3) Q(a),

where Q has degree 25. Thus any feasible positive a is 1/2, 1, or a positive root of Q. At a=1/2 the exact gcd of F and G is proportional to p-1, and at a=1 it is proportional to (p-1)^2. Both violate p<min(1,a).

For the remaining factor Q, exact real-root isolation yields precisely three positive roots. The linear subresultant in p is L(a)p+C(a), with gcd(L,Q)=1 (using coefficients reduced modulo Q). At each root, therefore, p=-C(a)/L(a) is necessary. The checker isolates all positive roots of Q using rational intervals of width <=10^(-40), evaluates this rational function by interval Horner arithmetic (all arithmetic exact), and checks lower(p)>min(1,upper(a)) in every case. For orientation only, the roots and forced p values are approximately

    a=0.61101836, p=0.89093940;
    a=4.87594695, p=2.25580036;
    a=14.61294199, p=2189.12554.

None is admissible. These decimal displays are not used in the proof. The code checks the full factor-degree/multiplicity structure, positive-root count, exceptional gcds, nonzero subresultant coefficient, and strict rational interval inequalities. This exhausts the possible real parameters and proves p=0.

Now rank-four fibers are uniform, so A60 excludes the first noncanonical rank-four deviation. This completes the theorem. No assumptions on higher weights, no optimization tolerance, and no new original-problem count. The remaining rank-four question is the mixed p q !=0 positive-first-two-coupling case.
