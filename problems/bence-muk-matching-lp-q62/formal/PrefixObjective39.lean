import PrefixDP39
namespace BenceMuk39

def edges (n r : Nat) : List (List Nat) := (subsets n).filter (fun e => decide (e.length=r))
def objective (p : Nat → Nat) (n r : Nat) : Nat := ((edges n r).map (weight p n)).sum

theorem edges_exact {n r : Nat} {e : List Nat} : e ∈ edges n r ↔ e.Pairwise (· < ·) ∧ (∀ x ∈ e, x<n) ∧ e.length=r := by
  simp only [edges,List.mem_filter,decide_eq_true_eq]
  constructor
  · intro ⟨he,hr⟩
    exact ⟨subsets_sorted he,subsets_bound he,hr⟩
  · intro ⟨hs,hb,hr⟩
    exact ⟨subsets_complete hs hb,hr⟩

theorem edges_nodup (n r : Nat) : (edges n r).Nodup := (subsets_nodup n).sublist List.filter_sublist

theorem goodCount_edges (m : Nat → Nat → Bool) (n r : Nat) : goodCount m n r = (edges n r).countP (good m n) := by
  rw [goodCount,edges,List.countP_filter]
  apply List.countP_congr
  intro e he
  simp [Bool.and_comm]

theorem dp_edges (m : Nat → Nat → Bool) (n r : Nat) : dpCount m n r = (edges n r).countP (good m n) := by
  rw [dp_correct,goodCount_edges]

theorem count_all (n r : Nat) : dpCount (fun _ _ => true) n r = (edges n r).length := by
  rw [dp_edges]
  apply List.countP_eq_length.mpr
  intro e he
  simp [good]

theorem nohit_lower (p : Nat → Nat) (n : Nat) (e : List Nat) (h : good (nohitMask p) n e = true) : good (lowerMask p) n e = true := by
  simp only [good,List.all_eq_true,nohitMask,Bool.and_eq_true] at h ⊢
  intro t ht; exact (h t ht).1

theorem weight_sum_aux (p : Nat → Nat) (n : Nat) (l : List (List Nat)) :
  (l.map (weight p n)).sum + l.countP (good (nohitMask p) n) + l.countP (good forbidMask n)
  = l.countP (good (lowerMask p) n) + l.length := by
  induction l with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons,List.sum_cons,List.countP_cons,List.length_cons]
    have hb : good (nohitMask p) n e = true → good (lowerMask p) n e = true := nohit_lower p n e
    have ha : inH p n e = true → allowed n e = true := H_allowed
    by_cases h1 : good (lowerMask p) n e = true <;> by_cases h2 : good (nohitMask p) n e = true <;> by_cases h3 : good forbidMask n e = true <;> simp_all [weight,inH,allowed] <;> omega

theorem objective_identity (p : Nat → Nat) (n r : Nat) :
  objective p n r + dpCount (nohitMask p) n r + dpCount forbidMask n r
  = dpCount (lowerMask p) n r + dpCount (fun _ _ => true) n r := by
  rw [dp_edges,dp_edges,dp_edges,count_all,objective]
  exact weight_sum_aux p n (edges n r)

def feasible (w : List Nat → Nat) (n r : Nat) : Prop :=
  (∀ e ∈ edges n r, w e ≤ 3) ∧
  (∀ e ∈ edges n r, ∀ a ∈ edges n r, dominates e a → w e ≤ w a) ∧
  (∀ e ∈ edges n r, dominates e (tau r) → w e = 0) ∧
  (∀ a ∈ edges n r, ∀ b ∈ edges n r, ∀ c ∈ edges n r, disjoint a b → disjoint a c → disjoint b c → w a+w b+w c≤6) ∧
  (∀ e ∈ edges n r, ∀ a ∈ edges n r, ∀ b ∈ edges n r, ∀ c ∈ edges n r, disjoint a b → disjoint a c → disjoint b c → dominates e a → dominates e b → w e+w c≤3)

theorem weight_feasible (p : Nat → Nat) (n r : Nat) : feasible (weight p n) n r := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro e he; exact weight_box p n e
  · intro e he a ha h; exact shift_constraint h
  · intro e he h; exact threshold_constraint h
  · intro a ha b hb c hc hab hac hbc; exact matching_constraint p n a b c
  · intro e he a ha b hb c hc hab hac hbc hea heb
    have hn (a : List Nat) (ha : a ∈ edges n r) : a.Nodup := (edges_exact.mp ha).1.imp (fun h => Nat.ne_of_lt h)
    exact pair_constraint (hn a ha) (hn b hb) (hn c hc) hab hac hbc hea heb

#print axioms edges_exact
#print axioms edges_nodup
#print axioms objective_identity
#print axioms weight_feasible
end BenceMuk39
