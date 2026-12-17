import Lean
namespace Balance150

theorem max_on_nonempty {α : Type} (xs : List α) (P : α → Prop) (f : α → Rat)
    (h : ∃ a ∈ xs, P a) : ∃ a ∈ xs, P a ∧ ∀ b ∈ xs, P b → f b <= f a := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    by_cases hxs : ∃ b ∈ xs, P b
    · obtain ⟨p,hp,hP,hmax⟩ := ih hxs
      by_cases ha : P a
      · by_cases hf : f p <= f a
        · refine ⟨a, by simp, ha, ?_⟩
          intro b hb hPb
          rcases List.mem_cons.mp hb with rfl | hb
          · grind
          · have hh := hmax b hb hPb
            grind
        · refine ⟨p, by simp [hp], hP, ?_⟩
          intro b hb hPb
          rcases List.mem_cons.mp hb with rfl | hb
          · grind
          · exact hmax b hb hPb
      · refine ⟨p, by simp [hp], hP, ?_⟩
        intro b hb hPb
        rcases List.mem_cons.mp hb with rfl | hb
        · exact False.elim (ha hPb)
        · exact hmax b hb hPb
    · have ha : P a := by
        obtain ⟨b,hb,hbP⟩ := h
        rcases List.mem_cons.mp hb with rfl | hb
        · exact hbP
        · exact False.elim (hxs ⟨b,hb,hbP⟩)
      refine ⟨a, by simp, ha, ?_⟩
      intro b hb hbP
      rcases List.mem_cons.mp hb with rfl | hb
      · grind
      · exact False.elim (hxs ⟨b,hb,hbP⟩)

theorem slope_certificate (xs : List (Rat × Rat))
    (hz : ∀ p ∈ xs, p.1 = 0 → p.2 <= 0)
    (hc : ∀ p ∈ xs, ∀ q ∈ xs, 0 < p.1 → q.1 < 0 →
      p.1*q.2 <= q.1*p.2) :
    ∃ r : Rat, ∀ p ∈ xs, p.2 <= r*p.1 := by
  by_cases hpos : ∃ p ∈ xs, 0 < p.1
  · obtain ⟨p,hp,hp1,hmax⟩ := max_on_nonempty xs (fun x => 0 < x.1) (fun x => x.2/x.1) hpos
    let r := p.2/p.1
    have hr : r*p.1 = p.2 := Rat.div_mul_cancel (by grind)
    refine ⟨r, ?_⟩
    intro q hq
    by_cases hq1 : 0 < q.1
    · have h := hmax q hq hq1
      have hh := Rat.mul_le_mul_of_nonneg_right h (by grind : 0 <= q.1)
      have hcan : q.2/q.1*q.1 = q.2 := Rat.div_mul_cancel (by grind)
      grind
    · by_cases hq0 : q.1 = 0
      · have h := hz q hq hq0
        grind
      · have hqneg : q.1 < 0 := by grind
        have h := hc p hp q hq hp1 hqneg
        by_cases hgood : q.2 <= r*q.1
        · exact hgood
        · have hh : r*q.1 < q.2 := by grind
          have hh' := Rat.mul_lt_mul_of_pos_right hh hp1
          have he : r*q.1*p.1 = q.1*(r*p.1) := by grind
          rw [he, hr] at hh'
          have hrev : q.2*p.1 = p.1*q.2 := by grind
          rw [hrev] at hh'
          grind
  · by_cases hneg : ∃ p ∈ xs, p.1 < 0
    · obtain ⟨p,hp,hp1,hmax⟩ := max_on_nonempty xs (fun x => x.1 < 0) (fun x => -(x.2/x.1)) hneg
      let r := p.2/p.1
      refine ⟨r, ?_⟩
      intro q hq
      by_cases hq0 : q.1 = 0
      · have h := hz q hq hq0
        grind
      · have hqneg : q.1 < 0 := by
          by_cases hgood : q.1 < 0
          · exact hgood
          · have hqpos : 0 < q.1 := by grind
            exact False.elim (hpos ⟨q,hq,hqpos⟩)
        have h := hmax q hq hqneg
        have hh : r <= q.2/q.1 := by grind
        have hh' := Rat.mul_le_mul_of_nonneg_right hh (by grind : 0 <= -q.1)
        have hcan : q.2/q.1*q.1 = q.2 := Rat.div_mul_cancel (by grind)
        grind
    · refine ⟨0, ?_⟩
      intro q hq
      have hq0 : q.1 = 0 := by
        by_cases hgood : q.1 = 0
        · exact hgood
        · by_cases hp : 0 < q.1
          · exact False.elim (hpos ⟨q,hq,hp⟩)
          · exact False.elim (hneg ⟨q,hq,by grind⟩)
      have h := hz q hq hq0
      grind

def mix (xs : List (Rat × Rat × Rat)) : Rat × Rat :=
  xs.foldr (fun p a => (p.1*p.2.1+a.1,p.1*p.2.2+a.2)) (0,0)

theorem mix_le (xs : List (Rat × Rat × Rat)) (r : Rat)
    (h : ∀ p ∈ xs, 0 <= p.1 ∧ p.2.2 <= r*p.2.1) :
    (mix xs).2 <= r*(mix xs).1 := by
  induction xs with
  | nil => simp [mix]
  | cons p xs ih =>
    have hp := h p (by simp)
    have hxs := ih (fun q hq => h q (by simp [hq]))
    have hh := Rat.mul_le_mul_of_nonneg_left hp.2 hp.1
    simp only [mix, List.foldr_cons] at *
    grind

theorem balanced_two_group_test (xs : List (Rat × Rat × Rat))
    (hw : ∀ p ∈ xs, 0 <= p.1)
    (hz : ∀ p ∈ xs, p.2.1 = 0 → p.2.2 <= 0)
    (hc : ∀ p ∈ xs, ∀ q ∈ xs, 0 < p.2.1 → q.2.1 < 0 →
       p.2.1*q.2.2 <= q.2.1*p.2.2)
    (hb : (mix xs).1 = 0) : (mix xs).2 <= 0 := by
  let ys := xs.map Prod.snd
  have hz' : ∀ p ∈ ys, p.1 = 0 → p.2 <= 0 := by
    intro p hp h
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    exact hz q hq h
  have hc' : ∀ p ∈ ys, ∀ q ∈ ys, 0 < p.1 → q.1 < 0 → p.1*q.2 <= q.1*p.2 := by
    intro p hp q hq hp1 hq1
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hp
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hq
    exact hc a ha b hb hp1 hq1
  obtain ⟨r,hr⟩ := slope_certificate ys hz' hc'
  have h := mix_le xs r (fun p hp => ⟨hw p hp,hr p.2 (List.mem_map.mpr ⟨p,hp,rfl⟩)⟩)
  grind

#print axioms max_on_nonempty
#print axioms slope_certificate
#print axioms mix_le
#print axioms balanced_two_group_test
end Balance150
