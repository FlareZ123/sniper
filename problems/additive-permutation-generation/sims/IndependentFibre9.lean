import Std

namespace IndependentFibre9
abbrev C := Fin 3
abbrev Vec := C → Int

def InI (r : Nat) (x : Int) : Prop := -(r : Int) ≤ x ∧ x ≤ r

def BijOn (A B : Int → Prop) (f : Int → Int) : Prop :=
  (∀ x, A x → B (f x)) ∧
  (∀ x y, A x → A y → f x = f y → x = y) ∧
  (∀ y, B y → ∃ x, A x ∧ f x = y)

def Additive (r : Nat) (p : Int → Int) : Prop :=
  BijOn (InI r) (InI r) p ∧ BijOn (InI r) (InI r) (fun x => x+p x)

def SumZero (v : Vec) : Prop := v 0+v 1+v 2=0

def LiteralMatch (r : Nat) (H : Vec → Prop) : Prop :=
  (∀ v, H v → SumZero v ∧ ∀ h, InI r (v h)) ∧
  (∀ h v w, H v → H w → v h=w h → v=w) ∧
  (∀ h x, InI r x → ∃ v, H v ∧ v h=x)

def row (p : Int → Int) (x : Int) (h : C) : Int :=
  if h=0 then x else if h=1 then p x else -(x+p x)

theorem fin3_cases : ∀ h : C, h=0 ∨ h=1 ∨ h=2 := by decide

