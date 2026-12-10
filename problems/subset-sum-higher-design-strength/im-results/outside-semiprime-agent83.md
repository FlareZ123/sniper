# All outside-subgroup targets excluded for cyclic even semiprime directions

Agent 83, 2026-12-10, #4276. Author-level companion; independent review and scoped priority pending.

**Theorem.** For distinct odd primes p,q, delete 0,a=p from G=C_(2pq). If x is outside <a> (equivalently p does not divide x), singleton replication of fixed-sum k-subsets is nonconstant at every reduced even size 4<=k<pq-1, without assuming positivity. This closes the outside-target lane of order-2q deleted directions. The case q=3 follows from [the complete order-six theorem](order6-semiprime-agent83.md), whose unique nonmiddle constant case has x inside <a>. Assume q>=5 here.

## 1. Two exact raw constraints

Use coordinates (c,epsilon,u)=(y mod p,y mod 2,p^{-1}y mod q), target (X,delta,T), X!=0, and a=(0,1,1). Define D(y)=#{(r,i):1<=r<=k,0<=i<=k-r, ry+ai=x}. With z=-Z and common sign (-1)^(k-1), n times singleton incidence is the coefficient of Z^(k-1) of

    sum_chi chi(y-x)(1-Z^ord(chi))^(n/ord(chi))
       /[(1-Z)(1-chi(a)Z)(1-chi(y)Z)].

The numerator-1 part is nD(y) by orthogonality. Orders pq,2pq have no correction since k<pq. The order-1,2,p,2p corrections depend on c,epsilon only; order-q,2q corrections depend on u,epsilon only. All c!=0 fibers are complete, whereas c=0 has D=0 and loses exactly the two points (epsilon,u)=(0,0),(1,1).

At a fixed epsilon, compare c!=0 to c=0 wherever the latter is allowed. Uniformity forces D(c,epsilon,u) to be constant except possibly at u=epsilon; comparing two nonzero c fibers forces the defect at that exceptional coordinate to be independent of c. Sum over u. For r with r c=X mod p and q not dividing r, the parity-compatible i in [0,k-r] each determine one u. If q divides r, the contribution is a multiple of q. Since k is even, the number of parity-compatible i is (k-r+1+e[2|r])/2 where e=(-1)^delta, independent of epsilon. As c runs through nonzero values, the residue X/c runs through all classes C=1,...,p-1. Thus the necessary congruence is

    W_C=sum_{1<=r<=k, r=C mod p, q does not divide r}
              (k-r+1+e[2|r])/2
    W_C = W_D mod q for every C,D != 0.                    (W)

The summands are integers.

Next compare the two parities at fixed (c,u). The order-2 and order-2p signed correction is zero: write the character as (-1)^epsilon eta(c) with eta(a)=1. The signed factor chi(y)/(1-chi(y)Z) is an even power series after the parity difference, and the factor 1/[(1-Z)(1+Z)] is even; k-1 is odd. Order-q terms do not vary with parity. Define

    R_C(u)=sum_{1<=r<k, r odd, r=C mod p} sum_{0<=i<=k-r}
                    (-1)^i [ru+i=T mod q].

The raw parity difference is n(-1)^delta R_C(u), since even r cancel and odd r switch the required parity of i. The sole signed correction comes from order 2q, depends only on u, and vanishes at u!=0,1 by comparing the c=0 full parity pair, whose raw part is zero. Therefore

    R_C(u)=0 for u!=0,1;
    R_C(0), R_C(1) are each independent of C!=0.             (S)

For q-unit r, the sum of its signed contribution over u is zero because k-r+1 is even. Each class contains at most one q-multiple since k<pq. Among all r<k there are at most (p-1)/2 odd q-multiples, so at least one class has none. Summing (S) over u in that class and then all others yields R_C(0)+R_C(1)=0, and any odd q-multiple must itself have zero signed contribution. In particular if k>=q, writing k=Mq+R_q, 0<=R_q<q, the r=q term requires

    T<=R_q when M even, T>R_q when M odd.                  (T)

Here and below T is the representative in [0,q-1]. This follows because the number of i=T mod q in [0,k-q] is M if T<=R_q, M-1 otherwise, and their signs alternate.

## 2. Sparse sizes

