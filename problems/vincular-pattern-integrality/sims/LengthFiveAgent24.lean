import Std
namespace LengthFiveAgent24
abbrev Cat := Fin 3
abbrev Table := Cat → Cat → Bool → Bool
abbrev Signature := Bool × Bool

def cell (cat : Nat → Cat) (T : Table) (u v : Nat) : Bool :=
  T (cat u) (cat v) (if cat u = cat v then decide (u < v) else false)

def parity (f : Nat → Bool) : List Nat → Bool
  | [] => false
  | u :: us => f u ^^ parity f us

def zeroChain (q ch : Nat → Bool) (start : Nat) : List Nat → Nat → Prop
  | [], finish => q finish = (q start ^^ ch start)
  | u :: us, finish => q u = (q start ^^ ch start) ∧ zeroChain q ch u us finish

theorem chain_parity (q ch : Nat → Bool) (start finish : Nat) (inner : List Nat)
    (h : zeroChain q ch start inner finish) :
    parity ch (start :: inner) = (q start ^^ q finish) := by
  induction inner generalizing start with
  | nil =>
    simp [zeroChain] at h
    rw [h]
    simp only [parity]
    cases q start <;> cases ch start <;> rfl
  | cons u us ih =>
    rcases h with ⟨step, rest⟩
    have he := ih u rest
    change (ch start ^^ parity ch (u :: us)) = (q start ^^ q finish)
    rw [he, step]
    cases q start <;> cases ch start <;> cases q finish <;> rfl

theorem parity_zero (f : Nat → Bool) (l : List Nat)
    (h : ∀ u ∈ l, f u = false) : parity f l = false := by
  induction l with
  | nil => rfl
  | cons u us ih =>
    simp [parity, h u (by simp), ih (fun v hv => h v (by simp [hv]))]

theorem parity_congr (f g : Nat → Bool) (l : List Nat)
    (h : ∀ u ∈ l, f u = g u) : parity f l = parity g l := by
  induction l with
  | nil => rfl
  | cons u us ih =>
    simp [parity, h u (by simp), ih (fun v hv => h v (by simp [hv]))]

def odd (l : List Nat) : Bool := parity (fun _ => true) l

theorem parity_const (f : Nat → Bool) (l : List Nat) (b : Bool)
    (h : ∀ u ∈ l, f u = b) : parity f l = (odd l && b) := by
  induction l with
  | nil => cases b <;> rfl
  | cons u us ih =>
    rw [parity, h u (by simp), ih (fun v hv => h v (by simp [hv]))]
    change (b ^^ (odd us && b)) = ((true ^^ odd us) && b)
    cases b <;> cases odd us <;> rfl

