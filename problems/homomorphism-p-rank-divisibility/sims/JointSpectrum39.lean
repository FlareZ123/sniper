import Std

/-! Exact integral connected-partition weight of a rooted tree.
Partitions use restricted-growth labels: when a vertex is added its
label is one old block index or the new index.  Each parent precedes
its child.  A separated tree edge of weight m contributes m; an
unseparated edge contributes 1. -/
namespace JointSpectrum39

def mu : Nat → Int
  | 0 => 0
  | 1 => 1
  | k+2 => -(Int.ofNat (k+1)) * mu (k+1)

theorem mu_succ (k : Nat) (hk : 0 < k) :
    mu (k+1) = -(Int.ofNat k) * mu k := by
  cases k with
  | zero => omega
  | succ k => rfl

theorem sum_const (k : Nat) (a : Int) :
    ((List.range k).map (fun _ => a)).sum = (Int.ofNat k)*a := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp
    grind

theorem sum_one_label (k b : Nat) (hb : b < k) (a c : Int) :
    ((List.range k).map (fun j => if j=b then a else c)).sum =
      a + (Int.ofNat k-1)*c := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    by_cases h : b=k
    · subst b
      have hh : (List.range k).map (fun j => if j=k then a else c) =
          (List.range k).map (fun _ => c) := by
        apply List.map_congr_left
        intro j hj
        have hlt : j<k := List.mem_range.mp hj
        simp [show j≠k by omega]
      rw [hh, sum_const]
      simp
      grind
    · have hlt : b<k := by omega
      rw [ih hlt]
      simp [show k≠b by omega]
      grind

structure State where
  labels : List Nat
  blocks : Nat
  weight : Int
deriving Repr

def Valid (s : State) : Prop :=
  0<s.blocks ∧ ∀ b∈s.labels, b<s.blocks

def parentLabel (s : State) (p : Nat) : Nat :=
  (s.labels[p]?).getD 0

theorem parent_bounded (s : State) (h : Valid s) (p : Nat) :
    parentLabel s p < s.blocks := by
  unfold parentLabel
  cases he : s.labels[p]? with
  | none => simpa [he] using h.1
  | some b =>
    simp
    obtain ⟨hb, heq⟩ := List.getElem?_eq_some_iff.mp he
    rw [← heq]
    exact h.2 _ (List.getElem_mem hb)

def add (s : State) (p : Nat) (m : Int) (b : Nat) : State :=
  { labels := s.labels ++ [b]
    blocks := if b=s.blocks then s.blocks+1 else s.blocks
    weight := s.weight * (if b=parentLabel s p then 1 else m) }

theorem add_valid (s : State) (h : Valid s) (p : Nat) (m : Int)
    (b : Nat) (hb : b < s.blocks+1) : Valid (add s p m b) := by
  rcases h with ⟨hp, hl⟩
  unfold Valid add
  dsimp
  by_cases he : b=s.blocks
  · simp [he]
    intro a ha
    rcases ha with ha|ha
    · have := hl a ha
      omega
    · omega
  · simp [he]
    constructor
    · exact hp
    · intro a ha
      rcases ha with ha|ha
      · exact hl a ha
      · omega

def extend (s : State) (p : Nat) (m : Int) : List State :=
  (List.range (s.blocks+1)).map (add s p m)

def wt (s : State) : Int := mu s.blocks * s.weight

theorem leaf_step (s : State) (h : Valid s) (p : Nat) (m : Int) :
    ((extend s p m).map wt).sum = wt s * (1-m) := by
  have hb : parentLabel s p < s.blocks := parent_bounded s h p
  have hmap :
      ((List.range s.blocks).map (fun b => wt (add s p m b))) =
      (List.range s.blocks).map
        (fun b => if b=parentLabel s p then mu s.blocks*s.weight
                  else mu s.blocks*(s.weight*m)) := by
    apply List.map_congr_left
    intro b hb'
    have hlt : b<s.blocks := List.mem_range.mp hb'
    have hne : b≠s.blocks := by omega
    have hpne : parentLabel s p ≠ s.blocks := by omega
    by_cases he : b=parentLabel s p <;> simp [wt,add,hne,he,hpne]
  have hs : s.blocks≠parentLabel s p := by omega
  unfold extend
  rw [List.range_succ, List.map_append, List.map_append, List.sum_append]
  simp only [List.map_map, Function.comp_def]
  rw [hmap, sum_one_label _ _ hb]
  simp [wt,add,hs,mu_succ s.blocks h.1]
  grind

def total (ss : List State) : Int := (ss.map wt).sum

def step (ss : List State) (p : Nat) (m : Int) : List State :=
  ss.flatMap (fun s => extend s p m)

theorem step_valid (ss : List State) (h : ∀ s∈ss, Valid s)
    (p : Nat) (m : Int) : ∀ s∈step ss p m, Valid s := by
  intro t ht
  obtain ⟨s,hs,ht⟩ := List.mem_flatMap.mp ht
  obtain ⟨b,hb,he⟩ := List.mem_map.mp ht
  subst t
  exact add_valid s (h s hs) p m b (List.mem_range.mp hb)

theorem step_total (ss : List State) (h : ∀ s∈ss, Valid s)
    (p : Nat) (m : Int) :
    total (step ss p m) = total ss * (1-m) := by
  induction ss with
  | nil => simp [total,step]
  | cons s ss ih =>
    have hv : Valid s := h s (by simp)
    have ht : ∀ t∈ss, Valid t := fun t ht => h t (by simp [ht])
    unfold step total
    rw [List.flatMap_cons, List.map_append, List.sum_append]
    have hl := leaf_step s hv p m
    have hr := ih ht
    change ((extend s p m).map wt).sum + (step ss p m |>.map wt).sum =
      ((s::ss).map wt).sum * (1-m)
    rw [hl]
    change _ + total (step ss p m) = _
    rw [hr]
    simp [total]
    grind

def root : State := {labels := [0], blocks := 1, weight := 1}

theorem root_valid : Valid root := by
  simp [Valid,root]

def grow (ss : List State) : List (Nat × Int) → List State
  | [] => ss
  | (p,m)::es => grow (step ss p m) es

theorem growth_total (ss : List State) (h : ∀ s∈ss, Valid s)
    (es : List (Nat × Int)) :
    total (grow ss es) = total ss * (es.map (fun e => 1-e.2)).prod := by
  induction es generalizing ss with
  | nil => simp [grow]
  | cons e es ih =>
    rcases e with ⟨p,m⟩
    simp only [grow,List.map_cons,List.prod_cons]
    rw [ih (step ss p m) (step_valid ss h p m)]
    rw [step_total ss h p m]
    grind

theorem tree_partition_sum (es : List (Nat × Int)) :
    total (grow [root] es) = (es.map (fun e => 1-e.2)).prod := by
  rw [growth_total [root] (by
    intro s hs
    simp at hs
    subst s
    exact root_valid)]
  simp [total,wt,root,mu]

-- The factor 2(1-2) is a unit modulo every odd modulus: if M is odd,
-- the explicit inverse of -2 is (M-1)/2.
theorem edge_unit (M u : Int) (h : M=2*u+1) :
    M ∣ (2*(1-2))*u-1 := by
  refine ⟨-1,?_⟩
  omega

#print axioms mu_succ
#print axioms sum_const
#print axioms sum_one_label
#print axioms parent_bounded
#print axioms add_valid
#print axioms leaf_step
#print axioms step_valid
#print axioms step_total
#print axioms growth_total
#print axioms tree_partition_sum
#print axioms edge_unit
end JointSpectrum39
