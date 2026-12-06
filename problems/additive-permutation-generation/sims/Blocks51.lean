import Std
namespace Blocks51

def raw (p : List Nat) : List Nat := List.zipWith (· + ·) (List.range p.length) p

def localOK (b a : Nat) (p : List Nat) : Prop :=
  p.Perm (List.range b) ∧ (raw p).Perm (List.range' a b)

instance (b a : Nat) (p : List Nat) : Decidable (localOK b a p) := by
  unfold localOK
  infer_instance

def shift (d : Nat) (p : List Nat) : List Nat := p.map (d + ·)

def cols (b d : Nat) : List (List Nat) → List Nat
  | [] => []
  | p :: ps => shift d p ++ cols b (d+b) ps

def sums (b d : Nat) : List (List Nat) → List Nat
  | [] => []
  | p :: ps => shift d (raw p) ++ sums b (d+2*b) ps

theorem shift_perm_range {p : List Nat} {s n d : Nat} (h : p.Perm (List.range' s n)) :
    (shift d p).Perm (List.range' (d+s) n) := by
  simpa [shift, List.map_add_range'] using h.map (d + ·)

theorem cols_perm (b a d : Nat) (ps : List (List Nat)) (h : ∀ p ∈ ps, localOK b a p) :
    (cols b d ps).Perm (List.range' d (b*ps.length)) := by
  induction ps generalizing d with
  | nil => simp [cols]
  | cons p ps ih =>
    have hp := (h p (by simp)).1
    have ht := ih (d+b) (fun x hx => h x (by simp [hx]))
    have hc : (shift d p).Perm (List.range' d b) := by
      simpa [shift, List.range'_eq_map_range] using hp.map (d + ·)
    have hab := hc.append ht
    simp only [cols, List.length_cons, Nat.mul_succ]
    rw [Nat.add_comm (b*ps.length) b, ← List.range'_append_1]
    exact hab

theorem cols_length (b a d : Nat) (ps : List (List Nat)) (h : ∀ p ∈ ps, localOK b a p) :
    (cols b d ps).length = b*ps.length := by simpa using (cols_perm b a d ps h).length_eq

theorem zip_shift (p : List Nat) (r d : Nat) :
    List.zipWith (· + ·) (List.range' r p.length) (shift d p) = shift (r+d) (raw p) := by
  rw [List.range'_eq_map_range]
  simp only [shift, raw, List.zipWith_map, List.map_zipWith]
  congr 1
  funext x y
  omega

theorem zip_cols (b a r d : Nat) (ps : List (List Nat)) (h : ∀ p ∈ ps, localOK b a p) :
    List.zipWith (· + ·) (List.range' r (b*ps.length)) (cols b d ps) = sums b (r+d) ps := by
  induction ps generalizing r d with
  | nil => simp [cols, sums]
  | cons p ps ih =>
    have hp : p.length = b := by simpa using (h p (by simp)).1.length_eq
    have ht := ih (r+b) (d+b) (fun x hx => h x (by simp [hx]))
    simp only [cols, sums, List.length_cons, Nat.mul_succ]
    rw [Nat.add_comm (b*ps.length) b, ← List.range'_append_1]
    rw [List.zipWith_append (by simp [shift, hp])]
    rw [← hp, zip_shift, hp, ht]
    congr 1
    simp [Nat.add_comm, Nat.add_left_comm, Nat.two_mul]

theorem perm_swap_middle (a b c d : List Nat) :
    (a ++ b ++ c ++ d).Perm (a ++ c ++ b ++ d) := by
  simpa [List.append_assoc] using ((List.perm_append_comm (l₁:=b) (l₂:=c)).append_right d).append_left a

theorem sums_interleave (b a d : Nat) (fs gs : List (List Nat))
    (hlen : fs.length = gs.length)
    (hf : ∀ p ∈ fs, localOK b a p) (hg : ∀ p ∈ gs, localOK b a p) :
    (sums b d fs ++ sums b (d+b) gs).Perm (List.range' (d+a) (2*b*fs.length)) := by
  induction fs generalizing d gs with
  | nil =>
    cases gs with
    | nil => simp [sums]
    | cons g gs => simp at hlen
  | cons f fs ih =>
    cases gs with
    | nil => simp at hlen
    | cons g gs =>
      have heq : fs.length = gs.length := by simpa using hlen
      have hF := shift_perm_range (d:=d) (hf f (by simp)).2
      have hG := shift_perm_range (d:=d+b) (hg g (by simp)).2
      have hT := ih (d+2*b) gs heq (fun p hp => hf p (by simp [hp])) (fun p hp => hg p (by simp [hp]))
      have hswap := perm_swap_middle (shift d (raw f)) (sums b (d+2*b) fs)
          (shift (d+b) (raw g)) (sums b (d+b+2*b) gs)
      have hsum : (sums b d (f::fs) ++ sums b (d+b) (g::gs)).Perm
          (shift d (raw f) ++ shift (d+b) (raw g) ++
             (sums b (d+2*b) fs ++ sums b (d+2*b+b) gs)) := by
        simpa [sums, List.append_assoc, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hswap
      apply hsum.trans
      have h := (hF.append hG).append hT
      have h1 : d+b+a = d+a+b := by omega
      have h2 : d+2*b+a = d+a+2*b := by omega
      rw [h1, h2, List.range'_append_1, Nat.two_mul, List.range'_append_1] at h
      simpa [List.length_cons, Nat.mul_succ, Nat.add_comm, Nat.two_mul] using h

theorem raw_id (s : Nat) : raw (List.range s) = List.range' 0 s 2 := by
  simp only [raw, List.length_range, List.zipWith_self]
  apply List.ext_getElem
  · simp
  · intro i h1 h2
    simp [Nat.two_mul]

/-- The actual one-line list, in D,R,E,S row order. -/
def assembly (b L s : Nat) (fs gs : List (List Nat)) (R : List Nat) : List Nat :=
  cols b (L+s) fs ++ shift (2*L+s) R ++ cols b 0 gs ++ List.range' L s

/-- All four row pieces have the indicated lengths; raw sums are never reduced modulo n. -/
theorem assembly_raw (b a L s : Nat) (fs gs : List (List Nat)) (R : List Nat)
    (hf : ∀ p ∈ fs, localOK b a p) (hg : ∀ p ∈ gs, localOK b a p)
    (hL : b*fs.length = L) (hG : b*gs.length = L) (hR : R.length = b+s) :
    raw (assembly b L s fs gs R) =
      sums b (L+s) fs ++ shift (3*L+s) (raw R) ++
      sums b (L+b+s) gs ++ List.range' (3*L+s+b) s 2 := by
  have hD := cols_length b a (L+s) fs hf
  have hE := cols_length b a 0 gs hg
  rw [hL] at hD
  rw [hG] at hE
  have hlen : (assembly b L s fs gs R).length = L+(b+s)+L+s := by
    simp [assembly, shift, hD, hE, hR, Nat.add_assoc]
  have rows : List.range (L+(b+s)+L+s) =
      List.range' 0 L ++ List.range' L (b+s) ++ List.range' (L+(b+s)) L ++
      List.range' (L+(b+s)+L) s := by
    rw [List.range_eq_range']
    simp only [← List.range'_append_1]
    simp
  rw [show raw (assembly b L s fs gs R) = List.zipWith (· + ·) (List.range (assembly b L s fs gs R).length) (assembly b L s fs gs R) from rfl, hlen, rows]
  unfold assembly
  rw [List.zipWith_append (by simp [shift, hD, hR, hE]),
      List.zipWith_append (by simp [shift, hD, hR]),
      List.zipWith_append (by simp [hD])]
  have h1 := zip_cols b a 0 (L+s) fs hf
  have h2 := zip_cols b a (L+(b+s)) 0 gs hg
  rw [hL] at h1
  rw [hG] at h2
  simp only [Nat.zero_add, Nat.add_zero] at h1 h2
  have hr := zip_shift R L (2*L+s)
  rw [hR] at hr
  rw [h1, h2, hr]
  have hs := zip_shift (List.range s) (L+(b+s)+L) L
  rw [raw_id] at hs
  simp only [List.length_range, shift, ← List.range'_eq_map_range, List.map_add_range'] at hs
  rw [hs]
  simp only [Nat.add_zero]
  have e1 : L+(2*L+s) = 3*L+s := by omega
  have e2 : L+(b+s) = L+b+s := by omega
  have e3 : L+b+s+L+L = 3*L+s+b := by omega
  rw [e1, e2, e3]

theorem assembly_cols (b a L s : Nat) (fs gs : List (List Nat)) (R : List Nat)
    (hf : ∀ p ∈ fs, localOK b a p) (hg : ∀ p ∈ gs, localOK b a p)
    (hL : b*fs.length = L) (hG : b*gs.length = L) (hR : R.Perm (List.range (b+s))) :
    (assembly b L s fs gs R).Perm (List.range (2*L+b+2*s)) := by
  have hD := cols_perm b a (L+s) fs hf
  have hE := cols_perm b a 0 gs hg
  rw [hL] at hD
  rw [hG] at hE
  have hR' : (shift (2*L+s) R).Perm (List.range' (2*L+s) (b+s)) := by
    simpa [shift, List.range'_eq_map_range] using hR.map (2*L+s+·)
  unfold assembly
  apply List.Perm.trans ((hD.append hR').append hE |>.append (List.Perm.refl _))
  have hs := List.perm_append_comm (l₁:=List.range' (L+s) L ++ List.range' (2*L+s) (b+s)) (l₂:=List.range' 0 L ++ List.range' L s)
  apply List.Perm.trans (by simpa [List.append_assoc] using hs)
  have e : L+s+L = 2*L+s := by omega
  rw [← e, List.range'_append_1]
  rw [← List.append_assoc]
  have h0 : List.range' 0 L ++ List.range' L s = List.range' 0 (L+s) := by simpa using (List.range'_append_1 (s:=0) (m:=L) (n:=s))
  rw [h0]
  have h1 : List.range' 0 (L+s) ++ List.range' (L+s) (L+(b+s)) = List.range' 0 (L+s+(L+(b+s))) := by simpa using (List.range'_append_1 (s:=0) (m:=L+s) (n:=L+(b+s)))
  rw [h1, List.range_eq_range']
  have ee : L+s+(L+(b+s)) = 2*L+b+2*s := by omega
  rw [ee]

/-- General block theorem, including all eight A72 residual tables as instances. -/
theorem assembly_ok (b a L s : Nat) (fs gs : List (List Nat)) (R : List Nat)
    (hf : ∀ p ∈ fs, localOK b a p) (hg : ∀ p ∈ gs, localOK b a p)
    (hL : b*fs.length = L) (hG : b*gs.length = L) (hlen : fs.length = gs.length)
    (hR : R.Perm (List.range (b+s)))
    (hres : (raw R ++ List.range' b s 2).Perm (List.range' a (b+2*s))) :
    localOK (2*L+b+2*s) (a+L+s) (assembly b L s fs gs R) := by
  refine ⟨assembly_cols b a L s fs gs R hf hg hL hG hR, ?_⟩
  have hRlen : R.length = b+s := by simpa using hR.length_eq
  rw [assembly_raw b a L s fs gs R hf hg hL hG hRlen]
  apply List.Perm.trans (perm_swap_middle (sums b (L+s) fs) (shift (3*L+s) (raw R))
    (sums b (L+b+s) gs) (List.range' (3*L+s+b) s 2))
  have hfirst := sums_interleave b a (L+s) fs gs hlen hf hg
  have e1 : L+s+b = L+b+s := by omega
  rw [e1, Nat.mul_assoc, hL] at hfirst
  have hlast := shift_perm_range (d:=3*L+s) hres
  simp only [shift, List.map_append, List.map_add_range'] at hlast
  have h := hfirst.append hlast
  have e2 : 3*L+s+a = L+s+a+2*L := by omega
  rw [e2, List.range'_append_1] at h
  simpa [shift, List.append_assoc, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h

def residualOK (b s : Nat) (R : List Nat) : Prop :=
  R.Perm (List.range (b+s)) ∧ (raw R ++ List.range' b s 2).Perm (List.range' (b/2) (b+2*s))

instance (b s : Nat) (R : List Nat) : Decidable (residualOK b s R) := by
  unfold residualOK
  infer_instance

def residual3 : List (List Nat) := [[1,2,0],[1,3,0,2],[1,3,0,4,2]]
def residual5 : List (List Nat) := [[2,3,4,0,1],[2,3,5,0,4,1],[2,3,1,5,6,4,0],
  [2,3,1,5,6,7,0,4],[2,3,1,5,6,8,0,7,4]]

theorem residual3_correct : ∀ s : Fin 3, residualOK 3 s.val (residual3.getD s.val []) := by decide +kernel
theorem residual5_correct : ∀ s : Fin 5, residualOK 5 s.val (residual5.getD s.val []) := by decide +kernel

def residual5_odd : List (List Nat) := [[2,3,4,0,1],[2,3,5,0,4,1],[2,3,1,6,4,5,0],
  [2,7,1,3,0,5,6,4],[2,7,1,3,0,5,8,6,4]]

theorem residual5_odd_correct : ∀ s : Fin 5, residualOK 5 s.val (residual5_odd.getD s.val []) := by decide +kernel

def comp (p q : List Nat) : List Nat := q.map fun i => p.getD i i

def pow (n : Nat) (p : List Nat) : Nat → List Nat
  | 0 => List.range n
  | k+1 => comp p (pow n p k)

theorem residual5_orders : ∀ s : Fin 5,
    pow (5+s.val) (residual5_odd.getD s.val []) 35 = List.range (5+s.val) := by decide +kernel

theorem small_local_additive : localOK 3 1 [1,2,0] ∧ localOK 3 1 [2,0,1] ∧
  localOK 5 2 [2,3,4,0,1] ∧ localOK 5 2 [2,4,1,3,0] := by decide +kernel

theorem original_n7 :
  let p := [3,5,2,6,4,0,1]
  let q := [5,3,1,6,4,2,0]
  let r := [3,6,4,1,5,0,2]
  let s := [5,6,1,3,0,4,2]
  localOK 7 3 p ∧ localOK 7 3 q ∧ localOK 7 3 r ∧ localOK 7 3 s ∧
  comp s (comp r (comp q p)) = [1,0,2,3,4,5,6] := by decide +kernel

theorem original_quotient : comp [2,4,1,3,0] [3,4,0,1,2] = [3,0,2,4,1] := by decide +kernel

def pad (n : Nat) (p : List Nat) : List Nat := p ++ List.range' p.length (n-p.length)
def cyc (n d : Nat) : List Nat := (List.range n).map (fun i => (i+d)%n)
def conj (n d : Nat) (p : List Nat) := comp (cyc n d) (comp p (cyc n (n-d)))
def comm (p q pi qi : List Nat) := comp p (comp q (comp pi qi))

theorem original_commutator :
  let sigma := pad 9 [1,4,2,0,3]
  let inv := pad 9 [3,0,2,4,1]
  comm sigma (conj 9 4 sigma) inv (conj 9 4 inv) = [0,1,2,5,3,4,6,7,8] := by decide +kernel

theorem two_generator_commutators :
  let Q := pad 9 [2,4,1,3,0]
  let Qi := pow 9 Q 3
  let A := comm Q (conj 9 4 Q) Qi (conj 9 4 Qi)
  let B := conj 9 2 (pow 9 A 2)
  let D := comm A B (pow 9 A 2) (pow 9 B 2)
  let T := conj 9 5 D
  A = [6,1,2,3,0,5,4,7,8] ∧ B = [0,1,6,3,4,5,8,7,2] ∧
  D = [0,1,2,3,8,5,4,7,6] ∧ T = [4,1,0,3,2,5,6,7,8] ∧
  comp T Q = [0,2,1,3,4,5,6,7,8] := by decide +kernel

#print axioms residual3_correct
#print axioms residual5_correct
#print axioms residual5_odd_correct
#print axioms residual5_orders
#print axioms original_n7
#print axioms original_quotient
#print axioms original_commutator
#print axioms two_generator_commutators
#print axioms assembly_ok
#print axioms cols_perm
#print axioms zip_cols
#print axioms sums_interleave
end Blocks51
