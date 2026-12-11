import TangentSeven33

namespace TangentSix33

def scaled (a b c d e f : Nat) : Nat :=
  1110417*a+1224531*b+1317624*c+1706922*d+2235255*e+4172476*f
def base (a b c d e f : Nat) : Nat :=
  11*a+9*b+8*c+6*d+5*e+4*f
def length (a b c d e f : Nat) : Nat := a+b+c+d+e+f

-- Modular separation proves that all target multiplicities are the stated multiples.
theorem factorization_divisibility (a b c d e f : Nat) (he : scaled a b c d e f = 78233925) :
    31 ∣ a ∧ 23 ∣ b ∧ 19 ∣ c ∧ 11 ∣ d ∧ 7 ∣ e ∧ 3 ∣ f := by
  have h0 : 31 ∣ a := by
    have ht : 31 ∣ scaled a b c d e f := by rw [he]; decide
    have hr : 31 ∣ 1224531*b + 1317624*c + 1706922*d + 2235255*e + 4172476*f := by
      exact (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (by decide : 31 ∣ 1224531) b) (Nat.dvd_mul_right_of_dvd (by decide : 31 ∣ 1317624) c)) (Nat.dvd_mul_right_of_dvd (by decide : 31 ∣ 1706922) d)) (Nat.dvd_mul_right_of_dvd (by decide : 31 ∣ 2235255) e)) (Nat.dvd_mul_right_of_dvd (by decide : 31 ∣ 4172476) f))
    have hd := Nat.dvd_sub ht hr
    have hdiff : scaled a b c d e f - (1224531*b + 1317624*c + 1706922*d + 2235255*e + 4172476*f) = 1110417*a := by unfold scaled; omega
    rw [hdiff] at hd
    exact (by decide : Nat.Coprime 31 1110417).dvd_of_dvd_mul_left hd
  have h1 : 23 ∣ b := by
    have ht : 23 ∣ scaled a b c d e f := by rw [he]; decide
    have hr : 23 ∣ 1110417*a + 1317624*c + 1706922*d + 2235255*e + 4172476*f := by
      exact (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (by decide : 23 ∣ 1110417) a) (Nat.dvd_mul_right_of_dvd (by decide : 23 ∣ 1317624) c)) (Nat.dvd_mul_right_of_dvd (by decide : 23 ∣ 1706922) d)) (Nat.dvd_mul_right_of_dvd (by decide : 23 ∣ 2235255) e)) (Nat.dvd_mul_right_of_dvd (by decide : 23 ∣ 4172476) f))
    have hd := Nat.dvd_sub ht hr
    have hdiff : scaled a b c d e f - (1110417*a + 1317624*c + 1706922*d + 2235255*e + 4172476*f) = 1224531*b := by unfold scaled; omega
    rw [hdiff] at hd
    exact (by decide : Nat.Coprime 23 1224531).dvd_of_dvd_mul_left hd
  have h2 : 19 ∣ c := by
    have ht : 19 ∣ scaled a b c d e f := by rw [he]; decide
    have hr : 19 ∣ 1110417*a + 1224531*b + 1706922*d + 2235255*e + 4172476*f := by
      exact (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (by decide : 19 ∣ 1110417) a) (Nat.dvd_mul_right_of_dvd (by decide : 19 ∣ 1224531) b)) (Nat.dvd_mul_right_of_dvd (by decide : 19 ∣ 1706922) d)) (Nat.dvd_mul_right_of_dvd (by decide : 19 ∣ 2235255) e)) (Nat.dvd_mul_right_of_dvd (by decide : 19 ∣ 4172476) f))
    have hd := Nat.dvd_sub ht hr
    have hdiff : scaled a b c d e f - (1110417*a + 1224531*b + 1706922*d + 2235255*e + 4172476*f) = 1317624*c := by unfold scaled; omega
    rw [hdiff] at hd
    exact (by decide : Nat.Coprime 19 1317624).dvd_of_dvd_mul_left hd
  have h3 : 11 ∣ d := by
    have ht : 11 ∣ scaled a b c d e f := by rw [he]; decide
    have hr : 11 ∣ 1110417*a + 1224531*b + 1317624*c + 2235255*e + 4172476*f := by
      exact (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (by decide : 11 ∣ 1110417) a) (Nat.dvd_mul_right_of_dvd (by decide : 11 ∣ 1224531) b)) (Nat.dvd_mul_right_of_dvd (by decide : 11 ∣ 1317624) c)) (Nat.dvd_mul_right_of_dvd (by decide : 11 ∣ 2235255) e)) (Nat.dvd_mul_right_of_dvd (by decide : 11 ∣ 4172476) f))
    have hd := Nat.dvd_sub ht hr
    have hdiff : scaled a b c d e f - (1110417*a + 1224531*b + 1317624*c + 2235255*e + 4172476*f) = 1706922*d := by unfold scaled; omega
    rw [hdiff] at hd
    exact (by decide : Nat.Coprime 11 1706922).dvd_of_dvd_mul_left hd
  have h4 : 7 ∣ e := by
    have ht : 7 ∣ scaled a b c d e f := by rw [he]; decide
    have hr : 7 ∣ 1110417*a + 1224531*b + 1317624*c + 1706922*d + 4172476*f := by
      exact (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (by decide : 7 ∣ 1110417) a) (Nat.dvd_mul_right_of_dvd (by decide : 7 ∣ 1224531) b)) (Nat.dvd_mul_right_of_dvd (by decide : 7 ∣ 1317624) c)) (Nat.dvd_mul_right_of_dvd (by decide : 7 ∣ 1706922) d)) (Nat.dvd_mul_right_of_dvd (by decide : 7 ∣ 4172476) f))
    have hd := Nat.dvd_sub ht hr
    have hdiff : scaled a b c d e f - (1110417*a + 1224531*b + 1317624*c + 1706922*d + 4172476*f) = 2235255*e := by unfold scaled; omega
    rw [hdiff] at hd
    exact (by decide : Nat.Coprime 7 2235255).dvd_of_dvd_mul_left hd
  have h5 : 3 ∣ f := by
    have ht : 3 ∣ scaled a b c d e f := by rw [he]; decide
    have hr : 3 ∣ 1110417*a + 1224531*b + 1317624*c + 1706922*d + 2235255*e := by
      exact (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (by decide : 3 ∣ 1110417) a) (Nat.dvd_mul_right_of_dvd (by decide : 3 ∣ 1224531) b)) (Nat.dvd_mul_right_of_dvd (by decide : 3 ∣ 1317624) c)) (Nat.dvd_mul_right_of_dvd (by decide : 3 ∣ 1706922) d)) (Nat.dvd_mul_right_of_dvd (by decide : 3 ∣ 2235255) e))
    have hd := Nat.dvd_sub ht hr
    have hdiff : scaled a b c d e f - (1110417*a + 1224531*b + 1317624*c + 1706922*d + 2235255*e) = 4172476*f := by unfold scaled; omega
    rw [hdiff] at hd
    exact (by decide : Nat.Coprime 3 4172476).dvd_of_dvd_mul_left hd
  exact ⟨h0,h1,h2,h3,h4,h5⟩

