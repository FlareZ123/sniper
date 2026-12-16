import Std

/-- Index the ten unordered pairs of vertices 0<1<2<3<4. -/
def m6PairIndex (a b : Fin 5) : Fin 10 :=
  match a.val, b.val with
  | 0, 1 => 0
  | 0, 2 => 1
  | 0, 3 => 2
  | 0, 4 => 3
  | 1, 2 => 4
  | 1, 3 => 5
  | 1, 4 => 6
  | 2, 3 => 7
  | 2, 4 => 8
  | 3, 4 => 9
  | _, _ => 0

/-- A ten-bit mask encodes a tournament: the bit for {a,b}, a<b,
records whether a beats b. -/
def m6Beats (T : Fin 1024) (a b : Fin 5) : Bool :=
  if a = b then false else
  if a.val < b.val then T.val.testBit (m6PairIndex a b).val
  else !(T.val.testBit (m6PairIndex b a).val)

def m6Outdegree (T : Fin 1024) (a : Fin 5) : Nat :=
  (if m6Beats T a 0 then 1 else 0) +
  (if m6Beats T a 1 then 1 else 0) +
  (if m6Beats T a 2 then 1 else 0) +
  (if m6Beats T a 3 then 1 else 0) +
  (if m6Beats T a 4 then 1 else 0)

/-- Edges p0→p1,h; p1→p2,h; p2→p0,k; h→p2,k; k→p0,p1. -/
def m6Expected : Fin 1024 := 821

/-- In a regular tournament on {p0,p1,p2,h,k}, the directed triangle
p0→p1→p2→p0 together with p0,p1→h uniquely forces the table used by
the short mixed-six-cycle projection. -/
theorem mixed_six_regular_tournament_forced :
    ∀ T : Fin 1024,
      (∀ a : Fin 5, m6Outdegree T a = 2) →
      m6Beats T 0 1 = true →
      m6Beats T 1 2 = true →
      m6Beats T 2 0 = true →
      m6Beats T 0 3 = true →
      m6Beats T 1 3 = true →
      T = m6Expected := by
  decide
