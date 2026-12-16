import Std

namespace PowerfulMatchings3

-- The actual matrix field is F2, implemented as Bool with xor addition.
-- The auxiliary finite field appears only in the matching incidence hypothesis.
inductive B (a b m h : Nat) where
  | top : Fin a -> B a b m h
  | bot : Fin b -> B a b m h
  | mid : Fin m -> B a b m h
  | c1 : Fin h -> B a b m h
  | c2 : Fin h -> B a b m h
  | c3 : Fin h -> B a b m h
  deriving DecidableEq

abbrev V (a b m h : Nat) := B a b m h -> Bool

structure Incidence (a b m r h : Nat) where
  u : Fin r -> Fin a
  v : Fin r -> Fin b
  mid : Fin r -> Fin m
  hu : Fin h -> Fin a
  hv : Fin h -> Fin b

variable {a b m r h : Nat}
variable (C : Incidence a b m r h)

abbrev Op (a b m h : Nat) := V a b m h -> V a b m h

def zero : V a b m h := fun _ => false

def add (x y : V a b m h) : V a b m h := fun i => xor (x i) (y i)

def unit (F : Op a b m h) : Op a b m h := fun v => add v (F v)

def Z (i : Fin a) (j : Fin b) (v : V a b m h) : V a b m h
  | .top k => if k = i then v (.bot j) else false
  | _ => false

def X (e : Fin r) (v : V a b m h) : V a b m h
  | .top i => if i = C.u e then v (.mid (C.mid e)) else false
  | .mid k => if k = C.mid e then v (.bot (C.v e)) else false
  | _ => false

def T (j : Fin h) (v : V a b m h) : V a b m h
  | .top i => if i = C.hu j then v (.c3 j) else false
  | .c1 k => if k = j then v (.bot (C.hv j)) else false
  | .c2 k => if k = j then v (.c1 j) else false
  | .c3 k => if k = j then v (.c2 j) else false
  | _ => false

def lin (F : Op a b m h) : Prop := ∀ v w, F (add v w) = add (F v) (F w)

theorem Xlin (e : Fin r) : lin (X C e) := by
  intro v w; funext k; cases k <;> simp [X, add, Bool.and_xor_distrib_left]

theorem Tlin (j : Fin h) : lin (T C j) := by
  intro v w; funext k; cases k <;> simp [T, add, Bool.and_xor_distrib_left]

theorem Zlin (i : Fin a) (j : Fin b) : lin (Z (m:=m) (h:=h) i j) := by
  intro v w; funext k; cases k <;> simp [Z, add, Bool.and_xor_distrib_left]

theorem XX (e f : Fin r) (v : V a b m h) :
    X C e (X C f v) = if C.mid e = C.mid f then Z (C.u e) (C.v f) v else zero := by
  by_cases heq : C.mid e = C.mid f
  · funext k; cases k <;> simp [X, Z, heq]
  · funext k; cases k <;> simp [X, zero, heq]

theorem XT (e : Fin r) (j : Fin h) (v : V a b m h) : X C e (T C j v) = zero := by
  funext k; cases k <;> simp [X, T, zero]

theorem TX (e : Fin r) (j : Fin h) (v : V a b m h) : T C j (X C e v) = zero := by
  funext k; cases k <;> simp [X, T, zero]

theorem TT_ne (j k : Fin h) (hne : j ≠ k) (v : V a b m h) : T C j (T C k v) = zero := by
  funext q; cases q <;> simp [T, zero, hne]

theorem XZ (e : Fin r) (i : Fin a) (j : Fin b) (v : V a b m h) : X C e (Z i j v) = zero := by
  funext k; cases k <;> simp [X, Z, zero]

theorem ZX (e : Fin r) (i : Fin a) (j : Fin b) (v : V a b m h) : Z i j (X C e v) = zero := by
  funext k; cases k <;> simp [X, Z, zero]

theorem TZ (k : Fin h) (i : Fin a) (j : Fin b) (v : V a b m h) : T C k (Z i j v) = zero := by
  funext q; cases q <;> simp [T, Z, zero]

theorem ZT (k : Fin h) (i : Fin a) (j : Fin b) (v : V a b m h) : Z i j (T C k v) = zero := by
  funext q; cases q <;> simp [T, Z, zero]

theorem ZZ (i i' : Fin a) (j j' : Fin b) (v : V a b m h) : Z i j (Z i' j' v) = zero := by
  funext q; cases q <;> simp [Z, zero]

def iter (F : Op a b m h) : Nat -> Op a b m h
  | 0 => id
  | k+1 => fun v => F (iter F k v)

theorem Tpow2 (j : Fin h) (v : V a b m h) :
    iter (T C j) 2 v = (fun q => match q with
      | .top i => if i = C.hu j then v (.c2 j) else false
      | .c2 k => if k = j then v (.bot (C.hv j)) else false
      | .c3 k => if k = j then v (.c1 j) else false
      | _ => false) := by
  funext q; cases q <;> simp [iter, T]

