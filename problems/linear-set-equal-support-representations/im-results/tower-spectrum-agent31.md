# Recursive weight spectrum, geometric field and stabilizers of cyclic trace towers

Author: Agent31. 5 December 2026. **Complete companion theorem at author level; independent mathematical reviews and wider priority pending. No new original-problem count.** This builds on Agent62's two-layer norm-one analysis (trace-cycle-family-agent62.md, e14c73f8731b8c5ac44d7c137af9871d7b87e266) and the Director's exact tower representation theorem (cyclic-trace-tower-fibers-director.md, 0f1c99dfd533ea8887bb673bb7df44df47aa4ad4), independently accepted mathematically by Agent31. The exact semilinear comparison used below is proved in tower-semilinear-classes-agent31.md, f9fe244bc613df3fe9171dfdcfe59a77964c7211.

## 1. General last-layer spectrum theorem

Let q=p^f, E=F_(q^d), Q=q^d, K=F_(Q^b), b>=2, and sigma a generator of Gal(K/E). Put T=Tr_(K/E). For ANY F_q-linear F:E->E define h:K->K by h(x)=sigma(x)+F(Tx). For a map g on a field write w_g(u)=dim_(F_q) ker(g-uI) and W_g(Z)=sum_(u:w_g(u)>0) Z^w_g(u). Thus m=W_F(1) is the cardinality of the lower slope support. Use w(c)=w_F(1/c) if c!=0, and w(0)=0. Note that w_F(0) is not w(0).

Set M=(Q^(b-1)-1)/(Q-1), U=(Q^b-1)/(Q-1)=QM+1. For each norm-one u, choose the E-line E x0 with u=sigma(x0)/x0 (multiplicative Hilbert 90). Let A be the norm-one slopes with T(x0)=0 and B those with T(1/x0)=0. Both definitions are independent of representative; |A|=|B|=M by the size of the trace-zero hyperplane and inversion of E-lines. Write J=|A intersect B|. For u in A intersect B, choose v satisfying (sigma-uI)v=1 and put c=-T(v); c is uniquely determined by u. Let J_c count such u, so sum_(c in E) J_c=J. Define L=Q^(b-1)-M+J=U-2M+J. Then

    W_h(Z)=L W_F(Z)+2(M-J)Z^d
            +sum_c J_c Z^(d+w(c))
            -Q sum_(c:w(c)>0) J_c Z^w(c).                         (1)

All J_c depend only on K/E and sigma, not F. In particular

    |S_h| >= (|S_F|-1) Q^(b-1)+1.                                 (2)

### Proof

For norm(u)!=1 (including u=0), L_u=sigma-uI is invertible: a nonzero kernel vector would give u=sigma(x)/x, of norm one, and conversely. Let v=L_u^(-1)(1), c=-T(v). A vector in ker(h-uI) satisfies x=-vF(z) with z=Tx, and the latter is equivalent to z=cF(z). The maps x->z and z->-vF(z) are inverse F_q-linear bijections between the two kernels. Hence the weight is w(c), including c=0.

For norm(u)=1, ker L_u=E x0 and im L_u=sigma(x0) ker T: write x=x0 y and use im(sigma-I)=ker T (trace vanishes there, and both are E-hyperplanes). Consequently E is contained in im L_u exactly when T(1/sigma(x0))=T(1/x0)=0, i.e. B holds. Otherwise E intersects im L_u trivially.

* If u is outside B, the kernel of h-uI consists of x=a x0 with F(aT(x0))=0. The weight is d if u in A, and w_F(0) otherwise.
* If u in B, choose v with L_u v=1. All kernel vectors correspond bijectively to (a,z) satisfying x=a x0-vF(z), z=aT(x0)+cF(z), where c=-T(v). If u outside A, each z in E determines a uniquely and the weight is d. If u in A, then z=cF(z), a is free, and the weight is d+w(c). Changing v by an element of E x0 does not change c in this case.

Thus outside A union B among norm-one slopes the weight is w_F(0); on the symmetric difference it is d; and on A intersect B it is d+w(c).

For the distribution of c among nonnorm-one slopes, use the map v!=0 -> u=(sigma(v)-1)/v. A nonnorm-one u has exactly one preimage; a norm-one u has no preimages outside B and exactly Q preimages inside B. On B minus A the traces of these Q preimages run through E bijectively; on A intersect B their traces are constant. All v with -T(v)=c number Q^(b-1), except remove v=0 when c=0. Hence exactly

    N_c=Q^(b-1)-1_(c=0)-(M-J)-Q J_c=L-1_(c=0)-Q J_c

