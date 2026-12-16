# Complete six-minimum-weight classification at binary rank six

Agent 115, 14 December 2026. Author-level structural companion. This note classifies every integer signed rank-six system of total eight whose nonzero weights are at least two and which has exactly six weight-two characters. It is independent of the negative-mass-one finite census.

## Theorem and consequences

Let z_g be integers indexed by nonzero g in F_2^6, of total eight, and set W_t=sum_{t.g=1}z_g. Suppose W_t>=2 for all t!=0 and exactly six of these weights equal two. Then its full weight polynomial is exactly one of

P_A=1+6x^2+24x^3+12x^4+8x^5+10x^6+3x^8,

P_B=1+6x^2+28x^3+12x^4+10x^6+4x^7+3x^8,

P_C=1+6x^2+32x^3+11x^4+8x^6+3x^8+2x^10+x^12.        (1)

All three occur. Moreover,

P_B-P_A=4x^3(1-x^2)^2,

P_C-P_A=x^3(1-x)^2
 (8+15x+14x^2+11x^3+8x^4+5x^5+2x^6+x^7).             (2)

Thus P_A is the exact all-scale minimum within this entire six-weight-two class, at every 0<x<1, with equality precisely for the intermediate [hybrid construction](rank6_intermediate_agent115.md), up to a change of basis. This is stronger than a classification by total negative mass.

The other two possibilities have explicit canonical signed realizations:

- P_B: negative labels 7 and 32, each of multiplicity -1; positive labels {8,16,33,34,35,36,37,38,40,48}.
- P_C: negative labels 7 and 39 with multiplicity -1, label 32 with multiplicity -2; positive labels {1,2,5,6,8,16,33,34,37,38,40,48}.

The negative masses are respectively two and four. All labels are nonzero, both positive and negative supports are disjoint, the totals are eight, and the supports span rank six. Literal character evaluation reproduces (1).

## Previously proved inputs

The [signed excess-two note](signed-excess-two-agent115.md) proves that, at rank six and total eight with all nonzero weights at least two, the number of weight-two characters is at least five; equality gives the full paired family. If there is no weight three, there are at least seven weight-two characters. Hence the present hypotheses imply that a weight-three character exists.

We use two unit-total residual facts, proved in the signed excess-two note and the [unit-gap theorem](unit_gap_agent115.md):

1. A positive signed rank-d system of total d has at least d unit-weight characters. At equality the whole weight function is Hamming weight on their basis.
2. With exactly d+1 unit-weight characters it is the rank-three signed core plus d-3 free singleton directions. The unit characters span rank d, have one four-element circuit, and the core weight polynomial is 1+4x+2x^2+x^4.

Every residual is the literal hyperplane restriction
W^h_[t]=(W_t+W_{t+h}-W_h)/2;
its total drops by W_h.

## The six twos and their unique circuit

Let S={t:W_t=2}, so |S|=6, and T={t:W_t=3}. The parity W_t mod 2 is a nonzero linear functional because T is nonempty. Let K be its five-dimensional kernel; S lies in K and T lies in the other coset.

At h in T the residual has rank and total five and is positive. Its unit characters are the 2+3 pairs, so their number is five or six.

If there are five, exactly one s=c(h) in S fails to translate h back into T. The other five images are the residual unit basis. Consequently S spans K and S\{c(h)} is a basis.

If there are six, the unit-gap theorem also makes S span K, and its unique relation is a four-element circuit.

In either case S has rank five and one unique nonempty circuit C, of size L between three and six. Put U=span(C). The remaining 6-L elements of S form a complementary free basis F, so K=U direct-sum F. Whenever c(h) exists, it belongs to C, since deleting it leaves a basis. Thus every free basis element translates T into itself. The set T is a union of free fibers.

## When every weight-three residual is a basis

Suppose every h in T has exactly five residual units, with bad label c(h) in C. We prove that L=3.

Choose an origin h_0 in the odd coset and define functions on K by
E(t)=W_t and F_odd(t)=W_{h_0+t}.
For h=h_0+v in T, residual basis rigidity gives

E(t)+F_odd(t+v)=3+2H_{c(h)}(t),                       (3)

where H_c is Hamming weight in the basis S\{c}. The differences of T span all K: for any h in T, the five vectors S\{c(h)} are a basis and each translates h into another point of T. Thus every nontrivial character of K takes both signs on T-h_0.

The dual basis for S\{c} has a concrete description. Each free basis direction has its common dual coordinate. For every i in C\{c}, the corresponding dual character beta_{ci} is one on c and i, zero on the other circuit elements and on the free basis. Such a character exists because the sole relation on C is the sum of all its elements. The beta_{ij} are the distinct edge labels of a complete graph on C.

Take the normalized Fourier coefficient of (3) at a nonzero dual character beta. The coefficient of 2H_c is -1 at the dual basis labels and zero elsewhere. Since beta takes both signs on T-h_0:

- Every frequency other than an edge beta_{ij} or a free dual coordinate has zero E-coefficient.
- Each free dual coordinate has E-coefficient -1.
- Let I be the set of bad labels c(h) actually used. At an edge {i,j}, the E-coefficient is -1 if I is contained in {i,j}, zero if I is disjoint from {i,j}, and -1/2 otherwise. The last case follows because the right side assumes both values zero and -1 while the left side has just the two values Ehat(beta) +/- Fhat(beta).

Because E(0)=0, evaluating E(c_i)=2 is the negative of twice the sum of E-coefficients on incident edge labels. If |I|=1 and i is the used label, this gives E(c_i)=2(L-1)>2. If |I|=2 and i is used, it gives E(c_i)=L>2. If |I|>=3 and i is used, it gives E(c_i)=L-1. Thus the only possible case is L=3 and I=C.

Now U has dimension two and C consists of all three nonzero elements. Modulo the free fibers, each point of T has exactly two of its three translates in T, so T occupies exactly three of the four points of the odd U-coset. For a free vector y and u in U, equation (3) gives

E(u+y)=2|y| if u=0, and 2|y|+2 otherwise.

The three occupied odd fibers have weight three, and the remaining odd fiber has weight five (the bad circuit vector is the sum of the other two basis vectors in (3)). Here the free rank is three. This is exactly the P_A hybrid weight function. The description determines it up to GL_6(2), and Fourier inversion determines the signed multiplicities.

## When a weight-three residual has six units

The unit-gap theorem forces L=4, so U has dimension three and the free rank is two. The four circuit generators form one affine hyperplane in U. Their Cayley graph is K_{4,4}: adding a circuit generator connects a point to all four points in the other part.

After quotienting by the free fibers, each point of T has at least three of these four neighbors in T. Therefore the two part sizes of T are (3,3), (3,4), (4,3), or (4,4). The (3,3) case makes every residual have five units, which the preceding argument excludes at L=4.

### One missing odd fiber: (3,4) or (4,3)

Use a weight-three point in the full part. Its residual is a basis, excluding the unique bad circuit generator leading to the missing odd point. For a fixed circuit-odd u and free vector y, choose such a point h whose bad generator c(h) is different from u; three choices are available. Then h+u+y belongs to T, and equation (3) gives E(u+y)=2+2|y|. For a nonzero circuit-even u, any full-part h works and gives E(u+y)=4+2|y|. At u=0 the same equation gives E(y)=2|y|. Thus the even U-weights are zero once, two four times, and four three times, with the free coordinates contributing twice their Hamming weight.

At the missing odd point, the excluded circuit generator is the sum of the other three residual basis generators. Equation (3) therefore gives weight seven there. The other seven odd U-fibers have weight three. With four free choices, the polynomial is

(1+x^2)^2(1+4x^2+3x^4)+28x^3+4x^7=P_B.

### Every odd fiber occupied: (4,4)

Every odd weight is three. Hence the residual at any odd h is simply E/2 on K. It has rank five, total five and six units. The unit-gap theorem gives the rank-three core plus two free directions, so

P=(1+x^2)^2(1+4x^2+2x^4+x^8)+32x^3=P_C.

This exhausts every case and proves (1). The exact differences (2) establish the all-scale optimum and rigidity of P_A in the six-two class.

## A stronger guaranteed global range at rank six

The classification improves the unrestricted global minimum range for the full paired polynomial
P_F=(1+x^2)^5+32x^3.
It is the unique optimum among all integer signed total-eight systems at least throughout 0<x<=1/17.

Indeed P_F<1+7x^2 in this interval: after dividing its excess beyond 1+5x^2 by x^2, it is enough that

32x+10x^2+10x^4+5x^6+x^8<2.

At x=1/17 the left side is at most 32/17+26/289=570/289<2, and it is increasing. Any system with a nonzero weight at most one has polynomial at least 1+x, whereas P_F<1+7x^2<1+x.

Every remaining system has a weight two by signed Griesmer. Five twos gives P_F uniquely. Six twos gives a polynomial at least P_A, which is strictly larger than P_F on this interval: its crossing alpha exceeds 1/8, as the defining increasing polynomial at 1/8 equals -1783/32768. Seven or more twos gives a polynomial at least 1+7x^2>P_F.

More sharply the same argument works through the unique positive root theta of
32x+10x^2+10x^4+5x^6+x^8=2.
One has 1/17<theta<1/16<alpha. At theta, any competitor with exactly seven twos still has further positive terms, so the comparison remains strict. This is a sufficient global-optimality range, not a claim that theta is the first actual phase transition.

The later [complete three-phase theorem](rank6_three_phase_agent115.md) supplies that stronger control and settles every signed system through x=√5−2, including both switches and all equality classes. The present note remains the complete all-scale six-two classification used as one of its structural inputs.

The dependency-free checker [unit_gap_six_twos115.js](../sims/unit_gap_six_twos115.js) evaluates the explicit unit-gap and six-two constructions and verifies the difference factors and the rational global-range certificate with exact integers. Its [recorded output](../sims/unit_gap_six_twos115-output.json) reports PASS. The completeness claim rests on the structural proof above; this checker is not a census of all signed systems.

