import Std
namespace DistanceLayers47
variable {V : Type}

/-- Weak arrows have cost zero, selected reverse strict arrows cost one. -/
inductive Path (W B : V → V → Prop) (r : V) : V → Nat → Prop where
  | start : Path W B r r 0
  | weak {x y : V} {k : Nat} : Path W B r x k → W x y → Path W B r y k
  | back {x y : V} {k : Nat} : Path W B r x k → B x y → Path W B r y (k+1)

abbrev Refl (W : V → V → Prop) := ∀ x, W x x
abbrev Trans (W : V → V → Prop) := ∀ x y z, W x y → W y z → W x z

def MinLevel (W : V → V → Prop) (lev : V → Nat) (x : V) : Prop :=
  ∀ y, W y x → lev y = lev x → y = x

def MinBelow (W : V → V → Prop) (lev : V → Nat) : Prop :=
  ∀ x, ∃ u, W u x ∧ lev u = lev x ∧ MinLevel W lev u

def ExactDistance (W B : V → V → Prop) (r : V) (lev : V → Nat) : Prop :=
  ∀ x, Path W B r x (lev x) ∧ ∀ k, Path W B r x k → lev x ≤ k

def LocalRules (W B : V → V → Prop) (r : V) (lev : V → Nat) : Prop :=
  lev r = 0 ∧
  (∀ x y, W x y → lev y ≤ lev x) ∧
  (∀ x y, B x y → lev y ≤ lev x+1) ∧
  (∀ x, lev x = 0 ↔ W r x) ∧
  (∀ x, 0 < lev x → MinLevel W lev x → ∃ y, B y x ∧ lev y+1 = lev x)

theorem path_bound {W B : V → V → Prop} {r : V} {lev : V → Nat}
    (hr : lev r = 0) (hw : ∀ x y, W x y → lev y ≤ lev x)
    (hb : ∀ x y, B x y → lev y ≤ lev x+1) {x : V} {k : Nat}
    (p : Path W B r x k) : lev x ≤ k := by
  induction p with
  | start => omega
  | weak p h ih => exact Nat.le_trans (hw _ _ h) ih
  | back p h ih => have h1 := hb _ _ h; omega

theorem zero_path {W B : V → V → Prop} {r x : V} {k : Nat}
    (wr : Refl W) (wt : Trans W) (p : Path W B r x k) (hk : k=0) : W r x := by
  induction p with
  | start => exact wr _
  | weak p h ih => exact wt _ _ _ (ih hk) h
  | back p h ih => omega

theorem last_back {W B : V → V → Prop} {r x : V} {k : Nat}
    (wr : Refl W) (wt : Trans W) (p : Path W B r x k) (hk : k>0) :
    ∃ u v j, Path W B r v j ∧ B v u ∧ W u x ∧ j+1=k := by
  induction p with
  | start => omega
  | @weak a b l p h ih =>
    obtain ⟨u,v,j,hp,hb,hw,hj⟩ := ih hk
    exact ⟨u,v,j,hp,hb,wt _ _ _ hw h,hj⟩
  | @back a b l p h ih => exact ⟨b,a,l,p,h,wr _,rfl⟩

theorem exact_implies_local {W B : V → V → Prop} {r : V} {lev : V → Nat}
    (wr : Refl W) (wt : Trans W) (h : ExactDistance W B r lev) :
    LocalRules W B r lev := by
  have hr : lev r=0 := Nat.eq_zero_of_le_zero ((h r).2 0 Path.start)
  have hw : ∀ x y, W x y → lev y ≤ lev x := by
    intro x y he
    exact (h y).2 _ (Path.weak (h x).1 he)
  have hb : ∀ x y, B x y → lev y ≤ lev x+1 := by
    intro x y he
    exact (h y).2 _ (Path.back (h x).1 he)
  refine ⟨hr,hw,hb,?_,?_⟩
  · intro x
    constructor
    · intro hx
      exact zero_path wr wt (h x).1 hx
    · intro hx
      exact Nat.eq_zero_of_le_zero ((h x).2 0 (Path.weak Path.start hx))
  · intro x hx hm
    obtain ⟨u,v,j,hp,hvu,hux,hj⟩ := last_back wr wt (h x).1 hx
    have hv := (h v).2 j hp
    have hu := hb v u hvu
    have hxle := hw u x hux
    have he : lev u=lev x := by omega
    have hv' : lev v+1=lev x := by omega
    have hux' : u=x := hm u hux he
    exact ⟨v,hux' ▸ hvu,hv'⟩

theorem local_implies_exact {W B : V → V → Prop} {r : V} {lev : V → Nat}
    (mb : MinBelow W lev) (h : LocalRules W B r lev) : ExactDistance W B r lev := by
  obtain ⟨hr,hw,hb,h0,hmin⟩ := h
  have build : ∀ k x, lev x=k → Path W B r x k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro x hx
      by_cases hz : k=0
      · have hx0 : lev x=0 := hx.trans hz
        rw [hz]
        exact Path.weak Path.start ((h0 x).1 hx0)
      · obtain ⟨u,hux,hu,hmu⟩ := mb x
        have huPos : 0<lev u := by omega
        obtain ⟨v,hvu,hv⟩ := hmin u huPos hmu
        have hvlt : lev v<k := by omega
        have pv := ih (lev v) hvlt v rfl
        have pu := Path.back pv hvu
        have px := Path.weak pu hux
        have hh : lev v+1=k := by omega
        simpa [hh] using px
  intro x
  exact ⟨build (lev x) x rfl, fun _ p => path_bound hr hw hb p⟩

theorem distance_characterization {W B : V → V → Prop} {r : V} {lev : V → Nat}
    (wr : Refl W) (wt : Trans W) (mb : MinBelow W lev) :
    ExactDistance W B r lev ↔ LocalRules W B r lev :=
  ⟨exact_implies_local wr wt,local_implies_exact mb⟩

/-- Signed sum over all subsets of a list of independent choices. -/
def ie {α : Type} : List α → (List α → Int) → Int
  | [], f => f []
  | a::as, f => ie as f - ie as (fun s => f (a::s))

theorem ie_const {α : Type} (l : List α) (c : Int) :
    ie l (fun _ => c) = if l.isEmpty then c else 0 := by
  cases l with
  | nil => rfl
  | cons a as => simp [ie]

theorem ie_nonempty {α : Type} (l : List α) :
    ie l (fun s => if s.isEmpty then 0 else 1) = if l.isEmpty then 0 else -1 := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    simp only [ie, List.isEmpty_cons, Bool.false_eq_true, ite_false]
    rw [ih,ie_const]
    cases as <;> simp

#print axioms path_bound
#print axioms zero_path
#print axioms last_back
#print axioms exact_implies_local
#print axioms local_implies_exact
#print axioms distance_characterization
#print axioms ie_const
#print axioms ie_nonempty
end DistanceLayers47
