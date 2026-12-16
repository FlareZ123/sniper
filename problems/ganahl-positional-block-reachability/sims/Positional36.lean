import Std

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
namespace Positional36

/-- The selected block exists in the source numeral; its width is l+1. -/
inductive Move : Nat → Nat → Prop where
  | mul (t l A X C : Nat) (hx : X < 10^(l+1)) (hc : C < 10^t)
      (htop : 0 < A ∨ 10^l ≤ X) :
      Move (A*10^(t+l+1)+X*10^t+C) (A*10^(t+l+1)+3*X*10^t+C)
  | div (t l A Y C : Nat) (hy : 3*Y < 10^(l+1)) (hc : C < 10^t)
      (htop : 0 < A ∨ 10^l ≤ 3*Y) :
      Move (A*10^(t+l+1)+3*Y*10^t+C) (A*10^(t+l+1)+Y*10^t+C)

inductive Reach : Nat → Nat → Prop where
  | refl (n) : Reach n n
  | step {n m k} : Reach n m → Move m k → Reach n k

theorem Reach.trans {n m k} (h : Reach n m) (g : Reach m k) : Reach n k := by
  induction g with
  | refl => exact h
  | step _ e ih => exact .step ih e

theorem Reach.single {n m} (h : Move n m) : Reach n m := .step (.refl n) h

/-- Relaxation used only for the necessity argument. It permits extra leading zeros. -/
inductive Weak : Nat → Nat → Prop where
  | mul (t l A X C : Nat) (hx : X < 10^(l+1)) (hc : C < 10^t) :
      Weak (A*10^(t+l+1)+X*10^t+C) (A*10^(t+l+1)+3*X*10^t+C)
  | div (t l A Y C : Nat) (hy : 3*Y < 10^(l+1)) (hc : C < 10^t) :
      Weak (A*10^(t+l+1)+3*Y*10^t+C) (A*10^(t+l+1)+Y*10^t+C)

theorem Move.weak {n m} (h : Move n m) : Weak n m := by
  cases h with
  | mul t l A X C hx hc _ => exact .mul t l A X C hx hc
  | div t l A Y C hy hc _ => exact .div t l A Y C hy hc

def cls (n : Nat) : Nat :=
  match n%40 with
  | 1 | 3 | 9 | 27 => 1
  | 2 | 6 | 14 | 18 | 22 | 26 | 34 | 38 => 2
  | 4 | 8 | 12 | 16 | 24 | 28 | 32 | 36 => 3
  | 5 | 15 | 25 | 35 => 4
  | 7 | 21 | 23 | 29 => 5
  | 11 | 13 | 17 | 19 | 31 | 33 | 37 | 39 => 6
  | _ => 0

theorem cls_mod {a b : Nat} (h : a%40=b%40) : cls a=cls b := by
  simp only [cls, h]

theorem cls_mod40 (a : Nat) : cls (a%40)=cls a := cls_mod (by simp)

private theorem low1_table : ∀ (a : Fin 4) (x : Fin 10),
    cls (10*a.val+x.val) = cls (10*a.val+3*x.val) := by decide
private theorem low2_table : ∀ (a : Fin 2) (x : Fin 40),
    cls (100*a.val+x.val) = cls (100*a.val+3*x.val) := by decide
private theorem tens_table : ∀ (a : Fin 2) (x : Fin 4) (c : Fin 10),
    cls (100*a.val+10*x.val+c.val) = cls (100*a.val+30*x.val+c.val) := by decide

private theorem low1 (a x : Nat) (hx : x<10) :
    cls (10*a+x)=cls (10*a+3*x) := by
  calc
    _ = cls (10*(a%4)+x) := cls_mod (by omega)
    _ = cls (10*(a%4)+3*x) := low1_table ⟨a%4, Nat.mod_lt _ (by decide)⟩ ⟨x,hx⟩
    _ = _ := cls_mod (by omega)

private theorem low2 (a x : Nat) : cls (100*a+x)=cls (100*a+3*x) := by
  calc
    _ = cls (100*(a%2)+x%40) := cls_mod (by omega)
    _ = cls (100*(a%2)+3*(x%40)) := low2_table ⟨a%2, Nat.mod_lt _ (by decide)⟩ ⟨x%40,Nat.mod_lt _ (by decide)⟩
    _ = _ := cls_mod (by omega)

