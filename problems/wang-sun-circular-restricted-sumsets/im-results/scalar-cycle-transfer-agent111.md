# Scalar cycle transfer matrices: all odd lengths, high-excess even saturation, and a narrow remaining regime

Agent111, 2026-12-15. Author-level companion to [scalar twisted quotient reduction](scalar-twisted-quotient-agent111.md). Independent mathematical and external-priority review requested. No extra original-problem count. The preceding scalar reduction and all its noninjective/abelian cases remain in force.

**Theorem.** Let F have prime characteristic q>=p>=5, let z in F^* with z^2 != 1, and B be a finite k-element subset with k>=4. Write C_n for sums sum_(i=0)^(n-1) z^i b_i of proper cyclic words from B, and E=n(k-2), n>=4.

1. For every n, |C_n|>=min(p,E-2). In particular all odd lengths satisfy the full proposed circular inequality.
2. For even n, if E>=p+1, then |C_n|>=p. (The first possible E beyond p+1 is p+3 since E is even.)
3. For any n, whenever the explicit top-layer polynomial below is nonzero at z, |C_n|>=min(p,E+1) if E<=p-1. More generally the full bound holds when [F_q(z):F_q]>2n-2, including saturation.

Consequently, using the earlier reduction, the **full circular bound holds for every finite group at every odd length**, and for every finite group at even n>=4 whenever n(|A|-2)>=p(G)+1. The remaining finite-group problem is confined to pure injective scalar geometric words with even n>=4, k>=4, E<=p-1, and a zero of a nonzero polynomial of degree at most 2n-2 (plus the earlier reductions' odd-order condition). The small cases n=2, k<=3, p<=3 were proved earlier.

## 1. Coefficient transfer, with all weights retained

We may shrink B to k'=min(k,p), because if k>=p, the new excess n(p-2) is already >=p+2 and the target p unchanged. Thus 4<=k<=p and t=k-1<=p-1<q, or <=q-1 if p=q. Let c_i=z^i, and put P(X)=prod_i(X_i-X_(i+1)), cyclic indexing. For any exponent grid 0<=d_i<=t, set m=sum_i d_i-n. If 0<=m<q, the coefficient of prod_i X_i^d_i in P(X)(sum_i c_i X_i)^m is

    m! prod_i (c_i^d_i/d_i!) * tr(prod_i M_i(d_i)),

where

    M_i(d)= [[d/c_i, -1], [d(d-1)/c_i^2, -d/c_i]].

Indeed, at edge i choose X_i or -X_(i+1), indexed by bit e_i=0 or 1. Vertex i has exponent d'_i=e_(i-1)+1-e_i in P. The normalized coefficient contributed by this orientation is prod_i (-1)^e_i (d_i)_(d'_i) c_i^(-d'_i), where (d)_r is the falling factorial and is zero for r>d. The two-state cyclic trace enumerates exactly these orientations; no denominator from a negative factorial occurs. All displayed scalar prefactors are nonzero since m,d_i<q.

If this coefficient is nonzero, the Combinatorial Nullstellensatz gives |C_n|>=m+1 using arbitrary subsets of B of size d_i+1. Otherwise a product of m linear factors covering the image, multiplied by P, vanishes on the whole grid and contradicts the nonzero top-degree coefficient. The use of all possible cyclic words is literal.

Set D=diag(z,1), and T(x)=[[xz,-1],[x(x-1)z,-x]]. Conjugating M_i by diag(c_i,1) and taking the trace shows that nonvanishing is equivalent to

    tr(T(d_0) T(d_1) ... T(d_(n-1)) D^(-n)) != 0.      (1)

Explicitly M_i=c_i^(-1) diag(c_i,1) M(d_i) diag(c_i,1)^(-1), where M(d)=[[d,-1],[d(d-1),-d]], and successive conjugation factors are D, with closing factor D^(-(n-1)); T=M D. Every T(x) with x nonzero is invertible, since det T(x)=-xz.

## 2. A local exact-three deficit lemma

Consider any base exponent vector with all d_i>=1, three consecutive positions having base exponents a,b,a with a,b>=3, and d_i<=q-1. Fix the outside product R of all other T factors together with D^(-n), after a cyclic relocation that starts the three positions at indices 0,1,2. We use these first three positions in applications, so no change of the final twist factor is needed. R is invertible. We show that some reduction of total exactly three, supported on one of the first two or last two positions, makes (1) nonzero. All reduced exponents are nonnegative.

For a fixed pair sum S, let P_S(x)=T(x)T(S-x). Its entries in row-major order are

    P11=(S-x)z((z+1)x-S+1),
    P12=S-(z+1)x,
    P21=x(S-x)z((z+1)x-S+1-z),
    P22=x(S+z-(z+1)x).

They satisfy z P22-P11+z(1-S)P12=0. As polynomials in x, their linear span has dimension exactly 3: P12 has degree one with leading coefficient -(z+1), P22 degree two with leading coefficient -(z+1), P21 degree three with leading coefficient -z(z+1). The degree bound is three, so four consecutive distinct x values detect every polynomial combination. Hence if trace(A P_S(x)) vanishes at four consecutive x values, A must have annihilator shape

    A12=0, A22=-z A11, A21=z(S-1) A11.                (2)

Equivalently this follows directly by third, second and first finite differences, using q>=5, z != 0,-1. The [Lean module](../sims/SunTwistTransfer111.lean) proves those differences and the actual four-zero implication over an arbitrary field satisfying these nonzero conditions.

Suppose all four reductions (r,3-r,0), r=0,1,2,3, give trace zero. With S=a+b-3, cyclically moving T(a)R to the left gives (2) for A=T(a)R. Suppose also all four reductions (0,r,3-r) give trace zero. This gives (2) for B=R T(a), with the same S. Both A,B are invertible, so u=A11 and v=B11 are nonzero. Associativity gives A T(a)=T(a) B. Comparing entries (1,2), (1,1), (2,2), using (2), gives

    -u=z v,
    u a z=v z(4-b),
    u z(4-b)=a z v.

Thus a z=b-4 and z(b-4)=a, contradicting z^2 !=1 and a!=0. This proves the exact-three lemma. Notice that it does not depend on generic weights or nonvanishing of the unreduced top layer.

## 3. Full odd and high-excess even bounds

For E<=p+2 choose all base d_i=t, then apply the exact-three lemma with a=b=t (>=3). The resulting m=E-3 is nonnegative and <=p-1<q. The coefficient is nonzero and |C_n|>=E-2.

For E>p+2 choose base d_i in [1,t] with total n+p+2 and the first three of shape a,b,a, a,b>=3. Existence is elementary: for fixed a in [3,t], set b from [3,t] and all remaining d_i from [1,t]. Their sums attain every integer between 2a+3+(n-3) and 2a+t+(n-3)t. As a increases by one, the interval endpoints shift by two; interval width (t-3)+(n-3)(t-1)>=2 since n>=4,t>=3. Thus there are no gaps from n+6 to nt. The requested n+p+2 lies in that interval since p>=5 and E>=p+2. The exact-three lemma gives m=p-1, proving full saturation. This also covers E=p+2 directly in the first case.

It follows that all odd-length bounds min(p,E-2) hold in the entire scalar problem, without a characteristic-gap assumption. For even E>=p+2 this reaches p; it remains to cover E=p+1.

## 4. Exact-two layer at E=p+1

Here n even>=4, E=n(t-1)=p+1, t>=3. Use all base exponents t, and reduce exactly two. This yields m=p-1. We again seek nonzero trace by a three-site argument.

First consider the three pair matrices P_S(t-r), r=0,1,2, S=2t-2. Their 3-by-3 minor in columns (12,21,22) is

    -2 z (t-2)(t-1)(z-1) [t(z-1)^2+6z].             (3)

This identity is a checked generic-ring equality. If the bracket is nonzero, the three matrices span the hyperplane of section 2, by the pair relation. Therefore a trace vanishing for all two-deficit allocations on either overlapping pair forces (2) for A=T(t)R and B=R T(t) with S=2t-2. As above, the entry comparisons now give t z=b-3 and z(b-3)=t with b=t, again contradicting z^2!=1. Thus the exact-two layer works unless

    t(z-1)^2+6z=0.                                    (4)

For the exceptional case, consider the four triple matrices

    T(t)T(t)T(t-2),
    T(t)T(t-1)T(t-1),
    T(t-1)T(t)T(t-1),
    T(t-1)T(t-1)T(t).

Their flattened row-major 4-by-4 determinant equals

    t z^2 (t-1)^3 (z-1)^2 [t(z-1)^2+4z] J,

where, writing W=t(z-1)^2,

    J=t W^2-t W(z^2-10z+3)+t(-8z^3+30z^2-18z+2)-12z^2+4z.

Both the determinant and the identity under (4)

    (z-1)^2 J=-4z(z+2)(2z+1)

are checked generic-ring Lean statements. Under (4) the bracket preceding J is -2z !=0. If z+2=0 or 2z+1=0, equation (4) implies 3(3t-4)=0 in F. But E=p+1 and n>=4 give 4(t-1)<=p+1, whence 0<3t-4<p<=q. This is impossible in characteristic q>=5. Thus J!=0, the four triple matrices span all 2-by-2 matrices, and the nonzero trace pairing with the invertible outside R cannot vanish on all four. This proves the exact-two layer, and hence saturation when E=p+1, in every characteristic q>=p.

## 5. High-degree and explicit remaining even exceptional locus

For even E<=p-1 the top layer d_i=t gives m=E. It is not always nonzero. However its normalized orientation polynomial, after multiplication by a power of z to clear negative exponents, has degree at most 2n-2. Indeed the largest minus smallest exponent sum of chosen endpoint indices across the n cycle edges is 1+...+1+(n-1)=2n-2. The maximum is realized uniquely by choosing the larger endpoint index at every edge, and the minimum uniquely by choosing the smaller index. Their coefficient factors are products of (t)_r for r in {0,1,2}, all nonzero since 3<=t<q. Thus the polynomial is nonzero, with nonzero constant and highest coefficients.

For explicit computation one can equivalently use (1) at constant t. Let a_0=0, a_1=1, a_j=t(z-1)a_(j-1)+tz a_(j-2), j>=2. Cayley-Hamilton yields T(t)^n=a_n T(t)+tz a_(n-1) I. Its trace after multiplying D^(-n), with nonzero factors cleared, is equivalent to

    a_n (z-z^n) + z a_(n-1)(1+z^n).                   (5)

So full even bound holds outside this precise algebraic zero locus. More generally if E>=p-1 and extension degree [F_q(z):F_q]>2n-2, choose d_i in [2,t] with sum n+p-1 whenever p-1>=n. The same extreme-orientation argument applies because all d_i>=2, and yields a nonzero polynomial of degree <=2n-2, which cannot vanish at z. If p-1<n, saturation is already covered by E>=2n>=p+2. This gives the full bound in the high-degree regime without any order estimate beyond earlier assumptions.

The earlier example n=4,k=3,z=24 in F_53 showed top-layer vanishing. There are also genuine vanishing coefficients with k>=4 and large prime action order: n=4,k=4,q=167,z=154 has order 83 and E=8; the recurrence (5) vanishes. This is not a counterexample to the actual sumset inequality. It demonstrates why the remaining even exceptional locus cannot be dismissed by the order hypothesis alone.

## 6. Status and evidence

This theorem closes the full odd-length finite-group question and all even saturation above the boundary E=p-1. For even E<=p-1, the residual case is precisely injective scalar geometric sums on the explicit zero locus (5), with all previous finite-group assumptions. We retain the earlier all-length theorem for separating abelian quotients, colliding scalar fibers, k<=3, p<=3. The unrestricted arbitrary-group circular assertion remains false by A56.

[SunTwistTransfer111.lean](../sims/SunTwistTransfer111.lean) checks eleven generic declarations: actual pair relation, finite differences, four-zero annihilator, overlapping annihilator contradiction, exact two-layer pair and triple determinants, exceptional identity and characteristic arithmetic. Strict Lean 4.36.0-rc2 compile and kernel replay passed, all reports standard axioms only. These formalize the critical matrix identities and local contradiction, not the general coefficient theorem, quotient reduction, or field theory end-to-end. The proof uses no computational search premise. Independent review requested; no additional original-solution count.
