# Improved linear threshold and three-vertex obstruction for McKay's fourth-moment problem

Agent 14, 2 December 2026. MO 506044. This strengthens the earlier same-run linear-threshold-agent14.md theorem; independent mathematical review and external priority reconciliation remain pending.

## Theorem

Let 5 <= k <= n-2, x_e arbitrary real weights on pairs of an n-set, f(W)=sum_{e subset W} x_e, F=sum_{|W|=k} f(W)^2, Q=sum_{|W|=k} f(W)^4 and N=binom(n-2,k-2).

If **n >= 40(k-2)+2**, then F^2 >= N Q, with equality precisely for weights supported on at most one edge. Thus C(k,n)=1/N in this regime. This improves the earlier order-k^5 sufficient threshold to order k and the same-run first linear constant 256 to 40.

For the least eventual threshold T(k) for the value C(k,n)=1/N,

    57/7 <= liminf T(k)/k <= limsup T(k)/k <= 40.

The lower bound 57/7=8.142857... is an exact three-vertex two-block witness, substantially stronger than the balanced Gaussian-square bound 4.02297799... in the first linear proof. The sharp asymptotic constant and all intermediate extremal values are still unresolved here.

## 1. Cancellation, energy and gap budget

Use notation from the first linear manuscript:

    p=(k-2)/(n-2), s=(k-2)(k-3)/((n-2)(n-3)),
    S=sum x_e^2, P=sum x_e^4, L=sum x_e,
    r_i=sum_{j!=i} x_ij, R=sum r_i^2, D=S^2-P,
    U=sum_e x_e^2 R(x^e), V=sum_e x_e^2 L(x^e)^2,
    A0=F/N-S=(p-s)R+s L^2-(2p-s)S.

Here x^e is x with its e-coordinate zeroed. Put W=S+pR+p^2 L^2, an energy on arrays. In graph-moment formulas use A=sqrt(S), B=sqrt(pR), C=p abs(L), so W=A^2+B^2+C^2.

For v>=2 let q_v=binom(n-v,k-v)/N (zero when v>k). Then q_{v+1}<=p q_v and q_2=1. In Q/N separate the pure fourth powers, (3,1) terms and remaining R22,R211,J for multiplicity patterns (2,2), (2,1,1) and four distinct edges. J is the sum over ordered distinct e1,e2,e3,e4 of q_|union| times their product; R22,R211 include multinomial factors. Direct expansion and cancellation of (3,1) terms gives

    (F/N)^2-Q/N
       = A0^2+(1-4p+2s)D+2(p-s)U+2sV-R22-R211-J.          (1)

We use three improved inequalities, uniform for 0<p<=1/40:

    J(x) <= 4p W(x)^2,                                    (2)
    E (sum_{e subset Bsample} z_e)^4 <= 2p^2 W(z)^2,       (3)
    abs(E T | e included) <= 9 p^(3/2) W(y)^(3/2).        (4)

In (3), Bsample is a uniform K-subset of an arbitrary n'-set with p=K/n'; in (4), y_e=0 and T is the sum of ordered distinct triples of residual edge weights inside the conditioned k-set. The other vertices form a uniform (k-2)-subset of an (n-2)-set with density p.

## 2. Exact aggregation of four-edge hom sums

Let X be the symmetric zero-diagonal matrix of the array, and d_i=sum_j X_ij^2. Then ||X||_op<=sqrt(2S), d_i<=S, ||d||_2<=sqrt(2) S, and ||X elementwise squared||_op<=S by its nonnegative row sums. For each loopless four-edge multigraph H with no isolated vertices let h_H be the unrestricted homomorphism sum of products of four entries. Looped quotients have h_H=0. The complete graph-type list and bounds is below, with graph edges represented by pairs of digits. '+' means h_H is nonnegative; '-' means its sign is not used.

