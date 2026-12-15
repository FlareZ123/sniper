import Std

/-- The two signed moment polynomials, with the exceptional types marked. -/
theorem signed23_polynomials : ∀ i j : Fin 35,
    let x : Int := (i.val : Int)-17
    let y : Int := (j.val : Int)-17
    let z := x*y
    x%4=3 → y%4=3 → -17<=z → z<=17 →
    z^2-x^2-y^2-4*(z+x+y)-3 = (if z = -15 ∧ x ≠ -1 ∧ y ≠ -1 then 256 else 0) ∧
    x+y+z+1 = (if x=3 ∧ y=3 then 16 else if z = -15 ∧ x ≠ -1 ∧ y ≠ -1 then -16 else 0) := by decide

theorem signed23_principal : (17:Int)^2-23^2-23^2-4*(17+23+23)-3 = -1024 ∧
    23+23+17+1=64 := by decide

theorem signed23_rank_quotient : ∀ s : Fin 10,
    18*2^s.val <= 64 → s.val<=1 := by decide

theorem signed23_energy_256 (q s k f : Nat)
    (hq : 46<=q) (hk : k%4=0) (h1 : f+1=q+4*s+k)
    (h2 : 2*q <= 28+12*s+k) : 69<=f := by omega

theorem signed23_energy_128_weak (q s k f : Nat)
    (hq : 72<=q) (h1 : f+5=q+4*s+2*k)
    (h2 : 2*q <= 44+12*s+2*k) : 101<=f := by omega

theorem signed23_energy_128_strong (q s k f : Nat)
    (hq : 84<=q) (h1 : f+5=q+4*s+2*k)
    (h2 : 2*q <= 44+12*s+2*k) : 121<=f := by omega

/-- All feasible peak/energy profiles for mass17, at least eight entries. -/
def partsFuel : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n=0 then [[]] else []
  | _+1, 0, _ => [[]]
  | fuel+1, n+1, lower => (List.range (n+1)).flatMap fun i =>
      if lower <= i+1 then (partsFuel fuel (n-i) (i+1)).map (fun xs => (i+1)::xs)
      else []

def partitionsFrom (n lower : Nat) : List (List Nat) := partsFuel n n lower

def sqMass (p : List Nat) : Nat := (p.map (fun x => x*x)).sum

def subsetCount (p : List Nat) (k : Nat) : Nat :=
  match p with
  | [] => if k=0 then 1 else 0
  | x::xs => subsetCount xs k + (if x<=k then subsetCount xs (k-x) else 0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem mass17_profiles_256 :
    ((partitionsFrom 17 1).filter (fun p => p.length>=8 && sqMass p>=69)).map
      (fun p => (p,sqMass p,subsetCount p 4,p.count 1)) =
    [([1,1,1,1,1,1,1,1,1,8],73,126,9),
     ([1,1,1,1,1,1,1,1,9],89,70,8),
     ([1,1,1,1,1,1,1,2,8],75,56,7),
     ([1,1,1,1,1,1,1,10],107,35,7),
     ([1,1,1,1,1,1,2,9],91,30,6),
     ([1,1,1,1,1,1,3,8],79,21,6),
     ([1,1,1,1,1,1,4,7],71,16,6),
     ([1,1,1,1,1,2,2,8],77,26,5)] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem mass17_profiles_128 :
    ((partitionsFrom 17 1).filter (fun p => p.length>=7 && sqMass p>=121)) =
      [[1,1,1,1,1,1,11]] := by decide

theorem mass17_peak_bound_256 (p g c4 c1 : Nat)
    (h : (p,c4,c1) = (10,35,7) ∨ (p,c4,c1) = (9,30,6) ∨
      (p,c4,c1) = (8,21,6) ∨ (p,c4,c1) = (7,16,6) ∨
      (p,c4,c1) = (8,26,5)) (hg : p<=g) (hb : 16*g<=4+2*(c4+c1)) : False := by
  rcases h with h|h|h|h|h <;> simp_all <;> omega

theorem final_8_ones (q g k : Nat) (hq : 46<=q) (hg : 8<=g)
    (h : 78=q+4*g+k/2) : q=46 ∧ g=8 ∧ k/2=0 := by omega

theorem final_8_two (q g k : Nat) (hq : 46<=q) (hg : 8<=g)
    (hb : 16*g<=130) (hk : k%8=0) (h : 80=q+4*g+k/2) :
    q=48 ∧ g=8 ∧ k=0 := by omega

theorem final_9_offorigin (s g k : Nat) (hs : s<=5) (hk : k<=16)
    (hg : g=s+1+k/8) : g<=8 := by omega

theorem final_9_origin (g : Nat) (hg : 10<=g) (h : 16*g<=4+140) : False := by omega

theorem no_even_positive_definite : ∀ r : Fin 33,
    r.val*r.val+32-r.val > 8*r.val+6 := by decide

#print axioms signed23_polynomials
#print axioms signed23_principal
#print axioms signed23_rank_quotient
#print axioms signed23_energy_256
#print axioms signed23_energy_128_weak
#print axioms signed23_energy_128_strong
#print axioms mass17_profiles_256
#print axioms mass17_profiles_128
#print axioms mass17_peak_bound_256
#print axioms final_8_ones
#print axioms final_8_two
#print axioms final_9_offorigin
#print axioms final_9_origin
#print axioms no_even_positive_definite