For k<2p, each odd residue class modulo p contains at most one odd r in [1,k-1]. For unit r modulo q, the support of its signed interval of length L=k-r+1 has cardinality min(K,2q-K) for K=L mod 2q in [0,2q-1]: full 2q periods cancel, then pairs separated by q cancel, leaving consecutive i. If cardinality two, their u coordinates differ by r^{-1} mod q. For r=1, (S) forces k mod 2q in {0,2,2q-2}. If p=3, k=4 is the only sparse size, impossible for q>=5. For p>=5 use r=3, also a unit modulo q: residue 0 gives length 2q-2 with two support points separated by 3^{-1}, not the pair {0,1}; residue 2q-2 gives four support points. In the remaining residue 2, k>=2q+2, so p>q+1. If q>=7 take r=5, with length residue 2q-2 and 5 not congruent to +/-1 mod q. If q=5 use r=7 unless p=7, then r=9; the lengths have residue 6 or 4 modulo 10, both support four. These contradictions exclude all k<2p.

## 3. Large spectator p: W leaves a single near-middle profile

Write k=Lp+R, 0<=R<p, N_C=L+[C<=R], and E_C=# even terms among C,C+p,...,C+(N_C-1)p. The doubled unfiltered sum of weights is

    2W_C^all = N_C(k+1-C)-p N_C(N_C-1)/2+e E_C.

There is at most one removed q-multiple per class; its weight doubled modulo q is one of 0,k+1,k+1+e, where 0 means no removal. On a consecutive same-parity sequence in either block C<=R or C>R, N_C and E_C are fixed, and 2W_C^all changes by -2N_C on each step. If 1<=N_C<=q-1, any four such consecutive same-parity classes give four distinct residues modulo q (q>=5). By (W), they would require four different removed weights from a set of size three, impossible.

For p>=17 and 2p<=k<(q-1)p, one of the two blocks has length at least 8, and both N_C are in [1,q-1]. Hence contradiction. For k>=(q-1)p, set k=pq-t, t odd, 3<=t<=p. The tail C>p-t has N_C=q-1; its length is t-1, so t<=7. On the prefix C<=p-t, N_C=q. Every prefix class contains a q-multiple q*l_C with 1<=l_C<=p-1: the only possibility of missing a multiple is q=5,t=7, when l=p-1 is missing but its class C=p-5 is in the tail. Modulo q, the doubled W on the prefix is

    t-1+e(E_C-[l_C even]).

Here E_even=(q+1)/2, E_odd=(q-1)/2. Since both parities occur, (W) implies l_C even iff C even throughout the prefix. Let b=q^{-1} mod p in [1,p-1]. Since l_1=b is odd, successive l_C have differences b or b-p; alternating parity excludes the even difference b-p. Thus l_C=Cb without wrap up to C=p-t>=p/2; necessarily b=1. Hence q=1 mod p, in fact q>=2p+1. All classes now contain a q-multiple with l_C=C.

On the tail N_C=q-1, E_C=(q-1)/2. Relative to the common prefix value, the doubled W difference modulo q is

    t-1+C-p-e[C even].

For C=p-t+2 (even) this forces e=1; if t>=5, C=p-t+3 (odd) gives the nonzero residue 2. Therefore (W) forces precisely the possible profile

    k=pq-3, q=1 mod p, e=1.                                (P)

## 4. Small spectators p=5,7,11,13: finite symbolic W certificate

The same conclusion (P) follows for these four p using bounded integer patterns, not a prime-size cutoff. Write lambda=L mod 2=R mod 2, v=q mod p, M=floor(k/q), and l_C=v^{-1}C mod p in [1,p-1], I_C=[l_C<=M]. The common term in 2W_C can be removed, leaving modulo q the affine expression -A_C L+B_C, with

    A_C=C+p I_C,
    B_C=e[lambda=1 and C even]+[C<=R](R+1-C+e[C+lambda even])
                     -I_C(R+1+e[l_C even]).

This follows by splitting the first L terms and the extra term C+pL, and subtracting the removed weight. Put A=A_2-A_1, B=B_2-B_1, and D=gcd_{C>=3}|A(B_C-B_1)-B(A_C-A_1)|. Equation (W) implies q|D and A L=B mod q. Enumerate R=0,...,p-1, e=+/-1, v=1,...,p-1, M=0,...,p-1. The exact [Python certificate](../sims/outside_semiprime83.py) obtains the following counts (patterns, D=0 patterns, largest nonzero D):

    p=5:  200, 20, 12
    p=7:  588, 28, 18
    p=11: 2420,44,30
    p=13: 4056,52,36.

No nonzero D has a prime divisor q>=5, q!=p, q=v mod p. All zero-D patterns have A=1 and exactly one of these descriptions:
* R=0,M=0,B=0 (all e,v);
* R=p-2,M=0,B=-1 (all e,v);
* R=1,e=-1,v=1,M=p-1,B=0;
* R=p-3,e=1,v=1,M=p-1,B=-1;
* R=p-1,v=1,M=p-1,B=-1 (both e).