theorem Tpow4 (j : Fin h) (v : V a b m h) : iter (T C j) 4 v = Z (C.hu j) (C.hv j) v := by
  funext q; cases q <;> simp [iter, T, Z]

theorem Tpow5 (j : Fin h) (v : V a b m h) : iter (T C j) 5 v = zero := by
  change T C j (iter (T C j) 4 v) = zero
  rw [Tpow4]; exact TZ C j _ _ v

theorem comp_lin (F G : Op a b m h) (hF : lin F) (hG : lin G) : lin (fun v => F (G v)) := by
  intro v w; change F (G (add v w)) = _; rw [hG, hF]

theorem unit_square (F : Op a b m h) (hf : lin F) (v : V a b m h) :
    unit F (unit F v) = unit (fun z => F (F z)) v := by
  unfold unit; rw [hf]
  funext q; simp only [add]
  cases v q <;> cases F v q <;> cases F (F v) q <;> rfl

theorem unit_X_square (e : Fin r) (v : V a b m h) :
    iter (unit (X C e)) 2 v = unit (Z (C.u e) (C.v e)) v := by
  change unit (X C e) (unit (X C e) v) = _
  rw [unit_square _ (Xlin C e)]
  unfold unit; dsimp; rw [XX]; simp

theorem unit_Z_square (i : Fin a) (j : Fin b) (v : V a b m h) :
    iter (unit (Z i j)) 2 v = v := by
  change unit (Z i j) (unit (Z i j) v) = _
  rw [unit_square _ (Zlin i j)]
  unfold unit; dsimp; rw [ZZ]; funext q; simp [add, zero]

theorem unit_X_fourth (e : Fin r) (v : V a b m h) : iter (unit (X C e)) 4 v = v := by
  change iter (unit (X C e)) 2 (iter (unit (X C e)) 2 v) = v
  rw [unit_X_square, unit_X_square]
  exact unit_Z_square _ _ v

theorem unit_T_square (j : Fin h) (v : V a b m h) :
    iter (unit (T C j)) 2 v = unit (iter (T C j) 2) v := by
  exact unit_square _ (Tlin C j) v

theorem unit_T_fourth (j : Fin h) (v : V a b m h) :
    iter (unit (T C j)) 4 v = unit (Z (C.hu j) (C.hv j)) v := by
  change iter (unit (T C j)) 2 (iter (unit (T C j)) 2 v) = _
  rw [unit_T_square, unit_T_square]
  have hl : lin (iter (T C j) 2) := comp_lin (T C j) (T C j) (Tlin C j) (Tlin C j)
  rw [unit_square _ hl]
  change add v (iter (T C j) 4 v) = add v (Z (C.hu j) (C.hv j) v)
  rw [Tpow4]

theorem unit_T_eighth (j : Fin h) (v : V a b m h) : iter (unit (T C j)) 8 v = v := by
  change iter (unit (T C j)) 4 (iter (unit (T C j)) 4 v) = v
  rw [unit_T_fourth, unit_T_fourth]
  exact unit_Z_square _ _ v

theorem Zzero (i : Fin a) (j : Fin b) : Z i j (zero : V a b m h) = zero := by
  funext q; cases q <;> simp [Z, zero]

-- Unit swap identity; the correction is a product of the two cross coordinates.
theorem Xswap_same (e f : Fin r) (heq : C.mid e = C.mid f) (v : V a b m h) :
    unit (X C e) (unit (X C f) v) =
      unit (Z (C.u e) (C.v f)) (unit (Z (C.u f) (C.v e)) (unit (X C f) (unit (X C e) v))) := by
  have hX (i : Fin r) (v w : V a b m h) : X C i (add v w) = add (X C i v) (X C i w) := Xlin C i v w
  have hZ (i : Fin a) (j : Fin b) (v w : V a b m h) : Z i j (add v w) = add (Z i j v) (Z i j w) := Zlin i j v w
  unfold unit
  simp only [hX, hZ, XX, ZX, ZZ, Zzero, heq, ite_true]
  funext q; simp only [add, zero]
  cases v q <;> cases X C e v q <;> cases X C f v q <;>
    cases Z (C.u e) (C.v f) v q <;> cases Z (C.u f) (C.v e) v q <;> rfl

theorem unit_commute_of_zero (F G : Op a b m h) (hF : lin F) (hG : lin G)
    (hFG : ∀ v, F (G v) = zero) (hGF : ∀ v, G (F v) = zero) (v : V a b m h) :
    unit F (unit G v) = unit G (unit F v) := by
  unfold unit; rw [hF, hG, hFG, hGF]
  funext q; simp only [add, zero]
  cases v q <;> cases F v q <;> cases G v q <;> rfl

