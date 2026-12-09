import Std

/- First-deletion guard theorem. The guard hypothesis is supplied by the
   oriented layer-transfer theorem for almost-median families with no bad
   literal punctures; this file checks the path and pair-viability deductions
   independently of that layer theorem. -/
namespace MedicoGuards7
abbrev Bits (n : Nat) := Fin n → Bool
abbrev Family (n : Nat) := Bits n → Prop

def incl {n} (x y : Bits n) : Prop := ∀ i, x i = true → y i = true
def union {n} (x y : Bits n) : Bits n := fun i => x i || y i
def flip {n} (x : Bits n) (i : Fin n) : Bits n := fun j => if j = i then !x j else x j
def diff {n} (x y : Bits n) : Bits n := fun i => x i != y i
def wtL {n} (L : List (Fin n)) (x : Bits n) : Nat := match L with
  | [] => 0
  | i::t => (if x i then 1 else 0) + wtL t x
def wt {n} (x : Bits n) : Nat := wtL (List.finRange n) x

def FirstStep {n} (F : Family n) : Prop := ∀ x y, F x → F y → x ≠ y → ∃ i, x i ≠ y i ∧ F (flip x i)
def PairViableZero {n} (F : Family n) : Prop := ∀ i j, ∃ y, F y ∧ y i = false ∧ y j = false

def LowerFace {n} (S x : Bits n) (i : Fin n) : Prop :=
  S i = true ∧ x i = false ∧ ∀ j, j ≠ i → S j = true → x j = true

def Active {n} (F : Family n) (S : Bits n) (i : Fin n) : Prop := ∃ x, F x ∧ LowerFace S x i

structure Guards {n} (F : Family n) (S : Bits n) (g : Fin n → Bits n) : Prop where
  outside : ∀ i c, Active F S i → g i c = true → S c = false
  nonempty : ∀ i, Active F S i → ∃ c, g i c = true
  contained : ∀ i x, F x → LowerFace S x i → incl (g i) x

theorem incl_refl {n} (x : Bits n) : incl x x := by intro i h; exact h
theorem incl_union_left {n} (x y : Bits n) : incl x (union x y) := by intro i h; simp [union,h]

theorem wtL_le {n} (L : List (Fin n)) {x y : Bits n} (h : incl x y) : wtL L x ≤ wtL L y := by
  induction L with
  | nil => simp [wtL]
  | cons i t ih =>
    have hh := h i
    cases hx : x i <;> cases hy : y i <;> simp_all [wtL] <;> omega

theorem wtL_lt {n} (L : List (Fin n)) {x y : Bits n} (h : incl x y) {i : Fin n} (hi : i ∈ L) (hx : x i = false) (hy : y i = true) : wtL L x < wtL L y := by
  induction L with
  | nil => simp at hi
  | cons j t ih =>
    by_cases hj : j = i
    · subst j; have hl := wtL_le t h; simp [wtL,hx,hy]; omega
    · have hmem : i ∈ t := by simpa [List.mem_cons,Ne.symm hj] using hi
      have hl := ih hmem
      have hh := h j
      cases h1 : x j <;> cases h2 : y j <;> simp_all [wtL] <;> omega

theorem distance_decreases {n} (x y : Bits n) (i : Fin n) (h : x i ≠ y i) : wt (diff (flip x i) y) < wt (diff x y) := by
  have hnew : diff (flip x i) y i = false := by cases hx : x i <;> cases hy : y i <;> simp_all [diff,flip]
  have hold : diff x y i = true := by cases hx : x i <;> cases hy : y i <;> simp_all [diff]
  have hsub : incl (diff (flip x i) y) (diff x y) := by
    intro j hj
    by_cases e : j = i
    · subst j; simp [hnew] at hj
    · simpa [diff,flip,e] using hj
  exact wtL_lt _ hsub (List.mem_finRange i) hnew hold

-- At the first deleted coordinate, the remaining lower-face support
-- contains its guard; since the guard is outside S, it lies inside y.
theorem first_deletion_cover {n} (F : Family n) (S : Bits n) (g : Fin n → Bits n)
    (step : FirstStep F) (hS : F S) (G : Guards F S g) (y : Bits n) (hy : F y) :
    incl S y ∨ ∃ i, Active F S i ∧ y i = false ∧ incl (g i) y := by
  classical
  by_cases hs : incl S y
  · exact Or.inl hs
  right
  have go : ∀ m : Nat, ∀ x : Bits n, wt (diff x y) = m → F x → incl S x → incl x (union S y) → ∃ i, Active F S i ∧ y i = false ∧ incl (g i) y := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x hxw hx hSx hxy
      have hne : x ≠ y := by intro e; subst x; exact hs hSx
      obtain ⟨i,hi,hf⟩ := step x y hx hy hne
      cases hxi : x i
      · have hyi : y i = true := by cases h : y i <;> simp_all
        have hs' : incl S (flip x i) := by
          intro j hj; by_cases e : j = i
          · subst j; simp [flip,hxi]
          · simpa [flip,e] using hSx j hj
        have hu : incl (flip x i) (union S y) := by
          intro j hj; by_cases e : j = i
          · subst j; simp [union,hyi]
          · exact hxy j (by simpa [flip,e] using hj)
        have hw := distance_decreases x y i hi
        exact ih _ (by omega) _ rfl hf hs' hu
      · have hyi : y i = false := by cases h : y i <;> simp_all
        have hsi : S i = true := by simpa [union,hyi] using hxy i hxi
        have hlf : LowerFace S (flip x i) i := by
          refine ⟨hsi,by simp [flip,hxi],?_⟩
          intro j hji hj; simpa [flip,hji] using hSx j hj
        have ha : Active F S i := ⟨flip x i,hf,hlf⟩
        refine ⟨i,ha,hyi,?_⟩
        intro c hc
        have hsc := G.outside i c ha hc
        have hfc := G.contained i (flip x i) hf hlf c hc
        have hci : c ≠ i := by intro e; subst c; simp_all
        have hxc : x c = true := by simpa [flip,hci] using hfc
        simpa [union,hsc] using hxy c hxc
  exact go _ S rfl hS (incl_refl S) (incl_union_left S y)

