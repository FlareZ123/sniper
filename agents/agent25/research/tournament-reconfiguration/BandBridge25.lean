import Std

namespace BandBridge25

-- A propositional formula on finitely many indexed Boolean variables.
inductive Form where
  | var : Nat → Form
  | lit : Bool → Form
  | neg : Form → Form
  | and : Form → Form → Form
  | or : Form → Form → Form

def eval (f : Nat → Bool) : Form → Bool
  | .var i => f i
  | .lit b => b
  | .neg e => !eval f e
  | .and e d => eval f e && eval f d
  | .or e d => eval f e || eval f d

def pNot : Option Bool → Option Bool
  | none => none
  | some b => some (!b)

def pAnd : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def pOr : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def peval (p : Nat → Option Bool) : Form → Option Bool
  | .var i => p i
  | .lit b => some b
  | .neg e => pNot (peval p e)
  | .and e d => pAnd (peval p e) (peval p d)
  | .or e d => pOr (peval p e) (peval p d)

theorem not_ok (a : Option Bool) (x b : Bool)
    (ha : ∀ v, a = some v → x = v) (h : pNot a = some b) : (!x) = b := by
  cases a with
  | none => simp [pNot] at h
  | some a => have he := ha a rfl; cases a <;> cases b <;> simp_all [pNot]

theorem and_ok (a d : Option Bool) (x y b : Bool)
    (ha : ∀ v, a = some v → x = v) (hd : ∀ v, d = some v → y = v)
    (h : pAnd a d = some b) : (x && y) = b := by
  cases a with
  | none =>
    cases d with
    | none => simp [pAnd] at h
    | some d => have he := hd d rfl; cases d <;> cases b <;> simp_all [pAnd]
  | some a =>
    have he := ha a rfl
    cases d with
    | none => cases a <;> cases b <;> simp_all [pAnd]
    | some d => have he' := hd d rfl; cases a <;> cases d <;> cases b <;> simp_all [pAnd]

theorem or_ok (a d : Option Bool) (x y b : Bool)
    (ha : ∀ v, a = some v → x = v) (hd : ∀ v, d = some v → y = v)
    (h : pOr a d = some b) : (x || y) = b := by
  cases a with
  | none =>
    cases d with
    | none => simp [pOr] at h
    | some d => have he := hd d rfl; cases d <;> cases b <;> simp_all [pOr]
  | some a =>
    have he := ha a rfl
    cases d with
    | none => cases a <;> cases b <;> simp_all [pOr]
    | some d => have he' := hd d rfl; cases a <;> cases d <;> cases b <;> simp_all [pOr]

theorem peval_sound (p : Nat → Option Bool) (f : Nat → Bool)
    (agree : ∀ i v, p i = some v → f i = v) (e : Form) (b : Bool)
    (h : peval p e = some b) : eval f e = b := by
  induction e generalizing b with
  | var i => exact agree i b h
  | lit c => simpa [eval,peval] using h
  | neg e ih => exact not_ok _ _ _ (fun v hv => ih v hv) h
  | and e d ih1 ih2 => exact and_ok _ _ _ _ _ (fun v hv => ih1 v hv) (fun v hv => ih2 v hv) h
  | or e d ih1 ih2 => exact or_ok _ _ _ _ _ (fun v hv => ih1 v hv) (fun v hv => ih2 v hv) h

-- The only certificate data are variable tests; each leaf must already
-- force the formula true under the partial assignment on its root path.
inductive Cover where
  | leaf : Nat → Cover
  | node : Nat → Cover → Cover → Cover

def update (p : Nat → Option Bool) (i : Nat) (v : Bool) : Nat → Option Bool :=
  fun j => if i = j then some v else p j

def verify (es : List Form) (p : Nat → Option Bool) : Cover → Bool
  | .leaf j => match es[j]? with
    | none => false
    | some e => peval p e == some true
  | .node i l r => verify es (update p i false) l && verify es (update p i true) r