private theorem tens (a x c : Nat) (hc:c<10) :
    cls (100*a+10*x+c)=cls (100*a+30*x+c) := by
  calc
    _ = cls (100*(a%2)+10*(x%4)+c) := cls_mod (by omega)
    _ = cls (100*(a%2)+30*(x%4)+c) := tens_table ⟨a%2, Nat.mod_lt _ (by decide)⟩ ⟨x%4,Nat.mod_lt _ (by decide)⟩ ⟨c,hc⟩
    _ = _ := cls_mod (by omega)

private theorem cls_mul (t l A X C : Nat) (hx : X < 10^(l+1)) (hc : C < 10^t) :
    cls (A*10^(t+l+1)+X*10^t+C)=cls (A*10^(t+l+1)+3*X*10^t+C) := by
  cases t with
  | zero =>
    simp at hc
    subst C
    cases l with
    | zero => simp at hx ⊢; simpa [Nat.mul_comm] using low1 A X hx
    | succ l =>
      have hp : (10:Nat)^(0+(l+1)+1) = 100*10^l := by
        rw [show 0+(l+1)+1 = 2+l by omega,Nat.pow_add]
      simp only [hp, Nat.pow_zero, Nat.mul_one, Nat.add_zero]
      have hA : A*(100*10^l)=100*(A*10^l) := by ac_rfl
      rw [hA]
      exact low2 (A*10^l) X
  | succ t =>
    cases t with
    | zero =>
      have hp : (10:Nat)^(0+1+l+1)=100*10^l := by
        rw [show 0+1+l+1=2+l by omega,Nat.pow_add]
      simp only [hp, Nat.reduceAdd, Nat.pow_one] at hc ⊢
      have hA : A*(100*10^l)=100*(A*10^l) := by ac_rfl
      rw [hA]
      have hX : X*10=10*X := by ac_rfl
      have hY : 3*X*10=30*X := by omega
      rw [hX,hY]
      exact tens (A*10^l) X C hc
    | succ t =>
      have hp : (10:Nat)^((t+1)+1)=100*10^t := by
        rw [show (t+1)+1=2+t by omega,Nat.pow_add]
      simp only [hp]
      apply cls_mod
      have hX : X*(100*10^t)=100*(X*10^t) := by ac_rfl
      have hY : 3*X*(100*10^t)=300*(X*10^t) := by
        calc
          _ = (3*100)*(X*10^t) := by ac_rfl
          _ = _ := rfl
      rw [hX,hY]
      omega

theorem Weak.cls {n m} (h : Weak n m) : cls n=cls m := by
  cases h with
  | mul t l A X C hx hc => exact cls_mul t l A X C hx hc
  | div t l A Y C hy hc => exact (cls_mul t l A Y C (by omega) hc).symm

private theorem zero_table : ∀ a : Fin 40, cls a.val=0 ↔ a.val%10=0 := by decide

theorem cls_zero (n : Nat) : cls n=0 ↔ n%10=0 := by
  rw [← cls_mod40 n]
  have h := zero_table ⟨n%40,Nat.mod_lt _ (by decide)⟩
  simpa only [Nat.mod_mod_of_dvd _ (show 10∣40 by decide)] using h


/-- Weak moves between positive multiples of ten descend to a weak move or identity. -/
private theorem descendMul (t l A X C : Nat) (hx : X < 10^(l+1)) (hc:C<10^t)
    (hz : (A*10^(t+l+1)+X*10^t+C)%10=0) :
    let n := A*10^(t+l+1)+X*10^t+C
    let m := A*10^(t+l+1)+3*X*10^t+C
    n/10=m/10 ∨ Weak (n/10) (m/10) := by
  dsimp only
  cases t with
  | zero =>
    simp at hc
    subst C
    simp only [Nat.zero_add, Nat.pow_zero, Nat.mul_one, Nat.add_zero] at hz ⊢
    have hp : (10:Nat)^(l+1)=10*10^l := by rw [Nat.pow_succ,Nat.mul_comm]
    rw [hp] at hx hz ⊢
    have hA : A*(10*10^l)=10*(A*10^l) := by ac_rfl
    rw [hA] at hz ⊢
    have hX : X%10=0 := by omega
    have ex : X=10*(X/10) := by omega
    cases l with
    | zero =>
      simp at hx
      have hzero : X=0 := by omega
      exact Or.inl (by simp [hzero])
    | succ l =>
      have hq : X/10 < 10^(l+1) := by
        omega
      have eq1 : (10*(A*10^(l+1))+X)/10=A*10^(l+1)+X/10 := by omega
      have eq2 : (10*(A*10^(l+1))+3*X)/10=A*10^(l+1)+3*(X/10) := by omega
      rw [eq1,eq2]
      right
      simpa using Weak.mul 0 l A (X/10) 0 hq (by decide)
  | succ t =>
    have hp : (10:Nat)^(t+1)=10*10^t := by rw [Nat.pow_succ,Nat.mul_comm]
    have hpp : (10:Nat)^(t+1+l+1)=10*10^(t+l+1) := by
      rw [show t+1+l+1=(t+l+1)+1 by omega,Nat.pow_succ,Nat.mul_comm]
    rw [hp] at hc hz ⊢
    rw [hpp] at hz ⊢
    have hA : A*(10*10^(t+l+1))=10*(A*10^(t+l+1)) := by ac_rfl
    have hX : X*(10*10^t)=10*(X*10^t) := by ac_rfl
    have hY : 3*X*(10*10^t)=10*(3*X*10^t) := by ac_rfl
    rw [hA,hX,hY]
    have hC : C/10<10^t := by
      omega
    have eq1 : (10*(A*10^(t+l+1))+10*(X*10^t)+C)/10=A*10^(t+l+1)+X*10^t+C/10 := by omega
    have eq2 : (10*(A*10^(t+l+1))+10*(3*X*10^t)+C)/10=A*10^(t+l+1)+3*X*10^t+C/10 := by omega
    rw [eq1,eq2]
    exact Or.inr (.mul t l A X (C/10) hx hC)

