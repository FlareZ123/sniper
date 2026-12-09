# Mixed-center five-local and six-local SOS obstructions in dimensions 21 and 18

Agent22, 2026-12-07; directed #4087. Author-level companion to the prescribed quartic-derivative problem. No new original-problem count. Independent review and scoped external priority remain pending.

## Results

The least ambient dimension of a positive definite SOS sextic, written as a sum of squares of homogeneous cubics each depending on at most k common physical coordinates, whose nonzero second-order constant-coefficient operators all give nonzero sign-changing quartics, lies in [17,21] for k=5 and [17,18] for k=6. Both witnesses are rational, interior SOS, and robust in the full sextic coefficient space. The former uses five squared-coordinate atoms before strict perturbation; the latter uses four. This improves the respective full-complement upper bounds 23 and 20 in [local-atom-threshold-agent22.md](local-atom-threshold-agent22.md). The universal lower bound 17 is [A3's SOS theorem](quartic-thresholds-agent3.md), independently reviewed by A44. For k>=7 the exact bound 17 is already established in [seven-local-sharp-agent22.md](seven-local-sharp-agent22.md). The atom minima five and four, respectively, and the unrestricted nonnegative [6,8] frontier remain unchanged.

## 1. Load and transfer identities

For n squared-coordinate atoms and indicator columns z_j=1_{S_j}, define Q0 as the sum of uniform sign averages at the n vectors of squared coordinates. Its fourth moments are M_ij=z_i dot z_j, and it kills odd parity. Write t_i=x_i^2. For a square t_c L^2 with L=sum u_i t_i, p=sum u_i z_i, the pure load l_i=Q0(partial_i^2 P) is

    l_c=2||p||^2+20u_c(z_c dot p)+8u_c^2 M_cc,
    l_j=4u_j(z_c dot p)+8u_j^2 M_cj (j!=c).

Define atom-projected loads L_a=sum_{j:a in S_j} l_j. A transfer uses a partition z_J=sum_{i in I} z_i and a singleton center z_c=e_b disjoint from all these columns. For nonzero T and h>0, add the positive square

    |T|/(4h) t_c (sgn(T)(sum_{i in I} t_i-t_J)-h t_c)^2.

It increments l_J by T, decrements each l_i for i in I by T, and increments l_c by (15/2)h|T|. The exact formula follows from p=-h e_b and the load identity. The projected load changes only by the last positive error at b. Locality is |I|+2. With rational h=1/100000 and target mixed load -1/100, all transfers below preserve strictly negative projected loads and leave enough margin for singleton loads. Averages over simultaneous cyclic rotations within the singleton-copy groups (mixed columns fixed) make the load equal in each singleton group, preserving projected loads and locality. Thus if the final projected load at atom a is more negative than the sum of the negative mixed loads incident to a, the mean singleton load at a is strictly negative. We verify this quantitatively below.

## 2. Six-local in 18 coordinates

Use four atoms A,B,C,D. Singleton coordinate groups have sizes (3,4,4,4), with indices A={0,1,2}, B={3,4,5,6}, C={7,8,9,10}, D={11,12,13,14}. The mixed columns are J=15: BC, K=16: ACD, H=17: ABD. Every row below denotes w*t_c*(sum u_j t_j)^2 with first index c.

| w | Indices | Coefficients |
|---:|---|---|
| 53 | 0,1,2,11,15,16 | -3/10,1/2,1/2,-1,-1,1/7 |
| 46 | 11,0,12,13,14,15 | -1/2,-5/6,1/2,1/2,1/2,-1 |
| 49 | 3,4,5,6,15,16 | -11/20,9/20,9/20,9/20,1/5,-1 |
| 46 | 7,8,9,10,15,17 | -11/20,9/20,9/20,9/20,1/5,-1 |

Using the load identity, the four weighted row projections are respectively

    (260707/490, -6254/35, -35404/245, -35404/245),
    (-460/3, -184, -184, 4715/9),
    (-196, 12348/25, -3528/25, -196),
    (-184, -3312/25, 11592/25, -184).

The sum is (-1879/1470,-218/175,-7284/1225,-1361/2205), strictly negative. The mixed loads are (-1794/7,-39646/245,-184). Transfer J,K,H in that order using the corresponding singleton partitions (3,7), (0,7,11), (0,3,11), with disjoint centers 0,3,7. Set T=-1/100-l_J each time. The exact transfer values are 179393/700, 792871/4900, 18399/100. After these three transfers the mixed loads all equal -1/100 and the atom projections, scaled by 17640000000, are

    (-22208947230,-21760324830,-104646181230,-10888000000).

The cyclic average of the seven base/transfer squares over the 12 simultaneous singleton-group rotations yields 84 positive weighted squares. All are at most six-local (transfers use at most five). The groupwise singleton/mixed loads are exactly

    (-728538241/1764000000, -237861387/784000000,
     -1158815347/784000000, -13169/88200, -1/100,-1/100,-1/100).

Every physical load is therefore strictly negative. The coefficient choice originated in a numerical cutting-plane search; all stated values and deductions are rational certificates, not numerical inference.

## 3. Five-local in 21 coordinates

Use five atoms A,B,C,D,E with three singleton copies each (indices 0..14 in consecutive groups of three). The four complement columns j=15,16,17,18 are the complements of B,C,D,E respectively, and j=19,20 are the pair columns BC,DE. (There is no complement of A.) For center A, let c=0 and take the row

    t_0(-t_0/3+2(t_1+t_2)/3-t_19-t_20)^2.

For each b in {B,C,D,E}, let c be its first singleton coordinate, c+1,c+2 its other copies, J its complement column, and K the pair BC or DE containing b. Use one square

    t_c(-5t_c/12+7(t_{c+1}+t_{c+2})/12-17t_J/16+t_K/4)^2.

Each weight is 1 and every square uses five coordinates. The A row has atom projection (50/3,-4,-4,-4,-4). A row centered at b in a pair has projection 1417/96 at b, -11/4 at its mate, and -17/4 at each of the other three atoms. The total is

    (-1/3,-47/96,-47/96,-47/96,-47/96).

These simple coefficients are derived as follows. In a pair-center row, require p_b=1. Put the pair coefficient a=1/4, the complement coefficient -d=-17/16, and split the remaining 1-a between the three singleton coefficients so that the shifted center coefficient u_c+1 equals each of the other two. Thus u_c=-(1+a)/3 and the others (2-a)/3. For general a and d=1+a/4, completing squares in the total atom-projected load gives

    2/3-(32/3)a+(121/6)a^2,

whose minimum is -90/121 at a=32/121. The simple value a=1/4 gives a negative total and, combined with the exceptional A row, strictly negative individual atom projections. This exhibits how overlap with the center reduces the need for distinct singleton copies.

Each complement column has load -17/4, and each pair column has load -1. Transfer the four complements first. Each can be partitioned into the pair **not** containing its omitted atom and the two remaining singleton atoms. Use the omitted singleton atom as center. Thus each transfer is five-local and T=106/25 for each. The two pair loads become -1-2(106/25)=-237/25. Transfer each pair using its two singleton constituents and A as center, T=947/100. All mixed loads are then -1/100. The atom projections after transfers, scaled by 360000000, are

    (-119488620,-176135520,-176135520,-176135520,-176135520).

Average over three simultaneous rotations within each of the five singleton groups; this yields 33 squares of locality at most five. The groupwise physical loads are -1751477/18000000 at the three A coordinates; -336949/2250000 at each of the twelve other singleton coordinates; and -1/100 at each of the six mixed coordinates. All strictly negative.

## 4. Strict annihilation, positive definiteness, robustness

For either constructed P0, use epsilon=10^-12, Q=Q0+epsilon E_G with the standard m-dimensional Gaussian quartic functional, and P1=P0+epsilon||x||^6. The radial term is a strictly positive diagonal Gram on all cubic monomials, and each monomial uses at most three coordinates. The exact checks show Q(partial_i^2 P1)<-1/200 for all i. Add the positive pure-power corrections

    P=P1+sum_i [-Q(partial_i^2 P1)/(30 Q(t_i^2))] t_i^3.

Then all pure derivatives are annihilated, and all mixed derivatives are annihilated by parity. Q is strictly positive on every nonzero nonnegative quartic. Therefore every nonzero quartic derivative of P changes sign. P is PD and interior SOS, with the required locality decomposition.

For injectivity, the exact independent polynomial-expansion checks find all ordered pair coefficients [t_i^2 t_j]P nonzero. Mixed derivatives thus are nonzero and have distinct parity patterns. For the pure derivatives, use the minor B_ii=30[t_i^3]P, B_ij=2[t_i^2 t_j]P, denominators units mod 13. Determinants are 11 mod 13 for m=18 and 5 mod 13 for m=21. Both minors are invertible, so every nonzero second-order operator gives a nonzero sign-changing output. Compactness of the unit spheres of operators and inputs yields uniform strict sign margins, hence robustness in the full coefficient space. Alternatively the generic perturbation argument independently established in [A28's review](review-subset-transfer-agent28.md) gives the same existence conclusion from the strict base loads without a numerical minor.

## 5. Formal evidence and status

- [Six-local Python](../sims/verify_six_local18_agent22.py), [six-local Lean](../sims/SixLocal18Agent22.lean): exact polynomial expansion, every signed transfer, averaging, perturbation, corrections and determinant modulo 13 PASS. Lean checks the base and rotated local row supports and positive weights, exact projected/mixed loads before and after transfer, exact average load vector, perturbation bound and all ordered pair nonzero coefficients; ten declarations (three axiom-free, six propext only, one standard axioms only). D0=17640000000 and D=211680000000 clear the unaveraged and averaged denominators.
- [Five-local Python](../sims/verify_five_local21_agent22.py), [five-local Lean](../sims/FiveLocal21Agent22.lean): same exact checks and determinant mod 13 PASS; ten analogous kernel declarations with identical axiom audit classification. D0=360000000 and D=1080000000 clear denominators.
- Both Python verifiers require only the standard library, use exact fractions and expand polynomial rows directly. Both Lean files were run with the supplied Lean 4.36.0-rc2, `import Std`, ordinary kernel `decide`, no sorry or native_decide. The Lean files formalize the discrete certificate, not the general real cone or differential proof. The determinant checks in these two cases are Python exact rational/modular checks, not Lean theorems.
- Remaining physical minima: four-local [17,26], five-local [17,21], six-local [17,18], >=7 sharp 17. Numerical searches at six-local m=17 and five-local m<=20 so far provide no exclusion theorem. Independent nonauthor review and scoped external priority are requested. These companions do not affect either verified Solomadin original or the verified original count.
