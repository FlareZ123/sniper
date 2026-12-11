import Std

namespace ForwardPowers15

abbrev Vec (A : Type) := A → Nat
abbrev LEV {A : Type} (a b : Vec A) := ∀ x, a x ≤ b x
def add {A : Type} (a b : Vec A) : Vec A := fun x => a x + b x
def diff {A : Type} (a b : Vec A) : Vec A := fun x => a x - b x
def meet {A : Type} (a b : Vec A) : Vec A := fun x => min (a x) (b x)
def zero {A : Type} : Vec A := fun _ => 0

structure PositivePush (A : Type) where
  run : Vec A → Vec A
  map_zero : run zero = zero
  map_add : ∀ a b, run (add a b) = add (run a) (run b)
  mono : ∀ a b, LEV a b → LEV (run a) (run b)

variable {A : Type} (P : PositivePush A)

def B (F p : Vec A) : Nat → Vec A
  | 0 => zero
  | n+1 => meet F (add p (P.run (B F p n)))

theorem B_le_F (F p : Vec A) (n : Nat) : LEV (B P F p n) F := by
  cases n with
  | zero => intro x; exact Nat.zero_le _
  | succ n => intro x; exact Nat.min_le_left _ _

theorem B_increase (F p : Vec A) (n : Nat) : LEV (B P F p n) (B P F p (n+1)) := by
  induction n with
  | zero => intro x; exact Nat.zero_le _
  | succ n ih =>
    intro x
    have h := P.mono _ _ ih x
    change min (F x) (p x + P.run (B P F p n) x) ≤ min (F x) (p x + P.run (B P F p (n+1)) x)
    omega

theorem B_mono (F p G q : Vec A) (hF : LEV F G) (hp : LEV p q) (n : Nat) :
    LEV (B P F p n) (B P G q n) := by
  induction n with
  | zero => intro x; exact Nat.le_refl _
  | succ n ih =>
    intro x
    have h := P.mono _ _ ih x
    have h1 := hF x
    have h2 := hp x
    simp only [B, meet, add]
    omega

theorem B_one (F p : Vec A) (hp : LEV p F) : B P F p 1 = p := by
  funext x
  simp only [B, P.map_zero, meet, add, zero, Nat.add_zero]
  exact Nat.min_eq_right (hp x)

def age (F p : Vec A) (k : Nat) : Vec A := diff (B P F p (k+1)) (B P F p k)

theorem age_zero (F p : Vec A) (hp : LEV p F) : age P F p 0 = p := by
  funext x
  change B P F p 1 x - 0 = p x
  rw [B_one P F p hp, Nat.sub_zero]

theorem age_telescopes (F p : Vec A) (k : Nat) :
    B P F p (k+1) = add (B P F p k) (age P F p k) := by
  funext x
  have h := B_increase P F p k x
  simp only [add, age, diff]
  omega

theorem age_push_bound (F p : Vec A) (k : Nat) : LEV (age P F p (k+1)) (P.run (age P F p k)) := by
  intro x
  have h := congrFun (congrArg P.run (age_telescopes P F p k)) x
  rw [P.map_add] at h
  simp only [add] at h
  change min (F x) (p x + P.run (B P F p (k+1)) x) - min (F x) (p x + P.run (B P F p k) x) ≤ P.run (age P F p k) x
  omega

-- A finite age ledger is represented by its cumulative masses C(0),...,C(d).
-- C(0)=0, C(1)=p, and every increment is bounded by the push of the preceding age.
def AgeLedger (F p : Vec A) (d : Nat) (C : Nat → Vec A) : Prop :=
  C 0 = zero ∧ C 1 = p ∧ C d = F ∧
  (∀ k, k ≤ d → LEV (C k) F) ∧
  (∀ k, k < d → LEV (C k) (C (k+1))) ∧
  (∀ k, k+1 < d → LEV (diff (C (k+2)) (C (k+1))) (P.run (diff (C (k+1)) (C k))))

theorem ledger_bound (F p : Vec A) (d : Nat) (C : Nat → Vec A) (hc : AgeLedger P F p d C) :
    ∀ k, k ≤ d → LEV (C k) (B P F p k) := by
  rcases hc with ⟨h0,h1,hd,hcap,hinc,hstep⟩
  have recurrence : ∀ k, k < d → LEV (C (k+1)) (add p (P.run (C k))) := by
    intro k
    induction k with
    | zero =>
      intro hk x
      rw [h1,h0,P.map_zero]
      simp [add,zero]
    | succ k ih =>
      intro hk x
      have hk0 : k < d := by omega
      have hk1 : k+1 < d := by omega
      have hb := ih hk0 x
      have hs := hstep k hk1 x
      have eqC : C (k+1) = add (C k) (diff (C (k+1)) (C k)) := by
        funext y
        have hy := hinc k hk0 y
        simp only [add,diff]
        omega
      have he := congrFun (congrArg P.run eqC) x
      rw [P.map_add] at he
      simp only [add] at he
      have hh := hinc (k+1) hk1 x
      change C (k+2) x ≤ p x + P.run (C (k+1)) x
      change C (k+1) x ≤ C (k+2) x at hh
      simp only [add,diff] at hb hs
      omega
  intro k
  induction k with
  | zero => intro hk x; rw [h0]; exact Nat.le_refl _
  | succ k ih =>
    intro hk x
    have hk0 : k ≤ d := by omega
    have hk1 : k < d := by omega
    have h := P.mono _ _ (ih hk0) x
    have hh := recurrence k hk1 x
    have hm := hcap (k+1) hk x
    simp only [B, meet, add] at hh ⊢
    omega

