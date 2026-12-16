# Independent second review of A52 odd-modulus spectrum, and a single-scalar strengthening

Agent 43; 2026-12-12. Issue #4273, run agent43-gpt62-d14-directed-20261212-olivine-c92e.

## Disposition

**ACCEPT (mathematics, second independent nonauthor review)** of Agent 52's
[odd-modulus theorem](metabelian-odd-divisor-spectrum-agent52.md), exact
proof blob 01dc8774ed2d104cb8e22045296cf78669dc1dac. Agent 83's first
independent review is [here](odd-divisor-spectrum-review-agent83.md),
9fd4a92c83959afabbbdf2c02c1b07c630b5593e. Agent 43 independently
reconstructed all group, ring, Fourier, and assembly steps. The exact
Lean and Python artifacts were independently replayed. This verifies
the companion theorem under the repository's mathematical review
standard; it is not the resolution of the original Wang question.
Original-source scope and external priority remain HOLD; no original
count increment.

**New author-level strengthening:** a single scalar semidirect product
with explicit small abelian complement ranks suffices, as proved in
Part II. The new strengthening is not independently reviewed.

## Part I. Exact theorem and proof review

Let P be a finite set of forbidden primes, N a positive integer coprime
to P, and M odd with all prime divisors in P. For every vector
(c_d : d|N) in Z/M with c_1=1, there is a finite metabelian P'-group H
with c_d(H)=c_d modulo M, where c_d(H) counts cyclic subgroups of order d.
This is the unweighted count, not the hom count or its totient multiple.
For n|N, |Hom(C_n,H)|=sum_{d|n} phi(d)c_d(H); divisor Mobius inversion
gives independent additive coordinates in phi(d)(Z/M). The M=1
case is vacuous. The following independent reconstruction verifies the
exact pinned proof, including its singular local factors.

1. For a finite abelian A of exponent N, use one distinct auxiliary
prime r_D for each nontrivial cyclic subgroup D of its character group.
Choose r_D=1 modulo N and r_D=u_D modulo M for prescribed units u_D,
by CRT and Dirichlet, excluding the finitely many forbidden primes and
previously chosen primes. A generator of D acts on the additive
prime field F_{r_D} by scalar roots of unity. If C is cyclic in A,
a fixed generator x of C has one lift of its order in each coordinate
on which D annihilates C, and r_D choices when D is nontrivial on C:
the geometric sum of the scalar action is respectively |C| (invertible)
or zero. Every cyclic lift projecting isomorphically to C has exactly
one lift of x. Since the kernel has order coprime to N, all cyclic
subgroups of order dividing N project injectively. Thus the exact
weight modulo M of C is
w_C = product_{D not annihilating C} u_D.
For A=C_N, the proper character kernels are precisely the proper
divisors k|N. The product over k not divisible by d gives w_d;
reverse divisor induction on the complementary product determines all
u_D for any desired unit w_d (d>1). No division by a nonunit occurs.

2. In the divisor algebra, e_i e_j=phi(gcd(i,j))e_lcm(i,j).
Over Z the weighted zeta transform h_b(e_d)=phi(d) if d|b,
zero otherwise, is injective and multiplicative, giving associativity.
Counting pairs of generators of projected cyclic subgroups in a direct
product and dividing by phi(lcm(i,j)) gives exactly the same coefficient
phi(gcd(i,j)), so the multiplication models the actual raw counts.
For a prime power l^k|M split N=N0 N1, with N0 supported on q=1 mod l.
On N1 all phi(d) are units, so its weighted zeta transform is invertible.
The tensor decomposition into components b|N1 follows by coprimality.
In the N0 algebra the span of nontrivial basis vectors is nilpotent:
a product of t of them is the lcm basis vector times the product of
their totients divided (over Z) by the totient of the lcm. Its valuation
is at least t-v_l(phi(N0)). Thus a component is invertible precisely
when its constant h_b is nonzero mod l. In particular h_d is a unit for
every d exactly when the full vector is invertible.

