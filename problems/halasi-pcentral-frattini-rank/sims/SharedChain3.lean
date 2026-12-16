import Std

namespace SharedChain3

-- The literal basis has 3 + (L+1)*(a+b) elements.  Coefficients below
-- are integral, so all coordinate identities remain true modulo p.
inductive B (a b L : Nat) where
  | tx | ty | m
  | x : Fin a -> Fin (L+1) -> B a b L
  | y : Fin b -> Fin (L+1) -> B a b L
  deriving DecidableEq

abbrev V (a b L : Nat) := B a b L -> Int

def first {L : Nat} : Fin (L+1) := ⟨0, by omega⟩
def last {L : Nat} : Fin (L+1) := ⟨L, by omega⟩
def prev {L : Nat} (k : Fin (L+1)) : Fin (L+1) := ⟨k.val-1, by omega⟩
def next {L : Nat} (k : Fin (L+1)) : Fin (L+1) := ⟨min (k.val+1) L, by omega⟩

def X {a b L : Nat} (i : Fin a) (v : V a b L) : V a b L
  | .x h k => if h = i then
      (if k.val = 0 then v .tx else v (.x i (prev k))) +
      (if k.val = L then v .m else 0) else 0
  | _ => 0

def Y {a b L : Nat} (j : Fin b) (v : V a b L) : V a b L
  | .ty => v (.y j first)
  | .m => v (.y j last)
  | .y h k => if h = j ∧ k.val < L then v (.y j (next k)) else 0
  | _ => 0

def Z {a b L : Nat} (i : Fin a) (j : Fin b) (v : V a b L) : V a b L
  | .x h k => if h = i ∧ k.val = L then v (.y j last) else 0
  | _ => 0

def zero {a b L : Nat} : V a b L := fun _ => 0

theorem XY {a b L : Nat} (i : Fin a) (j : Fin b) (v : V a b L) :
    X i (Y j v) = Z i j v := by
  funext q; cases q <;> simp [X, Y, Z]
  split <;> simp_all

theorem YX {a b L : Nat} (i : Fin a) (j : Fin b) (v : V a b L) :
    Y j (X i v) = zero := by
  funext q; cases q <;> simp [X, Y, zero]

theorem XX_ne {a b L : Nat} (i h : Fin a) (hne : i ≠ h) (v : V a b L) :
    X i (X h v) = zero := by
  funext q; cases q <;> simp [X, zero, hne]

theorem YY_ne {a b L : Nat} (j h : Fin b) (hne : j ≠ h) (v : V a b L) :
    Y j (Y h v) = zero := by
  funext q; cases q <;> simp [Y, zero, hne]

theorem XZ {a b L : Nat} (i h : Fin a) (j : Fin b) (v : V a b L) :
    X i (Z h j v) = zero := by
  funext q; cases q <;> simp [X, Z, zero]
  rename_i h' k
  have hk : (prev k).val ≠ L ∨ k.val = 0 := by
    simp [prev]; omega
  by_cases e : k.val = 0 <;> simp_all

theorem ZX {a b L : Nat} (i h : Fin a) (j : Fin b) (v : V a b L) :
    Z h j (X i v) = zero := by
  funext q; cases q <;> simp [X, Z, zero]

theorem YZ {a b L : Nat} (i : Fin a) (j h : Fin b) (v : V a b L) :
    Y j (Z i h v) = zero := by
  funext q; cases q <;> simp [Y, Z, zero]

theorem ZY {a b L : Nat} (i : Fin a) (j h : Fin b) (v : V a b L) :
    Z i h (Y j v) = zero := by
  funext q; cases q <;> simp [Y, Z, zero, last]

theorem ZZ {a b L : Nat} (i h : Fin a) (j k : Fin b) (v : V a b L) :
    Z i j (Z h k v) = zero := by
  funext q; cases q <;> simp [Z, zero]

-- Coordinate powers for the two long chains.  Iteration is literal
-- function composition, not an abstract assertion of matrix faithfulness.
def iter {a b L : Nat} (T : V a b L -> V a b L) : Nat -> V a b L -> V a b L
  | 0, v => v
  | n+1, v => T (iter T n v)

def e {a b L : Nat} (q : B a b L) : V a b L := fun r => if r = q then 1 else 0

