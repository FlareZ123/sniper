import PrefixCount39
namespace BenceMuk39

def row (m : Nat → Nat → Bool) (r : Nat) : Nat → List Nat
  | 0 => 1 :: List.replicate r 0
  | n+1 => let prev := row m r n
           List.zipWith (fun k v => if m (n+1) k then v else 0) (List.range (r+1)) (List.zipWith Nat.add prev (0::prev))

theorem row_length (m : Nat → Nat → Bool) (r n : Nat) : (row m r n).length = r+1 := by
  induction n with
  | zero => simp [row]
  | succ n ih => simp [row,List.length_zipWith,ih]

theorem row_correct (m : Nat → Nat → Bool) (r n k : Nat) (hk : k≤r) : (row m r n)[k]? = some (goodCount m n k) := by
  induction n generalizing k with
  | zero =>
    rw [row,goodCount_zero]
    cases k with
    | zero => rfl
    | succ k => have hkr : k < r := by omega
                simp [hkr]
  | succ n ih =>
    rw [row,List.getElem?_zipWith,List.getElem?_range (by omega),List.getElem?_zipWith,ih k hk,goodCount_step]
    cases k with
    | zero => simp
    | succ k => rw [List.getElem?_cons_succ,ih k (by omega)]; simp

def dpCount (m : Nat → Nat → Bool) (n r : Nat) : Nat := ((row m r n)[r]?).getD 0

theorem dp_correct (m : Nat → Nat → Bool) (n r : Nat) : dpCount m n r = goodCount m n r := by
  simp [dpCount,row_correct m r n r (by omega)]

#print axioms dp_correct
end BenceMuk39
