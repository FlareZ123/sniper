import Std
namespace GeodesicLow97

def c2 (n : Nat) : Nat := n*(n-1)/2
def c3 (n : Nat) : Nat := n*(n-1)*(n-2)/6

def maxNat (xs : List Nat) : Nat := xs.foldl max 0

theorem fold_ge_acc (xs : List Nat) (m : Nat) : m ≤ xs.foldl max m := by
  induction xs generalizing m with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    simp only [List.foldl_cons]
    exact Nat.le_trans (Nat.le_max_left _ _) (ih _)

theorem le_fold_max {a m : Nat} {xs : List Nat} (h : a ∈ xs) :
    a ≤ xs.foldl max m := by
  induction xs generalizing m with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    simp only [List.foldl_cons]
    rcases h with rfl | h
    · exact Nat.le_trans (Nat.le_max_right _ _) (fold_ge_acc _ _)
    · exact ih h

theorem balanced_ordered (x y m : Nat) (ho : x ≤ y) (hs : x+y ≤ m) :
    x*y ≤ (m/2)*((m+1)/2) := by
  have hx : x ≤ m/2 := by omega
  let d := m/2-x
  have he : x+d=m/2 := by dsimp [d]; omega
  have hy : y ≤ (m+1)/2+d := by dsimp [d]; omega
  calc
    x*y ≤ x*((m+1)/2+d) := Nat.mul_le_mul_left _ hy
    _ = x*((m+1)/2)+d*x := by rw [Nat.mul_add, Nat.mul_comm x d]
    _ ≤ x*((m+1)/2)+d*((m+1)/2) := Nat.add_le_add_left (Nat.mul_le_mul_left d (by omega)) _
    _ = (x+d)*((m+1)/2) := by rw [Nat.add_mul]
    _ = (m/2)*((m+1)/2) := by rw [he]

theorem balanced (x y m : Nat) (hs : x+y ≤ m) :
    x*y ≤ (m/2)*((m+1)/2) := by
  cases Nat.le_total x y with
  | inl h => exact balanced_ordered x y m h hs
  | inr h => rw [Nat.mul_comm]; exact balanced_ordered y x m h (by omega)

def hCap (a : Nat) : Nat :=
  maxNat ((List.range (a+1)).map fun i =>
    i*(2+(a-i)+2*((a-i)/2)*((a-i+1)/2)))

def fCap (a : Nat) : Nat :=
  maxNat ((List.range (a+1)).map fun i =>
    i*((a-i)/2)*((a-i+1)/2))

theorem pair_cap (a i x y d : Nat) (hs : i+x+y ≤ a) (hd : d≤x*y) :
    i*(2+x+y+2*d) ≤ hCap a := by
  have hxy := balanced x y (a-i) (by omega)
  have hp : d ≤ ((a-i)/2)*((a-i+1)/2) := Nat.le_trans hd hxy
  have hh : i*(2+x+y+2*d) ≤ i*(2+(a-i)+2*((a-i)/2)*((a-i+1)/2)) := by
    apply Nat.mul_le_mul_left
    rw [Nat.mul_assoc]
    omega
  apply Nat.le_trans hh
  unfold hCap maxNat
  apply le_fold_max
  apply List.mem_map.mpr
  exact ⟨i,List.mem_range.mpr (by omega),rfl⟩

