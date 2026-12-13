import Std
namespace Envelope116

-- All startup indices here are strictly below the full upper length.
def startup (c : List Nat) : List Nat :=
  c.foldl (fun (h : List Nat) _ =>
    h ++ [1 + ((c.take h.length).zip h.reverse).foldl (fun a p => a+p.1*p.2) 0]) [1]
def gaps (c : List Nat) : List Int :=
  let h := startup c
  (List.range h.length).map (fun n => 1 + (Int.ofNat (h.take n).sum) - Int.ofNat (h[n]?.getD 0))
def deficit (c : List Nat) : Nat := c.foldl (fun r a => 2*r-a) 1
def bounded (B : Nat) (c : List Nat) : Bool :=
  (gaps c).all (fun b => 0 ≤ b && b ≤ Int.ofNat B)
def children (B : Nat) (c : List Nat) : List (List Nat) :=
  ((List.range (2*deficit c)).map (fun a => c ++ [a])).filter (bounded B)
def prefixes (B : Nat) : Nat → List (List Nat)
  | 0 => [[1]]
  | n+1 => (prefixes B n).flatMap (children B)
def decLeaves : List (List Nat) :=
 [[1,1],[1,0,1],[1,0,2],[1,0,3],[1,0,0,3],[1,0,0,4],[1,0,0,5],[1,0,0,6]]
def truncLeaves : List (List Nat) :=
 [[1,1],[1,0,2],[1,0,3],[1,0,1,1],[1,0,1,2],[1,0,1,3],[1,0,1,4],
  [1,0,0,4],[1,0,0,5],[1,0,0,6],[1,0,0,3,1],[1,0,0,3,2],[1,0,0,3,3],[1,0,0,3,4]]
def splitLeaves : List (List Nat) := [[1,1],[1,0,0],[1,0,1],[1,0,2],[1,0,3]]
def covered (leaves : List (List Nat)) (c : List Nat) : Bool :=
  leaves.any (fun l => c.take l.length == l)
theorem dec_coverage : (prefixes 3 3).all (covered decLeaves) = true := by decide
theorem trunc_coverage : (prefixes 3 4).all (covered truncLeaves) = true := by decide
theorem split_coverage : (prefixes 4 2).all (covered splitLeaves) = true := by decide

-- Lower envelope f_n = 1-b_n through the chosen prefix, and 1-B later.
def env (B : Nat) (c : List Nat) (n : Nat) : Int :=
  1 - ((gaps c)[n]?.getD (Int.ofNat B))
def prev (f : Nat → Int) (n : Nat) : Int := if n=0 then 0 else f (n-1)
def forcing (kind B : Nat) (c : List Nat) (n : Nat) : Int :=
  let f := env B c
  if kind=0 then f n
  else if kind=1 then (if n=0 then 1 else -1) + 2*prev f n
  else f n - prev f n + (if n=0 then -1 else 1)
def tail (kind B : Nat) : Int := if kind=0 then 1-Int.ofNat B else if kind=1 then 1-2*Int.ofNat B else 1

def history (kind B : Nat) (c : List Nat) (N : Nat) : List Int :=
  (List.range (N+1)).foldl (fun (h : List Int) n =>
    h ++ [forcing kind B c n + ((c.take h.length).zip h.reverse).foldl (fun a p => a+Int.ofNat p.1*p.2) 0]) []
def check (kind B : Nat) (c : List Nat) : Bool :=
  let p := c.length
  let N := 8*p+20
  let h := history kind B c N
  let S := Int.ofNat c.sum
  h.all (fun a => 0 ≤ a) && (List.range (N+1)).any (fun m =>
    p+1 ≤ m && (List.range p).all (fun j =>
      let a := h[m-j]?.getD (-1)
      0 ≤ a && a ≤ 1000 &&
      (S-1)*a + tail kind B ≥ 0))
-- A common integer threshold is the minimum over the p checked state entries.
-- Every such entry satisfies the affine stationary inequality.
theorem dec_certificates : decLeaves.all (check 0 3) = true := by decide
theorem trunc_certificates : truncLeaves.all (check 1 3) = true := by decide
theorem split_certificates : splitLeaves.all (check 2 4) = true := by decide

theorem stationary_step (S M d v : Int) (hS : 0 ≤ S) (hM : 0 ≤ M)
  (hstat : 0 ≤ (S-1)*M+d) (hv : S*M+d ≤ v) : M ≤ v := by
  rw [Int.sub_mul, Int.one_mul] at hstat
  omega

#print axioms dec_coverage
#print axioms trunc_coverage
#print axioms split_coverage
#print axioms dec_certificates
#print axioms trunc_certificates
#print axioms split_certificates
#print axioms stationary_step
end Envelope116
