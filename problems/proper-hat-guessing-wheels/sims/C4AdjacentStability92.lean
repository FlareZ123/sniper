import Std
set_option maxHeartbeats 2000000
namespace C4AdjacentStability92

/-- Integer algebra form of the adjacent marginal constraint. -/
theorem adjacent_expand (n l h s : Int)
    (H : (n-1-l)*(n-h) ≤ s*(2*n-l-h)) :
    l*(h-1) ≤ (n-1-s)*(l+h) - n*(n-1-2*s) := by
  grind

/-- A positive minimum on the larger marginal degree. -/
theorem high_bound (n l h s : Int) (hl : l ≤ h) (hs : 0 ≤ s)
    (H : (n-1-l)*(n-h) ≤ s*(2*n-l-h)) : n-2*s-1 ≤ h := by
  by_cases hc : n-2*s-1 ≤ h
  · exact hc
  · exfalso
    have hy : 2*s+2 ≤ n-h := by omega
    have hp : 0 < (n-h)*(n-h-2*s-1) := Int.mul_pos (by omega) (by omega)
    have hn : 0 ≤ (h-l)*(n-h-s) := Int.mul_nonneg (by omega) (by omega)
    grind


/-- Finite sums, with only the elementary properties needed for the counting bridge. -/
def sm (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum
@[simp] theorem sm_nil (f : α → Nat) : sm [] f = 0 := rfl
@[simp] theorem sm_cons (x : α) (xs : List α) (f : α → Nat) :
    sm (x::xs) f = f x + sm xs f := rfl

theorem sm_mono (xs : List α) (f g : α → Nat)
    (H : ∀ x ∈ xs, f x ≤ g x) : sm xs f ≤ sm xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := H x (by simp)
    have ht := ih (fun y hy => H y (by simp [hy]))
    simp only [sm_cons]
    omega

theorem sm_congr (xs : List α) (f g : α → Nat)
    (H : ∀ x ∈ xs, f x = g x) : sm xs f = sm xs g := by
  apply Nat.le_antisymm
  · exact sm_mono xs f g (fun x hx => Nat.le_of_eq (H x hx))
  · exact sm_mono xs g f (fun x hx => Nat.le_of_eq (H x hx).symm)

theorem sm_add (xs : List α) (f g : α → Nat) :
    sm xs (fun x => f x + g x) = sm xs f + sm xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sm_cons, ih]; omega

theorem sm_const (xs : List α) (c : Nat) : sm xs (fun _ => c) = c * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sm_cons, ih, List.length_cons, Nat.mul_add]; omega

theorem sm_swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    sm xs (fun x => sm ys (f x)) = sm ys (fun y => sm xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [sm_nil]; rw [sm_const]; simp
  | cons x xs ih =>
    simp only [sm_cons, sm_add, ih]

def bit (p : Bool) : Nat := if p then 1 else 0

theorem sm_bit (xs : List α) (p : α → Bool) :
    sm xs (fun x => bit (p x)) = xs.countP p := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sm_cons, List.countP_cons]; rw [ih]; unfold bit; omega

theorem count_neg (xs : List α) (p : α → Bool) :
    xs.countP p + xs.countP (fun x => !p x) = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.countP_cons, List.length_cons]
    cases p x <;> simp_all <;> omega