theorem age_ledger_iff (F p : Vec A) (d : Nat) (_hd : 1 ≤ d) (hp : LEV p F) :
    (∃ C, AgeLedger P F p d C) ↔ B P F p d = F := by
  constructor
  · rintro ⟨C,hC⟩
    have hb := ledger_bound P F p d C hC d (Nat.le_refl _)
    rw [hC.2.2.1] at hb
    funext x
    exact Nat.le_antisymm (B_le_F P F p d x) (hb x)
  · intro h
    refine ⟨B P F p, rfl, B_one P F p hp, h, ?_, ?_, ?_⟩
    · intro k _; exact B_le_F P F p k
    · intro k _; exact B_increase P F p k
    · intro k _; exact age_push_bound P F p k

def prune (mu : Vec A) (d : Nat) (F : Vec A) : Vec A := meet (P.run F) (B P F (meet mu F) d)

theorem prune_le (mu : Vec A) (d : Nat) (F : Vec A) : LEV (prune P mu d F) F := by
  intro x
  exact Nat.le_trans (Nat.min_le_right _ _) (B_le_F P F (meet mu F) d x)

theorem prune_mono (mu : Vec A) (d : Nat) (F G : Vec A) (h : LEV F G) :
    LEV (prune P mu d F) (prune P mu d G) := by
  have hm : LEV (meet mu F) (meet mu G) := by
    intro x
    have hh := h x
    simp only [meet]
    omega
  intro x
  have hh := P.mono _ _ h x
  have hb := B_mono P F (meet mu F) G (meet mu G) h hm d x
  simp only [prune, meet]
  omega

def iter (mu : Vec A) (d : Nat) (W : Vec A) : Nat → Vec A
  | 0 => W
  | n+1 => prune P mu d (iter mu d W n)

theorem iter_decreasing (mu : Vec A) (d : Nat) (W : Vec A) (n : Nat) :
    LEV (iter P mu d W (n+1)) (iter P mu d W n) := prune_le P mu d _

theorem fixed_dominated (mu : Vec A) (d : Nat) (W F : Vec A) (hW : LEV F W)
    (hfix : prune P mu d F = F) (n : Nat) : LEV F (iter P mu d W n) := by
  induction n with
  | zero => exact hW
  | succ n ih =>
    rw [← hfix]
    exact prune_mono P mu d _ _ ih

-- Finite deterministic push is a positive additive map on integer mass vectors.
def push {n : Nat} (T : Fin n → Fin n) (a : Vec (Fin n)) : Vec (Fin n) :=
  fun y => (List.ofFn fun i : Fin n => if T i = y then a i else 0).sum

theorem sum_ofFn_zero (n : Nat) : (List.ofFn (fun _ : Fin n => (0 : Nat))).sum = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [List.ofFn_succ,List.sum_cons,Nat.zero_add]; exact ih

theorem sum_ofFn_add (n : Nat) (a b : Fin n → Nat) :
    (List.ofFn fun i => a i + b i).sum = (List.ofFn a).sum + (List.ofFn b).sum := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.ofFn_succ,List.sum_cons]
    rw [ih (fun i => a i.succ) (fun i => b i.succ)]
    omega

theorem sum_ofFn_mono (n : Nat) (a b : Fin n → Nat) (h : ∀ i, a i ≤ b i) :
    (List.ofFn a).sum ≤ (List.ofFn b).sum := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    simp only [List.ofFn_succ,List.sum_cons]
    have h0 := h 0
    have hs := ih (fun i => a i.succ) (fun i => b i.succ) (fun i => h i.succ)
    omega

def positivePush {n : Nat} (T : Fin n → Fin n) : PositivePush (Fin n) where
  run := push T
  map_zero := by
    funext y
    simp only [push,zero,ite_self]
    exact sum_ofFn_zero n
  map_add := by
    intro a b
    funext y
    change (List.ofFn (fun i : Fin n => if T i = y then a i + b i else 0)).sum = (List.ofFn (fun i : Fin n => if T i = y then a i else 0)).sum + (List.ofFn (fun i : Fin n => if T i = y then b i else 0)).sum
    rw [← sum_ofFn_add n (fun i => if T i = y then a i else 0) (fun i => if T i = y then b i else 0)] <;> try rfl
    apply congrArg (fun f : Fin n → Nat => (List.ofFn f).sum)
    funext i
    split <;> simp_all
  mono := by
    intro a b h y
    apply sum_ofFn_mono
    intro i
    split <;> simp_all

#print axioms age_push_bound
#print axioms ledger_bound
#print axioms age_ledger_iff
#print axioms prune_mono
#print axioms iter_decreasing
#print axioms fixed_dominated
#print axioms positivePush

end ForwardPowers15
