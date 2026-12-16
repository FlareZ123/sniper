import Std
open Lean.Grind

/-! Independent polynomial moment certificate for the interpolation of
Fernando--Kousik Q6.1 and Q6.3. All checks use the ordinary kernel. -/
namespace FK63Interpolation74
set_option maxHeartbeats 0
set_option maxRecDepth 20000
set_option linter.unusedSectionVars false

section Algebra
variable {F : Type} [Field F] [IsCharP F 2]

def B1 (p r : F) : F := r + r/p + (p+1)/r
def B3 (p r : F) : F := r + (r+1)/(p+1) + p/(r+1)
def traceB (p r : F) : F := B1 p r + B1 (p+1) (r+1)
def den (a b : F) : F := (1+a^2*b)*(1+a⁻¹*b^2)
def jnum (a b : F) : F := b*(a+1)*(b+1)
def anum (a b l : F) : F := 1+a⁻¹*b^2+l*jnum a b
def bnum (a b l : F) : F := 1+a^2*b+l*jnum a b

theorem branch_relation (p r : F) : B3 p r = B1 p r + traceB p r + 1 := by
  unfold traceB B3 B1; grind

theorem trace_factor (p r : F) (hp : p≠0) (hr : r≠0)
    (hp1 : p+1≠0) (hr1 : r+1≠0) :
    traceB p r*(p*r*(p+1)*(r+1))=(p+r^2)*(p^2+r+1) := by
  unfold traceB B1; grind

theorem B1_factor (p r : F) (hp : p≠0) (hr : r≠0) :
    B1 p r * (p*r)=(p+r^2)*(p+1) := by
  unfold B1; grind

theorem reciprocal_conjugation (a b l : F) (ha : a≠0) (hb : b≠0) :
    a^2*b*anum b a⁻¹ l = bnum a b l := by
  unfold anum bnum jnum; grind

-- Small algebraic bridges with explicit cleared-denominator hypotheses.
theorem cancel_right {x y d : F} (hd : d≠0) (h : x*d=y*d) : x=y := by
  have h' := congrArg (fun z => z*d⁻¹) h
  simpa [Semiring.mul_assoc, Field.mul_inv_cancel hd, Semiring.mul_one] using h'

theorem trace_num_aux (a b p r : F) (ha : a≠0)
    (hp : p≠0) (hr : r≠0) (hp1 : p+1≠0) (hr1 : r+1≠0)
    (hpa : p*(a+1)=a) (hra : r*(b+1)=b)
    (hpa1 : (p+1)*(a+1)=1) (hra1 : (r+1)*(b+1)=1) :
    traceB p r * jnum a b = den a b := by
  have ht := trace_factor p r hp hr hp1 hr1
  have hfac1 : (p+r^2)*(a+1)*(b+1)^2=a+b^2 := by grind
  have hfac2 : (p^2+r+1)*(a+1)^2*(b+1)=1+a^2*b := by grind
  have hD : den a b*a=(1+a^2*b)*(a+b^2) := by unfold den; grind
  have hprod : p*r*(p+1)*(r+1)*((a+1)^3*(b+1)^3)=a*jnum a b := by
    calc
      _ = (p*(a+1))*(r*(b+1))*((p+1)*(a+1))*((r+1)*(b+1))*((a+1)*(b+1)) := by
        clear ht hfac1 hfac2 hD hpa hra hpa1 hra1; grind
      _ = _ := by rw [hpa,hra,hpa1,hra1]; unfold jnum; grind
  have H : traceB p r*jnum a b*a = den a b*a := by
    calc
      _ = traceB p r*(a*jnum a b) := by grind
      _ = traceB p r*(p*r*(p+1)*(r+1)*((a+1)^3*(b+1)^3)) := by rw [hprod]
      _ = traceB p r*(p*r*(p+1)*(r+1))*((a+1)^3*(b+1)^3) := by grind
      _ = ((p+r^2)*(p^2+r+1))*((a+1)^3*(b+1)^3) := by rw [ht]
      _ = ((p+r^2)*(a+1)*(b+1)^2)*((p^2+r+1)*(a+1)^2*(b+1)) := by grind
      _ = _ := by rw [hfac1,hfac2,hD]; grind
  exact cancel_right ha H

