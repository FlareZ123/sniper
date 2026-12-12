import Std
namespace PrimeStarts80

def iter (f : Int → Int) : Nat → Int → Int
  | 0, x => x
  | n+1, x => f (iter f n x)

def G9 (x : Int) := 1 + 3*x - 2*x*x

def offsets9 : List Int := (List.range 10).map (fun n => iter G9 n 0)

theorem exact_offsets9 : offsets9 = [0,1,2,-1,-4,-43,-3826,-29288029,-1715577373273768,-5886411447377848149887873656951] := by decide

def M9 : Int := ((List.range 8).map (fun i => iter G9 8 0 - iter G9 i 0)).prod

theorem coprime9 : Nat.gcd M9.natAbs (iter G9 9 0).natAbs = 1 := by decide

theorem distinct9 : ((List.range 9).map (fun i => iter G9 i 0)).Nodup := by decide

def G4 (x : Int) := 1-2*x

theorem exact_offsets4 : (List.range 5).map (fun n => iter G4 n 0) = [0,1,-1,3,-5] := by decide

theorem coprime4 : Nat.gcd (((List.range 3).map (fun i => iter G4 3 0 - iter G4 i 0)).prod : Int).natAbs (iter G4 4 0).natAbs = 1 := by decide

def translate (G : Int → Int) (r e : Int) (x : Int) : Int := r+e*G (e*(x-r))

theorem conjugate (G : Int → Int) (r e : Int) (he : e*e=1) (n : Nat) : iter (translate G r e) n r = r+e*iter G n 0 := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    simp only [iter, ih, translate]
    have h : e * (r + e * iter G n 0 - r) = iter G n 0 := by
      have hh : r + e * iter G n 0 - r = e * iter G n 0 := by omega
      rw [hh, ← Int.mul_assoc, he, Int.one_mul]
    rw [h]

#print axioms exact_offsets9
#print axioms coprime9
#print axioms distinct9
#print axioms exact_offsets4
#print axioms coprime4
#print axioms conjugate
end PrimeStarts80
