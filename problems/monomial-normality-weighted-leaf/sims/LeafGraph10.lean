import Std

namespace LeafGraph10
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Mask := Fin 4096

def b (m : Mask) (i : Nat) : Nat := if m.val.testBit i then 1 else 0

def path (m : Mask) : Nat := b m 0 + b m 1 + b m 2 + b m 3 + b m 4 + b m 5

def pc (m : Mask) : Nat := b m 0 + b m 1 + b m 2 + b m 3 + b m 4

def bc (m : Mask) : Nat := b m 6 + b m 7 + b m 8 + b m 9 + b m 10

def flag (n : Nat) : Nat := if n=0 then 0 else 1

-- Path 0--1--2--3--4--5, cycle 6--7--8--9--10--6,
-- all path-cycle edges, fresh vertex 11 adjacent to 0 and 5.
def legal (m : Mask) : Prop :=
  b m 0+b m 1≤1 ∧ b m 1+b m 2≤1 ∧ b m 2+b m 3≤1 ∧
  b m 3+b m 4≤1 ∧ b m 4+b m 5≤1 ∧
  b m 6+b m 7≤1 ∧ b m 7+b m 8≤1 ∧ b m 8+b m 9≤1 ∧
  b m 9+b m 10≤1 ∧ b m 10+b m 6≤1 ∧
  (path m=0 ∨ bc m=0) ∧ b m 0+b m 11≤1 ∧ b m 5+b m 11≤1

instance (m : Mask) : Decidable (legal m) := by unfold legal; infer_instance

theorem b_le (m : Mask) (i : Nat) : b m i ≤ 1 := by unfold b; split <;> omega

theorem localBounds (m : Mask) (hl : legal m) (hs : b m 0=b m 5) :
    pc m ≤ 2*flag (pc m) ∧ bc m ≤ 2*flag (bc m) ∧
    flag (pc m)+flag (bc m)≤1 := by
  rcases hl with ⟨h01,h12,h23,h34,h45,h67,h78,h89,h910,h106,hjoin,_,_⟩
  have hpc : pc m ≤ 2 := by unfold pc; omega
  have hbc : bc m ≤ 2 := by unfold bc; omega
  refine ⟨?_,?_,?_⟩
  · unfold flag; split <;> omega
  · unfold flag; split <;> omega
  · rcases hjoin with h | h
    · have hzero : pc m=0 := by unfold path at h; unfold pc; omega
      simp [flag,hzero]; split <;> omega
    · simp [flag,h]; split <;> omega

def total (f : Mask → Nat) : List Mask → Nat
  | [] => 0
  | m::ms => f m + total f ms

theorem total_add (f g : Mask → Nat) (ms : List Mask) :
    total (fun m => f m+g m) ms=total f ms+total g ms := by
  induction ms with
  | nil => rfl
  | cons m ms ih => simp only [total,ih]; omega

theorem total_scale (a : Nat) (f : Mask → Nat) (ms : List Mask) :
    total (fun m => a*f m) ms=a*total f ms := by
  induction ms with
  | nil => simp [total]
  | cons m ms ih => simp [total,ih,Nat.mul_add]

theorem total_mono (f g : Mask → Nat) (ms : List Mask)
    (h : ∀ m ∈ ms, f m≤g m) : total f ms≤total g ms := by
  induction ms with
  | nil => simp [total]
  | cons m ms ih =>
    have hh := h m (by simp)
    have ht := ih (fun n hn => h n (by simp [hn]))
    simp only [total]; omega

theorem total_ones (ms : List Mask) : total (fun _ => 1) ms=ms.length := by
  induction ms with
  | nil => rfl
  | cons m ms ih => simp [total,ih]; omega

theorem full_of_total (f : Mask → Nat) (ms : List Mask)
    (h : ∀ m ∈ ms, f m≤1) (hs : ms.length≤total f ms) :
    ∀ m ∈ ms, f m=1 := by
  induction ms with
  | nil => simp
  | cons a ms ih =>
    have ha := h a (by simp)
    have ht : ∀ m ∈ ms, f m≤1 := fun m hm => h m (by simp [hm])
    have hb := total_mono f (fun _ => 1) ms ht
    rw [total_ones] at hb
    simp only [List.length_cons,total] at hs
    have he : f a=1 := by omega
    have hc := ih ht (by omega)
    intro m hm
    simp only [List.mem_cons] at hm
    rcases hm with hm | hm
    · subst m; exact he
    · exact hc m hm

