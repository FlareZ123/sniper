import Std

namespace SandwichCycle10

/-- A directed nonempty closed walk, with no restriction on repetitions. -/
def HasCycle {α : Type} (R : α → α → Prop) (n : Nat) : Prop :=
  0 < n ∧ ∃ v : Nat → α, v n = v 0 ∧ ∀ i, i < n → R (v i) (v (i+1))

theorem leastNat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ k, k < n → ¬ P k := by
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsmall : ∃ k, k < n ∧ P k
    · obtain ⟨k, hk, hp⟩ := hsmall
      exact ih k hk hp
    · exact ⟨n, hn, fun k hk hp => hsmall ⟨k,hk,hp⟩⟩

def next (n i : Nat) : Nat := if i+1 < n then i+1 else 0

def prev (n i : Nat) : Nat := if i = 0 then n-1 else i-1

theorem next_lt {n i : Nat} (hi : i < n) : next n i < n := by
  unfold next; split <;> omega

theorem prev_lt {n i : Nat} (hi : i < n) : prev n i < n := by
  unfold prev; split <;> omega

theorem next_prev {n i : Nat} (hi : i < n) : next n (prev n i) = i := by
  unfold next prev; split <;> split <;> omega

theorem next_ne {n i : Nat} (hn : 2 ≤ n) (hi : i < n) : next n i ≠ i := by
  unfold next; split <;> omega

theorem next_next_ne {n i : Nat} (hn : 3 ≤ n) (hi : i < n) :
    next n (next n i) ≠ i := by
  unfold next; split <;> split <;> omega

theorem prev_ne_next {n i : Nat} (hn : 3 ≤ n) (hi : i < n) :
    prev n i ≠ next n i := by
  intro h
  have h' := next_prev hi
  rw [h] at h'
  exact next_next_ne hn hi h'

theorem prev_ne {n i : Nat} (hn : 2 ≤ n) (hi : i < n) : prev n i ≠ i := by
  intro h
  have h' := next_prev hi
  rw [h] at h'
  exact next_ne hn hi h'

theorem walk_repeat {α : Type} {R : α → α → Prop} {n i j : Nat}
    {v : Nat → α} (hedge : ∀ k, k < n → R (v k) (v (k+1)))
    (hij : i < j) (hjn : j < n) (hv : v i = v j) : HasCycle R (j-i) := by
  refine ⟨by omega, fun k => v (i+k), ?_, ?_⟩
  · have h : i+(j-i)=j := by omega
    simpa [h] using hv.symm
  · intro k hk
    have H := hedge (i+k) (by omega)
    simpa [Nat.add_assoc] using H

