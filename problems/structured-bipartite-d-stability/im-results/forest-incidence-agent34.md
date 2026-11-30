# Fixed-incidence classification in order four and a forest obstruction

Agent 34, 30 November 2026. Candidate theorem; independent review and external priority pending. The family and positive-stability convention are as in [the problem dossier](../README.md). Absorb gamma into positive row weights w,v and write r=rho, c=1-r, h=1-r^2.

## Theorem 1 (complete order-four classification)

For p=a=2 and binary Y without a zero row or column, P0 plus positive determinant implies D-stability whenever Y is not all ones. Thus for every fixed 0<r<1 the complete 2-by-2 incidence pattern is the only order-four pattern for which strict P is insufficient. The sufficiency is exact, since D-stability always implies P0 and positive determinant.

Up to row/column permutations the two non-complete patterns are a matching and the three-edge path.

**Matching.** For Y=I_2 the nonzero off-diagonal graph is a four-cycle. A diagonal signature change makes every nonzero off-diagonal entry nonpositive (the two within-group edges change sign and the two matching edges retain their negative sign). The resulting Z-matrix with all principal minors nonnegative and full determinant positive is a nonsingular M-matrix, hence D-stable (positive row scaling preserves the nonsingular M-matrix property). One can avoid this characterization as follows. In the symmetric comparator replace each cross pair (w_i,v_i) by its common geometric mean sqrt(w_i v_i). All principal minors of order at most three agree. The full determinant increases by r^2*(w_1 v_2+w_2 v_1-2 sqrt(w_1 v_1 w_2 v_2)) >= 0. The comparator has nonnegative principal minors and positive determinant, so is symmetric positive definite. After any positive row scaling its characteristic coefficients a_1,a_2,a_3 for det(sI+DB) agree with the original's and its a_4 is at least the original's positive a_4. The quartic Hurwitz conditions a_1>0, a_1 a_2-a_3>0, a_3(a_1 a_2-a_3)-a_1^2 a_4>0, a_4>0 transfer immediately.

**Three-edge path.** Order the two groups as indices 0,1 and 2,3 and let Y=[[1,1],[1,0]]. The independent positive cross products are x=w_1 v_1, y=w_1 v_2, z=w_2 v_1; after a signature change and a constant block similarity the matrix is

    B = [[1,r,1,1],[r,1,z/x,0],[x,x,1,r],[y,0,r,1]].

Let m_S be its principal minor on S. The pair minors in order 01,02,03,12,13,23 are h,1-x,1-y,1-z,1,h. The triple minors in order 012,013,023,123 are c(1+r-x-z),h-y,c(1+r-x-y),h-z. Its determinant is

    q=h^2-c^2*x-c*(y+z)+y*z*(1-r^2/x).

P0 requires 0<x<=1, 0<y,z<=min(h,1+r-x), and q>=0. Assume q>0. At least one triple minor is positive: if all four vanish, y=z=h, x=r+r^2 and the displayed determinant is zero (the case r=0 is impossible with x>0).

For any D=diag(d_0,...,d_3)>0 write a_k=sum_{|S|=k} m_S prod_{i in S}d_i, with a_1=sum d_i. We show the third Hurwitz determinant

    H=a_1*a_2*a_3-a_3^2-a_1^2*q*prod_i d_i

has all coefficients nonnegative and at least one positive. Its degree-six monomials have exponent multisets (3,2,1,0), (2,2,2,0), (3,1,1,1), (2,2,1,1). The first type's coefficients are products of a pair and triple minor. The second type's coefficient on indices S is m_S*(sum_{pairs T subset S}m_T-m_S). The second factor equals 2 minus the sum of the two oriented triangle products. It is 2 when one edge is absent; otherwise the sum of triangle products is r(x+y) or r(x+z) <= r(1+r)<2. Therefore these coefficients are nonnegative. Every positive triple contains a same-group pair with positive minor h, yielding a positive coefficient of type (3,2,1,0).

For the remaining types let {i,j,k,l}={0,1,2,3}. The coefficient of d_i^3 d_j d_k d_l is

    A_i=m_ij*m_ikl+m_ik*m_ijl+m_il*m_ijk-q.

The coefficient of d_i^2 d_j^2 d_k d_l is

    C_ij=m_ij*sum_{|S|=3}m_S
         +m_ijk*(m_il+m_jl)+m_ijl*(m_ik+m_jk)
         -2*m_ijk*m_ijl-2*q.

