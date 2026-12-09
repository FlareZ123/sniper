import McInnisPath88

/-! Explicit all-length strategies, not bounded game enumeration. The finite
checks are local truth tables; the induction uses exact failure traces. -/
namespace McInnisStrategies88
open McInnisPath88
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option synthInstance.maxSize 4096
set_option maxSynthPendingDepth 1024

def leftBit (x : C) : Bool := x == 1 || x == 3
def rightBit (x : C) : Bool := x == 1 || x == 2
def bits (l r : Bool) : C := if l then (if r then 1 else 3) else (if r then 2 else 0)
def bitGuess (x y : C) : C := bits (!rightBit x) (leftBit y)
def clamp (n : Nat) (x : C) : C := if x.val < n then x else 0

theorem clampFix (n : Nat) (x : C) (h : x.val < n) : clamp n x = x := by simp [clamp,h]
theorem clampLegal (n : Nat) (x : C) (h : 0 < n) : (clamp n x).val < n := by
  by_cases hx : x.val < n <;> simp [clamp,hx,h]

def BitGood (v : Vertex) : Prop :=
  ∀ x c y, v.pal c → rightBit x ≠ leftBit c → rightBit c = leftBit y → v.guess x y = c

theorem bitLocal : ∀ x c y : C, rightBit x ≠ leftBit c → rightBit c = leftBit y → bitGuess x y = c := by decide

def bitVertex (n : Nat) : Vertex := ⟨fun x => x.val < n, fun x y => clamp n (bitGuess x y)⟩

theorem bitVertexGood (n : Nat) : BitGood (bitVertex n) := by
  intro x c y hc hin hout
  change clamp n (bitGuess x y) = c
  rw [bitLocal x c y hin hout,clampFix n c hc]

-- If the left boundary edge points to the right, a fully failing string
-- of bit guessers forces the right boundary edge to point to the right too.
theorem bitPropagate (vs : List Vertex) (p q : State)
    (hgood : ∀ v ∈ vs, BitGood v) (hr : Reach vs p q)
    (hin : rightBit p.1 ≠ leftBit p.2) : rightBit q.1 ≠ leftBit q.2 := by
  induction vs generalizing p with
  | nil => change p = q at hr; subst q; exact hin
  | cons v vs ih =>
    obtain ⟨r,⟨he,hp,hwrong⟩,hr⟩ := hr
    have hnext : rightBit r.1 ≠ leftBit r.2 := by
      intro h
      have hout : rightBit p.2 = leftBit r.2 := by rw [he]; exact h
      exact hwrong (hgood v (by simp) p.1 p.2 r.2 hp hin hout)
    exact ih r (fun w hw => hgood w (List.mem_cons_of_mem _ hw)) hr hnext

def omit3 (b z : C) : C := if b = 0 ∨ z = 0 then 0 else if b = 1 ∨ z = 1 then 1 else 2
def left3 (a c : C) : C := if a = 2 then (if leftBit c then 2 else 3) else a
def right3 (a y : C) : C := if a = 2 then (if rightBit y then 2 else 3) else a
def central3 (b z : C) : List C := [0,1,2].filter (fun a => a != omit3 b z)

theorem central3Legal : ∀ b z : C, (central3 b z).length = 2 ∧ (central3 b z).Nodup ∧
    (∀ a : C, a ∈ central3 b z → a.val < 3) := by decide

theorem central3Omission : ∀ a b z : C, a.val < 3 → a ∉ central3 b z → a = omit3 b z := by decide

theorem a3Boundary : ∀ a b z c y : C,
    a.val < 3 → a = omit3 b z → left3 a c ≠ b → right3 a y ≠ z →
    rightBit b ≠ leftBit c ∧ rightBit y = leftBit z := by decide

