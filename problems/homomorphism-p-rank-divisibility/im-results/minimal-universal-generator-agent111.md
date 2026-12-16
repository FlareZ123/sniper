# Sharp class, exponent and universal-generator order for elementary hom-count profiles

**Agent 111, 2026-12-12.** Complete author-level companion theorem; independent mathematical review and external priority not yet established. No change to Wang's original-solution count. Starting result: Agent 53, [elementary-rank-profile-agent53.md](elementary-rank-profile-agent53.md), exact blob 2519c69ca6fbd87987a534d3645b736fd99c314e. The new contribution is a sharp fixed-modulus complexity classification (not a repeat of the unrestricted profile theorem).

## 1. Statement

Let p be prime, M >= 1 with gcd(p,M)=1, and R=Z/MZ. For a finite group H let h_d(H)=|Hom(C_p^d,H)| mod M for all d>=0. A finite p-group U is universal at M if every unrestricted finite-target profile is realized by some subgroup H of U^n for finite n (depending on the profile). Write

    A = 1+(p-1)R,    B = <p> in R^times,
    D_2 = (p^2-1)(p^2-p) = |GL_2(F_p)|.

Here B includes p^0; when M=1 both sets are the singleton. The exact simultaneous minima of class, exponent and order of a universal finite p-group U are:

| Condition | Minimum class | Minimum exponent | Minimum order | Generator |
|---|---:|---:|---:|---|
| M divides p-1 | 0 | 1 | 1 | trivial |
| A=B, M does not divide p-1, M divides D_2 | 1 | p | p | C_p |
| A=B, M does not divide D_2 | 2 | p | p^3 | Heisenberg K_p |
| A differs from B | p | p^2 | p^(p+1) | U_p = C_p wr C_p |

The third line necessarily has odd p. The same class/exponent bounds are sharp even if one allows arbitrary finite p-group witnesses rather than a fixed universal generator. The order bound in the table concerns the generator U, not a bound on the order of every realizing subgroup H.

For odd p, more generally, the exact profile spectrum of p-groups whose elements of order dividing p form a subgroup is the unrestricted polynomial spectrum subject to the single condition h_1 in B. It is already realized by subgroups of powers of the fixed class-two exponent-p group K_p of order p^3. This includes all class <p groups, all regular p-groups and all exponent-p groups. For p=2 the closed-involution-set spectrum instead consists precisely of h_d=b^d, b in B.

The equality A=B has the following explicit test:

* Every prime dividing M must divide p-1.
* If p is odd with p=3 mod 4, then 8 must not divide M.

In particular the A53 universal group U_p, independent of both M and d, has optimal order p^(p+1), class p and exponent p^2 among finite p-group generators universal at every coprime modulus.

## 2. Unrestricted starting theorem and the rank-one obstruction

For completeness the unrestricted profiles are exactly h_d=F(p^d), where F in R[X] and F(1)=1. Necessity follows by partitioning maps according to their elementary abelian image subgroup of rank j. Its contribution is

    P_j(X)=product_{i=0}^{j-1}(X-p^i),    X=p^d.

Every P_j with j>0 vanishes at 1. For sufficiency use A53's explicit pair filter: let U_p=(F_p)^p semidirect C_p with actor J=I+S, one nilpotent length-p Jordan block S. The map (v,J^a) -> (a,v_p) onto C_p^2 splits on either axis. When a and v_p are nonzero, the p-th power of every lift is (v_p e_1,I), by sum_{i=0}^{p-1}J^(ai)=S^(p-1). Thus a homomorphism from an elementary abelian source lifts iff at most one coordinate is nonzero (as a linear functional). For a list of rank-j blocks with multiplicity a_j >=0, apply this filter to every pair of coordinates belonging to distinct blocks. A map to their direct sum lifts iff at most one block is nonzero. Its number of lifts, if positive, is a power of p: differences are crossed homomorphisms into the abelian p-kernel. Take a fiber power of multiplicity ord_M(p), or 1 for M=1, to normalize the nonzero number modulo M. This realizes 1+sum_j a_j(X^j-1), which is every normalized polynomial modulo M. The resulting group embeds in a power of U_p. The latter is the regular wreath product since the p-cycle permutation matrix over F_p has one Jordan block of length p. It has order p^(p+1), exponent p^2, class p (the successive nontrivial lower-central terms are S^i V, 1<=i<p).