theorem Xswap_diff (e f : Fin r) (hne : C.mid e ≠ C.mid f) (v : V a b m h) :
    unit (X C e) (unit (X C f) v) = unit (X C f) (unit (X C e) v) := by
  apply unit_commute_of_zero _ _ (Xlin C e) (Xlin C f)
  · intro w; simp [XX, hne]
  · intro w; simp [XX, Ne.symm hne]

theorem XTcommute (e : Fin r) (j : Fin h) (v : V a b m h) :
    unit (X C e) (unit (T C j) v) = unit (T C j) (unit (X C e) v) :=
  unit_commute_of_zero _ _ (Xlin C e) (Tlin C j) (XT C e j) (TX C e j) v

theorem TTcommute (j k : Fin h) (hne : j ≠ k) (v : V a b m h) :
    unit (T C j) (unit (T C k) v) = unit (T C k) (unit (T C j) v) :=
  unit_commute_of_zero _ _ (Tlin C j) (Tlin C k) (TT_ne C j k hne) (TT_ne C k j (Ne.symm hne)) v

theorem ZXcommute (e : Fin r) (i : Fin a) (j : Fin b) (v : V a b m h) :
    unit (Z i j) (unit (X C e) v) = unit (X C e) (unit (Z i j) v) :=
  unit_commute_of_zero _ _ (Zlin i j) (Xlin C e) (ZX C e i j) (XZ C e i j) v

theorem ZTcommute (k : Fin h) (i : Fin a) (j : Fin b) (v : V a b m h) :
    unit (Z i j) (unit (T C k) v) = unit (T C k) (unit (Z i j) v) :=
  unit_commute_of_zero _ _ (Zlin i j) (Tlin C k) (ZT C k i j) (TZ C k i j) v

-- The exact matching hypothesis used in the analytic construction.
def holeCovered : Prop := ∀ e f : Fin r, e ≠ f -> C.mid e = C.mid f ->
  ∃ j k : Fin h, C.hu j = C.u e ∧ C.hv j = C.v f ∧
    C.hu k = C.u f ∧ C.hv k = C.v e

theorem Xswap_fourth_roots (hc : holeCovered C) (e f : Fin r) (hne : e ≠ f)
    (heq : C.mid e = C.mid f) (v : V a b m h) :
    ∃ j k : Fin h,
      unit (X C e) (unit (X C f) v) =
      iter (unit (T C j)) 4 (iter (unit (T C k)) 4 (unit (X C f) (unit (X C e) v))) := by
  obtain ⟨j,k,hj,hj',hk,hk'⟩ := hc e f hne heq
  refine ⟨j,k,?_⟩
  rw [unit_T_fourth, unit_T_fourth, hj, hj', hk, hk']
  exact Xswap_same C e f heq v

-- Faithfulness of the endpoint/private-chain coordinates.
def basis (q : B a b m h) : V a b m h := fun k => decide (k = q)

theorem square_private_detect (j : Fin h) :
    iter (unit (T C j)) 2 (basis (.c1 j)) (.c3 j) = true := by
  rw [unit_T_square]; simp [unit, add, Tpow2, basis]

theorem square_private_other (j k : Fin h) (hne : j ≠ k) :
    iter (unit (T C k)) 2 (basis (.c1 j)) (.c3 j) = false := by
  rw [unit_T_square]; simp [unit, add, Tpow2, basis, hne]

theorem Z_endpoint_detect (i : Fin a) (j : Fin b) :
    unit (Z (m:=m) (h:=h) i j) (basis (.bot j)) (.top i) = true := by
  simp [unit, Z, add, basis]

theorem Z_endpoint_other (i i' : Fin a) (j j' : Fin b)
    (hne : (i,j) ≠ (i',j')) :
    unit (Z (m:=m) (h:=h) i' j') (basis (.bot j)) (.top i) = false := by
  simp [unit, Z, add, basis]
  intro hi hj
  apply hne; exact Prod.ext hi hj.symm

#print axioms XX
#print axioms XT
#print axioms TX
#print axioms TT_ne
#print axioms XZ
#print axioms ZX
#print axioms TZ
#print axioms ZT
#print axioms ZZ
#print axioms Tpow2
#print axioms Tpow4
#print axioms Tpow5
#print axioms unit_X_square
#print axioms unit_X_fourth
#print axioms unit_T_square
#print axioms unit_T_fourth
#print axioms unit_T_eighth
#print axioms Xswap_same
#print axioms Xswap_diff
#print axioms XTcommute
#print axioms TTcommute
#print axioms ZXcommute
#print axioms ZTcommute
#print axioms Xswap_fourth_roots
#print axioms square_private_detect
#print axioms square_private_other
#print axioms Z_endpoint_detect
#print axioms Z_endpoint_other

end PowerfulMatchings3
