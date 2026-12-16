import Std

namespace Outside80

abbrev Mask (n : Nat) := Fin n → Bool
structure Graph (n : Nat) where
  adj : Fin n → Fin n → Prop
  symm : ∀ u v, adj u v → adj v u
  loopless : ∀ u, ¬ adj u u

variable {n : Nat} (G : Graph n)

def count (D : Mask n) : Nat := (List.finRange n).countP D

def complement (D : Mask n) : Mask n := fun u => !D u

def without (v : Fin n) (D : Mask n) : Mask n := fun u => D u && (u != v)

-- Literal certificate on the induced graph (all vertices except v if present).
def Cert (D : Mask n) : Prop :=
  (∀ u, D u = false → ∃ w, D w = true ∧ G.adj u w) ∧
  ∀ u, D u = true → (∀ w, G.adj u w → D w = true) ∨
    ∃ x y, x ≠ y ∧ G.adj u x ∧ G.adj u y ∧ D x = false ∧ D y = false

def CertDel (v : Fin n) (D : Mask n) : Prop :=
  D v = false ∧
  (∀ u, u ≠ v → D u = false → ∃ w, D w = true ∧ G.adj u w) ∧
  ∀ u, D u = true → (∀ w, w ≠ v → G.adj u w → D w = true) ∨
    ∃ x y, x ≠ y ∧ x ≠ v ∧ y ≠ v ∧ G.adj u x ∧ G.adj u y ∧ D x = false ∧ D y = false

-- A subset of omitted vertices is feasible iff every omitted vertex has a
-- neighbor in its complement and no complement vertex sees exactly one omission.
def Good (T : Mask n) : Prop :=
  (∀ u, T u = true → ∃ w, T w = false ∧ G.adj u w) ∧
  ∀ u, T u = false → (∀ w, G.adj u w → T w = false) ∨
    ∃ x y, x ≠ y ∧ G.adj u x ∧ G.adj u y ∧ T x = true ∧ T y = true

-- One original-graph mask, with v exempt from the no-single-neighbor rule
-- and excluded as a witness to domination of an omitted vertex.
def Punctured (v : Fin n) (T : Mask n) : Prop :=
  T v = false ∧
  (∀ u, T u = true → ∃ w, w ≠ v ∧ T w = false ∧ G.adj u w) ∧
  ∀ u, u ≠ v → T u = false → (∀ w, G.adj u w → T w = false) ∨
    ∃ x y, x ≠ y ∧ G.adj u x ∧ G.adj u y ∧ T x = true ∧ T y = true

theorem cert_complement (D : Mask n) : Cert G D ↔ Good G (complement D) := by
  simp [Cert, Good, complement]

theorem without_complement_invol (v : Fin n) (D : Mask n) (h : D v = false) :
    without v (complement (without v (complement D))) = D := by
  funext u
  by_cases hu : u = v
  · subst u; simp [without, complement, h]
  · have hh : (u != v) = true := by simpa using hu
    simp [without, complement, hh]

theorem certDel_punctured (v : Fin n) (D : Mask n) :
    CertDel G v D ↔ D v = false ∧ Punctured G v (without v (complement D)) := by
  constructor
  · rintro ⟨hv, hd, hc⟩
    refine ⟨hv, by simp [without], ?_, ?_⟩
    · intro u hu
      have h := (show D u = false ∧ u ≠ v by simpa [without, complement] using hu)
      obtain ⟨w, hw, huw⟩ := hd u h.2 h.1
      have hwv : w ≠ v := by intro e; subst w; simp [hv] at hw
      exact ⟨w, hwv, by simp [without, complement, hw], huw⟩
    · intro u huv hu
      have hdu : D u = true := by simpa [without, complement, huv] using hu
      rcases hc u hdu with h0 | ⟨x,y,hxy,hxv,hyv,hux,huy,hx,hy⟩
      · left; intro w huw
        by_cases hwv : w = v
        · subst w; simp [without]
        · simp [without, complement, h0 w hwv huw]
      · right; exact ⟨x,y,hxy,hux,huy,by simp [without,complement,hx,hxv],by simp [without,complement,hy,hyv]⟩
  · rintro ⟨hv, _, hd, hc⟩
    refine ⟨hv, ?_, ?_⟩
    · intro u huv hu
      obtain ⟨w, hwv, hw, huw⟩ := hd u (by simp [without,complement,hu,huv])
      exact ⟨w, by simpa [without,complement,hwv] using hw, huw⟩
    · intro u hu
      have huv : u ≠ v := by intro e; subst u; simp [hv] at hu
      rcases hc u huv (by simp [without,complement,hu]) with h0 | ⟨x,y,hxy,hux,huy,hx,hy⟩
      · left; intro w hwv huw
        simpa [without,complement,hwv] using h0 w huw
      · have hx' : D x = false ∧ x ≠ v := by simpa [without,complement] using hx
        have hy' : D y = false ∧ y ≠ v := by simpa [without,complement] using hy
        exact Or.inr ⟨x,y,hxy,hx'.2,hy'.2,hux,huy,hx'.1,hy'.1⟩