/-- The division branch is checked independently, since weak overflow is directed. -/
private theorem descendDiv (t l A Y C : Nat) (hy : 3*Y < 10^(l+1)) (hc:C<10^t)
    (hz : (A*10^(t+l+1)+3*Y*10^t+C)%10=0) :
    let n := A*10^(t+l+1)+3*Y*10^t+C
    let m := A*10^(t+l+1)+Y*10^t+C
    n/10=m/10 ∨ Weak (n/10) (m/10) := by
  dsimp only
  cases t with
  | zero =>
    simp at hc
    subst C
    simp only [Nat.zero_add,Nat.pow_zero,Nat.mul_one,Nat.add_zero] at hz ⊢
    have hp : (10:Nat)^(l+1)=10*10^l := by rw [Nat.pow_succ,Nat.mul_comm]
    rw [hp] at hy hz ⊢
    have hA : A*(10*10^l)=10*(A*10^l) := by ac_rfl
    rw [hA] at hz ⊢
    have hY : Y%10=0 := by omega
    have ey : Y=10*(Y/10) := by omega
    cases l with
    | zero =>
      simp at hy
      have hzero : Y=0 := by omega
      exact Or.inl (by simp [hzero])
    | succ l =>
      have hq : 3*(Y/10) < 10^(l+1) := by
        omega
      have eq1 : (10*(A*10^(l+1))+3*Y)/10=A*10^(l+1)+3*(Y/10) := by omega
      have eq2 : (10*(A*10^(l+1))+Y)/10=A*10^(l+1)+Y/10 := by omega
      rw [eq1,eq2]
      right
      simpa using Weak.div 0 l A (Y/10) 0 hq (by decide)
  | succ t =>
    have hp : (10:Nat)^(t+1)=10*10^t := by rw [Nat.pow_succ,Nat.mul_comm]
    have hpp : (10:Nat)^(t+1+l+1)=10*10^(t+l+1) := by
      rw [show t+1+l+1=(t+l+1)+1 by omega,Nat.pow_succ,Nat.mul_comm]
    rw [hp] at hc hz ⊢
    rw [hpp] at hz ⊢
    have hA : A*(10*10^(t+l+1))=10*(A*10^(t+l+1)) := by ac_rfl
    have hX : Y*(10*10^t)=10*(Y*10^t) := by ac_rfl
    have hY : 3*Y*(10*10^t)=10*(3*Y*10^t) := by ac_rfl
    rw [hA,hX,hY]
    have hC : C/10<10^t := by
      omega
    have eq1 : (10*(A*10^(t+l+1))+10*(3*Y*10^t)+C)/10=A*10^(t+l+1)+3*Y*10^t+C/10 := by omega
    have eq2 : (10*(A*10^(t+l+1))+10*(Y*10^t)+C)/10=A*10^(t+l+1)+Y*10^t+C/10 := by omega
    rw [eq1,eq2]
    exact Or.inr (.div t l A Y (C/10) hy hC)

theorem Weak.descend {n m} (h : Weak n m) (hz:n%10=0) : n/10=m/10 ∨ Weak (n/10) (m/10) := by
  cases h with
  | mul t l A X C hx hc => exact descendMul t l A X C hx hc hz
  | div t l A Y C hy hc => exact descendDiv t l A Y C hy hc hz