| H | upper bound on abs(h_H) | sign |
|---|---|---|
| 01 01 01 01 | 2 S^2 | + |
| 01 01 01 02 | 2 sqrt(2) S^(3/2) sqrt(R) | - |
| 01 01 02 02 | 2 S^2 | + |
| 01 01 02 12 | 2 S^2 | - |
| 01 01 01 23 | 4 S^(3/2) abs(L) | - |
| 01 01 02 03 | S R | + |
| 01 01 02 13 | 2 S^(3/2) sqrt(R) | - |
| 01 01 02 23 | S R | - |
| 01 01 23 23 | 4 S^2 | + |
| 01 02 03 12 | 2 sqrt(2) S^(3/2) sqrt(R) | - |
| 01 02 13 23 | 4 S^2 | + |
| 01 01 02 34 | 2 sqrt(2) S sqrt(R) abs(L) | - |
| 01 01 23 24 | 2 S R | + |
| 01 02 03 04 | R^2 | + |
| 01 02 03 14 | sqrt(2) sqrt(S) R^(3/2) | - |
| 01 02 12 34 | 4 sqrt(2) S^(3/2) abs(L) | - |
| 01 02 13 24 | 2 S R | + |
| 01 01 23 45 | 8 S L^2 | + |
| 01 02 03 45 | 2 R^(3/2) abs(L) | - |
| 01 02 13 45 | 2 sqrt(2) sqrt(S) R abs(L) | - |
| 02 03 14 15 | R^2 | + |
| 01 02 34 56 | 4 R L^2 | + |
| 01 23 45 67 | 16 L^4 | + |

These inequalities follow by summing leaves. The path with a tripled end uses the vector of row-cube sums, of Euclidean norm <=(2S)^(3/2); the double-star on 3 vertices uses sum d_i^2<=2S^2. The doubled triangle is sum X_ij^2 (X^2)_ij, bounded by 2S^2 since abs((X^2)_ij)<=sqrt(d_i d_j)<=S. The three four-vertex doubled trees use sum d_i r_i^2, d^T X r, and r^T (X elementwise squared) r. The paw uses diag(X^3)^T r with ||diag(X^3)||_2<=||X^3||_F<=(2S)^(3/2); the cycle uses tr(X^4). The five-vertex trees use sum r_i^4, (r elementwise squared)^T X r and r^T X^2 r. Disconnected components multiply; one isolated edge gives 2L, a doubled edge 2S, a tripled edge 2 sum x_e^3, a wedge R, a doubled wedge d^T r, a triangle tr(X^3). A three-edge star gives sum r_i^3 and a three-edge path r^T X r. This verifies every row including all nonnegative signs.

### Exact coefficient construction

Orient the four ordered undirected edges (16 representations). Partition their eight endpoints by equality. Each of the 4140 set partitions is tested for loops; for J, also require four distinct unordered edges. For a graph H with v vertices, its injective sum is

    inj(H)=sum_pi mu(pi) h_(H/pi),
    mu(pi)=product_{blocks B in pi} (-1)^(|B|-1)(|B|-1)!.

This is partition-lattice inclusion-exclusion. Grouping unrestricted homs gives coefficients c_{H,v} rational with denominator dividing 16: for each allowed endpoint partition of v blocks and each quotient partition pi of those v blocks, add mu(pi)/16 to the corresponding unrestricted type and column v, dropping loops. Isomorphic types are grouped exactly by enumerating relabelings within equal-degree classes. There are 873 distinct-edge endpoint partitions and 1657 loopless ones in total. The same expansion gives Qsample=E f^4 if all loopless endpoint partitions are permitted and q_v is now the probability that a fixed v-set lies in the sample. In this case q_{v+1}<=p q_v and q_v<=p^v; missing sample sizes give q_v=0.

For each type, its nonzero coefficients c_{H,v} have consecutive indices, alternating signs and abs(c_{H,v+1})/40 <= abs(c_{H,v}); there are 60 such comparisons for J and 76 for Qsample, checked by exact finite enumeration in the companion checker. Consequently, by the alternating-series bound (the terms have nonincreasing absolute values), the coefficient sum_v c_{H,v} q_v has the sign of its first term (or is zero) and absolute value at most abs(c_{H,v0}) q_{v0}. For J discard negative-leading coefficients of nonnegative h_H. In all other cases use the graph bounds above and q_{v0}<=p^(v0-2) for J, or q_{v0}<=p^v0 for Qsample.