-- Both directions of the exact scaled fiber and reversed-length equation.
theorem fiber_forward (a b c d e f : Nat) (he : scaled a b c d e f = 78233925) :
  ∃ A B C D E F : Nat, a=31*A ∧ b=23*B ∧ c=19*C ∧ d=11*D ∧ e=7*E ∧ f=3*F ∧
    base A B C D E F = 25 ∧ length a b c d e f + 13*length A B C D E F = 100 := by
  rcases factorization_divisibility a b c d e f he with ⟨⟨A,hA⟩,⟨B,hB⟩,⟨C,hC⟩,⟨D,hD⟩,⟨E,hE⟩,⟨F,hF⟩⟩
  refine ⟨A,B,C,D,E,F,hA,hB,hC,hD,hE,hF,?_,?_⟩
  · unfold scaled at he
    rw [hA,hB,hC,hD,hE,hF] at he
    unfold base
    omega
  · unfold scaled at he
    rw [hA,hB,hC,hD,hE,hF] at he
    rw [hA,hB,hC,hD,hE,hF]
    unfold length
    omega

theorem fiber_backward (A B C D E F : Nat) (he : base A B C D E F = 25) :
    scaled (31*A) (23*B) (19*C) (11*D) (7*E) (3*F) = 78233925 ∧
    length (31*A) (23*B) (19*C) (11*D) (7*E) (3*F) + 13*length A B C D E F = 100 := by
  unfold base at he
  constructor
  · unfold scaled
    omega
  · unfold length
    omega