theorem base_num_aux (a b p r : F) (ha : a≠0)
    (hp : p≠0) (hr : r≠0)
    (hpa : p*(a+1)=a) (hra : r*(b+1)=b)
    (hpa1 : (p+1)*(a+1)=1) : B1 p r * jnum a b = 1+a⁻¹*b^2 := by
  have ht := B1_factor p r hp hr
  have hfac1 : (p+r^2)*(a+1)*(b+1)^2=a+b^2 := by grind
  have hprod : p*r*((a+1)^2*(b+1)^2)=a*jnum a b := by
    calc
      _ = (p*(a+1))*(r*(b+1))*((a+1)*(b+1)) := by grind
      _ = _ := by rw [hpa,hra]; unfold jnum; grind
  apply cancel_right ha
  calc
    _ = B1 p r*(a*jnum a b) := by grind
    _ = B1 p r*(p*r*((a+1)^2*(b+1)^2)) := by rw [hprod]
    _ = B1 p r*(p*r)*((a+1)^2*(b+1)^2) := by grind
    _ = ((p+r^2)*(p+1))*((a+1)^2*(b+1)^2) := by rw [ht]
    _ = ((p+r^2)*(a+1)*(b+1)^2)*((p+1)*(a+1)) := by grind
    _ = _ := by rw [hfac1,hpa1]; grind

theorem rational_bridge (a b : F) (ha : a≠0) (hb : b≠0)
    (ha1 : a+1≠0) (hb1 : b+1≠0) :
    let p:=a/(a+1)
    let r:=b/(b+1)
    traceB p r*jnum a b=den a b ∧ B1 p r*jnum a b=1+a⁻¹*b^2 := by
  dsimp
  have hp0 : a/(a+1)≠0 := by grind
  have hr0 : b/(b+1)≠0 := by grind
  have hp1 : a/(a+1)+1=(a+1)⁻¹ := by grind
  have hr1 : b/(b+1)+1=(b+1)⁻¹ := by grind
  have hp1n : a/(a+1)+1≠0 := by grind
  have hr1n : b/(b+1)+1≠0 := by grind
  have hpa : a/(a+1)*(a+1)=a := by grind
  have hra : b/(b+1)*(b+1)=b := by grind
  have hpa1 : (a/(a+1)+1)*(a+1)=1 := by rw [hp1]; grind
  have hra1 : (b/(b+1)+1)*(b+1)=1 := by rw [hr1]; grind
  exact ⟨trace_num_aux a b _ _ ha hp0 hr0 hp1n hr1n hpa hra hpa1 hra1,
    base_num_aux a b _ _ ha hp0 hr0 hpa hra hpa1⟩

theorem interpolation_aux (a b l p r : F) (hD : den a b≠0)
    (ht : traceB p r*jnum a b=den a b)
    (hbase : B1 p r*jnum a b=1+a⁻¹*b^2) :
    ((1+l)*B1 p r+l*B3 p r)/traceB p r+l=anum a b l/den a b := by
  have htn : traceB p r≠0 := by grind
  have hrel := branch_relation p r
  have hdiv : ((1+l)*B1 p r+l*B3 p r)/traceB p r+l=(B1 p r+l)/traceB p r := by grind
  rw [hdiv]
  apply cancel_right hD
  calc
    _ = (B1 p r+l)*jnum a b := by rw [←ht]; grind
    _ = anum a b l := by unfold anum; grind
    _ = _ := by grind

theorem normalized_interpolation (a b l : F) (ha : a≠0) (hb : b≠0)
    (ha1 : a+1≠0) (hb1 : b+1≠0) (h1 : 1+a^2*b≠0) (h2 : a+b^2≠0) :
    let p:=a/(a+1)
    let r:=b/(b+1)
    ((1+l)*B1 p r + l*B3 p r)/traceB p r+l=anum a b l/den a b := by
  dsimp
  obtain ⟨ht,hbase⟩ := rational_bridge a b ha hb ha1 hb1
  have hD : den a b≠0 := by unfold den; grind
  exact interpolation_aux a b l _ _ hD ht hbase