theorem additive_to_literal (r : Nat) (p : Int → Int) (hp : Additive r p) :
    LiteralMatch r (fun v => ∃ x, InI r x ∧ v=row p x) := by
  rcases hp with ⟨⟨hpin,hpi,hps⟩,⟨hsin,hsi,hss⟩⟩
  constructor
  · rintro v ⟨x,hx,rfl⟩
    constructor
    · simp [SumZero,row]; omega
    · intro h
      rcases fin3_cases h with rfl|rfl|rfl
      · simpa [row] using hx
      · simpa [row] using hpin x hx
      · have hh := hsin x hx
        simp [row, InI] at *; omega
  constructor
  · rintro h v w ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩ he
    have hxy : x=y := by
      rcases fin3_cases h with rfl|rfl|rfl
      · simpa [row] using he
      · exact hpi x y hx hy (by simpa [row] using he)
      · apply hsi x y hx hy
        simp [row] at he; omega
    subst y; rfl
  · intro h a ha
    rcases fin3_cases h with rfl|rfl|rfl
    · exact ⟨row p a,⟨a,ha,rfl⟩,by simp [row]⟩
    · obtain ⟨x,hx,hx'⟩ := hps a ha
      exact ⟨row p x,⟨x,hx,rfl⟩,by simpa [row] using hx'⟩
    · have hneg : InI r (-a) := by unfold InI at *; omega
      obtain ⟨x,hx,hx'⟩ := hss (-a) hneg
      exact ⟨row p x,⟨x,hx,rfl⟩,by simp [row,hx']⟩

-- Conversely the literal match determines an additive permutation (no residues).
-- The value outside the interval is immaterial.
theorem literal_to_additive (r : Nat) (H : Vec → Prop)
    (hH : LiteralMatch r H) :
    ∃ p, Additive r p ∧ ∀ v, H v ↔ ∃ x, InI r x ∧ v=row p x := by
  classical
  rcases hH with ⟨hin, huniq, hsurj⟩
  let V : Int → Vec := fun x => if hx : InI r x then Classical.choose (hsurj 0 x hx) else fun _ => 0
  have HV : ∀ x, InI r x → H (V x) ∧ V x 0=x := by
    intro x hx
    simpa [V,hx] using Classical.choose_spec (hsurj 0 x hx)
  let p : Int → Int := fun x => V x 1
  have hsum : ∀ x, InI r x → x+p x= -V x 2 := by
    intro x hx
    have hh := (hin (V x) (HV x hx).1).1
    have h0 := (HV x hx).2
    unfold SumZero at hh
    dsimp [p]; omega
  have hrow : ∀ x, InI r x → V x=row p x := by
    intro x hx
    funext h
    rcases fin3_cases h with rfl|rfl|rfl
    · simpa [row] using (HV x hx).2
    · simp [row,p]
    · simp [row, hsum x hx]
  refine ⟨p,?_,?_⟩
  · constructor
    · refine ⟨?_,?_,?_⟩
      · intro x hx; exact (hin (V x) (HV x hx).1).2 1
      · intro x y hx hy hxy
        have he : V x=V y := huniq 1 _ _ (HV x hx).1 (HV y hy).1 hxy
        rw [←(HV x hx).2,←(HV y hy).2,he]
      · intro y hy
        obtain ⟨v,hv,he⟩ := hsurj 1 y hy
        have hx := (hin v hv).2 0
        have hve : V (v 0)=v := huniq 0 _ _ (HV (v 0) hx).1 hv (HV (v 0) hx).2
        exact ⟨v 0,hx,by simpa [p,hve] using he⟩
    · refine ⟨?_,?_,?_⟩
      · intro x hx
        have hh := (hin (V x) (HV x hx).1).2 2
        change InI r (x+p x)
        rw [hsum x hx]; unfold InI at *; omega
      · intro x y hx hy hxy
        have he : V x 2=V y 2 := by
          change x+p x=y+p y at hxy
          rw [hsum x hx,hsum y hy] at hxy; omega
        have hve := huniq 2 _ _ (HV x hx).1 (HV y hy).1 he
        rw [←(HV x hx).2,←(HV y hy).2,hve]
      · intro y hy
        have hn : InI r (-y) := by unfold InI at *; omega
        obtain ⟨v,hv,he⟩ := hsurj 2 (-y) hn
        have hx := (hin v hv).2 0
        have hve : V (v 0)=v := huniq 0 _ _ (HV (v 0) hx).1 hv (HV (v 0) hx).2
        exact ⟨v 0,hx,by dsimp; rw [hsum (v 0) hx,hve,he]; omega⟩
  · intro v; constructor
    · intro hv
      have hx := (hin v hv).2 0
      have he := huniq 0 _ _ (HV (v 0) hx).1 hv (HV (v 0) hx).2
      exact ⟨v 0,hx,he.symm.trans (hrow (v 0) hx)⟩
    · rintro ⟨x,hx,rfl⟩
      rw [←hrow x hx]; exact (HV x hx).1

-- Global family switching, not just one group's local coverage.
-- An arbitrary old baseline is a family of rows indexed by keys.
-- A distinct global group/slot/parameter key marks each removed row.
variable {K G T : Type}
abbrev Params (T : Type) := C → T

def switched (B : K → Vec) (key : G → C → T → K) (g : G) (i : C) (t : Params T) (h : C) : Int :=
  B (key g (i+h) (t (i+h))) h

def Removed (key : G → C → T → K) (A : G → C → T → Prop) (k : K) : Prop :=
  ∃ g j a, A g j a ∧ key g j a=k

def Fibre (H : G → C → Params T → Prop) (A : G → C → T → Prop) : Prop :=
  (∀ g i j a, (∃ t, H g i t ∧ t j=a) ↔ A g j a) ∧
  (∀ g i j t u, H g i t → H g i u → t j=u j → t=u)

def Output (B : K → Vec) (key : G → C → T → K)
    (A : G → C → T → Prop) (H : G → C → Params T → Prop) (v : Vec) : Prop :=
  (∃ k, ¬Removed key A k ∧ B k=v) ∨ ∃ g i t, H g i t ∧ switched B key g i t=v

theorem cyclic_cancel : ∀ i j h : C, i+h=j+h → i=j := by decide
theorem cyclic_right : ∀ h j : C, ∃ i : C, i+h=j := by decide
theorem cyclic_left : ∀ i j : C, ∃ h : C, i+h=j := by decide
theorem cyclic0 : ∀ i : C, i+0=i := by decide
theorem cyclic01 : ∀ i : C, i+0≠i+1 := by decide

-- A key map is injective jointly in all three inputs, not merely within one group.
def KeyInj (key : G → C → T → K) : Prop :=
  ∀ g g' j j' a a', key g j a=key g' j' a' → g=g' ∧ j=j' ∧ a=a'

def BaseBij (r : Nat) (B : K → Vec) : Prop :=
  (∀ k, SumZero (B k) ∧ ∀ h, InI r (B k h)) ∧
  (∀ h, Function.Injective (fun k => B k h)) ∧
  (∀ h x, InI r x → ∃ k, B k h=x)

theorem global_literal (r : Nat) (B : K → Vec) (key : G → C → T → K)
    (A : G → C → T → Prop) (H : G → C → Params T → Prop)
    (hB : BaseBij r B) (hkey : KeyInj key) (hF : Fibre H A)
    (hz : ∀ g i t, H g i t → SumZero (switched B key g i t)) :
    LiteralMatch r (Output B key A H) := by
  rcases hB with ⟨hin,hi,hs⟩
  rcases hF with ⟨hc,hm⟩
  constructor
  · intro v hv
    rcases hv with ⟨k,hn,rfl⟩|⟨g,i,t,ht,rfl⟩
    · exact hin k
    · exact ⟨hz g i t ht,fun h => (hin (key g (i+h) (t (i+h)))).2 h⟩
  constructor
  · intro h v w hv hw he
    rcases hv with ⟨k,hk,rfl⟩|⟨g,i,t,ht,rfl⟩ <;>
      rcases hw with ⟨l,hl,rfl⟩|⟨g',j,u,hu,rfl⟩
    · have hh := hi h he; subst l; rfl
    · have hh := hi h he
      exact False.elim (hk ⟨g',j+h,u (j+h),(hc g' j (j+h) (u (j+h))).mp ⟨u,hu,rfl⟩,hh.symm⟩)
    · have hh := hi h he
      exact False.elim (hl ⟨g,i+h,t (i+h),(hc g i (i+h) (t (i+h))).mp ⟨t,ht,rfl⟩,hh⟩)
    · have ⟨hg,hj,ha⟩ := hkey _ _ _ _ _ _ (hi h he)
      subst g'
      have hij := cyclic_cancel i j h hj
      subst j
      have htu := hm g i (i+h) t u ht hu ha
      subst u; rfl
  · intro h x hx
    obtain ⟨k,hk⟩ := hs h x hx
    classical
    by_cases hr : Removed key A k
    · obtain ⟨g,j,a,ha,he⟩ := hr
      obtain ⟨i,hi'⟩ := cyclic_right h j
      obtain ⟨t,ht,hte⟩ := (hc g i j a).mpr ha
      refine ⟨switched B key g i t,Or.inr ⟨g,i,t,ht,rfl⟩,?_⟩
      simpa [switched,hi',hte,he] using hk
    · exact ⟨B k,Or.inl ⟨k,hr,rfl⟩,hk⟩

theorem global_recover (B : K → Vec) (key : G → C → T → K)
    (A : G → C → T → Prop) (H H' : G → C → Params T → Prop)
    (hi : ∀ h, Function.Injective (fun k => B k h)) (hkey : KeyInj key)
    (he : ∀ v, Output B key A H v ↔ Output B key A H' v) :
    ∀ g i t, H g i t ↔ H' g i t := by
  have oneWay : ∀ (P Q : G → C → Params T → Prop),
      (∀ v, Output B key A P v → Output B key A Q v) →
      ∀ g i t, P g i t → Q g i t := by
    intro P Q him g i t ht
    have hv : Output B key A Q (switched B key g i t) := him _ (Or.inr ⟨g,i,t,ht,rfl⟩)
    rcases hv with ⟨k,hk,eq⟩|⟨g',j,u,hu,eq⟩
    · have h0 : key g (i+0) (t (i+0))=k := (hi 0 (congrFun eq 0)).symm
      have h1 : key g (i+1) (t (i+1))=k := (hi 1 (congrFun eq 1)).symm
      have hs := (hkey _ _ _ _ _ _ (h0.trans h1.symm)).2.1
      exact False.elim (cyclic01 i hs)
    · have hh : ∀ h : C, key g' (j+h) (u (j+h))=key g (i+h) (t (i+h)) :=
        fun h => hi h (congrFun eq h)
      have hgg := (hkey _ _ _ _ _ _ (hh 0)).1
      have hji := cyclic_cancel j i 0 (hkey _ _ _ _ _ _ (hh 0)).2.1
      subst g'; subst j
      have hut : u=t := by
        funext a
        obtain ⟨h,hh'⟩ := cyclic_left i a
        simpa [hh'] using (hkey _ _ _ _ _ _ (hh h)).2.2
      subst u; exact hu
  intro g i t
  exact ⟨oneWay H H' (fun v => (he v).mp) g i t,oneWay H' H (fun v => (he v).mpr) g i t⟩

-- The parameter type T can be the finite centered interval, so this
-- joint injectivity hypothesis does not demand infinitely many old keys.
theorem concrete_key {E : Type} (rot : C → G → E)
    (hr : ∀ j, Function.Injective (rot j)) :
    KeyInj (fun g j (a : T) => (j,rot j g,a)) := by
  intro g g' j j' a a' he
  have hj : j=j' := congrArg Prod.fst he
  subst j'
  exact ⟨hr j (congrArg (fun x : C × E × T => x.2.1) he),rfl,
    congrArg (fun x : C × E × T => x.2.2) he⟩

theorem global_additive (r : Nat) (B : K → Vec) (key : G → C → T → K)
    (A : G → C → T → Prop) (H : G → C → Params T → Prop)
    (hB : BaseBij r B) (hkey : KeyInj key) (hF : Fibre H A)
    (hz : ∀ g i t, H g i t → SumZero (switched B key g i t)) :
    ∃ p, Additive r p ∧ ∀ v, Output B key A H v ↔ ∃ x, InI r x ∧ v=row p x :=
  literal_to_additive r _ (global_literal r B key A H hB hkey hF hz)

-- Concrete outer and inner affine terms of the manuscript's switched row.
def outer (i h : C) : Int :=
  if i+h=0 then -1 else if i+h=1 then 0 else 1

def slope (h : C) : Int := if h=2 then -2 else 1

theorem outer_sum : ∀ i : C, outer (i+0) 0+outer (i+1) 1+outer (i+2) 2=0 := by decide
theorem inner_cancel : ∀ i h : C, h-(i+h) = -i := by decide

theorem times_sum (d a b c : Int) (hz : a+b+c=0) : d*a+d*b+d*c=0 := by
  rw [←Int.mul_add,←Int.mul_add,hz,Int.mul_zero]

theorem switched_affine_zero (N q : Int) (g t : Vec) (i : C)
    (hg : SumZero g) (ht : SumZero t) :
    SumZero (fun h => N*outer (i+h) h+q*g h+slope (h-(i+h))*t (i+h)) := by
  have h1 := times_sum N _ _ _ (outer_sum i)
  have h2 := times_sum q _ _ _ hg
  have h3 : t (i+0)+t (i+1)+t (i+2)=0 := by
    unfold SumZero at ht
    rcases fin3_cases i with rfl|rfl|rfl
    · change t 0+t 1+t 2=0; exact ht
    · change t 1+t 2+t 0=0; omega
    · change t 2+t 0+t 1=0; omega
  have h4 := times_sum (slope (-i)) _ _ _ h3
  unfold SumZero
  simp only [inner_cancel]
  omega

#print axioms switched_affine_zero
#print axioms concrete_key
#print axioms global_additive
#print axioms additive_to_literal
#print axioms literal_to_additive
#print axioms global_literal
#print axioms global_recover
end IndependentFibre9