theorem Weak.pos {n m} (h : Weak n m) (hn:0<n) : 0<m := by
  cases h with
  | mul t l A X C hx hc =>
    have hy : 3*X*10^t = 3*(X*10^t) := by ac_rfl
    rw [hy]; omega
  | div t l A Y C hy hc =>
    have hh : 3*Y*10^t = 3*(Y*10^t) := by ac_rfl
    rw [hh] at hn; omega

/-- The first coordinate counts trailing decimal zeros; the second is the class of
    the last nonzero suffix after removing them. The 0 case is outside the source. -/
def label (n : Nat) : Nat × Nat :=
  if h : n>0 ∧ n%10=0 then
    let q := label (n/10)
    (q.1+1,q.2)
  else (0,cls n)
termination_by n
decreasing_by omega

theorem Weak.label {n m} (h : Weak n m) (hn:0<n) : label n=label m := by
  have hm := h.pos hn
  have hc := h.cls
  have hz : n%10=0 ↔ m%10=0 := by rw [← cls_zero n,← cls_zero m,hc]
  by_cases h0:n%10=0
  · have h1 := hz.mp h0
    have e0 : n>0 ∧ n%10=0 := ⟨hn,h0⟩
    have e1 : m>0 ∧ m%10=0 := ⟨hm,h1⟩
    have hsmall : 0<n/10 := by omega
    rw [Positional36.label.eq_1 n,Positional36.label.eq_1 m]
    simp only [dite_eq_left e0,dite_eq_left e1]
    rcases h.descend h0 with e|e
    · rw [e]
    · rw [Weak.label e hsmall]
  · have h1 : m%10≠0 := fun h1=>h0 (hz.mpr h1)
    have e0 : ¬(n>0 ∧ n%10=0) := by simp [h0]
    have e1 : ¬(m>0 ∧ m%10=0) := by simp [h1]
    rw [Positional36.label.eq_1 n,Positional36.label.eq_1 m]
    simp [e0,e1,hc]
termination_by n
decreasing_by omega

theorem Reach.label {n m} (h : Reach n m) (hn:0<n) : label n=label m ∧ 0<m := by
  induction h with
  | refl => exact ⟨rfl,hn⟩
  | step _ e ih => exact ⟨ih.1.trans (e.weak.label ih.2),e.weak.pos ih.2⟩


private theorem widthAux (n l : Nat) (hn:0<n) (hb:n<10^(l+1)) :
    ∃ k, 10^k≤n ∧ n<10^(k+1) := by
  induction l with
  | zero => exact ⟨0,by simp; omega,hb⟩
  | succ l ih =>
    by_cases h : 10^(l+1)≤n
    · exact ⟨l+1,h,hb⟩
    · exact ih (by omega)

private theorem width (n : Nat) (hn:0<n) : ∃ k, 10^k≤n ∧ n<10^(k+1) := by
  apply widthAux n n hn
  exact Nat.lt_trans (Nat.lt_pow_self (n:=n) (a:=10) (by decide))
    (Nat.pow_lt_pow_right (by decide) (by omega))

theorem wholeMul (n : Nat) (hn:0<n) : Move n (3*n) := by
  obtain ⟨l,hl,hu⟩ := width n hn
  simpa using Move.mul 0 l 0 n 0 hu (by decide) (Or.inr hl)

theorem wholeDiv (n : Nat) (hn:0<n) : Move (3*n) n := by
  obtain ⟨l,hl,hu⟩ := width (3*n) (by omega)
  simpa using Move.div 0 l 0 n 0 hu (by decide) (Or.inr hl)

theorem Move.shift {n m} (h : Move n m) (z : Nat) : Move (n*10^z) (m*10^z) := by
  have pz : 0 < (10:Nat)^z := Nat.pow_pos (by decide)
  cases h with
  | mul t l A X C hx hc ht =>
    have hp : (10:Nat)^(t+z+l+1)=10^(t+l+1)*10^z := by
      rw [← Nat.pow_add]; congr 1; omega
    have hcc : C*10^z<10^(t+z) := by
      rw [Nat.pow_add]; exact Nat.mul_lt_mul_of_pos_right hc pz
    have hh := Move.mul (t+z) l A X (C*10^z) hx hcc ht
    rw [hp,show (10:Nat)^(t+z)=10^t*10^z by rw [Nat.pow_add]] at hh
    simpa only [Nat.mul_assoc,Nat.add_mul] using hh
  | div t l A Y C hy hc ht =>
    have hp : (10:Nat)^(t+z+l+1)=10^(t+l+1)*10^z := by
      rw [← Nat.pow_add]; congr 1; omega
    have hcc : C*10^z<10^(t+z) := by
      rw [Nat.pow_add]; exact Nat.mul_lt_mul_of_pos_right hc pz
    have hh := Move.div (t+z) l A Y (C*10^z) hy hcc ht
    rw [hp,show (10:Nat)^(t+z)=10^t*10^z by rw [Nat.pow_add]] at hh
    simpa only [Nat.mul_assoc,Nat.add_mul] using hh

