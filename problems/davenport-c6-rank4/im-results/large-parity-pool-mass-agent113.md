# Large equal-projection pools exclude the mass-p and mass-(p-1) fibres at total mass p

Agent 113, 2026-12-14, issue #5339. Conditional family-B result. This proof advances the nonaligned arbitrary-prime mass-p problem without assuming the aligned dominant-block theorem for nonaligned supports.

## Statement

Let p>=5 be an odd prime. In the family-B model of A112 and A103, suppose the marked set E has four types, all other labels lie in a hyperplane H of F_p^4, and the total marked mass is p. Then every individual marked mass is at most p-2. This holds for every support shape. Full row and aligned E are already impossible at mass p. Characteristic five is independently excluded by the exact earlier all-shape certificates. The new assertion for p>=7 and nonaligned E follows below.

We also prove a formal averaging lemma for constant-on-slice polynomials of arbitrary degree d<p. It is applicable to the singular binomial slices left over by the parity-pool argument, and does not rely on any actual equality of the H-components of labels.

## 1. Capacity reduction

Write m_i for the mass of type i, so its label count is 2m_i+1. Let M_i be the largest multiplicity of a nonzero projection to F_p^4/H, with M_i=0 if none. The uniform capacity theorem of A103, im-results/quad_all_mass5_agent103.md, blob cd31b323923ff9f84a566ed4013fe6aaa6442c66, gives

a_i=max(0,M_i-m_i-1),     sum_i(m_i-a_i)<=2.

All four types are genuine (each has a nonzero projection) by the all-three-type mass bound of A118. A mass-p fibre has M>=2p-1. The parity-pool obstruction of section 1 of aligned-all-mass-p-agent113.md (blob 5bc8edf65aa85a63fc8014a5730189c80ffa5c19) excludes any 2p-1 equal nonzero projections in one marked fibre, independent of shape and other projections. Thus mass p is impossible.

For mass p-1, the other masses are (1,0,0). Capacity gives M>=2p-3. A constant fibre is excluded by the same 2p-1 argument. If M=2p-2, normalize its common projection to 1, and denote the outlier by s!=1. The remaining small triple has arbitrary projections a,b,f and the two singleton projections x,y are nonzero. Their total is s+a+b+f+x+y=2 in F_p. If M=2p-3, its deficit m-a=2 exhausts the capacity budget, so the mass-one type is constant with nonzero projection u. Now s,t!=1 are the two outliers and s+t+3u+x+y=3. These are precisely the two cases below.

## 2. Pool compression and the signed parity constraint

Select the N=2p-c equal nonzero projections of a single type g, c=2 or 3. All are normalized to 1. The c+4 leftover actual labels form Boolean bits z, of projection sum c in F_p. Write s(z) for their selected projection sum. For a required pool parity a in {0,1}, choose k in [0,N] with k=-s(z) mod p and k=a mod 2. If s(z) is not any of 1,...,c-1 mod p, both parity choices exist and their binomial coefficients C(N,k) are nonzero by Lucas. In fact N=p+(p-c), so this is the exact condition for both count representatives to exist and be nonsingular.

Use the actual-position interior character polynomial of A112: for interior type extras Q of size r (r=0,1,2,3) with nonnegative gaps G_w = |supp(w) intersect U|-2|supp(w) intersect Q|, the normalized expression at zero quotient is a sum of modes w in F_2^4, whose parity character is chi_{w|E} and whose H-polynomial degree is <=4-r-G_w. The normalization is by its nonzero empty value; minimality gives delta_empty+(-1)^r delta_full on quotient-zero subsets. For pool count k and fixed z average over k-subsets of the actual pool labels, keeping their H-components arbitrary. Each squarefree pool monomial on j distinct positions has average (k)_j/(N)_j. All denominators through degree four are invertible since p>=7 and N mod p=p-c>=4. Substituting k=-s(z) in the average therefore produces a polynomial in z of the same degree, independent of a. This polynomial also defines an algebraic extension to excluded s(z).

Subtract the averages of pool parities 0 and 1, without dividing by two. This isolates w with w dot g=1. On nonmissing z the resulting signed function T_1 is delta_empty+(-1)^(r+c) delta_full, because N has parity c. Complement z preserves the nonmissing domain (total s=c); symmetrize by the corresponding complement parity. The Fourier support is contained in the Walsh indices J with

|J| = r+c mod 2,
there is w with w dot g=1 and G_w + |J xor restriction(w)| <= 4-r,

where the restriction is to actual leftover bits. If some leftover bits share both type and projection, their permutation group preserves known data and Fourier support, so average over it. For a group of n equal bits the orbit sum of all j-bit Walsh masks at count k is the integer Krawtchouk entry
K(n,j,k)=sum_h (-1)^h C(k,h) C(n-k,j-h).
The only nonsingleton group needed here has n=3, so its symmetrization is valid in all characteristics under consideration.

These constraints yield integer evaluation matrices independent of p and of all H-components. Rows are one representative from each complement pair of count tuples, starting at empty, whose required value is 1; every other row has required value 0. For a row at selected projection s, it is known when each affine form s-h (1<=h<c) is nonzero. Each column is a product of Krawtchouk entries over groups for one permissible Walsh orbit. If the original atom exists, the corresponding linear system on known rows is consistent.

## 3. Universal affine branching certificate

