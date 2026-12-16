import Std
set_option linter.unusedSimpArgs false

namespace SubcubeDeletion70

abbrev Vertex (d : Nat) := Fin d → Bool

def flip {d : Nat} (v : Vertex d) (i : Fin d) : Vertex d :=
  fun j => if j = i then !v j else v j

def xor3 {d : Nat} (x y z : Vertex d) : Vertex d :=
  fun i => Bool.xor (Bool.xor (x i) (y i)) (z i)

theorem flip_ne {d : Nat} (v : Vertex d) (i : Fin d) : flip v i ≠ v := by
  intro h
  have h' := congrFun h i
  simp [flip] at h'

theorem flips_ne {d : Nat} (v : Vertex d) (i j : Fin d) (hij : i ≠ j) :
    flip v i ≠ flip v j := by
  intro h
  have h' := congrFun h i
  simp [flip, hij] at h'

theorem double_ne {d : Nat} (v : Vertex d) (i j : Fin d) (hij : i ≠ j) :
    flip (flip v i) j ≠ v := by
  intro h
  have h' := congrFun h i
  simp [flip, hij] at h'

theorem xor_square_left {d : Nat} (v : Vertex d) (i j : Fin d) (hij : i ≠ j) :
    xor3 v (flip (flip v i) j) (flip v i) = flip v j := by
  funext k
  by_cases hki : k = i <;> by_cases hkj : k = j
  · exact False.elim (hij (hki.symm.trans hkj))
  · simp [xor3, flip, hki, hkj, hij, Ne.symm hij] <;> (cases v k <;> simp_all)
  · simp [xor3, flip, hki, hkj, hij, Ne.symm hij] <;> (cases v k <;> simp_all)
  · simp [xor3, flip, hki, hkj]

theorem xor_square_right {d : Nat} (v : Vertex d) (i j : Fin d) (hij : i ≠ j) :
    xor3 v (flip (flip v i) j) (flip v j) = flip v i := by
  funext k
  by_cases hki : k = i <;> by_cases hkj : k = j
  · exact False.elim (hij (hki.symm.trans hkj))
  · simp [xor3, flip, hki, hkj, hij, Ne.symm hij] <;> (cases v k <;> simp_all)
  · simp [xor3, flip, hki, hkj, hij, Ne.symm hij] <;> (cases v k <;> simp_all)
  · simp [xor3, flip, hki, hkj]

-- A partition is represented by its same-block equivalence relation. Every
-- block is a literal coordinate edge or square, rooted at any of its vertices.
def Shape {d : Nat} (v : Vertex d) (P : Vertex d → Prop) : Prop :=
  (∃ i : Fin d, ∀ w, P w ↔ w = v ∨ w = flip v i) ∨
  (∃ i j : Fin d, i ≠ j ∧ ∀ w, P w ↔
    w = v ∨ w = flip v i ∨ w = flip v j ∨ w = flip (flip v i) j)

structure Tiling {d : Nat} (E S : Vertex d → Prop) where
  same : Vertex d → Vertex d → Prop
  equiv : Equivalence same
  shape : ∀ v, S v → Shape v (same v)
  same_support : ∀ v w, S v → same v w → S w
  code : Vertex d → Vertex d
  code_odd : ∀ v, S v → E v → ¬ E (code v)
  code_in : ∀ v, S v → E v → same v (code v)
  code_const : ∀ v u, S v → S u → E v → E u → same v u → code v = code u

variable {d : Nat} {E S : Vertex d → Prop}
variable (par : ∀ (v : Vertex d) (i : Fin d), E (flip v i) ↔ ¬ E v)

theorem code_iff (T : Tiling E S) {v u : Vertex d} (hsv : S v) (hsu : S u) (hv : E v) (hu : E u) :
    T.same v u ↔ T.code v = T.code u := by
  constructor
  · exact T.code_const v u hsv hsu hv hu
  · intro h
    have a := T.code_in v hsv hv
    have b := T.code_in u hsu hu
    rw [← h] at b
    exact T.equiv.trans a (T.equiv.symm b)

include par