-- A has three colors/two guesses; B,Z have any palettes of size 3 or 4,
-- and the arbitrary-length interior uses (legal) clamped bit guesses.
theorem a3Win (sizes : List Nat) (nb nz : Nat) (a b z : C)
    (ha : a.val < 3) (hb : b.val < nb) (hz : z.val < nz)
    (hfail : Fails (sizes.map bitVertex) (fun c => clamp nb (left3 a c))
      (fun y => clamp nz (right3 a y)) b z) : a ∈ central3 b z := by
  by_cases hn : a ∈ central3 b z
  · exact hn
  exfalso
  have ho := central3Omission a b z ha hn
  obtain ⟨c,y,hc,hy,hr⟩ := hfail
  have hleft : left3 a c ≠ b := by intro h; exact hc (h ▸ clampFix nb b hb)
  have hright : right3 a y ≠ z := by intro h; exact hy (h ▸ clampFix nz z hz)
  obtain ⟨hin,hout⟩ := a3Boundary a b z c y ha ho hleft hright
  have hgood : ∀ v ∈ sizes.map bitVertex, BitGood v := by
    intro v hv; obtain ⟨n,_,rfl⟩ := List.mem_map.mp hv; exact bitVertexGood n
  exact bitPropagate (sizes.map bitVertex) (b,c) (y,z) hgood hr hin hout

-- A4, with both neighbors ternary: ignore all other vertices, including
-- all views except A at the two neighbors. This three-vertex strategy is
-- useful for the literal Omega convention in McInnis Q7.1.8(2).
def starL (a : C) : C := if a = 0 ∨ a = 1 then 0 else if a = 2 then 1 else 2
def starR (a : C) : C := if a = 0 then 1 else if a = 1 then 2 else 0
def starMiss (b z : C) : List C := [0,1,2,3].filter (fun a => starL a != b && starR a != z)
def starCentral (b z : C) : List C :=
  (starMiss b z ++ [0,1,2,3].filter (fun a => !(starMiss b z).contains a)).take 2

theorem starLegal : ∀ b z : C, (starCentral b z).length = 2 ∧ (starCentral b z).Nodup := by decide
theorem starNeighborLegal : ∀ a : C, (starL a).val < 3 ∧ (starR a).val < 3 := by decide
theorem starWin : ∀ a b z : C, b.val < 3 → z.val < 3 → starL a ≠ b → starR a ≠ z → a ∈ starCentral b z := by decide

def pi (a : C) : C := if a = 0 then 1 else if a = 1 then 0 else if a = 2 then 3 else 2
def t (a : C) : C := if a = 0 ∨ a = 2 then 0 else 1

def left4 (a c : C) : C := if c = t a then pi a else a
def right4 (a y : C) : C := left4 a y
def first4 (b d : C) : C := if d = 2 then 2 else t b
def second4 (c e : C) : C := if c = 2 then (if leftBit e then 1 else 0) else 2
def penultimate4 (p y : C) : C := if y = 2 then (if rightBit p then 0 else 1) else 2
def last4 (x z : C) : C := if x = 2 then 2 else t z

def vC : Vertex := ⟨fun c => c.val < 3,first4⟩
def vD : Vertex := ⟨fun c => c.val < 3,second4⟩
def vX : Vertex := ⟨fun c => c.val < 3,penultimate4⟩
def vY : Vertex := ⟨fun c => c.val < 3,last4⟩

abbrev omit4 (b z a : C) : Prop := a=b ∨ a=z ∨ (b=z ∧ a=pi b)
def central4 (b z : C) : List C :=
  [0,1,2,3].filter (fun a => !(a == b || a == z || (b == z && a == pi b)))

theorem central4Legal : ∀ b z : C, (central4 b z).length = 2 ∧ (central4 b z).Nodup := by decide
theorem central4Omission : ∀ a b z : C, a ∉ central4 b z → omit4 b z a := by decide
theorem localLegal : ∀ b d : C, (first4 b d).val < 3 ∧ (second4 b d).val < 3 ∧
    (penultimate4 b d).val < 3 ∧ (last4 b d).val < 3 := by decide

