import Std

/-! A rank-factorization certificate for legal triangular footprints.
Integer rank-one factors are sufficient for the two-label construction.
The proof is direct fraction-free elimination, with no imported matrix
rank or linear-independence axiom. -/
namespace UpperZRank74

variable {R W : Type}

abbrev Factors (R W : Type) := List ((R → Int) × (W → Int))

def entry (fs : Factors R W) (r : R) (w : W) : Int :=
  match fs with
  | [] => 0
  | (f,g)::ts => f r * g w + entry ts r w

def Triangular (fs : Factors R W) : List (R × W) → Prop
  | [] => True
  | (r,w)::ps => entry fs r w ≠ 0 ∧
      (∀ p ∈ ps, entry fs r p.2 = 0) ∧ Triangular fs ps

theorem entry_append (fs gs : Factors R W) (r : R) (w : W) :
    entry (fs ++ gs) r w = entry fs r w + entry gs r w := by
  induction fs with
  | nil => simp [entry]
  | cons t ts ih =>
    obtain ⟨f,g⟩ := t
    simp [entry,ih,Int.add_assoc]

theorem nonzero_pivot (fs : Factors R W) (r : R) (w : W)
    (h : entry fs r w ≠ 0) :
    ∃ (f : R → Int) (g : W → Int) (ts us : Factors R W),
      fs = ts ++ (f,g)::us ∧ f r ≠ 0 := by
  induction fs with
  | nil => simp [entry] at h
  | cons t ts ih =>
    obtain ⟨f,g⟩ := t
    by_cases hz : f r = 0
    · have htail : entry ts r w ≠ 0 := by simpa [entry,hz] using h
      obtain ⟨f',g',pre,post,he,hne⟩ := ih htail
      exact ⟨f',g',(f,g)::pre,post,by simp [he],hne⟩
    · exact ⟨f,g,[],ts,rfl,hz⟩

theorem pivot_to_front (f : R → Int) (g : W → Int)
    (ts us : Factors R W) (r : R) (w : W) :
    entry (ts ++ (f,g)::us) r w = entry ((f,g)::(ts++us)) r w := by
  simp [entry_append,entry]
  omega

def eliminate (r0 : R) (f : R → Int) (fs : Factors R W) : Factors R W :=
  fs.map fun t => (fun r => f r0 * t.1 r - f r * t.1 r0, t.2)

theorem eliminate_entry (r0 r : R) (w : W) (f : R → Int)
    (fs : Factors R W) :
    entry (eliminate r0 f fs) r w =
      f r0 * entry fs r w - f r * entry fs r0 w := by
  induction fs with
  | nil => simp [eliminate,entry]
  | cons t ts ih =>
    obtain ⟨a,b⟩ := t
    simp only [eliminate,List.map_cons,entry]
    change (f r0 * a r - f r * a r0) * b w +
      entry (eliminate r0 f ts) r w =
      f r0 * (a r * b w + entry ts r w) -
        f r * (a r0 * b w + entry ts r0 w)
    rw [ih]
    simp only [Int.sub_mul, Int.mul_add,Int.mul_assoc]
    omega

theorem eliminate_preserves (f : R → Int) (g : W → Int)
    (fs : Factors R W) (r0 r : R) (w : W)
    (hz : entry ((f,g)::fs) r0 w = 0) :
    entry (eliminate r0 f fs) r w =
      f r0 * entry ((f,g)::fs) r w := by
  rw [eliminate_entry]
  simp only [entry] at hz ⊢
  have he : entry fs r0 w = -(f r0 * g w) := by omega
  rw [he]
  simp only [Int.mul_neg,Int.sub_neg,Int.mul_add]
  have hcomm : f r * (f r0 * g w) = f r0 * (f r * g w) := by ac_rfl
  omega

theorem triangular_congr (fs gs : Factors R W)
    (h : ∀ r w, entry fs r w = entry gs r w)
    (ps : List (R × W)) :
    Triangular fs ps ↔ Triangular gs ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨r,w⟩ := p
    simp only [Triangular,h,ih]