-- Reconstruct the odd vertices of a block from its even fiber and code.
theorem odd_decode (T : Tiling E S) {v w : Vertex d} (hsv : S v) (hv : E v) (hw : ¬ E w) :
    T.same v w ↔ w = T.code v ∨
      ∃ u, S u ∧ E u ∧ u ≠ v ∧ T.code u = T.code v ∧ w = xor3 v u (T.code v) := by
  have hc := T.code_in v hsv hv
  have hco := T.code_odd v hsv hv
  have hflip : ∀ i, ¬ E (flip v i) := fun i he => (par v i).1 he hv
  rcases T.shape v hsv with ⟨i, hs⟩ | ⟨i,j,hij,hs⟩
  · have hce : T.code v = flip v i := by
      rcases (hs _).1 hc with h | h
      · exact False.elim (hco (by simpa only [h] using hv))
      · exact h
    constructor
    · intro h
      rcases (hs w).1 h with h | h
      · exact False.elim (hw (by simpa only [h] using hv))
      · exact Or.inl (h.trans hce.symm)
    · rintro (h | ⟨u,hsu,hu,huv,huc,_⟩)
      · exact h ▸ hc
      · have hsame := (code_iff T hsv hsu hv hu).2 huc.symm
        rcases (hs u).1 hsame with h | h
        · exact False.elim (huv h)
        · exact False.elim (hflip i (by simpa only [h] using hu))
  · have hdouble : E (flip (flip v i) j) := (par (flip v i) j).2 (hflip i)
    have hce : T.code v = flip v i ∨ T.code v = flip v j := by
      rcases (hs _).1 hc with h | h | h | h
      · exact False.elim (hco (by simpa only [h] using hv))
      · exact Or.inl h
      · exact Or.inr h
      · exact False.elim (hco (by simpa only [h] using hdouble))
    have hws : T.same v w ↔ w = flip v i ∨ w = flip v j := by
      constructor
      · intro h
        rcases (hs w).1 h with h | h | h | h
        · exact False.elim (hw (by simpa only [h] using hv))
        · exact Or.inl h
        · exact Or.inr h
        · exact False.elim (hw (by simpa only [h] using hdouble))
      · rintro (h | h)
        · exact (hs w).2 (Or.inr (Or.inl h))
        · exact (hs w).2 (Or.inr (Or.inr (Or.inl h)))
    have hds : T.same v (flip (flip v i) j) := (hs _).2 (Or.inr (Or.inr (Or.inr rfl)))
    have hsd := T.same_support v _ hsv hds
    have hdc : T.code (flip (flip v i) j) = T.code v := ((code_iff T hsv hsd hv hdouble).1 hds).symm
    constructor
    · intro h
      rcases hce with hci | hcj <;> rcases hws.1 h with hwi | hwj
      · exact Or.inl (hwi.trans hci.symm)
      · right
        refine ⟨_,hsd,hdouble,double_ne v i j hij,hdc,?_⟩
        rw [hci, xor_square_left v i j hij]
        exact hwj
      · right
        refine ⟨_,hsd,hdouble,double_ne v i j hij,hdc,?_⟩
        rw [hcj, xor_square_right v i j hij]
        exact hwi
      · exact Or.inl (hwj.trans hcj.symm)
    · rintro (h | ⟨u,hsu,hu,huv,huc,hwu⟩)
      · exact h ▸ hc
      · have hsame := (code_iff T hsv hsu hv hu).2 huc.symm
        have hud : u = flip (flip v i) j := by
          rcases (hs u).1 hsame with h | h | h | h
          · exact False.elim (huv h)
          · exact False.elim (hflip i (by simpa only [h] using hu))
          · exact False.elim (hflip j (by simpa only [h] using hu))
          · exact h
        rcases hce with hci | hcj
        · apply hws.2; right
          rw [hud,hci,xor_square_left v i j hij] at hwu
          exact hwu
        · apply hws.2; left
          rw [hud,hcj,xor_square_right v i j hij] at hwu
          exact hwu

-- All even-rooted blocks, and hence the whole partition, are recovered.
theorem even_rooted_injective (A B : Tiling E S)
    (hcode : ∀ v, S v → E v → A.code v = B.code v) :
    ∀ v w, S v → S w → E v → (A.same v w ↔ B.same v w) := by
  intro v w hsv hsw hv
  by_cases hw : E w
  · rw [code_iff A hsv hsw hv hw, code_iff B hsv hsw hv hw, hcode v hsv hv, hcode w hsw hw]
  · rw [odd_decode par A hsv hv hw, odd_decode par B hsv hv hw, hcode v hsv hv]
    constructor <;> intro h
    · rcases h with h | ⟨u,hsu,hu,huv,huC,huW⟩
      · exact Or.inl h
      · exact Or.inr ⟨u,hsu,hu,huv,(hcode u hsu hu).symm.trans huC,huW⟩
    · rcases h with h | ⟨u,hsu,hu,huv,huC,huW⟩
      · exact Or.inl h
      · exact Or.inr ⟨u,hsu,hu,huv,(hcode u hsu hu).trans huC,huW⟩

theorem partition_injective (A B : Tiling E S)
    (hcode : ∀ v, S v → E v → A.code v = B.code v) :
    ∀ v w, S v → S w → (A.same v w ↔ B.same v w) := by
  intro v w hsv hsw
  by_cases hv : E v
  · exact even_rooted_injective par A B hcode v w hsv hsw hv
  · have hA : ∃ u, S u ∧ E u ∧ A.same v u := by
      rcases A.shape v hsv with ⟨i,hs⟩ | ⟨i,j,hij,hs⟩
      · exact ⟨flip v i,A.same_support v _ hsv ((hs _).2 (Or.inr rfl)),(par v i).2 hv,(hs _).2 (Or.inr rfl)⟩
      · exact ⟨flip v i,A.same_support v _ hsv ((hs _).2 (Or.inr (Or.inl rfl))),(par v i).2 hv,(hs _).2 (Or.inr (Or.inl rfl))⟩
    obtain ⟨u,hsu,hu,hvu⟩ := hA
    have huv := A.equiv.symm hvu
    have hBuv := (even_rooted_injective par A B hcode u v hsu hsv hu).1 huv
    constructor
    · intro h
      have huw := A.equiv.trans huv h
      exact B.equiv.trans (B.equiv.symm hBuv) ((even_rooted_injective par A B hcode u w hsu hsw hu).1 huw)
    · intro h
      have huw := B.equiv.trans hBuv h
      exact A.equiv.trans hvu ((even_rooted_injective par A B hcode u w hsu hsw hu).2 huw)

#print axioms flip_ne
#print axioms flips_ne
#print axioms double_ne
#print axioms xor_square_left
#print axioms xor_square_right
#print axioms code_iff
#print axioms odd_decode
#print axioms even_rooted_injective
#print axioms partition_injective

end SubcubeDeletion70
