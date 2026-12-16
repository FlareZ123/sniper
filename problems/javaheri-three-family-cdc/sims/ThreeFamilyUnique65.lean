import Std

/- Independent proof of the Kempe-switch obstruction. The graph is modeled by its
   actual three distinct ports at each vertex; an untouched vertex is a strictly
   weaker condition than finite support on an infinite cubic graph. -/
namespace ThreeFamilyUnique65

abbrev C := Fin 3

abbrev rainbow (a b c : C) : Prop := a ≠ b /\ b ≠ c /\ c ≠ a

abbrev parity (x y z : Bool) : Prop := x.toNat + y.toNat + z.toNat = 0 \/ x.toNat + y.toNat + z.toNat = 2

def swapOther (k c : C) : C := if c = k then c else ⟨(3 - k.val - c.val) % 3, by omega⟩

def recolor (k c : C) (m : Bool) : C := if m then swapOther k c else c

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem local_switch : ∀ (k a b c : C) (x y z : Bool),
    rainbow a b c → parity x y z →
    (x = true → a ≠ k) → (y = true → b ≠ k) → (z = true → c ≠ k) →
    rainbow (recolor k a x) (recolor k b y) (recolor k c z) := by decide

theorem swap_changes : ∀ (k c : C), c ≠ k → swapOther k c ≠ c := by decide

theorem rainbow_surj : ∀ (a b c k : C), rainbow a b c → k = a ∨ k = b ∨ k = c := by decide

theorem fin3_cases : ∀ i : C, i = 0 ∨ i = 1 ∨ i = 2 := by decide

structure Ports (E : Type) where
  a : E
  b : E
  c : E

variable {E V : Type}

def Proper (inc : V → Ports E) (f : E → C) : Prop :=
  ∀ v, rainbow (f (inc v).a) (f (inc v).b) (f (inc v).c)

def Even (inc : V → Ports E) (m : E → Bool) : Prop :=
  ∀ v, parity (m (inc v).a) (m (inc v).b) (m (inc v).c)

def Unique (inc : V → Ports E) : Prop :=
  ∀ f g : E → C, Proper inc f → Proper inc g → ∀ e e', f e = f e' → g e = g e'

-- If a proper coloring has a unique partition, no nonempty bichromatic even
-- set can leave one vertex untouched. In particular no finite even edge set.
theorem unique_obstruction (inc : V → Ports E) (f : E → C) (m : E → Bool) (k : C)
    (hf : Proper inc f) (hu : Unique inc) (he : Even inc m)
    (ha : ∀ e, m e = true → f e ≠ k)
    (hv : ∃ v, m (inc v).a = false ∧ m (inc v).b = false ∧ m (inc v).c = false) :
    ∀ e, m e = false := by
  let g : E → C := fun e => recolor k (f e) (m e)
  have hg : Proper inc g := by
    intro v
    exact local_switch k _ _ _ _ _ _ (hf v) (he v) (ha _) (ha _) (ha _)
  obtain ⟨v, h1, h2, h3⟩ := hv
  intro e
  cases hm : m e with
  | false => rfl
  | true =>
    have hne := swap_changes k (f e) (ha e hm)
    have hsame : g e = f e := by
      rcases rainbow_surj _ _ _ (f e) (hf v) with h | h | h
      · have h' := hu f g hf hg e (inc v).a h
        simpa [g, recolor, h1, ← h] using h'
      · have h' := hu f g hf hg e (inc v).b h
        simpa [g, recolor, h2, ← h] using h'
      · have h' := hu f g hf hg e (inc v).c h
        simpa [g, recolor, h3, ← h] using h'
    exact False.elim (hne (by simpa [g, recolor, hm] using hsame))

-- Separate finite local theorem: a cap fixes the port colors, a rung swaps
-- its two active ports. We use a distinct concrete incidence encoding below.
theorem third_eq : ∀ (a b c d : C), rainbow a b c → rainbow a b d → c = d := by decide

