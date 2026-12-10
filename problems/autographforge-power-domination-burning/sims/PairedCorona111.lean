import RadiusTwo111

namespace PairedCorona111
open Cograph111 SlaterExact111 RadiusTwo111

/-- Each hub has two private neighbors; the edge between them is optional.
    Index 0 is the hub, indices 1 and 2 are the pair. -/
abbrev V (W : Type) := W × Fin 3

def Adj {W : Type} (a : W → W → Prop) (paired : W → Prop) (u v : V W) : Prop :=
  (u.1 = v.1 ∧ u.2 ≠ v.2 ∧ (u.2 = 0 ∨ v.2 = 0 ∨ paired u.1)) ∨
    (u.2 = 0 ∧ v.2 = 0 ∧ a u.1 v.1)

variable {W : Type} {a : W → W → Prop} {p : W → Prop}

theorem adj_symm (hs : ∀ u v, a u v → a v u) {u v : V W} (h : Adj a p u v) : Adj a p v u := by
  rcases h with ⟨he,hn,hp⟩ | ⟨h0,h1,ha⟩
  · refine Or.inl ⟨he.symm,Ne.symm hn,?_⟩
    rcases hp with h0 | h1 | h2
    · exact Or.inr (Or.inl h0)
    · exact Or.inl h1
    · exact Or.inr (Or.inr (he ▸ h2))
  · exact Or.inr ⟨h1,h0,hs _ _ ha⟩

theorem adj_irrefl (hi : ∀ w, ¬ a w w) (u : V W) : ¬ Adj a p u u := by
  rintro (⟨_,hn,_⟩ | ⟨_,_,ha⟩)
  · exact hn rfl
  · exact hi _ ha

/-- Every hub-to-hub core walk lifts without extra length. -/
theorem lift_hub {r : Nat} {u v : W} (h : Reach a r u v) :
    Reach (Adj a p) r (u,0) (v,0) := by
  induction h with
  | refl => exact .refl _
  | step h ha ih => exact .step ih (Or.inr ⟨rfl,rfl,ha⟩)
  | wait h ih => exact .wait ih

theorem lift_fiber {r : Nat} {u v : W} (h : Reach a r u v) (j : Fin 3) :
    Reach (Adj a p) (r+1) (u,0) (v,j) := by
  have hh : Reach (Adj a p) r (u,0) (v,0) := lift_hub h
  by_cases hj : j = 0
  · subst j; exact .wait hh
  · exact .step hh (Or.inl ⟨rfl,Ne.symm hj,Or.inl rfl⟩)

theorem project {r : Nat} {u v : V W} (h : Reach (Adj a p) r u v) :
    Reach a r u.1 v.1 := by
  induction h with
  | refl => exact .refl _
  | step h ha ih =>
    rcases ha with ⟨he,_,_⟩ | ⟨_,_,ha⟩
    · rw [← he]; exact .wait ih
    · exact .step ih ha
  | wait h ih => exact .wait ih

/-- A positive-radius walk ending at a private neighbor loses its final
    step under projection to the core, even when the pair is adjacent. -/
theorem project_private {r : Nat} {u v : V W} (hv : v.2 ≠ 0)
    (h : Reach (Adj a p) (r+1) u v) : Reach a r u.1 v.1 := by
  cases h with
  | step h ha =>
    rcases ha with ⟨he,_,_⟩ | ⟨_,hz,_⟩
    · rw [← he]; exact project h
    · exact False.elim (hv hz)
  | wait h => exact project h

/-- The exact shift applies to every nonempty core, including disconnected
    ones, and to arbitrary choices of pair edges. -/
theorem corona_burning_shift (w0 : W) (k : Nat) :
    BurnsIn (Adj a p) (k+1) ↔ BurnsIn a k := by
  classical
  constructor
  · rintro ⟨ign,hcover⟩
    let coreIgn : Fin k → W := fun i => (ign i.succ).1
    refine ⟨coreIgn,?_⟩
    intro w
    have he : ∃ j : Fin 3, j ≠ 0 ∧ (w,j) ≠ ign 0 := by
      by_cases h1 : (w,(1 : Fin 3)) = ign 0
      · refine ⟨2,by decide,?_⟩
        intro h2
        have hh := congrArg Prod.snd (h1.trans h2.symm)
        exact (by decide : (1 : Fin 3) ≠ 2) hh
      · exact ⟨1,by decide,h1⟩
    obtain ⟨j,hj,hne⟩ := he
    obtain ⟨i,hi⟩ := hcover (w,j)
    have hp : i.val ≠ 0 := by
      intro hz
      have he : i = 0 := Fin.ext hz
      subst i
      exact hne (Cograph111.reach_zero hi).symm
    let z : Fin k := ⟨i.val-1,by have := i.isLt; omega⟩
    have hz : z.succ = i := Fin.ext (by simp [z]; omega)
    refine ⟨z,?_⟩
    have hp' : i.val = z.val+1 := by simp [z]; omega
    have hc : Reach (Adj a p) (z.val+1) (ign i) (w,j) := hp' ▸ hi
    simpa [coreIgn,hz] using project_private hj hc
  · rintro ⟨ign,hcover⟩
    let fullIgn : Fin (k+1) → V W := fun i =>
      if hi : 0 < i.val then (ign ⟨i.val-1,by have := i.isLt; omega⟩,0) else (w0,0)
    refine ⟨fullIgn,?_⟩
    intro v
    obtain ⟨i,hi⟩ := hcover v.1
    refine ⟨i.succ,?_⟩
    have he : fullIgn i.succ = (ign i,0) := by simp [fullIgn]
    rw [he]
    exact lift_fiber hi v.2

