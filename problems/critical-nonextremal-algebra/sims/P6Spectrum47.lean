import Std
open Lean.Grind

/-! Symbolic pairing-row certificates for the exact dimension spectra in
    the two-generator odd-prime Mal'tsev variety and its subvarieties. -/
namespace P6Spectrum47
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

abbrev Exp := Nat × Nat

def deg (x : Exp) : Nat := x.1+x.2

def box (s t : Nat) (x : Exp) : Prop := x.1≤s ∧ x.2≤t

def comp (s t : Nat) (x : Exp) : Exp := (s-x.1,t-x.2)

def hit (s t : Nat) (x y : Exp) : Nat :=
  if x.1+y.1=s ∧ x.2+y.2=t then 1 else 0

def row (s t u v p : Nat) (aPow : Bool) (x y : Exp) : Nat :=
  hit s t x y + hit u v x y + (if aPow then hit p 0 x y else 0)

-- The rectangle pairing with complementary monomials is block triangular;
-- the equal-degree diagonal blocks are literal identities.
theorem box_above_zero (s t u v p : Nat) (aPow : Bool) (x y : Exp)
    (hy : box s t y) (huv : u+v<s+t) (hp : p<s+t)
    (hdeg : deg y<deg x) : row s t u v p aPow x (comp s t y)=0 := by
  rcases x with ⟨i,j⟩; rcases y with ⟨a,b⟩
  simp only [box,deg] at *
  have htop : ¬(i+(s-a)=s ∧ j+(t-b)=t) := by omega
  have hlow : ¬(i+(s-a)=u ∧ j+(t-b)=v) := by omega
  have hpure : ¬(i+(s-a)=p ∧ j+(t-b)=0) := by omega
  simp [row,hit,comp,htop,hlow,hpure] <;> grind

theorem box_diagonal (s t u v p : Nat) (aPow : Bool) (x y : Exp)
    (hy : box s t y) (huv : u+v<s+t) (hp : p<s+t)
    (hdeg : deg x=deg y) :
    row s t u v p aPow x (comp s t y)=(if x=y then 1 else 0) := by
  rcases x with ⟨i,j⟩; rcases y with ⟨a,b⟩
  simp only [box,deg] at *
  have hlow : ¬(i+(s-a)=u ∧ j+(t-b)=v) := by omega
  have hpure : ¬(i+(s-a)=p ∧ j+(t-b)=0) := by omega
  have heq : (i+(s-a)=s ∧ j+(t-b)=t) ↔ i=a ∧ j=b := by omega
  simp [row,hit,comp,hlow,hpure,heq] <;> grind

-- Outside the union of the three support rectangles every row is zero.
theorem unsupported_row (s t u v p : Nat) (aPow : Bool) (x y : Exp)
    (ht : ¬box s t x) (hl : ¬box u v x)
    (ha : ¬box p 0 x) : row s t u v p aPow x y=0 := by
  rcases x with ⟨i,j⟩; rcases y with ⟨a,b⟩
  simp only [box] at *
  have h1 : ¬(i+a=s ∧ j+b=t) := by omega
  have h2 : ¬(i+a=u ∧ j+b=v) := by omega
  have h3 : ¬(i+a=p ∧ j+b=0) := by omega
  simp [row,hit,h1,h2,h3] <;> grind

theorem unsupported_row_no_pure (s t u v p : Nat) (x y : Exp)
    (ht : ¬box s t x) (hl : ¬box u v x) : row s t u v p false x y=0 := by
  rcases x with ⟨i,j⟩; rcases y with ⟨a,b⟩
  simp only [box] at *
  have h1 : ¬(i+a=s ∧ j+b=t) := by omega
  have h2 : ¬(i+a=u ∧ j+b=v) := by omega
  simp [row,hit,h1,h2] <;> grind

-- The pure-a extra rows are in the span of the rectangle rows: each is
-- exactly a pivot at a single a-axis column, as is a chosen rectangle row.
theorem pure_outer (s t u v p i : Nat) (y : Exp)
    (hs : s<i) (hu : u≤s) :
    row s t u v p true (i,0) y=hit p 0 (i,0) y := by
  rcases y with ⟨a,b⟩
  have h1 : ¬(i+a=s ∧ 0+b=t) := by omega
  have h2 : ¬(i+a=u ∧ 0+b=v) := by omega
  simp [row,hit,h1,h2] <;> grind

