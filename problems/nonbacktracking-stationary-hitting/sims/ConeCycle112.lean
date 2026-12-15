import Std

namespace ConeCycle112

/-! Independent terminal profile proof: actual finite Boolean column counts,
    exact residue gates, and four- and six-window contradictions. The extraction
    of the leading support and the graph/Schur hypotheses remain analytic. -/

def bit (b : Bool) : Int := if b then 1 else 0

def count {α : Type} (cs : List α) (p : α → Bool) : Int :=
  (cs.map (fun c => bit (p c))).sum

structure Four where
  u : Bool
  x : Bool
  y : Bool
  v : Bool

structure Six where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  f : Bool

def rows4 (cs : List Four) : Int :=
  count cs Four.u + count cs Four.x + count cs Four.y + count cs Four.v

def pairs4 (cs : List Four) : Int :=
  count cs (fun t => t.u && t.x) + count cs (fun t => t.u && t.y) +
  count cs (fun t => t.u && t.v) + count cs (fun t => t.x && t.y) +
  count cs (fun t => t.x && t.v) + count cs (fun t => t.y && t.v)

def rows6 (cs : List Six) : Int :=
  count cs Six.a + count cs Six.b + count cs Six.c +
  count cs Six.d + count cs Six.e + count cs Six.f

-- The two parity classes are {a,c,e} and {b,d,f}.
def same6 (cs : List Six) : Int :=
  count cs (fun t => t.a && t.c) + count cs (fun t => t.a && t.e) +
  count cs (fun t => t.c && t.e) + count cs (fun t => t.b && t.d) +
  count cs (fun t => t.b && t.f) + count cs (fun t => t.d && t.f)

def cross6 (cs : List Six) : Int :=
  count cs (fun t => t.a && t.b) + count cs (fun t => t.a && t.d) +
  count cs (fun t => t.a && t.f) + count cs (fun t => t.c && t.b) +
  count cs (fun t => t.c && t.d) + count cs (fun t => t.c && t.f) +
  count cs (fun t => t.e && t.b) + count cs (fun t => t.e && t.d) +
  count cs (fun t => t.e && t.f)

-- A column containing k marked rows contributes k on the left and
-- 1 + choose(k,2) on the right, including an empty column.
theorem singleton4 (t : Four) : rows4 [t] ≤ 1 + pairs4 [t] := by
  rcases t with ⟨u,x,y,v⟩
  cases u <;> cases x <;> cases y <;> cases v <;> decide

theorem singleton6 (t : Six) : rows6 [t] ≤ 1 + same6 [t] + cross6 [t] := by
  rcases t with ⟨a,b,c,d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

theorem bonferroni4 (cs : List Four) :
    rows4 cs ≤ (cs.length : Int) + pairs4 cs := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    have hc := singleton4 c
    simp [rows4, pairs4, count] at hc ih ⊢
    omega

theorem bonferroni6 (cs : List Six) :
    rows6 cs ≤ (cs.length : Int) + same6 cs + cross6 cs := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    have hc := singleton6 c
    simp [rows6, same6, cross6, count] at hc ih ⊢
    omega

-- An intersection inequality, proved columnwise for arbitrary lists.
theorem count_triangle {α : Type} (cs : List α) (p q r : α → Bool) :
    count cs (fun t => p t && q t) + count cs (fun t => p t && r t) ≤
    count cs p + count cs (fun t => q t && r t) := by
  induction cs with
  | nil => simp [count]
  | cons c cs ih =>
    have hc : bit (p c && q c) + bit (p c && r c) ≤
        bit (p c) + bit (q c && r c) := by
      cases p c <;> cases q c <;> cases r c <;> decide
    simp [count] at ih ⊢
    omega

-- The quadratic contrast and additive rectangle identities over Z/529.
theorem diagonal_contrast (g : Int) (hm : (822-2*g) % 529 = 0) :
    g % 529 = 411 := by omega

theorem common_neighbor (x y r s : Int)
    (he : x % 529 = y % 529) (hm : (x-y-r+s) % 529 = 0) :
    r % 529 = s % 529 := by omega