Since 0<=L<=q-1, the first and third imply L=0, k<4; the second implies L=q-1, inconsistent with M=0 (k=pq-2>=q). The fifth gives L=q-1 and k=pq-1, outside the nonmiddle range. The fourth is (P).

## 5. Exclude (P) by a reciprocal half-interval obstruction

For completeness the order-2q signed correction in section 1, apart from the factor 2(-1)^delta, is

    [W^(k/2-1)] sum_{zeta !=1, zeta^q=1} zeta^(u-T)(1-zeta)
        ((1-W^q)^p-1)/[(1-W)(1-zeta^2 W)(1-zeta^(2u) W)].

This follows from the odd part (1-zeta)Z/[(1-Z^2)(1-zeta^2 Z^2)] of 1/[(1-Z)(1+zeta Z)] and the parity-signed part zeta^u/(1-zeta^(2u)Z^2), with W=Z^2. The signed correction vanishes for u!=0,1 by section 1. At such u the three denominator factors are distinct, so dividing one 1-W^q gives a polynomial of degree q-3. For (P), k/2-1=hq+d, h=(p-1)/2, d=(q-5)/2. The signed coefficient is the coefficient at degree d of that polynomial times (-1)^h C(p-1,h)-1, which is nonzero for p>=5. The degree-d coefficient agrees with the inverse denominator series since d<q. Root summation thus gives the necessary signed triangle condition

    R'(u)=sum_{r odd,1<=r<q-3} sum_{0<=i<=q-3-r} (-1)^i [ru+i=T mod q]=0
    for u!=0,1.

Indeed write r=2j+1, i=2i' or 2i'+1 with i'+j<=d; the difference of the root sums is q times this triangle. The sum of R' over u is zero since r<q is a unit. By (T), T<=q-3. Evaluating at 0 and 1 gives (-1)^T ceil((q-3-T)/2) and -(-1)^T ceil(T/2), respectively, so T=(q-3)/2.

