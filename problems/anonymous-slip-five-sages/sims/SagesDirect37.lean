import Std
namespace SagesDirect37

abbrev Color := Fin 3
def hist (w : List Color) : Color → Nat := fun c => w.count c

-- The endpoint DSU merges only equalities forced by an identical common
-- endpoint or by a monochromatic pair. Neither inference assumes a model.
theorem pair_common_cancel (a b c : Color)
    (h : hist [a,b] = hist [a,c]) : b = c := by
  have hp : [a,b].Perm [a,c] := List.perm_iff_count.mpr (congrFun h)
  have hb := hp.cons_inv.mem_iff.mp (by simp : b ∈ [b])
  simpa using hb

theorem pair_mono_forced (a b c : Color)
    (h : hist [a,a] = hist [b,c]) : b = a ∧ c = a := by
  have ha := congrFun h a
  by_cases hb : b = a <;> by_cases hc : c = a <;>
    simp [hist, hb, hc, Ne.symm] at ha ⊢

-- Endpoint pair types are exactly the unordered color pairs.
theorem pair_hist_iff (a b c d : Color) :
    hist [a,b] = hist [c,d] ↔ (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  constructor
  · intro h
    have hp : [a,b].Perm [c,d] := List.perm_iff_count.mpr (congrFun h)
    have ha := hp.mem_iff.mp (by simp : a ∈ [a,b])
    simp at ha
    rcases ha with h | h
    · subst c
      exact Or.inl ⟨rfl, pair_common_cancel a b d (funext fun x => hp.count_eq x)⟩
    · subst d
      apply Or.inr
      refine ⟨rfl, pair_common_cancel a b c ?_⟩
      exact funext fun x => (hp.trans (List.Perm.swap a c [])).count_eq x
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩)
    · rfl
    · exact funext fun x => (List.Perm.swap _ _ []).count_eq x

-- Weighted color count for the signed component representation.
def icount (f : Nat → Color) (c : Color) (xs : List (Nat × Int)) : Int :=
  (xs.map fun p => if f p.1 = c then p.2 else 0).sum

theorem icount_append (f : Nat → Color) (c : Color) (xs ys : List (Nat × Int)) :
    icount f c (xs ++ ys) = icount f c xs + icount f c ys := by
  simp [icount, List.sum_append]

theorem icount_merge (f : Nat → Color) (c : Color) (v : Nat) (a b : Int) :
    icount f c [(v,a),(v,b)] = icount f c [(v,a+b)] := by
  by_cases h : f v = c <;> simp [icount,h]

theorem icount_cancel (f : Nat → Color) (c : Color) (v : Nat) (a : Int) :
    icount f c [(v,a),(v,-a)] = 0 := by
  rw [icount_merge]
  by_cases h : f v = c <;> simp [icount,h] <;> omega

theorem icount_root (f : Nat → Color) (r : Nat → Nat) (c : Color)
    (xs : List (Nat × Int)) (hf : ∀ v, f v = f (r v)) :
    icount f c xs = icount f c (xs.map fun p => (r p.1,p.2)) := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨v,a⟩
    simp only [icount, List.map_cons, List.sum_cons] at ih ⊢
    rw [← ih, ← hf v]

-- Setting a known color contributes a fixed integer offset.
theorem icount_fixed (f : Nat → Color) (c k : Color) (v : Nat) (a : Int)
    (xs : List (Nat × Int)) (hk : f v = k) :
    icount f c ((v,a)::xs) = (if k = c then a else 0) + icount f c xs := by
  simp [icount,hk]

theorem icount_positive (f : Nat → Color) (c : Color) (xs : List Nat) :
    icount f c (xs.map fun v => (v,1)) = Int.ofNat ((xs.map f).count c) := by
  induction xs with
  | nil => rfl
  | cons v xs ih =>
    by_cases h : f v = c <;> simp [icount,h] at * <;> omega

theorem icount_negative (f : Nat → Color) (c : Color) (xs : List Nat) :
    icount f c (xs.map fun v => (v,-1)) = -Int.ofNat ((xs.map f).count c) := by
  induction xs with
  | nil => rfl
  | cons v xs ih =>
    by_cases h : f v = c <;> simp [icount,h] at * <;> omega

theorem histogram_difference_iff (f : Nat → Color) (xs ys : List Nat) :
    hist (xs.map f) = hist (ys.map f) ↔
    ∀ c, icount f c ((xs.map fun v => (v,1)) ++ (ys.map fun v => (v,-1))) = 0 := by
  constructor
  · intro h c
    rw [icount_append,icount_positive,icount_negative]
    have hc := congrFun h c
    simp [hist] at hc
    rw [hc]
    omega
  · intro h
    funext c
    specialize h c
    rw [icount_append,icount_positive,icount_negative] at h
    simp only [hist]
    have he : Int.ofNat ((xs.map f).count c) = Int.ofNat ((ys.map f).count c) := by
      exact Int.eq_of_sub_eq_zero (by simpa [Int.sub_eq_add_neg] using h)
    exact Int.ofNat.inj he

-- The selected-class common base translates the residual histogram.
theorem hist_append (xs ys : List Color) (c : Color) :
    hist (xs ++ ys) c = hist xs c + hist ys c := by
  simp [hist,List.count_append]

theorem translated_histogram_collision (b₁ b₂ r₁ r₂ : List Color) :
    hist (b₁ ++ r₁) = hist (b₂ ++ r₂) ↔
    ∀ c, hist b₁ c + hist r₁ c = hist b₂ c + hist r₂ c := by
  constructor
  · intro h c
    simpa only [hist_append] using congrFun h c
  · intro h
    funext c
    simpa only [hist_append] using h c

#print axioms pair_common_cancel
#print axioms pair_mono_forced
#print axioms pair_hist_iff
#print axioms icount_root
#print axioms icount_merge
#print axioms icount_cancel
#print axioms icount_fixed
#print axioms histogram_difference_iff
#print axioms translated_histogram_collision
end SagesDirect37