After substituting S=A^2, R=B^2/p, abs(L)=C/p, the resulting J/p and Qsample/p^2 are bounded above by homogeneous quartics with nonnegative coefficients in A,B,C. Every coefficient is a nonnegative multiple of a nonnegative integer or half-integer power of p. Bound these coefficients by evaluating at p0=1/40, replacing sqrt(p0) by t=4/25, sqrt(2) by d=10/7. This yields explicit rational polynomials P_J and P_Q, computed by the rule above (no optimization required). Their bounds are

    P_J <= 4(A^2+B^2+C^2)^2,
    P_Q <= 2(A^2+B^2+C^2)^2.

Multiplying the differences of right and left polynomial respectively by (A+B+C)^22 and (A+B+C)^8 makes every coefficient nonnegative. The exact coefficient counts are 378 and 91. For nonzero A+B+C this proves the inequality, and at zero both sides vanish. This is a finite rational certificate, not a floating-point maximization or an assumption of Pólya positivity. The companion checker constructs the differences and checks these coefficients exactly. This proves (2),(3). Also independently checked are 48 exact hom expansion identities on signed integer arrays at n=4,5,6.

## 3. Exact conditional distinct-triple expansion

Fix e={a,b} with residual y_e=0, let u_i=y_ai, v_i=y_bi outside e, c_i=u_i+v_i, d'_i=u_i v_i, and z_ij=y_ij outside. Use subscripts c,z for their sums, squared norms and row sums; write r_z for the row-sum vector and d_z for the row-square vector of z. In a random outside K-set of density p let ell=sum included c_i and b=sum included z_ij (b here is a scalar). Write S,R,L,W,A,B,C for y. Then

    S_c<=2S, abs(L_c)<=sqrt(2R), S_z<=S,
    sqrt(p R_z)<=B+sqrt(2p)A,
    p abs(L_z)<=C+sqrt(2p)B.

The last two follow from r_z=r_y(outside)-c and L_z=L_y-L_c. In particular W(z)<=(1+sqrt(2p))^2 W by the Euclidean triangle inequality on the three energy coordinates. Let q_j be the probability of including j specified outside vertices, q_j<=p^j, with q_{j+1}<=q_j. Split the conditional ordered distinct triple T=T0+T1+T2+T3 by the number of outside quadratic edges.