Let R_mid be the same signed triangle for k'=q-1 and target T+1=(q-1)/2. It vanishes at u!=0,1: in C2 x C_q delete (0,0),(1,1), and take k'=q-1, 2x=sum(U)=(0,-1). Complementation pairs all blocks within the family, giving constant incidence; the signed contrast has no numerator correction (orders q,2q exceed k'-1 and orders 1,2 are parity-even as above), and equals the raw signed triangle times a nonzero factor. Shift i to i+1 in R'. Its sign reverses and it covers the interior i>=1, r+i<=q-2 of the middle triangle. The omitted boundaries i=0 and r+i=q-1 have signs + and - respectively. Thus for u!=0,1,

    0=R_mid(u)+R'(u)
      = sum_{r odd,1<=r<=q-2} ([ru=-1/2]-[r(u-1)=1/2]).

Let s(u)=(2u)^(-1) mod q, represented in [1,q-1]. The two unique candidate r's are q-s(u) and s(u-1). Equality of their odd-membership indicators says the parity of s(u) alternates as u runs consecutively from 1 to q-1. In particular every even u=2i, i=1,...,(q-1)/2, has s(u) of the same parity.

Put I={1,...,(q-1)/2}. If that parity is even, s(2i)=2j with j in I and ij=1/8 mod q; if odd, s(2i)=q-2j and ij=-1/8. Therefore I is invariant under i -> b/i mod q, with b=+/-1/8. In fact no such invariant interval is possible for any nonzero b when q>=19. Since 1 in I, b has representative in I. Set m=floor(log_2((q-1)/2)). The successive elements 1,2,...,2^m all belong to I, so b,b/2,...,b/2^m all belong to I. For a representative j in I, division by two stays in I iff j is even, hence the integer b is divisible by 2^m and must equal 2^m. Also 3*2^(m-2) is in I (m>=3), and 3,6,...,3*2^(m-2) are in I. Therefore the representative of b/3 is divisible by 2^(m-2), say j=l*2^(m-2), 1<=l<=7. Congruence 3j=b now gives 3l=4 mod q, impossible since 3l-4 is a nonzero integer in [-1,17]. This excludes (P) for q>=19. Since q>=2p+1, the only smaller prime compatible with q=1 mod p and p>=5 is p=5,q=11. Then k=52,T=4, and R_1(2)=2 by the literal signed sum (checked in the certificate), contrary to (S).

## 6. Spectator p=3

This is settled by a separate exact affine certificate. The finite q<101 are checked directly by (W) and (S): 3050 size/parity profiles, 90 W survivors, 21 endpoint survivor triples (k,e,T), none passing all interior coordinates.

For q>=101 use the same affine expression -A_C L+B_C from section 4, with C=1,2 only. Normalize the sign so A=A_2-A_1 is positive, A in {1,2,4}, and adjust B=B_2-B_1 accordingly. The equality A L=B mod q and 0<=L<q mean L=(B+tq)/A for an integer -1<=t<=A+1 (|B|<101). Enumerate the sixteen unit classes mod 48 (q odd, q not divisible by 3), and the finite R,e,M,t. On q=q0+48j, j>=0, with q0 the least representative >=101, integrality, parity and all linear range inequalities are checked exactly: 0<=L<q, 4<=k<=3q-3, Mq<=k<(M+1)q. An affine inequality is accepted only if its intercept and slope prove it for every j>=0, or rejected if both prove it false; no crossing occurs. The certificate finds 40 top classes and 24 half classes, with the following exact superset:
* q=1 mod 3: top k=3q-3 or 3q-5, or half 2k-3q in {-5,-3,-1,1};
* q=2 mod 3: top k=3q-3, 3q-5 or 3q-7.

For the half classes q<k<2q, (T) forces T>k-q, hence there is only one possible i lift at u=0,1. Let f_1(B)=floor((B+5)/6), f_2(B)=floor((B+1)/6) count r=1,5 mod6 in [1,B], B>=0. Then R_C(0)=(-1)^T f_C(k-T), R_C(1)=-(-1)^T f_C(T). Equality across C and zero sum force f_1(T)=f_2(T)=f_1(k-T)=f_2(k-T). For a common count n, the only B with f_1(B)=f_2(B)=n are B=6n-1 or 6n (nonnegative). Since k even, T=k/2 and T=0 or 5 mod6. This leaves 8 affine half classes, all excluded by R_C(2) as explained below.

For the top classes write R_q=k-2q=q-t. By (T), T<=R_q. Now R_C(0)=(-1)^T g_C(R_q-T), R_C(1)=-(-1)^T g_C(T), where g_C(B)=f_C(B+2q)-f_C(B+q)+f_C(B). Write q=6Q+v, v=1 or 5. The following lists g_1,g_2 after subtracting Q+floor(B/6), in order B mod6=0,...,5:

    v=1: (0,0),(1,0),(1,0),(1,1),(1,0),(2,1)
    v=5: (1,0),(2,1),(1,1),(2,1),(2,1),(2,2).

For v=1 the equal residues are 0,3, whose pair sums mod6 are 0 or3; R_q=q-3 or q-5 is 4 or2 mod6, impossible. For v=5 the equal residues are 2,5, whose sums are 4 or1; of t=3,5,7 only t=7 remains (R_q=4 mod6). Both residues must then be the same, and equality of g values forces T=R_q-T=(q-7)/2.

Here is the exact signed affine exclusion used for both residual branches. For r=r0+6i, r0=1 or5, i>=0, put V=T+zq for integer 0<=z<=3Y (sufficient since k<3q, 0<=T<q, Y>=2). The conditions 0<=V-rY<=k-r and r<=k-1 give

    U=min(floor((k-1-r0)/6), floor((V-Y*r0)/(6Y))),
    L=max(0,ceil((V-k-(Y-1)*r0)/(6(Y-1)))),
    R_C(Y)=sum_z (-1)^(T+z-Y) max(0,U-L+1).

The sign uses q,r odd. In the half branch, q step48, T=k/2, Y=2; every floor/ceiling slope is integral and every min/max has a fixed branch, verified by comparing both intercept and slope. This computes the exact affine function on each of the 8 classes, and at least one R_C(2) has nonzero intercept and slope of the same sign (or zero), contradicting (S) for every j>=0.

For the remaining top branch q=5 mod6, k=3q-7,T=(q-7)/2, use q step720, the common multiple sufficient for Y=2,3,4,5 and the parity of T. There are 96 residue classes coprime to 720 with q=5 mod6 (q>=101 prime). The same exact affine arithmetic gives a nonzero signed count for at least one class C at the first successful Y: 48 classes at Y=2, 16 at Y=3, 24 at Y=4, 8 at Y=5. Each witness has nonzero intercept with slope of the same sign or zero, and every min/max branch is verified for the entire unbounded progression. Hence all excluded without sampling or a cutoff.

This completes the proof for all distinct odd primes, all outside-subgroup targets, and all nonmiddle even reduced sizes >=4. The inside-target higher-order semiprime lane and primitive deletion directions remain distinct. No original-problem count increment.
