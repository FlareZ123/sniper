import Std
namespace BelowTwice6
theorem singleton_floor (e n l d t : Nat)
  (he : e = l + d + t) (hn : n = l + 2*d + 3*t)
  (h : n+1 = 2*e) : t+1=l := by omega
theorem base_two_singletons (e n l d t : Nat)
  (he : e = l + d + t) (hn : n = l + 2*d + 3*t)
  (h : n+1 = 2*e) (hl : l=2) : t=1 := by omega
theorem base_one_singleton (e n l d t : Nat)
  (he : e = l + d + t) (hn : n = l + 2*d + 3*t)
  (h : n+1 = 2*e) (hl : l=1) : t=0 := by omega
theorem ordinary_slots (k n l : Nat)
  (hk : 4 ≤ k) (hn : n+1=2*k) (hl : l<k) : l≤n-4 := by omega
theorem shared_slots (k n l : Nat)
  (hk : 3≤k) (hn : n+1=2*k) (hl : l<k) : l≤n-3 := by omega
theorem proper_support_surplus (e k n : Nat)
  (he : e<k) (hn : n+1=2*k) : 2*e+1≤n := by omega
theorem intersecting_realization (e k n l d : Nat)
  (he : e=l+d) (h : e≤k) (hn : n+1=2*k)
  (hl : 2≤l) : n ≠ l+2*d := by omega
theorem disjoint_unique_repeat (k n l : Nat)
  (hk : 4≤k) (hn : n+1=2*k) (hl : l<k) : 4≤n-l := by omega
theorem reassembly (k r n s : Nat)
  (hr : r+1=k) (hn : n+1=2*k) (hs : s+1≤r) : r+s≤n-2 := by omega
theorem exceptional_endpoint (r c a : Nat)
  (hr : 4≤r) (ha : 1≤a) (hc : c<r)
  (h : r-1≤c-a+1) : c=r-1 ∧ a=1 := by omega
theorem enough_tail (r n : Nat)
  (hr : 4≤r) (hn : n=2*r-2) : r-2≤n-(r-1) := by omega
def pairs5 : List (Nat×Nat) := (List.range 5).flatMap (fun i => (List.range 5).filterMap (fun j => if i<j then some (i,j) else none))
def disjoint (p q : Nat×Nat) : Bool := p.1 != q.1 && p.1 != q.2 && p.2 != q.1 && p.2 != q.2
def edges5 : List ((Nat×Nat)×(Nat×Nat)) := pairs5.flatMap (fun p => pairs5.filterMap (fun q => if disjoint p q && (p.1 < q.1) then some (p,q) else none))
theorem pair_count : pairs5.length=10 := by decide
theorem edge_count : edges5.length=15 := by decide
theorem all_bad_count_impossible (choices : Nat)
  (one_per_vertex : choices=pairs5.length)
  (one_per_edge : choices=edges5.length) : False := by
  rw [pair_count] at one_per_vertex
  rw [edge_count] at one_per_edge
  omega
#print axioms singleton_floor
#print axioms base_two_singletons
#print axioms base_one_singleton
#print axioms ordinary_slots
#print axioms shared_slots
#print axioms proper_support_surplus
#print axioms intersecting_realization
#print axioms disjoint_unique_repeat
#print axioms reassembly
#print axioms exceptional_endpoint
#print axioms enough_tail
#print axioms pair_count
#print axioms edge_count
#print axioms all_bad_count_impossible
end BelowTwice6
