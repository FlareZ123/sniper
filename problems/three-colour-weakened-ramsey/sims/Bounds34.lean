import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace AntiRamsey34

def hasClique (r : Nat → Nat → Bool) : Nat → List Nat → Bool
  | 0, _ => true
  | k+1, xs => xs.any fun x => hasClique r k (xs.filter fun y => decide (x < y) && r x y)

theorem hasClique_complete (r : Nat → Nat → Bool) (ys xs : List Nat)
    (hsub : ∀ x ∈ ys, x ∈ xs)
    (hp : ys.Pairwise fun a b => a < b ∧ r a b = true) :
    hasClique r ys.length xs = true := by
  induction ys generalizing xs with
  | nil => rfl
  | cons y ys ih =>
    rw [List.pairwise_cons] at hp
    simp only [List.length_cons, hasClique, List.any_eq_true]
    refine ⟨y, hsub y (by simp), ?_⟩
    apply ih
    · intro x hx
      rw [List.mem_filter]
      exact ⟨hsub x (by simp [hx]), by simp [hp.1 x hx]⟩
    · exact hp.2

def cyclicDistance (n a b : Nat) : Nat :=
  let d := max a b - min a b
  min d (n-d)

def colour (n : Nat) (d0 d1 : List Nat) (a b : Nat) : Nat :=
  if d0.contains (cyclicDistance n a b) then 0
  else if d1.contains (cyclicDistance n a b) then 1 else 2

def misses (f : Nat → Nat → Nat) (c a b : Nat) : Bool := decide (f a b ≠ c)

def validColour (n k : Nat) (f : Nat → Nat → Nat) : Prop :=
  ∀ ys : List Nat, ys.length = k → (∀ x ∈ ys, x < n) → ys.Pairwise (· < ·) →
  ∀ c : Nat, c < 3 → ¬ ys.Pairwise (fun a b => f a b ≠ c)

def valid (n k : Nat) (d0 d1 : List Nat) : Prop := validColour n k (colour n d0 d1)

theorem pairwiseCombine (f : Nat → Nat → Nat) (c : Nat) (zs : List Nat)
    (h1 : zs.Pairwise (· < ·)) (h2 : zs.Pairwise fun a b => f a b ≠ c) :
    zs.Pairwise (fun a b => a < b ∧ misses f c a b = true) := by
  induction zs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    rw [List.pairwise_cons] at h1 h2 ⊢
    exact ⟨fun y hy => ⟨h1.1 y hy, by simp [misses, h2.1 y hy]⟩, ih h1.2 h2.2⟩

theorem fromChecks (n k : Nat) (f : Nat → Nat → Nat)
    (h0 : hasClique (misses f 0) k (List.range n) = false)
    (h1 : hasClique (misses f 1) k (List.range n) = false)
    (h2 : hasClique (misses f 2) k (List.range n) = false) :
    validColour n k f := by
  intro ys hl hb hs c hc hm
  have hp := pairwiseCombine f c ys hs hm
  have he := hasClique_complete (misses f c) ys (List.range n)
    (fun x hx => List.mem_range.mpr (hb x hx)) hp
  rw [hl] at he
  have hcases : c = 0 ∨ c = 1 ∨ c = 2 := by omega
  rcases hcases with h | h | h <;> subst c <;> simp_all

-- A difference colouring is translation invariant on sorted lists.
theorem shiftColour (n : Nat) (d0 d1 : List Nat) (a x y : Nat)
    (ha : a ≤ x) (hxy : x ≤ y) :
    colour n d0 d1 (x-a) (y-a) = colour n d0 d1 x y := by
  have h : x-a ≤ y-a := by omega
  have hd : (y-a)-(x-a) = y-x := by omega
  simp [colour, cyclicDistance, Nat.max_eq_right h, Nat.min_eq_left h,
    Nat.max_eq_right hxy, Nat.min_eq_left hxy, hd]

def anchored (n : Nat) (f : Nat → Nat → Nat) (c : Nat) : List Nat :=
  (List.range n).filter (fun x => decide (0 < x) && misses f c 0 x)