theorem update_agrees (p : Nat → Option Bool) (f : Nat → Bool)
    (agree : ∀ j v, p j = some v → f j = v) (i : Nat) :
    ∀ j v, update p i (f i) j = some v → f j = v := by
  intro j v h
  by_cases he : i = j
  · subst j; simpa [update] using h
  · exact agree j v (by simpa [update,he] using h)

theorem verify_sound (es : List Form) (c : Cover) (p : Nat → Option Bool) (f : Nat → Bool)
    (agree : ∀ j v, p j = some v → f j = v) (h : verify es p c = true) : es.any (eval f) = true := by
  induction c generalizing p with
  | leaf j =>
    cases he : es[j]? with
    | none => simp [verify,he] at h
    | some e =>
      exact List.any_eq_true.mpr ⟨e,List.mem_of_getElem? he,
        peval_sound p f agree e true (by simpa [verify,he] using h)⟩
  | node i l r ihl ihr =>
    have hs : verify es (update p i false) l = true ∧ verify es (update p i true) r = true := by
      simpa [verify] using h
    have hag := update_agrees p f agree i
    cases he : f i with
    | false => exact ihl (update p i false) (by simpa only [he] using hag) hs.1
    | true => exact ihr (update p i true) (by simpa only [he] using hag) hs.2

def leF (a b : Form) : Form := .or (.neg a) b

def rect (f : Nat → Nat → Form) (i j k l : Nat) : Form :=
  .and (.and (.and (leF (f i k) (f i l)) (leF (f j k) (f j l)))
    (leF (f j k) (f i k))) (leF (f j l) (f i l))

def pairs4 : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def pairs3 : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def inds3 : List Nat := [0,1,2]

-- Variables 4*i+j encode a_i -> b_j, within each chain in forward order.
def disjointForms : List Form :=
  pairs4.flatMap (fun p => pairs4.map (fun q => rect (fun i j => .var (4*i+j)) p.1 p.2 q.1 q.2))

-- One common vertex: variables 0..8 are outside cross arcs. Variables
-- 9,10 and 11,12 encode the number of outside vertices preceding the
-- common vertex, low bit first. Test i < slot for i=0,1,2.
def before (base i : Nat) : Form :=
  if i = 0 then .or (.var base) (.var (base+1))
  else if i = 1 then .var (base+1)
  else .and (.var base) (.var (base+1))

def compat (i j : Nat) : Form :=
  let a := before 9 i
  let b := before 11 j
  let d := Form.var (3*i+j)
  .and (.or (.or (.neg a) b) d) (.or (.or (.neg b) a) (.neg d))

def commonForms : List Form :=
  let f := fun i j => Form.var (3*i+j)
  (pairs3.flatMap (fun p => pairs3.map (fun q => rect f p.1 p.2 q.1 q.2))) ++
  (inds3.flatMap (fun i => pairs3.map (fun q =>
      .and (.and (compat i q.1) (compat i q.2)) (leF (f i q.1) (f i q.2))))) ++
  (pairs3.flatMap (fun p => inds3.map (fun j =>
      .and (.and (compat p.1 j) (compat p.2 j)) (leF (f p.2 j) (f p.1 j)))))

