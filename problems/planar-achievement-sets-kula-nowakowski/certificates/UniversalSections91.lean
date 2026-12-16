import Std

/-! Combinatorial core of universal sections. All binary variables use Bool;
    every assertion is for an arbitrary infinite binary heap, not a bounded
    enumeration. Real-series compression and dimension bounds are analytic. -/
namespace UniversalSections91

def bit (b : Bool) : Nat := if b then 1 else 0

def Flow (u : Nat → Bool) : Prop :=
  u 1 = true ∧ ∀ v, 1 ≤ v → bit (u (2*v)) + bit (u (2*v+1)) = bit (u v)

def Allowed (u a w : Nat → Bool) : Prop :=
  ∀ v, 1 ≤ v → bit (u v) + bit (w v) = bit (a v)

def path (u : Nat → Bool) : Nat → Nat
  | 0 => 1
  | n+1 => 2 * path u n + bit (u (2 * path u n + 1))

theorem bit_le_one (b : Bool) : bit b ≤ 1 := by cases b <;> decide

theorem flow_children (u : Nat → Bool) (h : Flow u) (v : Nat) (hv : 1 ≤ v) :
    (u v = true → (u (2*v) = true ∧ u (2*v+1) = false) ∨
      (u (2*v) = false ∧ u (2*v+1) = true)) ∧
    (u v = false → u (2*v) = false ∧ u (2*v+1) = false) := by
  have he := h.2 v hv
  cases hp : u v <;> cases hl : u (2*v) <;> cases hr : u (2*v+1) <;>
    simp [bit, hp, hl, hr] at he ⊢

theorem path_bounds (u : Nat → Bool) (n : Nat) :
    2^n ≤ path u n ∧ path u n < 2^(n+1) := by
  induction n with
  | zero => simp [path]
  | succ n ih =>
    have hb := bit_le_one (u (2*path u n+1))
    simp only [path, Nat.pow_succ] at ⊢
    omega

theorem path_selected (u : Nat → Bool) (h : Flow u) (n : Nat) :
    u (path u n) = true := by
  induction n with
  | zero => exact h.1
  | succ n ih =>
    have hp : 1 ≤ path u n := by
      have hb := (path_bounds u n).1
      have hpow : 0 < 2^n := Nat.pow_pos (by decide)
      omega
    obtain hl | hr := (flow_children u h (path u n) hp).1 ih
    · simp [path, bit, hl.2, hl.1]
    · simp [path, bit, hr.2]

theorem selected_unique (u : Nat → Bool) (h : Flow u) (n v : Nat)
    (hv1 : 2^n ≤ v) (hv2 : v < 2^(n+1)) (hu : u v = true) :
    v = path u n := by
  induction n generalizing v with
  | zero => simp [path] at *; omega
  | succ n ih =>
    let p := v / 2
    have hb1 : 2^n ≤ p := by
      dsimp [p]; simp only [Nat.pow_succ] at hv1; omega
    have hb2 : p < 2^(n+1) := by
      dsimp [p]; rw [Nat.pow_succ] at hv2; omega
    have hp : 1 ≤ p := by
      have hpow : 0 < 2^n := Nat.pow_pos (by decide)
      omega
    have hv : v = 2*p ∨ v = 2*p+1 := by dsimp [p]; omega
    have up : u p = true := by
      by_cases hf : u p = true
      · exact hf
      · have hz : u p = false := Bool.eq_false_iff.mpr hf
        have hc := (flow_children u h p hp).2 hz
        rcases hv with he | he <;> rw [he] at hu
        · rw [hc.1] at hu; contradiction
        · rw [hc.2] at hu; contradiction
    have hpp := ih p hb1 hb2 up
    have hc := (flow_children u h p hp).1 up
    rcases hc with hl | hr
    · have he : v = 2*p := by
        rcases hv with he | he
        · exact he
        · rw [he, hl.2] at hu; contradiction
      rw [he, path, ← hpp, hl.2]; simp [bit]
    · have he : v = 2*p+1 := by
        rcases hv with he | he
        · rw [he, hr.1] at hu; contradiction
        · exact he
      rw [he, path, ← hpp, hr.2]; simp [bit]

theorem allowed_selected (u a w : Nat → Bool) (h : Allowed u a w) (v : Nat)
    (hv : 1 ≤ v) (hu : u v = true) : a v = true := by
  have he := h v hv
  cases ha : a v <;> cases hw : w v <;> simp [bit, hu, ha, hw] at he ⊢

theorem selected_path_allowed (u a w : Nat → Bool) (hf : Flow u) (ha : Allowed u a w)
    (n : Nat) : a (path u n) = true := by
  apply allowed_selected u a w ha
  · have hb := (path_bounds u n).1
    have hpow : 0 < 2^n := Nat.pow_pos (by decide)
    omega
  · exact path_selected u hf n

