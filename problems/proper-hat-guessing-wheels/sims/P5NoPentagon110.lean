import Std
namespace P5NoPentagon110
variable {Q : Type} [DecidableEq Q]

def Four (A : List Q) : Prop := A.Nodup ∧ A.length = 4

theorem overlap_of_large {A B C : List Q}
    (na : A.Nodup) (nb : B.Nodup) (la : 3 ≤ A.length) (lb : 3 ≤ B.length)
    (lc : C.length = 4) (sa : A ⊆ C) (sb : B ⊆ C) :
    ∃ x, x ∈ A ∧ x ∈ B := by
  apply Classical.byContradiction
  intro hn
  have nd : (A ++ B).Nodup := by
    rw [List.nodup_append]
    exact ⟨na, nb, fun x ha y hb e => hn ⟨x, ha, e.symm ▸ hb⟩⟩
  have sub : A ++ B ⊆ C := by
    intro x hx
    rcases List.mem_append.mp hx with ha | hb
    · exact sa ha
    · exact sb hb
  have h := nd.length_le_of_subset sub
  rw [List.length_append, lc] at h
  omega

theorem erase_four {A : List Q} (h : Four A) (k : Q) :
    (A.erase k).Nodup ∧ 3 ≤ (A.erase k).length := by
  constructor
  · exact h.1.sublist List.erase_sublist
  · have hh := List.le_length_erase (l := A) (a := k)
    have len := h.2
    omega

theorem nonempty_of_large {A : List Q} (h : 3 ≤ A.length) : ∃ x, x ∈ A := by
  cases A with
  | nil => simp at h
  | cons a t => exact ⟨a, by simp⟩

-- The exact rectangular support and distinct combined guesses come from P5 saturation.
structure CenterSystem (G : Q → Q → Prop) (M : Q → Q → Q → Q) : Prop where
  noNeighbor : ∀ h c, G h c → ∀ a b, a ≠ h → b ≠ h → M h a b ≠ c
  distinct : ∀ h k, G h k → ∀ a b, a ≠ h → a ≠ k → b ≠ h → b ≠ k → M h a b ≠ M k a b
  rectangle : ∀ h k, G h k → ∀ c, c ≠ h → c ≠ k →
    ∃ A B : List Q, Four A ∧ Four B ∧
      (∀ a, a ∈ A → a ≠ h ∧ a ≠ k ∧ a ≠ c) ∧
      (∀ b, b ∈ B → b ≠ h ∧ b ≠ k ∧ b ≠ c) ∧
      (∀ a b, a ≠ h → a ≠ k → b ≠ h → b ≠ k →
        ((M h a b = c ∨ M k a b = c) ↔ a ∈ A ∧ b ∈ B))

-- Restrict the exclusive rectangle from edge hx by deleting k from both projections.
theorem restricted_exclusive {G : Q → Q → Prop} {M : Q → Q → Q → Q}
    (S : CenterSystem G M) {h x k c : Q}
    (hx : G h x) (xc : G x c) (ch : c ≠ h) (cx : c ≠ x) :
    ∃ A B : List Q, A.Nodup ∧ B.Nodup ∧ 3 ≤ A.length ∧ 3 ≤ B.length ∧
      (∀ a, a ∈ A → a ≠ h ∧ a ≠ k) ∧
      (∀ b, b ∈ B → b ≠ h ∧ b ≠ k) ∧
      (∀ a b, a ∈ A → b ∈ B → M h a b = c) := by
  obtain ⟨A,B,ha,hb,ga,gb,rect⟩ := S.rectangle h x hx c ch cx
  have ea := erase_four ha k
  have eb := erase_four hb k
  refine ⟨A.erase k, B.erase k, ea.1, eb.1, ea.2, eb.2, ?_, ?_, ?_⟩
  · intro a hmem
    obtain ⟨ak,ma⟩ := (List.Nodup.mem_erase_iff ha.1).mp hmem
    exact ⟨(ga a ma).1,ak⟩
  · intro b hmem
    obtain ⟨bk,mb⟩ := (List.Nodup.mem_erase_iff hb.1).mp hmem
    exact ⟨(gb b mb).1,bk⟩
  · intro a b ma mb
    have aa := List.mem_of_mem_erase ma
    have bb := List.mem_of_mem_erase mb
    have la := ga a aa
    have lb := gb b bb
    rcases (rect a b la.1 la.2.1 lb.1 lb.2.1).mpr ⟨aa,bb⟩ with hit | hit
    · exact hit
    · exact False.elim (S.noNeighbor x c xc a b la.2.1 lb.2.1 hit)

-- Five edges h-x-c-y-k-h, with c distinct from h,x,y,k, are incompatible.
theorem noPentagon {G : Q → Q → Prop} {M : Q → Q → Q → Q}
    (S : CenterSystem G M) {h x c y k : Q}
    (hx : G h x) (xc : G x c) (ky : G k y) (yc : G y c) (hk : G h k)
    (ch : c ≠ h) (cx : c ≠ x) (cy : c ≠ y) (ck : c ≠ k) : False := by
  obtain ⟨A,B,ha,hb,la,lb,ga,gb,hit⟩ := restricted_exclusive S (k:=k) hx xc ch cx
  obtain ⟨U,V,hu,hv,lu,lv,gu,gv,hit'⟩ := restricted_exclusive S (k:=h) ky yc ck cy
  obtain ⟨C,D,hc,hd,gc,gd,rect⟩ := S.rectangle h k hk c ch ck
  obtain ⟨a₀,ma₀⟩ := nonempty_of_large la
  obtain ⟨b₀,mb₀⟩ := nonempty_of_large lb
  obtain ⟨u₀,mu₀⟩ := nonempty_of_large lu
  obtain ⟨v₀,mv₀⟩ := nonempty_of_large lv
  have sa : A ⊆ C := by
    intro a ma
    have aa := ga a ma
    have bb := gb b₀ mb₀
    exact ((rect a b₀ aa.1 aa.2 bb.1 bb.2).mp (Or.inl (hit a b₀ ma mb₀))).1
  have sb : B ⊆ D := by
    intro b mb
    have aa := ga a₀ ma₀
    have bb := gb b mb
    exact ((rect a₀ b aa.1 aa.2 bb.1 bb.2).mp (Or.inl (hit a₀ b ma₀ mb))).2
  have su : U ⊆ C := by
    intro a ma
    have aa := gu a ma
    have bb := gv v₀ mv₀
    exact ((rect a v₀ aa.2 aa.1 bb.2 bb.1).mp (Or.inr (hit' a v₀ ma mv₀))).1
  have sv : V ⊆ D := by
    intro b mb
    have aa := gu u₀ mu₀
    have bb := gv b mb
    exact ((rect u₀ b aa.2 aa.1 bb.2 bb.1).mp (Or.inr (hit' u₀ b mu₀ mb))).2
  obtain ⟨a,ma,mu⟩ := overlap_of_large ha hu la lu hc.2 sa su
  obtain ⟨b,mb,mv⟩ := overlap_of_large hb hv lb lv hd.2 sb sv
  have aa := ga a ma
  have bb := gb b mb
  exact S.distinct h k hk a b aa.1 aa.2 bb.1 bb.2 ((hit a b ma mb).trans (hit' a b mu mv).symm)

#print axioms overlap_of_large
#print axioms restricted_exclusive
#print axioms noPentagon
end P5NoPentagon110