theorem triple_cap (a x y z : Nat) (hs : x+y+z ≤ a) :
    x*y*z ≤ fCap a := by
  have h := balanced y z (a-x) (by omega)
  have hh : x*y*z ≤ x*((a-x)/2)*((a-x+1)/2) := by
    rw [Nat.mul_assoc, Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ h
  apply Nat.le_trans hh
  unfold fCap maxNat
  apply le_fold_max
  apply List.mem_map.mpr
  exact ⟨x,List.mem_range.mpr (by omega),rfl⟩

-- All weak compositions, with the last entry forced, avoiding large lists.
def checkWeak : Nat → Nat → List Nat → (List Nat → Bool) → Bool
| 0, n, acc, p => if n=0 then p acc else true
| k+1, n, acc, p => (List.range (n+1)).all (fun i => checkWeak k (n-i) (i::acc) p)

theorem checkWeak_sound (xs : List Nat) (acc : List Nat) (p : List Nat → Bool)
    (h : checkWeak xs.length xs.sum acc p = true) :
    p (xs.reverse ++ acc) = true := by
  induction xs generalizing acc with
  | nil => simpa [checkWeak] using h
  | cons x xs ih =>
    simp only [List.length_cons, List.sum_cons, checkWeak] at h
    have hh := List.all_eq_true.mp h x (List.mem_range.mpr (by omega))
    have hh' : checkWeak xs.length xs.sum (x::acc) p = true := by
      simpa using hh
    simpa [List.reverse_cons, List.append_assoc] using ih (x::acc) hh'

-- Three sampled columns. x,y,z are singleton types; u,v,w are
-- doubleton types missing columns 0,1,2; t is the tripleton.
def triScore (xs : List Nat) : Nat :=
  match xs with
  | [_,x,y,z,u,v,w,t] =>
    (u+t)*(2+y+z+v+w+2*(y*z+y*v+z*w))+
    (v+t)*(2+x+z+u+w+2*(x*z+x*u+z*w))+
    (w+t)*(2+x+y+u+v+2*(x*y+x*u+y*v))
  | _ => 0

def triCheck (a bound : Nat) : Bool :=
  checkWeak 8 a [] (fun xs => decide (triScore xs ≤ bound))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tri9 : triCheck 9 168 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tri10 : triCheck 10 222 = true := by decide

theorem triangle9 (xs : List Nat) (hl : xs.length=8) (hs : xs.sum=9) :
    triScore xs.reverse ≤ 168 := by
  have hc : checkWeak xs.length xs.sum [] (fun ys => decide (triScore ys ≤ 168)) = true := by
    rw [hl,hs]; exact tri9
  have hh := checkWeak_sound xs [] _ hc
  simpa using hh

theorem triangle10 (xs : List Nat) (hl : xs.length=8) (hs : xs.sum=10) :
    triScore xs.reverse ≤ 222 := by
  have hc : checkWeak xs.length xs.sum [] (fun ys => decide (triScore ys ≤ 222)) = true := by
    rw [hl,hs]; exact tri10
  have hh := checkWeak_sound xs [] _ hc
  simpa using hh

def pathVal (a s t z : Nat) : Nat :=
  s*(2+z+t)+t*(2+z+s)+(a-s-t-z)*max (s*(1+2*(z+t))) (t*(1+2*(z+s)))

def pathCap (a : Nat) : Nat := maxNat
  ((List.range (a+1)).flatMap fun s =>
    (List.range (a-s+1)).flatMap fun t =>
      (List.range (a-s-t+1)).map fun z => pathVal a s t z)

theorem path_bound (a x y z s t : Nat) (hs : x+y+z+s+t≤a) :
    s*(2+x+z+t+2*x*(z+t))+t*(2+y+z+s+2*y*(z+s)) ≤ pathCap a := by
  have he : s*(2+x+z+t+2*x*(z+t))+t*(2+y+z+s+2*y*(z+s)) =
      s*(2+z+t)+t*(2+z+s)+x*(s*(1+2*(z+t)))+y*(t*(1+2*(z+s))) := by
    simp only [Nat.mul_add,Nat.mul_one]
    ac_rfl
  rw [he]
  have hx := Nat.mul_le_mul_left x (Nat.le_max_left (s*(1+2*(z+t))) (t*(1+2*(z+s))))
  have hy := Nat.mul_le_mul_left y (Nat.le_max_right (s*(1+2*(z+t))) (t*(1+2*(z+s))))
  have hh : s*(2+z+t)+t*(2+z+s)+x*(s*(1+2*(z+t)))+y*(t*(1+2*(z+s))) ≤ pathVal a s t z := by
    unfold pathVal
    apply Nat.le_trans (Nat.add_le_add (Nat.add_le_add_left hx _) hy)
    rw [Nat.add_assoc, ← Nat.add_mul]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right _ (by omega)) _
  apply Nat.le_trans hh
  unfold pathCap maxNat
  apply le_fold_max
  apply List.mem_flatMap.mpr
  refine ⟨s,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨t,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  exact ⟨z,List.mem_range.mpr (by omega),rfl⟩