theorem axis_pivot (s t u v p c : Nat) (aPow : Bool) (y : Exp)
    (hc : c≤s) (hu : u<s-c) (ht : 0<t) :
    row s t u v p aPow (s-c,t) y=(if y.1=c ∧ y.2=0 then 1 else 0) := by
  rcases y with ⟨a,b⟩
  have h1 : (s-c+a=s ∧ t+b=t) ↔ a=c ∧ b=0 := by omega
  have h2 : ¬(s-c+a=u ∧ t+b=v) := by omega
  have h3 : ¬(s-c+a=p ∧ t+b=0) := by omega
  simp [row,hit,h1,h2,h3] <;> grind

theorem pure_outer_eliminate (s t u v p i : Nat) (y : Exp)
    (ht : 1≤t) (hs : t≤s) (hu : u≤1) (hp : p<s+t)
    (hi : s<i) (hi' : i≤p) :
    row s t u v p true (i,0) y=row s t u v p true (s-(p-i),t) y := by
  rw [pure_outer s t u v p i y hi (by omega),axis_pivot s t u v p (p-i) true y]
  · rcases y with ⟨a,b⟩
    have he : (i+a=p ∧ 0+b=0) ↔ a=p-i ∧ b=0 := by omega
    simp [hit,he] <;> grind
  all_goals omega

-- A lower-support row with b-exponent above t sees only the lower monomial.
theorem lower_outer (s t u v p i j : Nat) (aPow : Bool) (y : Exp)
    (hj : t<j) : row s t u v p aPow (i,j) y=hit u v (i,j) y := by
  rcases y with ⟨a,b⟩
  have h1 : ¬(i+a=s ∧ j+b=t) := by omega
  have h3 : ¬(i+a=p ∧ j+b=0) := by omega
  simp [row,hit,h1,h3] <;> grind

-- For a column of that row lying inside the rectangle, a complementary
-- rectangle pivot eliminates it. The only possible extra term is on the
-- pure-a axis, and is itself an axis pivot of the preceding lemma.
theorem lower_pivot (s t u v p i j : Nat) (aPow : Bool) (y : Exp)
    (hs : 2*u<s) (hi : i≤u) (hj : j≤v) (hc : v-j≤t) :
    row s t u v p aPow (s-(u-i),t-(v-j)) y =
      hit u v (i,j) y + (if aPow then hit p 0 (s-(u-i),t-(v-j)) y else 0) := by
  rcases y with ⟨a,b⟩
  have h1 : (s-(u-i)+a=s ∧ t-(v-j)+b=t) ↔ i+a=u ∧ j+b=v := by omega
  have h2 : ¬(s-(u-i)+a=u ∧ t-(v-j)+b=v) := by omega
  simp [row,hit,h1,h2] <;> grind

theorem lower_outer_eliminate_no_pure (s t u v p i j : Nat) (y : Exp)
    (hs : 2*u<s) (hi : i≤u) (hj : t<j) (hj' : j≤v) (hc : v-j≤t) :
    row s t u v p false (i,j) y=row s t u v p false (s-(u-i),t-(v-j)) y := by
  rw [lower_outer s t u v p i j false y hj,lower_pivot s t u v p i j false y hs hi hj' hc]
  simp

theorem lower_outer_eliminate_pure (s t v p j : Nat) (y : Exp)
    (hs : t≤s) (ht : 0<t) (hp : p<s+t) (hsp : s≤p)
    (hj : t<j) (hj' : j≤v) (hc : v-j≤t) :
    row s t 0 v p true (s,t-(v-j)) y = row s t 0 v p true (0,j) y +
       (if v-j=t then row s t 0 v p true (s-(p-s),t) y else 0) := by
  have hs0 : 2*0<s := by omega
  have hi : 0≤0 := by omega
  have h := lower_pivot s t 0 v p 0 j true y hs0 hi hj' hc
  simp only [Nat.sub_zero,ite_true] at h
  rw [h,lower_outer s t 0 v p 0 j true y hj]
  by_cases he : v-j=t
  · rw [ite_eq_left he,axis_pivot s t 0 v p (p-s) true y]
    · rcases y with ⟨a,b⟩
      have heq : (s+a=p ∧ t-(v-j)+b=0) ↔ a=p-s ∧ b=0 := by omega
      simp [hit,heq] <;> grind
    all_goals omega
  · rw [ite_eq_right he]
    rcases y with ⟨a,b⟩
    have hz : ¬(s+a=p ∧ t-(v-j)+b=0) := by omega
    simp [hit,hz] <;> grind

-- The surviving middle rows and columns form a permutation block.
def mid (u t v : Nat) (x : Exp) : Prop := x.1≤u ∧ t<x.2 ∧ x.2<v-t

theorem mid_complement (u t v : Nat) (x : Exp) (hx : mid u t v x) :
    mid u t v (comp u v x) := by
  rcases x with ⟨i,j⟩
  simp [mid,comp] at *
  omega

theorem mid_row (s t u v p : Nat) (aPow : Bool) (x y : Exp)
    (hx : mid u t v x) :
    row s t u v p aPow x y=(if y=comp u v x then 1 else 0) := by
  rcases x with ⟨i,j⟩; rcases y with ⟨a,b⟩
  simp only [mid] at hx
  rw [lower_outer s t u v p i j aPow (a,b) (by omega)]
  have he : (i+a=u ∧ j+b=v) ↔ a=u-i ∧ b=v-j := by omega
  simp [hit,comp,he]

theorem rectangle_mid_zero (s t u v p : Nat) (aPow : Bool) (x y : Exp)
    (hx : box s t x) (hy : mid u t v y) : row s t u v p aPow x y=0 := by
  rcases x with ⟨i,j⟩; rcases y with ⟨a,b⟩
  simp only [box,mid] at *
  have h1 : ¬(i+a=s ∧ j+b=t) := by omega
  have h2 : ¬(i+a=u ∧ j+b=v) := by omega
  have h3 : ¬(i+a=p ∧ j+b=0) := by omega
  simp [row,hit,h1,h2,h3] <;> grind

-- Arithmetic of the interval construction.
def L (n t : Nat) : Nat := (n-t+1)*(t+1)

theorem next_length (n t : Nat) (h : 2*t+1≤n) :
    L n (t+1)=L n t+(n-2*t-1) := by
  obtain ⟨k,rfl⟩ : ∃ k,n=2*t+1+k := ⟨n-(2*t+1),by omega⟩
  unfold L
  have h1 : 2*t+1+k-(t+1)+1=t+k+1 := by omega
  have h2 : 2*t+1+k-t+1=t+k+2 := by omega
  have h3 : 2*t+1+k-2*t-1=k := by omega
  rw [h1,h2,h3]
  simp only [Nat.add_mul,Nat.mul_add]
  omega

theorem pure_interval (n t d : Nat) (hd : 1≤d) (h : d<n-2*t-1) :
    let v := 2*t+1+d
    t<v ∧ v<n ∧ v-2*t-1=d := by dsimp; omega

theorem pure_zero_interval (m t d : Nat) (hd : 1≤d) (h : d<2*m-2*t-2) :
    let v := 2*t+1+d
    t<v ∧ v≤2*m-2 ∧ v-2*t-1=d := by dsimp; omega

theorem mixed_last_gap (m t : Nat) (ht : t+2≤m) :
    let v := m+t
    let s := 2*m-t
    2*1<s ∧ t<v ∧ v≤2*m-2 ∧ 1+v<2*m ∧
      2*(v-2*t-1)=2*m-2*t-2 := by dsimp; omega

theorem maximum_gap (m : Nat) (hm : 2≤m) :
    m*(m+1)-1=(2*(2*m-1)-1)+(m-1)*(m-2) := by
  obtain ⟨k,rfl⟩ : ∃ k,m=k+2 := ⟨m-2,by omega⟩
  have h : k+2-1=k+1 := by omega
  rw [h]
  simp only [Nat.add_sub_cancel,Nat.add_mul,Nat.mul_add]
  omega

#print axioms box_above_zero
#print axioms box_diagonal
#print axioms unsupported_row
#print axioms pure_outer_eliminate
#print axioms lower_outer_eliminate_no_pure
#print axioms lower_outer_eliminate_pure
#print axioms mid_complement
#print axioms mid_row
#print axioms rectangle_mid_zero
#print axioms next_length
#print axioms pure_interval
#print axioms pure_zero_interval
#print axioms mixed_last_gap
#print axioms maximum_gap
end P6Spectrum47