theorem punctured_certDel (v : Fin n) (T : Mask n) :
    Punctured G v T ↔ T v = false ∧ CertDel G v (without v (complement T)) := by
  constructor
  · intro h
    refine ⟨h.1, (certDel_punctured G v _).2 ⟨by simp [without], ?_⟩⟩
    rw [without_complement_invol v T h.1]; exact h
  · rintro ⟨hv,h⟩
    have hp := ((certDel_punctured G v _).1 h).2
    rw [without_complement_invol v T hv] at hp; exact hp

theorem count_complement (D : Mask n) : count D + count (complement D) = n := by
  unfold count complement
  simpa using (List.length_eq_countP_add_countP D (l := List.finRange n)).symm

theorem count_partition (v : Fin n) (D : Mask n) (hv : D v = false) :
    count D + count (without v (complement D)) + 1 = n := by
  have h := count_complement D
  have hvone : (List.finRange n).countP (fun u => u == v) = 1 := by
    rw [← List.count_eq_countP]
    exact List.Nodup.count_of_mem (List.nodup_finRange n) (List.mem_finRange v)
  have split := List.countP_eq_countP_filter_add (List.finRange n) (complement D) (fun u => u == v)
  rw [List.countP_filter, List.countP_filter] at split
  have hfirst : (List.finRange n).countP (fun a => complement D a && (a == v)) = 1 := by
    rw [← hvone]; apply List.countP_congr
    intro a ha; by_cases e : a = v
    · subst a; simp [complement,hv]
    · simp [e]
  rw [hfirst] at split
  have hsecond : (List.finRange n).countP (fun a => complement D a && !(a == v)) = count (without v (complement D)) := rfl
  rw [hsecond] at split
  change count (complement D) = _ at split
  omega

def MinCert (D : Mask n) : Prop := Cert G D ∧ ∀ E, Cert G E → count D ≤ count E

def MinDelete (v : Fin n) (D : Mask n) : Prop := CertDel G v D ∧ ∀ E, CertDel G v E → count D ≤ count E

def MaxGood (T : Mask n) : Prop := Good G T ∧ ∀ Q, Good G Q → count Q ≤ count T

def MaxPunctured (v : Fin n) (T : Mask n) : Prop := Punctured G v T ∧ ∀ Q, Punctured G v Q → count Q ≤ count T

theorem min_max_good (D : Mask n) : MinCert G D ↔ MaxGood G (complement D) := by
  constructor
  · rintro ⟨hd,hmin⟩
    refine ⟨(cert_complement G D).1 hd, ?_⟩
    intro Q hQ
    have hcc : complement (complement Q) = Q := by funext u; simp [complement]
    have hE := (cert_complement G (complement Q)).2 (hcc.symm ▸ hQ)
    have h1 := hmin _ hE
    have h2 := count_complement D
    have h3 := count_complement Q
    omega
  · rintro ⟨hd,hmax⟩
    refine ⟨(cert_complement G D).2 hd, ?_⟩
    intro E hE
    have h1 := hmax _ ((cert_complement G E).1 hE)
    have h2 := count_complement D
    have h3 := count_complement E
    omega

theorem min_max_punctured (v : Fin n) (D : Mask n) (hv : D v = false) :
    MinDelete G v D ↔ MaxPunctured G v (without v (complement D)) := by
  constructor
  · rintro ⟨hd,hmin⟩
    refine ⟨((certDel_punctured G v D).1 hd).2, ?_⟩
    intro Q hQ
    have hE := ((punctured_certDel G v Q).1 hQ).2
    have h1 := hmin _ hE
    have h2 := count_partition v D hv
    have h3 := count_partition v Q hQ.1
    omega
  · rintro ⟨hd,hmax⟩
    refine ⟨(certDel_punctured G v D).2 ⟨hv,hd⟩, ?_⟩
    intro E hE
    have h1 := hmax _ ((certDel_punctured G v E).1 hE).2
    have h2 := count_partition v D hv
    have h3 := count_partition v E hE.1
    omega

-- Exact source weak inequality, with an explicit finite maximization on masks.
theorem stable_iff_outside (v : Fin n) (C D : Mask n)
    (_hc : MinCert G C) (hd : MinDelete G v D) :
    count C ≤ count D ↔ ∀ Q, Punctured G v Q → count Q < count (complement C) := by
  have h1 := count_complement C
  have h2 := count_partition v D hd.1.1
  have hmax := (min_max_punctured G v D hd.1.1).1 hd
  constructor
  · intro h Q hQ
    have h3 := hmax.2 Q hQ
    omega
  · intro h
    have h3 := h _ hmax.1
    omega

