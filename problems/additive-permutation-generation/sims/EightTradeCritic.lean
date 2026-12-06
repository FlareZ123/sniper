import Std

/-! Finite seed table and universal integer-switch certificate for the
    eight-row additive-permutation trade. No asymptotic claims in this file. -/
namespace EightTradeCritic

structure V8 where
  x0 : Int
  x1 : Int
  x2 : Int
  x3 : Int
  x4 : Int
  x5 : Int
  x6 : Int
  x7 : Int
  deriving DecidableEq, Repr

def V8.asList (x : V8) : List Int :=
  [x.x0,x.x1,x.x2,x.x3,x.x4,x.x5,x.x6,x.x7]
def zero : V8 := ⟨0,0,0,0,0,0,0,0⟩
def one : V8 := ⟨1,1,1,1,1,1,1,1⟩
def plus (u v : V8) : V8 :=
  ⟨u.x0+v.x0,u.x1+v.x1,u.x2+v.x2,u.x3+v.x3,
   u.x4+v.x4,u.x5+v.x5,u.x6+v.x6,u.x7+v.x7⟩
def scale (k : Int) (u : V8) : V8 :=
  ⟨k*u.x0,k*u.x1,k*u.x2,k*u.x3,k*u.x4,k*u.x5,k*u.x6,k*u.x7⟩
def minus (u v : V8) : V8 := plus u (scale (-1) v)

def A (w : V8) : V8 :=
  ⟨w.x0+w.x2+w.x7,
   w.x1+w.x2+w.x3,
   -2*w.x2+w.x4+w.x6,
   w.x1+w.x3+w.x5,
   w.x4-2*w.x5+w.x6,
   w.x0+w.x5+w.x7,
   -2*w.x0-2*w.x3-2*w.x6,
   -2*w.x1-2*w.x4-2*w.x7⟩
def D (d : V8) : V8 :=
  ⟨-d.x0-d.x2+d.x7,
   -d.x1+d.x2+d.x3,
   d.x4-d.x6,
   d.x1-d.x3+d.x5,
   -d.x4+d.x6,
   d.x0-d.x5-d.x7,0,0⟩
def variation (a b c : Int) : V8 :=
  ⟨-a-c,-2*a+b-c,a,a-b+c,2*a-b,a,b,c⟩

structure Seed where
  e : V8
  w : V8
  c : V8
  deriving DecidableEq, Repr

def seeds : List Seed := [
  ⟨⟨0,0,1,0,0,1,0,0⟩,⟨-1,5,-3,4,-3,-3,-3,-2⟩,⟨-2,0,1,0,0,1,2,0⟩⟩,
  ⟨⟨0,0,1,0,0,1,0,0⟩,⟨-4,2,-1,5,-1,-1,-1,-1⟩,⟨-2,0,1,0,0,1,2,0⟩⟩,
  ⟨⟨0,0,1,0,0,1,0,0⟩,⟨-2,4,1,1,1,1,1,-5⟩,⟨-2,0,1,0,0,1,2,0⟩⟩,
  ⟨⟨0,0,1,0,0,1,0,0⟩,⟨-5,1,3,2,3,3,3,-4⟩,⟨-2,0,1,0,0,1,2,0⟩⟩,
  ⟨⟨0,1,0,1,1,0,1,0⟩,⟨4,0,-3,-3,-5,-3,-1,5⟩,⟨0,-1,0,1,1,0,-1,0⟩⟩,
  ⟨⟨0,1,0,1,1,0,1,0⟩,⟨5,-3,-1,-2,1,-1,-3,2⟩,⟨0,-1,0,1,1,0,-1,0⟩⟩,
  ⟨⟨0,1,0,1,1,0,1,0⟩,⟨3,-2,0,-4,-1,0,1,3⟩,⟨0,-1,0,1,1,0,-1,0⟩⟩,
  ⟨⟨0,1,0,1,1,0,1,0⟩,⟨2,-5,4,-5,5,4,3,0⟩,⟨0,-1,0,1,1,0,-1,0⟩⟩,
  ⟨⟨1,0,0,0,1,0,1,1⟩,⟨5,-1,-4,-1,-4,-4,-4,5⟩,⟨-1,0,0,0,-1,0,1,1⟩⟩,
  ⟨⟨1,0,0,0,1,0,1,1⟩,⟨4,-2,-2,-2,-2,-2,-2,4⟩,⟨-1,0,0,0,-1,0,1,1⟩⟩,
  ⟨⟨1,0,0,0,1,0,1,1⟩,⟨3,-4,1,-3,2,1,0,2⟩,⟨-1,0,0,0,-1,0,1,1⟩⟩,
  ⟨⟨1,0,0,0,1,0,1,1⟩,⟨1,-3,2,-5,0,2,4,3⟩,⟨-1,0,0,0,-1,0,1,1⟩⟩,
  ⟨⟨1,0,0,0,1,0,1,1⟩,⟨2,-5,3,-4,4,3,2,1⟩,⟨-1,0,0,0,-1,0,1,1⟩⟩,
  ⟨⟨1,1,1,1,0,1,0,1⟩,⟨-1,5,-4,5,-4,-4,-4,-1⟩,⟨-1,-1,1,1,2,1,0,-1⟩⟩,
  ⟨⟨1,1,1,1,0,1,0,1⟩,⟨-2,4,-2,4,-2,-2,-2,-2⟩,⟨-1,-1,1,1,2,1,0,-1⟩⟩,
  ⟨⟨1,1,1,1,0,1,0,1⟩,⟨-3,3,0,3,0,0,0,-3⟩,⟨-1,-1,1,1,2,1,0,-1⟩⟩,
  ⟨⟨1,1,1,1,0,1,0,1⟩,⟨-4,2,2,2,2,2,2,-4⟩,⟨-1,-1,1,1,2,1,0,-1⟩⟩,
  ⟨⟨1,1,1,1,0,1,0,1⟩,⟨-5,1,4,1,4,4,4,-5⟩,⟨-1,-1,1,1,2,1,0,-1⟩⟩
]

