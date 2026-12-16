import RotationTables
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RotationSaturation

def capFast (q : J) : List J → Nat
  | [] => 0
  | i::is => hitFast q i + (is.map fun j => pairFast q i j).sum + capFast q is

theorem capFast_correct (q : J) (is : List J) : capFast q is = cap (qOf q) (is.map decodeTy) := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [capFast,cap,List.map_cons,List.map_map,Function.comp_def,hitFast_correct,pairFast_correct,ih]

theorem pair00 : ∀ q : J, pairFast q 0 0 = 0 := by decide

theorem sum_map_pair00 (q : J) (f : Nat) : ((List.replicate f (0:J)).map (pairFast q 0)).sum = 0 := by
  induction f with
  | zero => rfl
  | succ f ih => simp [List.replicate_succ,pair00]

theorem cap_replicate (q : J) (f : Nat) (xs : List J) :
    capFast q (List.replicate f (0:J) ++ xs) = f*hitFast q 0 + f*(xs.map (pairFast q 0)).sum + capFast q xs := by
  induction f with
  | zero => simp
  | succ f ih =>
    rw [List.replicate_succ,List.cons_append,capFast,List.map_append,List.sum_append,sum_map_pair00,ih]
    simp only [Nat.zero_add,Nat.add_mul,Nat.one_mul]
    change hitFast q 0 + (xs.map (pairFast q 0)).sum + (f*hitFast q 0 + f*(xs.map (pairFast q 0)).sum + capFast q xs) = _
    omega

def fastCap (f : Nat) (ids : List I) (q : J) : Nat :=
  f*hitFast q 0 + f*(ids.map fun i => pairFast q 0 i.succ).sum + capFast q (ids.map Fin.succ)

theorem decode_zero : decodeTy 0 = none := rfl
theorem decode_succ (i : I) : decodeTy i.succ = some i := rfl

theorem fastCap_correct (f : Nat) (ids : List I) (q : J) : fastCap f ids q = cap (qOf q) (types f ids) := by
  have h := capFast_correct q (List.replicate f (0:J) ++ ids.map Fin.succ)
  rw [cap_replicate] at h
  simpa [fastCap,types,List.map_append,List.map_map,Function.comp_def,decode_zero,decode_succ] using h

theorem rep_mem_orb : ∀ i j : I, rep i ∈ orb j ↔ i = j := by decide
theorem rep_ne_zero : ∀ i : I, rep i ≠ zeroP := by decide

def validFast (f : Nat) (ids : List I) (q : J) : Bool :=
  Fin.cases (f == 1) (fun j => !(ids.contains j)) q

theorem validFast_correct (f : Nat) (ids : List I) (q : J) : validFast f ids q = validFiber f ids (qOf q) := by
  refine Fin.cases ?_ (fun j => ?_) q
  · simp [validFast,qOf,decode_zero,validFiber]
  · have hh : ids.any (fun i => (orb i).contains (rep j)) = ids.contains j := by
      apply Bool.eq_iff_iff.mpr
      simp [List.any_eq_true,rep_mem_orb]
    change (!(ids.contains j)) = validFiber f ids (rep j)
    have hneq : (rep j == zeroP) = false := by simp [rep_ne_zero]
    simp only [validFiber,hneq,Bool.false_eq_true,ite_false,hh]

def fastGood (f : Nat) (ids : List I) (q : J) : Bool := validFast f ids q && decide (fastCap f ids q < 7)

def c2 (n : Nat) := n*(n-1)/2
def c3 (n : Nat) := n*(n-1)*(n-2)/6
def c4 (n : Nat) := n*(n-1)*(n-2)*(n-3)/24
def rank2 (a b : I) : Nat := a.val+c2 (b.val+1)
def rank3 (a b c : I) : Nat := rank2 a b+c3 (c.val+2)
def rank4 (a b c d : I) : Nat := rank3 a b c+c4 (d.val+3)
def pick (certificate : Nat) (rank : Nat) : J := ⟨((certificate >>> (5*rank))%32)%17,Nat.mod_lt _ (by decide)⟩

end RotationSaturation
