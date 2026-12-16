import Std

/-! Finite lattice arithmetic for the hexagonal torus classification.
This does not formalize the cellular embedding or planar rotation argument. -/
namespace HaarLattice49

abbrev V := Int × Int

def add (p q : V) : V := (p.1 + q.1, p.2 + q.2)
def neg (p : V) : V := (-p.1, -p.2)
def sub (p q : V) : V := add p (neg q)
def sym (xs : List V) : List V := xs ++ xs.map neg

def D1 : List V := sym [(1,0),(0,1),(1,-1)]
def D2 : List V := sym [(1,1),(2,-1),(-1,2)]
def D : List V := D1 ++ D2
def D0 : List V := (0,0) :: D1

def sums (xs ys : List V) : List V := xs.flatMap (fun x => ys.map (add x))
def small : List V := sums D0 D0
def mixed : List V := sym [(2,1),(1,2),(-3,1),(-3,2),(-2,3),(-1,3)]
def pure : List V := sym [(3,0),(0,3),(-3,3)]
def doubleLong : List V := sym [(2,2),(4,-2),(-2,4)]
def large : List V := mixed ++ pure ++ doubleLong
def pairsFor (rs : List V) : List (V × V) :=
  (D.flatMap (fun p => D.map (fun q => (p,q)))).filter
    (fun pq => rs.contains (sub pq.1 pq.2))

-- Bidirectional finite table checks; `decide`, not `native_decide`.
theorem sum_table_forward (p : V) (hp : p ∈ sums D D) : p ∈ small ++ large := by
  have h : (sums D D).all (fun x => (small ++ large).contains x) = true := by decide
  exact List.contains_iff_mem.mp (List.all_eq_true.mp h p hp)

theorem sum_table_reverse (p : V) (hp : p ∈ small ++ large) : p ∈ sums D D := by
  have h : (small ++ large).all (fun x => (sums D D).contains x) = true := by decide
  exact List.contains_iff_mem.mp (List.all_eq_true.mp h p hp)

theorem unit_sum_no_pure_double (p : V) (hp : p ∈ sums D1 D) :
    p ∉ pure ++ doubleLong := by
  have h : (sums D1 D).all (fun x => !(pure ++ doubleLong).contains x) = true := by decide
  have h' := List.all_eq_true.mp h p hp
  intro hmem
  simp at h'
  rcases List.mem_append.mp hmem with hmem | hmem
  · exact h'.1 hmem
  · exact h'.2 hmem

theorem pure_pair_table : pairsFor (sym [(0,3)]) =
    [((1,1),(1,-2)),((-1,2),(-1,-1)),((-1,-1),(-1,2)),((1,-2),(1,1))] := by decide

theorem double_pair_table : pairsFor (sym [(2,2)]) =
    [((1,1),(-1,-1)),((-1,-1),(1,1))] := by decide

theorem pair_mem (p q : V) (hp : p ∈ D) (hq : q ∈ D) (rs : List V)
    (hr : sub p q ∈ rs) : (p,q) ∈ pairsFor rs := by
  apply List.mem_filter.mpr
  refine ⟨?_, List.contains_iff_mem.mpr hr⟩
  exact List.mem_flatMap.mpr ⟨p,hp,List.mem_map.mpr ⟨q,hq,rfl⟩⟩

theorem positive_divisible_below_twice {m x : Int} (hm : 0 < m) (hx : 0 < x)
    (h2 : x < 2*m) (hd : m ∣ x) : x = m := by
  rcases hd with ⟨k,hk⟩
  have kp : 0 < k := by
    by_cases hn : 0 < k
    · exact hn
    · have h := Int.mul_nonpos_of_nonneg_of_nonpos (a:=m) (b:=k) (by omega) (by omega)
      omega
  have kl : k < 2 := by
    by_cases hn : k < 2
    · exact hn
    · have h := Int.mul_le_mul_of_nonneg_left (a:=2) (b:=k) (c:=m) (by omega) (by omega)
      rw [Int.mul_comm m 2] at h
      omega
  have ke : k = 1 := by omega
  simpa [ke] using hk

def eval (s : Int) (p : V) : Int := -p.1 + s*p.2

def residual (m s : Int) : Prop :=
  m = 2*s+4 ∨ m=3*s ∨ m=3*s+1 ∨ m=3*s+2 ∨ m=3*s+3 ∨ m=4*s+2

-- All twelve unoriented nonlocal relations, with unbounded m,s.
theorem cyclic_positive_representatives {m s : Int} (hs : 3 ≤ s) (hm : 2*s+3 ≤ m)
    (he : m % 2 = 0) (p : V) (hp : p ∈
      [(-4,2),(-3,1),(-3,2),(-3,3),(-2,3),(-2,4),(-1,3),(0,3),(1,2),(2,1),(2,2),(3,0)])
    (hd : m ∣ eval s p) : residual m s := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h|h|h <;> subst p <;> simp [eval] at hd
  all_goals
    first
    | have h := positive_divisible_below_twice (m:=m) (x:=_) (by omega) (by omega) (by omega) hd
      unfold residual
      omega
    | have h := Int.le_of_dvd (bpos:=by omega) hd
      omega
    | have hn := Int.dvd_neg.mpr hd
      have h := Int.le_of_dvd (bpos:=by omega) hn
      omega

-- The representatives above cover the complete nonlocal sum table, up to sign.
def reps : List V := [(-4,2),(-3,1),(-3,2),(-3,3),(-2,3),(-2,4),(-1,3),(0,3),(1,2),(2,1),(2,2),(3,0)]

theorem large_covered (p : V) (hp : p ∈ large) : p ∈ sym reps := by
  have h : large.all (fun x => (sym reps).contains x) = true := by decide
  exact List.contains_iff_mem.mp (List.all_eq_true.mp h p hp)

theorem cyclic_residual {m s : Int} (hs : 3 ≤ s) (hm : 2*s+3 ≤ m)
    (he : m % 2 = 0) (p : V) (hp : p ∈ large) (hd : m ∣ eval s p) : residual m s := by
  have h := large_covered p hp
  simp only [sym,List.mem_append,List.mem_map] at h
  rcases h with h | ⟨q,hq,hqp⟩
  · exact cyclic_positive_representatives hs hm he p h hd
  · subst p
    have hn : eval s (neg q) = -(eval s q) := by
      simp [eval,neg,Int.mul_neg]
      omega
    rw [hn,Int.dvd_neg] at hd
    exact cyclic_positive_representatives hs hm he q hq hd

#print axioms sum_table_forward
#print axioms sum_table_reverse
#print axioms unit_sum_no_pure_double
#print axioms pure_pair_table
#print axioms double_pair_table
#print axioms pair_mem
#print axioms cyclic_residual
end HaarLattice49
