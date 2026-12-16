import Std
namespace OdakeDual19
set_option maxHeartbeats 10000000

section Matrix
variable {K : Type} [Lean.Grind.CommRing K]

abbrev Mat (K : Type) (n : Nat) := Fin n → Fin n → K

def diag (v : Fin n → K) : Mat K n := fun i j => if i=j then v j else 0
def leftDiag (v : Fin n → K) (m : Mat K n) : Mat K n := fun i j => v i*m i j
def rightDiag (m : Mat K n) (v : Fin n → K) : Mat K n := fun i j => m i j*v j
def comm (v : Fin n → K) (m : Mat K n) : Mat K n := fun i j => leftDiag v m i j-rightDiag m v i j

theorem factorRoots (p m : K) : p^2 = (-p*m)+p*(p+m) ∧ m^2 = (-p*m)+m*(p+m) := by grind

-- All entries of the finite closure (4.15), in its diagonal H basis.
-- The interpolating polynomials are needed only at these spectral values.
-- e is extended to formal indices -1 and N+1, exactly as in the source.
theorem dualClosure {n : Nat} (e : Int → K) (M : Mat K n)
    (r0 r1 rm : K → K)
    (hband : ∀ i j : Fin n, i≠j → (i.val:Int)≠(j.val:Int)+1 → (i.val:Int)≠(j.val:Int)-1 → M i j=0)
    (h0 : ∀ j : Fin n, r0 (e j.val) = (e ((j.val:Int)+1)-e j.val)*(e j.val-e ((j.val:Int)-1)))
    (h1 : ∀ j : Fin n, r1 (e j.val) = e ((j.val:Int)+1)-2*e j.val+e ((j.val:Int)-1))
    (hm : ∀ j : Fin n, rm (e j.val) = -r0 (e j.val)*M j j) :
    comm (fun i => e i.val) (comm (fun i => e i.val) M) =
      fun i j => rightDiag M (fun j => r0 (e j.val)) i j +
        rightDiag (comm (fun i => e i.val) M) (fun j => r1 (e j.val)) i j +
        diag (fun j => rm (e j.val)) i j := by
  funext i j
  simp only [comm, leftDiag, rightDiag, diag]
  rw [h0 j, h1 j, hm j, h0 j]
  by_cases h : i=j
  · subst i; simp; grind
  · simp only [ite_eq_right h]
    by_cases hp : (i.val:Int)=(j.val:Int)+1
    · have hE : e i.val=e ((j.val:Int)+1) := congrArg e hp
      rw [hE]; grind
    · by_cases hm' : (i.val:Int)=(j.val:Int)-1
      · have hE : e i.val=e ((j.val:Int)-1) := congrArg e hm'
        rw [hE]; grind
      · rw [hband i j h hp hm']; grind

end Matrix

section EndpointFreedom
variable {K : Type} [Lean.Grind.Field K]

-- Necessity at an interior site, using two distinct nonzero entries.
theorem twoOffdiagUniqueness (p m ap am r0 r1 : K)
    (hp : ap≠0) (hm : am≠0) (hpm : p≠m)
    (h1 : p^2*ap=ap*r0+p*ap*r1)
    (h2 : m^2*am=am*r0+m*am*r1) :
    r1=p+m ∧ r0= -p*m := by
  have h1' : p^2=r0+p*r1 := by grind
  have h2' : m^2=r0+m*r1 := by grind
  have h : (p-m)*(r1-p-m)=0 := by grind
  grind

-- A free change t to the missing endpoint root does not alter the
-- required equation for the only actual offdiagonal gap p.
theorem endpointFreedom (p m t b : K) :
    p^2=(-p*(m+t))+p*(p+m+t) ∧
    b*(-p*(m+t))+(p*(m+t)*b)=0 := by grind

end EndpointFreedom

-- Divided-difference product identity without dividing by the node gap.
theorem productIdentity (fa fb ga gb da db gap : Rat)
    (hf : fa-fb=gap*da) (hg : ga-gb=gap*db) :
    fa*ga-fb*gb=gap*(da*(ga+gb)/2+db*(fa+fb)/2) := by grind

-- Symmetric node data for R and qR; t is the shifted denominator coordinate.
theorem racahNodes (x D : Rat) :
    let t := x*(x+D-1)
    let a := x*(x+D)
    let b := (x-1)*(x+D-1)
    a+b=2*t+1-D ∧ a*b=t^2-D*t := by grind

theorem qRacahNodes (u v q D : Rat) (_hq : q≠0) (huv : u*v=D/q) :
    let t := u+v-1-D/q
    let a := u+q*v-1-D
    let b := q*u+v-1-D
    let s := t+1+D/q
    a+b=(1+q)*s-2*(1+D) ∧
      a*b=q*s^2+(q-1)^2*D/q-(1+D)*(1+q)*s+(1+D)^2 := by grind

-- Triangular degree semigroup: each d>=m has precisely a quotient/residue
-- representation and hence the indicated standard monomial degree.
theorem degreeNormalForm (m d : Nat) (hm : 0<m) (hd : m≤d) :
    ∃ a r : Nat, 0<a ∧ r<m ∧ d=a*m+r ∧
      ∀ a' r' : Nat, r'<m → d=a'*m+r' → a'=a ∧ r'=r := by
  refine ⟨d/m,d%m,?_,Nat.mod_lt d hm,?_,?_⟩
  · exact Nat.div_pos hd hm
  · have hh := Nat.mod_add_div d m
    rw [Nat.mul_comm m (d/m)] at hh
    omega
  · intro a' r' hr' h
    have hq : (a'*m+r')/m=a' := by
      rw [Nat.mul_comm a' m, Nat.mul_add_div hm]
      rw [Nat.div_eq_of_lt hr',Nat.add_zero]
    have he : a'=d/m := by rw [h,hq]
    subst a'
    have hh := Nat.mod_add_div d m
    rw [Nat.mul_comm m (d/m)] at hh
    omega

#print axioms factorRoots
#print axioms dualClosure
#print axioms twoOffdiagUniqueness
#print axioms endpointFreedom
#print axioms productIdentity
#print axioms racahNodes
#print axioms qRacahNodes
#print axioms degreeNormalForm
end OdakeDual19