-- Existence of literal minima, not an extra graph assumption.
theorem exists_minimum {P : Mask n → Prop} (hex : ∃ D, P D) :
    ∃ D, P D ∧ ∀ E, P E → count D ≤ count E := by
  obtain ⟨D,hD⟩ := hex
  classical
  have hrec : ∀ k : Nat, ∀ D : Mask n, count D = k → P D →
      ∃ C, P C ∧ ∀ E, P E → count C ≤ count E := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro D hdk hD
      by_cases h : ∃ E, P E ∧ count E < k
      · obtain ⟨E,hE,hEk⟩ := h
        exact ih (count E) hEk E rfl hE
      · refine ⟨D,hD,?_⟩
        intro E hE
        by_cases hle : count D ≤ count E
        · exact hle
        · exact False.elim (h ⟨E,hE,by omega⟩)
  exact hrec (count D) D rfl hD

theorem exists_min_cert : ∃ D, MinCert G D := by
  apply exists_minimum
  exact ⟨fun _ => true, by simp [Cert]⟩

theorem exists_min_del (v : Fin n) : ∃ D, MinDelete G v D := by
  apply exists_minimum
  refine ⟨fun u => u != v, ?_⟩
  simp only [CertDel, bne_iff_ne]
  constructor
  · simp
  · constructor
    · intro u huv hu; simp [huv] at hu
    · intro u hu; left; intro w hwv huw; simpa using hwv

-- An independently typed statement for all vertices at once. The existential
-- maximum mask is a single original-graph witness, not one per deletion.
def StableGraph : Prop := ∀ v C D, MinCert G C → MinDelete G v D → count C ≤ count D

theorem stable_graph_iff : StableGraph G ↔
    ∃ T, MaxGood G T ∧ ∀ v Q, Punctured G v Q → count Q < count T := by
  constructor
  · intro hs
    obtain ⟨C,hC⟩ := exists_min_cert G
    refine ⟨complement C,(min_max_good G C).1 hC,?_⟩
    intro v Q hQ
    obtain ⟨D,hD⟩ := exists_min_del G v
    exact (stable_iff_outside G v C D hC hD).1 (hs v C D hC hD) Q hQ
  · rintro ⟨T,hT,h⟩ v C D hC hD
    have hCmax := (min_max_good G C).1 hC
    have heq : count T = count (complement C) :=
      Nat.le_antisymm (hCmax.2 T hT.1) (hT.2 _ hCmax.1)
    apply (stable_iff_outside G v C D hC hD).2
    intro Q hQ
    rw [← heq]
    exact h v Q hQ

-- Exact integer difference, not truncated Nat subtraction.
theorem exact_drop (v : Fin n) (C D : Mask n) (hd : CertDel G v D) :
    (count C : Int) - count D =
      1 + (count (without v (complement D)) : Int) - count (complement C) := by
  have h1 := count_complement C
  have h2 := count_partition v D hd.1
  omega

-- Arithmetic at the graph-to-residual-formula boundary. fGap is the
-- nonnegative difference f(X)-m and mark flags are 0 or 1.
theorem weak_leaf_branch_bound (fGap p qsum q : Nat)
    (hp : p ≤ 1) (hq : qsum ≤ q) :
    (1 : Int) - fGap + p + qsum ≤ 2 + q := by omega

theorem weak_leaf_branch_equality (fGap p qsum q : Nat)
    (hp : p ≤ 1) (hq : qsum ≤ q) :
    ((1 : Int) - fGap + p + qsum = 2 + q) ↔
    fGap = 0 ∧ p = 1 ∧ qsum = q := by omega

theorem weak_leaf_first_branch_bound (fGap p : Nat) (hp : p ≤ 1) :
    -(fGap : Int) + p ≤ 1 := by omega

theorem degree_two_leaf_branch_bound (fGap newMark : Nat) :
    (2 : Int) - fGap - newMark ≤ 2 := by omega

theorem degree_two_leaf_branch_equality (fGap newMark : Nat) :
    ((2 : Int) - fGap - newMark = 2) ↔ fGap = 0 ∧ newMark = 0 := by omega

theorem degree_two_leaf_lower (fGap newMark q : Nat)
    (hf : fGap ≤ 2 + q) (hm : newMark ≤ 1) :
    -(q : Int) - 1 ≤ (2 : Int) - fGap - newMark := by omega

#print axioms certDel_punctured
#print axioms count_partition
#print axioms min_max_good
#print axioms min_max_punctured
#print axioms stable_iff_outside
#print axioms exists_min_cert
#print axioms exists_min_del
#print axioms stable_graph_iff
#print axioms exact_drop
#print axioms weak_leaf_branch_bound
#print axioms weak_leaf_branch_equality
#print axioms weak_leaf_first_branch_bound
#print axioms degree_two_leaf_branch_bound
#print axioms degree_two_leaf_branch_equality
#print axioms degree_two_leaf_lower
end Outside80