theorem cap_rule (x y z a b c : C)
    (ha : rainbow y z a) (hb : rainbow z x b) (hc : rainbow x y c) :
    rainbow a b c ∧ a = x ∧ b = y ∧ c = z := by
  have hr : rainbow x y z := ⟨hc.1, ha.1, hb.1⟩
  have ea := third_eq y z a x ha ⟨hr.2.1, hr.2.2, hr.1⟩
  have eb := third_eq z x b y hb ⟨hr.2.2, hr.1, hr.2.1⟩
  have ec := third_eq x y c z hc hr
  exact ⟨by simpa [ea, eb, ec] using hr, ea, eb, ec⟩

theorem step_rule : ∀ (a b c r u v : C),
    rainbow a b c → rainbow a r u → rainbow b r v →
    r = c ∧ u = b ∧ v = a ∧ rainbow v c u := by decide

inductive Edge where
  | cap (i : C)
  | root (i : C)
  | rung (n : Nat)
  | left (n : Nat)
  | right (n : Nat)
  deriving DecidableEq

inductive Vertex where
  | cap0 | cap1 | cap2 | left (n : Nat) | right (n : Nat)

-- At stage n, ports are in cyclic order n,n+1,n+2 of the three rays.
def cut : Nat → Ports Edge
  | 0 => ⟨.root 0, .root 1, .root 2⟩
  | n+1 => ⟨.right n, (cut n).c, .left n⟩

def inc : Vertex → Ports Edge
  | .cap0 => ⟨.cap 1, .cap 2, .root 0⟩
  | .cap1 => ⟨.cap 2, .cap 0, .root 1⟩
  | .cap2 => ⟨.cap 0, .cap 1, .root 2⟩
  | .left n => ⟨(cut n).a, .rung n, .left n⟩
  | .right n => ⟨(cut n).b, .rung n, .right n⟩

theorem cut_rainbow (f : Edge → C) (h : Proper inc f) (n : Nat) :
    rainbow (f (cut n).a) (f (cut n).b) (f (cut n).c) := by
  induction n with
  | zero => exact (cap_rule _ _ _ _ _ _ (h .cap0) (h .cap1) (h .cap2)).1
  | succ n ih => exact (step_rule _ _ _ _ _ _ ih (h (.left n)) (h (.right n))).2.2.2

-- A proper coloring is determined by the colors of the initial three cap edges.
theorem determined (f g : Edge → C) (hf : Proper inc f) (hg : Proper inc g)
    (hcap : ∀ i, f (.cap i) = g (.cap i)) : ∀ e, f e = g e := by
  have rf := cap_rule _ _ _ _ _ _ (hf .cap0) (hf .cap1) (hf .cap2)
  have rg := cap_rule _ _ _ _ _ _ (hg .cap0) (hg .cap1) (hg .cap2)
  have root0 : f (.root 0) = g (.root 0) := rf.2.1.trans ((hcap 0).trans rg.2.1.symm)
  have root1 : f (.root 1) = g (.root 1) := rf.2.2.1.trans ((hcap 1).trans rg.2.2.1.symm)
  have root2 : f (.root 2) = g (.root 2) := rf.2.2.2.trans ((hcap 2).trans rg.2.2.2.symm)
  have allcuts : ∀ n, f (cut n).a = g (cut n).a ∧ f (cut n).b = g (cut n).b ∧ f (cut n).c = g (cut n).c := by
    intro n
    induction n with
    | zero => exact ⟨root0, root1, root2⟩
    | succ n ih =>
      have sf := step_rule _ _ _ _ _ _ (cut_rainbow f hf n) (hf (.left n)) (hf (.right n))
      have sg := step_rule _ _ _ _ _ _ (cut_rainbow g hg n) (hg (.left n)) (hg (.right n))
      exact ⟨sf.2.2.1.trans (ih.1.trans sg.2.2.1.symm), ih.2.2,
        sf.2.1.trans (ih.2.1.trans sg.2.1.symm)⟩
  intro e
  cases e with
  | cap i => exact hcap i
  | root i =>
    have h := fin3_cases i
    rcases h with rfl | rfl | rfl
    · exact root0
    · exact root1
    · exact root2
  | rung n =>
    have sf := step_rule _ _ _ _ _ _ (cut_rainbow f hf n) (hf (.left n)) (hf (.right n))
    have sg := step_rule _ _ _ _ _ _ (cut_rainbow g hg n) (hg (.left n)) (hg (.right n))
    exact sf.1.trans ((allcuts n).2.2.trans sg.1.symm)
  | left n => exact (allcuts (n+1)).2.2
  | right n => exact (allcuts (n+1)).1