theorem additive_rectangle (a b c d : Int)
    (hr : (a-b-c+d) % 529 = 0)
    (hb : b % 529 = d % 529) : a % 529 = c % 529 := by omega

-- Translate the literal four residual rows into the scalar union condition.
theorem four_union (cs : List Four) (f q1 q2 d : Int)
    (hY : (cs.length : Int) = 3286-f)
    (hu : count cs Four.u = 1219-f)
    (hx : count cs Four.x = 1219-f)
    (hy : count cs Four.y = 1219-f)
    (hv : count cs Four.v = 1219-f)
    (hux : count cs (fun t => t.u && t.x) = 0)
    (hxy : count cs (fun t => t.x && t.y) = 0)
    (hyv : count cs (fun t => t.y && t.v) = 0)
    (huy : count cs (fun t => t.u && t.y) = q1-f)
    (hxv : count cs (fun t => t.x && t.v) = q2-f)
    (huv : count cs (fun t => t.u && t.v) = d) :
    1590 ≤ f+q1+q2+d := by
  have h := bonferroni4 cs
  unfold rows4 pairs4 at h
  omega

-- Residue + genuine real pair caps, not a graph enumeration.
theorem same_nonedge (q : Int) (h0 : 0 ≤ q) (hc : q ≤ 927)
    (hm : q % 529 = 411) : q = 411 := by omega

theorem same_edge (q : Int) (h0 : 0 ≤ q) (hc : q ≤ 1074)
    (hm : q % 529 = 19) : q = 19 ∨ q = 548 := by omega

def SameGate (q : Int) (extra : Bool) : Prop :=
  if extra then 0 ≤ q ∧ q ≤ 1074 ∧ q % 529 = 19
  else 0 ≤ q ∧ q ≤ 927 ∧ q % 529 = 411

def CrossGate (f d : Int) (extra : Bool) : Prop :=
  if extra then d % 529 = 0 ∧ f+d ≤ 1074
  else d % 529 = 392 ∧ f+d ≤ 927

-- Three active neighbors: u is the center, disjoint from all residual
-- neighbor rows. At least one neighbor pair is not an F-edge.
theorem trivalent_terminal (cs : List Four) (f q1 q2 q3 : Int)
    (e1 e2 e3 : Bool) (hY : (cs.length : Int) = 3286-f)
    (hu : count cs Four.u = 1219-f)
    (hx : count cs Four.x = 1219-f)
    (hy : count cs Four.y = 1219-f)
    (hv : count cs Four.v = 1219-f)
    (hux : count cs (fun t => t.u && t.x) = 0)
    (huy : count cs (fun t => t.u && t.y) = 0)
    (huv : count cs (fun t => t.u && t.v) = 0)
    (hxy : count cs (fun t => t.x && t.y) = q1-f)
    (hxv : count cs (fun t => t.x && t.v) = q2-f)
    (hyv : count cs (fun t => t.y && t.v) = q3-f)
    (h1 : SameGate q1 e1) (h2 : SameGate q2 e2)
    (h3 : SameGate q3 e3)
    (hn : ¬ (e1 = true ∧ e2 = true ∧ e3 = true)) : False := by
  have h := bonferroni4 cs
  unfold rows4 pairs4 at h
  cases e1 <;> cases e2 <;> cases e3 <;>
    simp [SameGate] at h1 h2 h3 hn <;> omega

-- Extra F-edges form a matching. It is allowed that BOTH same-parity
-- pairs are extra edges; this removes the old three-edge-connectivity gate.
theorem four_window (f q1 q2 d : Int) (e1 e2 e3 : Bool)
    (hf : 0 ≤ f) (_h1f : f ≤ q1) (h2f : f ≤ q2) (hd : 0 ≤ d)
    (h1 : SameGate q1 e1) (h2 : SameGate q2 e2)
    (h3 : CrossGate f d e3)
    (hmatch : e3 = true → e1 = false ∧ e2 = false)
    (ht1 : q1+d ≤ 1219) (ht2 : q2+d ≤ 1219)
    (hun : 1590 ≤ f+q1+q2+d) : 102 ≤ f := by
  cases e1 <;> cases e2 <;> cases e3 <;>
    simp [SameGate, CrossGate] at h1 h2 h3 hmatch <;> omega