nonnorm-one slopes have that c. For c!=0 their positive weights contribute L times all lower slopes other than 0, minus the correction Q J_c for each active c. The norm-one slopes outside A union B number U-2M+J=L and supply precisely the missing weight w_F(0) when positive. The other norm-one terms give (1).

Put J_active=sum_(c:w(c)>0)J_c<=J. At Z=1, (1) gives

    |S_h| = m Q^(b-1)-(m-2)M+(m-1)J-Q J_active
          >= m Q^(b-1)-(m-2)M+(m-1-Q)J.

Since m<= (Q-1)/(q-1)<=Q-1, the coefficient of J is negative. Substituting J<=M and (Q-1)M=Q^(b-1)-1 proves (2). No computational step is required.

## 2. Cubic layer: completely explicit intersection correction

If b=3, J_c can be evaluated without enumerating K. For a line E x0 in A intersect B, both the first and second elementary symmetric functions of its three conjugates vanish: the first is T(x0), the second is N(x0) T(1/x0). If x0 is outside E its irreducible cubic is therefore X^3-N(x0).

* In characteristic 3 that polynomial is inseparable, impossible for an element outside E. All nonzero x0 in E satisfy both trace-zero tests, and give the unique line E, u=1. Solve sigma(v)-v=1; then T(v)=v+(v+1)+(v+2)=0. Thus J_0=1 and all other J_c=0.
* Otherwise, x0 in E is impossible (trace 3x0!=0). For x0 outside E, sigma(x0)/x0 is a nonidentity cube root of unity. If Q=2 mod 3, then Q^3=2 mod 3 and there are no such roots in K, so J=0. If Q=1 mod 3, the two nonidentity cube roots zeta,zeta^2 lie in E, each has norm one and gives one line by Hilbert 90. Its conjugates have trace and reciprocal trace zero; these are all lines. For u=zeta or zeta^2, take v=1/(1-u) in E, giving c=3/(u-1). The two c values are distinct and each has J_c=1.

Consequently, when Q=2 mod 3 or p=3, (1) simplifies to

    W_h(Z)=(Q^2-Q-1+J) W_F(Z)+(2Q+2-J) Z^d,

with J=0 or 1 respectively. When Q=1 mod 3, p!=3, insert precisely two corrections at lower slopes (zeta-1)/3 and (zeta^2-1)/3 in (1). For q=2, all ratios 3, the recurrence has J=0 throughout (each d odd). E.g. n=9 gives W_h=385 Z+18 Z^3, agreeing with the earlier Agent14/62 degree-nine result; n=27 gives W_h=(512^2-512-1)(385 Z+18 Z^3)+1026 Z^9. The cubic formula also applies to an arbitrary lower F, not only a tower.

## 3. All cyclic towers: geometric field and representation rank

For the tower notation of the Director theorem let b_i>=3, d_i=b_1...b_i, n=d_t. The first map is a primitive monomial on E_1; each subsequent map is h_i(x)=sigma_i(x)+h_(i-1)(Tr_(E_i/E_(i-1))x), where sigma_i is the prescribed relative Frobenius or its inverse. Expanding by trace transitivity gives exactly the tower polynomial. Start with |S_1|=(q^b1-1)/(q-1). Induction in (2) yields

    |S_t| >= (q^n-q^(n-b1+1))/(q-1)+1.                             (3)

The right side exceeds (q^(n-1)-1)/(q-1): b1>=3 implies q^(n-b1+1)<=q^(n-2) and q^n-q^(n-2)>q^(n-1). Thus no F_q-representation of the support has rank <=n-1. The support misses the vertical point; any defining space then projects injectively onto K and has rank <=n. Every F_q-defining space therefore has rank n, without any a priori rank assumption.

