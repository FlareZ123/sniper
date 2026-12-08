import Std

namespace PathUpper9

abbrev End (q : Nat) := Fin q → List (Fin q)
abbrev Rule (q : Nat) := Fin q → Fin q → List (Fin q)
abbrev State (q : Nat) := Fin q → List (Fin q)

theorem flat_lower {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, k ≤ (f a).length) : k * xs.length ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem flat_upper {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, (f a).length ≤ k) : (xs.flatMap f).length ≤ k * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

def edges {q : Nat} (bs : List (Fin q)) (R : State q) : List (Fin q × Fin q) :=
  bs.flatMap (fun b => (R b).map (fun a => (a,b)))

theorem edges_nodup {q : Nat} (bs : List (Fin q)) (R : State q)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) : (edges bs R).Nodup := by
  induction bs with
  | nil => simp [edges]
  | cons b bs ih =>
    obtain ⟨hb0,hbs⟩ := List.nodup_cons.mp hb
    have H : ((R b).map (fun a => (a,b))).Nodup := by
      rw [List.Nodup, List.pairwise_map]
      apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => (a,b) ≠ (a',b)) _ (hR b)
      intro a a' hn he
      exact hn (congrArg Prod.fst he)
    rw [edges, List.flatMap_cons, List.nodup_append]
    refine ⟨H, ih hbs, ?_⟩
    intro u hu v hv eq
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b',hb',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨a',ha',rfl⟩ := List.mem_map.mp hv
    have he : b = b' := congrArg Prod.snd eq
    exact hb0 (he ▸ hb')

def covered {q : Nat} (G : End q) : List (Fin q × Fin q) :=
  (List.finRange q).flatMap (fun a => (G a).map (fun b => (a,b)))

theorem double_count {q s k : Nat} (bs : List (Fin q)) (R : State q) (G : End q)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) (hlo : ∀ b ∈ bs, k ≤ (R b).length)
    (hcap : ∀ a, (G a).length ≤ s)
    (hall : ∀ b ∈ bs, ∀ a ∈ R b, b ∈ G a) : k * bs.length ≤ s * q := by
  have sub : edges bs R ⊆ covered G := by
    intro x hx
    obtain ⟨b,hb',hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,hall b hb' a ha,rfl⟩⟩
  have low := flat_lower bs (fun b => (R b).map (fun a => (a,b))) k (by simpa using hlo)
  have up := flat_upper (List.finRange q) (fun a => (G a).map (fun b => (a,b))) s (by simpa using fun a (_ : a ∈ List.finRange q) => hcap a)
  have mid := (edges_nodup bs R hb hR).length_le_of_subset sub
  exact Nat.le_trans low (Nat.le_trans mid (by simpa [covered] using up))

theorem bad_bound (s b : Nat) (hs : 0 < s) (h : 2*s*b ≤ s*(4*s+1)) : b ≤ 2*s := by
  have h' : (2*b)*s ≤ (4*s+1)*s := by
    simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc] using h
  have hh := Nat.le_of_mul_le_mul_right h' hs
  omega

def init {q : Nat} (F : End q) (b : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun a => decide (a ≠ b ∧ a ∉ F b))

def next {q : Nat} (R : State q) (G : Rule q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c ∧ ∃ a : Fin q, a ∈ R b ∧ b ∉ G a c))

def bad {q : Nat} (R : State q) (G : Rule q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c ∧ ∀ a : Fin q, a ∈ R b → b ∈ G a c))

theorem init_dense (s : Nat) (F : End (4*s+1)) (hcap : ∀ b, (F b).length ≤ s) :
    ∀ b, (init F b).Nodup ∧ 2*s ≤ (init F b).length := by
  intro b
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have sub : List.finRange (4*s+1) ⊆ [b] ++ F b ++ init F b := by
    intro a ha
    by_cases h : a = b
    · simp [h]
    by_cases hF : a ∈ F b
    · simp [hF]
    simp [init, h, hF, List.mem_finRange]
  have h := (List.nodup_finRange (4*s+1)).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  have hh := hcap b
  omega