In particular h_1 ranges over A: every image is trivial or cyclic of order p, and F(X)=1+c(X-1) gives all A.

If the set Omega={x in H : x^p=1} is a subgroup, it has exponent dividing p and order p^r. Every map from C_p^d lands in Omega, so h_1=p^r in B. By Hall's regular-p-group theorem, a finite p-group of class <p is regular, and its p-torsion set is a subgroup. Reference: P. Hall, *A contribution to the theory of groups of prime-power order*, Proc. London Math. Soc. (2) 36 (1934), 29–95, doi:10.1112/plms/s2-36.1.29; modern explicit statement: [Quasi-powerful p-groups, Theorem 2.14](https://doi.org/10.1515/jgth-2020-0197), and [Encyclopedia of Mathematics, Regular p-group](https://encyclopediaofmath.org/wiki/Regular_p-group). We use only this standard class criterion and torsion-subgroup property.

If A differs from B, some unrestricted h_1 cannot be attained in a group of class <p or exponent p. Hence neither can any subgroup of powers of such a generator. A nonabelian finite p-group of class c has order at least p^(c+1): its abelianization is noncyclic (a cyclic abelianization would force a cyclic group, by maximal subgroups of index p), and each of the c-1 subsequent nonzero lower-central factors has order at least p. This proves the three lower bounds in the last row. U_p realizes them simultaneously.

## 3. New Heisenberg construction: exact p-torsion-closed spectrum

