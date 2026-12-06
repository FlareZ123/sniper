import Std

namespace FixedFibre55
abbrev Slot := Fin 3
abbrev Params := Slot → Int
abbrev Key := Slot × Int

-- All cyclic donor indices are in Fin 3.
theorem donor_cancel : ∀ i j h : Slot, i+h=j+h → i=j := by decide
theorem donor_right_surj : ∀ h j : Slot, ∃ i : Slot, i+h=j := by decide
theorem donor_left_surj : ∀ i j : Slot, ∃ h : Slot, i+h=j := by decide
theorem donor_zero : ∀ i : Slot, i+0=i := by decide
theorem donor_one_ne : ∀ i : Slot, i+1≠i := by decide

def out (B : Slot → Key → Int) (i : Slot) (t : Params) (h : Slot) : Int :=
  B h (i+h, t (i+h))

-- Every family H_i has the same three projections A_j.
def Common (H : Slot → Params → Prop) (A : Slot → Int → Prop) : Prop :=
  ∀ i j a, (∃ t, H i t ∧ t j=a) ↔ A j a

-- Each H_i is an actual partial matching: any coordinate identifies a tuple.
def Matching (H : Slot → Params → Prop) : Prop :=
  ∀ i j t u, H i t → H i u → t j=u j → t=u

-- Each coordinate of all new rows covers exactly the removed old labels.
theorem cover (B : Slot → Key → Int) (H : Slot → Params → Prop)
    (A : Slot → Int → Prop) (hc : Common H A) (h : Slot) (x : Int) :
    (∃ i t, H i t ∧ out B i t h=x) ↔
    (∃ j a, A j a ∧ B h (j,a)=x) := by
  constructor
  · rintro ⟨i,t,ht,hx⟩
    exact ⟨i+h,t (i+h),(hc i (i+h) (t (i+h))).mp ⟨t,ht,rfl⟩,hx⟩
  · rintro ⟨j,a,ha,hx⟩
    obtain ⟨i,hi⟩ := donor_right_surj h j
    obtain ⟨t,ht,he⟩ := (hc i j a).mpr ha
    exact ⟨i,t,ht,by simp [out,hi,he,hx]⟩

-- Covering is one-to-one, not merely set equality.
theorem coordinate_unique (B : Slot → Key → Int)
    (bi : ∀ h, Function.Injective (B h)) (H : Slot → Params → Prop)
    (hm : Matching H) (h i j : Slot) (t u : Params)
    (ht : H i t) (hu : H j u) (he : out B i t h = out B j u h) :
    i=j ∧ t=u := by
  have hk := bi h he
  have hs : i+h=j+h := congrArg Prod.fst hk
  have hij := donor_cancel i j h hs
  subst j
  exact ⟨rfl,hm i (i+h) t u ht hu (congrArg Prod.snd hk)⟩

-- The entire output row identifies the family and the ordered input tuple,
-- even without assuming that either input tuple belongs to a matching.
theorem row_recovery (B : Slot → Key → Int)
    (bi : ∀ h, Function.Injective (B h)) (i j : Slot) (t u : Params)
    (he : out B i t = out B j u) : i=j ∧ t=u := by
  have hk : ∀ h : Slot, (i+h,t (i+h))=(j+h,u (j+h)) :=
    fun h => bi h (congrFun he h)
  have hij : i=j := donor_cancel i j 0 (congrArg Prod.fst (hk 0))
  subst j
  refine ⟨rfl,?_⟩
  funext k
  obtain ⟨h,hh⟩ := donor_left_surj i k
  have hv := congrArg Prod.snd (hk h)
  simpa [hh] using hv

-- A switched row cannot be an unchanged baseline row, since its donors
-- have distinct outer slots in coordinates zero and one.
theorem distinguish (B : Slot → Key → Int)
    (bi : ∀ h, Function.Injective (B h)) (i j : Slot) (t : Params) (a : Int) :
    out B i t ≠ (fun h => B h (j,a)) := by
  intro he
  have hk : ∀ h : Slot, (i+h,t (i+h))=(j,a) :=
    fun h => bi h (congrFun he h)
  have h0 : i=j := by simpa [donor_zero] using congrArg Prod.fst (hk 0)
  have h1 : i+1=j := congrArg Prod.fst (hk 1)
  exact donor_one_ne i (h1.trans h0.symm)

-- All three donors use the same fine slope; their centers sum to zero.
theorem affine_zero (a b c d t u v : Int) (h₁ : a+b+c=0) (h₂ : t+u+v=0) :
    (a+d*t)+(b+d*u)+(c+d*v)=0 := by
  have h : d*(t+u+v)=0 := by rw [h₂,Int.mul_zero]
  rw [Int.mul_add,Int.mul_add] at h
  omega

#print axioms donor_cancel
#print axioms donor_right_surj
#print axioms donor_left_surj
#print axioms cover
#print axioms coordinate_unique
#print axioms row_recovery
#print axioms distinguish
#print axioms affine_zero
end FixedFibre55
