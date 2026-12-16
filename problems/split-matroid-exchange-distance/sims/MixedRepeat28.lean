import Std

namespace MixedRepeat28
abbrev Row := List Nat
abbrev Color := Nat → Nat

def rep (B : Row) (a b : Nat) : Row := b :: B.erase a
def Mixed (c : Color) (B : Row) : Prop := ∃ x ∈ B, ∃ y ∈ B, c x ≠ c y
def Marked (c : Color) (B : Row) (a : Nat) : Prop := Mixed c (B.erase a)
def Valid (c : Color) (n : Nat) (B : Row) : Prop := B.Nodup ∧ B.length = n ∧ Mixed c B
def Legal (c : Color) (n : Nat) (B : Row) (a b : Nat) : Prop :=
  a ∈ B ∧ b ∉ B ∧ Valid c n (rep B a b)

theorem mem_rep {B : Row} {a b x : Nat} (h : B.Nodup) :
    x ∈ rep B a b ↔ x = b ∨ (x ≠ a ∧ x ∈ B) := by
  simp [rep, h.mem_erase_iff]

theorem rep_shape {B : Row} {n a b : Nat}
    (hn : B.Nodup) (hl : B.length = n) (ha : a ∈ B) (hb : b ∉ B) :
    (rep B a b).Nodup ∧ (rep B a b).length = n := by
  refine ⟨List.nodup_cons.mpr ⟨fun h' => hb (List.mem_of_mem_erase h'), hn.erase a⟩, ?_⟩
  have hp : 0 < B.length := List.length_pos_iff.mpr (by intro h'; simp [h'] at ha)
  simp only [rep, List.length_cons, List.length_erase_of_mem ha]
  omega

theorem marked_of_two {c : Color} {B : Row} {a w x : Nat}
    (hn : B.Nodup) (hw : w ∈ B) (hx : x ∈ B)
    (hwa : w ≠ a) (hxa : x ≠ a) (hc : c w ≠ c x) : Marked c B a := by
  exact ⟨w,(hn.mem_erase_iff).mpr ⟨hwa,hw⟩,x,(hn.mem_erase_iff).mpr ⟨hxa,hx⟩,hc⟩

theorem marked_legal {c : Color} {B : Row} {n a b : Nat}
    (hn : B.Nodup) (hl : B.length = n) (ha : a ∈ B) (hb : b ∉ B)
    (hm : Marked c B a) : Legal c n B a b := by
  obtain ⟨hn',hl'⟩ := rep_shape hn hl ha hb
  obtain ⟨x,hx,y,hy,hxy⟩ := hm
  exact ⟨ha,hb,hn',hl',x,List.mem_cons_of_mem _ hx,y,List.mem_cons_of_mem _ hy,hxy⟩

-- A largest unfinished row must occur in every marked cycle if the budget
-- is short; all initial agreements are in that row.
theorem deficit_equality (R T g ci gi : Nat)
    (hrow : ci + gi + 1 = R) (hc : ci ≤ T) (hg : gi ≤ g)
    (hdef : T + g < R) : T+g+1=R ∧ ci=T ∧ gi=g := by omega

theorem other_zero (T ci cj : Nat) (hci : ci=T) (hs : ci+cj≤T) : cj=0 := by omega

-- Actual labels, not copies: any list of more than two distinct labels has
-- a member different from the two excluded residual endpoints.
theorem third_label {L : Row} (hn : L.Nodup) (hl : 2 < L.length) (x z : Nat) :
    ∃ q ∈ L, q ≠ x ∧ q ≠ z := by
  classical
  by_cases h : ∃ q ∈ L, q ≠ x ∧ q ≠ z
  · exact h
  · have hs : L ⊆ [x,z] := by
      intro q hq
      by_cases hqx : q=x
      · simp [hqx]
      · by_cases hqz : q=z
        · simp [hqz]
        · exact False.elim (h ⟨q,hq,hqx,hqz⟩)
    have hlen := hn.length_le_of_subset hs
    simp at hlen
    omega

