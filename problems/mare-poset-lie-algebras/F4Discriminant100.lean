import Std

namespace F4Discriminant100

-- Folded E6 minuscule colors, (source,target), from the exact 27-point model.
def colors : List (List (Nat × Nat)) := [
  [(3,2),(5,4),(8,7),(9,7),(10,8),(10,9),(13,11),(14,12),(18,16),(19,17),(24,23),(26,25)],
  [(6,3),(7,4),(8,5),(11,0),(12,1),(20,5),(21,18),(22,19),(23,8),(23,20),(24,10),(25,15)],
  [(0,21),(1,22),(2,23),(3,24),(4,25),(5,26)],
  [(15,1),(16,2),(18,3),(21,6),(25,12),(26,14)]]
def perm : List Nat := [22,21,26,25,24,23,15,10,8,9,7,19,18,17,16,6,14,13,12,11,20,1,0,5,4,3,2]
def signs : List Int := [1,-1,1,-1,1,-1,1,-1,1,1,-1,-1,1,1,-1,1,-1,1,1,-1,1,-1,1,-1,1,-1,1]
def p (i : Nat) : Nat := perm[i]!
def s (i : Nat) : Int := signs[i]!
def t (i : Nat) : Int := if i=8 then -1 else if i=9 ∨ i=20 then 1 else 0
def verts := List.range 27

theorem signed_involution : verts.all (fun i =>
    p i < 27 && p (p i) == i && s (p i) == s i && (s i == 1 || s i == -1)) = true := by decide

theorem fixed_points : verts.filter (fun i => p i == i) = [8,9,20] := by decide

theorem fixed_signs : s 8 = 1 ∧ s 9 = 1 ∧ s 20 = 1 := by decide

theorem reversing_all_colors : colors.all (fun E => E.all (fun uv =>
    E.contains (p uv.2,p uv.1) && s uv.1 == -s uv.2)) = true := by decide

-- The t=(0,...,-1 at 8,1 at 9,1 at 20,...,0) line is trivial.
def incoming (E : List (Nat × Nat)) (i : Nat) : Int :=
  ((E.filter (fun e => e.2 == i)).map (fun e => t e.1)).sum
def outgoing (E : List (Nat × Nat)) (i : Nat) : Int :=
  ((E.filter (fun e => e.1 == i)).map (fun e => t e.2)).sum

theorem trivial_line : colors.all (fun E => verts.all (fun i =>
    incoming E i == 0 && outgoing E i == 0)) = true := by decide

theorem twelve_pairs : (verts.filter (fun i => i < p i)).length = 12 := by decide

theorem zero_plane_det : ((-1 : Int)^12)*(2*2-1*1) = 3 := by decide

-- Number-theoretic square-class obstruction.
theorem three_divides_square (a : Nat) (h : (a*a)%3 = 0) : a%3=0 := by
  rw [Nat.mul_mod] at h
  have ha : a%3<3 := Nat.mod_lt _ (by decide)
  have hc : a%3=0 ∨ a%3=1 ∨ a%3=2 := by omega
  rcases hc with h0|h1|h2
  · exact h0
  · simp [h1] at h
  · simp [h2] at h

theorem three_not_square_reduced (a b : Nat) (hc : Nat.Coprime a b) :
    a*a ≠ 3*(b*b) := by
  intro h
  have ha : a%3=0 := three_divides_square a (by rw [h]; omega)
  have da : 3 ∣ a := Nat.dvd_iff_mod_eq_zero.mpr ha
  obtain ⟨k,hk⟩ := da
  have hh : 3*(3*(k*k)) = 3*(b*b) := by
    rw [hk] at h
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have hb : b*b = 3*(k*k) := (Nat.mul_left_cancel (by decide : 0<3) hh).symm
  have db : 3 ∣ b := Nat.dvd_iff_mod_eq_zero.mpr (three_divides_square b (by rw [hb]; omega))
  have dg : 3 ∣ Nat.gcd a b := Nat.dvd_gcd (Nat.dvd_iff_mod_eq_zero.mpr ha) db
  change Nat.gcd a b = 1 at hc
  rw [hc] at dg
  omega

#print axioms signed_involution
#print axioms fixed_points
#print axioms fixed_signs
#print axioms reversing_all_colors
#print axioms trivial_line
#print axioms twelve_pairs
#print axioms zero_plane_det
#print axioms three_divides_square
#print axioms three_not_square_reduced
end F4Discriminant100