theorem triangular_eliminate (f : R → Int) (g : W → Int)
    (fs : Factors R W) (r0 : R) (hp : f r0 ≠ 0)
    (ps : List (R × W))
    (hzero : ∀ p ∈ ps, entry ((f,g)::fs) r0 p.2 = 0)
    (ht : Triangular ((f,g)::fs) ps) :
    Triangular (eliminate r0 f fs) ps := by
  induction ps with
  | nil => trivial
  | cons p ps ih =>
    obtain ⟨r,w⟩ := p
    simp only [Triangular] at ht ⊢
    refine ⟨?_,?_,ih (fun q hq => hzero q (List.mem_cons_of_mem _ hq)) ht.2.2⟩
    · rw [eliminate_preserves f g fs r0 r w (hzero (r,w) (by simp))]
      exact Int.mul_ne_zero hp ht.1
    · intro q hq
      rw [eliminate_preserves f g fs r0 r q.2
        (hzero q (List.mem_cons_of_mem _ hq)), ht.2.1 q hq]
      simp

theorem triangular_length_le (fs : Factors R W) (ps : List (R × W))
    (ht : Triangular fs ps) : ps.length ≤ fs.length := by
  induction hlen : fs.length using Nat.strongRecOn generalizing fs ps with
  | ind n ih =>
    cases ps with
    | nil => simp
    | cons p ps =>
      obtain ⟨r,w⟩ := p
      have hh := ht
      simp only [Triangular] at hh
      obtain ⟨f,g,ts,us,he,hp⟩ := nonzero_pivot fs r w hh.1
      let tail := ts ++ us
      have hentry : ∀ r w, entry fs r w = entry ((f,g)::tail) r w := by
        intro a b
        rw [he]
        exact pivot_to_front f g ts us a b
      have htri := (triangular_congr fs ((f,g)::tail) hentry ((r,w)::ps)).mp ht
      simp only [Triangular] at htri
      have hnew := triangular_eliminate f g tail r hp ps htri.2.1 htri.2.2
      have htail : (eliminate r f tail).length + 1 = n := by
        simp only [eliminate,List.length_map,tail,List.length_append]
        rw [he] at hlen
        simp only [List.length_append,List.length_cons] at hlen
        omega
      have hn : (eliminate r f tail).length < n := by omega
      have hb := ih _ hn (eliminate r f tail) ps hnew rfl
      simp only [List.length_cons]
      omega

def Legal (cov allow : R → W → Prop) : List (R × W) → Prop
  | [] => True
  | (r,w)::ps => allow r w ∧ (∀ p ∈ ps, ¬ cov r p.2) ∧ Legal cov allow ps

theorem legal_rank_bound (cov allow : R → W → Prop)
    (fs : Factors R W) (ps : List (R × W))
    (hzero : ∀ r w, ¬ cov r w → entry fs r w = 0)
    (hnz : ∀ r w, allow r w → entry fs r w ≠ 0)
    (hlegal : Legal cov allow ps) :
    ps.length ≤ fs.length := by
  apply triangular_length_le fs ps
  induction ps with
  | nil => trivial
  | cons p ps ih =>
    obtain ⟨r,w⟩ := p
    simp only [Legal] at hlegal
    exact ⟨hnz r w hlegal.1,fun p hp => hzero r p.2 (hlegal.2.1 p hp),ih hlegal.2.2⟩

-- The two-coordinate entry has exactly the desired zero pattern.
theorem two_coordinate_zero (t s : Int) :
    (1:Int) * (-s) + t * 1 = 0 ↔ t = s := by omega

theorem disjoint_code_nonzero (t s : Int) (hne : t ≠ s) :
    (1:Int) * (-s) + t * 1 ≠ 0 := by omega

#print axioms triangular_length_le
#print axioms legal_rank_bound
#print axioms two_coordinate_zero
#print axioms disjoint_code_nonzero

end UpperZRank74