theorem Reach.shift {n m} (h : Reach n m) (z : Nat) : Reach (n*10^z) (m*10^z) := by
  induction h with
  | refl => exact .refl _
  | step _ e ih => exact .step ih (e.shift z)

def bump (n : Nat) : Nat := n+2*(n%10)

theorem bumpMove (n : Nat) (hn:0<n) : Move n (bump n) := by
  have hx : n%10<10 := Nat.mod_lt _ (by decide)
  have ht : 0<n/10 ∨ 1≤n%10 := by omega
  have hh := Move.mul 0 0 (n/10) (n%10) 0 hx (by decide) ht
  simp at hh
  have h1 : n/10*10+n%10=n := by omega
  have h2 : n/10*10+3*(n%10)=bump n := by unfold bump; omega
  rw [h1,h2] at hh
  exact hh

theorem cycle40 (n : Nat) (hn:0<n) (hz:n%10≠0) : Reach n (n+40) := by
  have h1 := bumpMove n hn
  have h2 := bumpMove (bump n) (by unfold bump; omega)
  have h3 := bumpMove (bump (bump n)) (by unfold bump; omega)
  have h4 := bumpMove (bump (bump (bump n))) (by unfold bump; omega)
  have he : bump (bump (bump (bump n)))=n+40 := by
    have hd : n%10=1 ∨ n%10=2 ∨ n%10=3 ∨ n%10=4 ∨ n%10=5 ∨ n%10=6 ∨ n%10=7 ∨ n%10=8 ∨ n%10=9 := by omega
    rcases hd with h|h|h|h|h|h|h|h|h <;> unfold bump <;> omega
  have h : Reach n (bump (bump (bump (bump n)))) := .step (.step (.step (.single h1) h2) h3) h4
  rw [he] at h
  exact h

theorem add40 (n k : Nat) (hn:0<n) (hz:n%10≠0) : Reach n (n+40*k) := by
  induction k with
  | zero => simpa using Reach.refl n
  | succ k ih =>
    have h := cycle40 (n+40*k) (by omega) (by omega)
    have hh := ih.trans h
    have e : n+40*k+40=n+40*(k+1) := by omega
    rwa [e] at hh

theorem down81 (n k : Nat) (hn:0<n) : Reach (n*81^k) n := by
  induction k with
  | zero => simpa using Reach.refl n
  | succ k ih =>
    let x := n*81^k
    have hx : 0<x := Nat.mul_pos hn (Nat.pow_pos (by decide))
    have h1 := wholeDiv x hx
    have h2 := wholeDiv (3*x) (by omega)
    have h3 := wholeDiv (9*x) (by omega)
    have h4 := wholeDiv (27*x) (by omega)
    have he2 : 3*(3*x)=9*x := by omega
    have he3 : 3*(9*x)=27*x := by omega
    have he4 : 3*(27*x)=81*x := by omega
    rw [he2] at h2
    rw [he3] at h3
    rw [he4] at h4
    have h : Reach (81*x) x := .step (.step (.step (.single h4) h3) h2) h1
    have eq : n*81^(k+1)=81*x := by rw [Nat.pow_succ]; unfold x; ac_rfl
    rw [eq]
    exact h.trans ih

private theorem scale_mod (n k : Nat) : n*81^k%40=n%40 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ,← Nat.mul_assoc]
    omega

theorem sameResidue (n m : Nat) (hn:0<n) (hm:0<m) (hz:n%10≠0)
    (he:n%40=m%40) : Reach n m := by
  let N := m*81^n
  have hN : n≤N := by
    have hpow : n<81^n := Nat.lt_pow_self (by decide)
    have hmul := Nat.mul_le_mul_right (81^n) (show 1≤m by omega)
    simp only [Nat.one_mul] at hmul
    exact Nat.le_trans (Nat.le_of_lt hpow) hmul
  have hmod : N%40=n%40 := (scale_mod m n).trans he.symm
  let k := N/40-n/40
  have eq : N=n+40*k := by unfold k; omega
  have hh := add40 n k hn hz
  rw [← eq] at hh
  exact hh.trans (down81 m n hm)