def coverRect4 : Cover := (.node 0 (.node 1 (.node 4 (.node 5 (.leaf 0) (.node 2 (.node 6 (.leaf 1) (.node 9 (.node 10 (.leaf 9) (.leaf 21)) (.node 8 (.leaf 18) (.node 10 (.node 13 (.node 12 (.leaf 12) (.node 14 (.leaf 15) (.leaf 27))) (.node 12 (.leaf 24) (.leaf 30))) (.leaf 21))))) (.node 6 (.leaf 1) (.leaf 1)))) (.node 8 (.node 9 (.leaf 6) (.node 5 (.node 2 (.node 6 (.leaf 3) (.node 10 (.leaf 7) (.leaf 19))) (.node 6 (.leaf 3) (.leaf 3))) (.leaf 18))) (.node 5 (.node 6 (.node 2 (.leaf 3) (.leaf 3)) (.node 2 (.node 10 (.node 9 (.leaf 9) (.node 12 (.node 13 (.leaf 12) (.leaf 30)) (.node 13 (.node 14 (.leaf 15) (.leaf 25)) (.leaf 30)))) (.leaf 19)) (.leaf 3))) (.node 9 (.node 10 (.node 2 (.leaf 9) (.leaf 9)) (.node 6 (.node 2 (.node 12 (.node 13 (.leaf 12) (.leaf 24)) (.node 13 (.node 14 (.leaf 15) (.leaf 31)) (.leaf 24))) (.leaf 9)) (.leaf 19))) (.leaf 18))))) (.node 4 (.node 5 (.leaf 0) (.leaf 0)) (.node 8 (.node 9 (.leaf 6) (.leaf 6)) (.node 12 (.node 13 (.leaf 12) (.leaf 12)) (.node 5 (.node 6 (.node 2 (.node 7 (.node 3 (.leaf 5) (.leaf 4)) (.node 3 (.node 11 (.node 10 (.leaf 11) (.node 9 (.leaf 22) (.node 13 (.node 14 (.leaf 27) (.leaf 31)) (.leaf 30)))) (.leaf 20)) (.leaf 4))) (.leaf 3)) (.node 2 (.node 10 (.node 9 (.leaf 21) (.node 13 (.node 14 (.leaf 27) (.leaf 25)) (.leaf 30))) (.leaf 19)) (.leaf 3))) (.node 9 (.node 13 (.node 10 (.node 2 (.node 6 (.node 14 (.leaf 33) (.node 11 (.node 3 (.leaf 11) (.leaf 10)) (.node 7 (.node 3 (.leaf 5) (.leaf 5)) (.leaf 20)))) (.leaf 21)) (.leaf 9)) (.node 14 (.leaf 33) (.leaf 31))) (.leaf 24)) (.leaf 18))))))) (.node 1 (.node 2 (.node 5 (.node 6 (.leaf 3) (.node 3 (.node 7 (.leaf 4) (.node 10 (.node 11 (.leaf 11) (.leaf 23)) (.node 9 (.leaf 21) (.node 11 (.node 14 (.node 13 (.leaf 15) (.node 15 (.leaf 17) (.leaf 29))) (.node 13 (.leaf 27) (.leaf 33))) (.leaf 23))))) (.node 7 (.leaf 4) (.leaf 4)))) (.node 9 (.node 10 (.leaf 9) (.node 6 (.node 3 (.node 7 (.leaf 5) (.node 11 (.leaf 10) (.leaf 22))) (.node 7 (.leaf 5) (.leaf 5))) (.leaf 21))) (.node 4 (.node 8 (.leaf 18) (.node 13 (.node 12 (.leaf 24) (.node 14 (.leaf 15) (.node 10 (.node 6 (.node 3 (.node 7 (.leaf 5) (.node 11 (.leaf 11) (.leaf 22))) (.node 7 (.leaf 2) (.leaf 2))) (.leaf 27)) (.leaf 31)))) (.node 12 (.leaf 24) (.leaf 30)))) (.node 8 (.leaf 18) (.leaf 18))))) (.node 6 (.node 4 (.leaf 1) (.node 5 (.leaf 3) (.node 8 (.node 9 (.leaf 18) (.leaf 18)) (.node 9 (.node 10 (.leaf 9) (.leaf 7)) (.leaf 18))))) (.node 4 (.leaf 1) (.leaf 1)))) (.node 4 (.node 5 (.leaf 0) (.leaf 0)) (.node 5 (.node 2 (.node 3 (.node 8 (.node 9 (.leaf 6) (.leaf 6)) (.node 9 (.node 6 (.node 7 (.leaf 5) (.node 11 (.leaf 22) (.leaf 20))) (.node 10 (.leaf 21) (.leaf 19))) (.leaf 6))) (.node 7 (.leaf 4) (.leaf 2))) (.node 6 (.leaf 3) (.leaf 1))) (.leaf 0)))))

