import Std

/-! Independent analytic replacement for the finite two-pin residue census.
The normalized contributions are HALF-spins, summed in Z before reduction mod 4.
An odd 2+2 reserve or a mixed signed pair is O; an even 2+2 reserve is E;
two positive (respectively negative) direct pairs are P (respectively N).
Graph-to-reserve compression and large-port independent toggles are proved in
 the accompanying manuscript, not assumed to be formalized here. -/
namespace PaletteTwoPin24

abbrev O (a b : Int) : Prop := ((a = 1 ∨ a = -1) ∧ b = 0) ∨ (a = 0 ∧ (b = 1 ∨ b = -1))
abbrev E (a b : Int) : Prop := (a = 0 ∧ b = 0) ∨ ((a = 1 ∨ a = -1) ∧ (b = 1 ∨ b = -1))
abbrev P (a b : Int) : Prop := (a = 0 ∧ b = 0) ∨ (a = 1 ∧ b = 1) ∨ (a = -1 ∧ b = -1)
abbrev N (a b : Int) : Prop := (a = 0 ∧ b = 0) ∨ (a = 1 ∧ b = -1) ∨ (a = -1 ∧ b = 1)

inductive Reach : Nat → Nat → Nat → Nat → Int → Int → Prop
  | nil : Reach 0 0 0 0 0 0
  | odd {o e p n : Nat} {a b x y : Int} : Reach o e p n a b → O x y → Reach (o+1) e p n (a+x) (b+y)
  | even {o e p n : Nat} {a b x y : Int} : Reach o e p n a b → E x y → Reach o (e+1) p n (a+x) (b+y)
  | pos {o e p n : Nat} {a b x y : Int} : Reach o e p n a b → P x y → Reach o e (p+1) n (a+x) (b+y)
  | neg {o e p n : Nat} {a b x y : Int} : Reach o e p n a b → N x y → Reach o e p (n+1) (a+x) (b+y)

