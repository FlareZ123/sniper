import Lean
set_option maxHeartbeats 0
namespace MSTDFiberCeiling106

def defect (A : Int → Prop) (t d : Int) : Prop :=
  (A d ∨ A (d-t)) ∧ ¬A (-d) ∧ ¬A (t-d)

def endpoint (A : Int → Prop) (t x : Int) : Prop :=
  A x ∧ (defect A t x ∨ defect A t (x+t))

def single (A : Int → Prop) (t x : Int) : Prop :=
  A x ∧ ((defect A t x ∧ ¬A (x-t)) ∨
    (defect A t (x+t) ∧ ¬A (x+t)))

def double (A : Int → Prop) (t d : Int) : Prop :=
  defect A t d ∧ A d ∧ A (d-t)

def missing (A : Int → Prop) (z : Int) : Prop :=
  ∀ x y, A x → A y → x-y ≠ z

def cross (A : Int → Prop) (z x : Int) : Prop :=
  (A x ∧ A (z-x)) ∨ (A (-x) ∧ A (x-z))

def covered (A : Int → Prop) (t z : Int) : Prop :=
  ∃ x y, endpoint A t x ∧ A y ∧ (x+y=z ∨ x+y= -z)

def sharpCover (A : Int → Prop) (t z : Int) : Prop :=
  (∃ x y, single A t x ∧ A y ∧ (x+y=z ∨ x+y= -z)) ∨
  (∃ d e, double A t d ∧ double A t e ∧
    (d+e-t=z ∨ d+e-t= -z))

theorem missing_neg (A : Int → Prop) (z : Int) (hm : missing A z) :
    missing A (-z) := by
  intro x y hx hy h
  exact hm y x hy hx (by omega)

theorem step (A : Int → Prop) (t z x : Int) (hm : missing A z)
    (hc : cross A z x) (hn : ¬covered A t z) : cross A z (x-t) := by
  classical
  rcases hc with ⟨hx,hy⟩ | ⟨hx,hy⟩
  · have hn1 : ¬A (-x) := fun h => hm (z-x) (-x) hy h (by omega)
    have hn2 : ¬A (x-z) := fun h => hm x (x-z) hx h (by omega)
    have h1 : A (t-x) := by
      apply Classical.byContradiction
      intro h
      apply hn
      exact ⟨x,z-x,⟨hx,Or.inl ⟨Or.inl hx,hn1,h⟩⟩,hy,Or.inl (by omega)⟩
    have h2 : A (x-z-t) := by
      apply Classical.byContradiction
      intro h
      apply hn
      have hd : defect A t (z-x+t) := by
        unfold defect
        constructor
        · right; simpa only [show z-x+t-t=z-x by omega] using hy
        constructor
        · simpa only [show -(z-x+t)=x-z-t by omega] using h
        · simpa only [show t-(z-x+t)=x-z by omega] using hn2
      exact ⟨z-x,x,⟨hy,Or.inr hd⟩,hx,Or.inl (by omega)⟩
    right
    exact ⟨by simpa only [show -(x-t)=t-x by omega] using h1,
      by simpa only [show x-t-z=x-z-t by omega] using h2⟩
  · have hn1 : ¬A x := fun h => hm x (x-z) h hy (by omega)
    have hn2 : ¬A (z-x) := fun h => hm (z-x) (-x) h hx (by omega)
    have h1 : A (x-t) := by
      apply Classical.byContradiction
      intro h
      apply hn
      have hd : defect A t (-x+t) := by
        unfold defect
        constructor
        · right; simpa only [show -x+t-t= -x by omega] using hx
        constructor
        · simpa only [show -(-x+t)=x-t by omega] using h
        · simpa only [show t-(-x+t)=x by omega] using hn1
      exact ⟨-x,x-z,⟨hx,Or.inr hd⟩,hy,Or.inr (by omega)⟩
    have h2 : A (z-x+t) := by
      apply Classical.byContradiction
      intro h
      apply hn
      have hd : defect A t (x-z) := by
        refine ⟨Or.inl hy,?_,?_⟩
        · simpa only [show -(x-z)=z-x by omega] using hn2
        · simpa only [show t-(x-z)=z-x+t by omega] using h
      exact ⟨x-z,-x,⟨hy,Or.inl hd⟩,hx,Or.inr (by omega)⟩
    left
    exact ⟨h1,by simpa only [show z-(x-t)=z-x+t by omega] using h2⟩

