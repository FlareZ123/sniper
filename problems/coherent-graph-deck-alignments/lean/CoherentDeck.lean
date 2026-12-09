import FiniteCount

namespace DeckCount

namespace Bij

theorem ext_fun {A B : Type} {e d : Bij A B} (h : e.toFun = d.toFun) : e = d := by
  have hinv : e.invFun = d.invFun := by
    funext y
    apply e.inj
    rw [e.right_inv, h, d.right_inv]
  cases e
  cases d
  simp_all
end Bij

abbrev Perm (n : Nat) := Bij (Fin n) (Fin n)
abbrev Matrix (n : Nat) := Fin n → Fin n → Bool
abbrev Cards (n : Nat) := Fin n → Matrix n
abbrev Align (n : Nat) := Fin n → Perm n
abbrev Mask (n : Nat) := Fin n → Fin n → Fin n → Bool

/-- Pullback by a permutation. As p runs over permutations this is exactly
    the conjugation orbit used in the original problem (with p inverted). -/
def relabel (p : Perm n) (A : Matrix n) : Matrix n := fun x y => A (p.toFun x) (p.toFun y)

def image (M : Mask n) (i : Fin n) : Matrix n := fun x y => M x y i

def profileOf (A : Cards n) (S : Align n) : Mask n := fun x y i => relabel (S i) (A i) x y

def countAt (M : Mask n) (x y : Fin n) : Nat := (List.finRange n).countP (M x y)

def Valid (M : Mask n) : Prop := ∀ x y, countAt M x y = 0 ∨ countAt M x y = n-2

