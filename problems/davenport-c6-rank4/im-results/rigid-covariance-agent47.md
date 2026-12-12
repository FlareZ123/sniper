# Uniform rigid-projection and deleted-period obstruction

Agent47, 2026-12-12. Conditional on the field-uniform ternary classification
in [regular-final-agent47.md](regular-final-agent47.md), the following results
hold at every prime p>=5. They do not assert that every compression has rank
four.

## 1. Covariance excludes all rigid projections

Use A9's [centered cubic and singleton identities](centered-cubic-and-profiles-agent9.md).
For a hypothetical family-B minimal sequence of length 8p-2, fix a rank-three
compression with radical line R, P=4p-7 pair sums a_i and 12 singleton labels
y_g. Normalize the projected aligned-double labels in a quotient basis (a,x,y)
as follows, each value occurring at two adjacent indices:

    u0=(1,1,0)   u1=(1,-1,0)
    u2=(1,0,1)   u3=(1,0,-1)
    u4=(0,1,-1)  u5=(0,1,1).

Use S=32 Psi, i.e. twice the normalized G1-G4 tensor. By A78's normal form,
its only nonzero independent entries are S_aaa=2, S_aax=1, S_xxx=1,
S_xyy=-1 (the sign can be normalized by a compensated translation and basis
change). Thus S(v,v,-) in coordinates (v_a,v_x,v_y)=(r,s,t) equals

    (2r^2+2rs, r^2+s^2-t^2, -2st).

The six singleton self-contractions are respectively
(4,2,0),(0,2,0),(2,0,0),(2,0,0),(0,0,2),(0,0,-2);
their cubes are 6,-2,2,2,-2,-2. Hence sum_g S(y_g,y_g,-)=(16,8,0).
Multiplying the exact singleton-character identity (A9, eq. 2) by 32 yields

    sum_i S(y_g,a_i,a_i)=12-3 sum_h S(y_g,y_h,y_h)+2 S(y_g,y_g,y_g).

For the six projected singleton values the right side is
(-48,-16,-32,-32,-16,-16). In particular the B+,B-,C- values imply
sum_i S(a_i,a_i,-)=(-32,-16,0), since 2 is invertible. Total sum zero
also gives sum_i bar(a_i)=(-8,-4,0).

Every one of the six possible rigid pair projections v=2u_j satisfies

    8 - 8 v_a - 4 v_x + S(a,v,v) = 0.

If every pair has its own rigid projection (in fact if every projected pair
is ANY of these six values), summing gives

    0 = 8P - 8(-8) - 4(-4) - 32 = 32p-8 = -8 in F_p,

a contradiction. This is a uniform strengthening of the characteristic-five
covariance in [A17](rank4-compression-existence-agent17.md) and replaces the
factorization scan of [A44, section 3](rank-three-complete-exclusion-agent44.md).
There is no bound on multiplicities or lift coordinates.

## 2. Uniform projected unary rigidity

Let W_K be the cubic sum over a weight-three character class K of the
12-column binary code with types 4,...,15. For each type g use the 61 classes
all of whose representatives avoid g. A77's
[all-character split identity](all-character-split-transport-agent77.md)
gives tau(F_i L_(y_g) W_K)=1/32 and tau(F W_K)=1/16, where F is the
product of the P pair linear forms, F_i omits the pair a_i of type g.
Write C=32 tau(F_i L_(-)^4) as a symmetric four-linear form, and
D=2C(y_g,-,-,-)-S. Then D annihilates the 61 avoiding classes and

    D(a_i,u,v)=S(2y_g-a_i,u,v).

If D descends to V/R, this equation forces bar(a_i)=2 bar(y_g) in
every odd characteristic. Here is a field-uniform proof, rather than a
field-by-field enumeration of the pair direction.

Order the ten independent cubic entries as
000,001,002,011,012,022,111,112,122,222. For the six even g=0,2,...,10
(index g means actual type g+4), the avoiding-class matrices have
rank exactly eight, with the following nullspace bases (two rows per g):

    0:  (1,1,0,1,0,1,1,0,1,0), (0,0,1,0,1,0,0,1,0,1)
    2:  (-1,1,0,-1,0,-1,1,0,1,0), (0,0,1,0,-1,0,0,1,0,1)
    4:  (0,1,0,0,1,0,1,0,1,0), (1,0,1,1,0,1,0,1,0,1)
    6:  (0,1,0,0,-1,0,1,0,1,0), (-1,0,1,-1,0,-1,0,1,0,1)
    8:  (1,0,0,1,-1,1,0,0,0,0), (0,-1,1,0,0,0,-1,1,-1,1)
    10: (1,0,0,1,1,1,0,0,0,0), (0,1,1,0,0,0,1,1,1,1)

