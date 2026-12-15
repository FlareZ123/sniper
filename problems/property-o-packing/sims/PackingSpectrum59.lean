import Std

set_option maxHeartbeats 0

namespace PackingSpectrum59

def wcount (xs : List α) (w : α → Nat) (p : α → Bool) : Nat :=
  match xs with
  | [] => 0
  | x::rest => (if p x then w x else 0) + wcount rest w p

theorem wcount_mono (xs : List α) (w : α → Nat) (p q : α → Bool)
    (h : ∀ x ∈ xs, p x = true → q x = true) :
    wcount xs w p ≤ wcount xs w q := by
  induction xs with
  | nil => simp [wcount]
  | cons x xs ih =>
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hh := h x (by simp)
    simp only [wcount]
    cases hp : p x <;> cases hq : q x <;> simp_all <;> omega

theorem wcount_or_le (xs : List α) (w : α → Nat) (p q : α → Bool) :
    wcount xs w (fun x => p x || q x) ≤ wcount xs w p + wcount xs w q := by
  induction xs with
  | nil => simp [wcount]
  | cons x xs ih =>
    simp only [wcount]
    by_cases hp : p x = true <;> by_cases hq : q x = true <;> simp [hp,hq] <;> omega

theorem wcount_complement (xs : List α) (w : α → Nat) (p : α → Bool) :
    wcount xs w p + wcount xs w (fun x => !p x) =
      wcount xs w (fun _ => true) := by
  induction xs with
  | nil => simp [wcount]
  | cons x xs ih =>
    simp only [wcount]
    by_cases hp : p x = true <;> simp [hp] <;> omega

-- Weighted union bound for arbitrary finite support of a nonnegative measure.
theorem scaled_union_bound (xs : List α) (w : α → Nat)
    (ds : List β) (hit : β → α → Bool) (scale cap : Nat)
    (hm : ∀ d ∈ ds, scale * wcount xs w (hit d) ≤ cap) :
    scale * wcount xs w (fun x => ds.any (fun d => hit d x))
      ≤ ds.length * cap := by
  induction ds with
  | nil =>
    simp only [List.any_nil, List.length_nil, Nat.zero_mul]
    have hz : wcount xs w (fun _ => false) = 0 := by
      induction xs with
      | nil => rfl
      | cons x xs ih => simp [wcount,ih]
    simp [hz]
  | cons d ds ih =>
    have hd := hm d (by simp)
    have ht := ih (fun a ha => hm a (by simp [ha]))
    have hu := wcount_or_le xs w (hit d) (fun x => ds.any (fun a => hit a x))
    have hmul := Nat.mul_le_mul_left scale hu
    simp only [Nat.mul_add] at hmul
    simp only [List.any_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

-- A private distinguishing subface survives any enlargement within its edge.
def Distinguishes (D : List α) (others : List (List α)) : Prop :=
  ∀ f ∈ others, ∃ d ∈ D, d ∉ f

theorem distinguishes_upward {D T : List α} {others : List (List α)}
    (hd : Distinguishes D others) (hDT : ∀ d ∈ D, d ∈ T) :
    Distinguishes T others := by
  intro f hf
  obtain ⟨d,hD,hn⟩ := hd f hf
  exact ⟨d,hDT d hD,hn⟩

theorem missing_distinguishing_vertex {D T J : List α} {others : List (List α)}
    (hd : Distinguishes D others)
    (hpart : ∀ d ∈ D, d ∈ T ∨ d ∈ J)
    (hn : ¬ Distinguishes T others) :
    ∃ d ∈ D, d ∈ J := by
  classical
  by_cases h : ∃ d ∈ D, d ∈ J
  · exact h
  · exfalso
    apply hn
    apply distinguishes_upward hd
    intro d hD
    rcases hpart d hD with ht | hj
    · exact ht
    · exact (h ⟨d,hD,hj⟩).elim

-- In the projection application, xs indexes omitted-coordinate sets J;
-- privatePred means the retained face is not in another edge.
-- The exact single-coordinate marginal is 2/(k+1), in common-denominator form.
theorem private_loss_bound (xs : List α) (w : α → Nat)
    (ds : List β) (hit : β → α → Bool) (privatePred : α → Bool)
    (k D : Nat)
    (hprivate : ∀ x ∈ xs, privatePred x = false →
      ds.any (fun d => hit d x) = true)
    (hm : ∀ d ∈ ds, (k+1) * wcount xs w (hit d) ≤ 2*D) :
    (k+1) * wcount xs w (fun x => !privatePred x)
      ≤ 2*ds.length*D := by
  have h := wcount_mono xs w (fun x => !privatePred x)
    (fun x => ds.any (fun d => hit d x)) (by
      intro x hx hh
      exact hprivate x hx (by simpa using hh))
  have hs := Nat.mul_le_mul_left (k+1) h
  have hu := scaled_union_bound xs w ds hit (k+1) (2*D) hm
  have he : ds.length * (2*D) = 2*ds.length*D := by
    ac_rfl
  omega

#print axioms wcount_mono
#print axioms wcount_or_le
#print axioms wcount_complement
#print axioms scaled_union_bound
#print axioms distinguishes_upward
#print axioms missing_distinguishing_vertex
#print axioms private_loss_bound

end PackingSpectrum59
