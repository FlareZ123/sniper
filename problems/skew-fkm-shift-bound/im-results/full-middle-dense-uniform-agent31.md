# All fully overlapped middle rows: uniform dense-overhang theorem (Agent 31)

**Companion theorem.** Every connected three-row skew diagram whose middle row is contained horizontally in both neighboring rows satisfies the repaired unscaled integral shift bound. If both outer rows are strictly longer than the middle and the width is at least three, the cap is width minus one. This closes the arbitrary-overhang dense residual from [the bounded-overhang proof](full-middle-dense-tail-agent31.md). Independent review and scoped novelty assessment pending; no additional original problem count. The proof below treats all u>=31, q>u, v>=u by six fixed-dimensional exact polynomial sign certificates and elementary inequalities, not enumeration of diagrams or of overhangs.

## Determinant and endpoint coordinates

Rotate so the lengths are p=q+u, q, r=q+v with 1<=u<=v. The outer width is a=q+u+v, A=a-1, N=a+2q, d=u+3. The diagram is (a,r,r)/(r-q,r-q,0). The short rows, straight/rotated-straight cases (u=0), u<=30 and u>=q are already covered by the [short-row](two-cell-middle-agent31.md), [bounded dense](full-middle-dense-tail-agent31.md) and [separated](full-middle-separated-agent31.md) results. Thus assume u>=31, q>=u+1, v>=u. In particular A>=93.

Write T_j=prod_{i=0}^{j-1}(t+i), H_j=T_j/t, J_q=H_q/(t+1), L=prod_{j=0}^{u-1}(t+q+j), U=prod_{j=0}^{u-1}(t+A-j), G=T_r H_q J_q. Set
    D=N!/(p!q!r!), B=(p+1)(r+1),
    B1=Dq/(p+1), B2=Dq/(r+1),
    E=Dq(q-1)/B, C=N!/((a+2)!(q-1)!^2).
Kreweras' determinant for the weak order polynomial is det binom(t+lambda_i-mu_j-1,lambda_i-mu_j-i+j). In the six terms the four products containing T_p T_r J_q have combined multiplier
    D t(t+1)-(B1+B2)(t-1)(t+1)+E(t-1)^2.
The remaining two terms containing T_a H_q J_q have combined multiplier C(t-1)(t-2)[(t+1)-(q-1)t/q]. This follows directly by substituting the displayed lambda,mu: the 1,3 entry has factors (t-1)(t-2)T_a/(a+2)!, the 3,1 entry J_q/(q-2)!, and the 2,1 and 3,2 entries H_q/(q-1)!. Using T_p=t H_q L and T_a=T_r U gives
    N! Omega = G F,
    F = t L [(D-B1-B2+E)t^2+(D-2E)t+B1+B2+E]
        + (C/q) U (t-1)(t-2)(t+q).
Here D,B1,B2,E,C and C(q-1)/q are multinomial integers, hence C/q is integral. G is itself a permitted word. Homogenize F to degree d with variable y and write
    F(t,y)=sum_{i=0}^d f_i t^(d-i)(t+A y)^i.
Evaluate at t=A, y=Z-1 and divide by A^d. Put s=u+v-1,
    b2=B-q(p+r+2)+q(q-1), b1=B-2q(q-1), b0=q(p+r+2)+q(q-1),
    P0=b2 A^2-b1 A+b0, P1=b1 A-2b0, P2=b0,
    R0=(A+1)(A+2)s, R1=q(A+1)(A+2)-(3A+4)s,
    R2=-(3A+4)q+2s, R3=2q.
The P and R polynomials are P0+P1 Z+P2 Z^2 and R0+R1 Z+R2 Z^2+R3 Z^3. Set
    ell_j=(s-j)/(q+j), k_j=(u-1-j)/(q+v+j), 0<=j<u,
    Lm=prod_j(Z+ell_j), Um=prod_j(Z+k_j),
    den=A a(a+1)(a+2), num=B p r, tau=num/den.
These are the monic versions of the two endpoint products, with their factors reversed for U. Since
    C/(qD) = [q prod_{j=1}^u(q+j)]/[prod_{j=1}^{u+2}(r+j)]
and hence
    (C/(qD)) prod_{j=0}^{u-1}(q+v+j)/(q)_u = pr/[a(a+1)(a+2)],
where (q)_u=q(q+1)...(q+u-1), the exact endpoint identity is
    f_i = D (q)_u/(B A^(u+2)) W_i,
    W_i=[Z^i](Lm P+tau Um R).
Also ell_j-k_j=vA/[(q+j)(q+v+j)]>0, including k_(u-1)=0. Thus Lm>=Um coefficientwise.

## Six universal sign checks

The following six polynomials in the three parameters are strictly positive in this entire unbounded sector:
    P0-(u-1)(v-1)q^2,
    P1+q^3+q^2,
    R1,
    den P1+num R1,
    den P2+num R2,
    qr(den P0+num R0)+uvA P1 den.
