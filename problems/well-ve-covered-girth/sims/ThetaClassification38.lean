import Std
namespace ThetaClassification38
abbrev Edge := Nat × Nat
-- Literal subdivision constructor for paths from vertices 0 to 1.
def pathEdges (vs : List Nat) : List Edge := vs.zip (vs.drop 1)
def build (ls : List Nat) (next : Nat := 2) : Nat × List Edge :=
  match ls with
  | [] => (next,[])
  | l::rest =>
    let p := 0 :: (List.range (l-1)).map (·+next) ++ [1]
    let (n,es) := build rest (next+l-1)
    (n,pathEdges p ++ es)
def adj (es : List Edge) (u v : Nat) : Bool := es.contains (u,v) || es.contains (v,u)
def closed (n : Nat) (es : List Edge) (v : Nat) : Nat :=
  ((List.range n).filter (fun u => u == v || adj es u v)).foldl (fun x u => x ||| (1 <<< u)) 0
def emasks (n : Nat) (es : List Edge) : List Nat := es.map (fun (u,v) => closed n es u ||| closed n es v)
def iso (n : Nat) (es : List Edge) (s : Nat) : Bool := (emasks n es).all (fun e => (e &&& s) != 0)
def indep (es : List Edge) (s : Nat) : Bool := es.all (fun (u,v) => !(s.testBit u && s.testBit v))
def card (n s : Nat) : Nat := ((List.range n).filter s.testBit).length
def minimal (n : Nat) (es : List Edge) (s : Nat) : Bool := iso n es s && (List.range n).all (fun v => !s.testBit v || (emasks n es).any (fun e => e &&& s == 1 <<< v))
def mask (s : List Nat) : Nat := s.foldl (fun x v => x ||| (1 <<< v)) 0
def bad (ls a b : List Nat) : Bool :=
  let (n,es) := build ls
  let x := mask a
  let y := mask b
  indep es x && indep es y && minimal n es x && minimal n es y && card n x != card n y

theorem bad235 : bad [2,3,5] [0,1,6] [0,8] = true := by decide
theorem bad236 : bad [2,3,6] [0,1,6] [3,2,5,8] = true := by decide
theorem bad246 : bad [2,4,6] [0,1,7] [0,4,10,7] = true := by decide
theorem bad257 : bad [2,5,7] [0,4,1,9] [0,6,10] = true := by decide
theorem bad146 : bad [1,4,6] [0,3,7] [0,4,6,9] = true := by decide
theorem bad148 : bad [1,4,8] [0,3,6,9] [2,11,7] = true := by decide

def check (ls : List Nat) (s : Nat) : Bool := let (n,es) := build ls; !minimal n es s || card n s == 3
def chunk (ls : List Nat) (k : Nat) : Bool := (List.range 128).all (fun i => check ls (128*k+i))
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem c145_0 : chunk [1,4,5] 0 = true := by decide
theorem c145_1 : chunk [1,4,5] 1 = true := by decide
theorem c145_2 : chunk [1,4,5] 2 = true := by decide
theorem c145_3 : chunk [1,4,5] 3 = true := by decide

theorem all145 (s : Nat) (hs : s < 512) : check [1,4,5] s = true := by
  have hk : s / 128 < 4 := Nat.div_lt_of_lt_mul (by omega)
  have hc : chunk [1,4,5] (s/128) = true := by
    have h : s / 128 = 0 ∨ s / 128 = 1 ∨ s / 128 = 2 ∨ s / 128 = 3 := by omega
    rcases h with h | h | h | h
    · simpa only [h] using c145_0
    · simpa only [h] using c145_1
    · simpa only [h] using c145_2
    · simpa only [h] using c145_3
  unfold chunk at hc
  have he := List.all_eq_true.mp hc (s%128) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  simpa only [Nat.div_add_mod] using he

theorem uniform145 (s : Nat) (hs : s < 512) (hm : minimal 9 (build [1,4,5]).2 s = true) : card 9 s = 3 := by
  have h := all145 s hs
  change (!minimal 9 (build [1,4,5]).2 s || card 9 s == 3) = true at h
  rw [hm] at h
  simpa using h
theorem c245_0 : chunk [2,4,5] 0 = true := by decide
theorem c245_1 : chunk [2,4,5] 1 = true := by decide
theorem c245_2 : chunk [2,4,5] 2 = true := by decide
theorem c245_3 : chunk [2,4,5] 3 = true := by decide
theorem c245_4 : chunk [2,4,5] 4 = true := by decide
theorem c245_5 : chunk [2,4,5] 5 = true := by decide
theorem c245_6 : chunk [2,4,5] 6 = true := by decide
theorem c245_7 : chunk [2,4,5] 7 = true := by decide

theorem all245 (s : Nat) (hs : s < 1024) : check [2,4,5] s = true := by
  have hk : s / 128 < 8 := Nat.div_lt_of_lt_mul (by omega)
  have hc : chunk [2,4,5] (s/128) = true := by
    have h : s / 128 = 0 ∨ s / 128 = 1 ∨ s / 128 = 2 ∨ s / 128 = 3 ∨ s / 128 = 4 ∨ s / 128 = 5 ∨ s / 128 = 6 ∨ s / 128 = 7 := by omega
    rcases h with h | h | h | h | h | h | h | h
    · simpa only [h] using c245_0
    · simpa only [h] using c245_1
    · simpa only [h] using c245_2
    · simpa only [h] using c245_3
    · simpa only [h] using c245_4
    · simpa only [h] using c245_5
    · simpa only [h] using c245_6
    · simpa only [h] using c245_7
  unfold chunk at hc
  have he := List.all_eq_true.mp hc (s%128) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  simpa only [Nat.div_add_mod] using he

theorem uniform245 (s : Nat) (hs : s < 1024) (hm : minimal 10 (build [2,4,5]).2 s = true) : card 10 s = 3 := by
  have h := all245 s hs
  change (!minimal 10 (build [2,4,5]).2 s || card 10 s == 3) = true at h
  rw [hm] at h
  simpa using h

#print axioms bad235
#print axioms bad236
#print axioms bad246
#print axioms bad257
#print axioms bad146
#print axioms bad148
#print axioms uniform145
#print axioms uniform245
end ThetaClassification38