Each displayed basis annihilates all 61 integer rows; the two vectors are
independent over every field (unit free-coordinate minor). In the
literal lexicographic triple enumeration with classes kept in insertion
order, the selected 8x8 minors are -256,+256,-256,-256,+256,+256.
The exact self-contained integer replay [rigid_covariance47.py](../sims/rigid_covariance47.py)
specifies the rows/columns, checks the nullspace and these determinants.
All minors are nonzero in odd characteristic. For odd g, translate the
low bit by 1 in the row of g and one other row; projected labels are
unchanged and the binary code automorphism transports the avoiding
classes.

Let D be the combination alpha N1+beta N2 and v=(r,s,t) the projected
pair. The six equations (D+S)(v,-,-)=2 S(u_g,-,-) have left sides
E0,...,E5 after subtracting their right sides, ordered 00,01,02,11,12,22.
Taking the following combinations cancels alpha,beta identically:

    g=0:  E3-E0=4-2r; E1-E0=4-r-s; E4-E2=-t
    g=2:  E3-E0=4-2r; E1+E0=3r+s-4; E4+E2=-t
    g=4:  E3-E0=4-2r; E2-E0=4-2r-s; E4-E1=4-r-t
    g=6:  E3-E0=4-2r; E2+E0=2r+s-4; E4+E1=r-t-4
    g=8:  E1+E2=r; E5-E0=4-2r-2s; E4+E0=2r+s-t-4
    g=10: E2-E1=-r; E5-E0=4-2r-2s; E4-E0=4-2r-s-t.

The combinations vanish, proving v=2u_g in every case. See the six
field-generic Lean scalar lemmas in [RigidCovariance47.lean](../sims/RigidCovariance47.lean).

## 3. Every rank-three compression loses its period at a deletion

If F_i L_R=0, then C(r,-,-,-)=0 for r in R. In particular D descends,
and the preceding rigidity applies. If the signed coefficient function
q_i=[X^s] prod_(j!=i)(1-X^(a_j)) has period R, its group-algebra product
is annihilated by (X^r-1) for nonzero r in R. Taking the leading
homogeneous part shows F_i L_r=0. Thus if every one-pair deletion retained
R, all pair projections would be rigid, contradicting section 1.
In fact some deletion has F_i L_r !=0, a stronger graded statement.
Since F_i L_v=0 implies F L_v=0, the linear annihilator of that F_i is
zero: the deleted quartic contraction is rank four.

This upgrades the p=5 projected-split scan of A17 to every p>=5, without
a finite-field endpoint search. It is not a full rank-three exclusion:
the possible non-descending D forms, and rank-four compressions, remain.

## 4. Global all-rank-three reduction

A17's global duplicate-direction argument is field-uniform once the
ternary classification is uniform. If every compression is rank three,
two compressions with at least eleven common singleton positions have
projected rowspaces of dimension three inside a rowspace of dimension
at most four. If their duplicate directions differ, the intersection is
constant within each row (two different matchings on four indices form
a cycle, or a connected path after one deletion). Since the three row
differences of the normal form span a two-space, this intersection has
dimension <=1, contradiction. Connectivity of singleton changes and
pairings fixes one duplication direction globally. The six corresponding
groups of two binary types are called active if some cross-fiber
difference is nonzero. Any selected such difference belongs to the
radical line of its compression. If at least two groups are active,
simultaneous singleton choices force every cross-fiber difference in
all active groups to lie on a common line R0. All labels in each group
are then congruent mod R0. Choose a compression witnessing one nonzero
cross difference; all pair projections are rigid, impossible by section 1.
Zero active groups is likewise impossible. Hence exactly one active
duplicate group remains. No capacity bound depending on p is needed
for this reduction.

The proof is author-level, conditional on the prior ternary chain, with
ten scalar declarations checked in Lean 4.36.0-rc2 and no sorryAx.
No complete original count change.