theorem cyclotomic_root (l : F) (h : 1+l+l^2+l^3+l^4=0) : l^5=1 ∧ l≠1 := by
  constructor <;> grind

theorem q4_cross (v l : F) (hv : v^2+v=1) :
    (v+1+l=0 ∨ v+l=0) ↔ l^2+l=1 := by
  constructor
  · intro H; rcases H with H|H <;> grind
  · intro H
    have H' : (v+l)*(v+l+1)=0 := by grind
    grind

end Algebra

section Digits
-- c_9(j)=C(j+8,9) mod 2 is 1 exactly for residues 1,3,5,7 mod 16.
def coeff (j : Int) : Bool := decide (1 ≤ j%16 ∧ j%16 ≤ 7 ∧ j%2=1)
def delta (l d v : Int) : Int :=
  if l≤2 then -1 else if l≤4 then -2 else if 1-2*(d/5)-v≥0 then -2 else -3

theorem delta_cases (l d v : Int) : delta l d v = -1 ∨ delta l d v = -2 ∨ delta l d v = -3 := by
  unfold delta
  split <;> try (first | exact Or.inl rfl | split <;> try (exact Or.inr (Or.inl rfl)) | skip)
  all_goals split <;> decide

theorem large_digits (q u v l n : Int)
    (hq : 256≤q) (hd1 : -39≤u-2*v) (hd2 : u-2*v≤0)
    (hv1 : 0≤v) (hv2 : v≤18) (hl1 : 1≤l) (hl5 : l≤5)
    (hne : u≠0 ∨ v≠0)
    (hn : 5*n=u-2*v+l*(q+2)) :
    let de := delta l (u-2*v) v
    let T := n+de
    let U := -2*n+l-v-de*q
    0≤T ∧ T≤q ∧ 0≤U ∧ U<q ∧ (T=q → U=0) := by
  have hcase : l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 := by omega
  rcases hcase with h|h|h|h|h
  · subst l; simp [delta] at *; omega
  · subst l; simp [delta] at *; omega
  · subst l; simp [delta] at *; omega
  · subst l; simp [delta] at *; omega
  · subst l
    dsimp [delta]
    by_cases h : v ≤ 1 - 2 * ((u - 2 * v) / 5)
    · simp [h]; omega
    · simp [h]; omega

theorem representative_identity (q u v l n : Int)
    (hn : 5*n=u-2*v+l*(q+2)) :
    (q+2)*(n*(q-2)+l-v)+u+v*q = n*(q*q+1) := by grind

theorem modular_n (q u v l n : Int) (hq : q%16=0)
    (hl1 : 1≤l) (hl5 : l≤5) (hn : 5*n=u-2*v+l*(q+2)) :
    n%16=((u-2*v+2*l)*13)%16 := by
  have hcase : l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 := by omega
  rcases hcase with h|h|h|h|h <;> subst l <;> omega

theorem modular_digits (q u v l n : Int) (hq : q%16=0)
    (hl1 : 1≤l) (hl5 : l≤5) (hn : 5*n=u-2*v+l*(q+2)) :
    let de := delta l (u-2*v) v
    let n0 := ((u-2*v+2*l)*13)%16
    (n+de+1)%16=(n0+de+1)%16 ∧
      (-2*n+l-v-de*q)%16=(-2*n0+l-v)%16 := by
  have hm := modular_n q u v l n hq hl1 hl5 hn
  dsimp
  rcases delta_cases l (u-2*v) v with h|h|h <;> rw [h] <;> omega

def ell (res d : Int) : Int :=
  let inv := if res=1 then 2 else if res=2 then 4 else 1
  1+((-d*inv-1)%5)
theorem ell_correct (res d : Int) (hr : res=1 ∨ res=2 ∨ res=4) :
    1≤ell res d ∧ ell res d≤5 ∧ (d+ell res d*(res+2))%5=0 := by
  rcases hr with h|h|h <;> subst res <;> simp [ell] <;> omega

