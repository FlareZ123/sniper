import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CompleteException145

abbrev Profile := List (Nat × Nat)
def tri (r : Nat) : Nat := r*(r+1)/2
def benchmark (r n : Nat) : Nat :=
  let q := (n-tri r)/r
  let t := (n-tri r)%r
  ((List.range r).map fun i => (q+i+1+(if r-t <= i then 1 else 0))^2).sum

-- The exact analytic minimum for p distinct labels when n >= T_p.
-- For smaller n we use only the trivial bound zero.
def lower (p n : Nat) : Nat :=
  if p == 0 || n < tri p then 0 else
    let q := (n-tri p)/p
    let t := (n-tri p)%p
    benchmark p n - (p-t)*(t-(q+1))

-- Fixed number p of strictly increasing distinct labels; all sizes <= labels.
-- Pruning uses positive sizes, Cauchy, smallest label, and the analytic minimum.
def search : Nat → Nat → Nat → Nat → List Profile
  | 0, _, n, _ => if n == 0 then [[]] else []
  | p+1, b, n, c =>
    if n < p+1 || c*(p+1) < n*n || c < b*n || c < lower (p+1) n then []
    else
      (List.range (c/n+1-b)).flatMap fun j =>
        let l := b+j
        (List.range (min l (n-p))).flatMap fun i =>
          let a := i+1
          (search p (l+1) (n-a) (c-l*a)).map (fun xs => (l,a)::xs)

-- Relative completeness: the analytic inequalities used by the pruning
-- must hold at every suffix. The manuscript proves this for all profiles.
inductive Eligible : Nat → Nat → Nat → Nat → Profile → Prop where
  | nil (b c : Nat) : Eligible 0 b 0 c []
  | cons {p b n c l a : Nat} {xs : Profile}
      (hn : p+1 <= n) (hc : n*n <= c*(p+1))
      (hb : b*n <= c) (hlow : lower (p+1) n <= c)
      (hbl : b <= l) (hln : l*n <= c) (ha : 1 <= a)
      (hal : a <= l) (han : a <= n-p)
      (rest : Eligible p (l+1) (n-a) (c-l*a) xs) :
      Eligible (p+1) b n c ((l,a)::xs)

theorem search_complete {p b n c : Nat} {xs : Profile}
    (h : Eligible p b n c xs) : xs ∈ search p b n c := by
  induction h with
  | nil b c => simp [search]
  | @cons p b n c l a xs hn hc hb hlow hbl hln ha hal han rest ih =>
      have hn0 : 0 < n := by omega
      have hld : l <= c/n := (Nat.le_div_iff_mul_le hn0).mpr hln
      have hnot1 : ¬ n < p+1 := by omega
      have hnot2 : ¬ c*(p+1) < n*n := by omega
      have hnot3 : ¬ c < b*n := by omega
      have hnot4 : ¬ c < lower (p+1) n := by omega
      simp only [search, hnot1, hnot2, hnot3, hnot4, decide_false,
        Bool.false_or, Bool.false_eq_true, ite_false, List.mem_flatMap, List.mem_range, List.mem_map]
      refine ⟨l-b, by omega, ?_⟩
      have heq : b+(l-b)=l := by omega
      rw [heq]
      refine ⟨a-1, by omega, xs, ?_, ?_⟩
      · simpa only [Nat.sub_add_cancel ha] using ih
      · simp only [Nat.sub_add_cancel ha]

-- Exactly the residual pairs below the analytic thresholds.
def finiteCases : List (Nat × Nat) := [
  (3,8),(4,13),(4,12),(4,17),(5,18),(5,17),(5,23),
  (6,23),(6,31),(6,30),(6,37),(7,30),(7,38),
  (8,47),(8,56),(9,67),(10,90)]
def cost (xs : Profile) : Nat := (xs.map fun (b,a) => b*a).sum
def requiredLoss (xs : Profile) : Nat := (xs.map fun (b,a) => a*(b-a)).sum
def largestLoss (xs : Profile) : Nat := (xs.map fun (b,a) => a*(b-a)).foldl max 0
def profiles (r n : Nat) : List Profile := search r 1 n (benchmark r n-2)
def survivors (r n : Nat) : List Profile :=
  (profiles r n).filter fun xs => 2*largestLoss xs <= requiredLoss xs + (benchmark r n-2-cost xs)
def allSurvivors : List (Nat × Nat × Profile) :=
  finiteCases.flatMap fun (r,n) => (survivors r n).map fun xs => (r,n,xs)
def expected : List (Nat × Nat × Profile) := [
 (5,18,[(2,2),(3,3),(4,4),(5,4),(6,5)]),
 (6,31,[(3,3),(4,4),(5,5),(6,6),(7,6),(8,7)]),
 (7,30,[(2,2),(3,3),(4,4),(5,5),(6,6),(7,4),(8,6)])]

theorem finite_profile_counts :
    finiteCases.map (fun (r,n) => (profiles r n).length) =
      [0,1,1,0,4,2,1,4,4,2,1,8,4,7,4,7,7] := by decide +kernel

theorem finite_survivors : allSurvivors = expected := by decide +kernel

theorem plateau5 : cost [(2,2),(3,3),(4,4),(5,4),(6,5)] = benchmark 5 18-3 := by decide

theorem plateau6 : cost [(3,3),(4,4),(5,5),(6,6),(7,6),(8,7)] = benchmark 6 31-3 := by decide

-- Literal 30-vertex exceptional graph, seven parts. The omitted edges
-- between the last two parts are the union of two K_{2,3}'s.
def labels : List Nat := [2,3,4,5,6,7,8]
def sizes : List Nat := [2,3,4,5,6,4,6]
def part (v : Nat) : Nat :=
  if v < 2 then 0 else if v < 5 then 1 else if v < 9 then 2 else
  if v < 14 then 3 else if v < 20 then 4 else if v < 24 then 5 else 6

def deletedForward (u v : Nat) : Bool :=
  20 <= u && u < 24 && 24 <= v && v < 30 &&
    ((u-20)%2 == (v-24)/3)

def edge (u v : Nat) : Bool := part u != part v &&
  !(deletedForward u v || deletedForward v u)

def degree (v : Nat) : Nat := ((List.range 30).filter (edge v)).length

theorem witness_degrees : ((List.range 30).map degree) =
    [28,28,27,27,27,26,26,26,26,25,25,25,25,25,24,24,24,24,24,24,
     23,23,23,23,22,22,22,22,22,22] := by decide +kernel

theorem witness_edge_count : ((List.range 30).map degree).sum / 2 = 367 := by decide +kernel

theorem witness_strict : 2*367 + benchmark 7 30 = 30^2+2 := by decide

theorem witness_edge_labels : (List.range 30).all (fun u =>
    (List.range 30).all (fun v => !edge u v || degree u != degree v)) = true := by decide +kernel

#print axioms search_complete
#print axioms finite_profile_counts
#print axioms finite_survivors
#print axioms plateau5
#print axioms plateau6
#print axioms witness_degrees
#print axioms witness_edge_count
#print axioms witness_strict
#print axioms witness_edge_labels

end CompleteException145