theorem endpoint_cover (A : Int → Prop) (t z a : Int) (M : Nat)
    (ht : 0 < t) (hbound : ∀ x, A x → -(M:Int) ≤ x ∧ x ≤ M)
    (hm : missing A z) (ha : A a) (hb : A (z-a)) : covered A t z := by
  classical
  apply Classical.byContradiction
  intro hn
  let pos : Nat → Int := Nat.rec a (fun _ x => x-t)
  have hp : ∀ n, cross A z (pos n) := by
    intro n
    induction n with
    | zero => exact Or.inl ⟨ha,hb⟩
    | succ n ih => exact step A t z (pos n) hm ih hn
  have hpos : ∀ n : Nat, pos n ≤ a-(n:Int) := by
    intro n
    induction n with
    | zero => change a ≤ a-(0:Int); omega
    | succ n ih =>
      change pos n - t ≤ a - ((n+1:Nat):Int)
      omega
  let N := a.toNat + M + 1
  have hlow : pos N < -(M:Int) := by
    change pos (a.toNat+M+1) < -(M:Int)
    have h := hpos (a.toNat+M+1)
    omega
  rcases hp N with ⟨h,_⟩ | ⟨h,_⟩
  · have := (hbound _ h).1; omega
  · have := (hbound _ h).2; omega

theorem refine_endpoint (A : Int → Prop) (t z x y : Int)
    (hm : missing A z) (hx : endpoint A t x) (hy : A y) (hz : x+y=z) :
    sharpCover A t z := by
  classical
  have hyneg : ¬A (-y) := fun h => hm x (-y) hx.1 h (by omega)
  rcases hx with ⟨hx,hd | hd⟩
  · by_cases h : A (x-t)
    · have hnot : ¬A (-y-t) := fun q => hm (x-t) (-y-t) h q (by omega)
      have he : defect A t (y+t) := by
        refine ⟨Or.inr ?_,?_,?_⟩
        · simpa only [show y+t-t=y by omega] using hy
        · simpa only [show -(y+t)= -y-t by omega] using hnot
        · simpa only [show t-(y+t)= -y by omega] using hyneg
      by_cases hh : A (y+t)
      · right
        exact ⟨x,y+t,⟨hd,hx,h⟩,⟨he,hh,by simpa only [show y+t-t=y by omega] using hy⟩,Or.inl (by omega)⟩
      · left
        exact ⟨y,x,⟨hy,Or.inr ⟨he,hh⟩⟩,hx,Or.inl (by omega)⟩
    · left
      exact ⟨x,y,⟨hx,Or.inl ⟨hd,h⟩⟩,hy,Or.inl hz⟩
  · by_cases h : A (x+t)
    · have hnot : ¬A (t-y) := fun q => hm (x+t) (t-y) h q (by omega)
      have he : defect A t y := ⟨Or.inl hy,hyneg,hnot⟩
      by_cases hh : A (y-t)
      · right
        exact ⟨x+t,y,⟨hd,h,by simpa only [show x+t-t=x by omega] using hx⟩,⟨he,hy,hh⟩,Or.inl (by omega)⟩
      · left
        exact ⟨y,x,⟨hy,Or.inl ⟨he,hh⟩⟩,hx,Or.inl (by omega)⟩
    · left
      exact ⟨x,y,⟨hx,Or.inr ⟨hd,h⟩⟩,hy,Or.inl hz⟩

