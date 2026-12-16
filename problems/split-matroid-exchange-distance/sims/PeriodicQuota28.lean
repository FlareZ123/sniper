import Std

namespace PeriodicQuota28
set_option linter.unusedSimpArgs false
abbrev Row := List Nat
abbrev Color := Nat → Nat
abbrev Quota := Nat → Nat

def count (c : Color) (B : Row) (h : Nat) : Nat := B.countP (fun x => c x == h)
def ind (c : Color) (x h : Nat) : Nat := if c x = h then 1 else 0
def rep (B : Row) (a b : Nat) : Row := b :: B.erase a
def Strict (u : Quota) (r : Nat) : Prop := ∀ i j, i ≠ j → r + 1 ≤ u i + u j
def Valid (c : Color) (u : Quota) (r : Nat) (B : Row) : Prop :=
  B.Nodup ∧ B.length = r ∧ ∀ h, count c B h ≤ u h
def Legal (c : Color) (u : Quota) (r : Nat) (B : Row) (a b : Nat) : Prop :=
  a ∈ B ∧ b ∉ B ∧ Valid c u r (rep B a b)

theorem count_cons (c : Color) (x : Nat) (B : Row) (h : Nat) :
    count c (x::B) h = count c B h + ind c x h := by
  simp [count, ind, List.countP_cons]

theorem mem_rep {B : Row} {a b x : Nat} (h : B.Nodup) :
    x ∈ rep B a b ↔ x = b ∨ (x ≠ a ∧ x ∈ B) := by
  simp [rep, h.mem_erase_iff]

theorem rep_shape {B : Row} {r a b : Nat}
    (hn : B.Nodup) (hl : B.length = r) (ha : a ∈ B) (hb : b ∉ B) :
    (rep B a b).Nodup ∧ (rep B a b).length = r := by
  refine ⟨List.nodup_cons.mpr ⟨fun h' => hb (List.mem_of_mem_erase h'), hn.erase a⟩, ?_⟩
  have hp : 0 < B.length := List.length_pos_iff.mpr (by intro h'; simp [h'] at ha)
  simp only [rep, List.length_cons, List.length_erase_of_mem ha]
  omega

theorem rep_count (c : Color) {B : Row} {a b : Nat} (h : Nat) (ha : a ∈ B) :
    count c (rep B a b) h + ind c a h = count c B h + ind c b h := by
  have he := (List.perm_cons_erase ha).countP_eq (fun x => c x == h)
  change count c B h = count c (a :: B.erase a) h at he
  rw [count_cons] at he
  unfold rep
  rw [count_cons, he]
  omega

theorem count_two (c : Color) (B : Row) {i j : Nat} (hij : i ≠ j) :
    count c B i + count c B j ≤ B.length := by
  induction B with
  | nil => simp [count]
  | cons x B ih =>
    simp only [count_cons, List.length_cons, ind]
    by_cases hxi : c x = i <;> by_cases hxj : c x = j
    · exact False.elim (hij (hxi.symm.trans hxj))
    · simp [hxi,hxj,hij,Ne.symm hij]; omega
    · simp [hxi,hxj,hij,Ne.symm hij]; omega
    · simp [hxi,hxj,hij,Ne.symm hij]; omega

theorem count_three (c : Color) (B : Row) {i j k : Nat}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    count c B i + count c B j + count c B k ≤ B.length := by
  induction B with
  | nil => simp [count]
  | cons x B ih =>
    simp only [count_cons, List.length_cons, ind]
    by_cases hxi : c x = i
    · have hxj : c x ≠ j := fun e => hij (hxi.symm.trans e)
      have hxk : c x ≠ k := fun e => hik (hxi.symm.trans e)
      simp [hxi,hxj,hxk,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk]; omega
    · by_cases hxj : c x = j
      · have hxk : c x ≠ k := fun e => hjk (hxj.symm.trans e)
        simp [hxi,hxj,hxk,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk]; omega
      · by_cases hxk : c x = k <;> simp [hxi,hxj,hxk,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk] <;> omega

theorem count_pos {c : Color} {B : Row} {a : Nat} (ha : a ∈ B) :
    0 < count c B (c a) := by
  apply List.countP_pos_iff.mpr
  exact ⟨a,ha,by simp⟩

