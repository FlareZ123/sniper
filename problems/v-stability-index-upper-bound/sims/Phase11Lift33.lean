import Std

namespace Phase11Lift33

abbrev E := Nat × Nat × Nat

def d : Nat := 4224
def u : E := (33,1430,2761)
def v : E := (2340,1560,324)
def a : E := (48647,557051,1055185)
def k : Nat := 393

def plus (x y : E) : E := (x.1+y.1,x.2.1+y.2.1,x.2.2+y.2.2)

def fits (x : E) (n s t p q r : Nat) : Prop :=
  s+t+p+q+r = n ∧
  33*s+2340*t+4224*p ≤ x.1 ∧
  1430*s+1560*t+4224*q ≤ x.2.1 ∧
  2761*s+324*t+4224*r ≤ x.2.2

def inPower (x : E) (n : Nat) : Prop :=
  ∃ s t p q r : Nat, fits x n s t p q r

def possible (x : E) (n s t : Nat) : Bool :=
  decide (33*s+2340*t ≤ x.1 ∧ 1430*s+1560*t ≤ x.2.1 ∧
    2761*s+324*t ≤ x.2.2 ∧
    n ≤ s+t+(x.1-(33*s+2340*t))/4224+
      (x.2.1-(1430*s+1560*t))/4224+(x.2.2-(2761*s+324*t))/4224)

theorem possible_of_fits {x : E} {n s t p q r : Nat} (h : fits x n s t p q r) :
    possible x n s t = true := by
  rcases h with ⟨hn,h0,h1,h2⟩
  have hp : p ≤ (x.1-(33*s+2340*t))/4224 := by
    apply (Nat.le_div_iff_mul_le (by decide : 0 < 4224)).2
    omega
  have hq : q ≤ (x.2.1-(1430*s+1560*t))/4224 := by
    apply (Nat.le_div_iff_mul_le (by decide : 0 < 4224)).2
    omega
  have hr : r ≤ (x.2.2-(2761*s+324*t))/4224 := by
    apply (Nat.le_div_iff_mul_le (by decide : 0 < 4224)).2
    omega
  unfold possible
  apply decide_eq_true
  exact ⟨by omega,by omega,by omega,by omega⟩

def scan (ss : List Nat) : Bool :=
  ss.all (fun s => (List.range 21).all (fun t => !possible a k s t))

-- The first coordinate bounds t<=20; the total length bounds s<=393.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem scan_all : scan (List.range 394) = true := by decide

theorem nonmember : ¬ inPower a k := by
  intro h
  rcases h with ⟨s,t,p,q,r,h⟩
  have hn := h.1
  have hs : s ∈ List.range 394 := List.mem_range.mpr (by unfold k at hn; omega)
  have ht : t ∈ List.range 21 := List.mem_range.mpr (by
    have h0 := h.2.1
    unfold a at h0
    omega)
  have H := (List.all_eq_true.mp scan_all) s hs
  have Ht := (List.all_eq_true.mp H) t ht
  rw [possible_of_fits h] at Ht
  contradiction

theorem previous : inPower a 392 := by
  exact ⟨0,2,10,131,249,by unfold fits; decide⟩
theorem hit_x : inPower (plus a (1,0,0)) 393 := by
  exact ⟨196,9,5,62,121,by unfold fits; decide⟩
theorem hit_y : inPower (plus a (0,1,0)) 393 := by
  exact ⟨186,16,1,63,127,by unfold fits; decide⟩
theorem hit_z : inPower (plus a (0,0,1)) 393 := by
  exact ⟨182,11,4,66,130,by unfold fits; decide⟩

theorem block_x : inPower (plus a (4224,0,0)) 394 := by
  exact ⟨371,17,0,0,6,by unfold fits; decide⟩
theorem block_y : inPower (plus a (0,4224,0)) 394 := by
  exact ⟨381,10,3,0,0,by unfold fits; decide⟩
theorem block_z : inPower (plus a (0,0,4224)) 394 := by
  exact ⟨383,6,5,0,0,by unfold fits; decide⟩
theorem block_u : inPower (plus a u) 394 := by
  exact ⟨0,6,8,130,250,by unfold fits; decide⟩
theorem block_v : inPower (plus a v) 394 := by
  exact ⟨9,0,12,129,244,by unfold fits; decide⟩

def mixed (s t : Nat) : E :=
  (33*s+2340*t,1430*s+1560*t,2761*s+324*t)

def pureReduced (x : E) (n : Nat) : Prop :=
  ∃ s t p q r : Nat, fits x n s t p q r ∧ 0 < p+q+r

set_option linter.unusedSimpArgs false in
theorem reduction_upper (s t : Nat) (h : s+t=394) : pureReduced (mixed s t) 394 := by
  have hdiv : 32 ≤ s/12+t/11 := by omega
  let i := min 32 (s/12)
  let j := 32-i
  have hi : i ≤ 32 := Nat.min_le_left ..
  have hs : 12*i ≤ s := by
    have H : i ≤ s/12 := Nat.min_le_right ..
    omega
  have hij : i+j=32 := by dsimp [j]; omega
  have ht : 11*j ≤ t := by
    dsimp [i,j] at *
    omega
  refine ⟨s-12*i,t-11*j,3+6*j,130,27+7*i,?_,by omega⟩
  unfold fits mixed
  simp only [Prod.fst,Prod.snd]
  exact ⟨by omega,by omega,by omega,by omega⟩

def lastMixed : E := mixed 383 10

def reducedScan : Bool :=
  (List.range 394).all (fun s => (List.range 16).all (fun t =>
    !(decide (s+t<393) && possible lastMixed 393 s t)))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem reducedScan_pass : reducedScan = true := by decide

theorem reduction_lower : ¬ pureReduced lastMixed 393 := by
  intro h
  rcases h with ⟨s,t,p,q,r,h,hpos⟩
  have hn := h.1
  have hs : s ∈ List.range 394 := List.mem_range.mpr (by omega)
  have ht : t ∈ List.range 16 := List.mem_range.mpr (by
    have h0 := h.2.1
    change 33*s+2340*t+4224*p ≤ 36039 at h0
    omega)
  have hlt : decide (s+t<393) = true := by apply decide_eq_true; omega
  have H := (List.all_eq_true.mp reducedScan_pass) s hs
  have Ht := (List.all_eq_true.mp H) t ht
  rw [hlt,possible_of_fits h] at Ht
  contradiction

theorem defect : a.1+a.2.1+a.2.2-d*k+1 = 852 := by decide

end Phase11Lift33

#print axioms Phase11Lift33.nonmember
#print axioms Phase11Lift33.previous
#print axioms Phase11Lift33.hit_x
#print axioms Phase11Lift33.hit_y
#print axioms Phase11Lift33.hit_z
#print axioms Phase11Lift33.block_x
#print axioms Phase11Lift33.block_y
#print axioms Phase11Lift33.block_z
#print axioms Phase11Lift33.block_u
#print axioms Phase11Lift33.block_v
#print axioms Phase11Lift33.reduction_upper
#print axioms Phase11Lift33.reduction_lower
#print axioms Phase11Lift33.defect