theorem count_subset (xs ys : List α) (p : α → Bool)
    (hd : xs.Nodup) (H : ∀ x ∈ xs, p x = true → x ∈ ys) :
    xs.countP p ≤ ys.length := by
  rw [List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset (List.Sublist.nodup List.filter_sublist hd)
  intro x hx
  obtain ⟨hm,hp⟩ := List.mem_filter.mp hx
  exact H x hm hp

/-- Each column misses at most its diagonal cell. -/
theorem count_ne_lower [DecidableEq α] (xs : List α) (hd : xs.Nodup) (a : α) :
    xs.length - 1 ≤ xs.countP (fun x => decide (x ≠ a)) := by
  have he : xs.countP (fun x => decide (x = a)) ≤ 1 := by
    apply count_subset xs [a] _ hd
    intro x hx h
    simpa using h
  have hn := count_neg xs (fun x => decide (x = a))
  have heq : xs.countP (fun x => !decide (x = a)) = xs.countP (fun x => decide (x ≠ a)) := by
    apply List.countP_congr
    intro x hx
    simp
  rw [heq] at hn
  omega

/-- Arbitrary row and column guess lists cover the legal off-diagonal cells.
This is the actual counting bridge, not an assumption of independence. -/
theorem local_cover_bound [DecidableEq α] (ds cs : List α) (hd : ds.Nodup) (hc : cs.Nodup)
    (U V : α → List α) (t u : Nat)
    (hu : ∀ d ∈ ds, (U d).length ≤ t) (hv : ∀ c ∈ cs, (V c).length ≤ u)
    (H : ∀ d ∈ ds, ∀ c ∈ cs, d ≠ c → c ∈ U d ∨ d ∈ V c) :
    (ds.length-1)*cs.length ≤ t*ds.length + u*cs.length := by
  let E := fun (d c : α) => bit (decide (d ≠ c))
  let F := fun (d c : α) => bit (decide (c ∈ U d))
  let G := fun (d c : α) => bit (decide (d ∈ V c))
  have hcell : ∀ d ∈ ds, ∀ c ∈ cs, E d c ≤ F d c + G d c := by
    intro d h1 c h2
    by_cases h : d = c
    · simp [E,h,bit]
    · rcases H d h1 c h2 h with hp|hp <;> simp [E,F,G,bit,h,hp]
  have hcover : sm ds (fun d => sm cs (E d)) ≤
      sm ds (fun d => sm cs (F d)) + sm ds (fun d => sm cs (G d)) := by
    have H' := sm_mono ds (fun d => sm cs (E d))
      (fun d => sm cs (fun c => F d c + G d c))
      (fun d hd' => sm_mono cs (E d) _ (hcell d hd'))
    have eq1 : sm ds (fun d => sm cs (fun c => F d c + G d c)) =
        sm ds (fun d => sm cs (F d) + sm cs (G d)) :=
      sm_congr ds _ _ (fun d _ => sm_add cs _ _)
    rwa [eq1,sm_add] at H'
  have hF : sm ds (fun d => sm cs (F d)) ≤ t*ds.length := by
    rw [← sm_const ds t]
    apply sm_mono
    intro d hd'
    unfold F
    rw [sm_bit]
    exact Nat.le_trans (count_subset cs (U d) _ hc (fun c _ h => of_decide_eq_true h)) (hu d hd')
  have hG : sm ds (fun d => sm cs (G d)) ≤ u*cs.length := by
    rw [sm_swap, ← sm_const cs u]
    apply sm_mono
    intro c hc'
    unfold G
    rw [sm_bit]
    exact Nat.le_trans (count_subset ds (V c) _ hd (fun d _ h => of_decide_eq_true h)) (hv c hc')
  have hE : (ds.length-1)*cs.length ≤ sm ds (fun d => sm cs (E d)) := by
    rw [sm_swap, ← sm_const cs (ds.length-1)]
    apply sm_mono
    intro c hc'
    unfold E
    rw [sm_bit]
    exact count_ne_lower ds hd c
  omega


abbrev Rule (q : Nat) := Fin q → Fin q → List (Fin q)
def cap (s : Nat) (R : Rule q) : Prop := ∀ b d, (R b d).length ≤ s

/-- The four edge inequalities, with opposite players seeing identical ordered pairs. -/
def wins (A B C D : Rule q) : Prop :=
  ∀ a b c d, a ≠ b → b ≠ c → c ≠ d → d ≠ a →
    a ∈ A b d ∨ b ∈ B a c ∨ c ∈ C b d ∨ d ∈ D a c

def colors (q : Nat) := List.finRange q
def eligible (a : Fin q) := (colors q).erase a

theorem eligible_len (a : Fin q) : (eligible a).length = q-1 := by
  unfold eligible colors
  rw [List.length_erase_of_mem (List.mem_finRange a), List.length_finRange]

theorem eligible_mem (a d : Fin q) : d ∈ eligible a ↔ d ≠ a := by
  unfold eligible colors
  rw [List.Nodup.mem_erase_iff (List.nodup_finRange q)]
  simp [List.mem_finRange]

theorem eligible_nodup (a : Fin q) : (eligible a).Nodup :=
  List.Nodup.erase a (List.nodup_finRange q)

def hit (R : Rule q) (a b d : Fin q) : Bool :=
  decide (a ≠ b ∧ d ≠ a ∧ a ∈ R b d)

def marginal (R : Rule q) (a b : Fin q) : Nat :=
  sm (colors q) (fun d => bit (hit R a b d))

def misses (R : Rule q) (a b : Fin q) : List (Fin q) :=
  (eligible a).filter (fun d => !decide (a ∈ R b d))

theorem marginal_count (R : Rule q) (a b : Fin q) (hab : a ≠ b) :
    marginal R a b = (eligible a).countP (fun d => decide (a ∈ R b d)) := by
  unfold marginal
  rw [sm_bit]
  unfold eligible colors
  rw [List.Nodup.erase_eq_filter (List.nodup_finRange q), List.countP_filter]
  apply List.countP_congr
  intro d hd
  simp [hit, hab, and_comm]

theorem marginal_misses (R : Rule q) (a b : Fin q) (hab : a ≠ b) :
    marginal R a b + (misses R a b).length = q-1 := by
  rw [marginal_count R a b hab]
  unfold misses
  rw [← List.countP_eq_length_filter]
  rw [count_neg, eligible_len]

theorem misses_nodup (R : Rule q) (a b : Fin q) : (misses R a b).Nodup :=
  List.Sublist.nodup List.filter_sublist (eligible_nodup a)

theorem misses_mem (R : Rule q) (a b d : Fin q) : d ∈ misses R a b ↔ d ≠ a ∧ a ∉ R b d := by
  simp [misses,eligible_mem]

/-- Literal winning rules imply both sorted versions of the adjacent cut inequality. -/
theorem literal_adjacent (A B C D : Rule q) (s : Nat) (hC : cap s C) (hD : cap s D)
    (H : wins A B C D) (a b : Fin q) (hab : a ≠ b) :
    let x := q-1-marginal A a b
    let y := q-1-marginal B b a
    (x-1)*y ≤ s*x+s*y ∧ x*(y-1) ≤ s*x+s*y := by
  have h1 := marginal_misses A a b hab
  have h2 := marginal_misses B b a (Ne.symm hab)
  let ds := misses A a b
  let cs := misses B b a
  have hx : q-1-marginal A a b = ds.length := by dsimp [ds]; omega
  have hy : q-1-marginal B b a = cs.length := by dsimp [cs]; omega
  dsimp
  rw [hx,hy]
  have hcover : ∀ d ∈ ds, ∀ c ∈ cs, d ≠ c → c ∈ C b d ∨ d ∈ D a c := by
    intro d hd c hc hdc
    obtain ⟨hda,ham⟩ := (misses_mem A a b d).mp hd
    obtain ⟨hcb,hbm⟩ := (misses_mem B b a c).mp hc
    exact (H a b c d hab (Ne.symm hcb) (Ne.symm hdc) hda).resolve_left ham |>.resolve_left hbm
  constructor
  · exact local_cover_bound ds cs (misses_nodup A a b) (misses_nodup B b a) (C b) (D a) s s
      (fun d _ => hC b d) (fun c _ => hD a c) hcover
  · have hs := local_cover_bound cs ds (misses_nodup B b a) (misses_nodup A a b) (D a) (C b) s s
      (fun c _ => hD a c) (fun d _ => hC b d) (fun c hc d hd hn => (hcover d hd c hc (Ne.symm hn)).symm)
    rw [Nat.mul_comm (cs.length-1) ds.length] at hs
    omega

/-- No legal view can contribute more distinct successful colors than its list length. -/
theorem hit_count_cap (R : Rule q) (s : Nat) (H : cap s R) (b d : Fin q) :
    sm (colors q) (fun a => bit (hit R a b d)) ≤ s := by
  rw [sm_bit]
  apply Nat.le_trans (count_subset (colors q) (R b d) _ (List.nodup_finRange q) ?_) (H b d)
  intro a ha h
  exact (of_decide_eq_true h).2.2

theorem marginal_total (R : Rule q) (s : Nat) (H : cap s R) :
    sm (colors q) (fun a => sm (colors q) (marginal R a)) ≤ s*q*q := by
  unfold marginal
  rw [sm_swap]
  apply Nat.le_trans (sm_mono (colors q) _ (fun _ => s*q) ?_)
  · rw [sm_const, colors, List.length_finRange]
    try exact Nat.le_refl _
  · intro b hb
    rw [sm_swap]
    apply Nat.le_trans (sm_mono (colors q) _ (fun _ => s) (fun d _ => hit_count_cap R s H b d))
    rw [sm_const, colors, List.length_finRange]
    try exact Nat.le_refl _

theorem marginal_le (R : Rule q) (a b : Fin q) (hab : a ≠ b) : marginal R a b ≤ q-1 := by
  have H := marginal_misses R a b hab
  omega

/-- Complete arithmetic check at q=12,s=3. -/
theorem q12_pair : ∀ a b : Fin 12,
    ((11-a.val)-1)*(11-b.val) ≤ 3*(11-a.val)+3*(11-b.val) →
    (11-a.val)*((11-b.val)-1) ≤ 3*(11-a.val)+3*(11-b.val) →
    7 ≤ a.val+b.val := by decide

/-- Literal, arbitrary-rule exclusion. Guess lists may contain illegal colors or duplicates. -/
theorem no_win_12_3 (A B C D : Rule 12)
    (hA : cap 3 A) (hB : cap 3 B) (hC : cap 3 C) (hD : cap 3 D) :
    ¬ wins A B C D := by
  intro H
  have hpair : ∀ a b : Fin 12, 7*bit (decide (a ≠ b)) ≤ marginal A a b + marginal B b a := by
    intro a b
    by_cases hab : a = b
    · simp [bit,hab]
    · have h := literal_adjacent A B C D 3 hC hD H a b hab
      let ma : Fin 12 := ⟨marginal A a b, by have := marginal_le A a b hab; omega⟩
      let mb : Fin 12 := ⟨marginal B b a, by have := marginal_le B b a (Ne.symm hab); omega⟩
      have hp := q12_pair ma mb h.1 h.2
      simpa [bit,hab,ma,mb] using hp
  have hsum := sm_mono (colors 12) (fun a => sm (colors 12) (fun b => 7*bit (decide (a ≠ b))))
    (fun a => sm (colors 12) (fun b => marginal A a b + marginal B b a))
    (fun a _ => sm_mono (colors 12) _ _ (fun b _ => hpair a b))
  have hL : sm (colors 12) (fun a => sm (colors 12) (fun b => 7*bit (decide (a ≠ b)))) = 924 := by decide
  have hR : sm (colors 12) (fun a => sm (colors 12) (fun b => marginal A a b + marginal B b a)) =
      sm (colors 12) (fun a => sm (colors 12) (marginal A a)) +
      sm (colors 12) (fun b => sm (colors 12) (marginal B b)) := by
    have he := sm_congr (colors 12) (fun a => sm (colors 12) (fun b => marginal A a b + marginal B b a))
      (fun a => sm (colors 12) (marginal A a) + sm (colors 12) (fun b => marginal B b a))
      (fun a _ => sm_add (colors 12) _ _)
    rw [he,sm_add]
    rw [sm_swap (colors 12) (colors 12) (fun a b => marginal B b a)]
  rw [hL,hR] at hsum
  have ha := marginal_total A 3 hA
  have hb := marginal_total B 3 hB
  omega


/-- The nonnegative low-high product leaves an integer margin budget. -/
theorem adjacent_slack (n l h s : Int) (hl : 0 ≤ l) (hlh : l ≤ h) (hs : 0 ≤ s)
    (H : (n-1-l)*(n-h) ≤ s*(2*n-l-h)) :
    (n-2*s-2)*l ≤ (n-1-s)*(l+h) - n*(n-1-2*s) := by
  have hh := high_bound n l h s hlh hs H
  have he := adjacent_expand n l h s H
  have hp := Int.mul_nonneg hl (show 0 ≤ h-1-(n-2*s-2) by omega)
  grind

/-- The high-high submatrix estimate, cleared of rational denominators. -/
theorem matrix_product_bound (n a k m h1 h2 p1 p2 : Int)
    (hn : 0 ≤ n) (ha : 0 ≤ a) (hk : 0 ≤ k) (hm : 0 ≤ m)
    (hh1 : 0 ≤ h1 ∧ h1 ≤ n) (hh2 : 0 ≤ h2 ∧ h2 ≤ n)
    (hp1 : 0 ≤ p1) (hp2 : 0 ≤ p2)
    (H1 : k*h1 ≤ a*(m+p1)) (H2 : k*h2 ≤ a*(m+p2)) :
    k*k*h1*h2 ≤ a*a*m*m+n*a*k*(p1+p2) := by
  by_cases H : a*m ≤ k*n
  · have hh2k : 0 ≤ k*h2 := Int.mul_nonneg hk hh2.1
    have ham : 0 ≤ a*m := Int.mul_nonneg ha hm
    have hpa1 : 0 ≤ a*p1 := Int.mul_nonneg ha hp1
    have hpa2 : 0 ≤ a*p2 := Int.mul_nonneg ha hp2
    have h1' : 0 ≤ a*(m+p1)-k*h1 := by omega
    have h2' : 0 ≤ a*(m+p2)-k*h2 := by omega
    have I1 := Int.mul_nonneg hh2k h1'
    have I2 := Int.mul_nonneg ham h2'
    have I3 := Int.mul_nonneg (Int.mul_nonneg hk (show 0 ≤ n-h2 by omega)) hpa1
    have I4 := Int.mul_nonneg (show 0 ≤ k*n-a*m by omega) hpa2
    grind
  · have I1 : 0 ≤ k*h1 := Int.mul_nonneg hk hh1.1
    have I2 : 0 ≤ a*m := Int.mul_nonneg ha hm
    have H1' : 0 ≤ a*m-k*h1 := by
      have := Int.mul_nonneg hk (show 0 ≤ n-h1 by omega)
      grind
    have H2' : 0 ≤ a*m-k*h2 := by
      have := Int.mul_nonneg hk (show 0 ≤ n-h2 by omega)
      grind
    have I3 := Int.mul_nonneg I1 H2'
    have I4 := Int.mul_nonneg I2 H1'
    have I5 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hn ha) hk) (show 0 ≤ p1+p2 by omega)
    grind