-- A selected branch is characterized exactly on every level, with no
-- arbitrary extra selected vertices outside the branch.
theorem selected_iff_path (u : Nat → Bool) (h : Flow u) (n v : Nat)
    (hv1 : 2^n ≤ v) (hv2 : v < 2^(n+1)) :
    u v = true ↔ v = path u n := by
  constructor
  · exact selected_unique u h n v hv1 hv2
  · intro he; rw [he]; exact path_selected u h n

-- The slack equation is exactly implication, not a relaxation.
theorem slack_exists_iff (b a : Bool) :
    (∃ w : Bool, bit b + bit w = bit a) ↔ (b = true → a = true) := by
  cases b <;> cases a <;> decide

-- Every allowed branch conversely gives a feasible flow.  Heap indexing
-- represents the complete binary tree, root 1; unused index 0 is irrelevant.
def Branch (p : Nat → Nat) : Prop :=
  p 0 = 1 ∧ ∀ n, p (n+1) = 2*p n ∨ p (n+1) = 2*p n+1

theorem branch_bounds (p : Nat → Nat) (h : Branch p) (n : Nat) :
    2^n ≤ p n ∧ p n < 2^(n+1) := by
  induction n with
  | zero => simp [h.1]
  | succ n ih =>
    simp only [Nat.pow_succ] at ⊢
    rcases h.2 n with he | he <;> omega

theorem level_unique (n m v : Nat) (hn : 2^n ≤ v ∧ v < 2^(n+1))
    (hm : 2^m ≤ v ∧ v < 2^(m+1)) : n = m := by
  by_cases he : n = m
  · exact he
  have hlt : n < m ∨ m < n := by omega
  rcases hlt with hlt | hlt
  · have hh := Nat.pow_le_pow_right (n := 2) (by decide : 2 > 0) (show n+1 ≤ m by omega)
    omega
  · have hh := Nat.pow_le_pow_right (n := 2) (by decide : 2 > 0) (show m+1 ≤ n by omega)
    omega

theorem branch_injective (p : Nat → Nat) (h : Branch p) (n m : Nat) (he : p n = p m) : n = m := by
  apply level_unique n m (p n) (branch_bounds p h n)
  rw [he]; exact branch_bounds p h m

noncomputable def select (p : Nat → Nat) (v : Nat) : Bool :=
  @decide (∃ n, p n = v) (Classical.propDecidable _)

theorem select_iff (p : Nat → Nat) (v : Nat) : select p v = true ↔ ∃ n, p n = v := by
  classical
  simp [select]

theorem selected_child_parent (p : Nat → Nat) (h : Branch p) (v : Nat) (hv : 1 ≤ v)
    (hs : select p (2*v) = true ∨ select p (2*v+1) = true) : select p v = true := by
  have hdiv : ∃ n, p n / 2 = v ∧ n ≠ 0 := by
    rcases hs with hl | hr
    · obtain ⟨n, hn⟩ := (select_iff p _).mp hl
      refine ⟨n, ?_, ?_⟩
      · rw [hn]; omega
      · intro he; rw [he, h.1] at hn; omega
    · obtain ⟨n, hn⟩ := (select_iff p _).mp hr
      refine ⟨n, ?_, ?_⟩
      · rw [hn]; omega
      · intro he; rw [he, h.1] at hn; omega
  obtain ⟨n, hn, hn0⟩ := hdiv
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn0
  apply (select_iff p v).mpr
  refine ⟨k, ?_⟩
  rcases h.2 k with he | he <;> rw [he] at hn <;> omega