theorem chordless_window (f q1 q2 d : Int)
    (hf : 0 ≤ f) (hd : 0 ≤ d)
    (h1 : SameGate q1 false) (h2 : SameGate q2 false)
    (h3 : CrossGate f d false) (ht : q1+d ≤ 1219)
    (hun : 1590 ≤ f+q1+q2+d) : 376 ≤ f := by
  simp [SameGate, CrossGate] at h1 h2 h3
  omega

-- No cut assumption: at most one chord in a proper four-cycle.
theorem four_cycle (f q1 q2 : Int) (e1 e2 : Bool)
    (_hf : 0 ≤ f) (_h1f : f ≤ q1) (h2f : f ≤ q2)
    (h1 : SameGate q1 e1) (h2 : SameGate q2 e2)
    (hmatch : ¬ (e1 = true ∧ e2 = true))
    (hun : 1590 ≤ f+q1+q2) : False := by
  cases e1 <;> cases e2 <;>
    simp [SameGate] at h1 h2 hmatch <;> omega

theorem same_residual (f q : Int) (extra : Bool)
    (_hf : f ≤ q) (h : SameGate q extra) :
    q-f ≤ 411-f+137*bit extra := by
  cases extra <;> simp [SameGate, bit] at h ⊢ <;> omega

theorem cross_residual (f d : Int) (extra : Bool)
    (hf : 376 ≤ f) (_hd : 0 ≤ d) (h : CrossGate f d extra) :
    d ≤ 392+137*bit extra := by
  cases extra <;> simp [CrossGate, bit] at h ⊢ <;> omega

-- The six actual Boolean rows have six same-parity and nine cross-parity
-- pairs. The graph argument bounds the nonactive cross pairs by four and
-- the total extra matching edges by two. All counted intersections are
-- after removal of the f full columns.
theorem six_window (cs : List Six) (f kSame kCross : Int)
    (hf : 376 ≤ f) (hY : (cs.length : Int) = 3286-f)
    (ha : count cs Six.a = 1219-f)
    (hb : count cs Six.b = 1219-f)
    (hc : count cs Six.c = 1219-f)
    (hd : count cs Six.d = 1219-f)
    (he : count cs Six.e = 1219-f)
    (hg : count cs Six.f = 1219-f)
    (hs : same6 cs ≤ 6*(411-f)+137*kSame)
    (hx : cross6 cs ≤ 4*392+137*kCross)
    (hk : kSame+kCross ≤ 2) : False := by
  have h := bonferroni6 cs
  unfold rows6 at h
  omega

-- Generalized algebraic gap in the six-row comparison. Coefficients
-- match the proof's exact pair-type and matching-edge counts.
theorem abstract_six_gap (a Y c m h f : Int)
    (hf : 4*a-Y-2*c-(m-h) ≤ f)
    (hu : 6*a-6*c-4*(m-h)-2*h ≤ Y-f)
    (hg : 0 < 10*a-2*Y-8*c-5*m+3*h) : False := by omega

-- Counting a chord's length-four windows in a cycle of length >= 6.
theorem chord_window_multiplicity (n d : Int)
    (hn : 6 ≤ n) (hd : 2 ≤ d) (hr : 2 ≤ n-d) :
    max 0 (4-d) + max 0 (4-(n-d)) ≤ 2 := by omega

#print axioms singleton4
#print axioms singleton6
#print axioms bonferroni4
#print axioms bonferroni6
#print axioms count_triangle
#print axioms diagonal_contrast
#print axioms common_neighbor
#print axioms additive_rectangle
#print axioms four_union
#print axioms same_nonedge
#print axioms same_edge
#print axioms trivalent_terminal
#print axioms four_window
#print axioms chordless_window
#print axioms four_cycle
#print axioms same_residual
#print axioms cross_residual
#print axioms six_window
#print axioms abstract_six_gap
#print axioms chord_window_multiplicity

end ConeCycle112
