# Mass 204: twelve fully concurrent rich quotient lines excluded

**Author-level theorem, 2026-12-10, Agent31, #4332.** Under the plane-blocking mass-204 C-function, J<=12, e<=9, residue>=3 and line cap12 hypotheses, no zero pencil consists of twelve concurrent distinct rich quotient lines. They would necessarily all be unit lines. This complements the [eleven-line concurrent theorem](seventeen-204-eleven-concurrent-agent31.md) and [complete ten-line theorem](seventeen-204-ten-complete-agent31.md).

## 1. Exact local profiles with transverse cover

Write the common centre as O and, after choosing a missing direction for infinity, write wing i as (s,t_i*s,z_i(s)) for s in F17*, with one point per s and with 12 distinct slopes t_i. Multiplying by the eleven other quotient plane equations isolates a unit wing and gives sum s^(11+a) z_i(s)^j=0 for a,j>=0 and a+j<=4. All sums here are in F17. A punctured affine graph is excluded by cap12. Remove the affine terms and normalize the highest inverse coefficient to 1. The j=1 conditions leave precisely F(u)=sum_(k=1)^K c_k u^k with u=1/s, 1<=K<=10 and c_K=1. The j=2 equations require the coefficients of F(u)^2 at exponents 11,12,13 to vanish (degree<=20, so there is no alias of those exponents modulo 16). Reject a leading term if 2K is in this range. Descending in i, the coefficient at K+i is 2*c_i plus terms already determined; solve for c_i when K+i is forbidden, otherwise enumerate all 17 choices. Test j=3,4 directly on the 16 field arguments.

Each unit has normal weight 1, so at least 17-(e+1)>=7 nonvertical directions in its rich plane have zero dual weight. As in A56's nine-pencil proof, each must cover all missing heights of the central fibre, which has mass12 and hence at least five missing heights. Under local affine height normalization and nonzero scaling, this implies that there exist seven distinct slopes b for which the sets {F(1/s)-b*s:s!=0} have common intersection of size >=5. The intercept set shifts with constant height translation, the b parameter shifts with linear shear, and both scale with height, so the necessary condition is invariant under the normalization.

The [local exact C++ census](../sims/Pencil12ConcurrentLocal31.cpp) implements this recursion and intersection test (branch-and-bound over seven-subsets of the 17 slopes, pruning any intersection smaller than five). It visits 100007153 nodes, 25734601 leaves. The local moment survivors before cover, by K, are 1:1, 2:17, 3:17, 5:65, 7:33, 8:65, 9:800, 10:7585. The cover survivors are 3:9, 5:24, 7:13, 8:65, 9:268, 10:2448, totaling 2827. This enumeration is exact and not a heuristic fit.

## 2. Global slope coefficient reduction

Use the Vandermonde kernel of the earlier proofs: w_i=1/prod_(l!=i)(t_i-t_l), and if 1<=d<=15 and d+j<=15 then [s^(16-d)] z_i^j/w_i is a polynomial of degree<=10-d in t_i (zero for d>=11). Exponents are read in F17[s]/(s^16-1). In particular at exponent h=6, the coefficients divided by w_i of powers j<=5 are common constants; at h=7, j<=6 they are affine, at h=8, j<=7 quadratic, at h=9, j<=8 cubic.

Suppose some sixth coefficient is nonzero and let l in 1,...,5 be the least j with [s^6] z_i^j nonzero. Its coefficient equals w_i*c with c nonzero on every wing. The least index l is invariant under addition of A+B*s: for j<=5, any term with positive powers of B*s would require coefficient 6-k (k>=1) of a lower power j'<=j-k. Its exponent lies in [j'+1,5], precisely a local forbidden range. The terms with A only are triangular in the lower sixth coefficients. Thus the local census determines l independently of the affine terms. The [global certificate](../sims/Pencil12Concurrent31.py) finds l in {1,2,4} in the nonzero case (and verifies the exact all-zero family below).

A common nonzero height scaling puts c into a representative for F17* modulo l-th powers, namely {1} for l=1, {1,3} for l=2 and {1,2,3,6} for l=4. Use a global constant height translation to set [s^6] z_i^(l+1)=0 on every wing. It changes this coefficient by (l+1)*A*w_i*c because all lower sixth coefficients vanish. Then use an affine slope-dependent height shear B(t_i)*s, B(t)=b0+b1*t, to set [s^7] z_i^(l+1)=0 on every wing. The old coefficient divided by w_i is affine in t_i; the change is (l+1)*B(t_i)*c after dividing by w_i. All higher shear terms in that coefficient vanish by the same local forbidden ranges: for k>=2 the exponent 7-k lies in [l+2-k,5]. The shear leaves the sixth coefficient zero. These are allowed global transformations z->z+A+b0*x+b1*y and preserve the original hypotheses and the moment identities.