theorem append {o e p n o' e' p' n' : Nat} {a b a' b' : Int}
    (h : Reach o e p n a b) (h' : Reach o' e' p' n' a' b') :
    Reach (o+o') (e+e') (p+p') (n+n') (a+a') (b+b') := by
  induction h' with
  | nil => simpa using h
  | odd _ hp ih => simpa [Nat.add_assoc, Int.add_assoc] using Reach.odd ih hp
  | even _ hp ih => simpa [Nat.add_assoc, Int.add_assoc] using Reach.even ih hp
  | pos _ hp ih => simpa [Nat.add_assoc, Int.add_assoc] using Reach.pos ih hp
  | neg _ hp ih => simpa [Nat.add_assoc, Int.add_assoc] using Reach.neg ih hp

theorem oneO {a b : Int} (h : O a b) : Reach 1 0 0 0 a b := by
  simpa using Reach.odd Reach.nil h

theorem oneE {a b : Int} (h : E a b) : Reach 0 1 0 0 a b := by
  simpa using Reach.even Reach.nil h

theorem oneP {a b : Int} (h : P a b) : Reach 0 0 1 0 a b := by
  simpa using Reach.pos Reach.nil h

theorem oneN {a b : Int} (h : N a b) : Reach 0 0 0 1 a b := by
  simpa using Reach.neg Reach.nil h

theorem ox : Reach 1 0 0 0 1 0 := oneO (by decide)
theorem oxm : Reach 1 0 0 0 (-1) 0 := oneO (by decide)
theorem oy : Reach 1 0 0 0 0 1 := oneO (by decide)
theorem oym : Reach 1 0 0 0 0 (-1) := oneO (by decide)

theorem twoOzero : Reach 2 0 0 0 0 0 := by
  simpa using append ox oxm

theorem twoOx : Reach 2 0 0 0 2 0 := by simpa using append ox ox
theorem twoOy : Reach 2 0 0 0 0 2 := by simpa using append oy oy
theorem twoOym : Reach 2 0 0 0 0 (-2) := by simpa using append oym oym
theorem twoOxy : Reach 2 0 0 0 1 1 := by simpa using append ox oy
theorem twoOxym : Reach 2 0 0 0 1 (-1) := by simpa using append ox oym

theorem oddZero (k : Nat) : Reach (2*k) 0 0 0 0 0 := by
  induction k with
  | zero => exact Reach.nil
  | succ k ih =>
    have h := append ih twoOzero
    simpa [Nat.mul_succ, Nat.add_comm] using h

theorem allZero (o e p n : Nat) (ho : o % 2 = 0) : Reach o e p n 0 0 := by
  have h : o = 2*(o/2) := by omega
  have hz : Reach o 0 0 0 0 0 := h ▸ oddZero (o/2)
  have he : ∀ i : Nat, Reach o i 0 0 0 0 := by
    intro i; induction i with
    | zero => exact hz
    | succ i ih => simpa using Reach.even ih (show E 0 0 by decide)
  have hp : ∀ i : Nat, Reach o e i 0 0 0 := by
    intro i; induction i with
    | zero => exact he e
    | succ i ih => simpa using Reach.pos ih (show P 0 0 by decide)
  induction n with
  | zero => exact hp p
  | succ n ih => simpa using Reach.neg ih (show N 0 0 by decide)

theorem extend {o e p n o₀ e₀ p₀ n₀ : Nat} {a b : Int}
    (h : Reach o₀ e₀ p₀ n₀ a b)
    (ho : o₀ ≤ o) (he : e₀ ≤ e) (hp : p₀ ≤ p) (hn : n₀ ≤ n)
    (hpar : o % 2 = o₀ % 2) : Reach o e p n a b := by
  have hz := allZero (o-o₀) (e-e₀) (p-p₀) (n-n₀) (by omega)
  have ha := append h hz
  simpa [Nat.add_sub_of_le ho, Nat.add_sub_of_le he, Nat.add_sub_of_le hp, Nat.add_sub_of_le hn] using ha

def Can (o e p n : Nat) (a b : Int) : Prop :=
  ∃ x y : Int, Reach o e p n x y ∧ x % 4 = a % 4 ∧ y % 4 = b % 4

theorem can_of_exact {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) : Can o e p n a b := ⟨a,b,h,rfl,rfl⟩

theorem reach_diamond {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) :
    a+b ≤ (o : Int)+2*(e+p+n : Nat) ∧ a-b ≤ (o : Int)+2*(e+p+n : Nat) ∧
    -a+b ≤ (o : Int)+2*(e+p+n : Nat) ∧ -a-b ≤ (o : Int)+2*(e+p+n : Nat) := by
  induction h with
  | nil => decide
  | odd _ h ih =>
    unfold O at h
    rcases h with ⟨h, rfl⟩ | ⟨rfl,h⟩ <;> rcases h with rfl | rfl <;> omega
  | even _ h ih =>
    unfold E at h
    rcases h with ⟨rfl,rfl⟩ | ⟨h₁,h₂⟩
    · omega
    · rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl <;> omega
  | pos _ h ih =>
    unfold P at h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> omega
  | neg _ h ih =>
    unfold N at h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> omega

theorem noTwoO : ¬ Can 2 0 0 0 2 2 := by
  rintro ⟨x,y,h,hx,hy⟩
  have hd := reach_diamond h
  omega

/-! Regular lemma: a compatible middle-zero target has even number of O units.
The two pin degrees >=4 give at least two units, and a real reserve supplies O or E. -/
theorem regular (o e p n : Nat) (ho : o % 2 = 0) (ht : 2 ≤ o+e+p+n)
    (hg : 0 < o+e) : Can o e p n 2 2 ↔ ¬ (o=2 ∧ e=0 ∧ p=0 ∧ n=0) := by
  constructor
  · intro h bad
    obtain ⟨rfl,rfl,rfl,rfl⟩ := bad
    exact noTwoO h
  · intro h
    by_cases h4 : 4 ≤ o
    · have hsmall : Reach 4 0 0 0 2 2 := by simpa using append twoOx twoOy
      exact can_of_exact (extend hsmall h4 (by omega) (by omega) (by omega) (by omega))
    · by_cases h2 : o = 2
      · by_cases he : 0 < e
        · have hs : Reach 2 1 0 0 2 2 := by
            simpa using append twoOxy (oneE (a:=1) (b:=1) (by decide))
          exact can_of_exact (extend hs (by omega) (by omega) (by omega) (by omega) (by omega))
        · by_cases hp : 0 < p
          · have hs : Reach 2 0 1 0 2 2 := by
              simpa using append twoOxy (oneP (a:=1) (b:=1) (by decide))
            exact can_of_exact (extend hs (by omega) (by omega) (by omega) (by omega) (by omega))
          · have hn : 0 < n := by omega
            have hs : Reach 2 0 0 1 2 (-2) := by
              simpa using append twoOxym (oneN (a:=1) (b:= -1) (by decide))
            exact ⟨2,-2,extend hs (by omega) (by omega) (by omega) (by omega) (by omega),by decide,by decide⟩
      · have ho0 : o = 0 := by omega
        have he : 0 < e := by omega
        by_cases he2 : 2 ≤ e
        · have hs : Reach 0 2 0 0 2 2 := by
            simpa using append (oneE (a:=1) (b:=1) (by decide)) (oneE (a:=1) (b:=1) (by decide))
          exact can_of_exact (extend hs (by omega) (by omega) (by omega) (by omega) (by omega))
        · by_cases hp : 0 < p
          · have hs : Reach 0 1 1 0 2 2 := by
              simpa using append (oneE (a:=1) (b:=1) (by decide)) (oneP (a:=1) (b:=1) (by decide))
            exact can_of_exact (extend hs (by omega) (by omega) (by omega) (by omega) (by omega))
          · have hn : 0 < n := by omega
            have hs : Reach 0 1 0 1 2 (-2) := by
              simpa using append (oneE (a:=1) (b:= -1) (by decide)) (oneN (a:=1) (b:= -1) (by decide))
            exact ⟨2,-2,extend hs (by omega) (by omega) (by omega) (by omega) (by omega),by decide,by decide⟩


theorem reach_parity {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) :
    (a+b)%2 = (o:Int)%2 := by
  induction h with
  | nil => decide
  | odd _ h ih =>
    unfold O at h
    rcases h with ⟨h, rfl⟩ | ⟨rfl,h⟩ <;> rcases h with rfl | rfl <;> omega
  | even _ h ih =>
    unfold E at h
    rcases h with ⟨rfl,rfl⟩ | ⟨h₁,h₂⟩
    · omega
    · rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl <;> omega
  | pos _ h ih =>
    unfold P at h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> omega
  | neg _ h ih =>
    unfold N at h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> omega

/-! The exceptional odd-boundary reserve has boundary counts (2,1) or (1,2).
Its contributions are full spins. eps=1 corresponds to odd effective parity. -/
abbrev S21 (eps a b : Int) : Prop := ((a=2 ∨ a= -2) ∧ b=eps) ∨ (a=0 ∧ b= -eps)
abbrev S12 (eps a b : Int) : Prop := S21 eps b a
abbrev Sign (t : Int) : Prop := t=1 ∨ t= -1

def Base12 (eps sig a b : Int) : Prop :=
  ∃ x y t : Int, S12 eps x y ∧ Sign t ∧ a=x+t ∧ b=y+sig*t

abbrev Target (a b : Int) : Prop := (a%8=6 ∧ b%8=5) ∨ (a%8=4 ∧ b%8=7)
def Shift (o e p n : Nat) (Base : Int → Int → Prop) : Prop :=
  ∃ a b x y : Int, Base a b ∧ Reach o e p n x y ∧ Target (a+2*x) (b+2*y)

theorem shift_of {o e p n : Nat} {Base : Int → Int → Prop} {a b x y : Int}
    (hb : Base a b) (hr : Reach o e p n x y) (ht : Target (a+2*x) (b+2*y)) :
    Shift o e p n Base := ⟨a,b,x,y,hb,hr,ht⟩

theorem s21_pos (o e p n : Nat) (ho : o%2=0) (ht : 1 ≤ o+e+p+n) :
    Shift o e p n (S21 1) := by
  by_cases h2 : 2 ≤ o
  · exact shift_of (a:= -2) (b:=1) (by decide : S21 1 (-2) 1)
      (extend twoOym h2 (by omega) (by omega) (by omega) (by omega)) (by decide)
  · by_cases he : 0 < e
    · exact shift_of (a:=0) (b:= -1) (by decide : S21 1 0 (-1))
        (extend (oneE (a:= -1) (b:= -1) (by decide)) (by omega) he (by omega) (by omega) (by omega)) (by decide)
    · by_cases hp : 0 < p
      · exact shift_of (a:=0) (b:= -1) (by decide : S21 1 0 (-1))
          (extend (oneP (a:= -1) (b:= -1) (by decide)) (by omega) (by omega) hp (by omega) (by omega)) (by decide)
      · have hn : 0 < n := by omega
        exact shift_of (a:=2) (b:=1) (by decide : S21 1 2 1)
          (extend (oneN (a:=1) (b:= -1) (by decide)) (by omega) (by omega) (by omega) hn (by omega)) (by decide)

theorem s21_neg (o e p n : Nat) (ho : o%2=1) : Shift o e p n (S21 (-1)) := by
  exact shift_of (a:= -2) (b:= -1) (by decide : S21 (-1) (-2) (-1))
    (extend oxm (by omega) (by omega) (by omega) (by omega) (by omega)) (by decide)

theorem b12_pp (o e p n : Nat) (ho : o%2=1) : Shift o e p n (Base12 1 1) := by
  exact shift_of (a:= -2) (b:= -1)
    (show Base12 1 1 (-2) (-1) from ⟨-1,0,-1,by decide,by decide,by decide,by decide⟩)
    (extend oym (by omega) (by omega) (by omega) (by omega) (by omega)) (by decide)

theorem b12_nn (o e p n : Nat) (ho : o%2=1) : Shift o e p n (Base12 (-1) (-1)) := by
  exact shift_of (a:= -2) (b:= -1)
    (show Base12 (-1) (-1) (-2) (-1) from ⟨-1,-2,-1,by decide,by decide,by decide,by decide⟩)
    (extend oym (by omega) (by omega) (by omega) (by omega) (by omega)) (by decide)

theorem b12_np (o e p n : Nat) (ho : o%2=0) : Shift o e p n (Base12 (-1) 1) := by
  exact shift_of (a:= -2) (b:= -3)
    (show Base12 (-1) 1 (-2) (-3) from ⟨-1,-2,-1,by decide,by decide,by decide,by decide⟩)
    (allZero o e p n ho) (by decide)

theorem reach_zero {a b : Int} (h : Reach 0 0 0 0 a b) : a=0 ∧ b=0 := by
  cases h
  exact ⟨rfl,rfl⟩

theorem b12_pn_zero : ¬ Shift 0 0 0 0 (Base12 1 (-1)) := by
  rintro ⟨a,b,x,y,hb,hr,ht⟩
  obtain ⟨rfl,rfl⟩ := reach_zero hr
  obtain ⟨u,v,t,hs,hh,rfl,rfl⟩ := hb
  unfold S12 S21 at hs
  rcases hs with ⟨hs,rfl⟩ | ⟨rfl,rfl⟩
  · rcases hs with rfl | rfl <;> rcases hh with rfl | rfl <;> omega
  · rcases hh with rfl | rfl <;> omega

theorem b12_pn (o e p n : Nat) (ho : o%2=0) :
    Shift o e p n (Base12 1 (-1)) ↔ 0 < o+e+p+n := by
  constructor
  · intro h
    by_cases hn : 0 < o+e+p+n
    · exact hn
    · have ho0 : o=0 := by omega
      have he0 : e=0 := by omega
      have hp0 : p=0 := by omega
      have hn0 : n=0 := by omega
      subst o; subst e; subst p; subst n
      exact False.elim (b12_pn_zero h)
  · intro h
    by_cases h2 : 2 ≤ o
    · exact shift_of (a:=2) (b:= -3)
        (show Base12 1 (-1) 2 (-3) from ⟨1,-2,1,by decide,by decide,by decide,by decide⟩)
        (extend twoOx h2 (by omega) (by omega) (by omega) (by omega)) (by decide)
    · by_cases he : 0 < e
      · exact shift_of (a:=2) (b:= -3)
          (show Base12 1 (-1) 2 (-3) from ⟨1,-2,1,by decide,by decide,by decide,by decide⟩)
          (extend (oneE (a:=1) (b:=1) (by decide)) (by omega) he (by omega) (by omega) (by omega)) (by decide)
      · by_cases hp : 0 < p
        · exact shift_of (a:=2) (b:= -3)
            (show Base12 1 (-1) 2 (-3) from ⟨1,-2,1,by decide,by decide,by decide,by decide⟩)
            (extend (oneP (a:=1) (b:=1) (by decide)) (by omega) (by omega) hp (by omega) (by omega)) (by decide)
        · have hn : 0 < n := by omega
          exact shift_of (a:=2) (b:=1)
            (show Base12 1 (-1) 2 1 from ⟨1,2,1,by decide,by decide,by decide,by decide⟩)
            (extend (oneN (a:=1) (b:= -1) (by decide)) (by omega) (by omega) (by omega) hn (by omega)) (by decide)

/-! Exact group/paired-edge semantics and independent high-bit switching. -/
def Group (i j k a b : Int) : Prop :=
  ∃ x y : Int, 0≤x ∧ x≤i ∧ 0≤y ∧ y≤j ∧ (x+y)%2=k%2 ∧ a=2*x-i ∧ b=2*y-j

theorem group22_even (a b : Int) : Group 2 2 0 (2*a) (2*b) ↔ E a b := by
  constructor
  · rintro ⟨x,y,hx,hx',hy,hy',hk,ha,hb⟩
    omega
  · intro h
    refine ⟨a+1,b+1,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem group22_odd (a b : Int) : Group 2 2 1 (2*a) (2*b) ↔ O a b := by
  constructor
  · rintro ⟨x,y,hx,hx',hy,hy',hk,ha,hb⟩
    omega
  · intro h
    refine ⟨a+1,b+1,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem group21 (k a b : Int) (hk : k=0 ∨ k=1) : Group 2 1 k a b ↔ S21 (2*k-1) a b := by
  constructor
  · rintro ⟨x,y,hx,hx',hy,hy',hp,ha,hb⟩
    omega
  · intro h
    refine ⟨(a+2)/2,(b+1)/2,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem group12 (k a b : Int) (hk : k=0 ∨ k=1) : Group 1 2 k a b ↔ S12 (2*k-1) a b := by
  have h := group21 k b a hk
  constructor
  · rintro ⟨x,y,hx,hx',hy,hy',hp,ha,hb⟩
    apply h.mp
    exact ⟨y,x,hy,hy',hx,hx',by omega,hb,ha⟩
  · intro hs
    obtain ⟨x,y,hx,hx',hy,hy',hp,hb,ha⟩ := h.mpr hs
    exact ⟨y,x,hy,hy',hx,hx',by omega,ha,hb⟩

def Double (sig tau a b : Int) : Prop :=
  ∃ x y : Int, Sign x ∧ Sign y ∧ 2*a=x+y ∧ 2*b=sig*x+tau*y

theorem pair_pp (a b : Int) : Double 1 1 a b ↔ P a b := by
  constructor
  · rintro ⟨x,y,hx,hy,ha,hb⟩; omega
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨1,-1,by decide,by decide,by decide,by decide⟩
    · exact ⟨1,1,by decide,by decide,by decide,by decide⟩
    · exact ⟨-1,-1,by decide,by decide,by decide,by decide⟩

theorem pair_nn (a b : Int) : Double (-1) (-1) a b ↔ N a b := by
  constructor
  · rintro ⟨x,y,hx,hy,ha,hb⟩; omega
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨1,-1,by decide,by decide,by decide,by decide⟩
    · exact ⟨1,1,by decide,by decide,by decide,by decide⟩
    · exact ⟨-1,-1,by decide,by decide,by decide,by decide⟩

theorem pair_pn (a b : Int) : Double 1 (-1) a b ↔ O a b := by
  constructor
  · rintro ⟨x,y,hx,hy,ha,hb⟩; omega
  · intro h
    rcases h with ⟨h,rfl⟩ | ⟨rfl,h⟩
    · rcases h with rfl | rfl
      · exact ⟨1,1,by decide,by decide,by decide,by decide⟩
      · exact ⟨-1,-1,by decide,by decide,by decide,by decide⟩
    · rcases h with rfl | rfl
      · exact ⟨1,-1,by decide,by decide,by decide,by decide⟩
      · exact ⟨-1,1,by decide,by decide,by decide,by decide⟩

theorem group_toggle_x {i j k a b : Int} (hi : 3≤i) (h : Group i j k a b) :
    ∃ a' : Int, Group i j k a' b ∧ a'%8=(a+4)%8 := by
  obtain ⟨x,y,hx,hx',hy,hy',hp,ha,hb⟩ := h
  by_cases hh : x+2≤i
  · exact ⟨2*(x+2)-i,⟨x+2,y,by omega,hh,hy,hy',by omega,rfl,hb⟩,by omega⟩
  · exact ⟨2*(x-2)-i,⟨x-2,y,by omega,by omega,hy,hy',by omega,rfl,hb⟩,by omega⟩

theorem group_project_x {i j k x : Int} (hj : 1≤j) (hx : 0≤x) (hx' : x≤i) :
    ∃ b : Int, Group i j k (2*x-i) b := by
  by_cases hp : x%2=k%2
  · exact ⟨-j,⟨x,0,hx,hx',by omega,by omega,by omega,rfl,by omega⟩⟩
  · exact ⟨2-j,⟨x,1,hx,hx',by omega,hj,by omega,rfl,rfl⟩⟩

#print axioms regular
#print axioms reach_diamond
#print axioms reach_parity
#print axioms extend
#print axioms s21_pos
#print axioms s21_neg
#print axioms b12_pp
#print axioms b12_nn
#print axioms b12_np
#print axioms b12_pn
#print axioms group22_even
#print axioms group22_odd
#print axioms group21
#print axioms group12
#print axioms pair_pp
#print axioms pair_nn
#print axioms pair_pn
#print axioms group_toggle_x
#print axioms group_project_x
end PaletteTwoPin24
