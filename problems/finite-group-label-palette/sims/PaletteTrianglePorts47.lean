import Std

/-! Agent47: triangle-port local extension and generation. -/
namespace PaletteTrianglePorts47
class AG (A : Type) extends Add A, Zero A, Neg A where
  assoc : ∀ a b c : A, (a+b)+c=a+(b+c)
  comm : ∀ a b : A, a+b=b+a
  zid : ∀ a:A, 0+a=a
  inv : ∀ a:A, -a+a=0
variable {A : Type} [AG A]
@[simp] theorem zero_add (a:A) : 0+a=a := AG.zid a
@[simp] theorem add_zero (a:A) : a+0=a := by rw [AG.comm]; exact zero_add a
@[simp] theorem neg_add (a:A) : -a+a=0 := AG.inv a
@[simp] theorem add_neg (a:A) : a+(-a)=0 := by rw [AG.comm]; exact neg_add a

theorem left_cancel {a b c:A} (h:a+b=a+c) : b=c := by
  have h' := congrArg (fun x=> -a+x) h
  simpa only [← AG.assoc,neg_add,zero_add] using h'

theorem right_cancel {a b c:A} (h:a+c=b+c) : a=b := by
  rw [AG.comm a c,AG.comm b c] at h
  exact left_cancel h

-- A triangle v-u-w-v with distinct fixed incident labels x,z can always
-- be completed from any three distinct palette options for its opposite edge.
-- The exact vertex weights are W, x+y, z+y.
theorem triangle_extension (W x z a b c : A) (hxz:x≠z)
    (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
    ∃ y, (y=a ∨ y=b ∨ y=c) ∧ W≠x+y ∧ W≠z+y ∧ x+y≠z+y := by
  classical
  have third (y:A) : x+y≠z+y := fun h=>hxz (right_cancel h)
  have badx (u v:A) (h1:x+u=W) (h2:x+v=W) : u=v := left_cancel (h1.trans h2.symm)
  have badz (u v:A) (h1:z+u=W) (h2:z+v=W) : u=v := left_cancel (h1.trans h2.symm)
  by_cases ha1:x+a=W
  · by_cases hb1:z+b=W
    · refine ⟨c,Or.inr (Or.inr rfl),?_,?_,third c⟩
      · intro h; exact hac (badx a c ha1 h.symm)
      · intro h; exact hbc (badz b c hb1 h.symm)
    · refine ⟨b,Or.inr (Or.inl rfl),?_,Ne.symm hb1,third b⟩
      intro h; exact hab (badx a b ha1 h.symm)
  · by_cases ha2:z+a=W
    · by_cases hb2:x+b=W
      · refine ⟨c,Or.inr (Or.inr rfl),?_,?_,third c⟩
        · intro h; exact hbc (badx b c hb2 h.symm)
        · intro h; exact hac (badz a c ha2 h.symm)
      · refine ⟨b,Or.inr (Or.inl rfl),Ne.symm hb2,?_,third b⟩
        intro h; exact hab (badz a b ha2 h.symm)
    · exact ⟨a,Or.inl rfl,Ne.symm ha1,Ne.symm ha2,third a⟩

-- Changing from the baseline pair (a,a+z1) to (a+z1,a+zi) adds zi;
-- changing to (a,a+zi) adds zi-z1.  These differences generate z1 too.
theorem pair_change_one (a z1 zi : A) :
    (a+z1)+(a+zi)=(a+(a+z1))+zi := by
  rw [← AG.assoc,AG.comm (a+z1) a]

theorem pair_change_two (a z1 zi : A) :
    a+(a+zi)=(a+(a+z1))+(zi+-z1) := by
  rw [AG.comm zi (-z1),AG.assoc,AG.assoc a z1 (-z1+zi),← AG.assoc z1 (-z1) zi,add_neg,zero_add]

theorem recovered_generator (z1 zi : A) :
    (zi+-z1)+z1=zi := by rw [AG.assoc,neg_add,add_zero]

theorem four_cycle_binary (a b : A) (h:a≠b) :
    let w0 := a+b
    let w1 := a+a
    let w2 := a+b
    let w3 := b+b
    w0≠w1 ∧ w1≠w2 ∧ w2≠w3 ∧ w3≠w0 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩
  · intro h';exact h (left_cancel h').symm
  · intro h';exact h (left_cancel h')
  · intro h';exact h (right_cancel h')
  · intro h';exact h (right_cancel h').symm

#print axioms triangle_extension
#print axioms pair_change_one
#print axioms pair_change_two
#print axioms recovered_generator
#print axioms four_cycle_binary
end PaletteTrianglePorts47
