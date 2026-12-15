import Std

namespace BinaryMahler141

inductive Carries : List Nat → List Nat → Nat → Nat → Nat → Prop where
  | nil (c : Nat) : Carries [] [] c c 0
  | cons {l b c t f w : Nat} {ls bs : List Nat} :
      l+c = b+2*t → Carries ls bs t f w →
      Carries (l::ls) (b::bs) c f (t+w)

theorem carry_mass {ls bs : List Nat} {c f w : Nat}
    (h : Carries ls bs c f w) : ls.sum + c = bs.sum + f + w := by
  induction h with
  | nil c => simp
  | cons eq tail ih => simp only [List.sum_cons]; omega

theorem carry_zero_general {ls bs : List Nat} {c f w : Nat}
    (h : Carries ls bs c f w) : c = 0 → w = 0 → ls = bs := by
  induction h with
  | nil => simp
  | @cons l b c t f w ls bs eq tail ih =>
    intro hc hw
    have ht : t = 0 := by omega
    have hw' : w = 0 := by omega
    have hl : l = b := by omega
    subst l
    simp [ih ht hw']

theorem carry_zero {ls bs : List Nat} (h : Carries ls bs 0 0 0) : ls = bs :=
  carry_zero_general h rfl rfl

theorem one_carry_local (b b' l l' : Nat)
    (hb : b ≤ 1) (hb' : b' ≤ 1)
    (h : l = b + 2) (h' : l' + 1 = b') :
    b' = 1 ∧ l' = 0 ∧ (l = 2 ∨ l = 3) := by omega

def realRotate (a b : Int) (r : Nat) : Int :=
  if r % 4 = 0 then a else if r % 4 = 1 then -b
  else if r % 4 = 2 then -a else b

theorem rotation_unit_parity (a b : Int) (r : Nat)
    (h : (a+b)%2 = 1) :
    (realRotate a b r)%2 = 1 ↔ b%2 = (r%2 : Nat) := by
  unfold realRotate
  split <;> omega

theorem pi_projection_unit (a b : Int) (r : Nat)
    (h : (a+b)%2 = 1) :
    (realRotate (a-b) (a+b) r)%2 = 1 := by
  unfold realRotate
  split <;> omega

theorem initial_parameters (k : Int) :
    (k * (k+1))%2 = 0 ∧ (2*k+1-k*(k+1))%2 = 1 := by
  have h : (k*(k+1))%2 = 0 := by
    rw [Int.mul_emod, Int.add_emod]
    have hk : k%2 = 0 ∨ k%2 = 1 := by omega
    rcases hk with hk|hk <;> simp [hk]
  omega

def gstep (n : Nat) (u v : Int × Int) : Int × Int :=
  let t : Int := 2*(n:Int)+3
  (-u.1-t*u.2-2*(n:Int)*v.2, t*u.1-u.2+2*(n:Int)*v.1)

def gpairs : Nat → Int × Int × Int × Int
  | 0 => (1,0,0,0)
  | n+1 => let (a,b,c,d) := gpairs n
           let (x,y) := gstep n (a,b) (c,d)
           (x,y,a,b)

def popAux : Nat → Nat → Nat
  | 0, _ => 0
  | fuel+1, n => n%2 + popAux fuel (n/2)

def pop (n : Nat) := popAux (n+1) n

def runsAux : Nat → Nat → Bool → Nat
  | 0, _, _ => 0
  | fuel+1, n, previous =>
    let bit := n%2 == 1
    (if bit && !previous then 1 else 0) + runsAux fuel (n/2) bit

def runs (n : Nat) := runsAux (n+1) n false

def val2 (x : Int) : Nat :=
  let rec loop (y fuel : Nat) : Nat :=
    match fuel with
    | 0 => 0
    | f+1 => if y%2=0 then 1+loop (y/2) f else 0
  loop x.natAbs (x.natAbs.log2+1)

def cert (n : Nat) : Bool :=
  let (a,b,_,_) := gpairs n
  let s := pop n
  let w := 2*(n-s)+s
  let t : Int := (2:Int)^(w/2)
  let gauss := a%t=0 && b%t=0 &&
    (if w%2=0 then ((a/t+b/t)%2=1) else ((a/t)%2=1 && (b/t)%2=1))
  let lower := n-s/2
  gauss && (if s%2=0 || runs n%2=s/2%2 then val2 (a-b)=lower
            else val2 (a-b)>lower)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_sample : (List.range 32).all cert = true := by decide

#print axioms carry_mass
#print axioms carry_zero
#print axioms one_carry_local
#print axioms rotation_unit_parity
#print axioms pi_projection_unit
#print axioms initial_parameters
#print axioms exact_sample

end BinaryMahler141
