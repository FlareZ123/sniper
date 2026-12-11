import ResidueSpectrum22

/-! Exact connected bouquet construction, all connector labels and all
central/internal matrix margins. The balanced path return equation is derived,
not assumed. -/
namespace ResidueSpectrum22
variable {A : Type} (G : Ops A)

def PathLabels (n : Nat) (r c : Nat → Nat) (h : A) (x : Nat → A) : Prop :=
  (∀ i, i≤n → x i≠G.zero) ∧
  ∃ F : Nat → Nat → Nat → A, ∀ i, i<n →
    Margins G (r i+2) (c i+2) (target G h (x i)) (target G h (x (i+1))) (F i)

theorem path_recurrence (hG : Three G) (n : Nat) (r c : Nat → Nat) (h : A) (x : Nat → A)
    (hr : ∀ i, i<n → 2≤r i) (hc : ∀ i, i<n → 2≤c i)
    (hp : PathLabels G n r c h x) :
    ∀ i, i≤n → x i=G.add (x 0) (cumulative G r c h i) := by
  obtain ⟨_,F,hF⟩ := hp
  intro i
  induction i with
  | zero => intro _; exact (add_zero G _).symm
  | succ i ih =>
    intro hi
    have hs := (cut_matrix G hG r c i h (x i) (x (i+1)) (hr i (by omega)) (hc i (by omega))).mp ⟨F i,hF i (by omega)⟩
    rw [ih (by omega)] at hs
    unfold cumulative at *
    rw [sum,← G.assoc]
    exact hs.symm

theorem path_returns (hG : Three G) (n : Nat) (r c : Nat → Nat) (h : A) (x : Nat → A)
    (hr : ∀ i, i<n → 2≤r i) (hc : ∀ i, i<n → 2≤c i)
    (hbal : cumulative G r c h n=G.zero)
    (hp : PathLabels G n r c h x) : x n=x 0 := by
  rw [path_recurrence G hG n r c h x hr hc hp n (by omega),hbal,add_zero G]

-- A central K_(R+2,C+2) and q paths through disjoint blocks. Branch j has
-- n(j) internal blocks and n(j)+1 connectors, its first edge incident to
-- central column 0 and its last edge incident to central row 0. For a graph
-- use n(j)>=1; the statement also handles the formal degenerate case.
def BouquetIndex (q R C : Nat) (n : Nat → Nat) (r c : Nat → Nat → Nat) (h : A) : Prop :=
  ∃ x : Nat → Nat → A,
    (∀ j, j<q → PathLabels G (n j) (r j) (c j) h (x j)) ∧
    ∃ B, Margins G (R+2) (C+2)
      (target G h (sum G q (fun j=>x j (n j))))
      (target G h (sum G q (fun j=>x j 0))) B

theorem bouquet_exact_spectrum (hG : Three G) (q R C : Nat) (n : Nat → Nat) (r c : Nat → Nat → Nat)
    (h : A) (hR : 2≤R) (hC : 2≤C)
    (hr : ∀ j, j<q → ∀ i, i<n j → 2≤r j i)
    (hc : ∀ j, j<q → ∀ i, i<n j → 2≤c j i)
    (hb : ∀ j, j<q → cumulative G (r j) (c j) h (n j)=G.zero) :
    BouquetIndex G q R C n r c h ↔
    sum G (R+2) (fun _=>h)=sum G (C+2) (fun _=>h) ∧
    ∀ j, j<q → ∃ a : A, ∀ i, i≤n j → G.add a (cumulative G (r j) (c j) h i)≠G.zero := by
  constructor
  · rintro ⟨x,hp,B,hB⟩
    have he : ∀ j, j<q → x j (n j)=x j 0 := by
      intro j hj
      exact path_returns G hG _ _ _ h _ (hr j hj) (hc j hj) (hb j hj) (hp j hj)
    have hsum : sum G q (fun j=>x j (n j))=sum G q (fun j=>x j 0) := sum_congr G _ he
    have hm := (complete_bipartite_margins G hG R C hR hC _ _).mp ⟨B,hB⟩
    rw [hsum] at hm
    change sum G ((R+1)+1) (target G h (sum G q (fun j=>x j 0))) = sum G ((C+1)+1) (target G h (sum G q (fun j=>x j 0))) at hm
    rw [sum_target G,sum_target G] at hm
    refine ⟨?_,?_⟩
    · have h1 := congrArg (fun a=>G.add a (sum G q (fun j=>x j 0))) hm
      simpa only [sub_add G] using h1
    · intro j hj
      refine ⟨x j 0,?_⟩
      intro i hi
      rw [← path_recurrence G hG _ _ _ h _ (hr j hj) (hc j hj) (hp j hj) i hi]
      exact (hp j hj).1 i hi
  · rintro ⟨hm,ha⟩
    classical
    have hcycle : ∀ j : Fin q, CycleIndex G (n j) (r j) (c j) h := by
      intro j
      exact (cycle_exact_spectrum G hG _ _ _ h (hr j j.isLt) (hc j j.isLt)).mpr ⟨hb j j.isLt,ha j j.isLt⟩
    let x : Nat → Nat → A := fun j=>if hj:j<q then Classical.choose (hcycle ⟨j,hj⟩) else fun _=>G.zero
    have hx : ∀ j, j<q → x j (n j)=x j 0 ∧ PathLabels G (n j) (r j) (c j) h (x j) := by
      intro j hj
      have hs := Classical.choose_spec (hcycle ⟨j,hj⟩)
      simpa [x,hj,PathLabels] using hs
    have hsum : sum G q (fun j=>x j (n j))=sum G q (fun j=>x j 0) := sum_congr G _ (fun j hj=>(hx j hj).1)
    refine ⟨x,fun j hj=>(hx j hj).2,?_⟩
    apply (complete_bipartite_margins G hG R C hR hC _ _).mpr
    rw [hsum]
    change sum G ((R+1)+1) (target G h (sum G q (fun j=>x j 0)))=sum G ((C+1)+1) (target G h (sum G q (fun j=>x j 0)))
    rw [sum_target G,sum_target G,hm]

#print axioms ResidueSpectrum22.path_recurrence
#print axioms ResidueSpectrum22.path_returns
#print axioms ResidueSpectrum22.bouquet_exact_spectrum
end ResidueSpectrum22