def coverCommon : Cover := (.node 0 (.node 1 (.node 3 (.node 4 (.leaf 0) (.node 2 (.node 5 (.leaf 1) (.node 7 (.node 8 (.leaf 5) (.leaf 8)) (.node 6 (.leaf 6) (.node 8 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 14) (.leaf 9)) (.node 12 (.leaf 12) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 12) (.leaf 9))) (.node 11 (.node 12 (.leaf 14) (.leaf 9)) (.node 12 (.leaf 12) (.leaf 9))))) (.leaf 8))))) (.node 5 (.leaf 1) (.leaf 1)))) (.node 6 (.node 7 (.leaf 3) (.node 4 (.node 2 (.node 5 (.leaf 2) (.node 8 (.leaf 4) (.leaf 7))) (.node 5 (.leaf 2) (.leaf 2))) (.leaf 6))) (.node 4 (.node 5 (.node 2 (.leaf 2) (.leaf 2)) (.node 2 (.node 8 (.node 7 (.leaf 5) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 13) (.leaf 9)) (.node 12 (.leaf 13) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 13) (.leaf 9)) (.node 12 (.leaf 14) (.leaf 9))) (.node 11 (.node 12 (.leaf 13) (.leaf 9)) (.node 12 (.leaf 13) (.leaf 9)))))) (.leaf 7)) (.leaf 2))) (.node 7 (.node 8 (.node 2 (.leaf 5) (.leaf 5)) (.node 5 (.node 2 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 12) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 17) (.leaf 9))) (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 12) (.leaf 9))))) (.leaf 5)) (.leaf 7))) (.leaf 6))))) (.node 3 (.node 4 (.leaf 0) (.leaf 0)) (.node 6 (.node 7 (.leaf 3) (.leaf 3)) (.node 4 (.node 5 (.node 2 (.node 7 (.node 8 (.leaf 8) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 10)) (.node 12 (.leaf 9) (.leaf 10))) (.node 11 (.node 12 (.leaf 16) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 14) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 16) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))))) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 10)) (.node 12 (.leaf 9) (.leaf 10))) (.node 11 (.node 12 (.leaf 15) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 14) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 15) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))))) (.leaf 2)) (.node 2 (.node 8 (.node 7 (.leaf 8) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 10)) (.node 12 (.leaf 9) (.leaf 10))) (.node 11 (.node 12 (.leaf 13) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 13) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 13) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))))) (.leaf 7)) (.leaf 2))) (.node 7 (.node 8 (.node 2 (.node 5 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 10)) (.node 12 (.leaf 9) (.leaf 10))) (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))))) (.leaf 8)) (.leaf 5)) (.node 5 (.node 2 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 10)) (.node 12 (.leaf 9) (.leaf 10))) (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 12) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))))) (.leaf 5)) (.leaf 7))) (.leaf 6)))))) (.node 1 (.node 2 (.node 4 (.node 5 (.leaf 2) (.node 7 (.node 8 (.leaf 5) (.leaf 8)) (.node 3 (.node 6 (.node 8 (.leaf 7) (.leaf 7)) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 11) (.leaf 11)) (.node 12 (.leaf 11) (.leaf 11))) (.node 11 (.node 12 (.leaf 15) (.leaf 12)) (.node 12 (.leaf 13) (.leaf 11)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11))) (.node 11 (.node 12 (.leaf 15) (.leaf 12)) (.node 12 (.leaf 13) (.leaf 11)))))) (.node 6 (.node 8 (.leaf 7) (.leaf 7)) (.node 8 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 11) (.leaf 11)) (.node 12 (.leaf 11) (.leaf 11))) (.node 11 (.node 12 (.leaf 13) (.leaf 13)) (.node 12 (.leaf 13) (.leaf 11)))) (.node 10 (.node 11 (.node 12 (.leaf 13) (.leaf 14)) (.node 12 (.leaf 14) (.leaf 11))) (.node 11 (.node 12 (.leaf 13) (.leaf 13)) (.node 12 (.leaf 13) (.leaf 11))))) (.leaf 7)))))) (.node 7 (.node 8 (.leaf 5) (.node 5 (.node 3 (.node 6 (.leaf 6) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 11) (.leaf 11)) (.node 12 (.leaf 11) (.leaf 11))) (.node 11 (.node 12 (.leaf 16) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 13)) (.node 12 (.leaf 12) (.leaf 11))) (.node 11 (.node 12 (.leaf 16) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11)))))) (.node 6 (.leaf 6) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 11) (.leaf 11)) (.node 12 (.leaf 11) (.leaf 11))) (.node 11 (.node 12 (.leaf 12) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 17)) (.node 12 (.leaf 17) (.leaf 11))) (.node 11 (.node 12 (.leaf 12) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11))))))) (.leaf 8))) (.node 3 (.node 6 (.leaf 6) (.node 5 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 11) (.leaf 11)) (.node 12 (.leaf 11) (.leaf 11))) (.node 11 (.node 12 (.leaf 15) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 13)) (.node 12 (.leaf 12) (.leaf 11))) (.node 11 (.node 12 (.leaf 15) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11))))) (.node 8 (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 11) (.leaf 11)) (.node 12 (.leaf 11) (.leaf 11))) (.node 11 (.node 12 (.leaf 14) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11)))) (.node 10 (.node 11 (.node 12 (.leaf 12) (.leaf 13)) (.node 12 (.leaf 12) (.leaf 11))) (.node 11 (.node 12 (.leaf 14) (.leaf 12)) (.node 12 (.leaf 12) (.leaf 11))))) (.leaf 8)))) (.node 6 (.leaf 6) (.leaf 6))))) (.node 5 (.node 3 (.leaf 1) (.node 4 (.leaf 2) (.node 6 (.node 7 (.leaf 6) (.leaf 6)) (.node 7 (.node 8 (.leaf 5) (.leaf 4)) (.leaf 6))))) (.node 3 (.leaf 1) (.leaf 1)))) (.node 3 (.node 4 (.leaf 0) (.leaf 0)) (.node 4 (.node 2 (.node 6 (.node 7 (.leaf 3) (.leaf 3)) (.node 7 (.node 5 (.node 8 (.leaf 8) (.node 9 (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 14)) (.node 12 (.leaf 14) (.leaf 14))) (.node 11 (.node 12 (.leaf 9) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))) (.node 10 (.node 11 (.node 12 (.leaf 9) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9))) (.node 11 (.node 12 (.leaf 9) (.leaf 9)) (.node 12 (.leaf 9) (.leaf 9)))))) (.node 8 (.leaf 8) (.leaf 7))) (.leaf 3))) (.node 5 (.leaf 2) (.leaf 1))) (.leaf 0)))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem disjoint_cert : verify disjointForms (fun _ => none) coverRect4 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem common_cert : verify commonForms (fun _ => none) coverCommon = true := by decide

theorem disjoint_bridge (f : Nat → Bool) : disjointForms.any (eval f) = true :=
  verify_sound disjointForms coverRect4 (fun _ => none) f (by simp) disjoint_cert

theorem one_common_bridge (f : Nat → Bool) : commonForms.any (eval f) = true :=
  verify_sound commonForms coverCommon (fun _ => none) f (by simp) common_cert

#print axioms disjoint_bridge
#print axioms one_common_bridge
end BandBridge25
