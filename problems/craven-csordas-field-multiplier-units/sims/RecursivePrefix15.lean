import Std

namespace RecursivePrefix15
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

section Ring
variable {K : Type} [CommRing K]

def total : List K → K
  | [] => 0
  | x::xs => x + total xs

def squares : List K → K
  | [] => 0
  | x::xs => x*x + squares xs

def pairSum : List K → K
  | [] => 0
  | x::xs => x * total xs + pairSum xs

def size : List K → K
  | [] => 0
  | _::xs => 1 + size xs

theorem total_square (xs : List K) :
    total xs * total xs = squares xs + 2 * pairSum xs := by
  induction xs with
  | nil => simp [total,squares,pairSum]; grind
  | cons x xs ih => simp only [total,squares,pairSum]; grind

theorem shifted_squares (xs : List K) (c : K) :
    squares (xs.map (·+c)) = squares xs + 2*c*total xs + size xs*c*c := by
  induction xs with
  | nil => simp [squares,total,size]; grind
  | cons x xs ih => simp only [List.map_cons,squares,total,size,ih]; grind

theorem centered_variance (xs : List K) (c1 c2 N : K)
    (hn : size xs=N) (h1 : total xs = -N*c1) (h2 : pairSum xs = N*(N-1)*c2) :
    squares (xs.map (·+c1)) = N*(N-1)*(c1*c1-2*c2) := by
  have h := total_square xs
  have h' := shifted_squares xs c1
  grind

-- Coefficient lists in increasing order and exact division at a root.
def eval (cs : List K) (x : K) : K :=
  match cs with
  | [] => 0
  | a::as => a+x*eval as x

def quotient (cs : List K) (r : K) : List K :=
  match cs with
  | [] => []
  | [_] => []
  | _::b::bs => eval (b::bs) r :: quotient (b::bs) r

def rootProduct (rs : List K) (x : K) : K :=
  match rs with
  | [] => 1
  | r::rs => (x-r)*rootProduct rs x

theorem quotient_length (cs : List K) (r : K) :
    (quotient cs r).length=cs.length-1 := by
  induction cs with
  | nil => rfl
  | cons a as ih =>
    cases as with
    | nil => rfl
    | cons b bs => simp only [quotient,List.length_cons] at *; omega

theorem synthetic_identity (cs : List K) (r x : K) :
    eval cs x-eval cs r=(x-r)*eval (quotient cs r) x := by
  induction cs with
  | nil => simp [eval,quotient]; grind
  | cons a as ih =>
    cases as with
    | nil => simp [eval,quotient]; grind
    | cons b bs => simp only [eval,quotient] at *; grind
end Ring

section Ordered
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem square_nonneg (x : K) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact OrderedRing.mul_nonneg hx hx
  · have hy : 0 ≤ -x := by grind
    have h := OrderedRing.mul_nonneg hy hy
    grind

theorem squares_nonneg (xs : List K) : 0 ≤ squares xs := by
  induction xs with
  | nil => simp [squares]
  | cons x xs ih =>
    have hx := square_nonneg x
    simp only [squares]
    grind

theorem member_square_le (xs : List K) (x : K) (hx : x∈xs) : x*x ≤ squares xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [squares]
    rcases hx with he|hm
    · subst y
      have hy := squares_nonneg ys
      grind
    · have h := ih hm
      have hy := square_nonneg y
      grind

theorem zero_square_sum (xs : List K) (h : squares xs=0) : ∀ x∈xs, x=0 := by
  intro x hx
  have hle := member_square_le xs x hx
  have hge := square_nonneg x
  by_cases hn : x=0
  · exact hn
  · have hi := Field.mul_inv_cancel hn
    have he : x*x=0 := by grind
    grind

theorem member_centered_bound (xs : List K) (x c1 c2 N : K)
    (hn : size xs=N) (h1 : total xs = -N*c1) (h2 : pairSum xs=N*(N-1)*c2)
    (hx : x∈xs) : (x+c1)*(x+c1) ≤ N*(N-1)*(c1*c1-2*c2) := by
  have hm : x+c1 ∈ xs.map (·+c1) := List.mem_map.mpr ⟨x,hx,rfl⟩
  have he := member_square_le (xs.map (·+c1)) (x+c1) hm
  rw [centered_variance xs c1 c2 N hn h1 h2] at he
  exact he

theorem zero_variance_roots (xs : List K) (c1 c2 N : K)
    (hn : size xs=N) (h1 : total xs = -N*c1) (h2 : pairSum xs=N*(N-1)*c2)
    (hv : c1*c1-2*c2=0) : ∀ x∈xs, x = -c1 := by
  intro x hx
  have hh := centered_variance xs c1 c2 N hn h1 h2
  rw [hv] at hh
  have hz : squares (xs.map (·+c1))=0 := by grind
  have hm : x+c1 ∈ xs.map (·+c1) := List.mem_map.mpr ⟨x,hx,rfl⟩
  have he := zero_square_sum (xs.map (·+c1)) hz (x+c1) hm
  grind
end Ordered

section Field
variable {K : Type} [Field K]