theorem star_bound (a x y z u v w : Nat) (hs : x+y+z+u+v+w ≤ a) :
    (x+y)*u*v+(x+z)*u*w+(y+z)*v*w ≤ fCap a := by
  let E := u+v+w
  let B := (E/2)*((E+1)/2)
  have hu : u*(v+w) ≤ B := balanced u (v+w) E (by dsimp [E]; omega)
  have hv : v*(u+w) ≤ B := balanced v (u+w) E (by dsimp [E]; omega)
  have hw : w*(u+v) ≤ B := balanced w (u+v) E (by dsimp [E]; omega)
  have he : (x+y)*u*v+(x+z)*u*w+(y+z)*v*w =
      x*(u*(v+w))+y*(v*(u+w))+z*(w*(u+v)) := by
    simp only [Nat.mul_add,Nat.add_mul]
    ac_rfl
  rw [he]
  have h := Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left x hu)
      (Nat.mul_le_mul_left y hv)) (Nat.mul_le_mul_left z hw)
  apply Nat.le_trans h
  rw [← Nat.add_mul, ← Nat.add_mul]
  unfold B
  rw [← Nat.mul_assoc]
  apply triple_cap
  dsimp [E]
  omega

theorem cycle_bound (a x y u v w t : Nat) (hs : x+y+u+v+w+t ≤ a) :
    x*(u*v+w*t)+y*(u*w+v*t) ≤ fCap a := by
  let E := u+v+w+t
  let B := (E/2)*((E+1)/2)
  have h1 : u*v+w*t ≤ (u+w)*(v+t) := by
    simp only [Nat.add_mul,Nat.mul_add]
    omega
  have h2 : u*w+v*t ≤ (u+v)*(w+t) := by
    simp only [Nat.add_mul,Nat.mul_add]
    omega
  have h3 : (u+w)*(v+t) ≤ B := balanced (u+w) (v+t) E (by dsimp [E]; omega)
  have h4 : (u+v)*(w+t) ≤ B := balanced (u+v) (w+t) E (by dsimp [E]; omega)
  have h := Nat.add_le_add (Nat.mul_le_mul_left x (Nat.le_trans h1 h3))
      (Nat.mul_le_mul_left y (Nat.le_trans h2 h4))
  apply Nat.le_trans h
  rw [← Nat.add_mul]
  unfold B
  rw [← Nat.mul_assoc]
  apply triple_cap
  dsimp [E]
  omega

def triCap (a : Nat) : Nat := if a=9 then 168 else if a=10 then 222 else 3*hCap a

def triplePairCap (a k : Nat) : Nat :=
  if k=0 then 0 else if k=1 then hCap a else if k=2 then pathCap a else triCap a

def graphTypes : List (List Nat × Nat) :=
  [([0,0,0,0],0),([0,0,1,1],0),([0,1,1,2],1),
   ([0,2,2,2],1),([1,1,1,3],0),([1,1,1,1],0),
   ([1,1,2,2],2),([1,2,2,3],2),([2,2,2,2],1),
   ([2,2,3,3],2),([3,3,3,3],0)]

def edgeCounts (h : Nat) : List Nat :=
  [[0,1,3],[0,2,4],[1,2,5],[3,4,5]].map fun es =>
    (es.filter fun e => h.testBit e).length

def p6Coefficient (h : Nat) : Nat :=
  if h ∈ ([7,25,42,52,30,45,51] : List Nat) then 1
  else ((edgeCounts h).filter (· == 2)).length