theorem guard_category_boundary (cat : Nat → Cat) (Q lam : Table)
    (g0 g1 v h : Nat) (inner : List Nat)
    (hv : cat v = cat h)
    (guardQ : ∃ b : Bool, ∀ u ∈ g0 :: g1 :: inner, cell cat Q u h = b)
    (guardLam : ∀ u ∈ g0 :: g1 :: inner, cell cat lam u h = false)
    (row0 : cell cat lam g0 v = false) (row1 : cell cat lam g1 v = false)
    (path : zeroChain (fun u => cell cat Q u v) (fun u => cell cat lam u v) g0 inner g1) :
    cell cat Q g0 v = cell cat Q g1 v := by
  rcases guardQ with ⟨b,hb⟩
  apply Classical.byContradiction
  intro hn
  have bad : ∃ g, (g = g0 ∨ g = g1) ∧ cell cat Q g v ≠ b := by
    by_cases h0 : cell cat Q g0 v = b
    · refine ⟨g1, Or.inr rfl, ?_⟩
      intro h1; exact hn (h0.trans h1.symm)
    · exact ⟨g0, Or.inl rfl, h0⟩
  rcases bad with ⟨g,hg,hbad⟩
  have gm : g ∈ g0 :: g1 :: inner := by rcases hg with rfl | rfl <;> simp
  have gr : cell cat lam g v = false := by rcases hg with rfl | rfl <;> assumption
  have ghcat : cat g = cat v := by
    apply Classical.byContradiction
    intro hne
    have he : cell cat Q g v = cell cat Q g h := by
      simp [cell, hne, ← hv]
    exact hbad (he.trans (hb g gm))
  have gsign : decide (g < v) ≠ decide (g < h) := by
    intro eq
    have he : cell cat Q g v = cell cat Q g h := by
      simp [cell, ghcat, ← hv, eq]
    exact hbad (he.trans (hb g gm))
  have allzero : ∀ u ∈ g0 :: inner, cell cat lam u v = false := by
    intro u hu
    have um : u ∈ g0 :: g1 :: inner := by
      rcases List.mem_cons.mp hu with rfl | hu
      · simp
      · simp [hu]
    by_cases huc : cat u = cat v
    · by_cases hs : decide (u < v) = decide (u < h)
      · have he : cell cat lam u v = cell cat lam u h := by
          simp [cell, huc, ← hv, hs]
        exact he.trans (guardLam u um)
      · have equal : decide (u < v) = decide (g < v) := by
          by_cases h1 : u < v <;> by_cases h2 : u < h <;>
          by_cases h3 : g < v <;> by_cases h4 : g < h <;>
          simp_all <;> omega
        have he : cell cat lam u v = cell cat lam g v := by
          simp [cell, huc, ghcat, equal]
        exact he.trans gr
    · have he : cell cat lam u v = cell cat lam u h := by
        simp [cell, huc, ← hv]
      exact he.trans (guardLam u um)
  have hp := chain_parity _ _ _ _ _ path
  rw [parity_zero _ _ allzero] at hp
  apply hn
  change false = (cell cat Q g0 v ^^ cell cat Q g1 v) at hp
  cases h0 : cell cat Q g0 v <;> cases h1 : cell cat Q g1 v <;> simp [h0,h1] at hp ⊢

def diag (s : Signature) : Prop := s.1 = s.2
def stepChain (q p : Nat → Signature) (start : Nat) : List Nat → Nat → Prop
  | [], finish => q finish = p start
  | u :: us, finish => q u = p start ∧ stepChain q p u us finish