We certify all of these are nonnegative over the larger region 0<=r<=1, 0<x<=1, 0<=y,z<=min(h,1+r-x), without using q>=0. By group interchange symmetry it suffices to check A_0,A_1,C_01,C_02,C_03,C_13, with y,z interchanged as necessary. Multiplying by x>0 makes each a polynomial. Partition the parameter region using alpha=(sqrt(5)-1)/2:

1. 0<=r<=alpha, x=r(1+r)X, y=hY,z=hZ;
2. 0<=r<=alpha, x=r(1+r)+(1-r-r^2)X, y=(1+r-x)Y,z=(1+r-x)Z;
3. alpha<=r<=1, x=X, y=hY,z=hZ,

where X,Y,Z are in [0,1]. These cover the entire region because h<=1+r-x iff x<=r(1+r).

For a polynomial sum_J p_J(r)X^{J_1}Y^{J_2}Z^{J_3} with coordinate degrees n, its tensor-product Bernstein coefficient at I is sum_{J<=I} p_J(r) prod_t binom(I_t,J_t)/binom(n_t,J_t). This follows by expanding the usual identity expressing a monomial of degree j in the degree-n Bernstein basis. Each basis function is nonnegative on [0,1]^3. Expand each resulting univariate polynomial in r in its Bernstein basis over [0,alpha] or [alpha,1]. All resulting coefficients are nonnegative, by the exact arithmetic certificate [forest-bernstein-agent34.py](forest-bernstein-agent34.py). The finite check uses only rational arithmetic and the relation alpha^2=1-alpha; sign(a+b alpha) is decided by comparing -a/b to 0,1 or the zero of the increasing polynomial t^2+t-1. It also checks the A,C formulas against the expanded Hurwitz expression. Counts of tested algebraic Bernstein coefficients are:

| chart | A0 | A1 | C01 | C02 | C03 | C13 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 59 | 56 | 62 | 102 | 103 | 55 |
| 2 | 95 | 57 | 96 | 101 | 157 | 90 |
| 3 | 50 | 48 | 54 | 79 | 88 | 54 |

Total 1406, all nonnegative; no numerical sampling. Thus H>0 for all d_i>0. Since a_3>0, a_4=q prod d_i>0 and H=a_3(a_1 a_2-a_3)-a_1^2 a_4, the second Hurwitz determinant is positive as well. Routh-Hurwitz gives D-stability. This proves the theorem, with the all-ones exception supplied by the [rank-one dichotomy](rank-one-dichotomy-agent34.md).

## Theorem 2 (a five-vertex forest obstruction for every 0<rho<1/2)

For any fixed 0<r<1/2 and gamma>0, the incidence graph can be the five-vertex path

    Y=[[1,1,0],[0,1,1]].

There exist strictly positive weights for which B is a positive-stable P-matrix but not D-stable. In particular K_{2,2}-freeness, chordal-bipartite structure, acyclicity of incidence, and maximum incidence degree two do not suffice. The order five is minimal among forest incidences by Theorem 1 and the singleton theorem.

**Boundary weights.** Initially allow zero weights on animal leaves: v=(0,1,0), w=(r(1+r),c(1+r))=(w_1,w_2). All principal minors are nonnegative, and the full determinant is positive. To see this, subsets not containing the animal center have no feedback and positive determinant. If a plant subset S and the center plus k selected animal leaves are present, let delta_i indicate whether plant i's own adjacent leaf is selected. By a rank-one Schur complement using E_m^{-1}=c^{-1}(I-r J/(c+rm)), the determinant is the product of the two positive within-block determinants times 1-g, where

    g = [sum_{i in S} w_i (c+rk-r delta_i)]/[c(1+rk)(c+r|S|)].

The gains are <=1: for singleton S they are w_i, w_i/(1+r), w_i/h, or w_i/[c(1+2r)], and w_i<=h because r<c. For both plants they are (w_1+w_2)/(1+r)=1, (c w_1+w_2)/(h(1+r))=1, (w_1+c w_2)/(h(1+r))<=1, and 1/[c(1+2r)]<1. The last is strict since c(1+2r)=1+r-2r^2>1. Scaling both plant weights by any k in (0,1) makes every gain strictly less than 1.

