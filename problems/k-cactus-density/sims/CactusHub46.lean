import Std

/-! Exact finite decoding for the counted Ramsey path-packing argument.
A deterministic tree generates a path at each stage injectively from a local
choice. Selected outputs, together with the unselected choices, recover the
entire generation leaf. Ramsey, graph paths and leaf cardinalities are analytic. -/
namespace CactusHub46

variable {A B : Type}

/-- Observable selected outputs; pre-dependent emission allows the current
path family to depend on all preceding paths. -/
def selected (emit : List A → A → B) (pre : List A) : List Bool → List A → List B
  | m::ms, a::as =>
    if m then emit pre a :: selected emit (pre ++ [a]) ms as
    else selected emit (pre ++ [a]) ms as
  | _, _ => []

/-- Marked unselected choices. Their length is the number of false marks. -/
def discarded : List Bool → List A → List A
  | m::ms, a::as => if m then discarded ms as else a :: discarded ms as
  | _, _ => []

theorem discarded_length (ms : List Bool) (as : List A) (hl : as.length = ms.length) :
    (discarded ms as).length = (ms.filter (fun m => !m)).length := by
  induction ms generalizing as with
  | nil => simp [discarded]
  | cons m ms ih =>
    cases as with
    | nil => simp at hl
    | cons a as =>
      have hlen : as.length = ms.length := by simpa using hl
      cases m <;> simp [discarded, ih as hlen]

/-- Literal injection used to bound the fiber of the selected-output map:
fixing selected paths and all discarded local choices determines the leaf. -/
theorem leaf_decode (emit : List A → A → B)
    (hinj : ∀ p : List A, Function.Injective (emit p))
    (ms : List Bool) (as bs p : List A)
    (ha : as.length = ms.length) (hb : bs.length = ms.length)
    (hs : selected emit p ms as = selected emit p ms bs)
    (hf : discarded ms as = discarded ms bs) : as = bs := by
  induction ms generalizing as bs p with
  | nil =>
    simp at ha hb
    simp [ha,hb]
  | cons m ms ih =>
    cases as with
    | nil => simp at ha
    | cons a as =>
      cases bs with
      | nil => simp at hb
      | cons b bs =>
        have ha' : as.length = ms.length := by simpa using ha
        have hb' : bs.length = ms.length := by simpa using hb
        cases m with
        | false =>
          simp only [discarded, Bool.false_eq_true, ite_false, List.cons.injEq] at hf
          obtain ⟨hab,hf'⟩ := hf
          subst b
          simp only [selected, Bool.false_eq_true, ite_false] at hs
          exact congrArg (List.cons a) (ih as bs (p ++ [a]) ha' hb' hs hf')
        | true =>
          simp only [selected, ite_true, List.cons.injEq] at hs
          obtain ⟨he,hs'⟩ := hs
          have hab : a=b := hinj p he
          subst b
          simp only [discarded, ite_true] at hf
          exact congrArg (List.cons a) (ih as bs (p ++ [a]) ha' hb' hs' hf)

/-- The selected sequence together with the discarded choices is injective
on words of prescribed length. -/
theorem leaf_record_injective (emit : List A → A → B)
    (hinj : ∀ p : List A, Function.Injective (emit p)) (ms : List Bool) :
    Function.Injective (fun w : {xs : List A // xs.length = ms.length} =>
      (selected emit [] ms w.val, discarded ms w.val)) := by
  intro a b h
  apply Subtype.ext
  exact leaf_decode emit hinj ms a.val b.val [] a.property b.property
    (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Algebra for the overlap bound: total degree of the closed neighborhood
is at least the sum of common-neighborhood sizes. Low-degree neighbors have
bounded contribution. This is the exact scalar step after double counting. -/
theorem hub_mass_bound (lower total high low : Nat)
    (h1 : lower ≤ total) (h2 : total = high+low) : lower-low ≤ high := by
  omega

#print axioms discarded_length
#print axioms leaf_decode
#print axioms leaf_record_injective
#print axioms hub_mass_bound
end CactusHub46
