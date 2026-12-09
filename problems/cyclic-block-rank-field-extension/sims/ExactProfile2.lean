import Std
open Lean.Grind

/- Pointwise, arbitrary additive-group certificate for the exact discrepancy
   construction. No matrix multiplication commutativity is assumed. The
   subspace dimension and basis-extension parts of the theorem are proved
   separately in the manuscript. -/
namespace ExactProfile2

structure AddMap (A B : Type) [IntModule A] [IntModule B] where
  run : A → B
  map_add : ∀ a b, run (a+b) = run a + run b

variable {E W : Type} [IntModule E] [IntModule W]

theorem AddMap.map_zero (f : AddMap E W) : f.run 0 = 0 := by
  have h := f.map_add 0 0
  rw [AddCommMonoid.add_zero] at h
  grind

theorem AddMap.map_sub (f : AddMap E W) (x y : E) :
    f.run (x-y) = f.run x - f.run y := by
  have h : (x-y)+y=x := by grind
  have h' := f.map_add (x-y) y
  rw [h] at h'
  grind

def frame (X : E → E) (Y : AddMap E W) (v : E) : E × W :=
  (X v, Y.run (X v))

def decoder (Xi : E → E) (Y : AddMap E W) (C : AddMap W E)
    (v : E × W) : E := Xi (v.1 + C.run (Y.run v.1 - v.2))

def discrepancy (C : AddMap W E) (Y : AddMap E W) (z : W) : E × W :=
  (C.run z, z + Y.run (C.run z))

def quotient (Y : AddMap E W) (v : E × W) : W := v.2 - Y.run v.1

theorem decode_own (X Xi : E → E) (Y : AddMap E W) (C : AddMap W E)
    (hX : ∀ v, Xi (X v)=v) (v : E) : decoder Xi Y C (frame X Y v)=v := by
  unfold decoder frame
  change Xi (X v + C.run (Y.run (X v) - Y.run (X v))) = v
  have hz : Y.run (X v) - Y.run (X v)=0 := by grind
  rw [hz,C.map_zero]
  have he : X v + 0 = X v := by grind
  rw [he,hX]

theorem decode_next (X Xn Xi P : E → E) (Y Yn L : AddMap E W)
    (C : AddMap W E) (hX : ∀ v, Xi (X v)=v)
    (hP : ∀ v, P (Xn v)=X v)
    (hC : ∀ v, P v=v-C.run (L.run v))
    (hY : ∀ v, Yn.run v=Y.run v+L.run v) (v : E) :
    decoder Xi Y C (frame Xn Yn v)=v := by
  change Xi (Xn v + C.run (Y.run (Xn v)-Yn.run (Xn v)))=v
  rw [hY,C.map_sub]
  have h := C.map_add (Y.run (Xn v)) (L.run (Xn v))
  have hp := hP v
  rw [hC] at hp
  have eq : Xn v + (C.run (Y.run (Xn v)) - C.run (Y.run (Xn v) + L.run (Xn v))) = X v := by grind
  rw [eq,hX]

theorem discrepancy_factor (X Xn P : E → E) (Y Yn L : AddMap E W)
    (C : AddMap W E) (hP : ∀ v, P (Xn v)=X v)
    (hC : ∀ v, P v=v-C.run (L.run v))
    (hY : ∀ v, Yn.run v=Y.run v+L.run v) (v : E) :
    ((frame Xn Yn v).1-(frame X Y v).1,
     (frame Xn Yn v).2-(frame X Y v).2) = discrepancy C Y (L.run (Xn v)) := by
  have hp := hP v
  rw [hC] at hp
  unfold frame discrepancy
  apply Prod.ext
  · change Xn v-X v=C.run (L.run (Xn v))
    grind
  · change Yn.run (Xn v)-Y.run (X v)=L.run (Xn v)+Y.run (C.run (L.run (Xn v)))
    rw [hY,← hp,Y.map_sub]
    grind

theorem quotient_extract (C : AddMap W E) (Y : AddMap E W) (z : W) :
    quotient Y (discrepancy C Y z)=z := by
  unfold quotient discrepancy
  change (z+Y.run (C.run z))-Y.run (C.run z)=z
  grind

theorem discrepancy_injective (C : AddMap W E) (Y : AddMap E W) :
    Function.Injective (discrepancy C Y) := by
  intro a b h
  have he := congrArg (quotient Y) h
  rw [quotient_extract,quotient_extract] at he
  exact he

theorem quotient_frame_zero (X : E → E) (Y : AddMap E W) (v : E) :
    quotient Y (frame X Y v)=0 := by
  unfold quotient frame
  change Y.run (X v)-Y.run (X v)=0
  grind

theorem common_image_zero (X : E → E) (C : AddMap W E) (Y : AddMap E W)
    (z : W) (v : E) (h : discrepancy C Y z = frame X Y v) : z=0 := by
  have he := congrArg (quotient Y) h
  rw [quotient_extract,quotient_frame_zero] at he
  exact he

