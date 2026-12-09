import FK98
open Lean.Grind
open FK98
namespace FK66Review98
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
variable {F : Type} [Field F] [IsCharP F 2]

theorem Q_index (a b : Nat) (x : F) : Q (a+b) x=Q a (Q b x) := by
  induction b with
  | zero => rfl
  | succ b ih => rw [Nat.add_succ,Q,ih,Q,Q_four]

theorem S_index (a b : Nat) (x : F) : S (a+b) x=S a x+Q a (S b x) := by
  induction b with
  | zero => simp only [Nat.add_zero,S,Q_fix _ (0:F) (by grind)]; grind
  | succ b ih => rw [Nat.add_succ,S,ih,Q_index,S,Q_add]; grind

theorem Q_inj (m : Nat) : Function.Injective (Q m : F → F) := by
  induction m with
  | zero => intro a b h; exact h
  | succ m ih =>
    intro a b h
    apply ih
    simp only [Q] at h
    have hh : (Q m a+Q m b)^4=0 := by grind
    grind

theorem square_inj : Function.Injective (fun x : F => x^2) := by
  intro a b h
  have he : (a+b)^2=0 := by grind
  grind

def H (m : Nat) (x : F) : F := Q m x+x
def T (m : Nat) (x : F) : F := S m (H m x)

theorem T_eq (m : Nat) (x : F) : T m x=C m (S m x) := by
  simp only [T,H,C,S_add,Q_S]

theorem T_fixed (m : Nat) (x : F) (hc : Q m (Q m x)=x) : (T m x)^4=T m x := by
  rw [T_eq]; exact C_fixed m x hc

theorem Q_T (m : Nat) (x : F) (hc : Q m (Q m x)=x) : Q m (T m x)=T m x := by
  exact Q_fix _ _ (T_fixed m x hc)

theorem Q_D (m : Nat) (x : F) : Q m (S m x)=S m x+T m x := by
  rw [T_eq]; unfold C; grind

theorem H_add (m : Nat) (x y : F) : H m (x+y)=H m x+H m y := by
  simp only [H,Q_add]; grind

theorem Q_H (m l : Nat) (x : F) : H m (Q l x)=Q l (H m x) := by
  simp only [H,Q_add,Q_comm m l]

theorem H_sq (m : Nat) (x : F) : H m (x^2)=(H m x)^2 := by
  simp only [H,Q_sq]; grind

-- y is the inverse fourth-power of x in the extension.
def Y (l : Nat) (x : F) := Q (l+1+l) x

theorem Y_four (l : Nat) (x : F) (hc : Q (l+1) (Q (l+1) x)=x) : (Y l x)^4=x := by
  unfold Y
  change Q (l+1+l+1) x=x
  rw [show l+1+l+1=(l+1)+(l+1) by omega,Q_index,hc]

theorem Q_Y (l : Nat) (x : F) (hc : Q (l+1) (Q (l+1) x)=x) : Q (l+1) (Y l x)=Q l x := by
  unfold Y
  rw [←Q_index (l+1) (l+1+l),show l+1+(l+1+l)=l+((l+1)+(l+1)) by omega,Q_index l ((l+1)+(l+1)),Q_index (l+1) (l+1),hc]

theorem H_Y (l : Nat) (x : F) (hc : Q (l+1) (Q (l+1) x)=x) : H (l+1) (Y l x)=Q l (H (l+1) x) := by
  unfold H
  rw [Q_Y _ _ hc,Q_add]
  unfold Y; rw [Q_index,Q_comm (l+1) l]; grind

-- Simplified polynomial in Agent49's exact manuscript.
noncomputable def G (l : Nat) (x : F) : F := by
  classical
  exact if T (l+1) x=0 then (Y l x)^2 else (Q l x)^2+((S (l+1) x)^2+T (l+1) x*S (l+1) x)+(T (l+1) x)^2

theorem H_G (l : Nat) (x : F) (hc : Q (l+1) (Q (l+1) x)=x) :
    H (l+1) (G l x)=(Q l (H (l+1) x))^2 := by
  by_cases h0 : T (l+1) x=0
  · simp only [G,h0,ite_true]; rw [H_sq,H_Y _ _ hc]
  · simp only [G,h0,ite_false]
    have hD := Q_D (l+1) x
    have ht := Q_T (l+1) x hc
    have hK : H (l+1) ((S (l+1) x)^2+T (l+1) x*S (l+1) x)=0 := by
      simp only [H,Q_add,Q_sq,Q_mul,ht,hD]; grind
    have ht0 : H (l+1) ((T (l+1) x)^2)=0 := by simp only [H,Q_sq,ht]; grind
    rw [H_add,H_add,H_sq,Q_H,hK,ht0]; grind

theorem S_one_zero_or_one (m : Nat) : S m (1:F)=0 ∨ S m (1:F)=1 := by
  induction m with
  | zero => exact Or.inl rfl
  | succ m ih => rw [S,Q_one]; rcases ih with h|h <;> grind