-- A pair witness omitting i and a guard coordinate c must leave S by
-- another guard, and that other guard must itself omit c.
theorem guard_separation {n} (F : Family n) (S : Bits n) (g : Fin n → Bits n)
    (step : FirstStep F) (hS : F S) (G : Guards F S g) (pv : PairViableZero F)
    (i c : Fin n) (hi : Active F S i) (hc : g i c = true) :
    ∃ j, Active F S j ∧ j ≠ i ∧ g j c = false := by
  obtain ⟨x,hx,hl⟩ := hi
  obtain ⟨y,hy,hyi,hyc⟩ := pv i c
  rcases first_deletion_cover F S g step hS G y hy with h|⟨j,hj,_,hg⟩
  · have := h i hl.1; simp_all
  · have hjc : g j c = false := by cases e : g j c <;> simp_all [incl]
    refine ⟨j,hj,?_,hjc⟩
    intro e; subst j; simp_all

theorem at_least_two_active {n} (F : Family n) (S : Bits n) (g : Fin n → Bits n)
    (step : FirstStep F) (hS : F S) (G : Guards F S g) (pv : PairViableZero F)
    (p : Fin n) (hp : S p = true) : ∃ i j, Active F S i ∧ Active F S j ∧ i ≠ j := by
  obtain ⟨y,hy,hyp,_⟩ := pv p p
  rcases first_deletion_cover F S g step hS G y hy with h|⟨i,hi,_,_⟩
  · have := h p hp; simp_all
  · obtain ⟨c,hc⟩ := G.nonempty i hi
    obtain ⟨j,hj,hji,_⟩ := guard_separation F S g step hS G pv i c hi hc
    exact ⟨i,j,hi,hj,Ne.symm hji⟩

theorem active_in_support {n} {F : Family n} {S : Bits n} {i : Fin n} (h : Active F S i) : S i = true := by
  obtain ⟨x,hx,hl⟩ := h; exact hl.1

-- At rank two both guards exist and are disjoint.
theorem rank_two_guards {n} (F : Family n) (S : Bits n) (g : Fin n → Bits n)
    (step : FirstStep F) (hS : F S) (G : Guards F S g) (pv : PairViableZero F)
    (a b : Fin n) (ha : S a = true) (hs : ∀ i, S i = true → i = a ∨ i = b) :
    Active F S a ∧ Active F S b ∧ ∀ c, g a c = true → g b c = false := by
  obtain ⟨i,j,hi,hj,hne⟩ := at_least_two_active F S g step hS G pv a ha
  have hia := hs i (active_in_support hi)
  have hja := hs j (active_in_support hj)
  have hab : Active F S a ∧ Active F S b := by
    rcases hia with rfl|rfl <;> rcases hja with rfl|rfl <;> simp_all
  refine ⟨hab.1,hab.2,?_⟩
  intro c hc
  obtain ⟨j',hj',hne',hgc⟩ := guard_separation F S g step hS G pv a c hab.1 hc
  rcases hs j' (active_in_support hj') with e|e
  · exact False.elim (hne' e)
  · simpa [e] using hgc

-- A chosen representative from each active guard yields a valid positive
-- clause together with any selected coordinate of S.
theorem guard_clause {n} (F : Family n) (S : Bits n) (g : Fin n → Bits n)
    (step : FirstStep F) (hS : F S) (G : Guards F S g)
    (rep : Fin n → Fin n) (hrep : ∀ i, Active F S i → g i (rep i) = true)
    (p : Fin n) (hp : S p = true) (y : Bits n) (hy : F y) :
    y p = true ∨ ∃ i, Active F S i ∧ y i = false ∧ y (rep i) = true := by
  rcases first_deletion_cover F S g step hS G y hy with h|⟨i,hi,hyi,hg⟩
  · exact Or.inl (h p hp)
  · exact Or.inr ⟨i,hi,hyi,hg _ (hrep i hi)⟩

#print axioms first_deletion_cover
#print axioms guard_separation
#print axioms at_least_two_active
#print axioms rank_two_guards
#print axioms guard_clause
end MedicoGuards7
