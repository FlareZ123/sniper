import Std

namespace Rotation82

variable {V : Type} [DecidableEq V]
variable (arc : V → V → Prop)

def Dom (s : List V) : Prop := ∀ v, v ∈ s ∨ ∃ u ∈ s, arc u v
def Minimum (s : List V) : Prop := Dom arc s ∧ ∀ t, Dom arc t → s.length ≤ t.length
def Cover (s h : List V) : Prop := ∀ v, v ∉ s → ∃ u ∈ h, arc u v
def TraceEq (s : List V) (x y : V) : Prop := ∀ z ∈ s, arc z x ↔ arc z y
def Distinct (s xs : List V) : Prop := xs.Nodup ∧ (∀ x ∈ xs, x ∉ s) ∧
  ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y → ¬ TraceEq arc s x y

structure Split (h r : List V) : Prop where
  nodup : (h ++ r).Nodup
  min : Minimum arc (h ++ r)
  cover : Cover arc (h ++ r) h

theorem no_internal {h r : List V} (hs : Split arc h r) {x u : V}
    (hx : x ∈ r) (hu : u ∈ h ++ r) (hne : u ≠ x) : ¬ arc u x := by
  intro hux
  let s := h ++ r
  have hxs : x ∈ s := List.mem_append.mpr (Or.inr hx)
  have he : Dom arc (s.erase x) := by
    intro v
    by_cases hv : v ∈ s
    · by_cases hvx : v = x
      · subst v
        exact Or.inr ⟨u, (List.mem_erase_of_ne hne).mpr hu, hux⟩
      · exact Or.inl ((List.mem_erase_of_ne hvx).mpr hv)
    · obtain ⟨w, hw, hwv⟩ := hs.cover v hv
      have hwx : w ≠ x := by
        intro eq; subst w
        have hn := (List.nodup_append.mp hs.nodup).2.2 x hw x hx
        exact hn rfl
      exact Or.inr ⟨w, (List.mem_erase_of_ne hwx).mpr (List.mem_append.mpr (Or.inl hw)), hwv⟩
  have hlen := hs.min.2 (s.erase x) he
  have hl := List.length_erase_of_mem hxs
  have hp : 0 < s.length := List.length_pos_of_mem hxs
  change s.length ≤ (s.erase x).length at hlen
  omega

theorem no_double {h r : List V} (hs : Split arc h r) {x y w : V}
    (hx : x ∈ r) (hy : y ∈ r) (hxy : x ≠ y) (hw : w ∉ h ++ r) :
    ¬ (arc w x ∧ arc w y) := by
  rintro ⟨hwx,hwy⟩
  let s := h ++ r
  let t := w :: ((s.erase x).erase y)
  have hxs : x ∈ s := List.mem_append.mpr (Or.inr hx)
  have hys : y ∈ s := List.mem_append.mpr (Or.inr hy)
  have hye : y ∈ s.erase x := (List.mem_erase_of_ne (Ne.symm hxy)).mpr hys
  have hd : Dom arc t := by
    intro v
    by_cases hv : v ∈ s
    · by_cases hvx : v = x
      · subst v; exact Or.inr ⟨w, List.mem_cons_self, hwx⟩
      · by_cases hvy : v = y
        · subst v; exact Or.inr ⟨w, List.mem_cons_self, hwy⟩
        · exact Or.inl (List.mem_cons_of_mem _ ((List.mem_erase_of_ne hvy).mpr ((List.mem_erase_of_ne hvx).mpr hv)))
    · obtain ⟨u,hu,huv⟩ := hs.cover v hv
      have hux : u ≠ x := (List.nodup_append.mp hs.nodup).2.2 u hu x hx
      have huy : u ≠ y := (List.nodup_append.mp hs.nodup).2.2 u hu y hy
      exact Or.inr ⟨u, List.mem_cons_of_mem _ ((List.mem_erase_of_ne huy).mpr ((List.mem_erase_of_ne hux).mpr (List.mem_append.mpr (Or.inl hu)))), huv⟩
  have hlen := hs.min.2 t hd
  have hxlen := List.length_erase_of_mem hxs
  have hylen := List.length_erase_of_mem hye
  have hpos := List.length_pos_of_mem hye
  change s.length ≤ ((s.erase x).erase y).length + 1 at hlen
  omega