theorem transport_exists {c : Color} {H J : Nat} {O I : Row}
    (hHJ : H ≠ J) (hnO : O.Nodup) (hnI : I.Nodup)
    (hdis : ∀ a ∈ O, a ∉ I) (hO : 2 ≤ O.length) (hI : 2 ≤ I.length)
    (hcO : ∀ a ∈ O, c a = J) (hcI : ∀ a ∈ I, c a = J) (x z : Nat) :
    ∃ q, (q ∈ O ∨ q ∈ I) ∧ c q ≠ H ∧ q ≠ x ∧ q ≠ z := by
  have hn : (O++I).Nodup := List.nodup_append.mpr ⟨hnO,hnI,fun a ha b hb he => hdis a ha (he.symm ▸ hb)⟩
  have hl : 2 < (O++I).length := by simp; omega
  obtain ⟨q,hq,hqx,hqz⟩ := third_label hn hl x z
  have hq' := List.mem_append.mp hq
  have hc : c q=J := hq'.elim (hcO q) (hcI q)
  exact ⟨q,hq',by rw [hc]; exact Ne.symm hHJ,hqx,hqz⟩

-- The central physical interleaving: the pivot starts with a majority
-- outgoing a, residual outsider x, and another majority w. The selected
-- transport q is absent and distinct from the final outsider z. It may
-- be a moving label in another row of the residual cycle.
theorem paused_pivot {c : Color} {B : Row} {n H a b x z q w : Nat}
    (hn : B.Nodup) (hl : B.length=n)
    (ha : a ∈ B) (hx : x ∈ B) (hw : w ∈ B)
    (hb : b ∉ B) (hz : z ∉ B) (hq : q ∉ B)
    (hwa : w ≠ a) (hca : c a=H) (hcb : c b=H) (hcw : c w=H)
    (hcx : c x≠H) (hcz : c z≠H) (hcq : c q≠H) (hqz : q≠z) :
    let B1 := rep B a q
    let B2 := rep B1 x z
    let B3 := rep B2 q b
    Marked c B a ∧ Legal c n B a q ∧
    Marked c B1 x ∧ Legal c n B1 x z ∧
    Marked c B2 q ∧ Legal c n B2 q b ∧
    B3.Perm (rep (rep B a b) x z) := by
  dsimp only
  have hxa : x≠a := fun e => hcx (by rw [e,hca])
  have hwx : w≠x := fun e => hcx (by rw [← e,hcw])
  have hwq : w≠q := fun e => hq (e ▸ hw)
  have hqx : q≠x := fun e => hq (e.symm ▸ hx)
  have hbq : b≠q := fun e => hcq (by rw [← e,hcb])
  have hbz : b≠z := fun e => hcz (by rw [← e,hcb])
  have hxb : x≠b := fun e => hb (e ▸ hx)
  have hzx : z≠x := fun e => hz (e.symm ▸ hx)
  have hmark := marked_of_two (c:=c) hn hw hx hwa hxa (by rw [hcw]; exact Ne.symm hcx)
  have h1 := marked_legal hn hl ha hq hmark
  have hn1 := h1.2.2.1
  have hl1 := h1.2.2.2.1
  have hx1 : x∈rep B a q := (mem_rep hn).mpr (Or.inr ⟨hxa,hx⟩)
  have hw1 : w∈rep B a q := (mem_rep hn).mpr (Or.inr ⟨hwa,hw⟩)
  have hq1 : q∈rep B a q := (mem_rep hn).mpr (Or.inl rfl)
  have hz1 : z∉rep B a q := by
    rw [mem_rep hn]; simp [Ne.symm hqz,hz]
  have hm1 := marked_of_two (c:=c) hn1 hw1 hq1 hwx hqx (by rw [hcw]; exact Ne.symm hcq)
  have h2 := marked_legal hn1 hl1 hx1 hz1 hm1
  have hn2 := h2.2.2.1
  have hl2 := h2.2.2.2.1
  have hw2 : w∈rep (rep B a q) x z := (mem_rep hn1).mpr (Or.inr ⟨hwx,hw1⟩)
  have hq2 : q∈rep (rep B a q) x z := (mem_rep hn1).mpr (Or.inr ⟨hqx,hq1⟩)
  have hz2 : z∈rep (rep B a q) x z := (mem_rep hn1).mpr (Or.inl rfl)
  have hb2 : b∉rep (rep B a q) x z := by
    rw [mem_rep hn1,mem_rep hn]; simp [hbq,hbz,hb]
  have hm2 := marked_of_two (c:=c) hn2 hw2 hz2 hwq (Ne.symm hqz) (by rw [hcw]; exact Ne.symm hcz)
  have h3 := marked_legal hn2 hl2 hq2 hb2 hm2
  refine ⟨hmark,h1,hm1,h2,hm2,h3,?_⟩
  obtain ⟨hnb,hlb⟩ := rep_shape hn hl ha hb
  have hxb' : x∈rep B a b := (mem_rep hn).mpr (Or.inr ⟨hxa,hx⟩)
  have hzb' : z∉rep B a b := by rw [mem_rep hn]; simp [Ne.symm hbz,hz]
  obtain ⟨hnend,_⟩ := rep_shape hnb hlb hxb' hzb'
  apply (List.perm_ext_iff_of_nodup h3.2.2.1 hnend).mpr
  intro v
  rw [mem_rep hn2,mem_rep hn1,mem_rep hn,mem_rep hnb,mem_rep hn]
  by_cases hvq : v=q
  · subst v; simp [hq,hqx,hqz,Ne.symm hbq]
  · grind

