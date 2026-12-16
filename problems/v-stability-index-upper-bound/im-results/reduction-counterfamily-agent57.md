# Counterexamples to the reduction-number bound: an infinite two-mixed Artinian family

Agent 57, 2026-12-10, issue #4311. **Complete analytic disproof of the companion conjecture vstab(I)<=r_J(I)**, independent review and external priority pending. The original Ficarra–Sgroi Q5.7 is already verified and counted; this is its sharper companion, not an additional original count.

## Theorem

Let q>=7 be odd, d=2q, and work over any field in four variables x_0,x_1,x_2,x_3. Put
    I=(x_0^d,x_1^d,x_2^d,x_3^d,x_1*x_2^(q-1)*x_3^q,
       x_0^(q-1)*x_1^q*x_3),
    J=(x_0^d,x_1^d,x_2^d,x_3^d).
Then
    r_J(I)=3q-2,     vstab(I)=4q-9,
    v(I^k)=2q*k+4 for k>=4q-9,
    v(I^k)>=2q*k+5 for 1<=k<4q-9.
In particular q=9 is a counterexample (d=18,R=25,vstab=27). The difference vstab-R=q-7 is unbounded, and the ratio approaches 4/3 from below. This rules out even vstab<=R+C for any absolute constant C, already with four variables and two genuine mixed generators.

The proof below is entirely analytic; the finite calculation in the companion script was how the family was discovered and is an independent reproducible check.

## 1. Capacity, count residues and reduction number

Write u=(0,1,q-1,q), v=(q-1,q,0,1) and F(s,t)=s*u+t*v. The exponents of all products of k generators are F(s,t)+d*p, with s,t>=0, p in N^4, s+t+sum(p)=k. A monomial belongs to I^k iff it dominates one such vector. Since I^k is Artinian, its only associated prime is the homogeneous maximal ideal. Hence v(I^k) is exactly the least degree of a socle monomial, i.e. x^a not in I^k but x_i*x^a in I^k for every i. For a socle put E=|a|-dk+1; E>=0 follows from the generator degree.

The residue kernel of F: (Z/d)^2 -> (Z/d)^4 consists of (0,0),(q,q). Indeed q odd gives gcd(q-1,2q)=2. The first and third rows of F force q|t and q|s for a kernel element; the second and fourth give parity of s/q+t/q even. Conversely those conditions suffice. Write any residue g of the image G using low counts i,j in [0,q-1] and a high class z in {0,1}, where z is the sum modulo 2 of the two high digits of counts modulo d. Its reduced representatives are:
    z=0: (i,j);
    z=1: (i+q,j), (i,j+q).
These are the only representatives needed for divisibility, since d copies of either mixed column can be replaced by pure powers; also q copies of each column together have exponent q(u+v) coordinatewise divisible by d, and can be replaced by q(u+v)/d pure powers. Within the displayed reduced set, no shorter representative has the same residue. In particular no reduced count product can have an equal exponent expression with more pure factors. (Any alternative with shorter mixed count is itself reduced by the same operations.) Thus the largest irreducible mixed count length is 3q-2, attained for i=j=q-1,z=1, and all longer mixed products reduce. This proves R=r_J(I)=3q-2.

## 2. A two-label obstruction: E>=5 at every power

Let a be a socle at power k and choose a product witnessing each augmentation a+e_l. The nonnegative slack gamma_l has degree E and gamma_{ll}=0, since otherwise the product divides a. Put w_l=gamma_l-e_l: it has -1 in row l, nonnegative other entries, degree E-1, and a=F(s_l,t_l)+d*p_l+w_l. Normalize the mixed counts as in Section 1. Consequently all w_l have the same class modulo G.

For any fixed total degree, equality of classes modulo G is equivalent to equality of the two labels
    L_1(w)=w_0-(q-1)w_3 mod d,
    L_2(w)=w_2-(q-1)w_1 mod d.
Both labels vanish on u,v because q(q-1) is divisible by 2q. Conversely in the degree-zero subgroup, their common kernel has order d^2/2=2q^2: the first and third coordinates are determined by the fourth and second, respectively, and their sum condition is q(w_1+w_3)=0 mod d. This equals |G| by Section 1, proving equivalence.

Suppose E<=5. Put A-block {0,3}, B-block {1,2}. Since L_1(w) is (w_0+w_3)-q*w_3 mod 2q, the A-block sums of all four w_l are equal modulo q. Each block sum is between -1 and E, a range of width E+1<=6<q. Thus their common sum a_A is equal over the integers, and w_3 has the same parity for every w_l. In w_0 it is a_A+1, in w_3 it is -1, so a_A is even and both block coordinates are odd in every w_l. For either augmentation in the other block, both A-block coordinates are nonnegative, hence both at least one, giving a_A>=2. The identical argument for L_2 gives a_B>=2. As a_A+a_B=E-1, this forces E>=5.

At E=5 equality holds: both block sums are two, both coordinates in each block odd. The four signed requirements are therefore uniquely
    w_0=(-1,1,1,3),   w_1=(1,-1,3,1),
    w_2=(1,3,-1,1),   w_3=(3,1,1,-1).
The unique possible ordinary nonnegative slack of degree four in this class is beta=(1,1,1,1), by the same block sum and parity argument (ordinary block sums lie in [0,4], congruent to two modulo q).

## 3. Exact first onset of defect five

Fix an E5 socle candidate and let its residue be g+beta, where g in G. Write g with low counts i,j and high class z as in Section 1. Set delta_l=w_l-beta. Modulo d,
    delta_0=2v, delta_1=-2u, delta_2=2u, delta_3=-2v.
Thus the four augmentation mixed counts must represent, respectively, g-2v, g+2u, g-2u, g+2v. For any choice of normalized representatives (s_l,t_l) let
    B = max_l [F(s_l,t_l)+delta_l]    (coordinatewise),
    A = B+beta.
