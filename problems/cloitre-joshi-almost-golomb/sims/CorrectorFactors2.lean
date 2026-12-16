import Lean
namespace CorrectorFactors2
set_option maxHeartbeats 0

-- Two short difference factors and one starting run length recover all needed
-- successive run lengths; source identity L(m+1)-L(m)=d(m+1)-d(m+1-r).
theorem reconstruct (L d : Int → Int) (r m n : Int) (K : Nat)
    (step : ∀ j : Int, L (j+1)=L j+d (j+1)-d (j+1-r))
    (first : L m=L n)
    (localEq : ∀ i : Nat, i<K → d (m+1+i)=d (n+1+i) ∧ d (m+1+i-r)=d (n+1+i-r)) :
    ∀ i : Nat, i≤K → L (m+i)=L (n+i) := by
  intro i hi
  induction i with
  | zero => simpa using first
  | succ i ih =>
    have hp := ih (by omega)
    have hh := localEq i (by omega)
    have h1 := step (m+i)
    have h2 := step (n+i)
    have e1 : m+(i+1:Nat)=m+i+1 := by omega
    have e2 : n+(i+1:Nat)=n+i+1 := by omega
    have e3 : m+1+i=m+i+1 := by omega
    have e4 : n+1+i=n+i+1 := by omega
    rw [e3,e4] at hh
    change L (m+(i+1:Nat))=L (n+(i+1:Nat))
    rw [e1,e2,h1,h2,hp,hh.1,hh.2]

-- Encode d on whole runs: all zeros except the final one.
def runWord : List Nat → List Bool
  | [] => []
  | l::ls => List.replicate (l-1) false ++ true :: runWord ls

theorem word_length (ls : List Nat) (h : ∀ l ∈ ls, 0<l) : (runWord ls).length=ls.sum := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    have hl := h l (by simp)
    have hh : ∀ j ∈ ls, 0<j := fun j hj => h j (by simp [hj])
    simp only [runWord,List.length_append,List.length_replicate,List.length_cons,ih hh,List.sum_cons]
    omega

theorem sum_ge (ls : List Nat) (ell : Nat) (h : ∀ l ∈ ls, ell≤l) : ell*ls.length≤ls.sum := by
  induction ls with
  | nil => simp
  | cons l ls ih =>
    have hl := h l (by simp)
    have hh : ∀ j ∈ ls, ell≤j := fun j hj => h j (by simp [hj])
    have hi := ih hh
    simp only [List.length_cons,Nat.mul_succ,List.sum_cons]
    omega

theorem enough_runs (first offset ell wanted : Nat) (ls : List Nat)
    (hf : offset<first) (he : 0<ell) (h : ∀ l ∈ ls, ell≤l)
    (cover : wanted≤ell*ls.length) :
    ((runWord (first::ls)).drop offset |>.take wanted).length=wanted := by
  have hp : ∀ l ∈ first::ls, 0<l := by
    intro l hl
    rcases List.mem_cons.mp hl with rfl|hm
    · omega
    · have h' := h l hm; omega
  have hw := word_length (first::ls) hp
  have hsum := sum_ge ls ell h
  simp only [List.sum_cons] at hw
  rw [List.length_take,List.length_drop,hw]
  omega

theorem same_word (L d : Int → Int) (r m n : Int) (K offset wanted : Nat)
    (step : ∀ j : Int, L (j+1)=L j+d (j+1)-d (j+1-r))
    (first : L m=L n)
    (localEq : ∀ i : Nat, i<K → d (m+1+i)=d (n+1+i) ∧ d (m+1+i-r)=d (n+1+i-r)) :
    ((runWord ((List.range (K+1)).map (fun i : Nat => (L (m+i)).toNat))).drop offset |>.take wanted)=
    ((runWord ((List.range (K+1)).map (fun i : Nat => (L (n+i)).toNat))).drop offset |>.take wanted) := by
  have eqLen := reconstruct L d r m n K step first localEq
  have hm : (List.range (K+1)).map (fun i : Nat => (L (m+i)).toNat)=
    (List.range (K+1)).map (fun i : Nat => (L (n+i)).toNat) := by
    apply List.map_congr_left
    intro i hi
    have hi' := List.mem_range.mp hi
    rw [eqLen i (by omega)]
  rw [hm]

#print axioms reconstruct
#print axioms word_length
#print axioms sum_ge
#print axioms enough_runs
#print axioms same_word
end CorrectorFactors2
