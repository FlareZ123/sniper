import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RainbowSharp57
abbrev V := Fin 10

def vertices : List V := List.finRange 10

def leafEdges : List (V × V) :=
  [(0,1),(0,2),(0,5),(1,4),(1,6),(2,5),(2,7),(3,4),(3,5),(3,6),(4,7),(6,7)]

def centerEdges : List (V × V) :=
  [(8,0),(8,2),(8,4),(8,6),(9,1),(9,3),(9,5),(9,7)]

def adj (u v : V) : Bool :=
  (leafEdges ++ centerEdges).contains (u,v) ||
  (leafEdges ++ centerEdges).contains (v,u)

def nbr (v : V) : List V := vertices.filter (adj v)
def closed (v : V) : List V := v :: nbr v

def Dom (R : List V) : Prop := ∀ v : V, v ∈ R ∨ ∃ u : V, u ∈ R ∧ adj u v = true

def Roman (A B : List V) : Prop :=
  (∀ v : V, v ∈ A → v ∉ B) ∧
  ∀ v : V, v ∈ A ∨ v ∈ B ∨ ∃ u : V, u ∈ A ∧ adj u v = true

def HasNbr (R : List V) (v : V) : Prop := ∃ u : V, u ∈ R ∧ adj u v = true
instance (R : List V) (v : V) : Decidable (HasNbr R v) := inferInstanceAs (Decidable (∃ u : V, u ∈ R ∧ adj u v = true))

def Rainbow (R B : List V) : Prop :=
  (∀ v : V, v ∈ R → v ∉ B) ∧
  ∀ v : V, v ∈ R ∨ v ∈ B ∨
    (HasNbr R v ∧ HasNbr B v)

instance (R : List V) : Decidable (Dom R) := inferInstanceAs (Decidable (∀ v : V, v ∈ R ∨ ∃ u : V, u ∈ R ∧ adj u v = true))
instance (A B : List V) : Decidable (Roman A B) := inferInstanceAs (Decidable ((∀ v : V, v ∈ A → v ∉ B) ∧ ∀ v : V, v ∈ A ∨ v ∈ B ∨ ∃ u : V, u ∈ A ∧ adj u v = true))
instance (R B : List V) : Decidable (Rainbow R B) := inferInstanceAs (Decidable ((∀ v : V, v ∈ R → v ∉ B) ∧ ∀ v : V, v ∈ R ∨ v ∈ B ∨ (HasNbr R v ∧ HasNbr B v)))

theorem adj_symm : ∀ u v : V, adj u v = adj v u := by decide

theorem adj_loopless : ∀ v : V, adj v v = false := by decide

theorem degree_four : ∀ v : V, (nbr v).length = 4 := by decide

theorem vertex_count : vertices.length = 10 := by decide

theorem vertices_nodup : vertices.Nodup := List.nodup_finRange 10

theorem mem_nbr {u v : V} : v ∈ nbr u ↔ adj u v = true := by
  simp [nbr, vertices, List.mem_finRange]

def path : V → List V
  | ⟨0,_⟩ => [8,0]
  | ⟨1,_⟩ => [8,0,1]
  | ⟨2,_⟩ => [8,2]
  | ⟨3,_⟩ => [8,4,3]
  | ⟨4,_⟩ => [8,4]
  | ⟨5,_⟩ => [8,0,5]
  | ⟨6,_⟩ => [8,6]
  | ⟨7,_⟩ => [8,2,7]
  | ⟨8,_⟩ => [8]
  | ⟨9,_⟩ => [8,0,1,9]

def walk : List V → Bool
  | u :: v :: t => adj u v && walk (v :: t)
  | _ => true

theorem connected_paths : ∀ v : V,
  (path v).head? = some 8 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem cover_bound (R : List V) (h : Dom R) : 10 ≤ 5 * R.length := by
  have sub : vertices ⊆ R.flatMap closed := by
    intro v _
    rcases h v with hv | ⟨u, hu, huv⟩
    · exact List.mem_flatMap.mpr ⟨v, hv, by simp [closed]⟩
    · exact List.mem_flatMap.mpr ⟨u, hu, by simp [closed, mem_nbr, huv]⟩
  have cap := vertices_nodup.length_le_of_subset sub
  have hlen : (R.flatMap closed).length = 5 * R.length := by
    clear h sub cap
    induction R with
    | nil => simp
    | cons a t ih =>
      rw [List.flatMap_cons, List.length_append, ih]
      simp only [closed, List.length_cons, degree_four]
      omega
  rw [vertex_count, hlen] at cap
  exact cap

