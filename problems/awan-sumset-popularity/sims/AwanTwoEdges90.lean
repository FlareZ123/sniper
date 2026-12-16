import AwanDifference90

namespace AwanTwoEdges90
open AwanDifference90

/-- A direction of full weight consumes the whole composition: there is no
unused mass with which to make another pair. -/
theorem full_weight_unique (x y : List Nat) (hl : x.length = y.length)
    (hw : weight (diff x y) = x.sum) :
    x = pos (diff x y) ∧ y = neg (diff x y) := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => simp [pos, neg, diff]
    | cons b y => simp at hl
  | cons a x ih =>
    cases y with
    | nil => simp at hl
    | cons b y =>
      have ht : x.length = y.length := by simpa using hl
      have hb := weight_bound x y ht
      have hfirst : ((a : Int) - (b : Int)).toNat ≤ a := by omega
      have hw' : ((a : Int) - (b : Int)).toNat + weight (diff x y) = a + x.sum := by
        simpa [weight, pos, diff] using hw
      have heq : ((a : Int) - (b : Int)).toNat = a := by omega
      have heq' : (-((a : Int) - (b : Int))).toNat = b := by omega
      obtain ⟨hx,hy⟩ := ih y ht (by omega)
      constructor
      · simp only [diff, List.zipWith_cons_cons, pos, List.map_cons, List.cons.injEq]
        exact ⟨heq.symm,hx⟩
      · simp only [diff, List.zipWith_cons_cons, neg, List.map_cons, List.cons.injEq]
        exact ⟨heq'.symm,hy⟩

/-- Abstract norm estimate used for disjoint-root perturbations, in doubled
integer units: if the total coefficient magnitude is at least two, a relative
error less than one half cannot leave a vector of weight at most h. -/
theorem no_mixed_short (h m err w : Nat) (hm : 2 ≤ m)
    (he : 2 * err < h) (hw : h*m ≤ w + err*m) : h < w := by
  have he2 : h + 1 ≤ (h - err)*2 := by omega
  have hprod := Nat.mul_le_mul_left (h-err) hm
  have hdecomp : (h-err)*m + err*m = h*m := by
    rw [← Nat.add_mul]
    congr 1
    omega
  have hwm : (h-err)*m ≤ w := by omega
  omega

private theorem dedup_nodup {α : Type} [BEq α] [LawfulBEq α] (l : List α) :
    l.eraseDups.Nodup := by
  cases l with
  | nil => simp
  | cons a t =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · intro hm
      have hh := List.mem_filter.mp (List.mem_eraseDups.mp hm)
      simpa using hh.2
    · exact dedup_nodup (t.filter (fun b => !b == a))
termination_by l.length
decreasing_by
  simp_wf
  exact Nat.lt_succ_of_le (List.length_filter_le _ _)