-- A noncommuting cycle, with the ordered product represented by recursion.
def steps (Xs : List (E → E)) (v : E) : E := Xs.foldl (fun u X => X u) v

def diffSum (v : E) : List E → E
  | [] => 0
  | x::xs => x-v+diffSum x xs

def endPoint (v : E) : List E → E
  | [] => v
  | x::xs => endPoint x xs

theorem telescope (v : E) (xs : List E) : diffSum v xs = endPoint v xs-v := by
  induction xs generalizing v with
  | nil => simp [diffSum,endPoint]; grind
  | cons x xs ih =>
    simp only [diffSum,endPoint,ih]
    grind

-- Chain-rank argument in the square transition: if x_1 = 0 and each
-- successive coefficient is its predecessor's negative, all vanish.
theorem chain_kernel (x : Nat → E) (n : Nat) (h0 : x 0=0)
    (hstep : ∀ i, i<n → x (i+1) + x i=0) :
    ∀ i, i≤n → x i=0 := by
  intro i hi
  induction i with
  | zero => exact h0
  | succ i ih =>
    have hp := ih (by omega)
    have he := hstep i (by omega)
    grind

-- Binary companion matrix I+C, C e_i=e_(i+1), C e_n=e_1+e_2.
-- The displayed linear equations are its homogeneous equations in char 2;
-- the deduction works over any additive group with these equations.
theorem companion_kernel (x : Nat → E) (n : Nat) (hn : 2≤n)
    (h1 : x 0 + x (n-1)=0)
    (h2 : x 1 + (x 0 + x (n-1))=0)
    (hs : ∀ i, 1≤i → i+1<n → x (i+1)+x i=0) :
    ∀ i, i<n → x i=0 := by
  have hz : x 1=0 := by grind
  have htail := chain_kernel (fun j => x (j+1)) (n-2) hz (by
    intro j hj
    exact hs (j+1) (by omega) (by omega))
  have hlast : x (n-1)=0 := by
    have he := htail (n-2) (by omega)
    have eq : n-2+1=n-1 := by omega
    change x (n-2+1)=0 at he
    rw [eq] at he
    exact he
  have hzero : x 0=0 := by grind
  intro i hi
  cases i with
  | zero => exact hzero
  | succ j => exact htail j (by omega)

-- The rank-one inverse coefficient and product action. Field inverse is
-- used only with a nonzero pivot; these are scalar coefficient equations,
-- not an assumption that vector-space endomorphisms commute.
theorem reflection_inverse_coefficient {F : Type} [Field F] (a b : F)
    (h : (1+a)*b=1) : 1-b-a*b=0 := by grind

theorem reflection_two_sided {F : Type} [Field F] (a b u : F)
    (h : (1+a)*b=1) : u - b*(u+a*u) = 0 := by
  have hc : u*((1+a)*b)=u := by rw [h]; grind
  grind

theorem exact_profile_arithmetic (q B S : Nat) :
    B+max B q≤S ↔ 2*B≤S ∧ B+q≤S := by omega

theorem balanced_profile_bound (k S q c : Nat)
    (hk : 3≤k) (hs : 2≤S) (hcap : S≤k*c)
    (hq : k*q≤(k-1)*S) :
    S≤k*min c (min (S/2) (S-q)) := by
  have hq' : q≤S := by
    by_cases hn : q≤S
    · exact hn
    · exfalso
      have hlt : S<q := by omega
      have hh := Nat.mul_lt_mul_of_pos_left hlt (by omega : 0<k)
      have le : k-1≤k := by omega
      have hle := Nat.mul_le_mul_right S le
      omega
  have hhq : S≤k*(S-q) := by
    have hh : k*(S-q)+k*q=k*S := by
      rw [← Nat.mul_add]
      congr 1
      omega
    have hm : (k-1)*S+S=k*S := by
      calc
        (k-1)*S+S = (k-1)*S+1*S := by simp
        _ = k*S := by
          rw [← Nat.add_mul]
          congr 1
          omega
    omega
  have hhalf : S≤k*(S/2) := by
    have h3 : 3*(S/2)≤k*(S/2) := Nat.mul_le_mul_right _ hk
    omega
  by_cases h : c≤min (S/2) (S-q)
  · rwa [Nat.min_eq_left h]
  · rw [Nat.min_eq_right (by omega)]
    by_cases h' : S/2≤S-q
    · rwa [Nat.min_eq_left h']
    · rwa [Nat.min_eq_right (by omega)]

#print axioms AddMap.map_zero
#print axioms AddMap.map_sub
#print axioms decode_own
#print axioms decode_next
#print axioms discrepancy_factor
#print axioms quotient_extract
#print axioms discrepancy_injective
#print axioms quotient_frame_zero
#print axioms common_image_zero
#print axioms telescope
#print axioms chain_kernel
#print axioms companion_kernel
#print axioms reflection_inverse_coefficient
#print axioms reflection_two_sided
#print axioms exact_profile_arithmetic
#print axioms balanced_profile_bound
end ExactProfile2