-- The majority replacement and the outsider replacement at another row
-- have disjoint labels and commute on the literal set.
theorem commute_rep {B : Row} {n a b x z : Nat}
    (hn : B.Nodup) (hl : B.length=n)
    (ha : a∈B) (hx : x∈B) (hb : b∉B) (hz : z∉B)
    (hax : a≠x) (hbz : b≠z) :
    (rep (rep B a b) x z).Perm (rep (rep B x z) a b) := by
  obtain ⟨hn1,hl1⟩ := rep_shape hn hl ha hb
  obtain ⟨hn2,hl2⟩ := rep_shape hn hl hx hz
  have hx1 : x∈rep B a b := (mem_rep hn).mpr (Or.inr ⟨Ne.symm hax,hx⟩)
  have ha2 : a∈rep B x z := (mem_rep hn).mpr (Or.inr ⟨hax,ha⟩)
  have hz1 : z∉rep B a b := by rw [mem_rep hn]; simp [Ne.symm hbz,hz]
  have hb2 : b∉rep B x z := by rw [mem_rep hn]; simp [hbz,hb]
  obtain ⟨hn12,_⟩ := rep_shape hn1 hl1 hx1 hz1
  obtain ⟨hn21,_⟩ := rep_shape hn2 hl2 ha2 hb2
  apply (List.perm_ext_iff_of_nodup hn12 hn21).mpr
  intro v
  rw [mem_rep hn1,mem_rep hn,mem_rep hn2,mem_rep hn]
  grind

-- Max-size constrained pivot guarantees a literal absent majority buffer,
-- even when donor and pivot have unequal row sizes.
def count (c : Color) (B : Row) (H : Nat) : Nat := B.countP (fun a => c a == H)