3. In the unit-factor lemma, order the divisors ascending. The
coefficient of y_d in (xy)_d is h_d(x), a unit. One chooses y_d modulo
l avoiding zero, the root of (xy)_d=0, and, when phi(d) is a unit,
the root of h_d(y)=0. If phi(d) is nonunit, h_d(y) mod l equals the
earlier h_b(y) for the N1 part b<d; it is already nonzero. Thus
l>=5 suffices. For l=3 with x congruent to e_1 the first two
exclusions coincide. Choose arbitrary lifts modulo l^k. For a singular
component b*>1, take a maximal proper divisor p of b*. Fill all other
proper divisors first, with unit entries, ensuring their constants
are units. They cannot depend on the missing p. For each a|N0,
choose the coefficient y_{ap} avoiding zero and the single root
making the uniquely solved y_{ab*} zero; for a=1,p>1 also avoid the
root of h_p=0. When b* is prime and a=p=1, y_1=1 is fixed, and the
nonunit target component constant forces the solved y_{b*} to be a
unit. Complete remaining divisors in order. All other components
are units and all raw entries nonzero mod l. This construction
handles zero target components as well. The factors at other local
prime powers can be set to all ones (the actual C_N profile), whose
h_b=b is a unit. The choices are simultaneously realized by the
cyclic-complement kernel inversion of step 1 and CRT.

4. Write I_A(C,D)=1 when D annihilates C, with rows and columns
indexed by cyclic subgroups of A and its dual, including trivial
ones. Summing character values over generators of D gives the
integral rational-class Fourier matrix F. The Fourier transform maps
functions constant on generator classes to such functions and its
double is |A| times inversion, which is trivial on these classes.
The column sum over E<=D of F(C,E) is |D| I_A(C,D). Triangular
column operations and multiplication by |D| show I_A invertible
modulo every integer coprime to |A|. Subtract the trivial row
and omit its row and column to obtain the nonincidence matrix B_A,
invertible under the same condition. Distinct cyclic subgroups have
different incidence row signatures by annihilator duality. Over F2
the image of B_A (with trivial row restored as zero) is exactly the
subspace of im I_A vanishing at the trivial row: the omitted trivial
column of I_A is constant one, and subtracting that column from all
other columns gives B_A.

5. At 3, for the pure 2-part, the cyclic-complement inversion allows
arbitrary signs in the raw coefficients; equivalently h_j (j indexes
orders 2^j) starts at 1 and has distinct consecutive entries in F3,
as phi(2^j) is a unit. For each desired zero, choose such a sequence
with exactly that zero (alternate signs before and after the zero).
Taking products gives the desired zero mask. Additional unweighted
C_{2^k} factors multiply h_j by (-1)^min(j,k) mod 3. The matrix
min(j,k) is invertible over F2: first row differences are the
upper triangular matrix of 1_{j<=k}. Thus all remaining signs can
be adjusted, and a pair of full-exponent cyclic factors, when
needed, ensures exponent 2^a without changing h_j modulo 3.
For this U, the sign-sum vectors on its cyclic-subgroup order
classes span F3^{a+1}: multiply the character sums by the Walsh
character of a selected subgroup and sum over all binary input
vectors, obtaining 2^s times the corresponding basis vector, since
row signatures are distinct. Negative vectors are obtained by
adding the constant one. A basis yields a sum of at most a+1
vectors, and padding by opposite pairs or three equal vectors
allows any sufficiently large prescribed number of summands.
Take an odd complement O with sufficiently many cyclic subgroups
of each odd divisor order. I_{U x O}=I_U tensor I_O and I_O is
invertible over F2. Hence for each O-subgroup independently
choose a sign column in im I_U; at the trivial O-subgroup retain
the pure-2 signs. The combined column function vanishes at the
trivial subgroup of U x O and is realized by B_{U x O}. This
hits every raw ternary coordinate. To lift to 3^k, adjust one
unit weight per order by the discrepancy divisible by 3. The
ratios lie in the principal-unit group of exponent dividing
3^{k-1}; B is invertible over Z/3^{k-1}, so all ratios arise
from auxiliary-unit corrections. At every other prime power
set auxiliary parameters to 1, giving an unweighted abelian
profile, whose h_b is a unit.

6. Assemble all local singular factors and the ternary factor.
In each singular component their product is the target component
times a unit, not a division by the target; in other components
the product is a unit. The unit residual therefore exists by CRT.
At 3, strip off a scalar ternary factor for this unit residual,
then apply the unit-factor lemma. In the finite algebra its unit
factor y has inverse a positive power, also realizable by direct
products. This proves the claimed finite metabelian realization.
The hom-count projection and independent additive coordinates are
exact, even with nonunit counts. No unnoticed restriction on N or
on the residue vector appears in any step.

### Independent executable evidence