theorem tight_unique {c : Color} {u : Quota} {r : Nat} {B : Row} {i j : Nat}
    (hs : Strict u r) (hB : Valid c u r B)
    (hi : count c B i = u i) (hj : count c B j = u j) : i = j := by
  by_cases hn : i = j
  · exact hn
  · have ht := count_two c B hn
    have hq := hs i j hn
    have hl := hB.2.1
    omega

theorem legal_iff {c : Color} {u : Quota} {r : Nat} {B : Row} {a b : Nat}
    (hB : Valid c u r B) (ha : a ∈ B) (hb : b ∉ B) :
    Legal c u r B a b ↔ c a = c b ∨ count c B (c b) < u (c b) := by
  constructor
  · intro h
    by_cases he : c a = c b
    · exact Or.inl he
    · right
      have hc := rep_count c (b:=b) (c b) ha
      have hv := h.2.2.2.2 (c b)
      simp [ind,he] at hc
      omega
  · intro h
    obtain ⟨hn,hl⟩ := rep_shape hB.1 hB.2.1 ha hb
    refine ⟨ha,hb,hn,hl,?_⟩
    intro i
    have hc := rep_count c (b:=b) i ha
    have hv := hB.2.2 i
    by_cases hi : c b = i
    · subst i
      rcases h with he | hlt
      · simp [ind,he] at hc; omega
      · by_cases he : c a = c b <;> simp [ind,he] at hc <;> omega
    · have hn' : ind c b i = 0 := by simp [ind,hi]
      rw [hn'] at hc
      omega

theorem blocked_iff {c : Color} {u : Quota} {r : Nat} {B : Row} {a b : Nat}
    (hB : Valid c u r B) (ha : a ∈ B) (hb : b ∉ B) :
    ¬ Legal c u r B a b ↔ c a ≠ c b ∧ count c B (c b) = u (c b) := by
  rw [legal_iff hB ha hb, not_or]
  have hv := hB.2.2 (c b)
  omega

theorem safe_band {c : Color} {u : Quota} {r : Nat} {B : Row} {H : Nat}
    (hs : Strict u r) (hn : B.Nodup) (hl : B.length = r)
    (hu : count c B H ≤ u H) (hlo : u H ≤ count c B H + 1) :
    Valid c u r B := by
  refine ⟨hn,hl,?_⟩
  intro j
  by_cases hj : H = j
  · simpa [← hj] using hu
  · have ht := count_two c B hj
    have hq := hs H j hj
    omega

theorem safe_two_outside {c : Color} {u : Quota} {r : Nat} {B : Row} {H x y : Nat}
    (hs : Strict u r) (hn : B.Nodup) (hl : B.length = r)
    (hu : count c B H ≤ u H) (hlo : u H ≤ count c B H + 2)
    (hx : x ∈ B) (hy : y ∈ B) (hxc : c x ≠ H) (hyc : c y ≠ H) (hxy : c x ≠ c y) :
    Valid c u r B := by
  refine ⟨hn,hl,?_⟩
  intro j
  by_cases hj : H = j
  · simpa [← hj] using hu
  · have hq := hs H j hj
    by_cases h : j = c x
    · have ht := count_three c B hj (Ne.symm hyc) (by rwa [h])
      have hp := count_pos (c:=c) hy
      omega
    · have ht := count_three c B hj (Ne.symm hxc) h
      have hp := count_pos (c:=c) hx
      omega

-- A donor which sends an outsider and legally receives a label of H
-- has fewer H labels than the tight pivot; hence a literal buffer exists.
theorem buffer_exists {c : Color} {u : Quota} {r H y h : Nat} {B D : Row}
    (hB : Valid c u r B) (hD : Valid c u r D) (ht : count c B H = u H)
    (hy : c y ≠ H) (hh : c h = H) (hlegal : Legal c u r D y h) :
    ∃ b ∈ B, c b = H ∧ b ∉ D := by
  have hlt : count c D H < u H := by
    rcases (legal_iff hD hlegal.1 hlegal.2.1).mp hlegal with he | he
    · exact False.elim (hy (he.trans hh))
    · simpa [hh] using he
  classical
  by_cases hex : ∃ b ∈ B, c b = H ∧ b ∉ D
  · exact hex
  · have hs : B.filter (fun x => c x == H) ⊆ D.filter (fun x => c x == H) := by
      intro b hb
      obtain ⟨hbB,hbc⟩ := List.mem_filter.mp hb
      have hbD : b ∈ D := by
        by_cases he : b ∈ D
        · exact he
        · exact False.elim (hex ⟨b,hbB,by simpa using hbc,he⟩)
      exact List.mem_filter.mpr ⟨hbD,hbc⟩
    have hn : (B.filter (fun x => c x == H)).Nodup := hB.1.sublist (List.filter_sublist ..)
    have hlen := hn.length_le_of_subset hs
    simp only [← List.countP_eq_length_filter] at hlen
    change count c B H ≤ count c D H at hlen
    omega

-- A literal 2-edge segment: x and y are different outside colours; the middle
-- label m has colour H. Initially x is present, y absent, H count u(H)-1.
-- If m is absent, execute x->m->y; if present, m->y then x->m.
-- The final membership is exactly B-x+y and all rows are valid.
theorem two_edge_segment {c : Color} {u : Quota} {r H : Nat} {B : Row} {x m y : Nat}
    (hs : Strict u r) (hB : Valid c u r B)
    (hband : count c B H + 1 = u H)
    (hx : x ∈ B) (hy : y ∉ B) (hm : c m = H)
    (hxc : c x ≠ H) (hyc : c y ≠ H) (hxy : c x ≠ c y) :
    (m ∉ B ∧ Legal c u r B x m ∧ Legal c u r (rep B x m) m y ∧
       (rep (rep B x m) m y).Perm (rep B x y)) ∨
    (m ∈ B ∧ Legal c u r B m y ∧ Legal c u r (rep B m y) x m ∧
       (rep (rep B m y) x m).Perm (rep B x y)) := by
  have hxm : x ≠ m := fun e => hxc (e ▸ hm)
  have hym : y ≠ m := fun e => hyc (e ▸ hm)
  have hxy' : x ≠ y := fun e => hxy (congrArg c e)
  have hcountxy := rep_count c (b:=y) H hx
  simp [ind,hxc,hyc] at hcountxy
  obtain ⟨hnxy,hlxy⟩ := rep_shape hB.1 hB.2.1 hx hy
  by_cases hmem : m ∈ B
  · right
    obtain ⟨hn,hl⟩ := rep_shape hB.1 hB.2.1 hmem hy
    have hc := rep_count c (b:=y) H hmem
    simp [ind,hm,hyc] at hc
    have hx' : x ∈ rep B m y := (mem_rep hB.1).mpr (Or.inr ⟨hxm,hx⟩)
    have hy' : y ∈ rep B m y := (mem_rep hB.1).mpr (Or.inl rfl)
    have hm' : m ∉ rep B m y := by
      intro h; rcases (mem_rep hB.1).mp h with he | he
      · exact hym he.symm
      · exact he.1 rfl
    have hv := safe_two_outside (H:=H) hs hn hl (by omega) (by omega) hx' hy' hxc hyc hxy
    obtain ⟨hn',hl'⟩ := rep_shape hn hl hx' hm'
    have hc' := rep_count c (b:=m) H hx'
    simp [ind,hm,hxc] at hc'
    have hv' := safe_band (c:=c) (H:=H) hs hn' hl' (by omega) (by omega)
    refine ⟨hmem,⟨hmem,hy,hv⟩,⟨hx',hm',hv'⟩,?_⟩
    apply (List.perm_ext_iff_of_nodup hn' hnxy).mpr
    intro a
    rw [mem_rep hn,mem_rep hB.1,mem_rep hB.1]
    by_cases ham : a = m
    · subst a; simp [hmem,Ne.symm hxm]
    · by_cases hay : a = y
      · subst a; simp [Ne.symm hxy']
      · by_cases hax : a = x <;> simp [ham,hay,hax,hxm,hxy',hym,Ne.symm hxm,Ne.symm hxy',Ne.symm hym]
  · left
    obtain ⟨hn,hl⟩ := rep_shape hB.1 hB.2.1 hx hmem
    have hc := rep_count c (b:=m) H hx
    simp [ind,hm,hxc] at hc
    have hv := safe_band (c:=c) (H:=H) hs hn hl (by omega) (by omega)
    have hm' : m ∈ rep B x m := (mem_rep hB.1).mpr (Or.inl rfl)
    have hy' : y ∉ rep B x m := by
      intro h; rcases (mem_rep hB.1).mp h with he | he
      · exact hym he
      · exact hy he.2
    obtain ⟨hn',hl'⟩ := rep_shape hn hl hm' hy'
    have hc' := rep_count c (b:=y) H hm'
    simp [ind,hm,hyc] at hc'
    have hv' := safe_band (c:=c) (H:=H) hs hn' hl' (by omega) (by omega)
    refine ⟨hmem,⟨hx,hmem,hv⟩,⟨hm',hy',hv'⟩,?_⟩
    apply (List.perm_ext_iff_of_nodup hn' hnxy).mpr
    intro a
    rw [mem_rep hn,mem_rep hB.1,mem_rep hB.1]
    by_cases ham : a = m
    · subst a; simp [hmem,Ne.symm hym]
    · by_cases hay : a = y
      · subst a; simp
      · by_cases hax : a = x <;> simp [ham,hay,hax,hxm,hxy',hym,Ne.symm hxm,Ne.symm hxy',Ne.symm hym]

-- No mixed occupancy among blocked internal chords of a feasible cycle pivot.
theorem no_mixed_blocked {c : Color} {u : Quota} {r : Nat} {B : Row} {a z p q : Nat}
    (hs : Strict u r) (hB : Valid c u r B)
    (haz : Legal c u r B a z) (hp : p ∉ B) (hq : q ∈ B)
    (hA : ¬ Legal c u r B a p) (hP : ¬ Legal c u r B q z) : False := by
  obtain ⟨ha,tA⟩ := (blocked_iff hB haz.1 hp).mp hA
  obtain ⟨_,tP⟩ := (blocked_iff hB hq haz.2.1).mp hP
  have he := tight_unique hs hB tA tP
  rcases (legal_iff hB haz.1 haz.2.1).mp haz with h | h
  · exact ha (h.trans he.symm)
  · omega

-- Blocked absent chords have a common third tight colour; blocked present
-- chords imply equal endpoint colours. This checks the actual row model.
theorem absent_pattern {c : Color} {u : Quota} {r : Nat} {B : Row} {a z p q : Nat}
    (hs : Strict u r) (hB : Valid c u r B) (haz : Legal c u r B a z)
    (hp : p ∉ B) (hq : q ∉ B)
    (hA : ¬ Legal c u r B a p) (hQ : ¬ Legal c u r B a q) :
    c p = c q ∧ c a ≠ c p ∧ c z ≠ c p ∧ count c B (c p) = u (c p) := by
  obtain ⟨hAP,tA⟩ := (blocked_iff hB haz.1 hp).mp hA
  obtain ⟨_,tQ⟩ := (blocked_iff hB haz.1 hq).mp hQ
  refine ⟨tight_unique hs hB tA tQ,hAP,?_,tA⟩
  intro he
  rcases (legal_iff hB haz.1 haz.2.1).mp haz with h | h
  · exact hAP (h.trans he)
  · rw [he,tA] at h; omega

theorem present_pattern {c : Color} {u : Quota} {r : Nat} {B : Row} {a z p q : Nat}
    (hB : Valid c u r B) (haz : Legal c u r B a z)
    (hp : p ∈ B) (hq : q ∈ B)
    (hP : ¬ Legal c u r B p z) (hQ : ¬ Legal c u r B q z) :
    c a = c z ∧ c p ≠ c z ∧ c q ≠ c z ∧ count c B (c z) = u (c z) := by
  obtain ⟨hpz,tP⟩ := (blocked_iff hB hp haz.2.1).mp hP
  obtain ⟨hqz,_⟩ := (blocked_iff hB hq haz.2.1).mp hQ
  refine ⟨?_,hpz,hqz,tP⟩
  rcases (legal_iff hB haz.1 haz.2.1).mp haz with h | h
  · exact h
  · omega

-- Scalar implications of strictness and the three-colour obstruction.
theorem rank_six (r u v : Nat) (hr : r ≤ 6) (hs : r+1 ≤ u+v) :
    r ≤ u+2 ∨ r ≤ v+2 := by omega

theorem adjacent_cut_cost (s j : Nat) (hj : j=1 ∨ j+2=s) (hs : 3≤s) :
    (j+1=2 ∧ s-j=s-1) ∨ (j+1=s-1 ∧ s-j=2) := by
  omega

#print axioms legal_iff
#print axioms tight_unique
#print axioms safe_band
#print axioms safe_two_outside
#print axioms buffer_exists
#print axioms two_edge_segment
#print axioms no_mixed_blocked
#print axioms absent_pattern
#print axioms present_pattern
#print axioms rank_six
end PeriodicQuota28
