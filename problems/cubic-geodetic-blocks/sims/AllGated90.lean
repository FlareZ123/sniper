import Std
namespace AllGated90

def crossDist (h a n : Nat) : Nat := min (n+a) (2*h-n+(3-a))

theorem adjacent_reflected_rectangle (h : Nat) (hh : h >= 2) :
    crossDist h 1 (h-1) = h ∧ crossDist h 1 h = h+1 ∧
      crossDist h 1 (h+1) = h+1 := by
  unfold crossDist
  omega

theorem nonadditive_rectangle (h : Nat) : h+(h+1) ≠ (h+1)+(h+1) := by omega

def cdist (i j : Nat) : Nat := min ((i+5-j)%5) ((j+5-i)%5)

-- The two endpoint cycles have complementary cyclic distance metrics.
-- No one matched-port map can reverse both metrics.
theorem no_common_antimatching (f : Fin 5 → Fin 5)
    (ha : ∀ i j, i ≠ j → cdist (f i).val (f j).val + cdist i.val j.val = 3)
    (hb : ∀ i j, i ≠ j → cdist (f i).val (f j).val +
      cdist ((2*i.val)%5) ((2*j.val)%5) = 3) : False := by
  let i : Fin 5 := 0
  let j : Fin 5 := 1
  have hn : i ≠ j := by decide
  have a := ha i j hn
  have b := hb i j hn
  have h1 : cdist i.val j.val = 1 := by decide
  have h2 : cdist ((2*i.val)%5) ((2*j.val)%5) = 2 := by decide
  rw [h1] at a
  rw [h2] at b
  omega

-- A permutation cannot be constant, even without specifying the geometry.
theorem injective_not_const (f : Fin 5 → Fin 5) (v : Fin 5)
    (hf : ∀ i j, f i = f j → i=j) (hc : ∀ i, f i=v) : False := by
  have h : (0 : Fin 5) = (1 : Fin 5) := hf 0 1 ((hc 0).trans (hc 1).symm)
  exact (by decide : (0 : Fin 5) ≠ 1) h

#print axioms adjacent_reflected_rectangle
#print axioms nonadditive_rectangle
#print axioms no_common_antimatching
#print axioms injective_not_const
end AllGated90
