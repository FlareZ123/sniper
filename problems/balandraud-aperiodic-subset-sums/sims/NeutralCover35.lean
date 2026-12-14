import Std

namespace NeutralCover35

-- The combinatorial count after a terminal neutral reserve.
theorem terminal_count (m r a s used inactive active origin : Nat)
    (hm : m ≤ used+inactive+active+origin)
    (hu : used ≤ 4*r) (hi : inactive+1 ≤ s)
    (ha : active ≤ 2*s) (ho : origin ≤ a) :
    m+1 ≤ 4*r+a+3*s := by omega

theorem multiplicity_count (t1 t2 s n : Nat)
    (hpack : t1+2*t2 ≤ s) (hcount : n ≤ t1+4*t2) : n ≤ 2*s := by omega

theorem terminal_plane_dense (m used outside n origin : Nat)
    (hm : 27 ≤ m) (hs : m ≤ used+outside+n+origin)
    (hu : used ≤ 8) (ho : outside ≤ 1) (hn : n ≤ 8) :
    10 ≤ origin := by omega

theorem five_unused (active reserved unused : Nat)
    (ha : 9 ≤ active) (hr : reserved ≤ 4)
    (ht : active ≤ reserved+unused) : 5 ≤ unused := by omega

theorem nine_unused (m inactive active reserved unused : Nat)
    (hm : 27 ≤ m) (hi : inactive ≤ 10) (hr : reserved ≤ 8)
    (ht : m ≤ inactive+active) (ha : active ≤ reserved+unused) :
    9 ≤ unused := by omega

theorem dense_envelope_bound (a B M : Nat)
    (hB : B ≤ M+1) (ha : a+2 ≤ B) : a < M := by omega

def F (m : Nat) : Nat := 1+(m+1)^2/4

theorem residual_budget : ∀ i : Fin 7, 2*F (27+i.val) ≤ (20+i.val)^2 := by decide

theorem residual_index_two : ∀ (i : Fin 7) (a : Fin 34),
    2*F a.val < F (27+i.val) → a.val+9 ≤ 27+i.val := by decide

theorem residual_index_twentyfive : ∀ (i : Fin 7) (a : Fin 34),
    25*F a.val < F (27+i.val) → 4+a.val+3*4-1 < 27+i.val := by decide

-- Finite length-nine EGZ check for five residues, in multiplicity form.
def profiles : Nat → Nat → List (List Nat)
  | n, 0 => if n=0 then [[]] else []
  | n, k+1 => (List.range (n+1)).flatMap fun a =>
      (profiles (n-a) k).map (fun v => a::v)

def weighted (xs : List Nat) : Nat :=
  ((xs.zipIdx).map (fun x => x.1*x.2)).foldl (·+·) 0

def leProfile (a b : List Nat) : Bool :=
  (a.zip b).all (fun (x,y) => x ≤ y)

def zeroFive : List (List Nat) := (profiles 5 5).filter (fun a => weighted a % 5 == 0)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem egz_profile_check : (profiles 9 5).all
    (fun b => zeroFive.any (fun a => leProfile a b)) = true := by decide

end NeutralCover35