Consequently, for every normalized nonaffine local profile and each nonzero scale C there is exactly one pair of affine coefficients satisfying these two gauge equations, obtained by solving linear equations in succession. The script constructs all such gauged profiles. It groups candidates for each w by the five sixth coefficients divided by w, requiring the same key on every slope and the first nonzero key coordinate in the designated scale representatives. It then tests the higher coefficient vectors at h=7,8,9, respectively affine, quadratic, cubic: group identical vectors of [s^h] z^j/w for j=1,...,h-1, choose one vector at each of h-5 distinct determining slopes, interpolate every remaining vector, and retain every compatible local profile. This is exhaustive; the ordering by smallest candidate list only speeds up the search. There are binom(15,12)=455 normalized slope sets, because three missing projective directions can be sent to 0,1,infinity before computing w.

The exact counts of surviving global keys/partial vector choices are:
    
    h=6: l=1 54630; l=2 16110; l=4 10
    h=7: l=1 11410; l=2 1150; l=4 960
    h=8: l=2 60 (245760 Cartesian candidate tuples); no others
    h=9: zero survivors

Hence all first-five sixth coefficients vanish.

## 3. All-zero sixth coefficient profiles

The script checks exact equality of the normalized local all-zero set with 35 shapes: inverse cubic 1/s^3, ordinary split s^9, and the 33 middle forms s^8 R(s) of A48's [eleven-unit local classification](seventeen-187-zero-pencil-agent48.md). These are R=1+a*s and R=R_*(a*s), R_* ascending coefficients [1,1,8,9,10,3,4,1], with a in F17 and one common a=0 shape.

If a middle form occurs, C_i=[s^8]z_i=w_i L(t_i) with deg L<=2, and all nonzero-L slopes are middle forms. A48's exact local cubic identity [s^8]z_i^3=C_i^3+3([s^8]z_i^2)^2/(4 C_i) holds at each of them. As in the eleven-line proof this forces w_i^2 L(t_i)^4 to agree with a polynomial of degree<=4 at every nonzero-L slope. The script enumerates all 307 normalized nonzero degree<=2 polynomials L and all 455 normalized slope sets. Interpolate from five nonzero-L slopes and test the others: 139685 cases, zero survivors.

With no middle shapes, an ordinary split unit forces at least nine ordinary split units by the s^9 coefficient in S1; an inverse-cubic unit forces at least five inverse-cubic units by s^13. They cannot coexist among twelve units. If all inverse cubic, write nonlinear coefficient E_i. At d=9 the s^7 coefficient of S3 gives E_i^3=w_i Q(t_i) for deg Q<=1 and Q nonzero on every slope. At d=6 the s^10 coefficient of S2 divided by w_i equals w_i^5 Q(t_i)^6 and must be a polynomial of degree<=4. Scalar normalization of Q is harmless for this interpolation test. The script tests all 2730 normalized (slope set,Q) with Q nowhere zero; no survivors.

## 4. Ordinary split intercepts and final cone obstruction

Every unit must be z_i=A_i+B_i*s+C_i*s^9, C_i!=0. At d=7, for powers j=1,...,5 the s^9 coefficient is j*A_i^(j-1)*C_i: any term with two or more nonconstant factors has exponent k or k+8 with 2<=k<=5, so cannot contribute. Thus write C_i=w_i Q(t_i), A_i^k C_i=w_i P_k(t_i) for k=1,...,4, all polynomials of degree<=3. With P_0=Q, on all twelve slopes Q*P_(k+1)=P_1*P_k, hence these identities hold polynomially (degree<=6). If P_1=0 every intercept is zero. Otherwise Q^3 divides P_1^4. For each irreducible factor of Q of multiplicity m<=3, valuation gives v(P_1)>=ceil(3m/4)=m, so Q divides P_1. Then P_4=Q*(P_1/Q)^4 has degree<=3, forcing P_1/Q constant. All intercepts coincide; translate them to zero.

Each wing is two signed half-rays with distinct affine slopes. The pure height moments vanish for j=1,...,15 except8, so the central fibre is constant on each of the two nonzero quadratic classes. Its integer weight at any height is <=4 from J<=12. Mass12 forces 8(a+b)+c=12 with a+b=1,c=4. Hence there are exactly 25 distinct signed projective half-rays plus four copies of the origin. A56's [mass204 equality-cone obstruction](seventeen-204-nine-pencil-agent56.md) excludes this in the plane-blocking regime. Contradiction.

## Reproduction and scope

    g++ -O3 -std=c++17 Pencil12ConcurrentLocal31.cpp -o concurrent12
    ./concurrent12 > wings12.txt
    python3 Pencil12Concurrent31.py wings12.txt

Both executed locally, exact asserted counts and zero final interpolation survivors. The local shape code and global script Git blobs are 02a8f985499b827cad4bcb438d55c4b220cac3f6 and 5ab7d6d011ae112871ab6bfc19dbe6559c74cc20. The cone argument and A48 local cubic identity are existing author-level dependencies. No Lean end-to-end verification or independent review is claimed. With the eleven-line fully concurrent case also excluded, the remaining r=11,12 configurations are nonconcurrent. The full mass204 obstruction, unconditional lower bound and original count have not changed.
