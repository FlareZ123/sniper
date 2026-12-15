import Std

set_option warningAsError true

namespace AffineEven132

-- A finite collection closed under a fixed-point-free operation of order three
-- is a disjoint union of literal three-cycles. No linearity assumption.
theorem cycle3_count (f : Nat → Nat) (l : List Nat)
    (nd : l.Nodup)
    (cl : ∀ x ∈ l, f x ∈ l)
    (cy : ∀ x ∈ l, f (f (f x)) = x)
    (nf : ∀ x ∈ l, f x ≠ x) : l.length % 3 = 0 := by
  induction hn : l.length using Nat.strongRecOn generalizing l with
  | ind n ih =>
    cases l with
    | nil => simp at hn; omega
    | cons a t =>
      let b := f a
      let c := f b
      have ha : a ∈ a :: t := by simp
      have hb : b ∈ a :: t := cl a ha
      have hc : c ∈ a :: t := cl b hb
      have hfa : f a = b := rfl
      have hfb : f b = c := rfl
      have hfc : f c = a := cy a ha
      have hba : b ≠ a := nf a ha
      have hcb : c ≠ b := nf b hb
      have hca : c ≠ a := by
        intro h
        have : f c = b := by rw [h, hfa]
        exact hba (this.symm.trans hfc)
      let u := ((a :: t).erase a).erase b |>.erase c
      have nda := nd.erase a
      have ndb := nda.erase b
      have ndu : u.Nodup := ndb.erase c
      have hbm : b ∈ (a :: t).erase a := (List.mem_erase_of_ne hba).2 hb
      have hcm : c ∈ ((a :: t).erase a).erase b :=
        (List.mem_erase_of_ne hcb).2 ((List.mem_erase_of_ne hca).2 hc)
      have len : u.length = (a :: t).length - 3 := by
        dsimp [u]
        rw [List.length_erase_of_mem hcm, List.length_erase_of_mem hbm, List.length_erase_of_mem ha]
        simp only [List.length_cons]
        omega
      have hlen : 3 ≤ (a :: t).length := by
        have h1 := List.length_erase_of_mem ha
        have h2 := List.length_erase_of_mem hbm
        have h3 := List.length_pos_iff.mpr (List.ne_nil_of_mem hcm)
        simp only [List.length_cons] at h1 h2 h3 ⊢
        omega
      have memu : ∀ x, x ∈ u ↔ x ∈ a :: t ∧ x ≠ a ∧ x ≠ b ∧ x ≠ c := by
        intro x
        dsimp [u]
        rw [ndb.mem_erase_iff, nda.mem_erase_iff, nd.mem_erase_iff]
        constructor
        · rintro ⟨hc', hb', ha', hx⟩
          exact ⟨hx, ha', hb', hc'⟩
        · rintro ⟨hx, ha', hb', hc'⟩
          exact ⟨hc', hb', ha', hx⟩
      have clu : ∀ x ∈ u, f x ∈ u := by
        intro x hx
        obtain ⟨hx', hxa, hxb, hxc⟩ := (memu x).1 hx
        have hfx := cl x hx'
        have hcy := cy x hx'
        refine (memu (f x)).2 ⟨hfx, ?_, ?_, ?_⟩
        · intro e
          apply hxc
          calc
            x = f (f (f x)) := hcy.symm
            _ = c := by rw [e, hfa, hfb]
        · intro e
          apply hxa
          calc
            x = f (f (f x)) := hcy.symm
            _ = a := by rw [e, hfb, hfc]
        · intro e
          apply hxb
          calc
            x = f (f (f x)) := hcy.symm
            _ = b := by rw [e, hfc, hfa]
      have cyu : ∀ x ∈ u, f (f (f x)) = x := fun x hx => cy x ((memu x).1 hx).1
      have nfu : ∀ x ∈ u, f x ≠ x := fun x hx => nf x ((memu x).1 hx).1
      have hlt : u.length < n := by omega
      have hu := ih u.length hlt u ndu clu cyu nfu rfl
      omega

-- Odd binary dimension has one nonzero vector modulo three.
theorem pow_two_odd_mod (j : Nat) : 2^(2*j+1) % 3 = 2 := by
  induction j with
  | zero => decide
  | succ j ih =>
    have h : 2*(j+1)+1 = (2*j+1)+2 := by omega
    rw [h, Nat.pow_add, Nat.mul_mod, ih]

theorem odd_binary_no_cycle_partition (j : Nat) (f : Nat → Nat)
    (cl : ∀ x, x ∈ (List.range (2^(2*j+1))).erase 0 →
       f x ∈ (List.range (2^(2*j+1))).erase 0)
    (cy : ∀ x, x ∈ (List.range (2^(2*j+1))).erase 0 → f (f (f x)) = x)
    (nf : ∀ x, x ∈ (List.range (2^(2*j+1))).erase 0 → f x ≠ x) : False := by
  have h := cycle3_count f ((List.range (2^(2*j+1))).erase 0)
      (List.nodup_range.erase 0) cl cy nf
  have hp : 0 < 2^(2*j+1) := Nat.pow_pos (by decide)
  have hm : 0 ∈ List.range (2^(2*j+1)) := List.mem_range.mpr hp
  rw [List.length_erase_of_mem hm, List.length_range] at h
  have hpow := pow_two_odd_mod j
  omega

-- Literal nonlinear complete mapping for the dimension-six construction.
def baseT (x : Nat) : Nat :=
  ([12,22,6,19,27,11,30,1,3,20,9,17,25,4,28,14,
    26,5,29,8,10,16,7,23,31,0,24,13,15,21,2,18] : List Nat)[x]!

def baseS (x : Nat) : Nat := x ^^^ baseT x

def base_domain := List.range 32

theorem baseT_complete :
    (base_domain.map baseT).Nodup ∧
    (base_domain.map baseS).Nodup ∧
    (base_domain.map baseT).all (· < 32) = true ∧
    (base_domain.map baseS).all (· < 32) = true := by decide

def pairTag (x y : Nat) : Nat :=
  let u := x ^^^ y
  let v := baseT x ^^^ baseT y
  (if baseT (x ^^^ v) = (baseT y ^^^ u) then 1 else 0) +
  (if baseT (y ^^^ v) = (baseT x ^^^ u) then 1 else 0)

def basePairs : List (Nat × Nat) :=
  base_domain.flatMap fun x => (base_domain.filter (x < ·)).map fun y => (x,y)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem base_pair_histogram :
    basePairs.length = 496 ∧
    (basePairs.filter (fun p => pairTag p.1 p.2 == 0)).length = 280 ∧
    (basePairs.filter (fun p => pairTag p.1 p.2 == 1)).length = 168 ∧
    (basePairs.filter (fun p => pairTag p.1 p.2 == 2)).length = 48 := by decide

#print axioms baseT_complete
#print axioms base_pair_histogram
#print axioms cycle3_count
#print axioms pow_two_odd_mod
#print axioms odd_binary_no_cycle_partition
end AffineEven132
