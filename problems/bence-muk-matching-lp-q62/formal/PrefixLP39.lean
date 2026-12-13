import Std
namespace BenceMuk39

def dominates : List Nat → List Nat → Prop
  | [], [] => True
  | x :: xs, y :: ys => y ≤ x ∧ dominates xs ys
  | _, _ => False

def prefixCount (e : List Nat) (t : Nat) : Nat := e.countP (fun x => decide (x < t))
def excess (e : List Nat) (t : Nat) : Int := 3 * (prefixCount e t : Int) - (t : Int)

theorem prefix_mono {e a : List Nat} (h : dominates e a) (t : Nat) : prefixCount e t ≤ prefixCount a t := by
  induction e generalizing a with
  | nil => simp [prefixCount]
  | cons x xs ih =>
    cases a with
    | nil => simp [dominates] at h
    | cons y ys =>
      have hh := h.1
      have ht := ih h.2
      simp only [prefixCount, List.countP_cons] at *
      by_cases hx : x < t <;> by_cases hy : y < t <;> simp [hx,hy] <;> omega

theorem excess_mono {e a : List Nat} (h : dominates e a) (t : Nat) : excess e t ≤ excess a t := by
  have := prefix_mono h t
  simp [excess]; omega

def tau (r : Nat) := (List.range r).map (fun i => 3*i+2)

theorem tau_prefix (r t : Nat) : 3 * prefixCount (tau r) t ≤ t := by
  induction r with
  | zero => simp [tau, prefixCount]
  | succ r ih =>
    simp only [tau, List.range_succ, List.map_append, List.map_cons, List.map_nil, prefixCount, List.countP_append, List.countP_cons, List.countP_nil]
    by_cases h : 3*r+2 < t
    · have hlen : ((List.range r).map (fun i => 3*i+2)).countP (fun x => decide (x<t)) ≤ r := by
        simpa using List.countP_le_length (l := (List.range r).map (fun i => 3*i+2)) (p := fun x => decide (x<t))
      simp only [h, decide_true, ite_true, Nat.zero_add]; omega
    · simp only [h, decide_false, Bool.false_eq_true, ite_false, Nat.add_zero]; simpa [tau,prefixCount] using ih

theorem threshold_excess {e : List Nat} {r : Nat} (h : dominates e (tau r)) (t : Nat) : excess e t ≤ 0 := by
  have h1 := prefix_mono h t
  have h2 := tau_prefix r t
  simp [excess]; omega

def disjoint (a b : List Nat) : Prop := ∀ x ∈ a, x ∉ b

theorem append_disjoint {a b : List Nat} (ha : a.Nodup) (hb : b.Nodup) (hd : disjoint a b) : (a++b).Nodup := by
  rw [List.nodup_append]
  exact ⟨ha,hb, fun x hx y hy he => hd x hx (he ▸ hy)⟩

theorem prefix_bound {a : List Nat} (ha : a.Nodup) (t : Nat) : prefixCount a t ≤ t := by
  rw [prefixCount, List.countP_eq_length_filter]
  have hn := ha.sublist (List.filter_sublist (p := fun x => decide (x<t)) (l := a))
  have hs : a.filter (fun x => decide (x<t)) ⊆ List.range t := by
    intro x hx
    exact List.mem_range.mpr (of_decide_eq_true (List.mem_filter.mp hx).2)
  simpa using hn.length_le_of_subset hs

theorem pair_excess {a b c e : List Nat} (ha : a.Nodup) (hb : b.Nodup) (hc : c.Nodup)
    (hab : disjoint a b) (hac : disjoint a c) (hbc : disjoint b c)
    (hea : dominates e a) (heb : dominates e b) (t : Nat) : 2*excess e t+excess c t ≤ 0 := by
  have h1 := prefix_mono hea t
  have h2 := prefix_mono heb t
  have hd : disjoint (a++b) c := by
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hac x hx
    · exact hbc x hx
  have h3 := prefix_bound (append_disjoint (append_disjoint ha hb hab) hc hd) t
  simp only [prefixCount,List.countP_append] at h3
  simp only [prefixCount,excess] at *
  omega