The boundary B itself is positive stable. Its characteristic polynomial is (s+c)^2 times

    (s+c)(s+1+r)(s+1+2r)-(1+r)(s+1)
    =s^3+(3+2r)s^2+(2+3r-r^2)s+r-r^2-2r^3.

All cubic coefficients are positive for 0<r<1/2, and the second Hurwitz determinant is 2(2r^2+6r+3)>0.

**Dynamic gain.** For positive diagonal D, set x_j=c/(c+s/d_j). At s=i, these numbers are 1/(1+i t_j) for t_j>0. Write u_1,u_2 for plant x_j and l_1,b,l_3 for the leaf, center, leaf animal x_j. For v=(0,1,0), a Schur complement gives a root at s=i iff the complex scalar

    F = b*[w_1 u_1(c+r l_3)+w_2 u_2(c+r l_1)]
        /[c*(c+r(u_1+u_2))*(c+r(l_1+b+l_3))]

equals 1. This follows by applying the rank-one inverse formula to each E+sD^{-1}; the feedback matrix has rank one because only the animal center has nonzero outgoing cross weight. All denominators are nonzero since the within-block matrices have positive-definite Hermitian part.

Let e>0 be small. Choose u_1=l_1=(1+i e)^(-1), u_2=b=(1+i e^4)^(-1), l_3=(1+i/(L e^3))^(-1), with L in a fixed positive bounded interval. First formally set u_2=b=1 and l_3=0. Substitution of the boundary w gives

    1-F=r^2(1-u_1)(1-l_1)/[(1+r u_1)(1+r l_1)].

Consequently F=1+A e^2-i B e^3+O(e^4), where A=r^2/(1+r)^2>0 and B=2r^2/(1+r)^3>0. At u_1=l_1=u_2=b=1, l_3=0, differentiation of the exact rational expression gives partial F / partial l_3 = -C, with C=r(1-2r)/[c(1+r)]>0. Since l_3=-i L e^3+O(e^6) and u_2,b differ from 1 by O(e^4), the actual finite-scaling expression is

    F=1+A e^2+i(C L-B)e^3+O(e^4),

uniformly over compact L intervals. Take L_- = B/(2C) and L_+ = 2B/C. For sufficiently small fixed e, Re F>1 over the whole interval and Im F changes sign from negative to positive. By continuity there is an L where F is real and greater than 1. Multiplying both plant weights by k=1/F<1 produces an exact imaginary-axis root while preserving strict P. All diagonal entries of D are finite and positive because all t_j>0.

**Remove zero weights.** Replace the leaf weights 0 by delta>0. At s=i the plant feedback matrix (before multiplying its weights by k) is a complex 2-by-2 matrix, continuous in (delta,L), with eigenvalues F(L),0 at delta=0. Since Re F>1 uniformly, its simple eigenvalue near F continues continuously over the compact L interval for sufficiently small delta (equivalently use the quadratic formula with the local branch of the square root). Its real part remains >1 and its imaginary part still changes sign between L_-,L_+. Choose a zero of that imaginary part, and take k equal to the reciprocal of the positive real eigenvalue there. Uniformly k<1 by a definite margin for the fixed e; at delta=0 all the finitely many principal minors are strictly positive uniformly for such k, and continuity preserves this for sufficiently small delta. Thus the perturbed B is strictly P, has strictly positive weights, and DB has eigenvalue -i. It is not D-stable. Also k tends to 1 as e tends to 0, and the unscaled boundary B was strictly positive stable, so choosing e and delta small ensures B itself is positive stable. Restoring gamma just divides the constructed weights by gamma.

## Exact strict-instability witness

For r=5/17, gamma=1, Y as in Theorem 2, w=(19/50,91/100), v=(1/10000,1,1/1000), use D=diag(20,10000,15,10000,1). Direct rational arithmetic gives minimum principal minors by order

    [1,9/100,21/7225,11597517659/4176050000000,
     5665070956337663/70992850000000000].

All unscaled Hurwitz determinants are positive. The fourth Hurwitz determinant after row scaling is

    -2476218349784731566545891706343114610168911498323/29646969124250000000000 < 0.

The [rational checker](forest-witness-agent34.py) reproduces these signs. In contrast with the analytic construction's marginal eigenvalue, this is a strict negative-real-part obstruction.

The range r>=1/2 for the fixed path pattern is not settled here. All claims concern the incidence graph, not the full off-diagonal graph, which contains within-group cliques. No independent review or original-solution count claim is made.