def bridge (x y : Nat) : Prop :=
  (x=14 ∧ y=34) ∨ (x=12 ∧ y=32) ∨ (x=11 ∧ y=31) ∨ (x=15 ∧ y=25)
instance (x y : Nat) : Decidable (bridge x y) := by unfold bridge; infer_instance

private theorem bridge_sound {x y : Nat} (h:bridge x y) : Reach x y ∧ Reach y x := by
  rcases h with h|h|h|h <;> rcases h with ⟨rfl,rfl⟩
  · exact ⟨.single (Move.mul 1 0 0 1 4 (by decide) (by decide) (by decide)),
            .single (Move.div 1 0 0 1 4 (by decide) (by decide) (by decide))⟩
  · exact ⟨.single (Move.mul 1 0 0 1 2 (by decide) (by decide) (by decide)),
            .single (Move.div 1 0 0 1 2 (by decide) (by decide) (by decide))⟩
  · exact ⟨.single (Move.mul 1 0 0 1 1 (by decide) (by decide) (by decide)),
            .single (Move.div 1 0 0 1 1 (by decide) (by decide) (by decide))⟩
  · have h1 : Move 15 25 := bumpMove 15 (by decide)
    have h2 : Move 25 35 := bumpMove 25 (by decide)
    have h3 : Move 35 45 := bumpMove 35 (by decide)
    have h4 : Move 45 55 := bumpMove 45 (by decide)
    have h5 : Reach 55 15 := sameResidue 55 15 (by decide) (by decide) (by decide) (by decide)
    exact ⟨.single h1, (Reach.step (Reach.step (.single h2) h3) h4).trans h5⟩

def Edge (x y : Nat) : Prop := x%10≠0 ∧ y%10≠0 ∧
  (y=(3*x)%40 ∨ x=(3*y)%40 ∨ bridge x y ∨ bridge y x)
instance (x y : Nat) : Decidable (Edge x y) := by unfold Edge; infer_instance

private theorem orbit_sound (x y : Nat) (hx:x%10≠0) (hy:y%10≠0) (h:y=(3*x)%40) :
    Reach x y ∧ Reach y x := by
  have px : 0<x := by omega
  have py : 0<y := by omega
  have hx3 : 3*x%10≠0 := by omega
  have he : 3*x%40=y%40 := by rw [h]; simp
  have h1 := sameResidue (3*x) y (by omega) py hx3 he
  have h2 := sameResidue y (3*x) py (by omega) hy he.symm
  exact ⟨(Reach.single (wholeMul x px)).trans h1, .step h2 (wholeDiv x px)⟩

theorem edge_sound {x y : Nat} (h:Edge x y) : Reach x y ∧ Reach y x := by
  rcases h with ⟨hx,hy,h|h|h|h⟩
  · exact orbit_sound x y hx hy h
  · exact (orbit_sound y x hy hx h).symm
  · exact bridge_sound h
  · exact (bridge_sound h).symm

def rep : Nat → Nat
  | 1 => 1
  | 2 => 2
  | 3 => 4
  | 4 => 5
  | 5 => 7
  | 6 => 11
  | _ => 0

def route : Nat → List Nat
  | 1 => []
  | 3 => [1]
  | 9 => [3, 1]
  | 27 => [1]
  | 2 => []
  | 6 => [2]
  | 14 => [2]
  | 18 => [6, 2]
  | 22 => [34, 14, 2]
  | 26 => [22, 34, 14, 2]
  | 34 => [14, 2]
  | 38 => [34, 14, 2]
  | 4 => []
  | 8 => [16, 32, 12, 4]
  | 12 => [4]
  | 16 => [32, 12, 4]
  | 24 => [32, 12, 4]
  | 28 => [4]
  | 32 => [12, 4]
  | 36 => [12, 4]
  | 5 => []
  | 15 => [5]
  | 25 => [15, 5]
  | 35 => [25, 15, 5]
  | 7 => []
  | 21 => [7]
  | 23 => [21, 7]
  | 29 => [7]
  | 11 => []
  | 13 => [31, 11]
  | 17 => [11]
  | 19 => [17, 11]
  | 31 => [11]
  | 33 => [11]
  | 37 => [31, 11]
  | 39 => [13, 31, 11]
  | _ => []

def routeOK (x target : Nat) : List Nat → Prop
  | [] => x=target
  | y::ys => Edge x y ∧ routeOK y target ys