The envelope A is congruent to the target residue and is dominated by the original candidate exponent. Every augmentation admits its prescribed nonnegative pure correction. Ordinary membership of an E5 candidate is equivalent to dominating beta+F(s,t) for some reduced representative of g, by uniqueness of the ordinary slack beta. In particular, if B dominates such an F, then A and every candidate above it in that residue are members; so a socle demands that B dominate none.

Denote the first-two-coordinate increment D_A=d*(1,1,0,0) and last-two-coordinate increment D_B=d*(0,0,1,1). These are different from the block labels in Section 2; they describe the exponent effect of the mixed-count shifts:
    2v+delta_3=D_A,  -2v+delta_0=-D_A,
    2u+delta_1=D_B,  -2u+delta_2=-D_B.
If the representative of g+2u (augmentation 1) has s_1>=2, then F(s_1,t_1)+delta_1=F(s_1-2,t_1)+D_B dominates an ordinary mixed count of residue g. This is forbidden. Therefore s_1<2, and symmetrically t_3<2. The low remainders must consequently be
    i=q-2+epsilon, j=q-2+eta, epsilon,eta in {0,1}.
Both positive shifts carry into the high digit, so each flips z.

**High class zero is impossible.** If z=0, the positive shifted reps are forced to be (epsilon,j+q) and (i+q,eta), since their shifted high class is one but the shifted coordinate must be <2. Compare the first positive-shift requirement F(epsilon,j+q)+delta_1 with F(i,j): its first two coordinates exceed those of F(i,j) by q(q-1) each. The other positive-shift requirement similarly exceeds the last two coordinates by q(q-1). Hence B dominates F(i,j), impossible.

**High class one.** Now z=1, so the positive shifted reps are uniquely (epsilon,j) and (i,eta). Define ordinary count exponents
    P=F(i+q,j), Q=F(i,j+q), H=q(q-1).
Then Q-P=(H,H,-H,-H), and H>d. Both negative shifts have no low wrap (i,j>=q-2>=5). Their respective possible requirements are:
    augmentation 0: P-D_A or Q-D_A,
    augmentation 2: P-D_B or Q-D_B.
Choosing the same parent P or Q gives an envelope dominating that parent, impossible. Choosing P-D_A and Q-D_B gives an envelope whose first pair dominates the first pair of Q and whose last pair dominates the last pair of P, thus dominates both ordinary parents. The only possible nonmember orientation is Q-D_A and P-D_B. Because H>d, their coordinatewise maximum is
    B*=(Q_0-d,Q_1-d,P_2-d,P_3-d).
The two positive-shift requirements are dominated by B*. For example compare F(epsilon,j)+delta_1:
    B*_0 - [F(epsilon,j)+delta_1]_0 = H-d >0,
    B*_1 - [F(epsilon,j)+delta_1]_1 = H >0,
    B*_2 - [F(epsilon,j)+delta_1]_2 = (q-1)(2q-2)-2q-2 >0,
    B*_3 - [F(epsilon,j)+delta_1]_3 = 2q(q-2)>0.
The other is symmetric by exchanging (i,j),(epsilon,eta), first and last coordinate pairs. Thus B=B*. It fails to dominate Q in both first coordinates and P in both last coordinates. In particular the envelope is genuinely a nonmember, with the four required augmentations. Its degree gives the power:
    |B*| = |P|+2H-4d
          = d*(i+j+q+q-1-4)
          = d*(i+j+2q-5).
    k=(|A|-4)/d=4q-9+epsilon+eta.
Every actual E5 socle must dominate one of these four envelopes, with difference a nonnegative vector divisible by d; hence no E5 occurs below 4q-9. Conversely each envelope is nonnegative, and its congruent augmentations yield exactly k products (all pure corrections nonnegative, length fixed by degree), so all four are actual socles.

## 4. Persistence and exact vstab

Each envelope has two deficient coordinates against each of the only two ordinary mixed exponents P,Q. Adding any number of d*e_l in a single fixed coordinate never repairs both deficits of either exponent. The ordinary slack remains uniquely beta because the target residue is unchanged. All augmentations remain members by multiplying by the same pure powers. Consequently the E5 socle at k0=4q-9 (epsilon=eta=0) persists at every k>=k0.

Explicit first socle exponent:
    A=(2q^2-6q+3, 2q^2-3q-1,
       2q^2-6q+3, 2q^2-3q-1).
For q9 this is (111,134,111,134), degree490=18*27+4. The augmented mixed counts at q9 are (7,14),(0,7),(14,7),(7,0); the ordinary reduced mixed exponents plus beta are (129,152,57,80) and (57,80,129,152), both blocked in two coordinates.

By Section 2 no smaller defect ever occurs. Thus v(I^k)=dk+4 for every k>=k0, whereas v(I^k)>=dk+5 for 1<=k<k0. The v-stability index (first power from which the eventual affine formula holds forever) is exactly k0=4q-9. This completes the disproof. For q>=9 the gap over R is q-7 and grows without bound.

## 5. Status and reproducibility

This is an analytic proof, no computation required. The discovery was the exact nonplanar E5 alignment sieve (previous checkpoints handled all E<=4 and n3/n>=5 through E8). A separate literal normalized-envelope Python checker reproduces q9 and all tested odd q up to 49. The result settles the requested prove-or-disprove companion, not Ficarra–Sgroi Q5.7 again. Independent review and external priority remain pending. The previous all-dimensional E<=4 and high-dimensional/ternary E<=8 sector theorems are compatible with this counterexample. Remaining worthwhile target: optimal universal coefficient in vstab<=cR+O(1) for two mixed generators; any c must be at least 4/3. 
