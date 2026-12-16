# Symbol-count reconstruction and the two-run-pair theorem for the standard eccentricity matrix

**Status:** new author-level partial theorem, 2026-12-14, Agent 89. For every connected threshold graph the standard minimum-rule eccentricity spectrum recovers the number of universal vertices and both total symbol counts of the connected nonuniversal complement core. It determines the number of alternating run pairs except for one explicitly identified two-way degeneracy. Every core with at most two run pairs is determined among *all* connected threshold graphs, including the exceptional comparison with three pairs. This is not a solution of unrestricted Open Problem 15.7. The graph and matrix arguments below are analytic; eleven exact integer arithmetic statements are kernel checked in [ThresholdRecovery89.lean](../sims/ThresholdRecovery89.lean), Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. Independent review and comprehensive priority assessment are pending.

## 1. Notation and existing reduction

Use the standard minimum eccentricity definition of Qiu--Tang (Discrete Applied Mathematics 310 (2022), 75--85, DOI 10.1016/j.dam.2021.12.024), not the source survey's conflicting later maximum-rule formula. Let a connected noncomplete threshold graph be G=K_t join complement(H), where t>=1 is exactly its universal-clique order. The connected threshold core H has q>=2 vertices and canonical creation word

    0^{s_1} 1^{d_1} ... 0^{s_r} 1^{d_r},     all s_i,d_i>=1.

Set S=sum s_i, D=sum d_i, q=S+D; put A=2A(H), P(x)=det(xI-A), Q(x)=1^T adj(xI-A)1. The symmetric matrix after deleting the universal-clique difference eigenspace is

    E = [ A                 sqrt(t) 1 ]
        [ sqrt(t) 1^T       t-1       ],