theorem Xtx {a b L : Nat} (i : Fin a) :
    X (b:=b) (L:=L) i (e .tx) = e (.x i first) := by
  funext q; cases q <;> simp [X, e, first]
  rename_i h k
  by_cases hi : h = i <;> by_cases hk : k.val = 0 <;> simp_all [Fin.ext_iff, -Fin.val_eq_zero_iff]

theorem Xstep {a b L : Nat} (i : Fin a) (k : Fin (L+1)) (hk : k.val < L) :
    X (b:=b) i (e (.x i k)) = e (.x i (next k)) := by
  funext q; cases q <;> simp [X, e]
  rename_i h r
  by_cases hi : h = i
  · subst h
    have hs : (next k).val = k.val + 1 := by simp [next]; omega
    by_cases hr : r.val = 0
    · simp [hr, Fin.ext_iff, hs, -Fin.val_eq_zero_iff]
    · have eqv : prev r = k ↔ r = next k := by
        simp [Fin.ext_iff, prev, hs]; omega
      simp [hr, eqv, Fin.ext_iff, hs, -Fin.val_eq_zero_iff]
  · simp [hi]

theorem Ytop {a b L : Nat} (j : Fin b) (hL : 0 < L) :
    Y (a:=a) (L:=L) j (e (.y j last)) =
      (fun r => e (.y j (prev last)) r + e .m r) := by
  funext q; cases q <;> simp [Y, e, first, last, prev, next, Fin.ext_iff, -Fin.val_eq_zero_iff]
  · omega
  · rename_i h k
    by_cases hj : h = j <;> by_cases hk : k.val < L <;> simp_all <;> omega

theorem Ystep {a b L : Nat} (j : Fin b) (k : Fin (L+1)) (hk : 0 < k.val) (hk2 : k.val < L) :
    Y (a:=a) j (e (.y j k)) = e (.y j (prev k)) := by
  funext q; cases q <;> simp [Y, e, first, last, prev, next, Fin.ext_iff, -Fin.val_eq_zero_iff]
  · omega
  · omega
  · rename_i h r
    by_cases hj : h = j <;> by_cases hr : r.val < L <;> simp_all <;> omega

theorem Yfirst {a b L : Nat} (j : Fin b) (hL : 0 < L) :
    Y (a:=a) (L:=L) j (e (.y j first)) = e .ty := by
  funext q; cases q <;> simp [Y, e, first, last, next, Fin.ext_iff, -Fin.val_eq_zero_iff]
  · omega
  · rename_i h k
    by_cases hj : h = j <;> by_cases hk : k.val < L <;> simp_all <;> omega

theorem Ym {a b L : Nat} (j : Fin b) : Y (a:=a) (L:=L) j (e .m) = zero := by
  funext q; cases q <;> simp [Y, e, zero]

theorem Xlast {a b L : Nat} (i : Fin a) : X (b:=b) (L:=L) i (e (.x i last)) = zero := by
  funext q; cases q <;> simp [X, e, zero, prev, last, Fin.ext_iff, -Fin.val_eq_zero_iff]
  rename_i h k
  by_cases hi : h = i <;> by_cases hk : k.val = 0 <;> simp_all <;> omega

theorem Yty {a b L : Nat} (j : Fin b) : Y (a:=a) (L:=L) j (e .ty) = zero := by
  funext q; cases q <;> simp [Y, e, zero]

-- Every dependency of X or Y moves strictly upward in these rank functions.
def rankX {a b L : Nat} : B a b L -> Nat
  | .x _ k => k.val+1
  | _ => 0

def rankY {a b L : Nat} : B a b L -> Nat
  | .y _ k => L-k.val
  | .ty | .m => L+1
  | _ => 0

theorem Xraises {a b L : Nat} (i : Fin a) (v : V a b L) (n : Nat)
    (hv : ∀ q, rankX q < n -> v q = 0) :
    ∀ q, rankX q < n+1 -> X i v q = 0 := by
  intro q hq; cases q <;> simp [X, rankX] at hq ⊢
  rename_i h k
  by_cases hi : h = i
  · subst h
    have ht : rankX (B.tx : B a b L) < n := by simp [rankX]; omega
    have hm : rankX (B.m : B a b L) < n := by simp [rankX]; omega
    have hp : k.val ≠ 0 -> rankX (B.x i (prev k) : B a b L) < n := by
      intro hk; simp [rankX, prev]; omega
    by_cases hk : k = 0
    · simp [hk, hv _ ht, hv _ hm]
    · have hkv : k.val ≠ 0 := by simpa using hk
      simp [hk, hv _ (hp hkv), hv _ hm]
  · simp [hi]