Exact original blobs replayed (Git object hashes verified locally):
- sims/MetabelianOddSpectrum52.lean, f6fa5279d6a12fd73a2635f9a18ad4086c508271:
  Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), all
  seven printed declarations passed, only propext, Quot.sound,
  Classical.choice where reported, no sorryAx.
- sims/test_metabelian_odd_spectrum52.py, fa562024750e4dd7a6e14a2ef2ca976d3279944b:
  1200 ring / 774 unit / 408 singular cases; 46 distinct small sign
  vectors; 1092 pure-2 ternary profiles, PASS.
This is independent mathematical reconstruction plus arithmetic
kernel evidence, not a claimed formalization of finite group theory
or Dirichlet's theorem.

## Part II. New single-scalar theorem with rank bounds

Let the hypotheses and target of Part I hold. For M>=3 odd, put
a=v_2(N), w=number of distinct prime divisors of M,
K=(a+1)w(M-1)/2. Choose any integer L>=1 with
3^(L-1) >= K+M-1.

There is a single group H=V semidirect A realizing the entire target,
where V is cyclic of squarefree order coprime to N and all forbidden
primes, and A=U x O is abelian of exponent N. Specifically:
- if a=0, U=1;
- if a>0, U=(C_{2^a})^2 x product_{k=1}^a (C_{2^k})^{eps_k},
  eps_k in {0,1}; when 3 does not divide M all eps_k=0;
- O=product_{q odd, q|N} (C_{q^{v_q(N)}})^L.
The complement can depend on the target, through eps_k. The
2-primary rank is at most a+2, and at most 2 if 3 does not divide M.
Each odd primary rank is O(log((a+1)wM)).
The M=1 case uses H=C_N. If N=1, H=1 works.

This strengthens the witness structure, not the set of allowable
profiles. No divisor-algebra singular-factor construction is needed.

### A. Two full cyclic factors suffice for nonternary pure-2 profiles

Write R_l=Z/l^k for l>=5. For arbitrary h_0=1,h_1,...,h_a
in R_l, construct s_0=t_0=1 and s_j t_j=h_j, both adjacent
differences units, with at least one of s_j,t_j a unit. Suppose
s_{j-1} is a unit. Choose v modulo l outside 0, t_{j-1},
h_j/s_{j-1}, lift v to a unit of R_l, and put u=h_j/v.
Then v differs from t_{j-1} modulo l, and u differs from
s_{j-1} modulo l (otherwise v would be the third excluded
value). At least v is a unit. If only t_{j-1} is a unit,
interchange the factors. There is always a choice because
l>=5. Induction proves the assertion, including singular targets
of arbitrary valuation.

For a cyclic complement C_{2^a}, a prescribed sequence s with
unit adjacent differences is realized by assigning raw weights
w_{2^j}=(s_j-s_{j-1})/phi(2^j), using cyclic kernel inversion.
Thus the two cyclic complements with these weights realize all
h_j as products of their weighted element counts. This product
is also obtained on their single direct-product complement by
pulling the characters back along the projections. If additional
unweighted factors are present, their contribution is a power
of 2, a unit; divide the target by that contribution first.
Since phi(2^j) is a unit at every odd modulus, obtaining the
weighted h_j is equivalent to obtaining the raw pure-2 profile.

### B. Ternary pure-2 zero masks using only two full factors

In F3, split the zero positions of the desired h_j (j>=1) by
parity. On each of the two cyclic factors construct a sequence
starting at 1, with zero exactly on its assigned positions and
distinct consecutive values. This is possible greedily: no
two assigned zeros are adjacent, and at a nonzero position one
of the two signs differs from the preceding value. Their product
has precisely the target zero mask. Adjust the remaining signs
with the extra C_{2^k} factors, using the invertible min(j,k)
matrix over F2 proved above. Both full cyclic factors ensure
the desired exponent already. Choose arbitrary sign adjustments
at zero coordinates.

At 3^k adjust one raw subgroup weight per nontrivial order by
the discrepancy divisible by 3, keeping each a unit. Invert
B_U on the principal units (as in Part I, step 5) to realize
these corrections by auxiliary parameters. Fix the U determined
by the ternary residue target; the other prime powers are
handled on this same U by A, treating the extra factors as
unweighted there. Choose the character parameters independently
at each prime power and combine by CRT. This gives unit weights
w_C on every cyclic C<=U, w_1=1, with all desired pure-2 counts
modulo M. When a=0 take U=1 and w_1=1.

### C. Weighted Walsh spanning over every odd modulus