theorem selected_children_exclusive (p : Nat → Nat) (h : Branch p) (v : Nat) (hv : 1 ≤ v) :
    ¬ (select p (2*v) = true ∧ select p (2*v+1) = true) := by
  intro ⟨hl, hr⟩
  obtain ⟨n, hn⟩ := (select_iff p _).mp hl
  obtain ⟨m, hm⟩ := (select_iff p _).mp hr
  have hn0 : n ≠ 0 := by intro he; rw [he, h.1] at hn; omega
  have hm0 : m ≠ 0 := by intro he; rw [he, h.1] at hm; omega
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn0
  obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm0
  change p (k+1) = 2*v at hn
  change p (l+1) = 2*v+1 at hm
  have hk : p k = v := by rcases h.2 k with he | he <;> omega
  have hl' : p l = v := by rcases h.2 l with he | he <;> omega
  have he := branch_injective p h k l (hk.trans hl'.symm)
  subst l
  omega

theorem branch_flow (p : Nat → Nat) (h : Branch p) : Flow (select p) := by
  constructor
  · exact (select_iff p 1).mpr ⟨0,h.1⟩
  · intro v hv
    have ex := selected_children_exclusive p h v hv
    have par := selected_child_parent p h v hv
    have ch : select p v = true → select p (2*v) = true ∨ select p (2*v+1) = true := by
      intro hp
      obtain ⟨n, hn⟩ := (select_iff p _).mp hp
      rcases h.2 n with he | he
      · left; apply (select_iff p _).mpr; exact ⟨n+1, by rw [he, hn]⟩
      · right; apply (select_iff p _).mpr; exact ⟨n+1, by rw [he, hn]⟩
    cases hp : select p v <;> cases hl : select p (2*v) <;> cases hr : select p (2*v+1) <;>
      simp [hp, hl, hr, bit] at ex par ch ⊢

-- Given allowed-node bits, feasibility is exactly existence of an allowed
-- infinite branch.  This is the quantifier used for the fixed universal set.
theorem flow_iff_branch (a : Nat → Bool) :
    (∃ u w, Flow u ∧ Allowed u a w) ↔
    (∃ p, Branch p ∧ ∀ n, a (p n) = true) := by
  constructor
  · rintro ⟨u,w,hf,ha⟩
    refine ⟨path u, ⟨rfl, ?_⟩, selected_path_allowed u a w hf ha⟩
    intro n
    change 2 * path u n + bit (u (2 * path u n + 1)) = 2 * path u n ∨
      2 * path u n + bit (u (2 * path u n + 1)) = 2 * path u n + 1
    cases h : u (2 * path u n + 1) <;> simp [bit]
  · rintro ⟨p,hp,ha⟩
    let u := select p
    let w : Nat → Bool := fun v => a v && !u v
    refine ⟨u,w,branch_flow p hp,?_⟩
    intro v hv
    have hi : u v = true → a v = true := by
      intro hsel
      obtain ⟨n, hn⟩ := (select_iff p v).mp hsel
      rw [← hn]; exact ha n
    cases hu : u v <;> cases hh : a v <;> simp [bit,w,hu,hh] at hi ⊢

-- Actual finite level sum used in the linear equations for x-digits.
def level (n : Nat) : List Nat := List.range' (2^n) (2^n)

theorem mem_level (n v : Nat) : v ∈ level n ↔ 2^n ≤ v ∧ v < 2^(n+1) := by
  simp only [level, List.mem_range', Nat.one_mul, Nat.pow_succ]
  constructor
  · rintro ⟨i,hi,rfl⟩; omega
  · intro h; exact ⟨v-2^n,by omega,by omega⟩

theorem sum_zero (l : List Nat) (f : Nat → Nat)
    (hz : ∀ v ∈ l, f v = 0) : (l.map f).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.map_cons,List.sum_cons,hz a (by simp),ih (fun v hv => hz v (by simp [hv]))]

theorem sum_single (l : List Nat) (f : Nat → Nat) (x : Nat)
    (hn : l.Nodup) (hx : x ∈ l) (hz : ∀ v ∈ l, v ≠ x → f v = 0) : (l.map f).sum = f x := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    have hn' := List.nodup_cons.mp hn
    rw [List.map_cons,List.sum_cons]
    by_cases he : a = x
    · subst a
      rw [sum_zero l f (fun v hv => hz v (by simp [hv]) (by intro h; subst v; exact hn'.1 hv))]
      simp
    · have hxl : x ∈ l := by simpa [Ne.symm he] using hx
      rw [hz a (by simp) he,ih hn'.2 hxl (fun v hv => hz v (by simp [hv]))]
      simp

theorem digit_sum (u : Nat → Bool) (h : Flow u) (n : Nat) :
    ((level n).map (fun v => bit (u v) * (v % 2))).sum = path u n % 2 := by
  have hmem := (mem_level n (path u n)).mpr (path_bounds u n)
  have he := sum_single (level n) (fun v => bit (u v) * (v%2)) (path u n)
    (List.nodup_range' 1) hmem (by
      intro v hv hne
      have hb := (mem_level n v).mp hv
      have hf : u v = false := Bool.eq_false_iff.mpr (fun ht => hne (selected_unique u h n v hb.1 hb.2 ht))
      simp [hf,bit])
  rw [he,path_selected u h n]; simp [bit]

#print axioms branch_flow
#print axioms flow_iff_branch
#print axioms digit_sum
#print axioms flow_children
#print axioms path_bounds
#print axioms path_selected
#print axioms selected_unique
#print axioms allowed_selected
#print axioms selected_path_allowed
#print axioms selected_iff_path
#print axioms slack_exists_iff
end UniversalSections91