def normalize (a b x y z : C) (c : C) : C := if c = a then x else if c = b then y else z

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem normalize_rainbow : ∀ (a b c x y z u v w : C),
    rainbow a b c → rainbow x y z → rainbow u v w →
    rainbow (normalize a b x y z u) (normalize a b x y z v) (normalize a b x y z w) := by decide

theorem rail_unique : Unique inc := by
  intro f g hf hg
  have fc : rainbow (f (.cap 0)) (f (.cap 1)) (f (.cap 2)) := by
    have h0 := hf .cap0; have h1 := hf .cap1; have h2 := hf .cap2
    exact ⟨h2.1, h0.1, h1.1⟩
  have gc : rainbow (g (.cap 0)) (g (.cap 1)) (g (.cap 2)) := by
    have h0 := hg .cap0; have h1 := hg .cap1; have h2 := hg .cap2
    exact ⟨h2.1, h0.1, h1.1⟩
  let p := normalize (f (.cap 0)) (f (.cap 1)) (g (.cap 0)) (g (.cap 1)) (g (.cap 2))
  let f' := fun e => p (f e)
  have hf' : Proper inc f' := by
    intro v
    exact normalize_rainbow _ _ _ _ _ _ _ _ _ fc gc (hf v)
  have hcap : ∀ i, f' (.cap i) = g (.cap i) := by
    intro i
    have hi := fin3_cases i
    rcases hi with rfl | rfl | rfl
    · simp [f', p, normalize]
    · have h := fc.1
      simp [f', p, normalize, Ne.symm h]
    · have h1 := fc.2.1; have h2 := fc.2.2
      simp [f', p, normalize, Ne.symm h1, h2]
  have heq := determined f' g hf' hg hcap
  intro e e' he
  rw [← heq e, ← heq e']
  exact congrArg p he

-- The literal edge-list bridge, independent of the author's height model.
def birth : Edge → Nat
  | .cap _ | .root _ => 0
  | .rung n | .left n | .right n => n+1

theorem list_bounded (l : List Edge) : ∃ N : Nat, ∀ e ∈ l, birth e ≤ N := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons a l ih =>
    obtain ⟨N, hN⟩ := ih
    refine ⟨max (birth a) N, ?_⟩
    intro e he
    simp only [List.mem_cons] at he
    rcases he with rfl | h
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (hN e h) (Nat.le_max_right _ _)

theorem list_untouched (l : List Edge) : ∃ v : Vertex,
    l.contains (inc v).a = false ∧ l.contains (inc v).b = false ∧ l.contains (inc v).c = false := by
  obtain ⟨N, hN⟩ := list_bounded l
  have out : ∀ e, N < birth e → l.contains e = false := by
    intro e h
    cases he : l.contains e with
    | false => rfl
    | true => exact False.elim (Nat.not_lt_of_ge (hN e (List.contains_iff_mem.mp he)) h)
  refine ⟨.left (N+1), ?_, ?_, ?_⟩
  · change l.contains (.right N) = false
    apply out; simp [birth]
  · apply out; simp [inc, birth]; omega
  · apply out; simp [inc, birth]; omega

theorem finite_even_no_missing (f : Edge → C) (l : List Edge) (k : C)
    (hf : Proper inc f) (he : Even inc (fun e => l.contains e))
    (ha : ∀ e, l.contains e = true → f e ≠ k) : ∀ e, l.contains e = false :=
  unique_obstruction inc f (fun e => l.contains e) k hf rail_unique he ha (list_untouched l)

#print axioms unique_obstruction
#print axioms rail_unique
#print axioms finite_even_no_missing
end ThreeFamilyUnique65
