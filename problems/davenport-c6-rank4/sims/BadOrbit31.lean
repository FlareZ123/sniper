import Std

namespace BadOrbit31

def parity (x : Nat) : Nat := ((List.range 4).foldl (fun a i => a + ((x / 2^i) % 2)) 0) % 2

def dualMask (w : Nat) : Nat :=
  (List.range 12).foldl (fun a i => if ((List.range 4).foldl (fun s j => s + (w / 2^j % 2) * ((i+4) / 2^j % 2)) 0) % 2 = 1 then a + 2^i else a) 0

def tripleMask (b s : Nat) : Nat := 2^s + 2^(4 + Nat.xor b s) + 2^(8 + Nat.xor b s)

def wt (v : Nat) : Nat := (List.range 12).foldl (fun a i => a + (v / 2^i) % 2) 0

def minOrbit (b s : Nat) : List Nat :=
  ((List.range 16).map (fun w => Nat.xor (tripleMask b s) (dualMask w))).filter (fun t => wt t ≤ 3)

theorem badOrbitOnly : ∀ b : Fin 4, ∀ s : Fin 3, ∀ w : Fin 16,
    wt (Nat.xor (tripleMask b.val (s.val+1)) (dualMask w.val)) ≤ 3 →
    let t := Nat.xor (tripleMask b.val (s.val+1)) (dualMask w.val)
    t = tripleMask b.val 1 ∨ t = tripleMask b.val 2 ∨ t = tripleMask b.val 3 := by decide

theorem badOrbitCount : ∀ b : Fin 4, ∀ s : Fin 3,
    (minOrbit b.val (s.val+1)).length = 3 := by decide

theorem allBadPresent : ∀ b : Fin 4, ∀ s r : Fin 3,
    (minOrbit b.val (s.val+1)).contains (tripleMask b.val (r.val+1)) = true := by decide

theorem badWeightThree : ∀ b : Fin 4, ∀ s : Fin 3,
    wt (tripleMask b.val (s.val+1)) = 3 := by decide

theorem allBadAvoidG : ∀ b : Fin 4, ∀ s : Fin 3, ∀ w : Fin 16,
    wt (Nat.xor (tripleMask b.val (s.val+1)) (dualMask w.val)) ≤ 3 →
    dualMask w.val % 2 = 0 := by decide

theorem dualWeightOnly : ∀ w : Fin 16,
    w.val = 0 ∨ wt (dualMask w.val) = 6 ∨ wt (dualMask w.val) = 8 := by decide

-- A whole-fiber flip changes its contribution to the character weight
-- by 1 - 2*delta, independently of the odd multiplicity 2*m+1.
theorem flipWeight (m d : Int) : (2*m+1-(m+d))-(m+d) = 1-2*d := by omega

theorem residualBasis (m r : Nat) (h : r ≤ m+1) : r+m ≤ 2*m+1 := by omega

-- Fin 5 is the coefficient field's concrete residue representation.
theorem affineConstant : ∀ c a b d e : Fin 5,
    a+b+d+e=1 → a*c+b*c+d*c+e*c=c := by decide

theorem badSum : ∀ c : Fin 5, c ≠ 0 → c+c+c ≠ c := by decide

-- Abstract exact contradiction after the socle pairing and affine substitutions.
theorem substitutedBadOrbit (c x y z : Fin 5) (hc : c ≠ 0)
    (hx : ∃ a b d e : Fin 5, a+b+d+e=1 ∧ x=a*c+b*c+d*c+e*c)
    (hy : ∃ a b d e : Fin 5, a+b+d+e=1 ∧ y=a*c+b*c+d*c+e*c)
    (hz : ∃ a b d e : Fin 5, a+b+d+e=1 ∧ z=a*c+b*c+d*c+e*c)
    (hs : x+y+z=c) : False := by
  obtain ⟨a,b,d,e,h,ha⟩ := hx
  obtain ⟨f,g,i,j,h',hb⟩ := hy
  obtain ⟨k,l,m,n,h'',hc'⟩ := hz
  rw [ha, affineConstant c a b d e h, hb, affineConstant c f g i j h', hc', affineConstant c k l m n h''] at hs
  exact badSum c hc hs

#print axioms badOrbitOnly
#print axioms badOrbitCount
#print axioms allBadPresent
#print axioms badWeightThree
#print axioms allBadAvoidG
#print axioms dualWeightOnly
#print axioms flipWeight
#print axioms residualBasis
#print axioms affineConstant
#print axioms badSum
#print axioms substitutedBadOrbit
end BadOrbit31
