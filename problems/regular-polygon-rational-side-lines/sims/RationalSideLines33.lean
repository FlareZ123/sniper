import Std

/- Arithmetic cores of the imaginary-quadratic supporting-line classification.
   No complex, geometric or Galois theorem is asserted by this file. -/
namespace RationalSideLines33

def gaps (x y z : Int) : List Int := [x,y,z,y+z,z+x,x+y]

/-- A residue with a unique occurrence would give an isolated determinant term.
    If all six directed gaps repeat, the three circular gaps are necessarily
    equal or a permutation of (t,t,2t). -/
theorem centered_gap_classification (x y z : Int)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h : ∀ a ∈ gaps x y z, 2 ≤ (gaps x y z).count a) :
    (x = y ∧ y = z) ∨ (x = y ∧ z = 2*x) ∨
    (y = z ∧ x = 2*y) ∨ (z = x ∧ y = 2*z) := by
  have hcx := h x (by simp [gaps])
  have hcy := h y (by simp [gaps])
  have hcz := h z (by simp [gaps])
  have ax : x = y ∨ x = z ∨ x = y + z := by
    by_cases hxy : x = y
    · exact Or.inl hxy
    by_cases hxz : x = z
    · exact Or.inr (Or.inl hxz)
    by_cases hxs : x = y+z
    · exact Or.inr (Or.inr hxs)
    have hxzx : x ≠ z+x := by omega
    have hxxy : x ≠ x+y := by omega
    simp [gaps, Ne.symm hxy, Ne.symm hxz, Ne.symm hxs, Ne.symm hxzx, Ne.symm hxxy] at hcx
  have ay : y = x ∨ y = z ∨ y = z + x := by
    by_cases hyx : y = x
    · exact Or.inl hyx
    by_cases hyz : y = z
    · exact Or.inr (Or.inl hyz)
    by_cases hys : y = z+x
    · exact Or.inr (Or.inr hys)
    have hyyz : y ≠ y+z := by omega
    have hyxy : y ≠ x+y := by omega
    simp [gaps, Ne.symm hyx, Ne.symm hyz, Ne.symm hys, Ne.symm hyyz, Ne.symm hyxy] at hcy
  have az : z = x ∨ z = y ∨ z = x + y := by
    by_cases hzx : z = x
    · exact Or.inl hzx
    by_cases hzy : z = y
    · exact Or.inr (Or.inl hzy)
    by_cases hzs : z = x+y
    · exact Or.inr (Or.inr hzs)
    have hzyz : z ≠ y+z := by omega
    have hzzx : z ≠ z+x := by omega
    simp [gaps, Ne.symm hzx, Ne.symm hzy, Ne.symm hzs, Ne.symm hzyz, Ne.symm hzzx] at hcz
  omega

theorem short_gap_residues_distinct (n a b : Int) (h : a < b) (h' : b-a < n) :
    a % n ≠ b % n := by
  intro he
  have hmod := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mp he.symm
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ b-a) h'] at hmod
  omega

def orderedDiffs (p q r : Int) : List Int := [q-p,r-p,p-q,r-q,p-r,q-r]
def shifts (p q r : Int) : List Int :=
  [p+q-r,-(p+q-r),p+r-q,-(p+r-q),q+r-p,-(q+r-p)]
def isolated (n p q r d : Int) : Bool :=
  ((orderedDiffs p q r).map (fun a => a % n)).count (d % n) == 1 &&
  !((shifts p q r).map (fun a => a % n)).contains (d % n)

/-- The universal odd-order exclusion: 1,4,16 are squares modulo every odd n;
    at large n the directed difference 3 has no competing residue. -/
theorem squares_large_isolated (n : Int) (hn : 23 ≤ n) :
    isolated n 1 4 16 3 = true := by
  have neq (a : Int) (ha : -19 ≤ a) (hb : a ≤ 19) (hc : a ≠ 3) :
      3 % n ≠ a % n := by
    by_cases hlt : 3 < a
    · exact short_gap_residues_distinct n 3 a hlt (by omega)
    · exact Ne.symm (short_gap_residues_distinct n a 3 (by omega) (by omega))
  simp [isolated, orderedDiffs, shifts,
        Ne.symm (neq (-3) (by omega) (by omega) (by omega)),
        Ne.symm (neq 12 (by omega) (by omega) (by omega)),
        Ne.symm (neq (-12) (by omega) (by omega) (by omega)),
        Ne.symm (neq 15 (by omega) (by omega) (by omega)),
        Ne.symm (neq (-15) (by omega) (by omega) (by omega)),
        neq (-11) (by omega) (by omega) (by omega),
        neq 11 (by omega) (by omega) (by omega),
        neq 13 (by omega) (by omega) (by omega),
        neq (-13) (by omega) (by omega) (by omega),
        neq 19 (by omega) (by omega) (by omega),
        neq (-19) (by omega) (by omega) (by omega)]