-- Exact polynomial factorization with arbitrary remaining degree.
theorem factor_with_remainder (cs rs : List K) (hlen : rs.length < cs.length)
    (hd : rs.Nodup) (hz : ∀ r∈rs, eval cs r=0) :
    ∃ qs : List K, qs.length=cs.length-rs.length ∧
      ∀ x : K, eval cs x = eval qs x * rootProduct rs x := by
  induction rs generalizing cs with
  | nil => exact ⟨cs, by simp, fun x => by simp [rootProduct]; grind⟩
  | cons r rs ih =>
    have hd' : r∉rs ∧ rs.Nodup := by simpa using hd
    have hr : eval cs r=0 := hz r (by simp)
    have hlen' : rs.length < (quotient cs r).length := by
      rw [quotient_length]; simp only [List.length_cons] at hlen; omega
    have hz' : ∀ s∈rs, eval (quotient cs r) s=0 := by
      intro s hs
      have hs0 := hz s (by simp [hs])
      have hn : s≠r := by intro h; subst s; exact hd'.1 hs
      have he := synthetic_identity cs r s
      grind
    obtain ⟨qs,hq,heq⟩ := ih (quotient cs r) hlen' hd'.2 hz'
    refine ⟨qs, ?_, ?_⟩
    · rw [hq,quotient_length]; simp only [List.length_cons]; omega
    · intro x
      have he := synthetic_identity cs r x
      have h := heq x
      simp only [rootProduct]
      grind

-- One missing root is harmless: a linear remainder splits over the field.
theorem split_if_all_but_one (cs rs : List K) (hlen : rs.length < cs.length)
    (hupper : cs.length ≤ rs.length+2) (hd : rs.Nodup)
    (hz : ∀ r∈rs, eval cs r=0) :
    ∃ (qs : List K) (c : K), qs.length ≤ rs.length+1 ∧
      ∀ x : K, eval cs x = c * rootProduct qs x := by
  obtain ⟨rem, hrem, he⟩ := factor_with_remainder cs rs hlen hd hz
  have h1 : 0 < rem.length := by omega
  have h2 : rem.length ≤ 2 := by omega
  cases rem with
  | nil => simp at h1
  | cons a as =>
    cases as with
    | nil =>
      refine ⟨rs,a,by omega,?_⟩
      intro x
      have h := he x
      simp [eval] at h
      grind
    | cons b bs =>
      have hbs : bs=[] := List.eq_nil_of_length_eq_zero (by simp only [List.length_cons] at h2; omega)
      subst bs
      by_cases hb : b=0
      · subst b
        refine ⟨rs,a,by omega,?_⟩
        intro x
        have h := he x
        simp [eval] at h
        grind
      · refine ⟨(-a/b)::rs,b,by simp,?_⟩
        intro x
        have h := he x
        have hi := Field.mul_inv_cancel hb
        simp only [eval] at h
        simp only [rootProduct]
        grind
end Field

section Residue
variable {A R : Type} [CommRing A] [CommRing R]

-- Finite coefficient convolution with a shift, using ascending and descending lists.
def dot : List A → List A → A
  | x::xs,y::ys => x*y+dot xs ys
  | _,_ => 0

theorem dot_residue (red : A→R) (h0 : red 0=0)
    (ha : ∀ a b, red (a+b)=red a+red b) (hm : ∀ a b, red (a*b)=red a*red b)
    (as bs : List A) : red (dot as bs)=dot (as.map red) (bs.map red) := by
  induction as generalizing bs with
  | nil => simp [dot,h0]
  | cons a as ih =>
    cases bs with
    | nil => simp [dot,h0]
    | cons b bs => simp [dot,ha,hm,ih]

-- Earlier off-line coefficients have zero residue and contribute nothing.
theorem dot_drop_zero_prefix (as bs cs ds : List R)
    (hl : as.length=bs.length) (hz : ∀ a∈as, a=0) :
    dot (as++cs) (bs++ds)=dot cs ds := by
  induction as generalizing bs with
  | nil =>
    have hb : bs=[] := List.eq_nil_of_length_eq_zero (by simpa using hl.symm)
    subst bs; simp
  | cons a as ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have ha := hz a (by simp)
      have hz' : ∀ a∈as, a=0 := fun x hx => hz x (by simp [hx])
      have hl' : as.length=bs.length := by simpa using hl
      simp only [List.cons_append,dot,ha,ih bs hl' hz']
      grind
end Residue

-- The rank 2(n-r)+flag strictly drops on a positive-degree advance or a
-- pure exponential centering step. The flag is reset only by advancing r.
theorem advance_rank (n r M : Nat) (flag nextFlag : Nat)
    (hr : r≤n) (hm : 0<M) (hM : r+M≤n) (hf : flag≤1) (hg : nextFlag≤1) :
    2*(n-(r+M))+nextFlag < 2*(n-r)+flag := by omega

theorem center_rank (n r : Nat) : 2*(n-r) < 2*(n-r)+1 := by omega

-- Summing completed edge lengths telescopes; the last incomplete edge loses
-- at most one nonzero root, sufficient for the field factorization above.
theorem final_root_count (N r k : Nat) (hr : r≤N) (hk : N-r≤k+1) :
    N≤r+k+1 := by omega

end RecursivePrefix15

#print axioms RecursivePrefix15.total_square
#print axioms RecursivePrefix15.shifted_squares
#print axioms RecursivePrefix15.centered_variance
#print axioms RecursivePrefix15.square_nonneg
#print axioms RecursivePrefix15.squares_nonneg
#print axioms RecursivePrefix15.member_square_le
#print axioms RecursivePrefix15.zero_square_sum
#print axioms RecursivePrefix15.member_centered_bound
#print axioms RecursivePrefix15.zero_variance_roots
#print axioms RecursivePrefix15.quotient_length
#print axioms RecursivePrefix15.synthetic_identity
#print axioms RecursivePrefix15.factor_with_remainder
#print axioms RecursivePrefix15.split_if_all_but_one
#print axioms RecursivePrefix15.dot_residue
#print axioms RecursivePrefix15.dot_drop_zero_prefix
#print axioms RecursivePrefix15.advance_rank
#print axioms RecursivePrefix15.center_rank
#print axioms RecursivePrefix15.final_root_count