theorem Yraises {a b L : Nat} (j : Fin b) (v : V a b L) (n : Nat)
    (hv : ∀ q, rankY q < n -> v q = 0) :
    ∀ q, rankY q < n+1 -> Y j v q = 0 := by
  intro q hq; cases q <;> simp [Y, rankY] at hq ⊢
  · apply hv; simp [rankY, first]; omega
  · apply hv; simp [rankY, last]; omega
  · rename_i h k
    by_cases hh : h = j ∧ k.val < L
    · simp [hh]; apply hv; simp [rankY, next]; omega
    · intro he hl
      exact False.elim (hh ⟨he,hl⟩)

theorem XiterRaises {a b L : Nat} (i : Fin a) (v : V a b L) (n : Nat) :
    ∀ q, rankX q < n -> iter (X i) n v q = 0 := by
  induction n with
  | zero => intro q h; omega
  | succ n ih => exact Xraises i _ n ih

theorem YiterRaises {a b L : Nat} (j : Fin b) (v : V a b L) (n : Nat) :
    ∀ q, rankY q < n -> iter (Y j) n v q = 0 := by
  induction n with
  | zero => intro q h; omega
  | succ n ih => exact Yraises j _ n ih

theorem Xnilpotent {a b L : Nat} (i : Fin a) (v : V a b L) :
    iter (X i) (L+2) v = zero := by
  funext q; apply XiterRaises; cases q <;> simp [rankX] <;> omega

theorem Ynilpotent {a b L : Nat} (j : Fin b) (v : V a b L) :
    iter (Y j) (L+2) v = zero := by
  funext q; apply YiterRaises; cases q <;> simp [rankY] <;> omega

theorem XiterTx {a b L : Nat} (i : Fin a) (k : Nat) (hk : k ≤ L) :
    iter (X (b:=b) (L:=L) i) (k+1) (e .tx) = e (.x i ⟨k, by omega⟩) := by
  induction k with
  | zero => exact Xtx i
  | succ k ih =>
    change X i (iter (X i) (k+1) (e .tx)) = _
    rw [ih (by omega)]
    have hlt : (⟨k, by omega⟩ : Fin (L+1)).val < L := by simp; omega
    rw [Xstep i _ hlt]
    congr 2
    apply Fin.ext; simp [next]; omega

theorem Xendpoint {a b L : Nat} (i : Fin a) :
    iter (X (b:=b) (L:=L) i) (L+1) (e .tx) (.x i last) = 1 := by
  rw [XiterTx i L (Nat.le_refl _)]
  simp [e, last]

theorem YiterY {a b L : Nat} (j : Fin b) (v : V a b L) (n : Nat)
    (k : Fin (L+1)) (hk : k.val+n ≤ L) :
    iter (Y j) n v (.y j k) = v (.y j ⟨k.val+n, by omega⟩) := by
  induction n generalizing k with
  | zero => simp [iter]
  | succ n ih =>
    have hlt : k.val < L := by omega
    have hn : (next k).val = k.val+1 := by simp [next]; omega
    change Y j (iter (Y j) n v) (.y j k) = _
    simp [Y, hlt]
    rw [ih (next k) (by omega)]
    congr 2
    apply Fin.ext; simp [hn]; omega

theorem Yendpoint {a b L : Nat} (j : Fin b) :
    iter (Y (a:=a) (L:=L) j) (L+1) (e (.y j last)) .ty = 1 := by
  change iter (Y j) L (e (.y j last)) (.y j first) = 1
  rw [YiterY j _ L first (by simp [first])]
  simp [e, first, last]

#print axioms Xnilpotent
#print axioms Ynilpotent
#print axioms Xendpoint
#print axioms Yendpoint

#print axioms XY
#print axioms YX
#print axioms XX_ne
#print axioms YY_ne
#print axioms XZ
#print axioms ZX
#print axioms YZ
#print axioms ZY
#print axioms ZZ
#print axioms Xtx
#print axioms Xstep
#print axioms Ytop
#print axioms Ystep
#print axioms Yfirst
#print axioms Ym
#print axioms Xlast
#print axioms Yty

end SharedChain3