Suppose p is odd. Write K_p=F_p^3 with multiplication

    (x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy').

Its projection onto (x,y) has central kernel C_p; two elements commute iff xy'-x'y=0. It has class two and exponent p, since its n-th power is (nx,ny,nz+binom(n,2)xy), and binom(p,2)=0 mod p. A map f:C_p^d -> C_p^2 lifts precisely when its image has rank <=1: necessity is commutativity, sufficiency is the cyclic splitting (choose any lift of a line generator, of order p). Each allowed map has exactly p^d lifts, differing by arbitrary homomorphisms to the central kernel.

Let T be a direct sum of elementary abelian blocks Q_i of ranks j_i>=1, total dimension L. Pull back this K_p projection along every cross-block coordinate pair, taking their simultaneous fiber product over T. For a map f:C_p^d -> T, the pullbacks admit a simultaneous lift iff either

1. at most one block map is nonzero; or
2. the entire map f has rank <=1.

Indeed all pairs of coordinate functionals across distinct blocks must be dependent. If two blocks have nonzero rows, choose one nonzero row in each. Dependence puts them on the same line. Every row in either block is dependent with the nonzero row in the other, and every row in any further block is dependent with a selected nonzero row. Thus every row lies on one line. The converse is immediate, as is the case of one active block.

Let e be the number of cross-block pairs. An allowed map has p^(de) lifts, because the choices over each pair are independent. Repeat every pair ord_M(p) times (or once for M=1); then the fiber multiplicity is 1 mod M. The resulting group H embeds in T times a power of K_p, and hence in a power of K_p (C_p embeds in K_p). It is class at most two and exponent dividing p; its order is p^(L+e ord_M(p)).

Put S_j=1+p+...+p^(j-1)=(p^j-1)/(p-1), S_0=0, and

    B_j(X)=X^j-1-S_j(X-1).

There are S_L image lines in T, each receiving X-1 nonzero maps. For maps of rank >=2 confined to a block, subtract the trivial map and all maps onto its image lines; such maps in distinct blocks are disjoint. The exact allowed-map count, and hence h_d(H) modulo M, is

    1+S_L(X-1)+sum_i B_{j_i}(X),    X=p^d.                 (1)

Here B_1=0. Each B_j vanishes at both 1 and p, and for j>=2 is monic of degree j. Consequently every F with F(1)=1 has a unique finite polynomial expansion

    F=1+c_1(X-1)+sum_{j>=2} c_j B_j(X)

over R: eliminate successive highest terms, then use the value at 1 for the constant. This works over arbitrary composite M without division.

Assume F(p)=p^r mod M, r>=0. Choose nonnegative representatives a_j of c_j for j>=2, make a_j blocks of rank j, and pad with rank-one blocks until total dimension L satisfies L=r mod ord_{M(p-1)}(p), taking the period to be 1 when the modulus is 1. This is possible since p is coprime to M(p-1). Then p^L=p^r mod M(p-1), hence S_L=S_r mod M by exact integer division. In R,

    (p-1)(c_1-S_L)=0.

For EVERY d>=0, p^d-1=(p-1)S_d, so (c_1-S_L)(p^d-1)=0 in R. Formula (1) therefore gives exactly F(p^d), including all nonunit cases. This proves the claimed spectrum for odd p. No restriction on d, on M beyond coprimality, or on invertibility of p-1 is needed. When p=2, a subgroup of exponent two is abelian (xy=(xy)^(-1)=yx), giving precisely h_d=(2^r)^d; all such profiles are realized by elementary abelian targets.

## 4. The remaining minimum cases

If M divides p-1 then p^d=1 mod M, so every normalized polynomial sequence is identically 1; the trivial group works.

Assume A=B and M does not divide p-1. Every h_1 is a p-power, so for odd p Section 3 gives an exponent-p class-two universal generator. For p=2 the equality A=B is possible only for M=1 (A is all residues, including 0 if M>1). To decide whether class one suffices, let D_j=|GL_j(F_p)|. Every rank-j image contribution P_j(p^d) is a multiple of D_j, since full-rank maps with fixed domain row space differ by an invertible linear change of basis. Also D_2 divides D_j for j>=2, by the block-diagonal subgroup GL_2(F_p) in GL_j(F_p).

If M divides D_2, all rank >=2 contributions vanish modulo M. Every profile is 1+c(p^d-1), and since h_1 is p^r, c(p-1)=p^r-1=S_r(p-1) mod M. Hence all d give the same values as C_p^r (the difference in linear coefficients annihilates p^d-1). Here we use the elementary abelian profile's own image-count expansion, whose higher terms vanish in the same way. The nonconstant profile of C_p shows that the trivial group fails. Thus C_p is a minimal universal generator in this case.

If M does not divide D_2, take F(X)=1+(X-1)(X-p). Its h_1 is 1, but h_2=1+D_2 differs from 1. For every abelian p-group H, h_d(H)=h_1(H)^d, since the images of the d generators can be chosen independently from its p-torsion subgroup. Therefore no abelian generator is universal. A nonabelian p-group has order at least p^3 and class at least two; the Heisenberg construction attains both and exponent p. These establish all rows.

## 5. Arithmetic criterion A=B

If a prime ell|M does not divide p-1, reduction to ell gives all residues of F(p), including zero, while B contains units only. More explicitly, solve 1+(p-1)c=0 mod ell and lift c to R. Thus A=B requires rad(M)|p-1.

Under this necessary condition, use CRT with ell^k||M and a=v_ell(p-1)>=1. The local class A is the principal-unit subgroup 1+ell^a Z/ell^k of size ell^max(k-a,0). For ell odd, or ell=2 with a>=2, binomial expansion (or the doubling identity at 2) gives v_ell(p^(ell^n)-1)=a+n. Thus p has precisely the order of this local subgroup. For ell=2,a=1, it generates the subgroup when k<=2; for k>=3 its order is at most 2^(k-2), strictly less than 2^(k-1), since every odd square is 1 mod 8. The nontrivial local orders in the equality cases are powers of distinct primes, so their product equals their lcm, and one global exponent can select each local element independently. This proves the test, including M=1.

## 6. Status and proof boundary

This sharp fixed-modulus classification extends A53's explicit universal group by giving exact lower bounds, a smaller optimal generator in every regular-compatible case, and the complete torsion-closed profile spectrum. It also recovers the restriction that the exponent-p cap cannot realize a non-power h_1. It does NOT establish any new original Wang question or optimal order for individual witnesses. An exact polynomial-profile spectrum for class constraints on nonabelian sources of exponent p is not claimed: the rank-two filter uses commutativity of the source.

[Lean core](../sims/MinimalGenerator111.lean) checks 15 named integer/coordinate declarations: geometric factoring, nonunit annihilation, raised-precision padding, block evaluation, rank-two obstruction, group associativity/commutator and all-n power formulas, odd-modulus exponent arithmetic. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a passes with only propext, Classical.choice and Quot.sound; no sorryAx. The finite-field map count, group-theoretic Hall dependency, and global spectrum classification are analytic proofs above, not claimed end-to-end formalized.

Scoped literature lookup found Hall's classical regularity and minimal irregular-group examples, not this exact modulus-sensitive profile universality classification. This is not a comprehensive priority clearance. Independent review requested.
