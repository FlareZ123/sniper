import Std
open Lean.Grind
namespace FK66Review9
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
variable {F : Type} [Field F] [IsCharP F 2] [DecidableEq F]

-- Q k is the k-th iterate of the fourth-power automorphism, S k its partial trace.
def Q : Nat → F → F
  | 0, x => x
  | k+1, x => (Q k x)^4

def S : Nat → F → F
  | 0, _ => 0
  | k+1, x => S k x + Q k x

theorem Q_add (k : Nat) (x y : F) : Q k (x+y)=Q k x+Q k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Q,ih]; grind

theorem Q_mul (k : Nat) (x y : F) : Q k (x*y)=Q k x*Q k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Q,ih]; grind

theorem Q_sq (k : Nat) (x : F) : Q k (x^2)=(Q k x)^2 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Q,ih]; grind

theorem Q_four (k : Nat) (x : F) : Q k (x^4)=(Q k x)^4 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Q,ih]

theorem Q_fix (k : Nat) (x : F) (hx : x^4=x) : Q k x=x := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Q,ih,hx]

theorem Q_inj (k : Nat) : Function.Injective (Q k : F → F) := by
  induction k with
  | zero => intro x y h; exact h
  | succ k ih =>
    intro x y h
    simp only [Q] at h
    apply ih
    have hz : (Q k x+Q k y)^4=0 := by grind
    grind

theorem Q_idx (a b : Nat) (x : F) : Q (a+b) x=Q b (Q a x) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change (Q (a+b) x)^4=(Q b (Q a x))^4
    rw [ih]

theorem Q_comm (a b : Nat) (x : F) : Q a (Q b x)=Q b (Q a x) := by
  rw [← Q_idx b a,← Q_idx a b,Nat.add_comm]

theorem S_add (k : Nat) (x y : F) : S k (x+y)=S k x+S k y := by
  induction k with
  | zero => simp only [S]; grind
  | succ k ih => simp only [S,ih,Q_add]; grind

theorem S_tel (k : Nat) (x : F) : (S k x)^4+S k x=Q k x+x := by
  induction k with
  | zero => simp only [S,Q]; grind
  | succ k ih => simp only [S,Q]; grind

theorem S_append (a b : Nat) (x : F) : S (a+b) x=S a x+Q a (S b x) := by
  induction b with
  | zero => simp only [S,Nat.add_zero,Q_fix _ (0:F) (by grind)]; grind
  | succ b ih =>
    rw [Nat.add_succ,S,ih,S,Q_add,Q_idx,Q_comm b a]
    grind

theorem S_comm (a b : Nat) (x : F) : S a (Q b x)=Q b (S a x) := by
  induction a with
  | zero => simp only [S,Q_fix _ (0:F) (by grind)]
  | succ a ih => rw [S,ih,Q_comm a b,S,Q_add]

theorem S_fixed_cases (k : Nat) (u : F) (hu : u^4=u) : S k u=0 ∨ S k u=u := by
  induction k with
  | zero => exact Or.inl rfl
  | succ k ih =>
    rw [S,Q_fix _ _ hu]
    rcases ih with h|h <;> grind

-- Parameter k=m-1; e=2m=2(k+1). The closure holds in F_(4^e).
def E (k : Nat) : Nat := (k+1)+(k+1)
def T (k : Nat) (x : F) : F := S (E k) x
def H (k : Nat) (x : F) : F := Q (k+1) x+x

theorem Tfixed (k : Nat) (x : F) (hclose : ∀ z : F, Q (E k) z=z) :
    (T k x)^4=T k x := by
  have h := S_tel (E k) x
  unfold T
  rw [hclose] at h
  grind

theorem T_half (k : Nat) (x : F) :
    T k x= S (k+1) x + Q (k+1) (S (k+1) x) := by
  unfold T E
  exact S_append _ _ _

theorem T_of_H (k : Nat) (x : F) : T k x=S (k+1) (H k x) := by
  rw [T_half,H,S_add,S_comm]
  grind

theorem H_fixed (k : Nat) (x : F) (hclose : ∀ z : F, Q (E k) z=z) :
    Q (k+1) (H k x)=H k x := by
  unfold H
  rw [Q_add,← Q_idx]
  change Q (E k) x+Q (k+1) x=Q (k+1) x+x
  rw [hclose]
  grind

theorem A_four (k : Nat) (x : F) : (S k x)^4=S (k+1) x+x := by
  have h := S_tel k x
  rw [S]
  grind

theorem preceding (k : Nat) (x : F) : (Q (E k-1) x)^4=Q (E k) x := by
  have hh : E k=(E k-1)+1 := by unfold E; omega
  symm
  calc Q (E k) x = Q ((E k-1)+1) x := congrArg (fun j => Q j x) hh
       _ = _ := rfl

-- Literal displayed Q6.6 polynomial, including the two cancelling terms.
def source (k : Nat) (x : F) : F :=
  let A := S k x
  let B := S (E k-1) x
  let C := S (E k+k) x
  let t := T k x
  A^2+(Q (E k-1) (S (k+1) x))^2+t*C+x*t+t*B^2*A^2+t*C+
    t*C^2*(A^2+B^2)

def reduced (k : Nat) (x : F) : F :=
  let t := T k x
  if t=0 then (Q (E k-1) x)^2 else
    (Q k x)^2+(S (k+1) x)^2+t*S (k+1) x+t^2