instance routeDec (x target : Nat) (xs : List Nat) : Decidable (routeOK x target xs) :=
  match xs with
  | [] => inferInstanceAs (Decidable (x=target))
  | y::ys =>
    letI := routeDec y target ys
    inferInstanceAs (Decidable (Edge x y ∧ routeOK y target ys))

theorem route_sound (xs : List Nat) (x target : Nat) (h:routeOK x target xs) :
    Reach x target ∧ Reach target x := by
  induction xs generalizing x with
  | nil => have e : x=target := h; subst x; exact ⟨.refl _,.refl _⟩
  | cons y ys ih =>
    obtain ⟨he,hr⟩ := h
    have h1 := edge_sound he
    have h2 := ih y hr
    exact ⟨h1.1.trans h2.1,h2.2.trans h1.2⟩

private theorem route_table : ∀ r : Fin 40, r.val%10≠0 → routeOK r.val (rep (cls r.val)) (route r.val) := by decide

theorem normalized_component (n : Nat) (hn:0<n) (hz:n%10≠0) :
    Reach n (rep (cls n)) ∧ Reach (rep (cls n)) n := by
  let r := n%40
  have hr : r<40 := Nat.mod_lt _ (by decide)
  have he : r%10=n%10 := Nat.mod_mod_of_dvd _ (by decide)
  have rz : r%10≠0 := by rw [he]; exact hz
  have rp : 0<r := by omega
  have hc : cls r=cls n := cls_mod40 n
  have h1 : Reach n r := sameResidue n r hn rp hz (by dsimp [r]; simp)
  have h2 : Reach r n := sameResidue r n rp hn rz (by dsimp [r]; simp)
  have h3 := route_sound (route r) r (rep (cls r)) (route_table ⟨r,hr⟩ rz)
  rw [hc] at h3
  exact ⟨h1.trans h3.1,h3.2.trans h2⟩

theorem normalized_iff (n m : Nat) (hn:0<n) (hm:0<m) (hz:n%10≠0) (hw:m%10≠0) :
    Reach n m ↔ cls n=cls m := by
  constructor
  · intro h
    have hh := h.label hn
    have h0 : ¬(n>0 ∧ n%10=0) := by simp [hz]
    have h1 : ¬(m>0 ∧ m%10=0) := by simp [hw]
    have eq := hh.1
    rw [label.eq_1 n,label.eq_1 m,dite_eq_right h0,dite_eq_right h1] at eq
    exact congrArg Prod.snd eq
  · intro h
    have h1 := normalized_component n hn hz
    have h2 := normalized_component m hm hw
    rw [h] at h1
    exact h1.1.trans h2.2

/-- Source label really is the zero count and the class of the stripped numeral. -/
theorem label_decomp (n : Nat) (hn:0<n) :
    ∃ z a, n=a*10^z ∧ 0<a ∧ a%10≠0 ∧ label n=(z,cls a) := by
  by_cases h0 : n%10=0
  · have hp : 0<n/10 := by omega
    obtain ⟨z,a,he,ha,hz,hl⟩ := label_decomp (n/10) hp
    refine ⟨z+1,a,?_,ha,hz,?_⟩
    · have h10 : n=(n/10)*10 := by omega
      rw [h10,he,Nat.pow_succ,Nat.mul_assoc]
    · rw [label.eq_1 n,dite_eq_left ⟨hn,h0⟩,hl]
  · refine ⟨0,n,by simp,hn,h0,?_⟩
    rw [label.eq_1 n,dite_eq_right (by simp [h0])]
termination_by n
decreasing_by omega

/-- Exact, unbounded, all-positive ordered-pair theorem for WNT 024:15 Q1. -/
theorem WNT02415_Q1 (a b : Nat) (ha:0<a) (hb:0<b) :
    Reach a b ↔ label a=label b := by
  constructor
  · intro h; exact (h.label ha).1
  · intro h
    obtain ⟨z,n,ea,hn,hz,la⟩ := label_decomp a ha
    obtain ⟨w,m,eb,hm,hw,lb⟩ := label_decomp b hb
    rw [la,lb] at h
    have e1 : z=w := congrArg Prod.fst h
    have e2 : cls n=cls m := congrArg Prod.snd h
    have g := (normalized_iff n m hn hm hz hw).mpr e2
    rw [ea,eb,← e1]
    exact g.shift z

