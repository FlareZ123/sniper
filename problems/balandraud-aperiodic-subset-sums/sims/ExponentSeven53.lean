import Std

namespace ExponentSeven53
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) : Nat := (m+1)^2/4+1

theorem need_mul_of_square_le (a b q : Nat)
    (hq : 0 < q) (h : (a+1)^2 ≤ q*(b+1)^2) : need a ≤ q*need b := by
  have hb : (b+1)^2 < 4*need b := by unfold need; omega
  have h' := Nat.mul_lt_mul_of_pos_left hb hq
  have hh : (a+1)^2 < 4*(q*need b) := by
    rw [← Nat.mul_assoc, Nat.mul_comm q 4, Nat.mul_assoc] at h'
    exact Nat.lt_of_le_of_lt h h'
  unfold need at *
  omega

theorem small_qcut (a k : Nat) (hk : 0<k) (hk' : k≤5) (ha : 2*k≤3*a) :
    need (a+k) ≤ (k+1)*need a := by
  have hcases : k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl
  · by_cases hs : a=1
    · subst a; decide
    · apply need_mul_of_square_le _ _ 2 (by decide)
      obtain ⟨t,rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
      simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
      omega
  · apply need_mul_of_square_le _ _ 3 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  · apply need_mul_of_square_le _ _ 4 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  · apply need_mul_of_square_le _ _ 5 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+3 := ⟨a-3, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  · apply need_mul_of_square_le _ _ 6 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+4 := ⟨a-4, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

theorem quotient_cut (m k : Nat) (hk : 0<k) (h : 5*k≤3*m) :
    need m ≤ min 7 (k+1)*need (m-k) := by
  have hmk : k≤m := by omega
  have hm : m-k+k=m := by omega
  have ha : 2*k≤3*(m-k) := by omega
  by_cases hsmall : k≤5
  · have hmin : min 7 (k+1)=k+1 := by omega
    rw [hmin]
    have ht := small_qcut (m-k) k hk hsmall ha
    simpa only [hm] using ht
  · have hmin : min 7 (k+1)=7 := by omega
    rw [hmin]
    apply need_mul_of_square_le _ _ 7 (by decide)
    have h1 : 2*(m+1)≤5*(m-k+1) := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have h3 : 4*(m+1)^2≤25*(m-k+1)^2 := by
      simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2
    omega

theorem cutoff_step (m : Nat) (hm : 150≤m) : 1000*need (m+5) ≤ 1331*need m := by
  have h : 1000*((m+6)^2+4)≤1331*(m+1)^2 := by
    obtain ⟨t,rfl⟩ : ∃ t,m=t+150 := ⟨m-150,by omega⟩
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  unfold need
  rw [show m+5+1=m+6 by omega]
  omega

theorem cutoff (m : Nat) (hm : 150≤m) : need m*10^(3*m/5+1)≤11^(3*m/5+1) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hsmall : m<155
    · have h : m=150 ∨ m=151 ∨ m=152 ∨ m=153 ∨ m=154 := by omega
      rcases h with rfl | rfl | rfl | rfl | rfl <;> decide
    · have hm0 : 150≤m-5 := by omega
      have hp := ih (m-5) (by omega) hm0
      have hs := cutoff_step (m-5) hm0
      have hm' : m-5+5=m := by omega
      have he : 3*m/5+1=(3*(m-5)/5+1)+3 := by omega
      rw [he,Nat.pow_add 10 _ 3,Nat.pow_add 11 _ 3]
      rw [hm'] at hs
      change need m*(10^(3*(m-5)/5+1)*1000) ≤ 11^(3*(m-5)/5+1)*1331
      calc
        need m*(10^(3*(m-5)/5+1)*1000) = (1000*need m)*10^(3*(m-5)/5+1) := by ac_rfl
        _ ≤ (1331*need (m-5))*10^(3*(m-5)/5+1) := Nat.mul_le_mul_right _ hs
        _ = 1331*(need (m-5)*10^(3*(m-5)/5+1)) := Nat.mul_assoc _ _ _
        _ ≤ 1331*11^(3*(m-5)/5+1) := Nat.mul_le_mul_left _ hp
        _ = 11^(3*(m-5)/5+1)*1331 := Nat.mul_comm _ _

def poly (u : Int) : Int := 64*u^6 - 80*u^4*1000^2 + 24*u^2*1000^4 - 1000^6

theorem root_signs : poly 900*poly 901<0 ∧ poly 623*poly 624<0 ∧ poly 222*poly 223<0 := by decide

def subsums (xs : List Nat) : List Nat := xs.foldl (fun B x => (B++B.map (fun y => (x+y)%7)).eraseDups) [0]
def pick (mask : Nat) : List Nat := (List.range 6).filterMap (fun i => if mask.testBit i then some (i+1) else none)
def hasOpp (xs : List Nat) : Bool := xs.any (fun x => xs.contains (7-x))

theorem line_check : ∀ mask : Fin 64,
    let xs := pick mask.val
    let n := xs.length
    let z := (subsums xs).length
    z<7 → n≤3 ∧ need n≤z ∧ (n=3 → hasOpp xs=true) := by decide

def fixedBound (n j : Nat) : Nat :=
  let u := (n+1)/2
  let v := n/2
  min 7 (((List.range (u+1)).filter (fun i => decide (i≤j ∧ j-i≤v))).foldl (fun z i => max z (i*(u-i)+(j-i)*(v-(j-i))+1)) 0)

def fiberBound (a b c e q : Nat) : Nat :=
  ((List.range (b+1)).flatMap (fun j => (List.range (c+1)).flatMap (fun k =>
    ((List.range (e+1)).filter (fun l => (j+2*k+3*l)%7==q)).map (fun l => min 7 (need a+(fixedBound b j-1)+(fixedBound c k-1)+(fixedBound e l-1)))))).foldl max 0

def planeBound (a b c e : Nat) : Nat := (List.range 7).foldl (fun s q => s+fiberBound a b c e q) 0

theorem plane_check : ∀ a b c e : Fin 12,
    ((a.val=2 ∧ (a.val+b.val+c.val+e.val=9 ∨ a.val+b.val+c.val+e.val=10 ∨ a.val+b.val+c.val+e.val=11)) ∨ (a.val=3 ∧ a.val+b.val+c.val+e.val=11)) →
    need (a.val+b.val+c.val+e.val)≤planeBound a.val b.val c.val e.val := by decide

#print axioms quotient_cut
#print axioms cutoff_step
#print axioms cutoff
#print axioms root_signs
#print axioms line_check
#print axioms plane_check
end ExponentSeven53