theorem fromAnchored (n k : Nat) (d0 d1 : List Nat)
    (h0 : hasClique (misses (colour n d0 d1) 0) k (anchored n (colour n d0 d1) 0) = false)
    (h1 : hasClique (misses (colour n d0 d1) 1) k (anchored n (colour n d0 d1) 1) = false)
    (h2 : hasClique (misses (colour n d0 d1) 2) k (anchored n (colour n d0 d1) 2) = false) :
    valid n (k+1) d0 d1 := by
  intro ys hl hb hs c hc hm
  cases ys with
  | nil => simp at hl
  | cons a xs =>
    rw [List.pairwise_cons] at hs hm
    let zs := xs.map (fun x => x-a)
    have hlen : zs.length = k := by simp [zs] at *; omega
    have hmem : ∀ x ∈ zs, x ∈ anchored n (colour n d0 d1) c := by
      intro x hx
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      have hylt := hs.1 y hy
      have hyn := hb y (by simp [hy])
      have hmiss := hm.1 y hy
      have hshift := shiftColour n d0 d1 a a y (by omega) (by omega)
      simp only [Nat.sub_self] at hshift
      simp [anchored, List.mem_filter, List.mem_range, misses, hshift, hmiss]
      omega
    have hpair : zs.Pairwise (fun x y => x < y ∧ misses (colour n d0 d1) c x y = true) := by
      rw [List.pairwise_map]
      have hcomb := pairwiseCombine (colour n d0 d1) c xs hs.2 hm.2
      apply hcomb.imp_of_mem
      intro x y hx hy hp
      have ha := hs.1 x hx
      have hd := shiftColour n d0 d1 a x y (by omega) (by omega)
      exact ⟨by omega, by simpa [misses,hd] using hp.2⟩
    have he := hasClique_complete (misses (colour n d0 d1) c) zs _ hmem hpair
    rw [hlen] at he
    have hcases : c = 0 ∨ c = 1 ∨ c = 2 := by omega
    rcases hcases with h | h | h <;> subst c <;> simp_all

theorem failure31 :
    [0,3,6,12,17,24].length = 6 ∧
    (∀ x ∈ [0,3,6,12,17,24], x < 31) ∧
    [0,3,6,12,17,24].Pairwise (· < ·) ∧
    [0,3,6,12,17,24].Pairwise (fun a b =>
      colour 31 [1,2,4,8,15] [] a b ≠ 0) := by decide

theorem construction26 : valid 26 6 [3,8,11,12] [2,7,9,10] := by
  apply fromAnchored <;> decide

theorem construction19 : valid 19 5 [1,7,8] [2,3,5] := by
  apply fromAnchored <;> decide


-- All edge colours are defined on an unordered pair by taking its smaller endpoint.
def rowColour (a0 a1 : Array Nat) (a b : Nat) : Nat :=
  let i := min a b
  let j := max a b
  if (a0[i]?.getD 0).testBit j then 0 else if (a1[i]?.getD 0).testBit j then 1 else 2

def witness29 : Nat → Nat → Nat := rowColour
  #[3936518, 2642181, 4371, 109511952, 4282828, 420774464, 103303344, 215229008, 16783391, 482607264, 42401800, 2744656, 8388887, 97552512, 36440146, 290596896, 32115736, 374440968, 411059881, 2181187, 285384865, 608323, 251896464, 168113800, 273785120, 79840328, 440541896, 348390048, 219578912]
  #[348217912, 302032104, 299632744, 407898311, 77766689, 113444887, 152446478, 304713738, 168813056, 1164609, 18928194, 508563500, 460737664, 437190995, 17929985, 10766226, 436233121, 137113968, 21672260, 365306244, 180378188, 226661520, 1841197, 87588917, 212620356, 269564322, 27789361, 20134216, 34158735]

theorem construction29 : validColour 29 6 witness29 := by
  apply fromChecks <;> decide

theorem construction51 : valid 51 7 [2,11,13,15,23,24,25] [3,5,7,8,9,12,16,17,22] := by
  apply fromAnchored <;> decide

#print axioms construction29
#print axioms construction51
#print axioms fromAnchored
#print axioms construction19
#print axioms hasClique_complete
#print axioms fromChecks
#print axioms failure31
#print axioms construction26
end AntiRamsey34
