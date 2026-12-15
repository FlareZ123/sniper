import Std

namespace FanoHodge2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Pt := Fin 7
abbrev Bit := Fin 3

def code (v : Pt) : Nat := v.val + 1
def bit (v i : Nat) : Nat := (v / 2^i) % 2
def dot (u v : Nat) : Nat := (bit u 0 * bit v 0 + bit u 1 * bit v 1 + bit u 2 * bit v 2) % 2
def M (l v : Pt) : Int := Int.ofNat (dot (code l) (code v))
def N (v l : Pt) : Int := 2*M l v-1
def sum7 (f : Pt → Int) : Int := Fin.foldl 7 (fun s i => s + f i) 0

theorem fano_gram : ∀ l h : Pt, sum7 (fun v => M l v * M h v) = if l=h then 4 else 2 := by decide
theorem fano_right_inverse : ∀ l h : Pt, sum7 (fun v => M l v * N v h) = if l=h then 4 else 0 := by decide
theorem fano_left_inverse : ∀ u v : Pt, sum7 (fun l => N u l * M l v) = if u=v then 4 else 0 := by decide

def tcode (i j : Bit) (v : Nat) : Nat := if bit v j.val=1 then v ^^^ (2^i.val) else v
def trans (i j : Bit) (v : Pt) : Pt := Fin.ofNat 7 (tcode i j (code v)-1)

theorem t_nonzero : ∀ i j : Bit, ∀ v : Pt, i≠j → 0 < tcode i j (code v) ∧ tcode i j (code v) ≤ 7 := by decide
theorem t_involution : ∀ i j : Bit, ∀ v : Pt, i≠j → trans i j (trans i j v)=v := by decide
theorem t_intertwiner : ∀ i j : Bit, ∀ l v : Pt, i≠j → M l (trans i j v)=M (trans j i l) v := by decide

-- The point stabilizer contains transvections T_01,T_12,T_21;
-- their difference images contain all three basis vectors.
theorem point_stabilizer_differences :
  tcode 0 1 1=1 ∧ tcode 1 2 1=1 ∧ tcode 2 1 1=1 ∧
  (tcode 0 1 2 ^^^ 2)=1 ∧ (tcode 1 2 4 ^^^ 4)=2 ∧
  (tcode 2 1 2 ^^^ 2)=4 := by decide
-- The covector stabilizer T_10,T_20 fixes first coordinate and the
-- difference images contain the two basis vectors of that kernel.
theorem covector_stabilizer_differences :
  (∀ v : Pt, bit (tcode 1 0 (code v)) 0 = bit (code v) 0 ∧
               bit (tcode 2 0 (code v)) 0 = bit (code v) 0) ∧
  (tcode 1 0 1 ^^^ 1)=2 ∧ (tcode 2 0 1 ^^^ 1)=4 := by decide

#print axioms fano_gram
#print axioms fano_right_inverse
#print axioms fano_left_inverse
#print axioms t_nonzero
#print axioms t_involution
#print axioms t_intertwiner
#print axioms point_stabilizer_differences
#print axioms covector_stabilizer_differences
end FanoHodge2