/-- The second-moment chord bound for a bounded degree matrix. -/
theorem moment_chord (lo m hi : Int) (h1 : lo ≤ m) (h2 : m ≤ hi) :
    m*m ≤ (lo+hi)*m-lo*hi := by
  have H := Int.mul_nonneg (show 0 ≤ m-lo by omega) (show 0 ≤ hi-m by omega)
  grind

/-- Positive shifted coefficients of P(r)=3r^4-16r^3+22r^2-8r+1.
A rational upper bound on the largest zero, with no numerical root trust. -/
theorem polynomial_positive (x : Int) (hx : 0 ≤ x) :
    0 < 3*(x+339731)^4 - 16*100000*(x+339731)^3 +
      22*100000^2*(x+339731)^2 - 8*100000^3*(x+339731) + 100000^4 := by
  have h2 := Int.mul_nonneg hx hx
  have h3 := Int.mul_nonneg hx h2
  have h4 := Int.mul_nonneg h2 h2
  grind

#print axioms adjacent_expand
#print axioms high_bound
#print axioms local_cover_bound
#print axioms literal_adjacent
#print axioms marginal_total
#print axioms q12_pair
#print axioms no_win_12_3
#print axioms adjacent_slack
#print axioms matrix_product_bound
#print axioms moment_chord
#print axioms polynomial_positive
end C4AdjacentStability92