/-- The private pair remains a fort even if it is adjacent. -/
def pairFort {n : Nat} (i : Fin n) (v : V (Fin n)) : Prop := v.1 = i ∧ v.2 ≠ 0

theorem pair_fort {n : Nat} (a : Fin n → Fin n → Prop) (p : Fin n → Prop)
    (i : Fin n) : Fort (Adj a p) (pairFort i) := by
  refine ⟨⟨(i,1),by simp [pairFort]⟩,?_⟩
  intro u v hu hv ha
  rcases hv with ⟨hvi,hv0⟩
  rcases ha with ⟨he,hn,hh⟩ | ⟨_,hz,_⟩
  · have hui : u.1 = i := he.trans hvi
    have hu0 : u.2 = 0 := by
      by_cases h0 : u.2 = 0
      · exact h0
      · exact False.elim (hu ⟨hui,h0⟩)
    by_cases h1 : v.2 = 1
    · refine ⟨(i,2),by simp [pairFort],Or.inl ⟨hui,by rw [hu0]; simp,Or.inl hu0⟩,?_⟩
      intro h
      have he := congrArg Prod.snd h
      change (2 : Fin 3) = v.2 at he
      rw [h1] at he
      exact (by decide : (2 : Fin 3) ≠ 1) he
    · refine ⟨(i,1),by simp [pairFort],Or.inl ⟨hui,by rw [hu0]; simp,Or.inl hu0⟩,?_⟩
      intro h
      exact h1 (congrArg Prod.snd h).symm
  · exact False.elim (hv0 hz)

theorem pair_label {n : Nat} (a : Fin n → Fin n → Prop) (p : Fin n → Prop)
    (i : Fin n) (u : V (Fin n)) (hu : pairFort i u ∨ ∃ v, pairFort i v ∧ Adj a p u v) : some u.1 = some i := by
  rcases hu with hu | ⟨v,hv,ha⟩
  · exact congrArg some hu.1
  · rcases ha with ⟨he,_,_⟩ | ⟨_,hz,_⟩
    · exact congrArg some (he.trans hv.1)
    · exact False.elim (hv.2 hz)

theorem corona_pd_lower {n : Nat} (a : Fin n → Fin n → Prop) (p : Fin n → Prop)
    (S : List (V (Fin n))) (hp : PD (Adj a p) (· ∈ S)) : n ≤ S.length :=
  fort_count pairFort (fun v => some v.1) (pair_fort a p) (pair_label a p) S hp

def hubs (n : Nat) : List (V (Fin n)) := (List.finRange n).map (fun i => (i,0))

theorem corona_pd_upper {n : Nat} (a : Fin n → Fin n → Prop) (p : Fin n → Prop) :
    PD (Adj a p) (· ∈ hubs n) ∧ (hubs n).length = n := by
  constructor
  · intro v
    have hs : (v.1,0) ∈ hubs n := List.mem_map.mpr ⟨v.1,List.mem_finRange _,rfl⟩
    by_cases hj : v.2 = 0
    · apply Obs.seed
      have he : v = (v.1,0) := Prod.ext rfl hj
      rwa [he]
    · exact Obs.neighbor (u := (v.1,0)) hs (Or.inl ⟨rfl,Ne.symm hj,Or.inl rfl⟩)
  · simp [hubs,List.length_finRange]

theorem corona_pd_exact {n : Nat} (a : Fin n → Fin n → Prop) (p : Fin n → Prop) :
    (∃ S : List (V (Fin n)), PD (Adj a p) (· ∈ S) ∧ S.length = n) ∧
    (∀ S : List (V (Fin n)), PD (Adj a p) (· ∈ S) → n ≤ S.length) :=
  ⟨⟨hubs n,(corona_pd_upper a p).1,(corona_pd_upper a p).2⟩,corona_pd_lower a p⟩

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms lift_hub
#print axioms project
#print axioms project_private
#print axioms corona_burning_shift
#print axioms pair_fort
#print axioms corona_pd_lower
#print axioms corona_pd_upper
#print axioms corona_pd_exact

end PairedCorona111
