import Std

namespace StableMask51

/-- The suffix displacement update when a new maximal pair is inserted. -/
def shift : List (Nat × Bool) → List Nat
  | [] => []
  | (x,b)::xs => (x + (if b then 2 else 0)) :: shift xs

def disps (s : List (Nat × Bool)) : List Nat := s.map Prod.fst

/-- Prepending a new maximal pair separates any two unequal stable states
with the same displacement word. -/
theorem front_injective (s t : List (Nat × Bool))
    (hd : disps s = disps t) (hf : shift s = shift t) : s = t := by
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons b bs => simp [disps] at hd
  | cons a as ih =>
    cases t with
    | nil => simp [disps] at hd
    | cons b bs =>
      obtain ⟨x,u⟩ := a
      obtain ⟨y,v⟩ := b
      simp [disps] at hd
      simp [shift] at hf
      obtain ⟨hxy,ht⟩ := hd
      obtain ⟨huv,htf⟩ := hf
      have hb : u = v := by
        subst y
        cases u <;> cases v <;> simp_all
      have hh : as = bs := ih bs ht htf
      simp_all

/-- Erase the first high marker, if any. -/
def eraseFirst : List Bool → List Bool
  | [] => []
  | true::xs => false::xs
  | false::xs => false::eraseFirst xs

/-- Append a maximal pair, promoting the first previously high car to low. -/
def appendMask (h : List Bool) : List Bool := eraseFirst (h ++ [true,true])

/-- High position list. -/
def positions : Nat → List Bool → List Nat
  | _, [] => []
  | i, true::xs => i :: positions (i+1) xs
  | i, false::xs => positions (i+1) xs

theorem positions_erase (i : Nat) (h : List Bool) :
    positions i (eraseFirst h) = (positions i h).drop 1 := by
  induction h generalizing i with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [eraseFirst,positions,ih]

theorem positions_append (i : Nat) (h k : List Bool) :
    positions i (h++k) = positions i h ++ positions (i+h.length) k := by
  induction h generalizing i with
  | nil => simp [positions]
  | cons b bs ih =>
    cases b <;> simp [positions,ih,Nat.add_comm,Nat.add_left_comm]

theorem append_positions (i : Nat) (h : List Bool) (hne : positions i h ≠ []) :
    positions i (appendMask h) = (positions i h).drop 1 ++ [i+h.length,i+h.length+1] := by
  rw [appendMask, positions_erase, positions_append]
  cases hs : positions i h with
  | nil => contradiction
  | cons a as =>
    simp [positions]

/-- All current high ranks r have displacement d at least r;
    equality characterizes the maximum preference. -/
theorem high_marker (m r a : Nat) (ha : a ≤ m) :
    r ≤ m+r-a ∧ (m+r-a = r ↔ a=m) := by omega

/-- Suffix update is independent of the erased high marker before the gap. -/
theorem same_suffix (x y : List (Nat × Bool)) (p : Nat)
    (hd : disps x = disps y) (hs : x.drop p = y.drop p) (H : Nat) :
    (disps x).take p ++ [H,H+1] ++ shift (x.drop p) =
    (disps y).take p ++ [H,H+1] ++ shift (y.drop p) := by rw [hd,hs]

end StableMask51

#print axioms StableMask51.front_injective
#print axioms StableMask51.positions_erase
#print axioms StableMask51.positions_append
#print axioms StableMask51.append_positions
#print axioms StableMask51.high_marker
#print axioms StableMask51.same_suffix