-- All exceptional small residues used in the proof, with actual witnesses.
theorem finite_odd_isolation :
    isolated 7 1 2 6 1 = true ∧ isolated 9 1 2 4 2 = true ∧
    isolated 11 1 3 4 1 = true ∧ isolated 13 1 4 16 3 = true ∧
    isolated 17 1 4 16 3 = true ∧ isolated 19 1 4 16 3 = true ∧
    isolated 21 1 4 16 3 = true := by decide

theorem fifteen_all_extra_units :
    isolated 15 1 4 2 2 = true ∧ isolated 15 1 4 7 6 = true ∧
    isolated 15 1 4 8 7 = true ∧ isolated 15 1 4 11 3 = true ∧
    isolated 15 1 4 13 6 = true ∧ isolated 15 1 4 14 3 = true := by decide

theorem original_even_isolation :
    isolated 10 1 3 7 2 = true ∧ isolated 24 1 5 13 4 = true := by decide

/- Polynomial certificates. Lists encode coefficients in Z[X]/(X^n-1).
   Coefficients outside a list are 0. For a primitive seventh root, a
   polynomial of degree <7 with equal coefficients vanishes. For order 18
   use X^9=-1 and X^6=X^3-1; reduce18 computes the remaining six coefficients. -/
def coeff (p : List Int) (k : Nat) : Int := p[k]?.getD 0
def cadd (n : Nat) (p q : List Int) : List Int :=
  (List.range n).map (fun k => coeff p k + coeff q k)
def csub (n : Nat) (p q : List Int) : List Int :=
  (List.range n).map (fun k => coeff p k - coeff q k)
def cmul (n : Nat) (p q : List Int) : List Int :=
  (List.range n).map (fun k =>
    (List.range n).foldl (fun s i => s + coeff p i * coeff q ((k+n-i)%n)) 0)
def shiftNeg (n : Nat) (p : List Int) (j : Nat) : List Int :=
  (List.range n).map (fun k => coeff p ((k+j)%n))
def conj (n : Nat) (p : List Int) : List Int :=
  (List.range n).map (fun k => coeff p ((n-k)%n))
def contactResidual (n j : Nat) (B U Z : List Int) (den : Int) : List Int :=
  let C := shiftNeg n (csub n (cmul n B Z) U) j
  csub n (cadd n C (conj n C)) [2*den]
def equalCoeffs (p : List Int) : Bool := p.all (fun a => a == coeff p 0)

def alpha7 : List Int := [0,1,1,0,1,0,0]
def B7 : List Int := [28,-3,19,10,-2,18]
def U7 : List Int := [-630,-42,-84,-798,756,42]
def contacts7 : List (Int × Int) :=
  [(0,0),(-108,204),(78,-12),(-78,12),(-138,-10),(-141,-72),(-102,-78)]
def contact7 (a b : Int) : List Int := [a,b,b,0,b,0,0]

theorem alpha7_quadratic :
    equalCoeffs (cadd 7 (cadd 7 (cmul 7 alpha7 alpha7) alpha7) [2]) = true := by decide

theorem heptagon_exact_contacts :
    (contacts7.zipIdx.all (fun ((a,b),j) =>
      equalCoeffs (contactResidual 7 j B7 U7 (contact7 a b) 609))) = true := by decide

def reduce18 (p : List Int) : List Int :=
  let q := fun k => coeff p k - coeff p (k+9)
  (List.range 6).map (fun k =>
    if k < 3 then q k - q (k+6) else q k + q (k+3))
def B18 : List Int := [1,1,-1]
-- Contacts multiplied by 3. w=X^3, z0=(4-2w)/3, z1=1, z2=-2+2w.
def contacts18base : List (List Int) := [[4,0,0,-2],[3],[-6,0,0,6]]
def contact18 (j : Nat) : List Int :=
  shiftNeg 18 (contacts18base[j%3]?.getD []) ((18-(3*(j/3))%18)%18)

theorem eighteen_exact_contacts :
    ((List.range 18).all (fun j =>
      reduce18 (contactResidual 18 j B18 [] (contact18 j) 3) == [0,0,0,0,0,0])) = true := by decide

-- R^4 Plucker identity, for the squared norm of a decomposable bivector.
-- This is stated for arbitrary integer coordinates; rational version follows
-- by clearing denominators. The identity itself is also valid over R.
theorem plucker_square_identity (a b c d e f : Int) (h : a*f - b*e + c*d = 0) :
    (a+f)*(a+f) + (b-e)*(b-e) + (c+d)*(c+d) =
      a*a+b*b+c*c+d*d+e*e+f*f := by
  grind