def insNat (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x≤y then x::y::ys else y::insNat x ys
def sortNat : List Nat → List Nat
  | [] => []
  | x::xs => insNat x (sortNat xs)

theorem mask_profile : ∀ h : Fin 64,
    (sortNat (edgeCounts h.val), p6Coefficient h.val) ∈ graphTypes := by decide

-- Multiples of 12 of the single-side contribution to twice the score.
def quadCap (a b : Nat) : Nat :=
  if b<4 then 12*(c2 b*hCap a+c3 b*fCap a)
  else maxNat (graphTypes.map fun (ks,j) =>
    c2 b*((ks.map (triplePairCap a)).sum)+3*c3 b*j*fCap a)

theorem local_quad_cap (a b p q j : Nat) (ks : List Nat) (hb : 4≤b)
    (ht : (ks,j) ∈ graphTypes)
    (hp : 2*p ≤ (ks.map (triplePairCap a)).sum)
    (hq : q ≤ j*fCap a) :
    2*c2 b*p+3*c3 b*q ≤ quadCap a b := by
  have h : 2*c2 b*p+3*c3 b*q ≤
      c2 b*((ks.map (triplePairCap a)).sum)+3*c3 b*j*fCap a := by
    have h1 := Nat.mul_le_mul_left (c2 b) hp
    have h2 := Nat.mul_le_mul_left (3*c3 b) hq
    rw [← Nat.mul_assoc] at h1 h2
    rw [Nat.mul_comm (c2 b) 2] at h1
    exact Nat.add_le_add h1 h2
  apply Nat.le_trans h
  unfold quadCap maxNat
  simp only [show ¬ b<4 by omega,ite_false]
  apply le_fold_max
  apply List.mem_map.mpr
  exact ⟨(ks,j),ht,rfl⟩

def bound24 (a b : Nat) : Nat :=
  24*(a+b+a*b)+quadCap a b+quadCap b a

-- Evaluate each order in a separate declaration.
def orderCheck (n k : Nat) : Bool :=
  (List.range (n/2)).all fun i => decide (bound24 (i+1) (n-i-1) < 24*k)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem order20 : orderCheck 20 5192 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem order21 : orderCheck 21 7431 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem order22 : orderCheck 22 10786 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem order23 : orderCheck 23 15455 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem order24 : orderCheck 24 22149 = true := by decide

theorem order_bound (n k a : Nat) (ha : 1≤a) (hb : a≤n/2)
    (hc : orderCheck n k = true) : bound24 a (n-a)<24*k := by
  unfold orderCheck at hc
  have h := List.all_eq_true.mp hc (a-1) (List.mem_range.mpr (by omega))
  have ha' : a-1+1=a := by omega
  have hb' : n-(a-1)-1=n-a := by omega
  simpa [ha',hb'] using h

def side3 (a b : Nat) : Nat :=
  if b<2 then 2*a*b else b*maxNat ((List.range (a+1)).map fun i =>
    (b-1)*i*(2+a-i)+a+i)

def bound4_3 (a b : Nat) : Nat := 4*(a+b)+side3 a b+side3 b a

def order3Check (n k : Nat) : Bool :=
  (List.range (n/2)).all fun i => decide (bound4_3 (i+1) (n-i-1) < 4*k)

theorem orders3 : ([ (11,209),(12,303),(13,421),(14,605),(15,864),
    (16,1231),(17,1760),(18,2514),(19,3628),(20,5192),(21,7431),
    (22,10786),(23,15455),(24,22149)] : List (Nat×Nat)).all
    (fun (n,k) => order3Check n k) = true := by decide

#print axioms orders3
#print axioms balanced
#print axioms pair_cap
#print axioms triple_cap
#print axioms triangle9
#print axioms triangle10
#print axioms path_bound
#print axioms star_bound
#print axioms cycle_bound
#print axioms mask_profile
#print axioms local_quad_cap
#print axioms order20
#print axioms order21
#print axioms order22
#print axioms order23
#print axioms order24
#print axioms order_bound

end GeodesicLow97