theorem count_pc (ms : List Mask) : total pc ms =
    total (fun m => b m 0) ms + total (fun m => b m 1) ms +
    total (fun m => b m 2) ms + total (fun m => b m 3) ms + total (fun m => b m 4) ms := by
  unfold pc; repeat rw [total_add]

theorem count_bc (ms : List Mask) : total bc ms =
    total (fun m => b m 6) ms + total (fun m => b m 7) ms +
    total (fun m => b m 8) ms + total (fun m => b m 9) ms + total (fun m => b m 10) ms := by
  unfold bc; repeat rw [total_add]

-- Exponent-vector power criterion: independent sets are complements of covers.
-- At k=5, old variables have exponent 4, fresh variable exponent 1.
theorem not_five (ms : List Mask) (hn : ms.length=5)
    (hl : ∀ m ∈ ms, legal m)
    (hd : ∀ i : Fin 11, 1 ≤ total (fun m => b m i.val) ms)
    (hw : 4 ≤ total (fun m => b m 11) ms) : False := by
  have h0 := hd 0
  have h1 := hd 1
  have h2 := hd 2
  have h3 := hd 3
  have h4 := hd 4
  have h5 := hd 5
  have h6 := hd 6
  have h7 := hd 7
  have h8 := hd 8
  have h9 := hd 9
  have h10 := hd 10
  have h0' : 1 ≤ total (fun m => b m 0) ms := h0
  have h5' : 1 ≤ total (fun m => b m 5) ms := h5
  have ha := full_of_total (fun m => b m 0+b m 11) ms
    (fun m hm => (hl m hm).2.2.2.2.2.2.2.2.2.2.2.1) (by rw [total_add,hn]; omega)
  have hb := full_of_total (fun m => b m 5+b m 11) ms
    (fun m hm => (hl m hm).2.2.2.2.2.2.2.2.2.2.2.2) (by rw [total_add,hn]; omega)
  have hs : ∀ m ∈ ms, b m 0=b m 5 := by
    intro m hm; have hha := ha m hm; have hhb := hb m hm; omega
  have hp := total_mono pc (fun m => 2*flag (pc m)) ms (fun m hm => (localBounds m (hl m hm) (hs m hm)).1)
  have hc := total_mono bc (fun m => 2*flag (bc m)) ms (fun m hm => (localBounds m (hl m hm) (hs m hm)).2.1)
  have hj := total_mono (fun m => flag (pc m)+flag (bc m)) (fun _ => 1) ms
    (fun m hm => (localBounds m (hl m hm) (hs m hm)).2.2)
  rw [total_scale,count_pc] at hp
  rw [total_scale,count_bc] at hc
  rw [total_add,total_ones,hn] at hj
  change 1 ≤ total (fun m => b m 1) ms at h1
  change 1 ≤ total (fun m => b m 2) ms at h2
  change 1 ≤ total (fun m => b m 3) ms at h3
  change 1 ≤ total (fun m => b m 4) ms at h4
  change 1 ≤ total (fun m => b m 6) ms at h6
  change 1 ≤ total (fun m => b m 7) ms at h7
  change 1 ≤ total (fun m => b m 8) ms at h8
  change 1 ≤ total (fun m => b m 9) ms at h9
  change 1 ≤ total (fun m => b m 10) ms at h10
  omega

-- Independent pairs in the contracted first cycle, then the second cycle.
-- 0 and 5 are selected simultaneously whenever contracted vertex 0 occurs.
def witness : List Mask := [37,2058,2068,41,2066,2368,2688,3328,2624,3200]

-- Exact ten-color witness; numbers are checked below, not trusted as data.
theorem ten_witness : witness.length=10 ∧ (∀ m ∈ witness, legal m) ∧
    (∀ i : Fin 11, 2≤total (fun m => b m i.val) witness) ∧
    8≤total (fun m => b m 11) witness := by decide

#print axioms not_five
#print axioms ten_witness
end LeafGraph10
