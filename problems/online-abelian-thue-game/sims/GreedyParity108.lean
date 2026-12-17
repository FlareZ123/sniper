import MarkedUnion108
namespace GreedyParity108
open List MarkedUnion108

theorem prefix_meet {α : Type} {a b w : List α}
    (ha : a <+: w) (hb : b <+: w) (hna : a ≠ []) (hnb : b ≠ []) :
    ∃ c, c ∈ a ∧ c ∈ b := by
  by_cases h : a.length ≤ b.length
  · obtain ⟨c,cs,heq⟩ := List.exists_cons_of_ne_nil hna
    have hc : c ∈ a := by rw [heq]; simp
    exact ⟨c,hc,(prefix_nested ha hb h).subset hc⟩
  · obtain ⟨c,cs,heq⟩ := List.exists_cons_of_ne_nil hnb
    have hc : c ∈ b := by rw [heq]; simp
    exact ⟨c,(prefix_nested hb ha (by omega)).subset hc,hc⟩

theorem suffix_meet {α : Type} {a b w : List α}
    (ha : a <:+ w) (hb : b <:+ w) (hna : a ≠ []) (hnb : b ≠ []) :
    ∃ c, c ∈ a ∧ c ∈ b := by
  by_cases h : a.length ≤ b.length
  · obtain ⟨c,cs,heq⟩ := List.exists_cons_of_ne_nil hna
    have hc : c ∈ a := by rw [heq]; simp
    exact ⟨c,hc,(suffix_nested ha hb h).subset hc⟩
  · obtain ⟨c,cs,heq⟩ := List.exists_cons_of_ne_nil hnb
    have hc : c ∈ b := by rw [heq]; simp
    exact ⟨c,(suffix_nested hb ha (by omega)).subset hc,hc⟩

/-- The shared color occurs at most once in the entire left reach. The
    inserted color is exclusive to the left. If the insertion is in the
    second half, any shared color is matched across the gap, never in the
    remaining left part of the second half. -/
theorem short_balance {α : Type} [BEq α] [LawfulBEq α]
    (x c : α) (u z b : List α) (hxc : x ≠ c)
    (hp : u.Perm (z ++ [x] ++ b))
    (hcount : (u ++ z).count c ≤ 1) :
    z.count c = 0 ∧ (u ++ z).count c = b.count c := by
  have he := hp.count_eq c
  simp [List.count_append,hxc] at he hcount ⊢
  omega

theorem short_shared_mem {α : Type} [BEq α] [LawfulBEq α]
    (x c : α) (u z b : List α) (hxc : x ≠ c)
    (hp : u.Perm (z ++ [x] ++ b))
    (hcount : (u ++ z).count c ≤ 1) :
    ¬ c ∈ z ∧ (c ∈ u ++ z ↔ c ∈ b) := by
  obtain ⟨hz,hb⟩ := short_balance x c u z b hxc hp hcount
  exact ⟨List.count_eq_zero.mp hz, by rw [← List.count_pos_iff, ← List.count_pos_iff,hb]⟩

/-- A common symbol immediately to the left of the gap must lie in the
    first half. Hence the second half starts exactly at the inserted letter. -/
theorem short_cut {α : Type} [BEq α] [LawfulBEq α]
    (x c : α) (u z b : List α) (hxc : x ≠ c)
    (hp : u.Perm (z ++ [x] ++ b))
    (hcount : (u ++ z).count c ≤ 1)
    (hc : [c] <:+ u ++ z) :
    (u ++ z).Perm ([x] ++ b) := by
  have hz := (short_shared_mem x c u z b hxc hp hcount).1
  have hnil : z = [] := by
    by_cases hne : z = []
    · exact hne
    exfalso
    have hlen : ([c] : List α).length ≤ z.length := by
      have hh := List.length_pos_iff.mpr hne
      simp only [List.length_cons,List.length_nil]
      omega
    have hsub := suffix_nested hc (show z <:+ u ++ z from ⟨u,rfl⟩) hlen
    exact hz (hsub.subset (by simp))
  subst z
  simpa using hp

/-- Abstract contradiction ruling out a nonempty right overlap between
    the two extremal witnesses. The short witnesses' shared-color
    membership balances are the only square-specific hypotheses. -/