-- Laurent monomial x^u*y^v*l^j. For A^3 B^6 shift x by +3.
-- u+3 in [0,18], v in [0,18], j in [0,9]. 32x32 slots.
abbrev Exp := Int × Int × Nat
def baseA : List Exp := [(0,0,0),(-1,2,0),(1,2,1),(1,1,1),(0,2,1),(0,1,1)]
def baseB : List Exp := [(0,0,0),(2,1,0),(1,2,1),(1,1,1),(0,2,1),(0,1,1)]
def baseABits : List Nat := baseA.map fun p => (p.1+1).toNat+32*p.2.1.toNat+1024*p.2.2
def baseBBits : List Nat := baseB.map fun p => p.1.toNat+32*p.2.1.toNat+1024*p.2.2
def mulBits (bits : Nat) (shifts : List Nat) : Nat :=
  shifts.foldl (fun r d => Nat.xor r (Nat.shiftLeft bits d)) 0
def powBits (shifts : List Nat) (bits : Nat) : Nat → Nat
  | 0 => bits
  | n+1 => mulBits (powBits shifts bits n) shifts
def encode : Nat := powBits baseBBits (powBits baseABits 1 3) 6
def support : List Exp :=
  let bits := encode
  (List.range 10).flatMap (fun j => (List.range 19).flatMap (fun v =>
    (List.range 19).filterMap (fun u =>
      if bits.testBit (u+32*v+1024*j) then some (Int.ofNat u-3,Int.ofNat v,j) else none)))
def stableHit (res : Int) (p : Exp) : Bool :=
  if p.1=0 ∧ p.2.1=0 then false else
    let d := p.1-2*p.2.1
    let l := ell res d
    let n0 := ((d+2*l)*13)%16
    let de := delta l d p.2.1
    coeff (n0+de+1) && coeff (-2*n0+l-p.2.1)
def finiteHit (q inv : Int) (p : Exp) : Bool :=
  let t := (-(p.1+p.2.1*q)*inv)%(q*q+1)
  coeff (t/q+1) && coeff (t%q)
def counts (hit : Exp → Bool) : List Nat :=
  let S := support
  (List.range 10).map fun j => S.countP (fun p => p.2.2==j && hit p)

theorem support_bounds : support.length=420 ∧ support.all
    (fun p => decide (-39≤p.1-2*p.2.1 ∧ p.1-2*p.2.1≤0 ∧ 0≤p.2.1 ∧ p.2.1≤18 ∧ p.2.2≤9))=true := by decide

theorem stable_res1 : counts (stableHit 1) = [0,11,2,0,2,0,2,8,2,0] := by decide
theorem stable_res2 : counts (stableHit 2) = [0,0,5,3,3,3,3,4,0,4] := by decide
theorem stable_res4 : counts (stableHit 4) = [0,0,2,6,5,4,4,6,0,0] := by decide
theorem finite_res1 : counts (finiteHit 16 100) = [0,11,2,0,2,0,2,8,2,0] := by decide
theorem finite_res2 : counts (finiteHit 32 814) = [0,0,5,3,3,3,3,4,0,4] := by decide
theorem finite_res4 : counts (finiteHit 64 807) = [0,0,2,6,5,4,4,6,0,0] := by decide
theorem finite_inverses : (18*100)%257=1 ∧ (34*814)%1025=1 ∧ (66*807)%4097=1 := by decide

theorem h_bound (q : Int) (hq : 16≤q) : 0<3+6*q ∧ 3+6*q<q*q-1 := by
  have H : 0≤(q-16)*(q+10) := Int.mul_nonneg (by omega) (by omega)
  grind
end Digits

#print axioms reciprocal_conjugation
#print axioms trace_num_aux
#print axioms base_num_aux
#print axioms rational_bridge
#print axioms normalized_interpolation
#print axioms cyclotomic_root
#print axioms q4_cross
#print axioms branch_relation
#print axioms trace_factor
#print axioms B1_factor
#print axioms large_digits
#print axioms representative_identity
#print axioms modular_n
#print axioms modular_digits
#print axioms ell_correct
#print axioms support_bounds
#print axioms stable_res1
#print axioms stable_res2
#print axioms stable_res4
#print axioms finite_res1
#print axioms finite_res2
#print axioms finite_res4
#print axioms finite_inverses
#print axioms h_bound
end FK63Interpolation74
