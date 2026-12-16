import Std

namespace SplitRim13

abbrev End (q : Nat) := Fin q → List (Fin q)

def next {q : Nat} (A : List (Fin q)) (L R : End q) : List (Fin q) :=
  (List.finRange q).filter fun b => decide (∃ a, a ∈ A ∧ a ≠ b ∧ a ∉ L b ∧ b ∉ R a)

def bad {q : Nat} (A : List (Fin q)) (L R : End q) : List (Fin q) :=
  (List.finRange q).filter fun b => decide (∀ a, a ∈ A → a = b ∨ a ∈ L b ∨ b ∈ R a)

def hits {q : Nat} (A : List (Fin q)) (R : End q) (b : Fin q) :=
  A.filter fun a => decide (b ∈ R a)

def pairs {q : Nat} (B : List (Fin q)) (H : Fin q → List (Fin q)) :=
  B.flatMap fun b => (H b).map fun a => (a,b)

-- Finite double-counting primitives adapted from PathUpper9.lean (Agent 9).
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

theorem pairs_nodup {q : Nat} (B : List (Fin q)) (H : Fin q → List (Fin q))
    (hB : B.Nodup) (hH : ∀ b, (H b).Nodup) : (pairs B H).Nodup := by
  induction B with
  | nil => simp [pairs]
  | cons b B ih =>
    obtain ⟨hb0,hbs⟩ := List.nodup_cons.mp hB
    have H' : ((H b).map (fun a => (a,b))).Nodup := by
      rw [List.Nodup, List.pairwise_map]
      apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => (a,b) ≠ (a',b)) _ (hH b)
      intro a a' hn he
      exact hn (congrArg Prod.fst he)
    rw [pairs, List.flatMap_cons, List.nodup_append]
    refine ⟨H', ih hbs, ?_⟩
    intro u hu v hv eq
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b',hb',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨a',ha',rfl⟩ := List.mem_map.mp hv
    have he : b = b' := congrArg Prod.snd eq
    exact hb0 (he ▸ hb')

theorem edge_count {q p r : Nat} (A : List (Fin q)) (L R : End q)
    (hA : A.Nodup)
    (hL : ∀ b, (L b).length ≤ p) (hR : ∀ a, (R a).length ≤ r) :
    (A.length-(p+1))*(bad A L R).length ≤ r*A.length := by
  let B := bad A L R
  have hB : B.Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hH : ∀ b, (hits A R b).Nodup := fun b => List.Pairwise.filter _ hA
  have hlow : ∀ b ∈ B, A.length - (p+1) ≤ (hits A R b).length := by
    intro b hb
    have hb' : ∀ a, a ∈ A → a = b ∨ a ∈ L b ∨ b ∈ R a := by
      simpa [B,bad,List.mem_finRange] using hb
    have hsub : A ⊆ [b] ++ L b ++ hits A R b := by
      intro a ha
      rcases hb' a ha with he | hl | hr
      · simp [he]
      · simp [hl]
      · simp [hits,ha,hr]
    have h := hA.length_le_of_subset hsub
    simp only [List.length_append,List.length_cons,List.length_nil] at h
    have hl := hL b
    omega
  let all := A.flatMap fun a => (R a).map fun b => (a,b)
  have hsub : pairs B (hits A R) ⊆ all := by
    intro x hx
    obtain ⟨b,hb,hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    have ha' : a ∈ A ∧ b ∈ R a := by simpa [hits] using ha
    exact List.mem_flatMap.mpr ⟨a,ha'.1,List.mem_map.mpr ⟨b,ha'.2,rfl⟩⟩
  have lo := flat_lower B (fun b => (hits A R b).map fun a => (a,b)) (A.length-(p+1)) (by simpa using hlow)
  have hi := flat_upper A (fun a => (R a).map fun b => (a,b)) r (by simpa using fun a (_ : a ∈ A) => hR a)
  have mid := (pairs_nodup B (hits A R) hB hH).length_le_of_subset hsub
  have cnt : (A.length-(p+1))*B.length ≤ r*A.length := Nat.le_trans lo (Nat.le_trans mid hi)
  exact cnt

theorem cover_length {q : Nat} (A : List (Fin q)) (L R : End q) :
    q ≤ (bad A L R).length + (next A L R).length := by
  let B := bad A L R
  have hcover : List.finRange q ⊆ B ++ next A L R := by
    intro b hb
    by_cases h : ∃ a, a ∈ A ∧ a ≠ b ∧ a ∉ L b ∧ b ∉ R a
    · simp [next,List.mem_finRange,h]
    · have h' : ∀ a, a ∈ A → a = b ∨ a ∈ L b ∨ b ∈ R a := by
        intro a ha
        by_cases e : a = b
        · exact Or.inl e
        by_cases l : a ∈ L b
        · exact Or.inr (Or.inl l)
        by_cases rr : b ∈ R a
        · exact Or.inr (Or.inr rr)
        · exact False.elim (h ⟨a,ha,e,l,rr⟩)
      simp only [List.mem_append, B, bad, List.mem_filter, List.mem_finRange, decide_eq_true_eq, true_and]
      exact Or.inl h'
  have len := (List.nodup_finRange q).length_le_of_subset hcover
  simp only [List.length_finRange,List.length_append] at len
  exact len

-- Scaled edge message for arbitrary heterogeneous vertex budgets.
theorem edge_weighted {q p r sv su : Nat} (A : List (Fin q)) (L R : End q)
    (hA : A.Nodup) (hq : sv+su+2 ≤ q)
    (hsize : q*(p+1) ≤ A.length*(sv+1))
    (hL : ∀ b, (L b).length ≤ p) (hR : ∀ a, (R a).length ≤ r) :
    (bad A L R).length*(su+1) ≤ q*r := by
  let a := A.length
  let b := (bad A L R).length
  have ha : 0 < a := by
    by_cases hz : a = 0
    · have hpos : 0 < q*(p+1) := Nat.mul_pos (by omega) (by omega)
      change q*(p+1) ≤ a*(sv+1) at hsize
      simp [hz] at hsize
      omega
    · omega
  have hqmul := Nat.mul_le_mul_left a hq
  have hsum : q*(p+1)+a*(su+1) ≤ a*q := by
    calc
      _ ≤ a*(sv+1)+a*(su+1) := Nat.add_le_add_right hsize _
      _ = a*(sv+su+2) := by rw [← Nat.mul_add]; congr 1; omega
      _ ≤ a*q := hqmul
  have hmul : a*(su+1) ≤ q*(a-(p+1)) := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_comm q a]
    omega
  have cnt := edge_count A L R hA hL hR
  change (a-(p+1))*b ≤ r*a at cnt
  have mid := Nat.mul_le_mul_right b hmul
  have top := Nat.mul_le_mul_left q cnt
  have hc : (b*(su+1))*a ≤ (q*r)*a := by
    calc
      _ = (a*(su+1))*b := by ac_rfl
      _ ≤ (q*(a-(p+1)))*b := mid
      _ = q*((a-(p+1))*b) := Nat.mul_assoc ..
      _ ≤ q*(r*a) := top
      _ = (q*r)*a := (Nat.mul_assoc ..).symm
  exact Nat.le_of_mul_le_mul_right hc ha

-- A rooted tree is built by attaching a disjoint child tree to a current root.
-- The root's upward port is reserved for its eventual parent, if any.
structure Port (q : Nat) where
  rule : End q
  cap : Nat
  bound : ∀ a, (rule a).length ≤ cap

inductive Tree (q : Nat) where
  | leaf (s : Nat) (up : Port q)
  | attach (base child : Tree q) (down : Port q)

def budget {q : Nat} : Tree q → Nat
  | .leaf s _ => s
  | .attach t _ _ => budget t

def upward {q : Nat} : Tree q → Port q
  | .leaf _ p => p
  | .attach t _ _ => upward t

def spent {q : Nat} : Tree q → Nat
  | .leaf _ _ => 0
  | .attach t _ d => spent t + d.cap

def Valid {q : Nat} : Tree q → Prop
  | .leaf s p => p.cap ≤ s
  | .attach t u d => Valid t ∧ Valid u ∧
      spent t + d.cap + (upward t).cap ≤ budget t ∧ budget t + budget u + 2 ≤ q

def feasible {q : Nat} : Tree q → Fin q → Prop
  | .leaf _ _, _ => True
  | .attach t u d, b => feasible t b ∧ ∃ a, feasible u a ∧ a ≠ b ∧
       a ∉ (upward u).rule b ∧ b ∉ d.rule a

def good {q : Nat} : Tree q → List (Fin q)
  | .leaf _ _ => List.finRange q
  | .attach t u d => (good t).filter fun b => decide (b ∈ next (good u) (upward u).rule d.rule)

theorem valid_budget {q : Nat} (t : Tree q) (h : Valid t) :
    spent t + (upward t).cap ≤ budget t := by
  cases t with
  | leaf s p => simpa [Valid,spent,upward,budget] using h
  | attach t u d => exact h.2.2.1

theorem good_nodup {q : Nat} (t : Tree q) : (good t).Nodup := by
  induction t with
  | leaf s p => exact List.nodup_finRange _
  | attach t u d ht hu => exact List.Pairwise.filter _ ht

theorem good_semantics {q : Nat} (t : Tree q) (b : Fin q) : b ∈ good t ↔ feasible t b := by
  induction t generalizing b with
  | leaf s p => simp [good,feasible]
  | attach t u d ht hu =>
    have hn : b ∈ next (good u) (upward u).rule d.rule ↔
        ∃ a, feasible u a ∧ a ≠ b ∧ a ∉ (upward u).rule b ∧ b ∉ d.rule a := by
      simp [next,List.mem_finRange,hu]
    constructor
    · intro h
      have H := List.mem_filter.mp h
      exact ⟨(ht b).mp H.1, hn.mp (of_decide_eq_true H.2)⟩
    · intro h
      exact List.mem_filter.mpr ⟨(ht b).mpr h.1, decide_eq_true (hn.mpr h.2)⟩

theorem tree_density {q : Nat} (t : Tree q) (ht : Valid t) :
    q*(budget t+1-spent t) ≤ (good t).length*(budget t+1) := by
  induction t with
  | leaf s p => simp [budget,spent,good]
  | attach t u d ihT ihU =>
    obtain ⟨hT,hU,hcap,hedge⟩ := ht
    have H := ihT hT
    have HU := ihU hU
    have hu := valid_budget u hU
    have hscale : q*((upward u).cap+1) ≤ (good u).length*(budget u+1) :=
      Nat.le_trans (Nat.mul_le_mul_left q (by omega)) HU
    have hb := edge_weighted (good u) (upward u).rule d.rule (good_nodup u)
      (show budget u+budget t+2 ≤ q by omega) hscale (upward u).bound d.bound
    let B := bad (good u) (upward u).rule d.rule
    have hsub : good t ⊆ good (.attach t u d) ++ B := by
      intro b hmem
      by_cases h : ∃ a, a ∈ good u ∧ a ≠ b ∧ a ∉ (upward u).rule b ∧ b ∉ d.rule a
      · have hn : b ∈ next (good u) (upward u).rule d.rule := by simpa [next,List.mem_finRange] using h
        simp [good,hmem,hn]
      · have h' : ∀ a, a ∈ good u → a = b ∨ a ∈ (upward u).rule b ∨ b ∈ d.rule a := by
          intro a ha
          by_cases e : a = b
          · exact Or.inl e
          by_cases l : a ∈ (upward u).rule b
          · exact Or.inr (Or.inl l)
          by_cases r : b ∈ d.rule a
          · exact Or.inr (Or.inr r)
          · exact False.elim (h ⟨a,ha,e,l,r⟩)
        apply List.mem_append.mpr
        right
        simpa [B,bad,List.mem_finRange] using h'
    have hlen := (good_nodup t).length_le_of_subset hsub
    rw [List.length_append] at hlen
    have hm := Nat.mul_le_mul_right (budget t+1) hlen
    rw [Nat.add_mul] at hm
    change B.length*(budget t+1) ≤ q*d.cap at hb
    have hsum : q*(budget t+1-spent t) ≤ (good (.attach t u d)).length*(budget t+1)+q*d.cap := by omega
    change q*(budget t+1-(spent t+d.cap)) ≤ (good (.attach t u d)).length*(budget t+1)
    have he : budget t+1-(spent t+d.cap) = budget t+1-spent t-d.cap := by omega
    rw [he,Nat.mul_sub_left_distrib]
    omega

theorem tree_losing {q : Nat} (hq : 0 < q) (t : Tree q) (ht : Valid t) : ∃ b, feasible t b := by
  have H := tree_density t ht
  have hp := valid_budget t ht
  have pos : 0 < q*(budget t+1-spent t) := Nat.mul_pos hq (by omega)
  cases h : good t with
  | nil => simp [h] at H; omega
  | cons b bs => exact ⟨b,(good_semantics t b).mp (by simp [h])⟩

#print axioms good_semantics
#print axioms tree_density
#print axioms tree_losing

-- A concrete coloring has the same attachment shape as the tree. Each leaf
-- of this construction represents one actual graph vertex.
inductive Coloring (q : Nat) where
  | leaf (b : Fin q)
  | attach (base child : Coloring q)

def root {q : Nat} : Coloring q → Fin q
  | .leaf b => b
  | .attach c _ => root c

def Miss {q : Nat} : Tree q → Coloring q → Prop
  | .leaf _ _, .leaf _ => True
  | .attach t u d, .attach c e => Miss t c ∧ Miss u e ∧
      root e ≠ root c ∧ root e ∉ (upward u).rule (root c) ∧ root c ∉ d.rule (root e)
  | _, _ => False

theorem feasible_literal {q : Nat} (t : Tree q) (b : Fin q) :
    feasible t b ↔ ∃ c, root c = b ∧ Miss t c := by
  induction t generalizing b with
  | leaf s p =>
    constructor
    · intro _; exact ⟨.leaf b,rfl,trivial⟩
    · intro _; trivial
  | attach t u d ht hu =>
    constructor
    · intro h
      obtain ⟨hT,a,hU,hne,hl,hr⟩ := h
      obtain ⟨c,hc,mc⟩ := (ht b).mp hT
      obtain ⟨e,he,me⟩ := (hu a).mp hU
      refine ⟨.attach c e,hc,mc,me,?_,?_,?_⟩
      · simpa [hc,he] using hne
      · simpa [hc,he] using hl
      · simpa [hc,he] using hr
    · rintro ⟨c,hc,hm⟩
      cases c with
      | leaf x => simp [Miss] at hm
      | attach c e =>
        obtain ⟨mc,me,hne,hl,hr⟩ := hm
        change root c = b at hc
        refine ⟨(ht b).mpr ⟨c,hc,mc⟩,root e,(hu (root e)).mpr ⟨e,rfl,me⟩,?_,?_,?_⟩
        · simpa [hc] using hne
        · simpa [hc] using hl
        · simpa [hc] using hr

theorem literal_tree_losing {q : Nat} (hq : 0 < q) (t : Tree q) (ht : Valid t) : ∃ c, Miss t c := by
  obtain ⟨b,hb⟩ := tree_losing hq t ht
  obtain ⟨c,_,hc⟩ := (feasible_literal t b).mp hb
  exact ⟨c,hc⟩

-- Combine k hypothetical hub worlds with exact sum-of-port budgets.
def sumCap {α : Type} (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem sum_cap_length {α β : Type} (xs : List α) (f : α → List β) (g : α → Nat)
    (h : ∀ a ∈ xs, (f a).length ≤ g a) : (xs.flatMap f).length ≤ sumCap xs g := by
  induction xs with
  | nil => simp [sumCap]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [sumCap,List.flatMap_cons,List.length_append,List.map_cons,List.sum_cons] at *
    omega

theorem sum_cap_add {α : Type} (xs : List α) (f g : α → Nat) :
    sumCap xs f + sumCap xs g = sumCap xs (fun a => f a + g a) := by
  induction xs with
  | nil => simp [sumCap]
  | cons a xs ih =>
    simp only [sumCap,List.map_cons,List.sum_cons] at *
    omega

theorem sum_cap_bound {α : Type} (xs : List α) (f : α → Nat) (s : Nat)
    (h : ∀ a ∈ xs, f a ≤ s) : sumCap xs f ≤ xs.length*s := by
  induction xs with
  | nil => simp [sumCap]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [sumCap,List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul] at *
    omega

def mergePort {q k : Nat} (P : Fin k → Port q) : Port q where
  rule := fun b => (List.finRange k).flatMap fun x => (P x).rule b
  cap := sumCap (List.finRange k) fun x => (P x).cap
  bound b := sum_cap_length _ _ _ (fun x _ => (P x).bound b)

theorem merge_port_hit {q k : Nat} (P : Fin k → Port q) (x : Fin k) (a b : Fin q)
    (h : a ∈ (P x).rule b) : a ∈ (mergePort P).rule b :=
  List.mem_flatMap.mpr ⟨x,List.mem_finRange x,h⟩

inductive Worlds (q k : Nat) where
  | leaf (s : Nat) (up : Fin k → Port q)
  | attach (base child : Worlds q k) (down : Fin k → Port q)

def project {q k : Nat} (x : Fin k) : Worlds q k → Tree q
  | .leaf s up => .leaf s (up x)
  | .attach t u d => .attach (project x t) (project x u) (d x)

def merge {q k : Nat} : Worlds q k → Tree q
  | .leaf s up => .leaf (k*s) (mergePort up)
  | .attach t u d => .attach (merge t) (merge u) (mergePort d)

def ws {q k : Nat} : Worlds q k → Nat
  | .leaf s _ => s
  | .attach t _ _ => ws t

def wp {q k : Nat} : Worlds q k → Fin k → Port q
  | .leaf _ p => p
  | .attach t _ _ => wp t

def wc {q k : Nat} : Worlds q k → Fin k → Nat
  | .leaf _ _, _ => 0
  | .attach t _ d, x => wc t x + (d x).cap

def WValid {q k : Nat} : Worlds q k → Prop
  | .leaf s p => ∀ x, (p x).cap ≤ s
  | .attach t u d => WValid t ∧ WValid u ∧
      (∀ x, wc t x+(d x).cap+(wp t x).cap ≤ ws t) ∧ k*ws t+k*ws u+2 ≤ q

theorem merge_budget {q k : Nat} (t : Worlds q k) : budget (merge t) = k*ws t := by
  induction t with
  | leaf s p => rfl
  | attach t u d ht hu => exact ht

theorem merge_up {q k : Nat} (t : Worlds q k) : upward (merge t) = mergePort (wp t) := by
  induction t with
  | leaf s p => rfl
  | attach t u d ht hu => exact ht

theorem project_up {q k : Nat} (x : Fin k) (t : Worlds q k) : upward (project x t) = wp t x := by
  induction t with
  | leaf s p => rfl
  | attach t u d ht hu => exact ht

theorem merge_spent {q k : Nat} (t : Worlds q k) : spent (merge t) = sumCap (List.finRange k) (wc t) := by
  induction t with
  | leaf s p =>
    have H := sum_cap_bound (List.finRange k) (fun _ => 0) 0 (by simp)
    simp only [Nat.mul_zero,Nat.le_zero] at H
    exact H.symm
  | attach t u d ht hu =>
    change spent (merge t)+(mergePort d).cap = sumCap (List.finRange k) (fun x => wc t x+(d x).cap)
    rw [ht]
    exact sum_cap_add _ _ _

theorem merge_valid {q k : Nat} (t : Worlds q k) (h : WValid t) : Valid (merge t) := by
  induction t with
  | leaf s p =>
    have H := sum_cap_bound (List.finRange k) (fun x => (p x).cap) s (fun x _ => h x)
    simpa [List.length_finRange,mergePort,Valid,merge] using H
  | attach t u d ht hu =>
    obtain ⟨hT,hU,hcap,hedge⟩ := h
    refine ⟨ht hT,hu hU,?_,?_⟩
    · rw [merge_spent,merge_up,merge_budget]
      change sumCap (List.finRange k) (wc t)+sumCap (List.finRange k) (fun x => (d x).cap)+sumCap (List.finRange k) (fun x => (wp t x).cap) ≤ k*ws t
      rw [sum_cap_add,sum_cap_add]
      have H := sum_cap_bound (List.finRange k) (fun x => wc t x+(d x).cap+(wp t x).cap) (ws t) (fun x _ => hcap x)
      simpa using H
    · simpa [merge_budget] using hedge

theorem merge_miss {q k : Nat} (x : Fin k) (t : Worlds q k) (c : Coloring q)
    (h : Miss (merge t) c) : Miss (project x t) c := by
  induction t generalizing c with
  | leaf s p => cases c <;> simpa [merge,project,Miss] using h
  | attach t u d ht hu =>
    cases c with
    | leaf b => simp [merge,Miss] at h
    | attach a b =>
      obtain ⟨ma,mb,hne,hl,hr⟩ := h
      refine ⟨ht a ma,hu b mb,hne,?_,?_⟩
      · rw [project_up]
        intro hh
        apply hl
        rw [merge_up]
        exact merge_port_hit (wp u) x _ _ hh
      · intro hh
        exact hr (merge_port_hit d x _ _ hh)

-- Hub guesses are projected to the k designated hub colors. The remaining
-- q rim colors are disjoint from these, so any common literal coloring of the
-- rim is a proper coloring of the cone in each of the k hub worlds.
theorem cone_losing {q k : Nat} (hq : 0 < q) (t : Worlds q k) (hv : WValid t)
    (hub : Coloring q → List (Fin k)) (hcap : ∀ c, (hub c).length < k) :
    ∃ c x, Miss (project x t) c ∧ x ∉ hub c := by
  obtain ⟨c,hc⟩ := literal_tree_losing hq (merge t) (merge_valid t hv)
  have he : ∃ x : Fin k, x ∉ hub c := by
    apply Classical.byContradiction
    intro hn
    have sub : List.finRange k ⊆ hub c := by
      intro x _
      apply Classical.byContradiction
      intro h
      exact hn ⟨x,h⟩
    have H := (List.nodup_finRange k).length_le_of_subset sub
    rw [List.length_finRange] at H
    exact (Nat.not_le_of_lt (hcap c)) H
  obtain ⟨x,hx⟩ := he
  exact ⟨c,x,merge_miss x t c hc,hx⟩

#print axioms feasible_literal
#print axioms literal_tree_losing
#print axioms merge_valid
#print axioms merge_miss
#print axioms cone_losing

#print axioms edge_count
#print axioms edge_weighted
end SplitRim13
