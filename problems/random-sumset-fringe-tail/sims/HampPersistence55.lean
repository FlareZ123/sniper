import Std

namespace HampPersistence55

/-- The literal positive-difference predicate, without an ambient universe. -/
def PosDiff (A : List Nat) (d : Nat) : Prop :=
  0 < d ∧ ∃ x ∈ A, x + d ∈ A

/-- Translation preserves the literal positive difference predicate. -/
theorem translation (A : List Nat) (a d : Nat) :
    PosDiff (A.map (· + a)) d ↔ PosDiff A d := by
  constructor
  · rintro ⟨hd, x, hx, hxd⟩
    obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hx
    obtain ⟨v, hv, hveq⟩ := List.mem_map.mp hxd
    refine ⟨hd, u, hu, ?_⟩
    have heq : u + d = v := by omega
    simpa [heq] using hv
  · rintro ⟨hd, x, hx, hxd⟩
    refine ⟨hd, x + a, List.mem_map.mpr ⟨x,hx,rfl⟩, ?_⟩
    apply List.mem_map.mpr
    exact ⟨x+d,hxd,by omega⟩

/-- Normalization by a lower bound is inverse to translation. -/
theorem normalize_inverse (A : List Nat) (a : Nat)
    (ha : ∀ x ∈ A, a ≤ x) :
    (A.map (· - a)).map (· + a) = A := by
  induction A with
  | nil => rfl
  | cons x xs ih =>
    have hx : a ≤ x := ha x (by simp)
    have hs : ∀ y ∈ xs, a ≤ y := by
      intro y hy
      exact ha y (by simp [hy])
    simp only [List.map_cons, ih hs, List.cons.injEq, and_true]
    omega

/-- Consequently literal differences are preserved by normalization. -/
theorem normalization (A : List Nat) (a d : Nat)
    (ha : ∀ x ∈ A, a ≤ x) :
    PosDiff (A.map (· - a)) d ↔ PosDiff A d := by
  have ht := translation (A.map (· - a)) a d
  rw [normalize_inverse A a ha] at ht
  exact ht.symm

/-- Exact new positive differences when appending a strictly larger point. -/
theorem extend (A : List Nat) (v d : Nat) (hv : ∀ x ∈ A, x < v) :
    PosDiff (v :: A) d ↔ PosDiff A d ∨ (0 < d ∧ ∃ x ∈ A, x+d=v) := by
  constructor
  · rintro ⟨hd,x,hx,hxd⟩
    rcases List.mem_cons.mp hx with heq | hx
    · subst x
      rcases List.mem_cons.mp hxd with h | h
      · omega
      · have := hv (v+d) h
        omega
    · rcases List.mem_cons.mp hxd with heq | hxd
      · exact Or.inr ⟨hd,x,hx,heq⟩
      · exact Or.inl ⟨hd,x,hx,hxd⟩
  · intro hp
    rcases hp with ⟨hd,x,hx,hxd⟩ | ⟨hd,x,hx,hxd⟩
    · exact ⟨hd,x,List.mem_cons_of_mem _ hx,List.mem_cons_of_mem _ hxd⟩
    · exact ⟨hd,x,List.mem_cons_of_mem _ hx,List.mem_cons.mpr (Or.inl hxd)⟩

/-- A new maximum always supplies an entirely new positive difference. -/
theorem new_max (A : List Nat) (v : Nat) (h0 : 0 ∈ A)
    (hv : ∀ x ∈ A, x < v) : PosDiff (v :: A) v ∧ ¬ PosDiff A v := by
  have hp := hv 0 h0
  constructor
  · exact (extend A v v hv).mpr (Or.inr ⟨hp,0,h0,by omega⟩)
  · rintro ⟨_,x,_,hxv⟩
    have := hv (x+v) hxv
    omega

/-- Every arithmetic progression with unit step realizes its full interval of differences. -/
theorem range_diff (n d : Nat) : PosDiff (List.range n) d ↔ 0 < d ∧ d < n := by
  constructor
  · rintro ⟨hd,x,_,hx⟩
    have h := List.mem_range.mp hx
    exact ⟨hd,by omega⟩
  · rintro ⟨hd,hn⟩
    exact ⟨hd,0,List.mem_range.mpr (by omega),List.mem_range.mpr (by omega)⟩

/-- Count recurrence equivalent to summing translations with multiplicity n-m. -/
def cumulative (H : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => cumulative H n + H n

def count (H : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => count H n + cumulative H (n+1)

/-- Second forward difference, in subtraction-free form. -/
theorem second_difference (H : Nat → Nat) (n : Nat) :
    count H (n+2) + count H n = 2 * count H (n+1) + H (n+1) := by
  simp only [count, cumulative]
  omega

/-- Literal strict comparison once all three adjacent odd bins are positive. -/
def DivotAt (C : Nat → Nat → Nat) (n h : Nat) : Prop :=
  0 < h ∧ h+1 < n ∧ C n h < C n (h-1) ∧ C n h < C n (h+1)

def Persistence (C : Nat → Nat → Nat) : Prop :=
  ∀ n h, DivotAt C n h → ∀ N, n < N → DivotAt C N h

/-- A single witnessed disappearance is a disproof of persistence. -/
theorem disproof (C : Nat → Nat → Nat) (n N h : Nat)
    (hLt : n < N) (h1 : DivotAt C n h) (h2 : ¬ DivotAt C N h) :
    ¬ Persistence C := by
  intro hp
  exact h2 (hp n h h1 N hLt)

#print axioms translation
#print axioms normalize_inverse
#print axioms normalization
#print axioms extend
#print axioms new_max
#print axioms range_diff
#print axioms second_difference
#print axioms disproof

end HampPersistence55