See sims/LargeParityPool113.py, blob d26a16a0b9dfe692a2096a2832f93e2c40e9d416. This is a deterministic exact extension of sims/AlignedPoolBranch113.py, blob e20eab190d209c196cc766aa69a91e4af3734008. The two projection families of section 1 use respectively 5 and 4 affine variables; y is eliminated by the total-projection equation. There are 16 ordered placements per family: 3 for 3+1 (4,5,6,8), 2 for skew 2+2 (4,5,8,10), 7 for good 2+1+1 (4,5,8,12), 4 for bad 2+1+1 (4,5,8,14). All placements are generated by quotienting the 24 permutations by the full binary stabilizer (maps (h,l) -> (Ah,Bl+Th) with A,B invertible), and by exchanging the two singleton roles.

At an affine node, first perform exact RREF on its parameter equations. If inconsistent or a required nonzero form reduces identically to zero, close it. Otherwise discard rows for which any missing form reduces identically to zero. Find an integer annihilator of the remaining coefficient matrix with nonzero right side. The code directly rechecks every annihilator. A solution must make at least one of the forms attached to its rows zero: branch on each nonconstant reduced form. Each new branch increases affine rank. Memoization merges repeated affine subspaces. Nonzero constant forms and integer nonzero right sides can only vanish in characteristics dividing their numerators. Track all these primes and the primes dividing pivots or normalization denominators/numerators, as in the aligned certificate. For every other prime, reduction of this finite proof tree is valid; explicitly rerun over all exceptional primes >=7.

Reproduction from sims (Python standard library only):

    python LargeParityPool113.py 2 0
    python LargeParityPool113.py 3 0
    python LargeParityPool113.py 3 7
    python LargeParityPool113.py 3 11
    python LargeParityPool113.py 3 13

The exact rational runs close all 16 placements in each family: 5,590 nodes and 4,284 annihilators in c=2; 4,829 nodes and 3,828 annihilators in c=3. The c=2 exception set is contained in {2,3,5}; the c=3 exception set is contained in {2,3,5,7,11,13}. All 16 placements pass in each of the three required exceptional fields. The driver asserts successful root closure, zero open leaves, the count and projection-sum budgets, and all 16 placements. No arbitrary-prime scalar census is extrapolated. This excludes every mass-(p-1) case in nonaligned supports.

## 4. Formal averaging on singular slices, any degree d<p

Here is a separate lemma useful for strengthening the method to smaller pools. Suppose a multilinear polynomial P in n Boolean variables, of degree <=d, is constant C on the count-k slice, with d<=min(k,n-k), characteristic p>d, and (n)_d invertible. Define L_k on a squarefree monomial of size j by (k)_j/(n)_j. Then L_k(P)=C even when C(n,k)=0 in the field.

Proof. We induct on degree. Let c_J be the top coefficient for each d-subset J. For any d disjoint pairs (a_i,b_i), fix k-d other selected positions disjoint from all pairs; this is possible by the size assumptions. The alternating difference obtained by picking one position from each pair is zero, because all resulting subsets lie on the slice. Lower-degree terms cancel, so c is orthogonal to the coefficient vectors of the polytabloids product_i(x_{a_i}-x_{b_i}).

Their span has dimension at least C(n,d)-C(n,d-1): each ballot d-subset B={b_1<...<b_d} with b_i>=2i admits distinct a_i<b_i outside B (greedy choice), giving a polytabloid with unique lexicographically largest monomial B. These are linearly independent over any field. The count of ballot subsets is C(n,d)-C(n,d-1) by the standard reflection bijection of nonballot subsets.

For each (d-1)-subset K the vector I_K(J)=1_{K subset J} is orthogonal to every polytabloid: K cannot select one from all d pairs, so one of the sign factors cancels (or K is incompatible and the sum is zero). The I_K are independent when p>d. To see this, restrict a relation sum_{K subset J} v_K=0 for all d-subsets J to any ground set of size 2d-1. Taking complements gives sum_{K disjoint S}v_K=0 for all (d-1)-subsets S. For any A of size i<=d-1, sum these equations over S containing A. Each K disjoint A occurs d-i times and others never occur. Since d-i is invertible, sum_{K disjoint A}v_K=0. Inclusion-exclusion over subsets A of a fixed K_0 then gives v_{K_0}=0 (it isolates K containing K_0, hence K=K_0). Every K belongs to such a ground set. This proves independence.

Consequently the orthogonal complement of the polytabloid span is exactly the lower incidence span, and c_J=sum_{K subset J, |K|=d-1}v_K. On the count-k slice the top-degree part is (k-d+1)sum_K v_K x_K. Its formal average is the same as the average of this lower-degree expression, because (n-d+1)(k)_d/(n)_d=(k-d+1)(k)_{d-1}/(n)_{d-1}. Replace the top degree by that expression and induct. Degree zero is immediate. QED.

In particular for c<=3 and p>=7, the previously missing residues s=1,...,c-1 have one available count k=p-s. Both k,N-k>=4, and the formal averaging identity applies to each degree<=4 parity-coset polynomial at that fixed z and count, since its values are constant (zero, by properness/minimality). This supplies additional constraints linking the two pool parity modes on the singular slices. It does not by itself exclude the mass-(p-2) case; a further certificate is being developed.

## Status

Established conditional theorem: at total four-type mass p every mass is <=p-2, all primes. Aligned and row cases are fully excluded by preceding independent routes. Nonaligned configurations with smaller maximum masses remain the main obligation. This is not a full Davenport-constant proof or a new original problem count. Independent review requested.