theorem G_injective (l : Nat) (hclose : ∀ x : F, Q (l+1) (Q (l+1) x)=x) :
    Function.Injective (G l : F → F) := by
  intro x z he
  have hh := congrArg (H (l+1)) he
  rw [H_G _ _ (hclose x),H_G _ _ (hclose z)] at hh
  have hH := Q_inj l (square_inj hh)
  have ht : T (l+1) x=T (l+1) z := congrArg (S (l+1)) hH
  by_cases h0 : T (l+1) x=0
  · have hz0 : T (l+1) z=0 := by grind
    simp only [G,h0,hz0,ite_true] at he
    exact Q_inj _ (square_inj he)
  · have hz0 : T (l+1) z≠0 := by grind
    simp only [G,h0,hz0,ite_false] at he
    let u:=x+z
    let s:=S (l+1) u
    let t:=T (l+1) x
    have hu : Q (l+1) u=u := by
      dsimp [u]; rw [Q_add]; unfold H at hH; grind
    have hs : s^4=s := by dsimp [s]; have h := S_tel (l+1) u; grind
    have htf : t^4=t := T_fixed _ _ (hclose x)
    have hdiff : (Q l u)^2+s^2+t*s=0 := by
      dsimp [u,s,t]; rw [Q_add,S_add]; grind
    have hfix : ((Q l u)^2)^4=(Q l u)^2 := by grind
    have hfix2 : (Q l (u^4))^2=(Q l u)^2 := by rw [Q_four]; grind
    have huf : u^4=u := Q_inj l (square_inj hfix2)
    have hqu : Q l u=u := Q_fix _ _ huf
    have hscale : s=u*S (l+1) (1:F) := by
      have hh := S_scale (l+1) u 1 huf
      have e : u*1=u := by grind
      rw [e] at hh
      exact hh
    rcases S_one_zero_or_one (F:=F) (l+1) with hs0|hs1 <;> grind

-- Original displayed Q6.6 polynomial, with the two repeated terms retained.
def source (l : Nat) (x : F) : F :=
  let m:=l+1
  let A:=S l x
  let B:=S (m+m-1) x
  let C:=S (m+m+m-1) x
  let D:=S m x
  let t:=S (m+m) x
  A^2+(Q (m+m-1) D)^2+t*C+x*t+t*B^2*A^2+t*C+t*C^2*(A^2+B^2)

theorem source_eq (l : Nat) (x : F) (hc : Q (l+1) (Q (l+1) x)=x) : source l x=G l x := by
  have ht : S ((l+1)+(l+1)) x=T (l+1) x := by
    rw [S_index,T_eq]; unfold C; grind
  have heB : S ((l+1)+(l+1)-1) x=T (l+1) x+Y l x := by
    rw [show (l+1)+(l+1)-1=l+1+l by omega]
    have hh : S ((l+1)+(l+1)) x=S (l+1+l) x+Y l x := by
      rw [show (l+1)+(l+1)=l+1+l+1 by omega,S,Y]
    rw [ht] at hh; grind
  have heC : S ((l+1)+(l+1)+(l+1)-1) x=T (l+1) x+S l x := by
    rw [show (l+1)+(l+1)+(l+1)-1=(l+1)+(l+1)+l by omega,S_index,ht,Q_index]
    rw [Q_S,Q_S,hc]
  have heY : Q ((l+1)+(l+1)-1) (S (l+1) x)=Y l x+S l x := by
    rw [show (l+1)+(l+1)-1=l+1+l by omega]
    -- Shift the trace sum one step backwards.
    have hh := S_tel (l+1) (Y l x)
    have h1 : (S (l+1) (Y l x))^4=S (l+1) x := by rw [←S_four,Y_four _ _ hc]
    have h2 : Q (l+1) (Y l x)=Q l x := Q_Y _ _ hc
    have h3 : S (l+1) (Y l x)=Y l x+S l x := by
      rw [h2,h1] at hh
      have hD : S (l+1) x=S l x+Q l x := rfl
      grind
    rw [Q_S]
    exact h3
  have hA : (S l x)^4=S (l+1) x+x := by have hh := S_tel l x; rw [S]; grind
  have htf := T_fixed (l+1) x hc
  have hy : (Y l x)^4=x := Y_four _ _ hc
  unfold source
  dsimp
  rw [show (l+1)+(l+1)-1=l+1+l by omega] at heB heY
  rw [show (l+1)+(l+1)+(l+1)-1=(l+1)+(l+1)+l by omega] at heC
  rw [ht,heB,heC,heY]
  unfold G
  split
  · grind
  · rename_i h0
    have ht3 : (T (l+1) x)^3=1 := by grind
    have hD : S (l+1) x=S l x+Q l x := rfl
    have he : Q l x ^ 2 + S (l+1) x ^ 2 = S l x ^ 2 := by grind
    have h2 : T (l+1) x * (S l x ^ 4 + x) = T (l+1) x * S (l+1) x := by grind
    grind

theorem source_injective (l : Nat) (hclose : ∀ x : F, Q (l+1) (Q (l+1) x)=x) :
    Function.Injective (source l : F → F) := by
  intro x y he
  rw [source_eq _ _ (hclose x),source_eq _ _ (hclose y)] at he
  exact G_injective l hclose he

#print axioms source_injective
#print axioms source_eq
#print axioms G_injective
end FK66Review98
