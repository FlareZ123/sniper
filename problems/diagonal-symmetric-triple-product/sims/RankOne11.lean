import Lean
namespace RankOne
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

def Paired (l : List Nat) : Prop := ∀ n : Nat, l.count n % 2 = 0

theorem paired_of_finite (l : List Nat)
    (h : ∀ n ∈ l, l.count n % 2 = 0) : Paired l := by
  intro n
  by_cases hn : n ∈ l
  · exact h n hn
  · rw [List.count_eq_zero.mpr hn]

theorem paired_add_pair (l : List Nat) (k : Nat) :
    Paired (k :: k :: l) ↔ Paired l := by
  constructor <;> intro h n <;> have hn := h n
  · by_cases eq : k = n
    · simp [List.count_cons, eq] at hn
      omega
    · simpa [List.count_cons, eq] using hn
  · by_cases eq : k = n
    · simp [List.count_cons, eq]
      omega
    · simpa [List.count_cons, eq] using hn

theorem paired_two (a b : Nat) (h : Paired [a,b]) : a = b := by
  by_cases hne : a = b
  · exact hne
  · have hn := h a
    have hne' : b ≠ a := Ne.symm hne
    simp [hne'] at hn

theorem paired_four (a b c d : Nat) (h : Paired [a,b,c,d]) :
    (a=b ∧ c=d) ∨ (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  by_cases hab : a=b
  · subst b
    exact Or.inl ⟨rfl, paired_two c d ((paired_add_pair [c,d] a).mp h)⟩
  · by_cases hac : a=c
    · subst c
      have h' : Paired [a,a,b,d] := by
        intro n
        have hn := h n
        simp only [List.count_cons, List.count_nil] at hn ⊢
        omega
      exact Or.inr (Or.inl ⟨rfl, paired_two b d ((paired_add_pair [b,d] a).mp h')⟩)
    · by_cases had : a=d
      · subst d
        have h' : Paired [a,a,b,c] := by
          intro n
          have hn := h n
          simp only [List.count_cons, List.count_nil] at hn ⊢
          omega
        exact Or.inr (Or.inr ⟨rfl, paired_two b c ((paired_add_pair [b,c] a).mp h')⟩)
      · have hn := h a
        simp [List.count_cons, Ne.symm hab, Ne.symm hac, Ne.symm had] at hn

-- Appending an even-multiplicity contribution preserves equivalence.
theorem paired_append (l r : List Nat) (h : Paired r) :
    Paired (l ++ r) ↔ Paired l := by
  constructor <;> intro H n <;> have hn := H n <;> have hr := h n
  · rw [List.count_append] at hn
    omega
  · rw [List.count_append]
    omega

abbrev permList (l : List Nat) : Prop :=
  (∀ i ∈ List.range l.length, l.count i = 1) ∧ (∀ i ∈ l, i < l.length)

def comp (p q : List Nat) : List Nat := q.map (fun i => p.getD i 0)

def swap (u v i : Nat) : Nat :=
  if i = 2*u then 2*v+1 else if i = 2*v+1 then 2*u else i

def block (p q : List Nat) (i : Nat) : Nat :=
  if i%2 = 0 then 2*(p.getD (i/2) 0) else 2*(q.getD (i/2) 0)+1

def product (p z : List Nat) (u v i : Nat) : Nat :=
  block p (comp p z) (swap u v i)

abbrev validCycles (n : Nat) (f : Nat → Nat) (cs : List (List Nat)) : Prop :=
  cs.flatten.length = n ∧
  (∀ i ∈ List.range n, cs.flatten.count i = 1) ∧
  (∀ i ∈ cs.flatten, i < n) ∧
  ∀ c ∈ cs, c ≠ [] ∧ c.map f = c.tail ++ [c.headD 0]

abbrev finitePaired (cs : List (List Nat)) : Prop :=
  ∀ n ∈ cs.map List.length, (cs.map List.length).count n % 2 = 0

-- q-fixed input (false), or p-fixed output (true).
structure Site where
  i : Nat
  j : Nat
  useP : Bool
  deriving DecidableEq, Repr

abbrev goodSite (z p : List Nat) (u v : Nat) (s : Site) : Prop :=
  s.i < z.length ∧ s.j < z.length ∧ z.getD s.i 0 = s.j ∧
  (if s.useP then p.getD s.j 0 = s.j ∧ s.j ≠ u
   else (comp p z).getD s.i 0 = s.i ∧ s.i ≠ v)

structure Template where
  z : List Nat
  p : List Nat
  u : Nat
  v : Nat
  cs : List (List Nat)
  sites : List Site
  deriving DecidableEq, Repr

abbrev validTemplate (t : Template) : Prop :=
  permList t.z ∧ permList t.p ∧ t.z.length = t.p.length ∧
  t.u < t.z.length ∧ t.v < t.z.length ∧
  validCycles (2*t.z.length) (product t.p t.z t.u t.v) t.cs ∧
  finitePaired t.cs ∧
  ∀ s ∈ t.sites, goodSite t.z t.p t.u t.v s

def fixedZ : List Nat := [1,2,3,0]
def fixedX (i : Nat) : Nat := block [0,1,2,3] fixedZ (swap 0 1 i)

def coeffRow (c : List Nat) : List Nat :=
  (List.range 4).map (fun i => (c.map (fun j => fixedX j / 2)).count i)

def weighted (r : List Nat) (a b c d : Nat) : Nat :=
  r.getD 0 0 * a + r.getD 1 0 * b + r.getD 2 0 * c + r.getD 3 0 * d

structure NegCase where
  sigma : List Nat
  cs : List (List Nat)
  rows : List (List Nat)
  deriving DecidableEq, Repr

abbrev validNeg (r : NegCase) : Prop :=
  r.sigma.length = 4 ∧ permList r.sigma ∧
  validCycles 8 (product r.sigma fixedZ 0 1) r.cs ∧
  r.cs.map coeffRow = r.rows

def templates : List Template := [
  ⟨[1,2,3,0],[0,3,1,2],0,0,[[0,7,1],[2,6,4],[3],[5]],[⟨1,2,false⟩]⟩,
  ⟨[1,2,3,4,5,0],[0,1,5,2,3,4],0,1,[[0,11,1,3],[2],[4,10,8,6],[5],[7],[9]],[⟨0,1,true⟩,⟨2,3,false⟩]⟩,
  ⟨[1,2,3,4,5,0],[0,1,5,2,4,3],0,2,[[0,5],[1,3,11],[2],[4,10,6],[7,9],[8]],[⟨0,1,true⟩,⟨3,4,true⟩]⟩,
  ⟨[1,2,3,4,5,0],[0,2,1,5,3,4],0,3,[[0,7],[1,5,11],[2,4],[3],[6,10,8],[9]],[⟨1,2,false⟩,⟨4,5,false⟩]⟩,
  ⟨[1,2,3,4,5,0],[0,4,1,2,3,5],0,4,[[0,11,1,9],[2,8,6,4],[3],[5],[7],[10]],[⟨1,2,false⟩,⟨4,5,true⟩]⟩,
  ⟨[0,2,1],[0,1,2],0,0,[[0,1],[2],[3,5],[4]],[⟨1,2,true⟩]⟩,
  ⟨[1,2,0,4,3],[0,3,1,4,2],0,0,[[0,7,5,1],[2,6,8,4],[3],[9]],[⟨1,2,false⟩,⟨4,3,false⟩]⟩,
  ⟨[1,2,0,4,3],[0,2,1,3,4],0,1,[[0,3],[1,5],[2,4],[6],[7,9],[8]],[⟨3,4,true⟩]⟩,
  ⟨[1,2,3,4,0,6,5],[0,1,5,2,3,6,4],0,1,[[0,11,9,1,3],[2],[4,10,12,8,6],[5],[7],[13]],[⟨0,1,true⟩,⟨2,3,false⟩,⟨6,5,false⟩]⟩,
  ⟨[1,2,3,4,0,6,5],[0,1,4,2,3,5,6],0,2,[[0,5],[1,3,9],[2],[4,8,6],[7],[10],[11,13],[12]],[⟨0,1,true⟩,⟨3,4,false⟩,⟨5,6,true⟩]⟩,
  ⟨[1,2,3,4,0,6,5],[0,5,1,2,4,6,3],0,3,[[0,9,1,11,7],[2,10,12,6,4],[3],[5],[8],[13]],[⟨1,2,false⟩,⟨3,4,true⟩,⟨6,5,false⟩]⟩,
  ⟨[1,0,3,4,2],[0,1,2,3,4],0,0,[[0,3,1],[2],[4],[5,7,9],[6],[8]],[⟨2,3,true⟩]⟩,
  ⟨[1,0,3,2,5,4],[0,2,3,4,5,1],0,0,[[0,5,9,3,1],[2,4,6,8,10],[7],[11]],[⟨3,2,false⟩,⟨5,4,false⟩]⟩,
  ⟨[1,2,3,0,5,6,4],[0,1,3,4,5,2,6],0,1,[[0,7,1,3],[2],[4,6,8,10],[5,9],[11,13],[12]],[⟨5,6,true⟩]⟩,
  ⟨[1,2,3,0,5,4,7,6],[0,1,3,2,4,6,5,7],0,1,[[0,7,1,3],[2],[4,6],[5],[8],[9,13,15,11],[10,12],[14]],[⟨5,4,true⟩,⟨6,7,true⟩]⟩
]
theorem templates_valid : ∀ t ∈ templates, validTemplate t := by decide

theorem template_paired (t : Template) (ht : t ∈ templates) :
    Paired (t.cs.map List.length) :=
  paired_of_finite _ (templates_valid t ht).2.2.2.2.2.2.1

def negCases : List NegCase := [
  ⟨[0,1,2,3],[[0,5,7,1,3],[2],[4],[6]],[[2,1,1,1],[0,1,0,0],[0,0,1,0],[0,0,0,1]]⟩,
  ⟨[0,1,3,2],[[0,7,1,3],[2],[4,6],[5]],[[2,1,1,0],[0,1,0,0],[0,0,1,1],[0,0,0,1]]⟩,
  ⟨[0,2,1,3],[[0,3],[1,5,7],[2,4],[6]],[[1,0,1,0],[1,1,0,1],[0,1,1,0],[0,0,0,1]]⟩,
  ⟨[0,2,3,1],[[0,7,1,5,3],[2,4,6]],[[2,1,1,1],[0,1,1,1]]⟩,
  ⟨[0,3,1,2],[[0,3],[1,7],[2,6,4],[5]],[[1,0,1,0],[1,1,0,0],[0,1,1,1],[0,0,0,1]]⟩,
  ⟨[0,3,2,1],[[0,5,3],[1,7],[2,6],[4]],[[1,0,1,1],[1,1,0,0],[0,1,0,1],[0,0,1,0]]⟩,
  ⟨[1,0,2,3],[[0,5,7,3,2],[1],[4],[6]],[[2,1,1,1],[0,1,0,0],[0,0,1,0],[0,0,0,1]]⟩,
  ⟨[1,0,3,2],[[0,7,3,2],[1],[4,6],[5]],[[2,1,1,0],[0,1,0,0],[0,0,1,1],[0,0,0,1]]⟩,
  ⟨[1,2,0,3],[[0,1,5,7,3,2,4],[6]],[[2,2,2,1],[0,0,0,1]]⟩,
  ⟨[1,2,3,0],[[0,7,3,2,4,6],[1,5]],[[2,1,2,1],[0,1,0,1]]⟩,
  ⟨[1,3,0,2],[[0,1,7,3,2,6,4],[5]],[[2,2,2,1],[0,0,0,1]]⟩,
  ⟨[1,3,2,0],[[0,5,1,7,3,2,6],[4]],[[2,2,1,2],[0,0,1,0]]⟩,
  ⟨[2,0,1,3],[[0,3,4,2],[1],[5,7],[6]],[[1,1,2,0],[0,1,0,0],[1,0,0,1],[0,0,0,1]]⟩,
  ⟨[2,0,3,1],[[0,7,5,3,4,6,2],[1]],[[2,1,2,2],[0,1,0,0]]⟩,
  ⟨[2,1,0,3],[[0,1,3,4],[2],[5,7],[6]],[[1,1,2,0],[0,1,0,0],[1,0,0,1],[0,0,0,1]]⟩,
  ⟨[2,1,3,0],[[0,7,5,1,3,4,6],[2]],[[2,1,2,2],[0,1,0,0]]⟩,
  ⟨[2,3,0,1],[[0,1,7,5,3,4],[2,6]],[[2,1,2,1],[0,1,0,1]]⟩,
  ⟨[2,3,1,0],[[0,3,4,2,6],[1,7,5]],[[1,1,2,1],[1,1,0,1]]⟩,
  ⟨[3,0,1,2],[[0,3,6,4,2],[1],[5],[7]],[[1,1,2,1],[0,1,0,0],[0,0,0,1],[1,0,0,0]]⟩,
  ⟨[3,0,2,1],[[0,5,3,6,2],[1],[4],[7]],[[1,1,1,2],[0,1,0,0],[0,0,1,0],[1,0,0,0]]⟩,
  ⟨[3,1,0,2],[[0,1,3,6,4],[2],[5],[7]],[[1,1,2,1],[0,1,0,0],[0,0,0,1],[1,0,0,0]]⟩,
  ⟨[3,1,2,0],[[0,5,1,3,6],[2],[4],[7]],[[1,1,1,2],[0,1,0,0],[0,0,1,0],[1,0,0,0]]⟩,
  ⟨[3,2,0,1],[[0,1,5,3,6,2,4],[7]],[[1,2,2,2],[1,0,0,0]]⟩,
  ⟨[3,2,1,0],[[0,3,6],[1,5],[2,4],[7]],[[1,0,1,1],[0,1,0,1],[0,1,1,0],[1,0,0,0]]⟩
]
theorem neg_cases_valid : ∀ r ∈ negCases, validNeg r := by decide

theorem neg_cases_cover :
    ∀ a b c d : Fin 4,
      permList [a.val,b.val,c.val,d.val] →
      ∃ r ∈ negCases, r.sigma = [a.val,b.val,c.val,d.val] := by decide

theorem neg_rows_sound (r : NegCase) (hr : r ∈ negCases)
    (a b c d : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    ¬ Paired (r.rows.map (fun v => weighted v a b c d)) := by
  intro hp
  simp only [negCases, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
  · subst r
    simp [weighted] at hp
    have H := paired_two _ _ hp
    omega
  · subst r
    simp [weighted] at hp
    rcases paired_four _ _ _ _ hp with H | H | H <;> omega
theorem literal_four_base_negative
    (a b c d : Fin 4) (hs : permList [a.val,b.val,c.val,d.val])
    (w0 w1 w2 w3 : Nat)
    (h0 : 0 < w0) (h1 : 0 < w1) (h2 : 0 < w2) (h3 : 0 < w3) :
    ∃ r ∈ negCases, r.sigma = [a.val,b.val,c.val,d.val] ∧
      validNeg r ∧ ¬ Paired (r.rows.map (fun v => weighted v w0 w1 w2 w3)) := by
  obtain ⟨r, hr, hσ⟩ := neg_cases_cover a b c d hs
  exact ⟨r, hr, hσ, neg_cases_valid r hr, neg_rows_sound r hr w0 w1 w2 w3 h0 h1 h2 h3⟩

#print axioms paired_of_finite
#print axioms paired_add_pair
#print axioms paired_two
#print axioms paired_four
#print axioms paired_append
#print axioms templates_valid
#print axioms template_paired
#print axioms neg_cases_valid
#print axioms neg_cases_cover
#print axioms neg_rows_sound
#print axioms literal_four_base_negative
end RankOne