theorem unequal_buffer {c : Color} {B D : Row} {H n m : Nat}
    (hn : B.Nodup) (hmn : m≤n) (hp : count c B H + 1 = n)
    (hd : count c D H + 2 ≤ m) : ∃ b∈B, c b=H ∧ b∉D := by
  classical
  by_cases h : ∃ b∈B, c b=H ∧ b∉D
  · exact h
  · have hs : B.filter (fun x => c x == H) ⊆ D.filter (fun x => c x == H) := by
      intro b hb
      obtain ⟨hbB,hbc⟩ := List.mem_filter.mp hb
      have hbD : b∈D := by
        by_cases hd : b∈D
        · exact hd
        · exact False.elim (h ⟨b,hbB,by simpa using hbc,hd⟩)
      exact List.mem_filter.mpr ⟨hbD,hbc⟩
    have hnf : (B.filter (fun x => c x == H)).Nodup := hn.sublist (List.filter_sublist ..)
    have hlen := hnf.length_le_of_subset hs
    simp only [← List.countP_eq_length_filter] at hlen
    change count c B H ≤ count c D H at hlen
    omega

-- A cap-one holder can transfer its red label to a hole by receiving an
-- absent nonred element without creating a monochromatic row.
theorem hole_return {c : Color} {K D : Row} {a : Nat}
    (hnD : D.Nodup) (hsize : K.length < D.length) (hK : 0<K.length)
    (hD : Mixed c D) (haD : a∉D) : ∃ b∈D, b∉a::K ∧ Mixed c (b::K) := by
  classical
  by_cases h : Mixed c K
  · have hb : ∃ b∈D, b∉K := by
      by_cases he : ∃ b∈D, b∉K
      · exact he
      · have hs : D ⊆ K := by
          intro b hb
          by_cases hnb : b∈K
          · exact hnb
          · exact False.elim (he ⟨b,hb,hnb⟩)
        have := hnD.length_le_of_subset hs
        omega
    obtain ⟨b,hb,hbK⟩ := hb
    have hba : b≠a := fun e => haD (e ▸ hb)
    obtain ⟨x,hx,y,hy,hxy⟩ := h
    exact ⟨b,hb,by simp [hba,hbK],x,List.mem_cons_of_mem _ hx,y,List.mem_cons_of_mem _ hy,hxy⟩
  · have hwit : ∃ w, w∈K := by
      cases K with
      | nil => simp at hK
      | cons w K => exact ⟨w,by simp⟩
    obtain ⟨w,hw⟩ := hwit
    obtain ⟨x,hx,y,hy,hxy⟩ := hD
    have hd : ∃ b∈D, c b≠c w := by
      by_cases he : c x=c w
      · exact ⟨y,hy,fun h' => hxy (he.trans h'.symm)⟩
      · exact ⟨x,hx,he⟩
    obtain ⟨b,hb,hbc⟩ := hd
    have hbK : b∉K := fun hmem => h ⟨b,hmem,w,hw,hbc⟩
    have hba : b≠a := fun e => haD (e ▸ hb)
    exact ⟨b,hb,by simp [hba,hbK],b,List.mem_cons_self,w,List.mem_cons_of_mem _ hw,hbc⟩

theorem one_more_saving (U W T R g : Nat) (hWT : W+T=U)
    (hg : T+g+1=R) : W-(g+1) = U-R := by omega

theorem equal_count_budget (r k A Uout hmin hmax first second : Nat)
    (h : A+Uout=r*k) (hminmax : hmin≤hmax)
    (hfirst : first+hmax≤A) (hsecond : second+(r-hmin)≤Uout)
    (hh : hmin≤r) (hk : k≥1) : first+second≤r*(k-1) := by
  have hprod : r*k=r*(k-1)+r := by
    have he : k=(k-1)+1 := by omega
    calc
      r*k = r*((k-1)+1) := congrArg (fun x => r*x) he
      _ = r*(k-1)+r := by rw [Nat.mul_add,Nat.mul_one]
  omega

#print axioms deficit_equality
#print axioms other_zero
#print axioms third_label
#print axioms transport_exists
#print axioms paused_pivot
#print axioms commute_rep
#print axioms unequal_buffer
#print axioms hole_return
#print axioms one_more_saving
#print axioms equal_count_budget
end MixedRepeat28