theorem roman_cover (A B : List V) (h : Roman A B) :
    10 ≤ 5 * A.length + B.length := by
  have sub : vertices ⊆ A.flatMap closed ++ B := by
    intro v _
    rcases h.2 v with ha | hb | ⟨u,hu,huv⟩
    · exact List.mem_append_left _ (List.mem_flatMap.mpr ⟨v,ha,by simp [closed]⟩)
    · exact List.mem_append_right _ hb
    · exact List.mem_append_left _ (List.mem_flatMap.mpr ⟨u,hu,by simp [closed,mem_nbr,huv]⟩)
  have cap := vertices_nodup.length_le_of_subset sub
  have hlen : (A.flatMap closed).length = 5 * A.length := by
    clear h sub cap
    induction A with
    | nil => simp
    | cons a t ih =>
      rw [List.flatMap_cons, List.length_append, ih]
      simp only [closed, List.length_cons, degree_four]
      omega
  simpa [vertex_count, hlen] using cap

theorem domination_exact : Dom [8,9] ∧ ∀ R : List V, Dom R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h
    have := cover_bound R h
    omega

theorem roman_exact : Roman [8,9] [] ∧ ∀ A B : List V, Roman A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h
    have := roman_cover A B h
    omega

theorem rainbow_swap {R B : List V} (h : Rainbow R B) : Rainbow B R := by
  constructor
  · intro v hv hrv
    exact h.1 v hrv hv
  · intro v
    rcases h.2 v with hr | hb | ⟨hr,hb⟩
    · exact Or.inr (Or.inl hr)
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨hb,hr⟩)

theorem red_at_least_two {R B : List V} (h : Rainbow R B)
    (small : R.length + B.length ≤ 4) : 2 ≤ R.length := by
  by_cases ht : 2 ≤ R.length
  · exact ht
  · exfalso
    cases R with
    | nil =>
      have sub : vertices ⊆ B := by
        intro v _
        simpa [HasNbr] using h.2 v
      have cap := vertices_nodup.length_le_of_subset sub
      rw [vertex_count] at cap
      simp at small
      omega
    | cons u t =>
      have htlen : t.length = 0 := by simp only [List.length_cons] at ht; omega
      have ht0 := List.eq_nil_of_length_eq_zero htlen
      subst t
      have sub : vertices ⊆ [u] ++ B ++ nbr u := by
        intro v _
        rcases h.2 v with hr | hb | ⟨⟨a,ha,hav⟩,_⟩
        · exact List.mem_append_left _ (List.mem_append_left _ hr)
        · exact List.mem_append_left _ (List.mem_append_right _ hb)
        · have ae : a = u := by simpa using ha
          subst a
          exact List.mem_append_right _ (mem_nbr.mpr hav)
      have cap := vertices_nodup.length_le_of_subset sub
      simp only [vertex_count, List.length_append, List.length_cons, List.length_nil, degree_four] at cap
      simp only [List.length_cons, List.length_nil] at small
      omega

-- Fast finite mask check, with an explicit correspondence to the literal graph.
def cm (v : V) : Nat :=
  match v.val with
  | 0 => 295 | 1 => 595 | 2 => 421 | 3 => 632 | 4 => 410
  | 5 => 557 | 6 => 458 | 7 => 724 | 8 => 341 | _ => 682

def sm (v : V) : Nat := 2 ^ v.val

def cov (a b c d : V) : Nat := cm a ||| cm b ||| sm c ||| sm d

theorem cm_bits : ∀ u v : V, (cm u).testBit v.val = (decide (u=v) || adj u v) := by decide

theorem cm_bound : ∀ u : V, cm u < 2^10 := by decide

theorem full_bits : ∀ v : V, (1023 : Nat).testBit v.val = true := by decide

theorem sm_bits (u v : V) : (sm u).testBit v.val = decide (u=v) := by
  simp [sm, Nat.testBit_two_pow, Fin.ext_iff]

theorem sm_bound (u : V) : sm u < 2^10 := Nat.pow_lt_pow_right (by decide) u.isLt

theorem cov_bound (a b c d : V) : cov a b c d < 2^10 :=
  Nat.or_lt_two_pow (Nat.or_lt_two_pow (Nat.or_lt_two_pow (cm_bound a) (cm_bound b)) (sm_bound c)) (sm_bound d)

theorem cov_eq_full (a b c d : V)
    (h : ∀ v : V, v=a ∨ v=b ∨ v=c ∨ v=d ∨ adj a v = true ∨ adj b v = true) :
    cov a b c d = 1023 := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<10
  · let v : V := ⟨i,hi⟩
    change (cov a b c d).testBit v.val = (1023 : Nat).testBit v.val
    simp only [cov, Nat.testBit_or, cm_bits, sm_bits, full_bits]
    rcases h v with ha|hb|hc|hd|hea|heb
    · simp [ha]
    · simp [hb]
    · simp [hc]
    · simp [hd]
    · simp [hea]
    · simp [heb]
  · have hp : 2^10 ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (cov_bound a b c d) hp),
      Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (by decide : 1023 < 2^10) hp)]

