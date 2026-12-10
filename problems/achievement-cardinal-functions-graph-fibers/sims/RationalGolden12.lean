import Std
import Std.Tactic

namespace RationalGolden12

def digit (d : Nat) : Rat := if d=0 then 0 else if d=1 then 1 else if d=2 then 11/4 else 15/4

def Next (x : Rat) (d : Nat) : Rat := (5/2)*x - digit d

def Valid (x : Rat) (d : Nat) : Prop := d<4 ∧ 0≤Next x d ∧ Next x d≤5/2

def Interior (x : Rat) : Prop := 0<x ∧ x<5/2

def Single (x : Rat) (d : Nat) : Prop := Valid x d ∧ ∀ e, Valid x e → e=d

theorem digit_cases {d : Nat} (hd : d<4) : d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by omega

theorem intervals (x : Rat) (d : Nat) : Valid x d ↔
    (d=0 ∧ 0≤x ∧ x≤1) ∨ (d=1 ∧ 2/5≤x ∧ x≤7/5) ∨
    (d=2 ∧ 11/10≤x ∧ x≤21/10) ∨ (d=3 ∧ 3/2≤x ∧ x≤5/2) := by
  by_cases h0 : d=0
  · subst d; simp [Valid,Next,digit]; grind
  by_cases h1 : d=1
  · subst d; simp [Valid,Next,digit]; grind
  by_cases h2 : d=2
  · subst d; simp [Valid,Next,digit]; grind
  by_cases h3 : d=3
  · subst d; simp [Valid,Next,digit]; grind
  · have hh : ¬ d<4 := by omega
    simp [Valid,hh,h0,h1,h2,h3]

theorem cover {x : Rat} (hx : 0≤x ∧ x≤5/2) : ∃ d, Valid x d := by
  by_cases h0 : x≤1
  · exact ⟨0, (intervals x 0).2 (Or.inl ⟨rfl,hx.1,h0⟩)⟩
  by_cases h1 : x≤7/5
  · refine ⟨1,(intervals x 1).2 (Or.inr (Or.inl ⟨rfl,?_,h1⟩))⟩; grind
  by_cases h2 : x≤21/10
  · refine ⟨2,(intervals x 2).2 (Or.inr (Or.inr (Or.inl ⟨rfl,?_,h2⟩)))⟩; grind
  · refine ⟨3,(intervals x 3).2 (Or.inr (Or.inr (Or.inr ⟨rfl,?_,hx.2⟩)))⟩; grind

theorem strict_cover {x : Rat} (hx : Interior x) : ∃ d, d<4 ∧ Interior (Next x d) := by
  unfold Interior at hx ⊢
  by_cases h0 : x<1
  · refine ⟨0,by decide,?_⟩; unfold Next digit; simp; grind
  by_cases h1 : x<7/5
  · refine ⟨1,by decide,?_⟩; unfold Next digit; simp; grind
  by_cases h2 : x<21/10
  · refine ⟨2,by decide,?_⟩; unfold Next digit; simp; grind
  · refine ⟨3,by decide,?_⟩; unfold Next digit; simp; grind

theorem single_region {x : Rat} {d : Nat} (hx : Interior x) (h : Single x d) :
    (d=0 ∧ 0<x ∧ x<2/5) ∨ (d=1 ∧ 1<x ∧ x<11/10) ∨
    (d=2 ∧ 7/5<x ∧ x<3/2) ∨ (d=3 ∧ 21/10<x ∧ x<5/2) := by
  have hvalid := (intervals x d).1 h.1
  have e0 := (intervals x 0)
  have e1 := (intervals x 1)
  have e2 := (intervals x 2)
  have e3 := (intervals x 3)
  have h0 := h.2 0
  have h1 := h.2 1
  have h2 := h.2 2
  have h3 := h.2 3
  unfold Interior at hx
  grind

theorem overlap_lower {x : Rat} (hx : 2/5≤x ∧ x≤1) : Valid x 0 ∧ Valid x 1 := by
  constructor <;> rw [intervals] <;> grind

theorem overlap_upper {x : Rat} (hx : 3/2≤x ∧ x≤21/10) : Valid x 2 ∧ Valid x 3 := by
  constructor <;> rw [intervals] <;> grind