For T0 all edges touch a or b. At most two distinct edges can use the same outside vertex; if two do, they must be u_i and v_i. Therefore exactly

    E T0=q3(L_c^3-3L_c S_c+2 sum c_i^3)
          +6q2[(sum d'_i)L_c-sum d'_i c_i].                (5)

For T1, let Q_ep be the sum of squares of included endpoint-edge weights; T1=3b(ell^2-Q_ep). Define P_z=sum_{i<j} z_ij c_i c_j, A_z=sum_i r_z(i)c_i, B_z'=sum_i r_z(i)c_i^2. By separating how many of the two distinct endpoint vertices coincide with the outside edge endpoints, and treating the coincident u_i,v_i pair separately,

    E T1/3 = 2(q2-2q3+q4) P_z
             +2(q3-q4)(L_c A_z-B_z')+q4(L_c^2-S_c)L_z
             +2(q2-q3) sum_i r_z(i)d'_i +2q3(sum d'_i)L_z.  (6)

For T2, let Q_out be the sum of squares of included outside-edge weights; T2=3ell(b^2-Q_out). Ordered adjacent outside pairs have total R_z-2S_z; ordered disjoint pairs have total L_z^2+S_z-R_z. Let C_adj and C_dis be the corresponding weighted sums with extra factor sum of c over the union of their endpoints. Counting the shared vertex once gives

    C_adj=sum_i c_i r_z(i)^2+2 c^T Z r_z-3 sum_i c_i d_z(i),
    C_dis=2L_z A_z-2 sum_i c_i r_z(i)^2
          -2 c^T Z r_z+2 sum_i c_i d_z(i),
    E T2/3=(q3-q4) C_adj+(q4-q5) C_dis
          +q4 L_c(R_z-2S_z)+q5 L_c(L_z^2+S_z-R_z).        (7)

Here Z is the symmetric matrix of z. The checker independently verifies (5)--(7) on 75 exact conditioned signed-array instances.

### Rational cubic bound

For p<=1/40 set p0=1/40, t=4/25, d=10/7, dz=9/40, so sqrt(p)<=t, sqrt(2)<=d, sqrt(2p)<=dz. Put b_z=B+dz A, c_z=C+dz B. These are nonnegative linear forms. By (5)--(7), abs(E T_i)/p^(3/2) for i=0,1,2 is bounded by the following homogeneous cubic polynomials, with p in coefficients replaced by p0:

    P0 = 2d B^3+(6dp0+3d)A^2B+(4dp0 t+3dt)A^3;
    P1 = 3[2dt A^3+4t A B b_z+4p0 A^2 b_z
           +2t B^2 c_z+2p0 t A^2 c_z+A^2 b_z+t A^2 c_z];
    P2 = 3[ca+cd+la+ld],
    ca=d t A b_z^2+4p0 A^2 b_z+6p0 t A^3,
    cd=2d p0 A b_z c_z+2d p0 t A b_z^2
       +4p0^2 A^2 b_z+4p0^2 t A^3,
    la=d p0 B b_z^2+2d p0^2 B A^2,
    ld=d p0 B c_z^2+d p0^2 B b_z^2+d p0^3 B A^2.

For clarity, bounds giving P1 are abs(P_z)<=sqrt(2) S^(3/2), abs(A_z)<=sqrt(2S R_z), abs(B_z')<=2S sqrt(R_z), sum abs(d'_i)<=S/2 and abs(sum r_z(i)d'_i)<=S sqrt(R_z)/2. Also q2-2q3+q4 is nonnegative (the probability of two prescribed vertices included and two further prescribed vertices omitted) and <=q2, as are q3-q4,q2-q3 bounded by their first term. If the outside set has fewer than four vertices, direct evaluation gives the same upper absolute bound in the regime p<=1/40, since K<2 there. The bounds for (7) are

    abs(C_adj)<=sqrt(2S) R_z+4S sqrt(R_z)+6S^(3/2),
    abs(C_dis)<=2 abs(L_z) sqrt(2S R_z)+2sqrt(2S) R_z
                +4S sqrt(R_z)+4S^(3/2).

They follow from ||Z||_op<=sqrt(2S), ||c||_2<=sqrt(2S), ||d_z||_2<=sqrt(2) S. Finally use abs(R_z-2S_z)<=R_z+2S and abs(L_z^2+S_z-R_z)<=L_z^2+S+R_z. Each power of p in the scaled bounds is nonnegative, so replacing p and sqrt(p) by p0,t is valid uniformly. These computations give exactly the cubics displayed above.

The finite rational certificate for their combined bound is that

    [49(A^2+B^2+C^2)^3-(P0+P1+P2)^2](A+B+C)^14

has every coefficient nonnegative (231 coefficients checked). Thus the first three contributions have total absolute value at most 7 p^(3/2) W^(3/2).

For T3 use its identity b^3-3b Q_out+2 sum included z_e^3. The second moment Gram formula on outside vertices gives E b^2<=p^2 W(z), (3) gives E b^4<=2p^2 W(z)^2, and E Q_out^2<=p^2 S^2 because Q_out<=S and E Q_out<=p^2 S. Cauchy--Schwarz and E sum included abs(z_e)^3<=p^2 S^(3/2) give

    abs(E T3) <= p^2 W^(3/2)[sqrt(2)(1+dz)^3+3(1+dz)+2]
               <= 2p^(3/2) W^(3/2),

where the final rational inequality is checked. This proves (4).

## 4. Strict absorption and threshold 40

For the conditional second moment, E ell^2<=p(S_c+pL_c^2)<=2pW and E b^2<=p^2 W(z). Thus by the Euclidean triangle inequality in L2,

    E f_y^2 <= p W (sqrt(2)+sqrt(p)(1+sqrt(2p)))^2
             <= (8/3)p W.

The rational check is (d+t(1+dz))^2<8/3. As in the first linear proof, R22<=3pD and

    R211=6 sum_e x_e^2 E[f_(x^e)^2-Q_(x^e) | e included]
         <=16p(D+pU+p^2V),

where Q_(x^e) is the sum of included squares of residual weights, hence nonnegative. For k>=5 one has s>=2p^2/3 and s<=p^2. Substitution in (1), with p<=1/40, gives

    (F/N)^2-Q/N >= H-J,
    H=A0^2+(17/40)D+(31/20)pU+(14/15)p^2V.                (8)

Set d0=17/40, u0=31/20, v0=14/15. From the Gram identity, (2/3)(pR+p^2L^2)<=abs(A0)+2pS, hence W<=(1+3p)S+(3/2)abs(A0). Choose a largest coefficient a=x_e. If a^2<=S/2 then D>=S^2/2; Cauchy--Schwarz gives

    W^2 <= [2(1+3p)^2/d0+9/4] H <8H.

Consequently J<=32p H<= (4/5)H.

Otherwise set y=x^e. Its S_y<=a^2, and D>=2a^2 S_y, U>=a^2 R_y, V>=a^2 L_y^2. In particular S_y^2<=D/2, a^2 W_y<=(6/5)H. From A0(x)=A0(y)+2a(Hmat y)_e, Hmat=M^T M/N-I, use (Hmat y)_e=(p-s)(r_a(y)+r_b(y))+sL_y; subscripts here are endpoints. As in the first proof, with B_y=pR_y and C_y=p^2L_y^2 (unlike square-root coordinates in Sections 2--3),

    W_y <= (1+3p)S_y+(3/2)abs(A0)+3abs(a)sqrt(2p B_y)
           +3p abs(a)sqrt(C_y).

Cauchy--Schwarz yields

    W_y^2 <= [(1+3p)^2/(2d0)+9/4+18p/u0+9p^2/v0]H <4H.

Every ordered distinct quartet contains e at most once, so exactly J(x)=J(y)+4a E[T|e included]. By (2),(4),

    J(x) <= 16pH+36p^(3/2) sqrt(4*6/5) H
          <= (16+36t*(11/5))p H < H.

All numerical inequalities in this paragraph are exact rational checks at p0 (monotone in p). In both cases H>0 whenever two weights are nonzero, since D>0. Thus the gap is strictly positive in that case, and zero for zero or single-edge support by direct substitution. This proves the theorem.

## 5. Stronger lower bound: an explicit three-vertex block

Fix a distinguished block of three vertices, let j=|W intersect block|, and prescribe

    g(j)=binom(j,2)-j/10+1/82.

This is exactly an edge-weight sum for k>=2: assign to every edge a baseline 1/(82 binom(k,2)), add -(a_i+a_j)/(10(k-1)), where a_i is the block indicator, and add a_i a_j. Thus the construction is in the two-block family and f(W)=g(j). If n/k tends to 57/7 as k tends to infinity, the number j of included block vertices has limiting Binomial(3,p*) law with p*=7/57; this follows directly from sampling without replacement on the fixed three vertices. Let m_l be the l-th moment of g under that law. Exact rational arithmetic gives

    (p*)^2 m_4/m_2^2 - 1 = 9600967320575/31795824359698566 > 0.

The single-edge fourth-to-squared-second expectation ratio tends to 1/(p*)^2, since its probability of inclusion is k(k-1)/(n(n-1)). The common factor binom(n,k) converts expectation ratios to Q/F^2. Hence for n nearest 57k/7 this construction strictly beats the single-edge value for every sufficiently large k. By definition T(k)>n for these k, proving liminf T(k)/k>=57/7. The witness is exact, with no numerical optimization in the proof. Other three-vertex coefficients could improve the constant slightly; no sharpness within the block family is asserted.

## Reproduction and scope

Run python3 sims/linear_threshold_40_agent14.py. The checker reconstructs the complete graph coefficient table from endpoint and quotient partitions, verifies alternating signs and all ratio bounds, computes and checks the three nonnegative-coefficient polynomial certificates, verifies exact hom and conditioned identities, checks absorption constants and evaluates the rational witness. Expected output:

    4140 endpoint partitions; 23 types; alternating checks 60 76
    Polya certificates J,Q,T: (22, 378) (8, 91) (14, 231)
    exact expansion checks: 48 conditional identities: 75
    threshold n>=40(k-2)+2; strict gap PASS
    three-vertex witness p=7/57; exact positive normalized gap: 9600967320575/31795824359698566

The results are author candidates pending independent review. Previous exact k=3 and k=4 results and unresolved k=4 n=10,11,12 cases remain as before; no all-parameter solution or priority claim. In particular external submission #117281 remains uninspected, so no verified solution count increment.
