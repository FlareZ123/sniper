import Std
import Std.Tactic

namespace ChordalEulerianMatching112

structure BlockProfile where
  order : Nat
  edges : Nat
  minOrder : 3 ≤ order
  noFour : order ≠ 4
  dense : 2 * order ≤ edges + 3

def vertices : List BlockProfile → Nat
  | [] => 1
  | B :: Bs => B.order - 1 + vertices Bs

def edges : List BlockProfile → Nat
  | [] => 0
  | B :: Bs => B.edges + edges Bs

theorem block_slack (B : BlockProfile) :
    3 * (B.order - 1) ≤ 2 * B.edges := by
  have h := B.minOrder
  have hd := B.dense
  omega

theorem block_nontriangle_slack (B : BlockProfile) (h : B.order ≠ 3) :
    3 * (B.order - 1) + 2 ≤ 2 * B.edges := by
  have h1 := B.minOrder
  have h2 := B.noFour
  have h3 := B.dense
  omega

theorem block_even_slack (B : BlockProfile) (h : B.order % 2 = 0) :
    3 * (B.order - 1) + 3 ≤ 2 * B.edges := by
  have h1 := B.minOrder
  have h2 := B.noFour
  have h3 := B.dense
  omega

theorem global_slack (Bs : List BlockProfile) :
    3 * vertices Bs ≤ 2 * edges Bs + 3 := by
  induction Bs with
  | nil => decide
  | cons B Bs ih =>
      have h := block_slack B
      simp only [vertices, edges]
      omega

theorem odd_or_strong (Bs : List BlockProfile) :
    vertices Bs % 2 = 1 ∨ 3 * vertices Bs ≤ 2 * edges Bs := by
  induction Bs with
  | nil => exact Or.inl (by decide)
  | cons B Bs ih =>
      have h0 := B.minOrder
      have h1 := global_slack Bs
      have h2 := block_slack B
      simp only [vertices, edges]
      rcases ih with ho | hs
      · by_cases hb : B.order % 2 = 0
        · exact Or.inr (by have he := block_even_slack B hb; omega)
        · exact Or.inl (by omega)
      · exact Or.inr (by omega)

theorem matching_bound (Bs : List BlockProfile) (matching : Nat)
    (disjointEndpoints : 2 * matching ≤ vertices Bs) :
    3 * matching ≤ edges Bs := by
  have h := global_slack Bs
  rcases odd_or_strong Bs with ho | hs
  · omega
  · omega

theorem tight_odd_requires_triangles (Bs : List BlockProfile)
    (matching : Nat) (disjointEndpoints : 2 * matching ≤ vertices Bs)
    (oddOrder : vertices Bs % 2 = 1)
    (eq : edges Bs = 3 * matching) :
    ∀ B ∈ Bs, B.order = 3 ∧ B.edges = 3 := by
  induction Bs generalizing matching with
  | nil => simp
  | cons B Bs ih =>
      have hs := global_slack Bs
      have hb := block_slack B
      have hm := B.minOrder
      have hd := B.dense
      have htotal : 3 * vertices (B :: Bs) = 2 * edges (B :: Bs) + 3 := by
        have h := global_slack (B :: Bs)
        omega
      simp only [vertices, edges] at htotal
      have hbo : B.order = 3 := by omega
      have hbe : B.edges = 3 := by omega
      have hrest : vertices Bs % 2 = 1 := by
        simp only [vertices] at oddOrder
        omega
      have hmatch : 1 ≤ matching := by
        simp only [edges] at eq
        omega
      have hdis : 2 * (matching - 1) ≤ vertices Bs := by
        simp only [vertices] at disjointEndpoints
        omega
      have heq : edges Bs = 3 * (matching - 1) := by
        simp only [edges] at eq
        omega
      intro A ha
      simp only [List.mem_cons] at ha
      rcases ha with rfl | ha
      · exact ⟨hbo,hbe⟩
      · exact ih (matching - 1) hdis hrest heq A ha