def lowerMask (p : Nat → Nat) (t k : Nat) : Bool := p t == 0 || decide ((1 : Int) - 2*(p t : Int) ≤ 3*(k : Int) - t)
def nohitMask (p : Nat → Nat) (t k : Nat) : Bool := lowerMask p t k && (p t == 0 || decide (3*(k : Int) - t < (p t : Int)))
def forbidMask (t k : Nat) : Bool := decide (3*k ≤ t)
def good (m : Nat → Nat → Bool) (n : Nat) (e : List Nat) : Bool := (List.range n).all (fun i => m (i+1) (prefixCount e (i+1)))
def inH (p : Nat → Nat) (n : Nat) (e : List Nat) : Bool := good (lowerMask p) n e && !(good (nohitMask p) n e)
def allowed (n : Nat) (e : List Nat) : Bool := !(good forbidMask n e)
def weight (p : Nat → Nat) (n : Nat) (e : List Nat) : Nat := if inH p n e then 2 else if allowed n e then 1 else 0

theorem H_characterization {p : Nat → Nat} {n : Nat} {e : List Nat} : inH p n e = true ↔
    (∀ t, 0<t → t≤n → p t>0 → (1:Int)-2*(p t:Int) ≤ excess e t) ∧
    (∃ t, 0<t ∧ t≤n ∧ p t>0 ∧ excess e t≥(p t:Int)) := by
  simp only [inH, Bool.and_eq_true]
  have hl : good (lowerMask p) n e = true ↔ (∀ t, 0<t → t≤n → p t>0 → (1:Int)-2*(p t:Int) ≤ excess e t) := by
    simp only [good,List.all_eq_true,List.mem_range,lowerMask,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq,excess]
    constructor
    · intro h t ht htn hp
      have hi := h (t-1) (by omega)
      have he : t-1+1=t := by omega
      rw [he] at hi
      omega
    · intro h i hi
      by_cases hp : p (i+1)=0
      · exact Or.inl hp
      · exact Or.inr (h (i+1) (by omega) (by omega) (by omega))
  rw [hl]
  constructor
  · intro ⟨hlo,hn⟩
    refine ⟨hlo,?_⟩
    apply Classical.byContradiction
    intro hnex
    have hg : good (nohitMask p) n e = true := by
      simp only [good,List.all_eq_true,List.mem_range,nohitMask,Bool.and_eq_true,lowerMask,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq]
      intro i hi
      by_cases hp : p (i+1)=0
      · exact ⟨Or.inl hp,Or.inl hp⟩
      · refine ⟨Or.inr (hlo (i+1) (by omega) (by omega) (by omega)),Or.inr ?_⟩
        apply Classical.byContradiction
        intro hbad
        apply hnex
        exact ⟨i+1,by omega,by omega,by omega,by simp [excess]; omega⟩
    simp [hg] at hn
  · intro ⟨hlo,t,ht,htn,hp,hh⟩
    refine ⟨hlo,?_⟩
    cases he : good (nohitMask p) n e with
    | false => rfl
    | true =>
      simp only [good,List.all_eq_true,List.mem_range,nohitMask,Bool.and_eq_true,lowerMask,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at he
      have hi := he (t-1) (by omega)
      have ht1 : t-1+1=t := by omega
      rw [ht1] at hi
      simp [excess] at hh
      omega

theorem allowed_characterization {n : Nat} {e : List Nat} : allowed n e = true ↔ ∃ t, 0<t ∧ t≤n ∧ excess e t>0 := by
  simp only [allowed]
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have he : good forbidMask n e = true := by
      simp only [good,List.all_eq_true,List.mem_range,forbidMask,decide_eq_true_eq]
      intro i hi
      apply Classical.byContradiction
      intro hb
      exact hn ⟨i+1,by omega,by omega,by simp [excess]; omega⟩
    simp [he] at h
  · intro ⟨t,ht,htn,hp⟩
    cases he : good forbidMask n e with
    | false => rfl
    | true =>
      simp only [good,List.all_eq_true,List.mem_range,forbidMask,decide_eq_true_eq] at he
      have hi := he (t-1) (by omega)
      have ht1 : t-1+1=t := by omega
      rw [ht1] at hi
      simp [excess] at hp
      omega

theorem H_allowed {p : Nat → Nat} {n : Nat} {e : List Nat} (h : inH p n e = true) : allowed n e = true := by
  rcases (H_characterization.mp h).2 with ⟨t,ht,htn,hp,he⟩
  exact allowed_characterization.mpr ⟨t,ht,htn,by omega⟩

theorem H_mono {p : Nat → Nat} {n : Nat} {e a : List Nat} (h : dominates e a) (hh : inH p n e = true) : inH p n a = true := by
  rcases H_characterization.mp hh with ⟨hl,t,ht,htn,hp,he⟩
  apply H_characterization.mpr
  refine ⟨?_,t,ht,htn,hp,?_⟩
  · intro t ht hn hp
    have := excess_mono h t
    have := hl t ht hn hp
    omega
  · have := excess_mono h t; omega

theorem allowed_mono {n : Nat} {e a : List Nat} (h : dominates e a) (hh : allowed n e = true) : allowed n a = true := by
  rcases allowed_characterization.mp hh with ⟨t,ht,htn,he⟩
  exact allowed_characterization.mpr ⟨t,ht,htn,by have := excess_mono h t; omega⟩

theorem weight_box (p : Nat → Nat) (n : Nat) (e : List Nat) : weight p n e ≤ 3 := by
  unfold weight
  split <;> try decide
  split <;> decide

theorem weight_le_two (p : Nat → Nat) (n : Nat) (e : List Nat) : weight p n e ≤ 2 := by
  unfold weight
  split <;> try decide
  split <;> decide

theorem shift_constraint {p : Nat → Nat} {n : Nat} {e a : List Nat} (h : dominates e a) : weight p n e ≤ weight p n a := by
  by_cases hh : inH p n e = true
  · simp [weight,hh,H_mono h hh]
  · by_cases ha : allowed n e = true
    · simp [weight,hh,ha,allowed_mono h ha]; split <;> decide
    · simp [weight,hh,ha]

theorem threshold_constraint {p : Nat → Nat} {n r : Nat} {e : List Nat} (h : dominates e (tau r)) : weight p n e = 0 := by
  have ha : allowed n e = false := by
    cases he : allowed n e
    · rfl
    · rcases allowed_characterization.mp he with ⟨t,ht,htn,hp⟩
      have := threshold_excess h t
      omega
  have hh : inH p n e = false := by
    cases he : inH p n e
    · rfl
    · have := H_allowed he
      simp [ha] at this
  simp [weight,hh,ha]

theorem matching_constraint (p : Nat → Nat) (n : Nat) (a b c : List Nat) : weight p n a+weight p n b+weight p n c ≤ 6 := by
  have := weight_le_two p n a
  have := weight_le_two p n b
  have := weight_le_two p n c
  omega

theorem pair_constraint {p : Nat → Nat} {n : Nat} {a b c e : List Nat} (ha : a.Nodup) (hb : b.Nodup) (hc : c.Nodup)
    (hab : disjoint a b) (hac : disjoint a c) (hbc : disjoint b c)
    (hea : dominates e a) (heb : dominates e b) : weight p n e + weight p n c ≤ 3 := by
  have hbad : ¬ (inH p n e = true ∧ inH p n c = true) := by
    intro ⟨he,hc'⟩
    rcases (H_characterization.mp he).2 with ⟨t,ht,htn,hp,hx⟩
    have hl := (H_characterization.mp hc').1 t ht htn hp
    have hp := pair_excess ha hb hc hab hac hbc hea heb t
    omega
  by_cases he : inH p n e = true <;> by_cases hc : inH p n c = true <;> by_cases ae : allowed n e = true <;> by_cases ac : allowed n c = true <;> simp_all [weight]

#print axioms shift_constraint
#print axioms threshold_constraint
#print axioms matching_constraint
#print axioms pair_constraint
end BenceMuk39