#print axioms centered_gap_classification
#print axioms short_gap_residues_distinct
#print axioms squares_large_isolated
#print axioms finite_odd_isolation
#print axioms fifteen_all_extra_units
#print axioms original_even_isolation
#print axioms alpha7_quadratic
#print axioms heptagon_exact_contacts
#print axioms eighteen_exact_contacts
#print axioms plucker_square_identity
end RationalSideLines33
namespace ThreeSquares33

def sq (a : Nat) := a*a

theorem sq_mod (a m : Nat) : sq a % m = sq (a%m) % m := by
  simp [sq, Nat.mul_mod]

theorem sum_sq_mod (a b c m : Nat) :
    (sq a + sq b + sq c) % m = (sq (a%m)+sq (b%m)+sq (c%m))%m := by
  calc
    _ = ((sq a + sq b)%m + sq c % m)%m := Nat.add_mod _ _ _
    _ = ((sq a%m + sq b%m)%m + sq c % m)%m := by rw [Nat.add_mod (sq a) (sq b) m]
    _ = _ := by rw [sq_mod a m,sq_mod b m,sq_mod c m, ← Nat.add_mod (sq (a%m)) (sq (b%m)) m, ← Nat.add_mod]

theorem seven_sq_mod (s m : Nat) : (7*sq s)%m=(7*sq (s%m))%m := by
  conv => lhs; rw [Nat.mul_mod, sq_mod s m]
  conv => rhs; rw [Nat.mul_mod]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem odd_mod8_table : ∀ a b c s : Fin 8,
    s.val % 2 = 1 → (sq a.val + sq b.val + sq c.val) % 8 ≠ (7*sq s.val)%8 := by decide

theorem zero_mod4_table : ∀ a b c : Fin 4,
    (sq a.val+sq b.val+sq c.val)%4=0 → a.val%2=0 ∧ b.val%2=0 ∧ c.val%2=0 := by decide

theorem even_rhs_mod4 (s : Nat) (he : s%2=0) : (7*sq s)%4=0 := by
  have h : s = 2*(s/2) := by omega
  rw [h]
  unfold sq
  have e : 7 * (2*(s/2)*(2*(s/2))) = 4*(7*((s/2)*(s/2))) := by grind
  rw [e]
  simp

theorem seven_not_three_squares (s a b c : Nat) (hs : 0 < s) :
    sq a + sq b + sq c ≠ 7*sq s := by
  induction s using Nat.strongRecOn generalizing a b c with
  | ind s ih =>
    intro h
    rcases Nat.mod_two_eq_zero_or_one s with he | ho
    · have h4 : (sq a + sq b + sq c)%4=0 := by rw [h,even_rhs_mod4 s he]
      rw [sum_sq_mod] at h4
      have ⟨ha,hb,hc⟩ := zero_mod4_table
        ⟨a%4, Nat.mod_lt _ (by decide)⟩
        ⟨b%4, Nat.mod_lt _ (by decide)⟩
        ⟨c%4, Nat.mod_lt _ (by decide)⟩ h4
      simp only [Nat.mod_mod_of_dvd _ (by decide : 2∣4)] at ha hb hc
      have ea : a=2*(a/2) := by omega
      have eb : b=2*(b/2) := by omega
      have ec : c=2*(c/2) := by omega
      have es : s=2*(s/2) := by omega
      have hp : 0 < s/2 := by omega
      have hlt : s/2 < s := Nat.div_lt_self hs (by decide)
      apply ih (s/2) hlt (a/2) (b/2) (c/2) hp
      have ha' : sq a = 4 * sq (a/2) := by unfold sq; grind
      have hb' : sq b = 4 * sq (b/2) := by unfold sq; grind
      have hc' : sq c = 4 * sq (c/2) := by unfold sq; grind
      have hs' : sq s = 4 * sq (s/2) := by unfold sq; grind
      rw [ha',hb',hc',hs'] at h
      apply Nat.mul_left_cancel (by decide : 0 < 4)
      omega
    · have h8 := congrArg (fun x : Nat => x%8) h
      rw [sum_sq_mod,seven_sq_mod] at h8
      have hs8 : (s%8)%2=1 := by rw [Nat.mod_mod_of_dvd _ (by decide : 2∣8)]; exact ho
      exact odd_mod8_table ⟨a%8,Nat.mod_lt _ (by decide)⟩
        ⟨b%8,Nat.mod_lt _ (by decide)⟩ ⟨c%8,Nat.mod_lt _ (by decide)⟩
        ⟨s%8,Nat.mod_lt _ (by decide)⟩ hs8 h8

#print axioms seven_not_three_squares
end ThreeSquares33