theorem zero_slack_triangles (Bs : List BlockProfile)
    (ht : 3 * vertices Bs = 2 * edges Bs + 3) :
    ∀ B ∈ Bs, B.order = 3 ∧ B.edges = 3 := by
  induction Bs with
  | nil => simp
  | cons B Bs ih =>
      have hs := global_slack Bs
      have hb := block_slack B
      have hm := B.minOrder
      have hd := B.dense
      simp only [vertices, edges] at ht
      have hbo : B.order = 3 := by omega
      have hbe : B.edges = 3 := by omega
      have hrest : 3 * vertices Bs = 2 * edges Bs + 3 := by omega
      intro A ha
      simp only [List.mem_cons] at ha
      rcases ha with rfl | ha
      · exact ⟨hbo,hbe⟩
      · exact ih hrest A ha

theorem tight_even_structure (Bs : List BlockProfile)
    (he : vertices Bs % 2 = 0)
    (ht : 3 * vertices Bs = 2 * edges Bs) :
    ∃ (L R : List BlockProfile) (B : BlockProfile),
      Bs = L ++ B :: R ∧ B.order = 6 ∧ B.edges = 9 ∧
        ∀ C ∈ L ++ R, C.order = 3 ∧ C.edges = 3 := by
  induction Bs with
  | nil => simp [vertices] at he
  | cons B Bs ih =>
      have hm := B.minOrder
      have hd := B.dense
      have hn := B.noFour
      have hs := global_slack Bs
      have hb := block_slack B
      simp only [vertices] at he
      simp only [vertices, edges] at ht
      by_cases hEven : B.order % 2 = 0
      · have hb3 := block_even_slack B hEven
        have hbo : B.order = 6 := by omega
        have hbe : B.edges = 9 := by omega
        have hr : 3 * vertices Bs = 2 * edges Bs + 3 := by omega
        refine ⟨[],Bs,B,by rfl,hbo,hbe,?_⟩
        simpa using zero_slack_triangles Bs hr
      · have hTailEven : vertices Bs % 2 = 0 := by omega
        have hStrong : 3 * vertices Bs ≤ 2 * edges Bs := by
          rcases odd_or_strong Bs with h | h
          · omega
          · exact h
        have hbo : B.order = 3 := by omega
        have hbe : B.edges = 3 := by omega
        have hRest : 3 * vertices Bs = 2 * edges Bs := by omega
        obtain ⟨L,R,C,hEq,hco,hce,hAll⟩ := ih hTailEven hRest
        refine ⟨B::L,R,C,by simp [hEq],hco,hce,?_⟩
        intro A ha
        simp only [List.cons_append,List.mem_cons] at ha
        rcases ha with rfl | ha
        · exact ⟨hbo,hbe⟩
        · exact hAll A ha

theorem tight_matching_even (Bs : List BlockProfile) (matching : Nat)
    (disjointEndpoints : 2 * matching ≤ vertices Bs)
    (evenOrder : vertices Bs % 2 = 0)
    (eq : edges Bs = 3 * matching) :
    2 * matching = vertices Bs ∧
    ∃ (L R : List BlockProfile) (B : BlockProfile),
      Bs = L ++ B :: R ∧ B.order = 6 ∧ B.edges = 9 ∧
      ∀ C ∈ L ++ R, C.order = 3 ∧ C.edges = 3 := by
  have hStrong : 3 * vertices Bs ≤ 2 * edges Bs := by
    rcases odd_or_strong Bs with h | h
    · omega
    · exact h
  exact ⟨by omega,tight_even_structure Bs evenOrder (by omega)⟩

#print axioms block_slack
#print axioms block_nontriangle_slack
#print axioms block_even_slack
#print axioms global_slack
#print axioms odd_or_strong
#print axioms matching_bound
#print axioms tight_odd_requires_triangles
#print axioms zero_slack_triangles
#print axioms tight_even_structure
#print axioms tight_matching_even

end ChordalEulerianMatching112