theorem pred_injective {h r : List V} (hs : Split arc h r) (f : V → V)
    (hf : ∀ x ∈ r, f x ∉ h ++ r ∧ arc (f x) x) :
    ∀ x ∈ r, ∀ y ∈ r, f x = f y → x = y := by
  intro x hx y hy he
  by_cases hn : x = y
  · exact hn
  · exact False.elim (no_double arc hs hx hy hn (hf x hx).1 ⟨(hf x hx).2, he.symm ▸ (hf y hy).2⟩)

theorem all_external {h r : List V} (hs : Split arc h r)
    (loopless : ∀ v, ¬ arc v v) {x u : V} (hx : x ∈ r) (hu : arc u x) :
    u ∉ h ++ r := by
  intro hum
  by_cases e : u = x
  · subst u; exact loopless x hu
  · exact no_internal arc hs hx hum e hu

theorem rotate {h r : List V} (hs : Split arc h r)
    (f : V → V) (hf : ∀ x ∈ r, f x ∉ h ++ r ∧ arc (f x) x) :
    Minimum arc (h ++ r.map f) ∧
    (∀ x ∈ r, x ∉ h ++ r.map f) ∧
    (∀ x ∈ r, ∀ z ∈ h ++ r.map f, arc z x ↔ z = f x) := by
  have hd : Dom arc (h ++ r.map f) := by
    intro v
    by_cases vh : v ∈ h
    · exact Or.inl (List.mem_append.mpr (Or.inl vh))
    · by_cases vr : v ∈ r
      · exact Or.inr ⟨f v, List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨v,vr,rfl⟩)), (hf v vr).2⟩
      · obtain ⟨u,hu,huv⟩ := hs.cover v (by simp [List.mem_append,vh,vr])
        exact Or.inr ⟨u, List.mem_append.mpr (Or.inl hu),huv⟩
  refine ⟨⟨hd, ?_⟩, ?_, ?_⟩
  · intro t ht
    have hl := hs.min.2 t ht
    simpa using hl
  · intro x hx hxm
    rcases List.mem_append.mp hxm with hm | hm
    · exact (List.nodup_append.mp hs.nodup).2.2 x hm x hx rfl
    · obtain ⟨y,hy,hyx⟩ := List.mem_map.mp hm
      exact (hf y hy).1 (hyx ▸ List.mem_append.mpr (Or.inr hx))
  · intro x hx z hz
    constructor
    · intro hzx
      rcases List.mem_append.mp hz with hz | hz
      · have hne := (List.nodup_append.mp hs.nodup).2.2 z hz x hx
        exact False.elim (no_internal arc hs hx (List.mem_append.mpr (Or.inl hz)) hne hzx)
      · obtain ⟨y,hy,hyz⟩ := List.mem_map.mp hz
        by_cases ey : y = x
        · simpa [ey] using hyz.symm
        · exact False.elim (no_double arc hs hy hx ey (hf y hy).1 ⟨(hf y hy).2, hyz ▸ hzx⟩)
    · intro eq
      rw [eq]; exact (hf x hx).2

theorem strong_scalar (g p a c t1 t2 ba bb bc : Nat)
    (ha : a + t1 = p) (hc : c + t2 = p) (_hca : c ≤ a)
    (hcover : g ≤ p + c)
    (hba : ba + c ≤ a + t1)
    (hbb : bb + c ≤ a + 2*t2)
    (hbc : bc + c ≤ a + 2*t1)
    (hpaths : c ≤ ba+bb+bc) : 6*g ≤ 11*p := by omega

theorem stability_scalar (g p a c t1 t2 ba bb bc o tau : Nat)
    (ha : a + t1 = p) (hc : c + t2 = p) (_hca : c ≤ a)
    (hcover : g ≤ p + c)
    (hba : ba + c ≤ a + t1)
    (hbb : bb + c ≤ a + 2*t2)
    (hbc : bc + c ≤ a + 2*t1)
    (hpaths : c ≤ ba+bb+bc+o) (hcycles : 3*o ≤ c+2*tau) :
    17*g ≤ 32*p+2*tau := by omega

#print axioms no_internal
#print axioms no_double
#print axioms pred_injective
#print axioms all_external
#print axioms rotate
#print axioms strong_scalar
#print axioms stability_scalar
end Rotation82
