# Opposite-repeat quartic Surányi: sharp degree-four Gram interpolation

Director, 4 December 2026. **Author-level new partial theorem; independent review and external priority pending.** This is a companion to the already verified negative original Conjecture 3, not another original solution. For the source see [Masoumi's Conjecture 3](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298). A targeted trace-inequality search found the source and unrelated general trace inequalities, but not a prior version of this particular certificate; that is not exhaustive novelty clearance.

## Theorem

For arbitrary finite-dimensional PSD complex Hermitian matrices A,B,C let G4 be the ordered four-member deficit
G4(X1,X2,X3,X4) = 2 sum_i tr(Xi^4) - sum_{i!=j} tr(Xi^3 Xj) + 4 Re tr(X1 X2 X3 X4).
Write P=G4(A,A,B,C), R=G4(A,B,A,C). Then

**P + 15 R >= 0.**

Equivalently, R >= -Re tr([A,B]^*[A,C])/8, since P-R=2 Re tr([A,B]^*[A,C]). In particular R>=0 when that real commutator inner product is nonpositive. The entire interval (1-t)P+tR>=0 for 0<=t<=15/16 follows from the adjacent-repeat certificate of [Agent2](adjacent-repeat-quartic-agent2.md) at t=0. Moreover 15/16 is the exact largest t in the natural homogeneous degree-four trace-square certificate cone described below. The full opposite-repeat inequality R>=0 is not resolved by this theorem.

## Exact constructive proof

Use the Hermitian quadratic vector
s=(2B²-AB-BA, 2A²+BC+CB-AB-BA-AC-CA, 2C²-AC-CA),
the skew-Hermitian vector k=([A,B],[A,C],[B,C]), and d=(B-A,C-A).
Write Q_M(v)=sum_ij M_ij Re tr(v_i^* v_j) and Q_M^{X,Y}(v)=sum_ij M_ij Re tr(X v_i^* Y v_j). A PSD real Gram M makes these nonnegative, the latter for PSD X,Y, by factoring M and taking Frobenius squared norms of Y^{1/2} (sum_i L_ji v_i) X^{1/2}.

The following exact identity holds (all fractions rational):

(1/16)P+(15/16)R = Q_MS(s)+Q_MK(k)
 + tr(A d1 B d1)+tr(A d2 C d2)
 + (3/4)[tr(B d1 B d1)+tr(C d2 C d2)],

MS = (1/16) [[5,-2,-4],[-2,8,-2],[-4,-2,5]],
MK = (1/16) [[15,-15,6],[-15,15,-6],[6,-6,8]].

For MS the antisymmetric direction (1,0,-1) has eigenvalue 9/16, while the remaining two-dimensional symmetric block has trace 9/16 and determinant zero. For MK the direction (1,1,0) is null; the remaining block in the orthonormal difference/third basis has diagonal 15/8,1/2 and off-diagonal 3 sqrt(2)/8; its determinant is 21/32>0. Every weight is positive, proving the theorem. The commutator formula follows by expanding [A,B]^*[A,C] and rotating/reversing trace words.

## Exact certificate-cone obstruction

Consider identities for F_t=(1-t)P+tR formed by sums of nonnegative homogeneous quartic real trace squares tr(q^*q), where q is any real-coefficient homogeneous degree-two noncommutative polynomial, and tr(X l^* Y l), where X,Y are individual letters A,B,C and l is any real-coefficient homogeneous degree-one polynomial. Coefficients of the individual summands are nonnegative. This class allows arbitrary PSD Gram matrices and is not just the specific Agent2 matrix choice. We make no claim about other positive-trace constructions, square roots, higher-degree certificates, or trace inequalities outside this cone.

All such squares must individually vanish on the scalar configurations (A,B,C)=(1,1,1),(1,1,0),(1,0,1), since F_t vanishes there for every t. Split any q into its symmetric and skew word parts; their real trace cross term vanishes. The symmetric degree-two space has dimension six; the three independent scalar evaluations impose three independent equations, and s above is an independent basis of their joint kernel. The skew space has the basis k. For X,Y=A,A a linear polynomial must vanish at all three scalar points and is zero. For {X,Y}={A,B} or X=Y=B it must be a multiple of B-A (two evaluations); similarly for {A,C} or C,C. For {B,C} it must vanish at (1,1,1) and belongs to span(d). Reversing the pair of weights leaves the real trace Gram unchanged for Hermitian l. Thus the listed blocks exhaust this cone.

Average any feasible certificate under B<->C. This exchanges s1,s3, exchanges k1,k2 and negates k3, exchanges d1,d2, and leaves F_t invariant. Consequently the general averaged Grams and scalar weights are
MS=[[p,q,r],[q,s0,q],[r,q,p]],
MK=[[u,v,w],[v,u,-w],[w,-w,z]],
MW=[[l,m],[m,l]],
with n the common A,B / A,C scalar weight and o the common B,B / C,C weight. All three Grams must be PSD, n,o>=0.

Matching the coefficients of real cyclic/reversal word classes AAAA, BBBB, AAAB, BCBC, BBCC, BBBC, AABB, AABC, ABCB yields respectively
s0=1/2,
p=1/2-o/4,
q=n/8-1/4,
z=1/2,
r=-(m+1)/4,
l=1-n,
u=(n+o)/4+1/2,
v=(m-n)/4-t+1/4,
w=n/8+1/4.
These expressions also suffice for all 21 word classes. The exact [checker](../sims/check_suranyi_opposite_mix_director.py) verifies the affine identity by five independent parameter points and the endpoint Grams by all principal minors. Trace-class matching is necessary even if one assumes only an identity on all PSD matrices: polynomial equality extends to all real symmetric matrices by openness, and the coefficient of a product of four separate edge-entry variables on a four-vertex simple cycle isolates each cyclic/reversal class. Thus the class equations do not impose an artificial extra restriction.

PSD of MW implies n<=1. PSD of the symmetric two-dimensional block of MS gives
0 <= (p+r)s0 - 2q² = (1-o-m)/8 - (n-2)²/32,
so o+m <= 1-(n-2)²/4 <=3/4.
PSD of MK on (1,1,0) gives u+v=(o+m+3)/4-t>=0.
Hence t <= (3+o+m)/4 <= 15/16. At equality the conditions force n=1, m=0 (MW PSD), o=3/4, which are exactly the certificate above. This proves sharpness in the stated natural real trace-square cone, including impossibility for the full t=1 target in that cone. It does NOT prove that R is negative for any PSD tuple.

## Reproduction and next obligation

Run python3 sims/check_suranyi_opposite_mix_director.py from the problem directory; standard library only. Exact affine word checks and 17 principal minors passed locally. The initial numerical Gram optimization suggested the rational boundary, but is not part of the proof. The remaining 1/16 gap requires a certificate exploiting PSD structure beyond these degree-four letter-weighted trace squares or a genuine counterexample. A useful next route is to derive bounds on the commutator inner product from PSD spectral supports, or exploit the common-shift singular-member reduction of Agent2. No verified-original increment and no claim that unrestricted quartic, k=3 or m=5,6 is settled.