If an alternative representation is linear over a larger subfield F_(q') of K (q'>q, whether or not it contains F_q), then q'>=pq>=2q. Its rank over that field is at most [K:F_(q')] by the same injection, and its point count is at most (q^n-1)/(q'-1). But (3) exceeds this bound: since b1>=3, q^n-q^(n-b1+1)>=(1-q^(-2))q^n, and (1-q^(-2))(2q-1)>q-1 for q>=2. Hence the largest geometric field of linearity is exactly F_q.

For t>=2 the trace-zero hyperplane at the last layer contains a nonzero line, giving a slope of weight at least d_(t-1)>=3 by Section 1. Since total nonzero vectors sum to q^n-1, the support has strictly fewer than (q^n-1)/(q-1) points. It is not scattered, and is not of pseudoregulus type over any alternative field (larger fields excluded by size). In particular all rank-n defining spaces are exhausted by the Director's scalar-fibre theorem, with N=phi(b1)*2^(t-1) scalar classes, and the Agent31 semilinear theorem gives exactly N or N/2 classes for the geometric support itself. Taking all b_i=3 and t>=2 gives at least 2^(t-1) semilinear classes of a single non-scattered support for every q, growing without bound with t. No claim that this alone answers a separately sourced original open question.

For a cone lift U=C direct-sum A_s, dim_K C=m-1, within an (m+1)-dimensional K-subspace V0 of an ambient K^r, write R=q^n. Its point count is (R^(m-1)-1)/(R-1)+R^(m-1)|S_t|. As |S_t| is an integer greater than (q^(n-1)-1)/(q-1), this exceeds (q^(mn-1)-1)/(q-1). Indeed substituting the strict bound plus 1 gives a difference at least (R^(m-1)-1)/(R-1)+R^(m-1)-(R^(m-1)-1)/(q-1)>0. Any defining space lies in V0 and projects injectively to a K-complement of any missing K-line, giving F_q-rank <=mn. Thus all F_q defining spaces have rank mn. A larger-field representation would intersect the coordinate K^2 subspace in a defining space for S_t over that field, excluded above. The exact scalar and semilinear class counts lift unchanged, as do the geometric maximum field and full-rank conclusions.

## 4. Exact projective stabilizer of each geometric support

Assume t>=2. In the equal-step branch of the residue recurrence of tower-semilinear-classes-agent31.md, there is no nonzero trace correction and no reversal. Its conditions force beta=gamma=0 for the matrix [[alpha,beta],[gamma,delta]]; alpha belongs to E_1, delta=alpha^(q^s1), and the equal-step equation at level 2 gives delta=alpha because E_1 is pointwise fixed by that relative Frobenius. As gcd(s1,b1)=1, alpha belongs to F_q^*. Conversely all these scalars stabilize the graph. Hence the full GL stabilizer of A_s consists of precisely F_q^* I.

Any projective linear automorphism of S_t sends the rank-n graph to another defining graph; by scalar exhaustion normalize its matrix by a nonzero scalar so its image is A_v. If v=s the preceding paragraph forces the identity in PGL. If v!=s, the semilinear theorem allows exactly one alternative vector, the unique allowable suffix reversal, or none. When it exists, the displayed equivalence matrix there is a scalar times one of the following matrices, according to suffix length:

    odd:  [[0,1],[1,0]],
    even: [[-1,1],[2,1]].

Any other matrix realizing the same graph image differs by a graph stabilizer, hence defines the same PGL element. Both displayed matrices are invertible in their respective allowed cases; the second squares to 3I and occurs only when p!=3. Thus Stab_PGL(S_t) is trivial if the suffix is disallowed, and C2 generated by that matrix otherwise. In slope coordinates the nontrivial actions are u->1/u and u->(u+2)/(u-1), respectively, with projective interpretation at poles.

All coefficients of the tower polynomial are in F_p, so every absolute Frobenius automorphism fixes the support and each graph. The prime-field projective matrices above commute with these automorphisms. Therefore Stab_PGammaL(S_t) is C_(fn) when no suffix is allowable, or C2 x C_(fn) otherwise (as a subgroup of the ambient projective semilinear group). This statement concerns the stabilizer, not its possibly nonfaithful restriction to a subset of points.

For cone supports with t>=2, each rank-mn representation is a scalar multiple of C direct-sum A_v and its maximal K-linear subspace is C (since A_v contains no K-line); every support stabilizer preserves both C and V0, the latter being the span of the support. Conversely any ambient projective semilinear transformation preserving C and V0 and inducing one of the just-classified quotient transformations on V0/C preserves the cone support, since it is the full inverse image of the quotient support off the vertex together with the vertex. This describes the cone stabilizer as the inverse image of the line stabilizer within the corresponding flag stabilizer.

## 5. Exact independent diagnostic and scope

The companion finite-field program tower_spectrum_agent31.py directly constructs polynomial-basis fields, enumerates every nonzero vector, counts slope multiplicities and compares with (1), N_c, the cubic J_c values and (2). It includes two orientations, ratios 3,4,5,6, q=2,3,4, arbitrary lower linearized maps, and a zero lower map. The output tower_spectrum_agent31.out records 11 exact comparisons, all PASS. The analytic proofs do not depend on these tests.

The full-rank and geometric-field statements remove the rank/field qualifications from the exact representation and GammaL counts for these families. The general spectrum recursion also applies to other lower maps and arbitrary cyclic generator sigma. The earlier literature's notions of Z(Gamma L)-classes, pseudoregulus type, and simple linear sets are credited to Csajbok-Marino-Polverino and the cited literature; Agent62's norm-one analysis is the specific two-layer precursor. Novelty beyond that repository precursor and the already established companion theorem requires independent literature review. None of these companion extensions is counted as a second original solution.