theorem sharp_cover (A : Int → Prop) (t z a : Int) (M : Nat)
    (ht : 0 < t) (hbound : ∀ x, A x → -(M:Int) ≤ x ∧ x ≤ M)
    (hm : missing A z) (ha : A a) (hb : A (z-a)) : sharpCover A t z := by
  rcases endpoint_cover A t z a M ht hbound hm ha hb with ⟨x,y,hx,hy,hz | hz⟩
  · exact refine_endpoint A t z x y hm hx hy hz
  · have hh := refine_endpoint A t (-z) x y (missing_neg A z hm) hx hy hz
    rcases hh with ⟨p,q,hp,hq,h | h⟩ | ⟨d,e,hd,he,h | h⟩
    · exact Or.inl ⟨p,q,hp,hq,Or.inr h⟩
    · exact Or.inl ⟨p,q,hp,hq,Or.inl (by omega)⟩
    · exact Or.inr ⟨d,e,hd,he,Or.inr h⟩
    · exact Or.inr ⟨d,e,hd,he,Or.inl (by omega)⟩

theorem defect_count (s b e : Nat) (hb : b=0 ∨ b+1≤e) :
    2*s*e+b*(b+1) ≤ (2*s+b)*e := by
  rcases hb with h | h
  · simp [h]
  · rw [Nat.add_mul]
    exact Nat.add_le_add_left (Nat.mul_le_mul_left b h) _

theorem fiber_budget (e u r1 r2 v : Nat) (hu : 0<u)
    (hcap : 2*u ≤ e*(e+1)) (hsmall : r2*u ≤ e*v)
    (hbudget : 2*e*r1+v < u) : r2+3*r1 < e := by
  have he : 0 < e := by
    apply Classical.byContradiction
    intro h
    have hzero : e=0 := by omega
    simp [hzero] at hcap
    omega
  by_cases he3 : 3≤e
  · have h : 3*(e+1) ≤ 4*e := by omega
    have h' := Nat.mul_le_mul_left e h
    have h'' : 3*(e*(e+1)) ≤ 4*(e*e) := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'
    have h3 : 3*u ≤ 2*e*e := by
      have hcap' := Nat.mul_le_mul_left 3 hcap
      have h6 : 6*u ≤ 4*(e*e) := by
        calc
          6*u = 3*(2*u) := by omega
          _ ≤ 3*(e*(e+1)) := hcap'
          _ ≤ 4*(e*e) := h''
      rw [Nat.mul_assoc]
      omega
    have hlt : (3*r1+r2)*u < e*u := calc
      (3*r1+r2)*u = (3*u)*r1+r2*u := by rw [Nat.add_mul]; ac_rfl
      _ ≤ (2*e*e)*r1+e*v := Nat.add_le_add (Nat.mul_le_mul_right r1 h3) hsmall
      _ = e*(2*e*r1+v) := by rw [Nat.mul_add]; ac_rfl
      _ < e*u := Nat.mul_lt_mul_of_pos_left hbudget he
    have := Nat.lt_of_mul_lt_mul_right hlt
    omega
  · have hr1 : r1=0 := by
      rcases (show e=1 ∨ e=2 by omega) with h | h
      · simp [h] at hcap hbudget; omega
      · simp [h] at hcap hbudget; omega
    have hlt : r2*u < e*u := Nat.lt_of_le_of_lt hsmall
      (Nat.mul_lt_mul_of_pos_left (show v<u by omega) he)
    have := Nat.lt_of_mul_lt_mul_right hlt
    omega

theorem cardinality_ceiling (m e r1 r2 r3 k : Nat)
    (hm : e ≤ m) (hbudget : r2+3*r1<e)
    (hk : m+2*r1+4*r2+6*r3≤k) : 5*(r1+r2+r3)+1≤k := by omega

#print axioms step
#print axioms endpoint_cover
#print axioms refine_endpoint
#print axioms sharp_cover
#print axioms defect_count
#print axioms fiber_budget
#print axioms cardinality_ceiling
end MSTDFiberCeiling106