/-- The source classification stated directly with stripped numerals and equal zero counts. -/
theorem WNT02415_Q1_explicit (a b : Nat) (ha : 0<a) (hb : 0<b) :
    Reach a b ↔ ∃ z n m : Nat, 0<n ∧ 0<m ∧ n%10≠0 ∧ m%10≠0 ∧
      a=n*10^z ∧ b=m*10^z ∧ cls n=cls m := by
  constructor
  · intro h
    obtain ⟨z,n,ea,hn,hz,la⟩ := label_decomp a ha
    obtain ⟨w,m,eb,hm,hw,lb⟩ := label_decomp b hb
    have e := (WNT02415_Q1 a b ha hb).mp h
    rw [la,lb] at e
    have ez : z=w := congrArg Prod.fst e
    exact ⟨z,n,m,hn,hm,hz,hw,ea,by rwa [ez],congrArg Prod.snd e⟩
  · rintro ⟨z,n,m,hn,hm,hz,hw,ea,eb,h⟩
    rw [ea,eb]
    exact ((normalized_iff n m hn hm hz hw).mpr h).shift z

/-- The example in the original problem, recovered for every positive integer. -/
theorem WNT02415_component_one (a : Nat) (ha:0<a) : Reach a 1 ↔ cls a=1 := by
  have h1 : label 1=(0,1) := by rw [label.eq_1]; decide
  rw [WNT02415_Q1 a 1 ha (by decide),h1]
  constructor
  · intro h
    obtain ⟨z,n,he,hn,hz,hl⟩ := label_decomp a ha
    rw [hl] at h
    have ez : z=0 := congrArg Prod.fst h
    have ec : cls n=1 := congrArg Prod.snd h
    rw [ez,Nat.pow_zero,Nat.mul_one] at he
    rwa [he]
  · intro h
    have hz : a%10≠0 := by intro h0; have hh := (cls_zero a).mpr h0; omega
    rw [label.eq_1,dite_eq_right (by simp [hz]),h]

private theorem period_table : ∀ p : Fin 40,
    cls (1+p.val)=1 → cls (3+p.val)=1 → cls (9+p.val)=1 → cls (27+p.val)=1 → p.val=0 := by decide

theorem WNT02415_period40 :
    ∀ a : Nat, 0<a → (Reach (a+40) 1 ↔ Reach a 1) := by
  intro a ha
  rw [WNT02415_component_one (a+40) (by omega),WNT02415_component_one a ha,cls_mod (show (a+40)%40=a%40 by omega)]

theorem WNT02415_least_period (p : Nat) (hp:0<p)
    (h : ∀ a : Nat, 0<a → (Reach (a+p) 1 ↔ Reach a 1)) : 40∣p := by
  have h1 : cls (1+p)=1 := (WNT02415_component_one _ (by omega)).mp ((h 1 (by decide)).mpr ((WNT02415_component_one 1 (by decide)).mpr (by decide)))
  have h3 : cls (3+p)=1 := (WNT02415_component_one _ (by omega)).mp ((h 3 (by decide)).mpr ((WNT02415_component_one 3 (by decide)).mpr (by decide)))
  have h9 : cls (9+p)=1 := (WNT02415_component_one _ (by omega)).mp ((h 9 (by decide)).mpr ((WNT02415_component_one 9 (by decide)).mpr (by decide)))
  have h27 : cls (27+p)=1 := (WNT02415_component_one _ (by omega)).mp ((h 27 (by decide)).mpr ((WNT02415_component_one 27 (by decide)).mpr (by decide)))
  have e1 : cls (1+p%40)=cls (1+p) := cls_mod (by omega)
  have e3 : cls (3+p%40)=cls (3+p) := cls_mod (by omega)
  have e9 : cls (9+p%40)=cls (9+p) := cls_mod (by omega)
  have e27 : cls (27+p%40)=cls (27+p) := cls_mod (by omega)
  exact Nat.dvd_of_mod_eq_zero (period_table ⟨p%40,Nat.mod_lt _ (by decide)⟩ (e1.trans h1) (e3.trans h3) (e9.trans h9) (e27.trans h27))

/-- All three examples supplied in the primary source are literal legal moves. -/
theorem source_examples : Move 714 734 ∧ Move 49662 50982 ∧ Move 8218 8078 := by
  exact ⟨Move.mul 1 0 7 1 4 (by decide) (by decide) (by decide),
    Move.mul 1 1 49 66 2 (by decide) (by decide) (by decide),
    Move.div 1 1 8 7 8 (by decide) (by decide) (by decide)⟩

#print axioms WNT02415_Q1
#print axioms WNT02415_Q1_explicit
#print axioms WNT02415_component_one
#print axioms WNT02415_period40
#print axioms WNT02415_least_period
#print axioms source_examples
end Positional36