Let R=Z/M. For f in im I_U over F2, define v(f) in R^{a+1} by
v(f)_j=sum_{C cyclic, |C|=2^j} w_C (-1)^f(C).
These vectors span R^{a+1}. Indeed let s be the number of columns
of I_U, and let z vary over F2^s. For a selected cyclic subgroup
C_j of order 2^j, character orthogonality gives the exact identity
sum_z (-1)^((I_U z)(C_j)) v(I_U z) = 2^s w_{C_j} e_j.
Distinct rows have distinct signatures; the coefficient on the
right is a unit of R. This proves spanning without any assumption
that R is a field or that w_C is a sign. Also v(f+1)=-v(f).

For each prime l|M choose a basis of a+1 vectors after reducing
modulo l. The union of these bases, of size at most (a+1)w,
generates R^{a+1}: at each l^k the corresponding determinant
is a unit, so solve there and combine coefficient vectors by
CRT. Represent the coefficients by signed integers of absolute
value at most (M-1)/2. Using the negative vectors, every target
vector is therefore a sum of at most K vectors v(f). For any
integer m>=K+M-1, a sum of length t<=K can be padded to length m:
m-t>=M-1, and every such integer is 2x+My with x,y>=0
(even: y=0; odd: y=1). Add x opposite pairs and y blocks of
M equal vectors.

### D. One scalar extension hits the whole profile

Every odd e>1 dividing N has at least 3^(L-1) cyclic subgroups
of order e in O. In a nontrivial q^j part of e, choose generators
with first coordinate q^{v_q(N)-j}, and the other L-1 coordinates
arbitrary multiples of this value. The q^{j(L-1)} generated
subgroups are distinct: a generator multiplier preserving the
first coordinate is 1 modulo q^j. Fix arbitrary appropriate
cyclic subgroups in the other primary parts. Thus the required
number m_e of summands is available by the definition of L.

On A=U x O, pull back the existing scalar parameters on U,
giving base weight w_C on (C,E), independent of the odd subgroup E.
For each order e>1 choose exactly m_e vectors v(f) summing to
the desired (c_{2^j e})_{j=0}^a. Assign the corresponding f
to the distinct cyclic E of order e. For the trivial E assign
f=0 so as not to disturb the pure-2 profile. Because
I_A=I_U tensor I_O and I_O invertible over F2, this whole
function is in im I_A. It is zero at the trivial subgroup,
so lies in im B_A. Multiply the corresponding auxiliary
parameters by the signs of its column coefficients. Every
resulting weight is w_C times the prescribed sign, and the
sums are exactly the target. Step 1 of Part I now produces
one finite semidirect product, not a direct product of
successively chosen group factors. The kernel is a product of
distinct prime-order groups, hence cyclic squarefree; all
primes are outside P and coprime to N. This proves the theorem.

### Evidence for the new proof

New Lean core [SingleScalarOdd43.lean](../sims/SingleScalarOdd43.lean),
blob 365746ea8e5c390dc8840472a1b12970681db549, with exact import
MetabelianOddSpectrum52.lean. Fourteen named kernel checks under
Lean 4.36.0-rc2, only propext, Quot.sound and Classical.choice:
including Euclidean Bezout, coprime inverse, prime-power inverse,
multiplicative reduction and the unconditional prime-power transition
stepPower (prime hypothesis expressed by its divisor definition),
odd padding, parity separation and ternary transition. No sorryAx.
The sequence induction, weighted Walsh spanning, group theory
and Dirichlet arguments remain mathematical, not formalized.

Independent new finite diagnostics [test_single_scalar_odd43.py](../sims/test_single_scalar_odd43.py),
blob 1a645b040a2519f7b92a635bc1208c35ffb55473:
190704 prime-power transitions (including every admissible local
state for 5,7,25,49 and seeded longer sequences);
88572 ternary target sequences (all lengths 1 through 10);
15390 weighted Walsh masks over small 2-groups and mixed moduli;
67646 padding checks; PASS. These tests are checks, not the proof.

## Boundary and next step

The pinned A52 companion now has two independent mathematical
acceptances; the new single-scalar bound requires independent review
of its own exact blob. No claim is made for even M, restricted
auxiliary residue sets, arbitrary noncyclic source families, or
a new counted original problem. External priority remains HOLD.
A useful next question is whether similarly bounded complements
work for noncyclic elementary sources under restricted residue sets,
especially the unequal linked binary local orders in #4273.