/-- Every chord other than the original successor shortens a closed walk. -/
theorem walk_chord {α : Type} {R : α → α → Prop} {n i j : Nat} {v : Nat → α}
    (hclose : v n = v 0) (hedge : ∀ k, k < n → R (v k) (v (k+1)))
    (hi : i < n) (hj : j < n) (hij : i ≠ j) (hchord : j ≠ next n i)
    (he : R (v i) (v j)) : ∃ m, m < n ∧ HasCycle R m := by
  by_cases hji : j < i
  · let m := i-j+1
    have hm : m < n := by
      unfold m
      apply Classical.byContradiction
      intro hn
      have : i = n-1 ∧ j = 0 := by omega
      have : next n i = 0 := by unfold next; split <;> omega
      exact hchord (by omega)
    let w := fun k => if k < m then v (j+k) else v j
    refine ⟨m, hm, by omega, w, ?_, ?_⟩
    · simp [w, m]
    · intro k hk
      by_cases hk' : k+1 < m
      · have hh := hedge (j+k) (by omega)
        simpa [w, ite_eq_left hk, ite_eq_left hk', Nat.add_assoc] using hh
      · have hki : j+k = i := by omega
        simpa [w, ite_eq_left hk, ite_eq_right hk', hki] using he
  · have hij' : i < j := by omega
    have hgap : i+1 < j := by
      apply Classical.byContradiction
      intro hn
      have : j = i+1 := by omega
      exact hchord (by unfold next; split <;> omega)
    let d := n-j
    let m := d+i+1
    have hd : 0 < d := by omega
    have hm : m < n := by omega
    let w := fun k => if k < d then v (j+k) else if k < m then v (k-d) else v j
    refine ⟨m, hm, by omega, w, ?_, ?_⟩
    · simp [w, show ¬m < d by omega, show 0 < d by omega]
    · intro k hk
      by_cases hkD : k < d
      · by_cases hkD' : k+1 < d
        · have hh := hedge (j+k) (by omega)
          simpa [w, ite_eq_left hkD, ite_eq_left hkD', Nat.add_assoc] using hh
        · have heq : j+k+1 = n := by omega
          have heq' : k+1-d = 0 := by omega
          have hkM' : k+1 < m := by omega
          have hh := hedge (j+k) (by omega)
          rw [heq, hclose] at hh
          simpa [w, ite_eq_left hkD, ite_eq_right hkD', ite_eq_left hkM', heq'] using hh
      · have hkD' : ¬k+1 < d := by omega
        by_cases hkM' : k+1 < m
        · have hh := hedge (k-d) (by omega)
          have heq : k+1-d = k-d+1 := by omega
          simpa [w, ite_eq_right hkD, ite_eq_right hkD', ite_eq_left hk, ite_eq_left hkM', heq] using hh
        · have heq : k-d = i := by omega
          simpa [w, ite_eq_right hkD, ite_eq_right hkD', ite_eq_left hk, ite_eq_right hkM', heq] using he

/-- Shortest cycle consists of distinct vertices and has no chord. -/
theorem shortest_chordless {α : Type} {R : α → α → Prop}
    (hirr : ∀ x, ¬ R x x) (hanti : ∀ x y, R x y → ¬ R y x)
    (hcycle : ∃ n, HasCycle R n) :
    ∃ n, ∃ v : Nat → α, 3 ≤ n ∧
      (∀ i j, i < n → j < n → v i = v j → i = j) ∧
      (∀ i, i < n → R (v i) (v (next n i))) ∧
      (∀ i j, i < n → j < n → R (v i) (v j) → j = next n i) := by
  obtain ⟨n, ⟨hn, v, hc, he⟩, hmin⟩ := leastNat (HasCycle R) hcycle
  have h3 : 3 ≤ n := by
    apply Classical.byContradiction
    intro H
    have hh : n=1 ∨ n=2 := by omega
    rcases hh with h | h
    · have h01 := he 0 (by omega)
      have h' : v 1 = v 0 := by simpa [h] using hc
      rw [h'] at h01
      exact hirr _ h01
    · have h01 := he 0 (by omega)
      have h10 := he 1 (by omega)
      have h' : v (1+1) = v 0 := by simpa [h] using hc
      rw [h'] at h10
      exact hanti _ _ h01 h10
  refine ⟨n, v, h3, ?_, ?_, ?_⟩
  · intro i j hi hj hij
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact hmin (j-i) (by omega) (walk_repeat he hlt hj hij)
    · exact hmin (i-j) (by omega) (walk_repeat he hgt hi hij.symm)
  · intro i hi
    unfold next
    split
    · exact he i hi
    · have h : i+1=n := by omega
      simpa [h, hc] using he i hi
  · intro i j hi hj hij
    apply Classical.byContradiction
    intro hchord
    have hne : i ≠ j := by
      intro h; subst j; exact hirr _ hij
    obtain ⟨m, hm, hcy⟩ := walk_chord hc he hi hj hne hchord hij
    exact hmin m hm hcy

/-- Counting witnesses in a strict interval. -/
def inside (l r : Nat) (p : Nat) : Bool := decide (l < p ∧ p < r)

def cnt (l r : Nat) (P : List Nat) : Nat := P.countP (inside l r)

theorem count_mono {P : List Nat} {p q : Nat → Bool}
    (h : ∀ x ∈ P, p x = true → q x = true) : P.countP p ≤ P.countP q := by
  induction P with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx := h x (by simp)
    simp only [List.countP_cons]
    cases hp : p x <;> cases hq : q x <;> simp_all <;> omega

theorem cnt_contain {P : List Nat} {l r l' r' : Nat}
    (hl : l' ≤ l) (hr : r ≤ r') : cnt l r P ≤ cnt l' r' P := by
  apply count_mono
  intro x hx h
  simp [inside] at h ⊢
  omega

theorem cnt_all {P : List Nat} {l r : Nat}
    (h : ∀ p ∈ P, l < p ∧ p < r) : cnt l r P = P.length := by
  apply List.countP_eq_length.mpr
  intro p hp
  simpa [inside] using h p hp

theorem cnt_pos_iff {P : List Nat} {l r : Nat} :
    0 < cnt l r P ↔ ∃ p ∈ P, l < p ∧ p < r := by
  simp [cnt, List.countP_pos_iff, inside]

/-- The arrow counts exactly the target occurrences strictly inside the source interval. -/
def edge {α : Type} (L U : α → Nat) (P : α → List Nat) (T : α → Nat)
    (x y : α) : Prop := x ≠ y ∧ T y ≤ cnt (L x) (U x) (P y)

theorem edge_inherit {α : Type} {L U : α → Nat} {P : α → List Nat} {T : α → Nat}
    {x y z : α} (hxy : L x ≤ L y) (hyx : U y ≤ U x) (hxz : x ≠ z)
    (hyz : edge L U P T y z) : edge L U P T x z :=
  ⟨hxz, Nat.le_trans hyz.2 (cnt_contain hxy hyx)⟩

theorem edge_skip_right {α : Type} {L U : α → Nat} {P : α → List Nat} {T : α → Nat}
    {x y z : α} (hl : L y < L z) (hu : U x ≤ U y)
    (hbound : ∀ p ∈ P z, L z ≤ p) (hyz : y ≠ z)
    (hxz : edge L U P T x z) : edge L U P T y z := by
  refine ⟨hyz, Nat.le_trans hxz.2 ?_⟩
  apply count_mono
  intro p hp h
  have H := hbound p hp
  simp [inside] at h ⊢
  omega

theorem edge_skip_left {α : Type} {L U : α → Nat} {P : α → List Nat} {T : α → Nat}
    {x y z : α} (hl : L y ≤ L z) (hu : U x < U y)
    (hbound : ∀ p ∈ P x, p ≤ U x) (hyx : y ≠ x)
    (hzx : edge L U P T z x) : edge L U P T y x := by
  refine ⟨hyx, Nat.le_trans hzx.2 ?_⟩
  apply count_mono
  intro p hp h
  have H := hbound p hp
  simp [inside] at h ⊢
  omega

/-- A finite nonempty family of Nat values has a maximum attained at an index. -/
theorem max_index (f : Nat → Nat) (n : Nat) (hn : 0 < n) :
    ∃ i, i < n ∧ ∀ j, j < n → f j ≤ f i := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 0
    · exact ⟨0, by omega, fun j hj => by
        have hzero : j=0 := by omega
        simp [hzero]⟩
    · obtain ⟨i, hi, hmax⟩ := ih (by omega)
      by_cases hf : f i ≤ f n
      · refine ⟨n, by omega, ?_⟩
        intro j hj
        by_cases hjn : j=n
        · simp [hjn]
        · exact Nat.le_trans (hmax j (by omega)) hf
      · refine ⟨i, by omega, ?_⟩
        intro j hj
        by_cases hjn : j=n
        · rw [hjn]; omega
        · exact hmax j (by omega)

theorem min_index (f : Nat → Nat) (n : Nat) (hn : 0 < n) :
    ∃ i, i < n ∧ ∀ j, j < n → f i ≤ f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 0
    · exact ⟨0, by omega, fun j hj => by
        have hzero : j=0 := by omega
        simp [hzero]⟩
    · obtain ⟨i, hi, hmin⟩ := ih (by omega)
      by_cases hf : f n ≤ f i
      · refine ⟨n, by omega, ?_⟩
        intro j hj
        by_cases hjn : j=n
        · simp [hjn]
        · exact Nat.le_trans hf (hmin j (by omega))
      · refine ⟨i, by omega, ?_⟩
        intro j hj
        by_cases hjn : j=n
        · rw [hjn]; omega
        · exact hmin j (by omega)

/-- A34's universal heterogeneous span-threshold acyclicity theorem.
    Occurrence lists may even have repetitions: this strengthening does not
    weaken the literal partition hypothesis. Each target threshold is positive.
    A literal partition supplies distinct endpoints and all occurrences between
    first and last endpoints. -/
theorem span_no_cycle {α : Type} (L U : α → Nat) (P : α → List Nat) (T : α → Nat)
    (hL : ∀ x y, L x = L y → x = y) (hU : ∀ x y, U x = U y → x = y)
    (hbound : ∀ x p, p ∈ P x → L x ≤ p ∧ p ≤ U x)
    (hanti : ∀ x y, edge L U P T x y → ¬ edge L U P T y x) :
    ¬ ∃ n, HasCycle (edge L U P T) n := by
  intro hcycle
  obtain ⟨n,v,hn,hv,he,hchord⟩ := shortest_chordless
    (fun x h => h.1 rfl) hanti hcycle
  have distinct : ∀ i j, i < n → j < n → i ≠ j → v i ≠ v j := by
    intro i j hi hj hne h; exact hne (hv i j hi hj h)
  have tlen : ∀ i, i < n → T (v i) ≤ (P (v i)).length := by
    intro i hi
    have H := he (prev n i) (prev_lt hi)
    rw [next_prev hi] at H
    exact Nat.le_trans H.2 List.countP_le_length
  have nonnest : ∀ i j, i < n → j < n → L (v i) < L (v j) → ¬ U (v j) < U (v i) := by
    intro i j hi hj hl hu
    have hne : v i ≠ v j := by intro h; rw [h] at hl; omega
    have H : edge L U P T (v i) (v j) := by
      refine ⟨hne, ?_⟩
      rw [cnt_all (fun p hp => by have H := hbound (v j) p hp; omega)]
      exact tlen j hj
    have hsucc := hchord i j hi hj H
    let k := next n j
    have hk : k < n := next_lt hj
    have hki : k ≠ i := by
      dsimp [k]; rw [hsucc]; exact next_next_ne hn hi
    have hkj : k ≠ j := next_ne (by omega) hj
    have H' := edge_inherit (Nat.le_of_lt hl) (Nat.le_of_lt hu) (distinct i k hi hk (Ne.symm hki)) (he j hj)
    have hsucc' := hchord i k hi hk H'
    exact hkj (hsucc'.trans hsucc.symm)
  have order : ∀ i j, i < n → j < n → L (v i) < L (v j) → U (v i) < U (v j) := by
    intro i j hi hj hl
    have hh := nonnest i j hi hj hl
    have hne : U (v i) ≠ U (v j) := by
      intro h; have h' := hU _ _ h; rw [h'] at hl; omega
    omega
  obtain ⟨m,hm,hmax⟩ := max_index (fun i => L (v i)) n (by omega)
  let p := prev n m
  let q := next n m
  have hp : p < n := prev_lt hm
  have hq : q < n := next_lt hm
  have hpm : p ≠ m := prev_ne (by omega) hm
  have hqm : q ≠ m := next_ne (by omega) hm
  have hpq : p ≠ q := prev_ne_next hn hm
  have hlp : L (v p) < L (v m) := by
    have H := hmax p hp
    have H' : L (v p) ≠ L (v m) := fun h => distinct p m hp hm hpm (hL _ _ h)
    omega
  have hlq : L (v q) < L (v m) := by
    have H := hmax q hq
    have H' : L (v q) ≠ L (v m) := fun h => distinct q m hq hm hqm (hL _ _ h)
    omega
  have hepm : edge L U P T (v p) (v m) := by
    have H := he p hp
    dsimp [p] at H
    simpa [next_prev hm] using H
  have hemq : edge L U P T (v m) (v q) := he m hm
  have hne : L (v p) ≠ L (v q) := fun h => distinct p q hp hq hpq (hL _ _ h)
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · have hu := order p q hp hq hlt
    have H := edge_skip_right hlq (Nat.le_of_lt hu) (fun u hu => (hbound (v m) u hu).1)
      (distinct q m hq hm hqm) hepm
    exact hanti _ _ hemq H
  · have hu := order q p hq hp hgt
    have H := edge_skip_left (Nat.le_of_lt hlp) hu (fun u hu => (hbound (v q) u hu).2)
      (distinct p q hp hq hpq) hemq
    have hh := hchord p q hp hq H
    have hpm' : next n p = m := next_prev hm
    exact hqm (hh.trans hpm')

/-- When the central power is one and the first outer power is one, the
    right endpoint may be the b-th-from-last occurrence, not the last.
    It must be an actual source occurrence; no upper bound on target
    occurrences is assumed. The reverse orientation follows by reflection. -/
theorem one_left_one_middle {α : Type} (L U : α → Nat) (P : α → List Nat)
    (hL : ∀ x y, L x = L y → x = y) (hU : ∀ x y, U x = U y → x = y)
    (hbound : ∀ x p, p ∈ P x → L x ≤ p)
    (hUmem : ∀ x, U x ∈ P x)
    (hanti : ∀ x y, edge L U P (fun _ => 1) x y → ¬ edge L U P (fun _ => 1) y x) :
    ¬ ∃ n, HasCycle (edge L U P (fun _ => 1)) n := by
  intro hcycle
  obtain ⟨n,v,hn,hv,he,hchord⟩ := shortest_chordless
    (fun x h => h.1 rfl) hanti hcycle
  obtain ⟨i,hi,hmin⟩ := min_index (fun i => L (v i)) n (by omega)
  let j := next n i
  let k := next n j
  have hj : j < n := next_lt hi
  have hk : k < n := next_lt hj
  have hji : j ≠ i := next_ne (by omega) hi
  have hki : k ≠ i := next_next_ne hn hi
  have hkj : k ≠ j := next_ne (by omega) hj
  have hvji : v j ≠ v i := fun h => hji (hv j i hj hi h)
  have hvik : v i ≠ v k := fun h => hki (hv k i hk hi h.symm)
  have hl : L (v i) < L (v j) := by
    have H := hmin j hj
    have H' : L (v i) ≠ L (v j) := fun h => hvji (hL _ _ h.symm)
    omega
  have heij : edge L U P (fun _ => 1) (v i) (v j) := he i hi
  have hejk : edge L U P (fun _ => 1) (v j) (v k) := he j hj
  obtain ⟨p,hp,hpl,hpu⟩ := cnt_pos_iff.mp heij.2
  have hLjUi : L (v j) < U (v i) := by have H := hbound _ _ hp; omega
  have hu : U (v j) < U (v i) := by
    apply Classical.byContradiction
    intro H
    have hne : U (v j) ≠ U (v i) := fun h => hvji (hU _ _ h)
    have H' : U (v i) < U (v j) := by omega
    have heji : edge L U P (fun _ => 1) (v j) (v i) :=
      ⟨hvji, cnt_pos_iff.mpr ⟨U (v i), hUmem _, hLjUi, H'⟩⟩
    exact hanti _ _ heij heji
  have heik := edge_inherit (Nat.le_of_lt hl) (Nat.le_of_lt hu) hvik hejk
  exact hkj (hchord i k hi hk heik)

#print axioms leastNat
#print axioms walk_chord
#print axioms shortest_chordless
#print axioms count_mono
#print axioms edge_inherit
#print axioms span_no_cycle
#print axioms one_left_one_middle
end SandwichCycle10
