import LauCensus84

namespace LauCensus84

theorem insert_perm (x : Nat) (l : List Nat) : (insert x l).Perm (x::l) := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    unfold insert
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons y ih).trans (List.Perm.swap x y ys)

theorem sort_perm (l : List Nat) : (sort l).Perm l := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons x xs ih => exact (insert_perm x (sort xs)).trans (List.Perm.cons x ih)

theorem fold_unique_mem (l acc : List Nat) (x : Nat) :
    x ∈ l.foldl (fun a y => if a.contains y then a else y::a) acc ↔ x ∈ acc ∨ x ∈ l := by
  induction l generalizing acc with
  | nil => simp
  | cons y ys ih =>
    simp only [List.foldl_cons, List.mem_cons]
    split
    · rename_i h
      have hy : y ∈ acc := List.contains_iff_mem.mp h
      rw [ih]
      constructor
      · intro hp; rcases hp with h1|h2
        · exact Or.inl h1
        · exact Or.inr (Or.inr h2)
      · intro hp; rcases hp with h1|he|h2
        · exact Or.inl h1
        · exact Or.inl (he ▸ hy)
        · exact Or.inr h2
    · rw [ih]
      simp only [List.mem_cons]
      simp only [or_assoc, or_left_comm, or_comm]

theorem unique_mem (l : List Nat) (x : Nat) : x ∈ unique l ↔ x ∈ l := by
  unfold unique
  rw [fold_unique_mem]; simp

def vertexWeight (n : Nat) (es : List (Nat × Nat)) (ls : Array Nat) (v : Nat) : Nat :=
  ls[v]! + ((es.zipIdx).filterMap fun (e,j) => if e.1=v || e.2=v then some ls[n+j]! else none).sum

theorem weights_eq (n : Nat) (es : List (Nat × Nat)) (ls : Array Nat) :
  weights n es ls = (List.range n).map (vertexWeight n es ls) := rfl

theorem weight_at (n : Nat) (es : List (Nat × Nat)) (ls : Array Nat) (v : Nat) (hv : v<n) :
  (weights n es ls).toArray[v]! = vertexWeight n es ls v := by
  rw [weights_eq, List.getElem!_toArray, getElem!_pos]
  · rw [List.getElem_map, List.getElem_range]
  · simp [hv]

def ActualThreeLabeling (n : Nat) (es : List (Nat × Nat)) (ls : Array Nat) : Prop :=
  es.length=n ∧ ls.toList.Perm ((List.range (2*n)).map (·+1)) ∧
  (∀ u v, (u,v) ∈ es → u<n ∧ v<n ∧ u≠v ∧ vertexWeight n es ls u ≠ vertexWeight n es ls v) ∧
  ∃ a b c : Nat, ∀ v, v<n → vertexWeight n es ls v=a ∨ vertexWeight n es ls v=b ∨ vertexWeight n es ls v=c

theorem witness_sound (n : Nat) (row : Entry) (h : validWitness n row = true) :
    ∃ es, decode n row.1 = some es ∧ ActualThreeLabeling n es (labels row.2) := by
  unfold validWitness at h
  split at h
  · contradiction
  · rename_i es he
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨⟨⟨⟨hlen,hbounds⟩,hperm⟩,hproper⟩,hthree⟩
    refine ⟨es,he,hlen,?_,?_,?_⟩
    · have hp := (sort_perm (labels row.snd).toList).symm
      rw [hperm] at hp
      exact hp
    · intro u v hm
      have hb := List.all_eq_true.mp hbounds (u,v) hm
      simp only [Bool.and_eq_true,decide_eq_true_eq] at hb
      have hp := bne_iff_ne.mp (List.all_eq_true.mp hproper (u,v) hm)
      change (weights n es (labels row.snd)).toArray[u]! ≠ (weights n es (labels row.snd)).toArray[v]! at hp
      rw [weight_at n es (labels row.snd) u hb.1.1, weight_at n es (labels row.snd) v hb.1.2] at hp
      exact ⟨hb.1.1,hb.1.2,hb.2,hp⟩
    · have hex : ∃ a b c : Nat, unique (weights n es (labels row.snd)) = [a,b,c] := by
        generalize hq : unique (weights n es (labels row.snd)) = l at hthree ⊢
        cases l with
        | nil => simp at hthree
        | cons a l =>
          cases l with
          | nil => simp at hthree
          | cons b l =>
            cases l with
            | nil => simp at hthree
            | cons c l =>
              have hz : l = [] := by simpa using hthree
              exact ⟨a,b,c,by rw [hz]⟩
      obtain ⟨a,b,c,hq⟩ := hex
      refine ⟨a,b,c,?_⟩
      intro v hv
      have hm : vertexWeight n es (labels row.snd) v ∈ weights n es (labels row.snd) := by
        rw [weights_eq]
        exact List.mem_map.mpr ⟨v,List.mem_range.mpr hv,rfl⟩
      have hu := (unique_mem _ _).mpr hm
      rw [hq] at hu
      simpa only [List.mem_cons,List.mem_nil_iff,or_false] using hu

theorem checkedRow_sound (n : Nat) (row : Entry) (h : checkedRow n row = true) :
    ∃ es, decode n row.1 = some es ∧ ActualThreeLabeling n es (labels row.2) :=
  witness_sound n row (Bool.and_eq_true _ _ ▸ h).2

#print axioms witness_sound
#print axioms checkedRow_sound
end LauCensus84