def quadCheck (a b c d : V) : Bool :=
  !(a==c || a==d || b==c || b==d) && (cov a b c d == 1023) && (cov c d a b == 1023)

theorem no_quad_fast : ∀ a b c d : V, quadCheck a b c d = false := by decide

theorem no_quad (a b c d : V) : ¬Rainbow [a,b] [c,d] := by
  intro h
  have hac : a ≠ c := fun he => h.1 a (by simp) (by simp [he])
  have had : a ≠ d := fun he => h.1 a (by simp) (by simp [he])
  have hbc : b ≠ c := fun he => h.1 b (by simp) (by simp [he])
  have hbd : b ≠ d := fun he => h.1 b (by simp) (by simp [he])
  have redcov : cov a b c d = 1023 := by
    apply cov_eq_full
    intro v
    rcases h.2 v with hr | hb | ⟨⟨u,hu,huv⟩,_⟩
    · simp only [List.mem_cons, List.mem_nil_iff, or_false] at hr
      rcases hr with he|he
      · exact Or.inl he
      · exact Or.inr (Or.inl he)
    · simp only [List.mem_cons, List.mem_nil_iff, or_false] at hb
      rcases hb with he|he
      · exact Or.inr (Or.inr (Or.inl he))
      · exact Or.inr (Or.inr (Or.inr (Or.inl he)))
    · simp only [List.mem_cons, List.mem_nil_iff, or_false] at hu
      rcases hu with he|he
      · subst u; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl huv))))
      · subst u; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr huv))))
  have bluecov : cov c d a b = 1023 := by
    apply cov_eq_full
    intro v
    rcases h.2 v with hr | hb | ⟨_,⟨u,hu,huv⟩⟩
    · simp only [List.mem_cons, List.mem_nil_iff, or_false] at hr
      rcases hr with he|he
      · exact Or.inr (Or.inr (Or.inl he))
      · exact Or.inr (Or.inr (Or.inr (Or.inl he)))
    · simp only [List.mem_cons, List.mem_nil_iff, or_false] at hb
      rcases hb with he|he
      · exact Or.inl he
      · exact Or.inr (Or.inl he)
    · simp only [List.mem_cons, List.mem_nil_iff, or_false] at hu
      rcases hu with he|he
      · subst u; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl huv))))
      · subst u; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr huv))))
  have hc : quadCheck a b c d = true := by
    simp [quadCheck, hac, had, hbc, hbd, redcov, bluecov]
  rw [no_quad_fast a b c d] at hc
  contradiction

theorem two_list {l : List V} (h : l.length = 2) : ∃ a b : V, l = [a,b] := by
  cases l with
  | nil => simp at h
  | cons a t =>
    cases t with
    | nil => simp at h
    | cons b s =>
      have hs : s.length = 0 := by simp only [List.length_cons] at h; omega
      have := List.eq_nil_of_length_eq_zero hs
      subst s
      exact ⟨a,b,rfl⟩

theorem rainbow_lower (R B : List V) (h : Rainbow R B) : 5 ≤ R.length+B.length := by
  by_cases ht : 5 ≤ R.length+B.length
  · exact ht
  · exfalso
    have sm : R.length+B.length ≤ 4 := by omega
    have r := red_at_least_two h sm
    have hblue := red_at_least_two (rainbow_swap h) (by omega)
    have hr : R.length = 2 := by omega
    have hb : B.length = 2 := by omega
    obtain ⟨a,bv,he⟩ := two_list hr
    obtain ⟨c,d,hf⟩ := two_list hb
    subst R B
    exact no_quad a bv c d h

theorem rainbow_exact : Rainbow [1,2] [0,3,4] ∧ ∀ R B : List V, Rainbow R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower⟩

theorem literal_disproof : Dom [8,9] ∧ Roman [8,9] [] ∧
    (∀ R B : List V, Rainbow R B → 2 * ([8,9] : List V).length < R.length+B.length) := by
  exact ⟨domination_exact.1, roman_exact.1, fun R B h => by have := rainbow_lower R B h; simp; omega⟩

#print axioms adj_symm
#print axioms adj_loopless
#print axioms degree_four
#print axioms connected_paths
#print axioms cover_bound
#print axioms roman_cover
#print axioms domination_exact
#print axioms roman_exact
#print axioms no_quad
#print axioms rainbow_exact
#print axioms literal_disproof
end RainbowSharp57