theorem source_reduced (k : Nat) (x : F) (hclose : ∀ z : F, Q (E k) z=z) :
    source k x=reduced k x := by
  let A := S k x
  let D := S (k+1) x
  let y := Q (E k-1) x
  let t := T k x
  have ht4 : t^4=t := Tfixed k x hclose
  have hA : A^4=D+x := A_four k x
  have hD : D=A+Q k x := rfl
  have hy : y^4=x := by dsimp [y]; rw [preceding,hclose]
  have hB : S (E k-1) x=t+y := by
    have he : E k=(E k-1)+1 := by unfold E; omega
    have hh : S (E k) x = S (E k-1) x + Q (E k-1) x :=
      calc S (E k) x = S ((E k-1)+1) x := congrArg (fun j => S j x) he
           _ = _ := rfl
    change t=S (E k-1) x+y at hh
    grind
  have hC : S (E k+k) x=t+A := by
    rw [S_append,hclose]; rfl
  have hQ : Q (E k-1) D=y+A := by
    have hf : (Q (E k-1) D)^4=(y+A)^4 := by
      rw [preceding,hclose]
      grind
    have hz : (Q (E k-1) D+(y+A))^4=0 := by grind
    grind
  unfold source reduced
  dsimp only
  rw [hB,hC,hQ]
  change A^2+(y+A)^2+t*(t+A)+x*t+t*(t+y)^2*A^2+t*(t+A)+
    t*(t+A)^2*(A^2+(t+y)^2)= (if t=0 then y^2 else (Q k x)^2+D^2+t*D+t^2)
  by_cases ht : t=0
  · rw [if_pos ht]; grind
  · rw [if_neg ht]
    have ht3 : t^3=1 := by grind
    grind

theorem H_reduced (k : Nat) (x : F) (hclose : ∀ z : F, Q (E k) z=z) :
    H k (reduced k x)=(Q k (H k x))^2 := by
  let t := T k x
  let D := S (k+1) x
  have ht4 : t^4=t := Tfixed k x hclose
  have hDt : Q (k+1) D=D+t := by
    have hh := T_half k x
    change t=D+Q (k+1) D at hh
    grind
  have hH := H_fixed k x hclose
  unfold reduced
  change H k (if t=0 then (Q (E k-1) x)^2 else (Q k x)^2+D^2+t*D+t^2) = _
  by_cases ht : t=0
  · rw [if_pos ht]
    have hidx : E k-1=(k+1)+k := by unfold E; omega
    change Q (k+1) ((Q (E k-1) x)^2) + (Q (E k-1) x)^2 = (Q k (H k x))^2
    rw [Q_sq,Q_comm (k+1) (E k-1)]
    -- Use Frobenius additivity before reducing its index on the fixed subfield.
    have hsum : (Q (E k-1) (Q (k+1) x))^2+(Q (E k-1) x)^2 =
        (Q (E k-1) (H k x))^2 := by rw [H,Q_add]; grind
    rw [hsum,hidx,Q_idx,hH]
  · rw [if_neg ht]
    unfold H
    simp only [Q_add,Q_sq,Q_mul,Q_fix _ t ht4,hDt,Q_comm (k+1) k]
    grind

theorem reduced_injective (k : Nat) (hclose : ∀ z : F, Q (E k) z=z) :
    Function.Injective (reduced k : F → F) := by
  intro x y he
  have hH0 := congrArg (H k) he
  rw [H_reduced _ _ hclose,H_reduced _ _ hclose] at hH0
  have hH1 : Q k (H k x)=Q k (H k y) := by
    have hz : (Q k (H k x)+Q k (H k y))^2=0 := by grind
    grind
  have hH : H k x=H k y := Q_inj k hH1
  have ht : T k x=T k y := by rw [T_of_H,T_of_H,hH]
  let u := x+y
  let s := S (k+1) u
  let t := T k x
  have hu : Q (k+1) u=u := by
    dsimp [u]; rw [Q_add]; unfold H at hH; grind
  have hs : s^4=s := by
    have hh := S_tel (k+1) u
    change s^4+s=Q (k+1) u+u at hh
    rw [hu] at hh
    grind
  have ht4 : t^4=t := Tfixed k x hclose
  unfold reduced at he
  rw [← ht] at he
  change (if t=0 then (Q (E k-1) x)^2 else (Q k x)^2+(S (k+1) x)^2+t*S (k+1) x+t^2) =
    (if t=0 then (Q (E k-1) y)^2 else (Q k y)^2+(S (k+1) y)^2+t*S (k+1) y+t^2) at he
  by_cases ht0 : t=0
  · simp only [if_pos ht0] at he
    apply Q_inj (E k-1)
    have hz : (Q (E k-1) x+Q (E k-1) y)^2=0 := by grind
    grind
  · simp only [if_neg ht0] at he
    have heq : (Q k u)^2+s^2+t*s=0 := by
      dsimp [s,u]; rw [Q_add,S_add]; grind
    have heq4 : ((Q k u)^4)^2+s^2+t*s=0 := by
      have hh := congrArg (fun z : F => z^4) heq
      grind
    have hqu : (Q k u)^4=Q k u := by
      have hz : ((Q k u)^4+Q k u)^2=0 := by grind
      grind
    have hu4 : u^4=u := by
      apply Q_inj k
      rw [Q_four,hqu]
    rw [Q_fix k u hu4] at heq
    have hsc : s=0 ∨ s=u := S_fixed_cases (k+1) u hu4
    rcases hsc with h|h <;> grind

theorem source_injective (k : Nat) (hclose : ∀ z : F, Q (E k) z=z) :
    Function.Injective (source k : F → F) := by
  intro x y h
  rw [source_reduced _ _ hclose,source_reduced _ _ hclose] at h
  exact reduced_injective k hclose h

#print axioms source_reduced
#print axioms H_reduced
#print axioms reduced_injective
#print axioms source_injective
end FK66Review9