def Profiles (n : Nat) := {M : Mask n // Valid M}
def Coherent (A : Cards n) := {S : Align n // Valid (profileOf A S)}
def Match (A B : Matrix n) := {p : Perm n // relabel p A = B}
def Aut (A : Matrix n) := Match A A

def Fiber (A : Cards n) (M : Profiles n) := (i : Fin n) → Match (A i) (image M.val i)
def Fiberwise (A : Cards n) := Sigma (Fiber A)

theorem recover_profile (A : Cards n) (M : Profiles n) (s : Fiber A M) :
    profileOf A (fun i => (s i).val) = M.val := by
  funext x y i
  exact congrFun (congrFun (s i).property x) y

theorem fiber_heq {A : Cards n} {M M' : Profiles n} (h : M = M')
    (s : Fiber A M) (t : Fiber A M') (hv : ∀ i, (s i).val = (t i).val) : HEq s t := by
  subst M'
  apply heq_of_eq
  funext i
  exact Subtype.ext (hv i)

/-- Exact, reversible decomposition by omission/occurrence profiles. -/
def coherentFiberwise (A : Cards n) : Bij (Coherent A) (Fiberwise A) where
  toFun s := ⟨⟨profileOf A s.val,s.property⟩,fun i => ⟨s.val i,rfl⟩⟩
  invFun x := ⟨fun i => (x.2 i).val,by rw [recover_profile]; exact x.1.property⟩
  left_inv s := Subtype.ext rfl
  right_inv x := by
    cases x with
    | mk M s =>
      have h : (⟨profileOf A (fun i => (s i).val),by rw [recover_profile]; exact M.property⟩ : Profiles n) = M :=
        Subtype.ext (recover_profile A M s)
      apply Sigma.ext h
      apply fiber_heq h
      intro i
      rfl

/-- One successful alignment is a reference point; every other is obtained
    by composing it with a unique automorphism of the original card. -/
def matchAut (A B : Matrix n) (r : Match A B) : Bij (Aut A) (Match A B) where
  toFun a := ⟨r.val.trans a.val,by
    funext x y
    have ha := congrFun (congrFun a.property (r.val.toFun x)) (r.val.toFun y)
    have hr := congrFun (congrFun r.property x) y
    exact ha.trans hr⟩
  invFun s := ⟨r.val.symm.trans s.val,by
    funext x y
    have hs := congrFun (congrFun s.property (r.val.invFun x)) (r.val.invFun y)
    have hr := congrFun (congrFun r.property (r.val.invFun x)) (r.val.invFun y)
    change A (r.val.toFun (r.val.invFun x)) (r.val.toFun (r.val.invFun y)) = _ at hr
    rw [r.val.right_inv,r.val.right_inv] at hr
    exact hs.trans hr.symm⟩
  left_inv a := by
    apply Subtype.ext
    apply Bij.ext_fun
    funext x
    change a.val.toFun (r.val.toFun (r.val.invFun x)) = _
    rw [r.val.right_inv]
  right_inv s := by
    apply Subtype.ext
    apply Bij.ext_fun
    funext x
    change s.val.toFun (r.val.invFun (r.val.toFun x)) = _
    rw [r.val.left_inv]

-- All finite types below are enumerated with proofs of no repetition and
-- completeness, not via a cardinality axiom or a computation oracle.
def funEnum (n : Nat) (e : Enum A) : Enum (Fin n → A) := Enum.pi n (fun _ => e)

def permData (n : Nat) := Sigma (fun _ : Fin n → Fin n => Fin n → Fin n)
def InvPair (x : permData n) : Prop := (∀ a, x.2 (x.1 a) = a) ∧ (∀ b, x.1 (x.2 b) = b)

def permDataBij (n : Nat) : Bij {x : permData n // InvPair x} (Perm n) where
  toFun x := ⟨x.val.1,x.val.2,x.property.1,x.property.2⟩
  invFun p := ⟨⟨p.toFun,p.invFun⟩,p.left_inv,p.right_inv⟩
  left_inv x := by cases x; rfl
  right_inv p := by cases p; rfl

noncomputable def permEnum (n : Nat) : Enum (Perm n) :=
  let e := funEnum n (Enum.fin n)
  ((e.sigma (fun _ => e)).sub InvPair).map (permDataBij n)

noncomputable def maskEnum (n : Nat) : Enum (Mask n) := funEnum n (funEnum n (funEnum n Enum.bool))
noncomputable def profilesEnum (n : Nat) : Enum (Profiles n) := (maskEnum n).sub Valid
noncomputable def coherentEnum (A : Cards n) : Enum (Coherent A) := (funEnum n (permEnum n)).sub (fun s => Valid (profileOf A s))
noncomputable def matchEnum (A B : Matrix n) : Enum (Match A B) := (permEnum n).sub (fun p => relabel p A = B)
noncomputable def autEnum (A : Matrix n) : Enum (Aut A) := matchEnum A A
noncomputable def fiberEnum (A : Cards n) (M : Profiles n) : Enum (Fiber A M) := Enum.pi n (fun i => matchEnum (A i) (image M.val i))

noncomputable def countCoherent (A : Cards n) : Nat := (coherentEnum A).size
noncomputable def matchCard (A B : Matrix n) : Nat := (matchEnum A B).size
noncomputable def automs (A : Matrix n) : Nat := (autEnum A).size
noncomputable def automProduct (A : Cards n) : Nat := ((List.finRange n).map (fun i => automs (A i))).prod
noncomputable def term (A : Cards n) (M : Profiles n) : Nat := ((List.finRange n).map (fun i => matchCard (A i) (image M.val i))).prod

theorem size_fiber (A : Cards n) (M : Profiles n) : (fiberEnum A M).size = term A M := by
  exact Enum.size_pi n _

/-- Sum over every valid occurrence mask, including infeasible ones (zero terms). -/
theorem count_formula (A : Cards n) : countCoherent A = ((profilesEnum n).elems.map (term A)).sum := by
  calc
    countCoherent A = ((profilesEnum n).sigma (fiberEnum A)).size :=
      Enum.bij_size _ _ (coherentFiberwise A)
    _ = _ := by simp [size_fiber]

def Feasible (A : Cards n) (M : Profiles n) : Prop := ∀ i, Nonempty (Match (A i) (image M.val i))

noncomputable def feasibleEnum (A : Cards n) : Enum {M : Profiles n // Feasible A M} := (profilesEnum n).sub (Feasible A)

noncomputable def feasibleCount (A : Cards n) : Nat := (feasibleEnum A).size

theorem enum_empty_size (e : Enum A) (h : ¬ Nonempty A) : e.size = 0 := by
  cases he : e.elems with
  | nil => simp [Enum.size,he]
  | cons a l => exact False.elim (h ⟨a⟩)

theorem term_feasible (A : Cards n) (M : Profiles n) (h : Feasible A M) :
    term A M = automProduct A := by
  unfold term automProduct
  congr 1
  apply List.map_inj_left.mpr
  intro i _
  obtain ⟨r⟩ := h i
  exact Enum.bij_size _ _ (matchAut (A i) (image M.val i) r).symm

theorem term_infeasible (A : Cards n) (M : Profiles n) (h : ¬ Feasible A M) :
    term A M = 0 := by
  rw [← size_fiber]
  apply enum_empty_size
  intro ⟨s⟩
  exact h (fun i => ⟨s i⟩)

/-- Count by a subtype list without relying on classical cardinal arithmetic. -/
theorem sum_subtype (e : Enum A) (P : A → Prop) (f : A → Nat) (k : Nat)
    (hyes : ∀ a, P a → f a = k) (hno : ∀ a, ¬ P a → f a = 0) :
    (e.elems.map f).sum = k * (e.sub P).size := by
  classical
  change (e.elems.map f).sum = k * (e.elems.filterMap (fun a => if h : P a then some (⟨a,h⟩ : {a // P a}) else none)).length
  induction e.elems with
  | nil => simp
  | cons a l ih =>
    by_cases h : P a
    · simp [h,hyes a h,ih,Nat.mul_add,Nat.add_comm]
    · simp [h,hno a h,ih]

/-- Every realizable profile contributes the same product of automorphism sizes. -/
theorem factored_formula (A : Cards n) : countCoherent A = automProduct A * feasibleCount A := by
  rw [count_formula]
  exact sum_subtype (profilesEnum n) (Feasible A) (term A) (automProduct A) (term_feasible A) (term_infeasible A)

theorem autom_divides (A : Cards n) : automProduct A ∣ countCoherent A :=
  ⟨feasibleCount A, factored_formula A⟩

/-- The three original structural/count/divisibility conclusions at all sizes.
    Valid means every entry sum is 0 or n-2. For n>=3 this is precisely
    the rational normalized adjacency coherence condition. -/
theorem main (n : Nat) (A : Cards n) :
    Nonempty (Bij (Coherent A) (Fiberwise A)) ∧
    countCoherent A = ((profilesEnum n).elems.map (term A)).sum ∧
    automProduct A ∣ countCoherent A :=
  ⟨⟨coherentFiberwise A⟩,count_formula A,autom_divides A⟩

#print axioms DeckCount.main
#print axioms DeckCount.factored_formula

end DeckCount