theorem overlap_empty {α : Type} (P : α → Prop)
    (L R X Y C D T : List α)
    (hX : X <:+ L) (hY : Y <+: R)
    (hC : C <:+ L) (hD : D <+: R)
    (hXne : X ≠ []) (hDne : D ≠ [])
    (_hYcommon : ∀ a ∈ Y, P a) (hCcommon : ∀ a ∈ C, P a)
    (hbalX : ∀ a, P a → (a ∈ X ↔ a ∈ Y))
    (hbalD : ∀ a, P a → (a ∈ C ↔ a ∈ D))
    (hT : T <+: R) (hTcommon : ∀ a ∈ T, P a)
    (hTdisj : ∀ a ∈ T, a ∉ X) :
    T = [] := by
  by_cases hTne : T = []
  · exact hTne
  exfalso
  have hYnil : Y = [] := by
    by_cases hYne : Y = []
    · exact hYne
    exfalso
    obtain ⟨a,haT,haY⟩ := prefix_meet hT hY hTne hYne
    exact hTdisj a haT ((hbalX a (hTcommon a haT)).mpr haY)
  have hCnil : C = [] := by
    by_cases hCne : C = []
    · exact hCne
    exfalso
    obtain ⟨a,haX,haC⟩ := suffix_meet hX hC hXne hCne
    have haY := (hbalX a (hCcommon a haC)).mp haX
    simp [hYnil] at haY
  obtain ⟨a,haD,haT⟩ := prefix_meet hD hT hDne hTne
  have haC := (hbalD a (hTcommon a haT)).mpr haD
  simp [hCnil] at haC

/-- Opposite short witnesses, cut exactly at the insertion gap, force a
    genuine adjacent anagram pair in the old word. -/
theorem opposing_short {α : Type} (x y : α) (A B C D : List α)
    (hCA : C <:+ A) (hBD : B <+: D)
    (hp : A.Perm ([x] ++ B)) (hq : D.Perm (C ++ [y]))
    (hx : x ∉ C) (hy : y ∉ B) :
    C.Perm B := by
  have hxA : x ∈ A := hp.mem_iff.mpr (by simp)
  have hyD : y ∈ D := hq.mem_iff.mpr (by simp)
  have h1 : C.length < A.length := by
    have hle := hCA.length_le
    by_cases hn : C.length < A.length
    · exact hn
    have he := hCA.eq_of_length (by omega)
    exact False.elim (hx (he.symm ▸ hxA))
  have h2 : B.length < D.length := by
    have hle := hBD.length_le
    by_cases hn : B.length < D.length
    · exact hn
    have he := hBD.eq_of_length (by omega)
    exact False.elim (hy (he.symm ▸ hyD))
  have hpa := hp.length_eq
  have hqa := hq.length_eq
  simp only [List.length_append,List.length_cons,List.length_nil] at hpa hqa
  have heq : C.length = B.length := by omega
  obtain ⟨pre,hpre⟩ := hCA
  have hlen : pre.length = 1 := by
    have h := congrArg List.length hpre
    simp only [List.length_append] at h
    omega
  cases pre with
  | nil => simp at hlen
  | cons a rest =>
    have hrest : rest = [] := by
      apply List.eq_nil_of_length_eq_zero
      simp only [List.length_cons] at hlen
      omega
    subst rest
    have ha : a = x := by
      rw [← hpre] at hxA
      simp only [List.singleton_append,List.mem_cons] at hxA
      exact (hxA.resolve_right hx).symm
    subst a
    rw [← hpre] at hp
    exact List.Perm.cons_inv hp

def AbelianFactor {α : Type} (p : Nat) (w : List α) : Prop :=
  ∃ u v : List α, u ≠ [] ∧ u.length ≤ p ∧ u.Perm v ∧ w = u ++ v

theorem opposing_short_square {α : Type} (p : Nat) (x y : α)
    (L R A B C D : List α)
    (hA : A <:+ L) (hB : B <+: R)
    (hC : C <:+ L) (hD : D <+: R)
    (hp : A.Perm ([x] ++ B)) (hq : D.Perm (C ++ [y]))
    (hx : x ∉ C) (hy : y ∉ B)
    (hCn : C ≠ []) (hCp : C.length ≤ p) :
    FactorBad (AbelianFactor p) (L ++ R) := by
  have hxA : x ∈ A := hp.mem_iff.mpr (by simp)
  have hyD : y ∈ D := hq.mem_iff.mpr (by simp)
  have hCA : C <:+ A := by
    by_cases h : C.length ≤ A.length
    · exact suffix_nested hC hA h
    · exact False.elim (hx ((suffix_nested hA hC (by omega)).subset hxA))
  have hBD : B <+: D := by
    by_cases h : B.length ≤ D.length
    · exact prefix_nested hB hD h
    · exact False.elim (hy ((prefix_nested hD hB (by omega)).subset hyD))
  have hperm := opposing_short x y A B C D hCA hBD hp hq hx hy
  obtain ⟨l,hl⟩ := hC
  obtain ⟨r,hr⟩ := hB
  refine ⟨C++B,l,r,⟨C,B,hCn,hCp,hperm,rfl⟩,?_⟩
  rw [← hl,← hr]
  simp [List.append_assoc]

#print axioms prefix_meet
#print axioms suffix_meet
#print axioms short_balance
#print axioms short_shared_mem
#print axioms short_cut
#print axioms overlap_empty
#print axioms opposing_short
#print axioms opposing_short_square
end GreedyParity108