theorem chain_signature (q p : Nat → Signature) (start finish : Nat) (inner : List Nat)
    (h : stepChain q p start inner finish)
    (hdiag : ∀ u ∈ start :: inner, diag (q u) → diag (p u))
    (hfixed : ∀ u ∈ start :: inner, ¬ diag (q u) → p u = q u) :
    q start = q finish ∨ (diag (q start) ∧ diag (q finish)) := by
  induction inner generalizing start with
  | nil =>
    change q finish = p start at h
    by_cases hd : diag (q start)
    · exact Or.inr ⟨hd, h ▸ hdiag start (by simp) hd⟩
    · exact Or.inl ((hfixed start (by simp) hd).symm.trans h.symm)
  | cons u us ih =>
    rcases h with ⟨step, rest⟩
    have ih' := ih u rest
      (fun v hv => hdiag v (by simp [hv]))
      (fun v hv => hfixed v (by simp [hv]))
    by_cases hd : diag (q start)
    · have hu : diag (q u) := step ▸ hdiag start (by simp) hd
      rcases ih' with he | ⟨_,hf⟩
      · exact Or.inr ⟨hd,he ▸ hu⟩
      · exact Or.inr ⟨hd,hf⟩
    · have he : q u = q start := step.trans (hfixed start (by simp) hd)
      rcases ih' with he' | ⟨hu,_⟩
      · exact Or.inl (he.symm.trans he')
      · exact False.elim (hd (he ▸ hu))

theorem two_columns_conflict (q p : Nat → Signature) (start finish : Nat) (inner : List Nat)
    (h : stepChain q p start inner finish)
    (hdiag : ∀ u ∈ start :: inner, diag (q u) → diag (p u))
    (hfixed : ∀ u ∈ start :: inner, ¬ diag (q u) → p u = q u)
    (changed : (q start).1 ≠ (q finish).1)
    (same : (q start).2 = (q finish).2) : False := by
  rcases chain_signature q p start finish inner h hdiag hfixed with he | ⟨hs,hf⟩
  · exact changed (congrArg Prod.fst he)
  · exact changed (hs.trans (same.trans hf.symm))

theorem two_signs_row_constant (cat : Nat → Cat) (lam : Table)
    (u u' h : Nat) (hc : cat u = cat u') (hh : cat h = cat u)
    (hs : decide (u < h) ≠ decide (u' < h))
    (hz : cell cat lam u h = false) (hz' : cell cat lam u' h = false) :
    ∀ x x' v, cat x = cat u → cat x' = cat u → cell cat lam x v = cell cat lam x' v := by
  have both : ∀ b : Bool, lam (cat u) (cat u) b = false := by
    simp only [cell, ← hc, hh] at hz hz'
    intro b
    cases b <;> cases h1 : decide (u < h) <;> cases h2 : decide (u' < h) <;> simp_all
  intro x x' v hx hx'
  by_cases hv : cat v = cat u
  · simp [cell, hx, hx', hv, both]
  · have hne : cat u ≠ cat v := Ne.symm hv
    simp [cell, hx, hx', hne]

theorem odd_extreme (l : List Nat) (u : Nat) (ch : Nat → Bool)
    (ho : odd l = true) (hzero : parity ch l = false)
    (nested : ch u = true → ∀ v ∈ l, ch v = true) : ch u = false := by
  cases h : ch u
  · rfl
  · have hp := parity_const ch l true (nested h)
    simp [ho, hzero] at hp

def sig (a b c : Bool) : Signature := (a ^^ b, b ^^ c)
def noThree (P : Signature → Prop) : Prop :=
  ¬ (P (true,false) ∧ P (false,true) ∧ P (true,true))

theorem at_most_two (s t : Signature) : noThree (fun x => x = s ∨ x = t) := by
  rcases s with ⟨a,b⟩; rcases t with ⟨c,d⟩
  unfold noThree
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def twoGuardStates (lo hi z : Bool) : List Signature :=
  [sig lo lo z, sig hi lo z, sig hi hi z]

theorem two_guard_signatures (lo hi z : Bool) :
    noThree (fun x => x ∈ twoGuardStates lo hi z) := by
  unfold noThree
  cases lo <;> cases hi <;> cases z <;> decide

theorem two_category_signatures (lo hi z : Bool) :
    noThree (fun x => x ∈ twoGuardStates lo hi z ∨ x = (false,true)) := by
  unfold noThree
  cases lo <;> cases hi <;> cases z <;> decide

def twoGuardStatesRev (lo hi z : Bool) : List Signature :=
  [sig lo lo z, sig lo hi z, sig hi hi z]

theorem two_category_signatures_rev (lo hi z : Bool) :
    noThree (fun x => x ∈ twoGuardStatesRev lo hi z ∨ x = (false,true)) := by
  unfold noThree
  cases lo <;> cases hi <;> cases z <;> decide

def threeGuardStates (lo hi : Bool) : List Signature :=
  [sig lo lo lo, sig hi lo lo, sig hi hi lo, sig hi hi hi]

theorem three_guard_signatures (lo hi : Bool) :
    noThree (fun x => x ∈ threeGuardStates lo hi) := by
  unfold noThree
  cases lo <;> cases hi <;> decide

theorem all_nonzero_after_translation (a b : Bool) (P : Signature → Prop)
    (h : ∀ x y : Bool, P (x ^^ a, y ^^ b)) : ¬ noThree P := by
  intro hn
  apply hn
  refine ⟨?_,?_,?_⟩
  · have hh := h (!a) b; cases a <;> cases b <;> simpa using hh
  · have hh := h a (!b); cases a <;> cases b <;> simpa using hh
  · have hh := h (!a) (!b); cases a <;> cases b <;> simpa using hh

#print axioms chain_parity
#print axioms guard_category_boundary
#print axioms two_columns_conflict
#print axioms two_signs_row_constant
#print axioms odd_extreme
#print axioms two_guard_signatures
#print axioms two_category_signatures
#print axioms two_category_signatures_rev
#print axioms three_guard_signatures
#print axioms all_nonzero_after_translation
end LengthFiveAgent24