private theorem image_nodup {α β : Type} (f : α → β) (l : List α)
    (hn : l.Nodup) (hi : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨ha,hl⟩ := List.nodup_cons.mp hn
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,hfb⟩ := List.mem_map.mp hm
      have hba := hi b (by simp [hb]) a (by simp) hfb
      exact ha (hba ▸ hb)
    · exact ih hl (fun x hx y hy => hi x (by simp [hx]) y (by simp [hy]))

/-- If the only nontrivial fibers are two disjoint pairs, the cardinality of
 the image is exactly the original cardinality minus two.  No finite cutoff. -/
theorem two_edge_image {α β : Type} [BEq α] [LawfulBEq α]
    [BEq β] [LawfulBEq β] (l : List α) (f : α → β) (a b c d : α)
    (hn : l.Nodup) (ha : a ∈ l) (hb : b ∈ l) (hc : c ∈ l) (hd : d ∈ l)
    (hab : a ≠ b) (had : a ≠ d) (hcb : c ≠ b) (hcd : c ≠ d) (hdb : d ≠ b)
    (hf1 : f a = f b) (hf2 : f c = f d)
    (honly : ∀ x ∈ l, ∀ y ∈ l, f x = f y →
      x = y ∨ (x=a ∧ y=b) ∨ (x=b ∧ y=a) ∨ (x=c ∧ y=d) ∨ (x=d ∧ y=c)) :
    (l.map f).eraseDups.length = l.length - 2 := by
  let r := (l.erase b).erase d
  have hn1 := hn.erase b
  have hnr : r.Nodup := hn1.erase d
  have hr (x : α) : x ∈ r ↔ x ≠ d ∧ x ≠ b ∧ x ∈ l := by
    simp only [r,List.Nodup.mem_erase_iff hn1,List.Nodup.mem_erase_iff hn]
  have hi : ∀ x ∈ r, ∀ y ∈ r, f x = f y → x = y := by
    intro x hx y hy hxy
    obtain ⟨hxd,hxb,hxl⟩ := (hr x).mp hx
    obtain ⟨hyd,hyb,hyl⟩ := (hr y).mp hy
    rcases honly x hxl y hyl hxy with h | h | h | h | h
    · exact h
    · exact False.elim (hyb h.2)
    · exact False.elim (hxb h.1)
    · exact False.elim (hyd h.2)
    · exact False.elim (hxd h.1)
  have hperm : List.Perm (l.map f).eraseDups (r.map f) := by
    apply (List.perm_ext_iff_of_nodup (dedup_nodup _) (image_nodup f r hnr hi)).mpr
    intro z
    simp only [List.mem_eraseDups,List.mem_map]
    constructor
    · rintro ⟨x,hx,hfx⟩
      by_cases hxb : x=b
      · subst x
        exact ⟨a,(hr a).mpr ⟨had,hab,ha⟩,hf1.trans hfx⟩
      · by_cases hxd : x=d
        · subst x
          exact ⟨c,(hr c).mpr ⟨hcd,hcb,hc⟩,hf2.trans hfx⟩
        · exact ⟨x,(hr x).mpr ⟨hxd,hxb,hx⟩,hfx⟩
    · rintro ⟨x,hx,hfx⟩
      exact ⟨x,((hr x).mp hx).2.2,hfx⟩
  have hdm : d ∈ l.erase b := (List.Nodup.mem_erase_iff hn).mpr ⟨hdb,hd⟩
  rw [hperm.length_eq,List.length_map]
  simp only [r,List.length_erase_of_mem hdm,List.length_erase_of_mem hb]
  omega


def opposite (d : List Int) : List Int := d.map Int.neg

theorem opposite_parts (d : List Int) :
    pos (opposite d) = neg d ∧ neg (opposite d) = pos d := by
  induction d with
  | nil => simp [pos, neg, opposite]
  | cons a d ih =>
    simp only [pos, neg, opposite, List.map_cons, List.cons.injEq] at ih ⊢
    have hh : (-a.neg).toNat = a.toNat := by
      change (-(-a)).toNat = a.toNat
      rw [Int.neg_neg]
    exact ⟨⟨rfl,ih.1⟩,⟨hh,ih.2⟩⟩

theorem balanced_parts (d : List Int) (hs : d.sum = 0) :
    (pos d).sum = (neg d).sum := by
  have H := sum_signed (pos d) (neg d) (by simp [pos, neg])
  rw [split_signed, hs] at H
  omega

/-- Literal h-fold-sumset theorem: four and only four nonzero signed
relations of weight at most h, all in two opposite full-weight pairs. -/
theorem two_full_directions_sumset (A d e : List Int) (h : Nat)
    (l : List (List Nat)) (hn : l.Nodup)
    (hl : ∀ x, x ∈ l ↔ x.length = A.length ∧ x.sum = h)
    (hdlen : d.length = A.length) (helen : e.length = A.length)
    (hds : d.sum = 0) (hes : e.sum = 0)
    (hdw : weight d = h) (hew : weight e = h)
    (hddot : dot d A = 0) (hedot : dot e A = 0)
    (hdneq : pos d ≠ neg d) (hen : pos e ≠ neg e)
    (hdne : pos d ≠ neg e) (hend : pos e ≠ neg d)
    (hnegs : neg e ≠ neg d)
    (honly : ∀ v : List Int, v.length = A.length → v.sum = 0 →
       0 < weight v → weight v ≤ h → dot v A = 0 →
       v = d ∨ v = opposite d ∨ v = e ∨ v = opposite e) :
    (l.map (fun x => sumAt x A)).eraseDups.length = l.length - 2 := by
  have hdp : (pos d).sum = h := hdw
  have hep : (pos e).sum = h := hew
  have hdn : (neg d).sum = h := (balanced_parts d hds).symm.trans hdp
  have hen' : (neg e).sum = h := (balanced_parts e hes).symm.trans hep
  have hdpl : (pos d).length = A.length := by simpa [pos] using hdlen
  have hdnl : (neg d).length = A.length := by simpa [neg] using hdlen
  have hepl : (pos e).length = A.length := by simpa [pos] using helen
  have henl : (neg e).length = A.length := by simpa [neg] using helen
  have hdeq : sumAt (pos d) A = sumAt (neg d) A := by
    have H := dot_diff (pos d) (neg d) A (hdpl.trans hdnl.symm)
    rw [split_signed,hddot] at H
    omega
  have heeq : sumAt (pos e) A = sumAt (neg e) A := by
    have H := dot_diff (pos e) (neg e) A (hepl.trans henl.symm)
    rw [split_signed,hedot] at H
    omega
  apply two_edge_image l (fun x => sumAt x A) (pos d) (neg d) (pos e) (neg e)
    hn ((hl _).mpr ⟨hdpl,hdp⟩) ((hl _).mpr ⟨hdnl,hdn⟩)
    ((hl _).mpr ⟨hepl,hep⟩) ((hl _).mpr ⟨henl,hen'⟩)
    hdneq hdne hend hen hnegs hdeq heeq
  intro x hx y hy hxy
  by_cases hsame : x = y
  · exact Or.inl hsame
  · have hxl := ((hl x).mp hx).1
    have hyl := ((hl y).mp hy).1
    have hxs := ((hl x).mp hx).2
    have hys := ((hl y).mp hy).2
    have hlen := hxl.trans hyl.symm
    have hdlen' : (diff x y).length = A.length := by
      simp [diff,List.length_zipWith,hxl,hyl]
    have hsum : (diff x y).sum = 0 := by rw [sum_signed x y hlen,hxs,hys]; omega
    have hnonzero : ∃ c ∈ diff x y, c ≠ 0 := by
      classical
      apply Classical.byContradiction
      intro H
      apply hsame
      apply (diff_zero_iff x y hlen).mp
      intro c hc
      apply Classical.byContradiction
      intro hc0
      exact H ⟨c,hc,hc0⟩
    have hpos := positive_weight _ hsum hnonzero
    have hw := weight_bound x y hlen
    rw [hxs] at hw
    have hdot : dot (diff x y) A = 0 := by rw [dot_diff x y A hlen,hxy]; omega
    have hrel := honly (diff x y) hdlen' hsum hpos hw hdot
    have hdopp : weight (opposite d) = h := by
      change (pos (opposite d)).sum = h
      rw [(opposite_parts d).1,hdn]
    have heopp : weight (opposite e) = h := by
      change (pos (opposite e)).sum = h
      rw [(opposite_parts e).1,hen']
    have hfull : weight (diff x y) = x.sum := by
      rw [hxs]
      rcases hrel with H|H|H|H <;> rw [H] <;> assumption
    obtain ⟨hxp,hyp⟩ := full_weight_unique x y hlen hfull
    rcases hrel with H|H|H|H
    · rw [H] at hxp hyp
      exact Or.inr (Or.inl ⟨hxp,hyp⟩)
    · rw [H,(opposite_parts d).1] at hxp
      rw [H,(opposite_parts d).2] at hyp
      exact Or.inr (Or.inr (Or.inl ⟨hxp,hyp⟩))
    · rw [H] at hxp hyp
      exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hxp,hyp⟩)))
    · rw [H,(opposite_parts e).1] at hxp
      rw [H,(opposite_parts e).2] at hyp
      exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hxp,hyp⟩)))

#print axioms full_weight_unique
#print axioms no_mixed_short
#print axioms two_edge_image
#print axioms opposite_parts
#print axioms balanced_parts
#print axioms two_full_directions_sumset
end AwanTwoEdges90
