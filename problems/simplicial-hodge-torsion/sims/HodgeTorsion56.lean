import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace HodgeTorsion56

def valU (u : Fin 4) : Nat := 2*u.val+1
def shift (u : Fin 4) : Nat := if u.val = 1 || u.val = 2 then 4 else 0
def act (side : Bool) (u : Fin 4) (b i : Fin 8) : Fin 8 :=
  Fin.ofNat 8 (valU u * i.val + b.val + 8 - (if side then shift u else 0))
def invB (u : Fin 4) (b : Fin 8) : Fin 8 := Fin.ofNat 8 (8 - (valU u * b.val) % 8)
def w (i : Fin 8) : Int := #[2,1,0,0,2,0,0,1][i.val]!
def z (i : Fin 8) : Int := #[7,10,1,-14,7,-14,1,10][i.val]!
def sub8 (i j : Fin 8) : Fin 8 := Fin.ofNat 8 (i.val + 8 - j.val)
def mulU (u v : Fin 4) : Fin 4 := Fin.ofNat 4 ((valU u * valU v % 8)/2)
def mulB (u : Fin 4) (b c : Fin 8) : Fin 8 := Fin.ofNat 8 (valU u * c.val + b.val)

theorem action_law : ∀ (side : Bool) (u v : Fin 4) (b c i : Fin 8),
    act side (mulU u v) (mulB u b c) i = act side u b (act side v c i) := by decide

theorem action_inverse : ∀ (side : Bool) (u : Fin 4) (b i : Fin 8),
    act side u (invB u b) (act side u b i) = i := by decide

theorem intertwiner_entries : ∀ (u : Fin 4) (b i j : Fin 8),
    w (sub8 i (act false u b j)) = w (sub8 (act true u (invB u b) i) j) := by decide

def conv (i j : Fin 8) : Int :=
  (List.finRange 8).foldl (fun s k => s+w (sub8 i k)*z (sub8 k j)) 0

theorem scaled_inverse : ∀ i j : Fin 8, conv i j = if i=j then 48 else 0 := by decide

def orbit0 (i : Fin 8) : List (Fin 8) := (List.finRange 4).map (fun u => act false u 0 i)
def orbit1 (i : Fin 8) : List (Fin 8) := (List.finRange 4).map (fun u => act false u (Fin.ofNat 8 (shift u)) i)
def part0 (i : Fin 8) : Nat := if i.val%2=1 then 1 else if i.val%4=2 then 2 else i.val

theorem orbit0_partition : ∀ i j : Fin 8, (j ∈ orbit0 i) ↔ part0 i = part0 j := by decide

theorem orbit1_all_pairs : ∀ i : Fin 8, (orbit1 i).eraseDups.length = 2 := by decide

theorem orbit0_sizes : (List.finRange 8).map (fun i => (orbit0 i).eraseDups.length) = [1,4,2,4,1,4,2,4] := by decide

#print axioms action_law
#print axioms action_inverse
#print axioms intertwiner_entries
#print axioms scaled_inverse
#print axioms orbit0_partition
#print axioms orbit1_all_pairs
#print axioms orbit0_sizes
end HodgeTorsion56