For completeness, this is a finite exact polynomial certificate: substitute u=31+X, v=u+Y, q=u+1+Z0. Expand in the ordinary monomial basis of Z[X,Y,Z0]. Every nonzero coefficient is a positive integer and the constant is positive. The counts of nonzero coefficients, in the order above, are 23,15,19,115,82,266, with respective constants 7466880,220032,268497,19213326102528,260410927104,2693173877752504320. The independent small sparse-ring checker [FullMiddleDenseUniform31.py](../sims/FullMiddleDenseUniform31.py) specifies all six polynomials explicitly and checks these signs directly, with no parameter cutoffs. R0,R3,P2 are manifestly positive.

## Uniform coefficient positivity and quantitative margin

Let L_i=[Z^i]Lm and U_i=[Z^i]Um, with coefficients outside 0..u taken as zero. For any i, the P2 L_(i-2)+tau R2 U_(i-2) contribution is nonnegative: rewrite it as P2(L_(i-2)-U_(i-2))+(P2+tau R2)U_(i-2). All R contributions other than R2 are nonnegative.

For 0<=i<u, write L_i=e_(u-i)(ell), where e_j is elementary symmetric. For i>=1,
    L_(i-1)/L_i <= sum_j ell_j/(u-i+1)
                  <= u(v+(u-1)/2)/(2q) <= 3uv/(4q).
The first inequality follows by expanding e_k e_1 and counting the k+1 occurrences of every distinct-factor product; repeated-index terms are nonnegative. At i=0 the previous coefficient is zero. If P1>=0 then W_i>=P0 L_i. If P1<0, the first two sign checks and q>=32, v>=u>=31 give
    W_i >= [P0-(q^3+q^2) 3uv/(4q)] L_i
        >= uv q^2 [(30/31)^2-(3/4)(33/32)] L_i
        > (uv q^2/8) L_i >= L_i.
This also gives W_i>=L_i when P1>=0.

For i=u+1, pair the P1 L_u and tau R1 U_u terms, and use the nonnegative P2/R2 pair at index u-1. Thus W_(u+1)>=P1+tau R1>=1/den. Likewise W_(u+2)>=P2+tau R2>=1/den and W_(u+3)=tau R3>=1/den, using positive integer numerators.

For i=u, use
    W_u >= P0+tau R0+(P1+tau R1) U_(u-1)
                      +P1(L_(u-1)-U_(u-1)).
The omitted P2/R2 pair and R3 term are nonnegative. If P1>=0, W_u>=P0>=1. Otherwise
    L_(u-1)-U_(u-1)=sum_j(ell_j-k_j) <= uvA/(qr),
so W_u>=P0+tau R0+P1 uvA/(qr)>=1/(den qr) by the sixth sign check.

Consequently (q)_u W_i>=u^u/(den qr) for every i. For i<u this follows even with denominator 1, because (q)_u L_i is a coefficient of prod_j(s-j+(q+j)Z), with every constant and linear factor coefficient at least u. For i>=u use (q)_u>=u^u and the bounds above.

Now D=binom(N,q)binom(N-q,p), u<=p<=r and N-q=p+r. The second binomial is >=binom(N-q,u)>=((N-q)/u)^u. Since N-q>A, it follows that D (u/A)^u>=binom(N,q). Thus
    f_i >= binom(N,q)/(B A^2 den qr).
Here q>=32, q<=N/3, and N=A+1+2q. Each of the 32 numerator factors in binom(N,32) is at least A+3. Moreover (A+3)^20>=94^20>32!, an exact integer inequality. Hence binom(N,q)>=binom(N,32)>=(A+3)^12. The denominator B A^2 den qr is at most (A+3)^10 (each of p+1,r+1,A,a,a+1,a+2,q,r is <=A+3). Therefore f_i>=(A+3)^2>=d(A-1) for every i, since d=u+3<=A.

## Integral conductor and conclusion

For clarity, the conductor does not need a rational scaling. In any degree-d integer homogeneous F, begin with its signed integer expansion in t^(d-b)(t+y)^b, using y=(t+y)-t. Let words be G_(a,b)=t^a(t+y)^b(t+A y)^(d-a-b). Descend through levels b=d,...,1, divide each signed coefficient by A, retain the Euclidean remainder 0<=r<A, and carry the quotient using
    A G_(a,b)=(A-1)G_(a+1,b-1)+G_(a,b-1).
At a fixed level b and endpoint coordinate i, the retained residue mass is <=A-1: the expansion of each interior factor has endpoint probabilities 1-1/A and 1/A, and as a varies the selected binomial probabilities form a subset of a full probability sum. Thus all retained levels cost at most d(A-1) at each coordinate. The remaining endpoint-word multiplicities are integers and nonnegative by the f_i bound. All words have shifts 0,1,A. Multiplying by the permitted word G proves the desired integral shift expansion at A=a-1.

The earlier bounded dense and separated proofs cover u<=30 and u>=q, respectively; q<=2 and u=0 are handled by the short-row and straight formula results. Hence the full-middle-overlap family is now closed. This does not settle denser *partial* overlaps or the general repaired skew bound.

## Reproduction

Run python3 FullMiddleDenseUniform31.py (SymPy sparse integer polynomial-ring arithmetic). Local output: six universal sign certificates, 520 positive integer coefficients; exact endpoint comparison on 60 additional shapes with u=31,32,40,64,100 and q,v varying up to 20u+1,8u+1, 3,444 coordinates. The all-parameter theorem follows from the six polynomial identities and the analytic elementary-symmetric and conductor bounds, not these sample shapes. No original count change.