theorem leftLocal : ∀ a b c d e : C, c.val < 3 → d.val < 3 →
    (b=a ∨ b=pi a) → left4 a c ≠ b → first4 b d ≠ c → second4 c e ≠ d →
    b≠a ∧ c=2 ∧ d.val < 2 ∧ rightBit d ≠ leftBit e := by decide

theorem rightLocal : ∀ a z y x p : C, y.val < 3 → x.val < 3 →
    (z=a ∨ z=pi a) → right4 a y ≠ z → last4 x z ≠ y → penultimate4 p y ≠ x →
    z≠a ∧ y=2 ∧ x.val < 2 ∧ rightBit p = leftBit x := by decide

theorem omittedCase : ∀ a b z : C, omit4 b z a → b≠a → z≠a → b=pi a ∧ z=pi a := by decide

-- Exact all-length positive A4 family. C,D,X,Y are distinct ternary
-- vertices; sizes lists the arbitrary string (possibly empty) between D,X.
theorem a4Win (sizes : List Nat) (a b z : C)
    (hfail : Fails ([vC,vD] ++ sizes.map bitVertex ++ [vX,vY])
      (left4 a) (right4 a) b z) : a ∈ central4 b z := by
  by_cases hn : a ∈ central4 b z
  · exact hn
  exfalso
  have ho := central4Omission a b z hn
  obtain ⟨c,y,hb,hz,hr⟩ := hfail
  -- First two vertices and their consecutive-state equalities.
  obtain ⟨⟨c',d⟩,hC,hrest⟩ := hr
  obtain ⟨he,hcp,hcw⟩ := hC
  change c = c' at he; subst c'
  obtain ⟨⟨d',e⟩,hD,hr⟩ := hrest
  obtain ⟨he,hdp,hdw⟩ := hD
  change d = d' at he; subst d'
  -- Middle bit path followed by the last two vertices.
  obtain ⟨⟨p,x⟩,hm,hxy⟩ := (reachAppend (sizes.map bitVertex) [vX,vY] (d,e) (y,z)).mp hr
  obtain ⟨⟨x',y'⟩,hX,hrest⟩ := hxy
  obtain ⟨he,hxp,hxw⟩ := hX
  change x = x' at he; subst x'
  obtain ⟨⟨y'',z'⟩,hY,hend⟩ := hrest
  obtain ⟨he,hyp,hyw⟩ := hY
  change y' = y'' at he; subst y''
  change (y',z') = (y,z) at hend
  injection hend with he1 he2
  subst y'; subst z'
  -- A failed low row or column is impossible by the first two rules.
  have hbl : b ≠ a := by
    intro he
    exact (leftLocal a b c d e hcp hdp (Or.inl he) hb hcw hdw).1 he
  have hzr : z ≠ a := by
    intro he
    exact (rightLocal a z y x p hyp hxp (Or.inl he) hz hyw hxw).1 he
  obtain ⟨hbp,hzp⟩ := omittedCase a b z ho hbl hzr
  have hin := (leftLocal a b c d e hcp hdp (Or.inr hbp) hb hcw hdw).2.2.2
  have hout := (rightLocal a z y x p hyp hxp (Or.inr hzp) hz hyw hxw).2.2.2
  have hgood : ∀ v ∈ sizes.map bitVertex, BitGood v := by
    intro v hv; obtain ⟨n,_,rfl⟩ := List.mem_map.mp hv; exact bitVertexGood n
  exact bitPropagate (sizes.map bitVertex) (d,e) (p,x) hgood hm hin hout

#print axioms bitPropagate
#print axioms central3Legal
#print axioms a3Win
#print axioms starLegal
#print axioms starNeighborLegal
#print axioms starWin
#print axioms central4Legal
#print axioms localLegal
#print axioms a4Win
end McInnisStrategies88