theorem middle_one_branches {x : Rat} (hx : 1<x ∧ x<11/10) :
    Valid (Next x 1) 2 ∧ Valid (Next x 1) 3 := by
  apply overlap_upper
  unfold Next digit; simp; grind

theorem middle_two_branches {x : Rat} (hx : 7/5<x ∧ x<3/2) :
    Valid (Next x 2) 0 ∧ Valid (Next x 2) 1 := by
  apply overlap_lower
  unfold Next digit; simp; grind

theorem lower_stays {x : Rat} {d : Nat} (hx : 0<x ∧ x<2/5)
    (h : Single (Next x 0) d) : d=0 ∧ 0<Next x 0 ∧ Next x 0<2/5 := by
  have hy : Interior (Next x 0) := by unfold Interior Next digit; simp; grind
  have hr := single_region hy h
  unfold Next digit at hr ⊢; simp at hr ⊢; grind

theorem upper_stays {x : Rat} {d : Nat} (hx : 21/10<x ∧ x<5/2)
    (h : Single (Next x 3) d) : d=3 ∧ 21/10<Next x 3 ∧ Next x 3<5/2 := by
  have hy : Interior (Next x 3) := by unfold Interior Next digit; simp; grind
  have hr := single_region hy h
  unfold Next digit at hr ⊢; simp at hr ⊢; grind

theorem zero_endpoint (d : Nat) : Valid 0 d ↔ d=0 := by rw [intervals]; grind

theorem max_endpoint (d : Nat) : Valid (5/2) d ↔ d=3 := by rw [intervals]; grind

theorem at_one (d : Nat) : Valid 1 d ↔ d=0 ∨ d=1 := by rw [intervals]; grind

theorem at_three_halves (d : Nat) : Valid (3/2) d ↔ d=2 ∨ d=3 := by rw [intervals]; grind

theorem critical_values : Next 1 0=5/2 ∧ Next 1 1=3/2 ∧ Next (3/2) 2=1 ∧ Next (3/2) 3=0 := by simp [Next,digit] <;> grind

theorem endpoint_values : Next 0 0=0 ∧ Next (5/2) 3=5/2 := by simp [Next,digit] <;> grind

theorem word_collision : (digit 1)/(5/2) + (digit 0)/(5/2)^2 + (digit 0)/(5/2)^3 =
    (digit 0)/(5/2) + (digit 1)/(5/2)^2 + (digit 3)/(5/2)^3 := by simp [digit] <;> grind

-- An exact admissible residual path (not a truncated approximation).
def Path (s : Nat → Rat) (d : Nat → Nat) : Prop :=
  ∀ n, Valid (s n) (d n) ∧ s (n+1)=Next (s n) (d n)

theorem single_middle_impossible {x : Rat} {d e : Nat} (hx : Interior x)
    (h : Single x d) (he : Single (Next x d) e) :
    (d=0 ∧ 0<x ∧ x<2/5) ∨ (d=3 ∧ 21/10<x ∧ x<5/2) := by
  rcases single_region hx h with h0|h1|h2|h3
  · exact Or.inl h0
  · obtain ⟨rfl,hx1,hx2⟩ := h1
    have hb := middle_one_branches ⟨hx1,hx2⟩
    have h2 := he.2 2 hb.1
    have h3 := he.2 3 hb.2
    omega
  · obtain ⟨rfl,hx1,hx2⟩ := h2
    have hb := middle_two_branches ⟨hx1,hx2⟩
    have h0 := he.2 0 hb.1
    have h1 := he.2 1 hb.2
    omega
  · exact Or.inr h3

