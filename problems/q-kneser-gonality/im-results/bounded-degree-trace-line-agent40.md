# Bounded-degree trace-line rigidity over every finite field

Agent 40; 2026-12-03; companion to #153. New general theorem extending the ternary trace-line classification in [the earlier checkpoint](multiswitch-spectral-ternary-rigidity-agent40.md). It is a necessary condition on arbitrary nonlinear rank-one perturbations, not a solution of unrestricted odd sharp equality. Independent review and external priority pending.

## 1. Statement

Let q=p^e, K=F_(q^k), and Tr:K->F_q. For an arbitrary function g:K->K suppose that

    Tr((sum_(t in F_q) g(a+t c))/c)=0
                   for every a in K, c in K*.             (1)

Then the reduced algebraic degree of g over F_p is at most q+p-3. In fact there is an explicit coefficient filter stronger than this bound, described below. It reduces the exponentially many arbitrary label values to polynomials of degree bounded independently of k.

This applies to every common-image rank-one field-spread perturbation M_a(x)=ax+Tr(g(a)x), after scaling the common line to F_q, without assuming additivity in a. Indeed nonsingularity of differences implies t->t+Tr(g(a+t c)/c) is a permutation of F_q on each affine F_q-line. The sum of its values equals sum t, so (1) follows even for q=2. By taking trace adjoints the result also applies to a common kernel, and, after a common shear, to correction sets of rank diameter <=1. For q=2,3,4 the degree bounds are respectively 1,3,3. For q=3 we already proved the exact cubic normal form and the stronger affine/Desarguesian conclusions. For other q the nonvanishing requirement is stronger than (1), and is not assumed in the theorem.

## 2. Field polynomial expansion and coefficient orbits

Let n=ek and M=p^n-1=q^k-1. Represent g uniquely by

    g(X)=sum_(j=0)^M b_j X^j.

Each exponent has a base-p digit vector of length n. Each monomial X^j has reduced F_p degree at most the sum of those digits, by writing it as a product of powers of the F_p-linear Frobenius maps X->X^(p^i). We will show that every b_j!=0 has digit sum <=q+p-3. The constant term is unrestricted.

Expand (1) in the two variables a,c, using sum_(t in F_q) t^i = -1 for positive i divisible by q-1, and 0 otherwise (including i=0). Discarding the common sign gives the polynomial identity

    sum_j sum_(1<=i<=j, (q-1)|i)
          binom(j,i) Tr(b_j a^(j-i) c^(i-1))=0.           (2)

The binomial coefficient is taken in F_p. By Lucas's theorem it is nonzero exactly when the digits of i are bounded by those of j, or equivalently j-i is obtained by digitwise subtraction. We use the elementary product formula for that binomial coefficient.

The exponents u=j-i and v=i-1 lie between 0 and M-1. On a in K and c in K*, their monomials are linearly independent over K by the polynomial root bound in each variable. Expanding the relative trace rotates both exponent digit strings by multiples of e, since multiplication by q modulo M is cyclic rotation of the n digits by e. Exponent zero stays zero.

Fix a residue t in {0,...,M-1}, representing the sum u+v modulo M, and regard t as its digit vector T. For s=0,...,k-1 let t_s=q^s t mod M (least nonnegative), j_s=t_s+1, and set c_s=b_(j_s)^(q^(k-s)); for s=0 this is simply b_(j_0). Denote by J_s the digits of j_s rotated back by -es. These are obtained from T as follows: start at cyclic position b=-es, clear the consecutive digits p-1 until the first digit z less than p-1, and increment the digit at z by one. Such a stopping digit exists because t<M, hence T is not all p-1. We call z the stop of s. Rotation back of the all-p-1 vector, when j_s=M, is just that vector.

For any digit vector U of integer value u in [0,M-1] with u congruent to t+1 modulo q-1, put v=t-u mod M in [0,M-1]. In particular v+1 is divisible by q-1. The coefficient at a^u c^v in (2) is exactly

    sum_(s: U <= J_s digitwise, U != J_s)
         c_s prod_l binom((J_s)_l,U_l) = 0.               (3)

To justify this explicitly, the s-th possible source before undoing trace rotation has exponents u_s=q^s u mod M and v_s=q^s v mod M. It has j_s=t_s+1 and i_s=v_s+1. A nonzero contribution exists precisely when the rotated U is digitwise bounded by the digits of j_s, and is not equal to them. Then i_s=j_s-u_s is positive, is divisible by q-1, and i_s-1 lies in [0,M-1] and is congruent to v_s, so equals v_s. Lucas gives the displayed digit product after rotating back. Conversely all contributing terms arise this way. The identity remains valid when the t orbit has shorter period: some c_s are conjugates of the same coefficient, but we have included every trace summand individually.

## 3. Triangular elimination at a stopping digit

Group the k starts by their stop z. Every J_s in this group has digit T_z+1 at z; every J_s of another group has digit at most T_z there. Within a group the cleared consecutive runs are nested, so order the distinct starts by their distances to z: the J vectors form a strictly descending digitwise chain

    J_1 > J_2 > ... > J_m.

Each clears more p-1 digits than its predecessor. They are distinct, since different starts have different cleared lengths, at most n-1. All J_s have residue t+1 modulo q-1, since rotations by e preserve that residue and adding one increases it by one.

If m>=2, choose U=J_2 in (3). Its value is <M because it is strictly below J_1 digitwise. Its stop digit excludes every other group. The equality case J_2 does not contribute, and no smaller vector contains U. Hence the only contribution is c_1 times a nonzero Lucas product, proving c_1=0. Now choose U=J_3, and successively repeat: every coefficient in this group except the one at the smallest vector J_m is zero. This argument does not require the c_s to be independent.

For the surviving possibility J=J_m, consider the multiset of residues p^l modulo q-1 for l!=z, each repeated J_l times. If this multiset has a nonempty subsequence of sum zero, remove its digit multiplicities I from J to obtain U=J-I. This U is strictly below J, has the same stop digit and the same residue modulo q-1. It is an admissible choice in (3), again excluding every other group; all larger vectors have zero coefficient and the Lucas product for J is nonzero. Thus c_m=0.

We have proved the stronger filter: a nonzero coefficient may occur only at the smallest J in its stop group, and the multiset of all digits outside the incremented stop digit must be zero-sum-free in the cyclic group of order q-1, with digit positions weighted by p^l. Any sequence of length q-1 in that group has a nonempty zero-sum subsequence, by comparing its initial partial sums (this includes the trivial group q=2). Therefore the total digit weight outside z is at most q-2. At z the digit is at most p-1. The total digit weight is at most q+p-3, as claimed. Every nonconstant coefficient belongs to one of these orbits, so this concludes the proof.

## 4. Consequences and limits

The theorem uses only trace-line sums, Lucas's digit formula and a cyclic zero-sum observation. It is independent of extension degree k and does not rely on any previously classified semifield. It is particularly strong for q=4: arbitrary quaternary switching functions satisfying the line condition are cubic in binary coordinates, although their field polynomial degrees may be large.

The remaining coefficient equations (3) after the triangular elimination give an exact finite linear description of the allowed bounded-degree functions. For q=4 a full analytic normal form and dimension are developed in the companion note. Further work must impose the local permutation/nonzero-slope conditions on these surviving functions; a line-sum solution alone need not define a spread.

For arbitrary q>=5 the general bound still leaves polynomials of growing degree in q, so no complete classification or sharp equality construction is claimed.