theorem next_dense (s : Nat) (hs : 0 < s) (R : State (4*s+1)) (G : Rule (4*s+1))
    (hR : ∀ b, (R b).Nodup ∧ 2*s ≤ (R b).length) (hcap : ∀ a c, (G a c).length ≤ s) :
    ∀ c, (next R G c).Nodup ∧ 2*s ≤ (next R G c).length := by
  intro c
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have hb : (bad R G c).Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hbad : ∀ b ∈ bad R G c, ∀ a ∈ R b, b ∈ G a c := by
    intro b hb a ha
    have h : b ≠ c ∧ ∀ a, a ∈ R b → b ∈ G a c := by simpa [bad,List.mem_finRange] using hb
    exact h.2 a ha
  have hc := double_count (bad R G c) R (fun a => G a c) hb (fun b => (hR b).1)
    (fun b _ => (hR b).2) (fun a => hcap a c) hbad
  have hbnd := bad_bound s (bad R G c).length hs hc
  have sub : List.finRange (4*s+1) ⊆ [c] ++ bad R G c ++ next R G c := by
    intro b hb
    by_cases h : b = c
    · simp [h]
    by_cases hwin : ∃ a : Fin (4*s+1), a ∈ R b ∧ b ∉ G a c
    · simp [next, h, hwin, List.mem_finRange]
    · have hmiss : ∀ a : Fin (4*s+1), a ∈ R b → b ∈ G a c := by
        intro a ha
        apply Classical.byContradiction
        intro hn
        exact hwin ⟨a,ha,hn⟩
      simp [bad,h,List.mem_finRange]
      exact Or.inl hmiss
  have h := (List.nodup_finRange (4*s+1)).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  omega

-- The list of interior rules is in reverse spatial order, to permit structural recursion.
def states {q : Nat} (F : End q) : List (Rule q) → State q
  | [] => init F
  | G :: gs => next (states F gs) G

def Reach {q : Nat} (F : End q) : List (Rule q) → Fin q → Fin q → Prop
  | [], a,b => a ≠ b ∧ a ∉ F b
  | G :: gs, b,c => b ≠ c ∧ ∃ a, Reach F gs a b ∧ b ∉ G a c

theorem state_semantics {q : Nat} (F : End q) (gs : List (Rule q)) (a b : Fin q) :
    a ∈ states F gs b ↔ Reach F gs a b := by
  induction gs generalizing a b with
  | nil => simp [states,Reach,init,List.mem_finRange]
  | cons G gs ih => simp [states,Reach,next,List.mem_finRange,ih]

theorem states_dense (s : Nat) (hs : 0 < s) (F : End (4*s+1)) (gs : List (Rule (4*s+1)))
    (hF : ∀ a, (F a).length ≤ s) (hgs : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s) :
    ∀ b, (states F gs b).Nodup ∧ 2*s ≤ (states F gs b).length := by
  induction gs with
  | nil => exact init_dense s F hF
  | cons G gs ih =>
    exact next_dense s hs _ G (ih (fun g hg => hgs g (by simp [hg]))) (hgs G (by simp))

-- Exact statement for every path of at least two vertices: endpoint rules F,L,
-- arbitrary interior rules gs, all lists of at most s guesses. Reach unfolds to
-- a proper sequence on which all players except the last fail.
theorem path_losing (s : Nat) (hs : 0 < s) (F L : End (4*s+1)) (gs : List (Rule (4*s+1)))
    (hF : ∀ a, (F a).length ≤ s) (hL : ∀ a, (L a).length ≤ s)
    (hgs : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s) :
    ∃ a b, Reach F gs a b ∧ b ∉ L a := by
  have H := states_dense s hs F gs hF hgs
  apply Classical.byContradiction
  intro hn
  have hall : ∀ b ∈ List.finRange (4*s+1), ∀ a ∈ states F gs b, b ∈ L a := by
    intro b hb a ha
    apply Classical.byContradiction
    intro h
    exact hn ⟨a,b,(state_semantics F gs a b).mp ha,h⟩
  have h := double_count (List.finRange (4*s+1)) (states F gs) L (List.nodup_finRange _)
    (fun b => (H b).1) (fun b _ => (H b).2) hL hall
  rw [List.length_finRange] at h
  have h' := Nat.le_of_mul_le_mul_right h (show 0 < 4*s+1 by omega)
  omega

#print axioms double_count
#print axioms next_dense
#print axioms state_semantics
#print axioms path_losing
end PathUpper9