theorem level_threshold (A B C D E F l : Nat) (he : base A B C D E F = 25)
    (hl : l+13*length A B C D E F = 100) :
    (48 ≤ l ↔ length A B C D E F ≤ 4) ∧
    (49 ≤ l ↔ length A B C D E F = 3) := by
  unfold base at he
  unfold length at *
  omega

-- Every base factorization of length three or four can be sorted into
-- one of these tuples.  Each tuple index selects a literal positive weight.
def baseWeights : Array Nat := #[11,9,8,6,5,4]
def w (i : Fin 6) : Nat := baseWeights[i.val]!
def triples : List (Nat × Nat × Nat) := [(0,1,4),(0,2,3),(1,2,2)]
def quads : List (Nat × Nat × Nat × Nat) :=
  [(0,3,5,5),(0,4,4,5),(1,2,5,5),(1,3,3,5),(1,3,4,4),(2,2,4,5),(2,3,3,4)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem exact_sorted_triples : ∀ a b c : Fin 6,
    (a.val ≤ b.val ∧ b.val ≤ c.val ∧ w a+w b+w c=25) ↔
    (a.val,b.val,c.val) ∈ triples := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem exact_sorted_quads : ∀ a b c d : Fin 6,
    (a.val ≤ b.val ∧ b.val ≤ c.val ∧ c.val ≤ d.val ∧ w a+w b+w c+w d=25) ↔
    (a.val,b.val,c.val,d.val) ∈ quads := by decide

def support3 (a : Nat × Nat × Nat) : Nat :=
  (1 <<< a.1) ||| (1 <<< a.2.1) ||| (1 <<< a.2.2)
def K : Nat → Bool := fun a => TangentSeven33.face
  (triples.map support3 ++ quads.map TangentSeven33.support ++ triples.map (fun x => support3 x + 64)) a

theorem exact_filtered_complex : ∀ a : Fin 128, K a.val = TangentSeven33.initial a.val := by decide

theorem gcd_generators : Nat.gcd 1110417 (Nat.gcd 1224531 (Nat.gcd 1317624 (Nat.gcd 1706922 (Nat.gcd 2235255 4172476)))) = 1 := by decide

-- Exact numerical check of the pairwise modular minimality certificate.
def generators : Array Nat := #[1110417,1224531,1317624,1706922,2235255,4172476]
def mods : Array Nat := #[31,23,19,11,7,3]
theorem minimality_modular : ∀ i j : Fin 6,
    (i=j → generators[i.val]! % mods[j.val]! ≠ 0) ∧
    (i≠j → generators[i.val]! % mods[j.val]! = 0) := by decide

#print axioms factorization_divisibility
#print axioms fiber_forward
#print axioms fiber_backward
#print axioms level_threshold
#print axioms exact_sorted_triples
#print axioms exact_sorted_quads
#print axioms exact_filtered_complex
#print axioms gcd_generators
#print axioms minimality_modular
end TangentSix33