def dataOK (s : Seed) : Bool :=
  s.e.asList.all (fun e => e == 0 || e == 1) &&
  s.w.asList.all (fun w => decide (-5 ≤ w ∧ w ≤ 5)) &&
  s.c.asList.all (fun c => decide (-2 ≤ c ∧ c ≤ 2)) &&
  (s.c.asList.zip s.e.asList).all (fun (c,e) => c % 2 == e) &&
  decide (plus (A s.w) (scale 6 (D (minus one (scale 2 s.e)))) = zero) &&
  decide (A s.c = D s.e)

theorem seed_data : seeds.length = 18 ∧ seeds.all dataOK = true := by decide

def labels (i : Nat) : List (Int × Int) :=
  seeds.map (fun s => (s.e.asList[i]!, s.w.asList[i]!))
theorem seed_cells_disjoint :
    (List.range 8).all (fun i => decide (labels i).Nodup) = true := by decide

theorem variation_kernel (a b c : Int) : A (variation a b c) = zero := by
  simp [A, variation, zero, V8.mk.injEq]
  omega

def scaledW (s : Seed) (L a b c : Int) : V8 :=
  plus (plus (scale (2*L) s.w) s.c) (scale 2 (variation a b c))
def branchD (s : Seed) (L : Int) : V8 :=
  minus (scale (12*L) (minus one (scale 2 s.e))) s.e

theorem scaled_switch (s : Seed) (hs : s ∈ seeds) (L a b c : Int) :
    plus (A (scaledW s L a b c)) (D (branchD s L)) = zero := by
  simp [seeds] at hs
  rcases hs with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  all_goals subst s
  all_goals simp [scaledW,branchD,A,D,plus,scale,minus,one,variation,zero,V8.mk.injEq] <;> omega

-- Width-q cells stay inside the corresponding branch for h=6(q+3).
theorem scalar_bound (q w c v e : Int)
    (hq : 7 ≤ q) (hw : -5 ≤ w ∧ w ≤ 5) (hc : -2 ≤ c ∧ c ≤ 2)
    (hv : -(q-1) ≤ 2*v ∧ 2*v ≤ q-1) (he : e = 0 ∨ e = 1) :
    -12*(q+3)+e ≤ 2*(q+3)*w+c+2*v ∧
      2*(q+3)*w+c+2*v ≤ 12*(q+3)-e := by
  have hw1 : 0 ≤ (2*(q+3))*(w+5) := Int.mul_nonneg (by omega) (by omega)
  have hw2 : 0 ≤ (2*(q+3))*(5-w) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_add] at hw1
  rw [Int.mul_sub] at hw2
  omega

-- Two distinct integer seed centers in a fixed branch cannot overlap.
theorem scalar_separation (q w w' c c' v v' : Int)
    (hq : 7 ≤ q) (hw : w < w')
    (hc : -2 ≤ c ∧ c ≤ 2) (hc' : -2 ≤ c' ∧ c' ≤ 2)
    (hv : -(q-1) ≤ 2*v ∧ 2*v ≤ q-1)
    (hv' : -(q-1) ≤ 2*v' ∧ 2*v' ≤ q-1) :
    2*(q+3)*w+c+2*v < 2*(q+3)*w'+c'+2*v' := by
  have h : 0 ≤ (2*(q+3))*(w'-w-1) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_sub, Int.mul_sub, Int.mul_one] at h
  omega

#print axioms seed_data
#print axioms seed_cells_disjoint
#print axioms variation_kernel
#print axioms scaled_switch
#print axioms scalar_bound
#print axioms scalar_separation
end EightTradeCritic
