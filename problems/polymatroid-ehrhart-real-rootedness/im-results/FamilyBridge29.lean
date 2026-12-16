import FamilyBase29
open Lean.Grind Newton29 PolySign29 Family29
namespace FamilyBridge29
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def psum : (k : Nat) → (Fin k → P) → P
  | 0,_ => []
  | k+1,f => add (psum k (fun i => f i.castSucc)) (f ⟨k,by omega⟩)

theorem hsum_cs {n : Nat} (k : Nat) (f : Fin k→HP n) : (hsum k f).cs=psum k (fun i => (f i).cs) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [hsum,hadd,psum,ih]

def momentAt (u v : HP 1) (k : Nat) : HP (3*(k+1)) := next u v (table u v k)

theorem table_get_moment (u v : HP 1) (n : Nat) (i : Fin n) : (table u v n).get i = momentAt u v i.val := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    by_cases h : i.val<n
    · have he : i=(⟨i.val,h⟩:Fin n).castSucc := by apply Fin.ext; rfl
      rw [he]
      simp only [table,Table.get_before,Fin.val_castSucc]
      exact ih ⟨i.val,h⟩
    · have he : i=⟨n,by omega⟩ := by apply Fin.ext; change i.val=n; have hi := i.isLt; omega
      rw [he]
      simp only [table,Table.get_last,momentAt]

theorem A_cs (u v : HP 1) (k : Nat) : (A u v k).cs = scale ((-1:Int)^(k+1)) (mul (U u v (k+1)).cs (pow (lin u v).cs k)) := rfl

theorem moment_cs (u v : HP 1) (k : Nat) : (momentAt u v k).cs =
    add (scale (-(Int.ofNat (k+1))) (A u v k).cs)
      (scale (-1) (psum k fun i => mul (A u v i.val).cs (momentAt u v (k-i.val-1)).cs)) := by
  change (next u v (table u v k)).cs = _
  simp only [next,hadd,hscale,hsum_cs,hcast,hmul,table_get_moment]

theorem cert_cs (u v : HP 1) (N : Nat) (z : Fin N→Int) : (cert u v N z).cs =
    psum N fun i => psum N fun j =>
      scale (z i*z j*342^(i.val+j.val+2))
        (mul (momentAt u v (i.val+j.val+1)).cs (pow (Q u v).cs (2*N-(i.val+j.val+2)))) := by
  simp only [cert,hsum_cs,hscale,hcast,hmul,hpow,table_get_moment]
  apply congrArg (psum N)
  funext i
  apply congrArg (psum N)
  funext j
  congr 3

#print axioms table_get_moment
#print axioms moment_cs
#print axioms cert_cs
end FamilyBridge29