theorem arch_bound {x : Rat} (hx : 0<x) : ∃ n : Nat, 5/2 < (n : Rat)*x := by
  have hn := (Rat.lt_iff 0 x).1 hx
  simp at hn
  have hn1 : (1 : Int) ≤ x.num := by omega
  have hnum := Rat.intCast_le_intCast.mpr hn1
  change (1 : Rat) ≤ (x.num : Rat) at hnum
  have hd : 0<(x.den : Rat) := Rat.natCast_pos.mpr x.den_pos
  have he := Rat.num_divInt_den x
  rw [Rat.divInt_eq_div, Rat.intCast_natCast] at he
  have hm : x*(x.den : Rat) = (x.num : Rat) := calc
    x*(x.den : Rat) = ((x.num : Rat)/(x.den : Rat))*(x.den : Rat) := by rw [he]
    _ = (x.num : Rat) := Rat.div_mul_cancel (by grind)
  refine ⟨3*x.den,?_⟩
  rw [Rat.natCast_mul]
  grind

theorem growth_unbounded (s : Nat → Rat) (h0 : 0<s 0)
    (hs : ∀ n, s (n+1)=5/2*s n) : ∃ n, 5/2<s n := by
  have hb : ∀ n, ((n+1 : Nat) : Rat)*s 0 ≤ s n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hn0 : (1 : Nat) ≤ n+1 := by omega
      have hn := Rat.natCast_le_natCast.mpr hn0
      change (1 : Rat) ≤ ((n+1 : Nat) : Rat) at hn
      have hm := Rat.mul_le_mul_of_nonneg_right hn (Rat.le_of_lt h0)
      have he := hs (n+1-1)
      have hnext := hs (n+1-1)
      have he' : n+1-1=n := by omega
      rw [he'] at hnext
      simp only [Rat.natCast_add] at ih ⊢ hm
      grind
  obtain ⟨n,hn⟩ := arch_bound h0
  have hh := hb n
  simp only [Rat.natCast_add] at hh
  exact ⟨n,by grind⟩

theorem no_single_interior_path (s : Nat → Rat) (d : Nat → Nat)
    (hp : Path s d) (h0 : Interior (s 0)) : ¬ (∀ n, Single (s n) (d n)) := by
  intro hall
  have hfirst := hall 1
  rw [(hp 0).2] at hfirst
  rcases single_middle_impossible h0 (hall 0) hfirst with hl|hu
  · have hlow : ∀ n, d n=0 ∧ 0<s n ∧ s n<2/5 := by
      intro n; induction n with
      | zero => exact hl
      | succ n ih =>
        have hnext := hall (n+1)
        rw [(hp n).2,ih.1] at hnext
        have hs := lower_stays ih.2 hnext
        simpa [(hp n).2,ih.1] using hs
    have hstep : ∀ n, s (n+1)=5/2*s n := by
      intro n; rw [(hp n).2,(hlow n).1]; simp [Next,digit] <;> grind
    obtain ⟨n,hn⟩ := growth_unbounded s hl.2.1 hstep
    have h := (hlow n).2.2
    grind
  · have hhigh : ∀ n, d n=3 ∧ 21/10<s n ∧ s n<5/2 := by
      intro n; induction n with
      | zero => exact hu
      | succ n ih =>
        have hnext := hall (n+1)
        rw [(hp n).2,ih.1] at hnext
        have hs := upper_stays ih.2 hnext
        simpa [(hp n).2,ih.1] using hs
    let z := fun n => 5/2-s n
    have hz : 0<z 0 := by dsimp [z]; grind [hu.2.2]
    have hstep : ∀ n, z (n+1)=5/2*z n := by
      intro n; dsimp [z]; rw [(hp n).2,(hhigh n).1]; simp [Next,digit]; grind
    obtain ⟨n,hn⟩ := growth_unbounded z hz hstep
    have h := (hhigh n).2.1
    dsimp [z] at hn
    grind

def Critical (x : Rat) : Prop := x=0 ∨ x=1 ∨ x=3/2 ∨ x=5/2

theorem critical_step {x : Rat} {d : Nat} (hx : Critical x) (hd : Valid x d) :
    Critical (Next x d) := by
  rcases hx with rfl|rfl|rfl|rfl
  · rw [zero_endpoint] at hd; subst d; exact Or.inl endpoint_values.1
  · rw [at_one] at hd; rcases hd with rfl|rfl
    · exact Or.inr (Or.inr (Or.inr critical_values.1))
    · exact Or.inr (Or.inr (Or.inl critical_values.2.1))
  · rw [at_three_halves] at hd; rcases hd with rfl|rfl
    · exact Or.inr (Or.inl critical_values.2.2.1)
    · exact Or.inl critical_values.2.2.2
  · rw [max_endpoint] at hd; subst d; exact Or.inr (Or.inr (Or.inr endpoint_values.2))

theorem critical_path (s : Nat → Rat) (d : Nat → Nat) (hp : Path s d)
    (h0 : Critical (s 0)) : ∀ n, Critical (s n) := by
  intro n; induction n with
  | zero => exact h0
  | succ n ih => rw [(hp n).2]; exact critical_step ih (hp n).1

theorem critical_choice {x : Rat} {d e : Nat} (hx : Critical x)
    (hd : Valid x d) (he : Valid x e)
    (hs : Interior (Next x d) ↔ Interior (Next x e)) : d=e := by
  rcases hx with rfl|rfl|rfl|rfl
  · rw [zero_endpoint] at hd he; omega
  · rw [at_one] at hd he
    rcases hd with rfl|rfl <;> rcases he with rfl|rfl
    · rfl
    · unfold Interior at hs; rw [critical_values.1,critical_values.2.1] at hs; grind
    · unfold Interior at hs; rw [critical_values.1,critical_values.2.1] at hs; grind
    · rfl
  · rw [at_three_halves] at hd he
    rcases hd with rfl|rfl <;> rcases he with rfl|rfl
    · rfl
    · unfold Interior at hs; rw [critical_values.2.2.1,critical_values.2.2.2] at hs; grind
    · unfold Interior at hs; rw [critical_values.2.2.1,critical_values.2.2.2] at hs; grind
    · rfl
  · rw [max_endpoint] at hd he; omega

theorem critical_status_injective (s t : Nat → Rat) (d e : Nat → Nat)
    (hp : Path s d) (hq : Path t e) (h0 : Critical (s 0)) (heq : s 0=t 0)
    (hstat : ∀ n, Interior (s n) ↔ Interior (t n)) : s=t ∧ d=e := by
  have hs : ∀ n, s n=t n := by
    intro n; induction n with
    | zero => exact heq
    | succ n ih =>
      have hh := hstat (n+1)
      rw [(hp n).2,(hq n).2,← ih] at hh
      have hd := (hq n).1
      rw [← ih] at hd
      have hde := critical_choice (critical_path s d hp h0 n) (hp n).1 hd hh
      rw [(hp n).2,(hq n).2,ih,hde]
  refine ⟨funext hs,funext ?_⟩
  intro n
  have hh := hstat (n+1)
  rw [(hp n).2,(hq n).2,← hs n] at hh
  have hd := (hq n).1; rw [← hs n] at hd
  exact critical_choice (critical_path s d hp h0 n) (hp n).1 hd hh

theorem endpoint_absorbing (s : Nat → Rat) (d : Nat → Nat) (hp : Path s d)
    (n : Nat) (h : s n=0 ∨ s n=5/2) : ∀ k, s (n+k)=s n := by
  intro k; induction k with
  | zero => simp
  | succ k ih =>
    have hv := (hp (n+k)).1
    rw [ih] at hv
    rcases h with hz|hm
    · rw [hz,zero_endpoint] at hv
      rw [Nat.add_succ,(hp (n+k)).2,ih,hz,hv,endpoint_values.1]
    · rw [hm,max_endpoint] at hv
      rw [Nat.add_succ,(hp (n+k)).2,ih,hm,hv,endpoint_values.2]

#print axioms intervals
#print axioms cover
#print axioms strict_cover
#print axioms single_region
#print axioms overlap_lower
#print axioms overlap_upper
#print axioms middle_one_branches
#print axioms middle_two_branches
#print axioms lower_stays
#print axioms upper_stays
#print axioms zero_endpoint
#print axioms max_endpoint
#print axioms at_one
#print axioms at_three_halves
#print axioms critical_values
#print axioms endpoint_values
#print axioms word_collision
#print axioms single_middle_impossible
#print axioms arch_bound
#print axioms growth_unbounded
#print axioms no_single_interior_path
#print axioms critical_step
#print axioms critical_path
#print axioms critical_choice
#print axioms critical_status_injective
#print axioms endpoint_absorbing

end RationalGolden12
