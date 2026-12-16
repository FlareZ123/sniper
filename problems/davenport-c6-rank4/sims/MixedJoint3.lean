import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option linter.unusedVariables false
namespace MixedJoint3

-- Only indices 0,1,2 are used. A' and B' are the scaled Walsh frames;
-- C' consists of the three independent nonzero C modes.
abbrev Mat3 (K : Type) := Nat → Nat → K

def mat3 {K : Type} [Zero K] (a b c d e f g h i : K) : Mat3 K
  | 0, 0 => a | 0, 1 => b | 0, 2 => c
  | 1, 0 => d | 1, 1 => e | 1, 2 => f
  | 2, 0 => g | 2, 1 => h | 2, 2 => i
  | _, _ => 0

def mul {K : Type} [CommRing K] (a b : Mat3 K) : Mat3 K :=
  fun i j => a i 0*b 0 j+a i 1*b 1 j+a i 2*b 2 j

def transpose {K : Type} (a : Mat3 K) : Mat3 K := fun i j => a j i

-- K_j(i,h) = T(A'_i,B'_j,C'_h), after dividing T by S.
-- R=X/U and L=Y/V are represented by multiplication identities instead of division.
def cross {K : Type} [CommRing K] (p q t R L X Y Z : K) : Nat → Mat3 K
  | 0 => mat3 X Y Z 0 (-1) (X+1) 1 0 (Y-1)
  | 1 => mat3 0 p 1 (t+L) (-t) (-L) (-t) (t-p) 0
  | _ => mat3 q 0 (-1) (-t-q) t 0 t (R-t) (-R)

def qa {K : Type} [CommRing K] (U V : K) (h : Mat3 K) : Nat → K
  | 1 => h 0 0+V*h 1 1-U*h 2 2
  | 2 => h 0 0-V*h 1 1+U*h 2 2
  | _ => h 0 0-V*h 1 1-U*h 2 2

def qc {K : Type} [CommRing K] (g : Mat3 K) : Nat → K
  | 1 => 2*(g 0 0+g 0 1+g 0 2+g 1 2)
  | 2 => 2*(g 1 1+g 1 0+g 1 2+g 0 2)
  | _ => 2*(g 2 2+g 2 0+g 2 1+g 0 1)

def dc {K : Type} [CommRing K] (g : Mat3 K) : Nat → K
  | 1 => g 0 0+g 0 1+g 0 2-g 1 2
  | 2 => g 1 1+g 1 0+g 1 2-g 0 2
  | _ => g 2 2+g 2 0+g 2 1-g 0 1

-- M expresses A' in C', N expresses C' in A'. For the obstruction
-- they may even be arbitrary matrices; no inverse identity is needed.
-- The first nine equations express symmetry of H_j=K_j M;
-- 15..23 express symmetry of G_j=N^t K_j;
-- 24..47 are the exact Q/D transports with singleton row B.
-- 9..14 are redundant consequences of those transports.
def eqn {K : Type} [CommRing K]
    (U V p q t R L X Y Z : K) (M N : Mat3 K) (i : Nat) : K :=
  let H := fun j => mul (cross p q t R L X Y Z j) M
  let G := fun j => mul (transpose N) (cross p q t R L X Y Z j)
  let A := fun j d => qa U V (H j) d
  let C := fun j d => qc (G j) d
  let D := fun j d => dc (G j) d
  match i with
  | 0 => H 0 0 1-H 0 1 0
  | 1 => H 0 0 2-H 0 2 0
  | 2 => H 0 1 2-H 0 2 1
  | 3 => H 1 0 1-H 1 1 0
  | 4 => H 1 0 2-H 1 2 0
  | 5 => H 1 1 2-H 1 2 1
  | 6 => H 2 0 1-H 2 1 0
  | 7 => H 2 0 2-H 2 2 0
  | 8 => H 2 1 2-H 2 2 1
  | 9 => A 1 1
  | 10 => A 2 2
  | 11 => V*H 1 1 1+U*H 2 2 2
  | 12 => -H 0 0 1+V*H 1 0 1+(V-1)*H 2 0 1
  | 13 => -H 0 0 2+(U-1)*H 1 0 2+U*H 2 0 2
  | 14 => H 0 1 2+V*H 1 1 2+U*H 2 1 2
  | 15 => G 0 0 1-G 0 1 0
  | 16 => G 0 0 2-G 0 2 0
  | 17 => G 0 1 2-G 0 2 1
  | 18 => G 1 0 1-G 1 1 0
  | 19 => G 1 0 2-G 1 2 0
  | 20 => G 1 1 2-G 1 2 1
  | 21 => G 2 0 1-G 2 1 0
  | 22 => G 2 0 2-G 2 2 0
  | 23 => G 2 1 2-G 2 2 1
  | 24 => A 0 1+C 0 1-2*(X+Y+Z)
  | 25 => A 1 1+C 1 1
  | 26 => A 2 1-C 2 1
  | 27 => A 1 1+A 2 1-C 1 1-C 2 1
  | 28 => A 0 2+C 0 2-2*(X+Y+Z)
  | 29 => A 1 2-C 1 2
  | 30 => A 2 2+C 2 2
  | 31 => A 1 2+A 2 2-C 1 2-C 2 2
  | 32 => A 0 3+C 0 3-2*(X+Y+Z)
  | 33 => A 1 3-C 1 3
  | 34 => A 2 3-C 2 3
  | 35 => A 1 3+A 2 3+C 1 3+C 2 3
  | 36 => H 0 0 1-D 1 1
  | 37 => V*H 1 0 1-D 0 1
  | 38 => H 2 0 1+D 1 1+D 2 1
  | 39 => V*(H 1 0 1+H 2 0 1)+D 2 1
  | 40 => H 0 0 2-D 2 2
  | 41 => U*H 2 0 2-D 0 2
  | 42 => H 1 0 2+D 1 2+D 2 2
  | 43 => U*(H 1 0 2+H 2 0 2)+D 1 2
  | 44 => -H 0 1 2-D 1 3-D 2 3
  | 45 => -U*V*(H 1 1 2+H 2 1 2)-D 0 3
  | 46 => V*H 1 1 2-D 2 3
  | 47 => U*H 2 1 2-D 1 3
  | _ => 0

-- Factored polynomial certificate, verified in an arbitrary commutative ring.
-- Note that no determinant or finite-field enumeration occurs.
theorem identity {K : Type} [CommRing K]
    (U V p q t R L X Y Z k : K) (M N : Mat3 K)
    (hX : X=(U-1)*p-1) (hY : Y=(V-1)*q+1) (hZ : Z=(V-U)*t) (hk : k=X+Y+Z) :
    let E := eqn U V p q t R L X Y Z M N
    let w := U-V
    let d := X-Y+t+1
    let r := w*d-k-1
    (-2*(d+w)*(E 0+V*E 3+E 12) -2*(d-w)*(E 1+U*E 7+E 13)
    -2*(V*d-U*w+1)*E 4 -2*(U*d+V*w+1)*E 6
    -2*(k+w*d-1)*E 9 +2*r*E 10
    +4*(r+2)*E 18 +4*r*E 21 -2*(E 24+E 28)
    +2*(k-1)*E 25 -2*(k+1)*E 29
    +((w+1)*d+U+V-1)*E 27 +((1-w)*d+2*k+U+V+1)*E 31
    +4*d*(E 37+E 41) +2*((U+V-1)*d-w+1)*E 38 +4*w*E 39
    +2*((U+V-1)*d+w+1)*E 42 -4*w*E 43) = (8*k + (4*(d+1)*(N 2 0+N 2 1)+2*(d-w)*(M 1 0-M 2 0))*(U*R-X)
        + (4*(d+1)*(N 1 0+N 1 1)+2*(d+w)*(M 0 0-M 2 0))*(V*L-Y)) := by
  subst X
  subst Y
  subst Z
  subst k
  simp [eqn, cross, mat3, mul, transpose, qa, qc, dc]
  grind (ringSteps := 1000000)

private theorem twice_zero {K : Type} [Field K] (h2 : (2:K)≠0)
    (x : K) (hx : 2*x=0) : x=0 := by
  have hi := Field.mul_inv_cancel h2
  grind

private theorem eight_cancel {K : Type} [Field K] (h2 : (2:K)≠0)
    (k : K) (hk : k≠0) (hz : 8*k=0) : False := by
  have hi := Field.mul_inv_cancel h2
  have h8 : (8:K) * (2:K)⁻¹ * (2:K)⁻¹ * (2:K)⁻¹ = 1 := by grind
  have hzero : k=0 := by grind
  exact hk hzero

-- Actual symmetry and transport rows imply the redundant A-side relations.
theorem transport_redundancy {K : Type} [CommRing K]
    (U V p q t R L X Y Z : K) (M N : Mat3 K) :
    let E := eqn U V p q t R L X Y Z M N
    2*E 9=E 25+E 27-E 26 ∧ 2*E 10=E 30+E 31-E 29 ∧
      E 12=E 39-E 38-E 36 ∧ E 13=E 43-E 42-E 40 := by
  simp [eqn, cross, mat3, mul, transpose, qa, qc, dc]
  constructor <;> try grind
  all_goals constructor <;> try grind
  all_goals constructor <;> grind

-- The hypotheses are only the symmetry and Q/D transport equations.
-- Thus even allowing M,N to be unrelated does not help the special frame.
theorem impossible {K : Type} [Field K] (h2 : (2:K)≠0)
    (U V p q t R L X Y Z k : K) (M N : Mat3 K)
    (hX : X=(U-1)*p-1) (hY : Y=(V-1)*q+1) (hZ : Z=(V-U)*t) (hk : k=X+Y+Z)
    (hR : U*R=X) (hL : V*L=Y) (hk0 : k≠0)
    (hs : ∀ i : Nat, i<48 → (i<9 ∨ 15≤i) → eqn U V p q t R L X Y Z M N i=0) : False := by
  let E := eqn U V p q t R L X Y Z M N
  have he (i : Nat) (h1 : i<48) (h2a : i<9 ∨ 15≤i) : E i=0 := hs i h1 h2a
  have hred := transport_redundancy U V p q t R L X Y Z M N
  change 2*E 9=E 25+E 27-E 26 ∧ 2*E 10=E 30+E 31-E 29 ∧ E 12=E 39-E 38-E 36 ∧ E 13=E 43-E 42-E 40 at hred
  have e9 : E 9=0 := by
    have h := hred.1
    rw [he 25 (by decide) (by decide), he 27 (by decide) (by decide), he 26 (by decide) (by decide)] at h
    apply twice_zero h2
    grind
  have e10 : E 10=0 := by
    have h := hred.2.1
    rw [he 30 (by decide) (by decide), he 31 (by decide) (by decide), he 29 (by decide) (by decide)] at h
    apply twice_zero h2
    grind
  have e12 : E 12=0 := by
    have h := hred.2.2.1
    rw [he 39 (by decide) (by decide), he 38 (by decide) (by decide), he 36 (by decide) (by decide)] at h
    grind
  have e13 : E 13=0 := by
    have h := hred.2.2.2
    rw [he 43 (by decide) (by decide), he 42 (by decide) (by decide), he 40 (by decide) (by decide)] at h
    grind
  have h := identity U V p q t R L X Y Z k M N hX hY hZ hk
  change (let w := U-V; let d := X-Y+t+1; let r := w*d-k-1;
    -2*(d+w)*(E 0+V*E 3+E 12) -2*(d-w)*(E 1+U*E 7+E 13)
    -2*(V*d-U*w+1)*E 4 -2*(U*d+V*w+1)*E 6
    -2*(k+w*d-1)*E 9 +2*r*E 10
    +4*(r+2)*E 18 +4*r*E 21 -2*(E 24+E 28)
    +2*(k-1)*E 25 -2*(k+1)*E 29
    +((w+1)*d+U+V-1)*E 27 +((1-w)*d+2*k+U+V+1)*E 31
    +4*d*(E 37+E 41) +2*((U+V-1)*d-w+1)*E 38 +4*w*E 39
    +2*((U+V-1)*d+w+1)*E 42 -4*w*E 43 =
    8*k + (4*(d+1)*(N 2 0+N 2 1)+2*(d-w)*(M 1 0-M 2 0))*(U*R-X)
        + (4*(d+1)*(N 1 0+N 1 1)+2*(d+w)*(M 0 0-M 2 0))*(V*L-Y)) at h
  dsimp only at h
  rw [e9,e10,e12,e13,he 0 (by decide) (by decide),he 1 (by decide) (by decide),
    he 3 (by decide) (by decide),he 4 (by decide) (by decide),he 6 (by decide) (by decide),
    he 7 (by decide) (by decide),he 18 (by decide) (by decide),he 21 (by decide) (by decide),
    he 24 (by decide) (by decide),he 25 (by decide) (by decide),he 27 (by decide) (by decide),
    he 28 (by decide) (by decide),he 29 (by decide) (by decide),he 31 (by decide) (by decide),
    he 37 (by decide) (by decide),he 38 (by decide) (by decide),he 39 (by decide) (by decide),
    he 41 (by decide) (by decide),he 42 (by decide) (by decide),he 43 (by decide) (by decide),hR,hL] at h
  have hz : 8*k=0 := by grind
  exact eight_cancel h2 k hk0 hz

#print axioms identity
#print axioms transport_redundancy
#print axioms impossible
end MixedJoint3
