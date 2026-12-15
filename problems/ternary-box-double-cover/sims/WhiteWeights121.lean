import Std

namespace WhiteWeights121

-- All weights are natural numbers after clearing the common dyadic
-- denominator for a local factor.  A row is the local coefficient
-- followed by its independent child weights.
def lo (row : List (Nat × Nat)) : Nat := (row.map Prod.fst).prod
def hi (row : List (Nat × Nat)) : Nat := (row.map Prod.snd).prod

theorem row_le (row : List (Nat × Nat)) (h : ∀ a ∈ row, a.1 ≤ a.2) : lo row ≤ hi row := by
  induction row with
  | nil => simp [lo,hi]
  | cons a r ih =>
    simp only [lo,hi,List.map_cons,List.prod_cons]
    exact Nat.mul_le_mul (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem row_pos (row : List (Nat × Nat)) (h : ∀ a ∈ row, 0 < a.2) : 0 < hi row := by
  induction row with
  | nil => decide
  | cons a r ih =>
    simp only [hi,List.map_cons,List.prod_cons]
    exact Nat.mul_pos (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem row_strict (row : List (Nat × Nat)) (h : ∀ a ∈ row, a.1 ≤ a.2)
    (hp : ∀ a ∈ row, 0 < a.2) (hs : ∃ a ∈ row, a.1 < a.2) : lo row < hi row := by
  induction row with
  | nil => simp at hs
  | cons a r ih =>
    have hl := row_le r (fun b hb => h b (by simp [hb]))
    have hr := row_pos r (fun b hb => hp b (by simp [hb]))
    have ha := h a (by simp)
    have hap := hp a (by simp)
    simp only [lo,hi,List.map_cons,List.prod_cons] at *
    obtain ⟨b,hb,hb'⟩ := hs
    rcases List.mem_cons.mp hb with rfl | hb
    · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ hl) (Nat.mul_lt_mul_of_pos_right hb' hr)
    · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ ha)
        (Nat.mul_lt_mul_of_pos_left (ih (fun b hb => h b (by simp [hb]))
          (fun b hb => hp b (by simp [hb])) ⟨b,hb,hb'⟩) hap)

def lowMass (rows : List (List (Nat × Nat))) : Nat := (rows.map lo).sum
def highMass (rows : List (List (Nat × Nat))) : Nat := (rows.map hi).sum

theorem mass_le (rows : List (List (Nat × Nat)))
    (h : ∀ r ∈ rows, ∀ a ∈ r, a.1 ≤ a.2) : lowMass rows ≤ highMass rows := by
  induction rows with
  | nil => decide
  | cons r rs ih =>
    simp only [lowMass,highMass,List.map_cons,List.sum_cons]
    exact Nat.add_le_add (row_le r (h r (by simp))) (ih (fun t ht => h t (by simp [ht])))

-- A strict local coefficient or strict child probability forces strict
-- total mass, provided the corresponding upper-weight row is feasible.
theorem mass_strict (rows : List (List (Nat × Nat)))
    (h : ∀ r ∈ rows, ∀ a ∈ r, a.1 ≤ a.2)
    (hs : ∃ r ∈ rows, (∀ a ∈ r, 0 < a.2) ∧ (∃ a ∈ r, a.1 < a.2)) :
    lowMass rows < highMass rows := by
  induction rows with
  | nil => simp at hs
  | cons r rs ih =>
    have h1 := row_le r (h r (by simp))
    have h2 := mass_le rs (fun t ht => h t (by simp [ht]))
    simp only [lowMass,highMass,List.map_cons,List.sum_cons] at *
    obtain ⟨q,hq,hp,hd⟩ := hs
    rcases List.mem_cons.mp hq with rfl | hq
    · exact Nat.add_lt_add_of_lt_of_le (row_strict q (h q (by simp)) hp hd) h2
    · exact Nat.add_lt_add_of_le_of_lt h1 (ih (fun t ht => h t (by simp [ht])) ⟨q,hq,hp,hd⟩)

-- Product-distribution marginalization: each child has two possible sign
-- weights; the summation over all other children is their total mass.
def integrate (weights : List (Nat × Nat)) (f : List Bool → Nat) : Nat :=
  match weights with
  | [] => f []
  | w::ws => w.1 * integrate ws (fun b => f (false::b)) +
              w.2 * integrate ws (fun b => f (true::b))

def totals (weights : List (Nat × Nat)) : Nat := (weights.map (fun w => w.1 + w.2)).prod

theorem integrate_const (ws : List (Nat × Nat)) (k : Nat) :
    integrate ws (fun _ => k) = totals ws * k := by
  induction ws with
  | nil => simp [integrate,totals]
  | cons w ws ih => simp only [integrate,ih,totals,List.map_cons,List.prod_cons];
                    simp [Nat.add_mul,Nat.mul_assoc]

theorem integrate_add (ws : List (Nat × Nat)) (f g : List Bool → Nat) :
    integrate ws (fun b => f b + g b) = integrate ws f + integrate ws g := by
  induction ws generalizing f g with
  | nil => rfl
  | cons w ws ih =>
    simp only [integrate,ih,Nat.mul_add]
    omega

theorem integrate_scale (ws : List (Nat × Nat)) (k : Nat) (f : List Bool → Nat) :
    integrate ws (fun b => k * f b) = k * integrate ws f := by
  induction ws generalizing f with
  | nil => rfl
  | cons w ws ih =>
    simp only [integrate,ih,Nat.mul_add]
    rw [Nat.mul_left_comm w.1 k,Nat.mul_left_comm w.2 k]

def indicator (s : Bool) (i : Nat) (b : List Bool) : Nat :=
  if b[i]? = some s then 1 else 0

-- The exact marginal identity used when expanding the exit coefficient
-- as a sum of contributions from individual child ports.
theorem integrate_indicator (pre post : List (Nat × Nat)) (w : Nat × Nat) (s : Bool) :
    integrate (pre ++ w::post) (indicator s pre.length) =
      totals pre * (if s then w.2 else w.1) * totals post := by
  induction pre with
  | nil =>
    cases s <;> simp [integrate,indicator,integrate_const,totals]
  | cons a pre ih =>
    have e0 : (fun b => indicator s (a::pre).length (false::b)) = indicator s pre.length := by
      funext b; simp [indicator]
    have e1 : (fun b => indicator s (a::pre).length (true::b)) = indicator s pre.length := by
      funext b; simp [indicator]
    simp only [List.cons_append,integrate,e0,e1,ih,totals,List.map_cons,List.prod_cons]
    simp [Nat.add_mul,Nat.mul_assoc]

-- Neither nonlinear primitive seed admits three consecutive cut sizes.
def catAllowed (d a : Nat) : Prop := a = 0 ∨ a = 1 ∨ a = d ∨ a + 1 = 2*d ∨ a = 2*d

theorem cat_gap (d a : Nat) (hd : 3 ≤ d) (h0 : catAllowed d a) (h1 : catAllowed d (a+1)) :
    a = 0 ∨ a + 1 = 2*d := by
  simp only [catAllowed] at *
  omega

theorem cat_no_three (d a : Nat) (hd : 3 ≤ d) (h0 : catAllowed d a)
    (h1 : catAllowed d (a+1)) (h2 : catAllowed d (a+2)) : False := by
  have h := cat_gap d a hd h0 h1
  have k := cat_gap d (a+1) hd h1 h2
  omega

def simplexAllowed (a : Nat) : Prop := a = 0 ∨ a = 1 ∨ a = 8 ∨ a = 9

theorem simplex_gap (a : Nat) (h0 : simplexAllowed a) (h1 : simplexAllowed (a+1)) :
    a = 0 ∨ a = 8 := by
  simp only [simplexAllowed] at *; omega

-- A vertex blocks at most one differing edge.  If every differing edge
-- were blocked, choosing a blocking vertex would inject the edge list
-- into the shorter list of nonterminal vertices of the differing forest.
theorem some_unblocked {E V : Type} (edges : List E) (verts : List V)
    (he : edges.Nodup) (hsize : verts.length < edges.length) (blocks : V → E → Prop)
    (hone : ∀ v e f, blocks v e → blocks v f → e = f) :
    ∃ e ∈ edges, ∀ v ∈ verts, ¬ blocks v e := by
  classical
  apply Classical.byContradiction
  intro h
  have hb : ∀ e ∈ edges, ∃ v ∈ verts, blocks v e := by
    intro e hm
    apply Classical.byContradiction
    intro hn
    exact h ⟨e,hm,by intro v hv hve; exact hn ⟨v,hv,hve⟩⟩
  let chooseV : {e : E // e ∈ edges} → V := fun e => Classical.choose (hb e.1 e.2)
  have hv : ∀ e, chooseV e ∈ verts ∧ blocks (chooseV e) e.1 :=
    fun e => Classical.choose_spec (hb e.1 e.2)
  have hvnodup : (edges.attach.map Subtype.val).Nodup := by
    simpa using he
  have hpair := List.pairwise_map.mp hvnodup
  have hlist : (edges.attach.map chooseV).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp (l := edges.attach) ?_ hpair
    intro a b hab heq
    apply hab
    exact hone (chooseV a) a.1 b.1 (hv a).2 (heq ▸ (hv b).2)
  have hsub : edges.attach.map chooseV ⊆ verts := by
    intro v hvm
    obtain ⟨e,_,rfl⟩ := List.mem_map.mp hvm
    exact (hv e).1
  have hh := List.Nodup.length_le_of_subset hlist hsub
  simp at hh
  omega

#print axioms row_strict
#print axioms mass_strict
#print axioms integrate_indicator
#print axioms integrate_add
#print axioms cat_no_three
#print axioms simplex_gap
#print axioms some_unblocked
end WhiteWeights121