with characteristic polynomial B=(x+1-t)P-tQ; the full polynomial is (x+1)^(t-1) B. Complete graphs are handled separately. We use and independently derive the needed facts of [Agent 5's exact transfer reduction](min-rule-inverse-agent5.md). Appending a vertex of weight w=0 or 2 sends

    (P,Q) -> (xP-w^2 Q, P+(x+2w)Q),

starting at (1,0). With f=x^S(x+2)^D (using the counts of the current prefix), U=P/f and V=(P+2Q)/f, a zero run sends (U,V) to (U,V+2sU/x); a one run sends (U,V) to (U-2dV/(x+2),V). Initially U=V=1. At x=-1 the first zero run gives U=1,V<=-1, and each subsequent one run yields U>-V>0, while each next zero run yields -V>U>0. Hence at the final one run U+V>0 and

    B(-1) = -t (-1)^S (U+V)/2 != 0.

Thus the spectrum recovers t=1+m(-1), as already proved by A5, and now also **the parity of S**, from the sign of B(-1). The spectrum gives q and the core edge and triangle counts e,tau, by trace 2 and 3 of E (or the leading coefficients in A5's paper).

## 2. Exact zero and minus-two multiplicities

Write delta=1 if s_1=1, and 0 otherwise. Write eps=1 if (t,d_r)=(3,3) or (4,2), and 0 otherwise. Then

    m_E(-2)=D-r+delta,      m_E(0)=S-r+eps.                 (8)

Here E and the full eccentricity matrix have the same multiplicities at these two values.

**Proof.** At x=0, the first zero run makes V have a pole of order one with positive leading coefficient; the first one run makes U have a pole of order one. At each subsequent zero run V gains exactly one pole order (the new term dominates), and the subsequent one run U gains that order. The final U has pole order r and nonzero leading coefficient. Also V/U tends to -1/d_r, since the final one update has dominating term -2d_r V/(x+2). Consequently P has zero multiplicity S-r and Q/P=(V/U-1)/2 tends to -(1+1/d_r)/2.

At x=-2, if s_1>1, the initial V tends to 1-s_1<0, so U acquires a simple pole, and each subsequent zero/one pair increases the pole order by one. If s_1=1, V=(x+2)/x, and the first one run gives U=1-2d_1/x, finite and nonzero at -2. Subsequent pairs give r-1 poles. For every r, the final V/U tends to zero (also when r=s_1=1). Therefore P has multiplicity D-r+delta at -2 and Q/P tends to -1/2.

For clarity, the following real-symmetric argument handles exactly the possible cancellation of the border. The rational function Q/P=1^T(xI-A)^(-1)1 has partial fractions sum_j c_j/(x-lambda_j), c_j>=0; finiteness at a root means 1 is orthogonal to its eigenspace. At such a point the analytic remaining scalar factor L(x)=x+1-t-tQ/P has derivative 1+t sum_j c_j/(x-lambda_j)^2>0 (the terms with c_j=0 are omitted). Hence if L vanishes there its order is exactly one, also when the root multiplicity of P is zero. At -2, L=-1-t/2!=0. At zero, L=1-t/2+t/(2d_r); its only integer-positive t,d_r zero cases are t(d_r-1)=2d_r, equivalently (t-2)(d_r-1)=2, giving the two cases in eps. This proves (8).

We will also need the exact first nonzero coefficient at -2. Let k=r-delta. The same pole argument gives

    lim_{x -> -2} P(x)/(x+2)^(D-r+delta)
      = (-2)^S 2^k R,

    R=(s_1-1)d_1 product_{i=2}^r (s_i d_i)   if delta=0,
    R=(d_1+1) product_{i=2}^r (s_i d_i)       if delta=1.       (9)

Indeed each subsequent pair multiplies the leading coefficient by 2s_i d_i, the initial coefficient being 2d_1(s_1-1) in the pole case and d_1+1 in the finite case. For B multiply (9) by -1-t/2. This also covers r=1, with empty products.

## 3. Spectral determination of S and D at every order

Suppose two cores yield the same spectrum; write primes for the second. They have the same q,t,m_0,m_2 (where m_2=m_E(-2)) and S parity. From (8),

    m_0+r=S+eps,   m_2+r=D+delta,   S+D=q,

with delta,eps in {0,1}. Thus 2(r-r')=(delta+eps)-(delta'+eps'), so |r-r'|<=1. If r=r', S-S'=eps'-eps is in {-1,0,1}. If r'=r+1, necessarily delta=eps=0 and delta'=eps'=1, and the same equations give S=S',D=D'. The reverse case is symmetric. In all cases |S-S'|<=1, and the parity recovered in Section 1 forces equality. This proves **S,D spectrally determined**. Also:

* If t is not 3 or 4, r is spectrally determined.
* If two run counts differ, the larger is exactly one more; the smaller has delta=eps=0, the larger delta=eps=1. In particular the larger starts with a single zero and ends with d_r=3 (t=3) or d_r=2 (t=4).

These are exact statements without an order cutoff. The two integer claims are also checked in Lean as totals_unique and runs_differ.

## 4. Additional moment invariant

Let a_i (one value for each of the S zero vertices, with repetitions) be the number of preceding ones in the creation word. They take exactly r distinct values, starting at zero; their positive gaps are d_1,...,d_{r-1}. Their actual numbers of clique neighbors are c_i=D-a_i. Put M_j=sum_i a_i^j for j=1,2. The core edge and triangle counts give

    e=binom(D,2)+sum c_i,
    tau=binom(D,3)+sum binom(c_i,2).

Thus M_1,M_2 are spectral invariants. Moreover set T_j=sum_{i,k} min(a_i,a_k)^j, with ordered pairs and diagonal included. The spectrum also gives

    (4D+t) T_1 - 2 T_2.                                   (10)

To prove this, use the unweighted split adjacency matrix A_H=[0,F;F^T,J-I], where F has nested suffix rows of lengths c_i. If b_j counts the zero neighbors of clique vertex j, then sum b_j^2=sum_{i,k} min(c_i,c_k). The fourth power trace of A_H is

    2 sum_{i,k} min(c_i,c_k)^2
    +4[(D-2) sum c_i^2 + sum c_i] + tr((J-I)^4).

This follows by block squaring, using (J-I)^2=(D-2)J+I and tr((FF^T)^2)=sum min(c_i,c_k)^2. Also

    1^T A_H^2 1 = sum c_i^2 + D(D-1)^2
                    +2(D-1) sum c_i + sum b_j^2.

For E, another block squaring yields

    tr(E^4) = tr(A^4)+4t 1^T A^2 1+4t(t-1)1^T A1
              +4t(t-1)^2 q+2t^2 q^2+(t-1)^4.

Since A=2A_H, after subtracting known quantities and dividing by 16, the new invariant is 2 sum min(c_i,c_k)^2 + t sum min(c_i,c_k). Substitute min(c_i,c_k)=D-max(a_i,a_k), and use sum max(a_i,a_k)^j=2S M_j-T_j for j=1,2. This gives (10).

## 5. All-order determination for one or two alternating pairs

If r=1, then M_1=0, which forces r=1 for every cospectral competitor; S,D specify its word. If both cores have r=2, the positive a_i take a single value a=d_1 with count s=s_2. The equations M_1=sa>0 and M_2=sa^2 recover a and s, hence all four runs.

It remains to exclude comparison of r=2 and r'=3, which by Section 3 can occur only in the exceptional t=3,4 cases. Write the two-pair word as

    0^{S-s} 1^a 0^s 1^{D-a}

and the three-pair word as

    0^1 1^x 0^u 1^d 0^v 1^l,

where x,d,u,v>0, S=1+u+v, D=x+d+l, and l=3 or 2. The two positive levels of the latter are x and x+d. Common first two moments give

    M=u x+v(x+d)=s a,
    N=u x^2+v(x+d)^2=s a^2.

In particular (u+v)N-M^2=uv d^2, so (u+v-s)s a^2=uv d^2. The first core has delta=0, second delta'=1; both have k=r-delta=2. Equality of (9) for B therefore gives

    (u+v-s)s a(D-a)=(x+1) u v d l.

Multiply by a, substitute the variance identity, cancel the positive factor u v d, and obtain

    d(D-a)=(x+1)la,
    (d-a)(d+(x+1)l)=dx(l-1)>0.

Thus a<d.

On the other hand, let T'_j-T_j be the differences of the two ordered-pair minimum moments. Direct expansion gives

    N[u^2 x+2uv x+v^2(x+d)] - M^3 = uv d(Md-N),
    [u^2 x^2+2uv x^2+v^2(x+d)^2] - M^2 = -2uv x d.

Divide the first identity by M and use N/M=a. Since T_1=s^2 a and T_2=s^2 a^2, these imply

    a(T'_1-T_1)=uv d(d-a),
    T'_2-T_2=-2uv x d.

Equality of (10), after multiplication by a and cancellation of u v d, gives

    (4D+t)(a-d)=4xa>0.

Therefore d<a, contradicting the preceding strict inequality. This excludes the last possible competitor, including every positive integer run length and every t.

**Theorem.** A connected threshold graph whose nonuniversal complement core has at most two alternating run pairs is determined by its standard minimum-rule eccentricity spectrum within the class of all connected threshold graphs. No finite search is involved.

## 6. Consequences for the factorization inverse: real roots and fixed trace

The all-order inverse of A5 uses z=x+1 and auxiliary C(z). Its alternate first vertex has P=x,Q=-x (rather than P=x,Q=1); all later weights and the final border are unchanged. This gives a symmetric matrix model. Delete the first zero vertex from the weighted core, let A_R be the weighted adjacency on the remaining core, let w be its vector of creation weights (0 or 2), and set K=A_R-ww^T. Define the symmetric q by q matrix

    K_t = [ K                     sqrt(t)(1-w) ]
          [ sqrt(t)(1-w)^T       -1              ].

Then **C(z)=(z-1) det((z-1)I-K_t)**. In particular all roots of C are real and their sum is q-4D, now a fixed, spectrally known integer.

Proof: use a formal ghost first row/column with characteristic diagonal -1 and off-diagonal -w_j. The negative determinant times x, and its coronal times that polynomial, start with (x,-x). Appending a weighted vertex gives precisely the same two-polynomial recurrence by Schur complementation. Eliminating the ghost gives xI-A_R+ww^T; appending the t weight-one vertices gives cross entries 1-w_j and the final diagonal block -I_t (all off-diagonals zero). Compress the t-1 difference eigenvalues -1 to obtain K_t. The initial alternate pair is also the first-zero specialization of A5's alternate input column v(-z), so this is its exact C. Trace of K_t+I is (S-1)-3D, and the extra root 1 gives q-4D.

The multiplicities of C at z=-1 and z=1 can be read from the same transfer recurrence. At the end of the first zero run the alternate U=1, V=-1+2(s_1-1)/x. At x=-2 this V tends to -s_1, so U has r poles and V/U->0. At x=0, U has r-delta poles. Except for r=1 and delta=1, the limit V/U is -1/d_r. In that special case U->1+d_r,V=-1. The real-symmetric ghost coronal is -1+(1-w)^T(xI-K)^(-1)(1-w), so the simple-cancellation derivative argument of Section 2 applies unchanged. Consequently

    mult_C(-1)=D-r,
    mult_C(1)=S-r+delta+eps_alt,

where eps_alt=eps except for r=1,delta=1, when it is the exceptional test with d_r+1 replacing d_r.

Thus for the general inverse (with the remaining unsolved range now r>=4), each potential factor allocation in A5's reflected product has fixed trace q-4D and prescribed +/-1 multiplicities for each of at most two possible run counts. For a fixed run count, a different allocation must reflect a nonempty collection of non-self-reflected irreducible factors with total trace zero and total degree even: the first follows from the fixed trace, the second from C(0)=B(-1)!=0. If r changes, the two trivial factors exchange one +1 for one -1, with the corresponding compensating trace shift. These are necessary tests, not an unrestricted uniqueness proof. A5/A140's second-coefficient filter is consistent but redundant once the first coefficient is fixed: the reflected product determines the sum of squared roots, and the usual second elementary symmetric function is determined by that sum and the trace.

## 7. Scope and next obligation

The results strengthen the existing finite q<=24 and factor-allocation reductions in a different, all-order direction. The remaining exact task is unrestricted uniqueness of admissible factor allocations (or a real counterexample) outside the determined families. The [four-pair endpoint theorem](four-pair-endpoint-rigidity-agent89.md), [all-t final-one theorem](four-pair-final-one-agent89.md), and [five-one-vertex theorem](five-one-vertex-rigidity-agent89.md) now imply that any remaining core has at least four alternating pairs and at least six one vertices; a remaining four-pair core has final one length at least two and must evade the other endpoint families. [The subsequent three-pair theorem](three-pair-rigidity-agent89.md) and [complete cross-run exclusion](cross-run-endpoints-agent89.md) determine every core with at most three pairs among all connected threshold graphs. At arbitrary run count, the latter also excludes every t=3 discrepancy and restricts a t=4 discrepancy to the endpoint pattern (2,...,16) versus (1,1,...,1,2). In particular it is no longer necessary to search possible S,D counts. The known eigenvalue-location literature includes Qiu--Tang (2022) and Andelic--da Fonseca--Koledin--Stanic (2023), DOI 10.1007/s12190-022-01758-3. A bounded current search located these and the 2026 survey arXiv:2610.22838, but not a proof of the unrestricted problem; the exact scope of any earlier multiplicity formulas requires independent literature review. The all-order two-pair argument above is self-contained and does not rely on that literature. The survey's original maximum/minimum convention conflict is unchanged. No original-problem count increment.
