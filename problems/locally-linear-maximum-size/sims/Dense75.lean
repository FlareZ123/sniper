import Std

/- The exact arithmetic gate for the dense locally linear construction.
   No mathlib or compiler-reflection axiom is used. -/
namespace Dense75
abbrev Pair := Int × Int

def sq (x : Int) : Int := x*x

theorem sq_nonneg (x : Int) : 0 ≤ sq x := by
  unfold sq
  rw [← Int.natAbs_mul_self]
  omega

theorem par (a b : Int) : sq (a+b) + sq (a-b) = 2*(sq a + sq b) := by
  unfold sq
  grind

theorem diff_small (x : Int) (h : sq x ≤ 2) : x = -1 ∨ x = 0 ∨ x = 1 := by
  have h' : (x.natAbs : Int) * (x.natAbs : Int) ≤ 2 := by
    change x*x ≤ 2 at h
    rw [← Int.natAbs_mul_self] at h
    exact_mod_cast h
  have h'' : x.natAbs * x.natAbs ≤ 2 := by exact_mod_cast h'
  have hab : x.natAbs ≤ 1 := by
    by_cases hn : x.natAbs ≤ 1
    · exact hn
    · have hl : 2 ≤ x.natAbs := by omega
      have h4 := Nat.mul_le_mul hl hl
      omega
  cases x <;> simp [Int.natAbs] at hab ⊢ <;> omega

def mids (z : List Pair) : List Int := z.map fun p => p.1 + p.2

def energy (z : List Pair) : Int := (z.map fun p => sq (p.1-p.2)).sum

def normsum (z : List Pair) : Int := (z.map fun p => sq p.1 + sq p.2).sum

def diffsum (z : List Pair) : Int := (z.map fun p => p.1-p.2).sum

def midnorm (z : List Int) : Int := (z.map sq).sum

def diag (p : List Int) : List Pair := p.map fun x => (x,x)

def twice (p : List Int) : List Int := p.map fun x => 2*x

@[simp] theorem energy_nil : energy [] = 0 := rfl
@[simp] theorem energy_cons (p : Pair) (z : List Pair) :
    energy (p::z) = sq (p.1-p.2) + energy z := rfl
@[simp] theorem normsum_nil : normsum [] = 0 := rfl
@[simp] theorem normsum_cons (p : Pair) (z : List Pair) :
    normsum (p::z) = sq p.1 + sq p.2 + normsum z := rfl
@[simp] theorem diffsum_nil : diffsum [] = 0 := rfl
@[simp] theorem diffsum_cons (p : Pair) (z : List Pair) :
    diffsum (p::z) = p.1-p.2 + diffsum z := rfl
@[simp] theorem mids_cons (p : Pair) (z : List Pair) :
    mids (p::z) = (p.1+p.2)::mids z := rfl
@[simp] theorem midnorm_cons (x : Int) (z : List Int) :
    midnorm (x::z) = sq x + midnorm z := rfl
@[simp] theorem energy_app (x y : List Pair) : energy (x++y) = energy x + energy y := by
  simp [energy, List.sum_append]
@[simp] theorem mids_app (x y : List Pair) : mids (x++y) = mids x ++ mids y := by
  simp [mids]
@[simp] theorem diffsum_app (x y : List Pair) : diffsum (x++y) = diffsum x + diffsum y := by
  simp [diffsum, List.sum_append]

@[simp] theorem diag_energy (p : List Int) : energy (diag p) = 0 := by
  induction p with
  | nil => rfl
  | cons a t ih =>
    change energy ((a,a)::diag t) = 0
    simp [ih,sq]
@[simp] theorem diag_diffsum (p : List Int) : diffsum (diag p) = 0 := by
  induction p with
  | nil => rfl
  | cons a t ih =>
    change diffsum ((a,a)::diag t) = 0
    simp [ih]
@[simp] theorem diag_mids (p : List Int) : mids (diag p) = twice p := by
  induction p with
  | nil => rfl
  | cons a t ih =>
    change (a+a)::mids (diag t) = (2*a)::twice t
    rw [ih]
    congr 1
    omega

theorem energy_nonneg (z : List Pair) : 0 ≤ energy z := by
  induction z with
  | nil => simp
  | cons a t ih => have h := sq_nonneg (a.1-a.2); simp; omega

theorem energy_par (z : List Pair) : midnorm (mids z) + energy z = 2*normsum z := by
  induction z with
  | nil => rfl
  | cons a t ih =>
    have h := par a.1 a.2
    simp only [mids_cons,midnorm_cons,energy_cons,normsum_cons]
    omega

theorem energy_eq {z z' : List Pair} (h : mids z = mids z') (hn : normsum z = normsum z') :
    energy z = energy z' := by
  have a := energy_par z
  have b := energy_par z'
  rw [h,hn] at a
  omega

theorem even_head {x y a : Int} (hm : x+y=2*a) (he : sq (x-y) ≤ 2) : (x,y)=(a,a) := by
  rcases diff_small (x-y) he with h|h|h <;> try omega
  exact Prod.ext (by omega) (by omega)

theorem odd_head {x y a : Int} (hm : x+y=2*a+1) (he : sq (x-y) ≤ 2) :
    (x,y)=(a,a+1) ∨ (x,y)=(a+1,a) := by
  rcases diff_small (x-y) he with h|h|h
  · left; exact Prod.ext (by omega) (by omega)
  · omega
  · right; exact Prod.ext (by omega) (by omega)

theorem split_diag (p : List Int) (z : List Pair) (w : List Int)
    (hm : mids z = twice p ++ w) (he : energy z ≤ 2) :
    ∃ z', z = diag p ++ z' ∧ mids z' = w ∧ energy z' ≤ 2 := by
  induction p generalizing z with
  | nil => exact ⟨z, rfl, hm, he⟩
  | cons a t ih =>
    cases z with
    | nil => simp [mids,twice] at hm
    | cons b z =>
      have hb : b.1+b.2=2*a ∧ mids z = twice t ++ w := by
        simpa [twice] using hm
      have hn := energy_nonneg z
      have hs := sq_nonneg (b.1-b.2)
      simp only [energy_cons] at he
      have hbb : b = (a,a) := even_head hb.1 (by omega)
      obtain ⟨z', hz', hw', he'⟩ := ih z hb.2 (by omega)
      exact ⟨z', by simp [diag,hbb,hz'], hw', he'⟩

theorem mids_nil {z : List Pair} (h : mids z = []) : z = [] := by
  cases z with
  | nil => rfl
  | cons a t => simp at h

theorem split_odd (z : List Pair) (w : List Int) (a : Int)
    (hm : mids z = (2*a+1)::w) (he : energy z ≤ 2) :
    ∃ b z', z = b::z' ∧ (b=(a,a+1) ∨ b=(a+1,a)) ∧ mids z'=w ∧ energy z'≤2 := by
  cases z with
  | nil => simp [mids] at hm
  | cons b z =>
    have hb : b.1+b.2=2*a+1 ∧ mids z=w := by simpa using hm
    have hn := energy_nonneg z
    have hs := sq_nonneg (b.1-b.2)
    simp only [energy_cons] at he
    exact ⟨b,z,rfl,odd_head hb.1 (by omega),hb.2,by omega⟩

-- If the midpoint has two equal odd coordinates and all other coordinates
-- even, and energy is at most two, only the swap and its reverse survive.
theorem unique_swap_sum (p q r : List Int) (a : Int) (z : List Pair)
    (hm : mids z = twice p ++ (2*a+1)::(twice q ++ (2*a+1)::twice r))
    (he : energy z ≤ 2) (hd : diffsum z = 0) :
    z = diag p ++ (a,a+1)::(diag q ++ (a+1,a)::diag r) ∨
    z = diag p ++ (a+1,a)::(diag q ++ (a,a+1)::diag r) := by
  obtain ⟨z1,h1,hm1,he1⟩ := split_diag p z _ hm he
  obtain ⟨b,z2,h2,hb,hm2,he2⟩ := split_odd z1 _ a hm1 he1
  obtain ⟨z3,h3,hm3,he3⟩ := split_diag q z2 _ hm2 he2
  obtain ⟨c,z4,h4,hc,hm4,he4⟩ := split_odd z3 _ a hm3 he3
  obtain ⟨z5,h5,hm5,_⟩ := split_diag r z4 [] (by simpa using hm4) he4
  have hnil := mids_nil hm5
  have hz : z = diag p ++ b::(diag q ++ c::diag r) := by
    simp [h1,h2,h3,h4,h5,hnil]
  rw [hz] at hd
  simp only [diffsum_app,diffsum_cons,diag_diffsum,Int.add_zero,Int.zero_add] at hd
  rw [hz]
  rcases hb with hb|hb <;> rcases hc with hc|hc
  · rw [hb,hc] at hd
    simp at hd
    omega
  · left; rw [hb,hc]
  · right; rw [hb,hc]
  · rw [hb,hc] at hd
    simp at hd
    omega

-- A repeated vertex (the diagonal sum) has zero energy and unique preimage.
theorem unique_diag_sum (p : List Int) (z : List Pair)
    (hm : mids z = twice p) (he : energy z ≤ 2) : z = diag p := by
  obtain ⟨z',hz',hm',_⟩ := split_diag p z [] (by simpa using hm) he
  have hnil := mids_nil hm'
  simpa [hnil] using hz'

-- Exact no-wrap gate for addition of coordinates in [0,k).
theorem no_wrap (k x y u v : Nat) (hx:x<k) (hy:y<k) (hu:u<k) (hv:v<k)
    (h : (x+y)%(2*k-1) = (u+v)%(2*k-1)) : x+y=u+v := by
  have hxy : x+y < 2*k-1 := by omega
  have huv : u+v < 2*k-1 := by omega
  rwa [Nat.mod_eq_of_lt hxy, Nat.mod_eq_of_lt huv] at h

-- List permutation invariants connect the arithmetic lemmas to the actual
-- permutation vectors, without an unproved energy assumption.
theorem perm_sum {xs ys : List Int} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem normsum_split (z : List Pair) :
    normsum z = midnorm (z.map Prod.fst) + midnorm (z.map Prod.snd) := by
  induction z with
  | nil => rfl
  | cons a t ih => simp only [normsum_cons,List.map_cons,midnorm_cons]; omega

theorem diffsum_split (z : List Pair) :
    diffsum z = (z.map Prod.fst).sum - (z.map Prod.snd).sum := by
  induction z with
  | nil => rfl
  | cons a t ih => simp only [diffsum_cons,List.map_cons,List.sum_cons]; omega

theorem norm_perm {z z' : List Pair}
    (h1 : (z.map Prod.fst).Perm (z'.map Prod.fst))
    (h2 : (z.map Prod.snd).Perm (z'.map Prod.snd)) : normsum z = normsum z' := by
  rw [normsum_split,normsum_split]
  exact by rw [midnorm, midnorm, midnorm, midnorm]; rw [perm_sum (h1.map sq), perm_sum (h2.map sq)]

theorem diff_perm {z : List Pair} (h : (z.map Prod.fst).Perm (z.map Prod.snd)) :
    diffsum z = 0 := by
  rw [diffsum_split,perm_sum h]; omega

def swapRef (p q r : List Int) (a : Int) : List Pair :=
    diag p ++ (a,a+1)::(diag q ++ (a+1,a)::diag r)

def revRef (p q r : List Int) (a : Int) : List Pair :=
    diag p ++ (a+1,a)::(diag q ++ (a,a+1)::diag r)

theorem swapRef_energy (p q r : List Int) (a : Int) : energy (swapRef p q r a) = 2 := by
  simp [swapRef,sq]
  grind

theorem swapRef_mids (p q r : List Int) (a : Int) :
    mids (swapRef p q r a) = twice p ++ (2*a+1)::(twice q ++ (2*a+1)::twice r) := by
  simp [swapRef]; omega

theorem perm_swap_unique (p q r : List Int) (a : Int) (z : List Pair)
    (hm : mids z = mids (swapRef p q r a))
    (h1 : (z.map Prod.fst).Perm ((swapRef p q r a).map Prod.fst))
    (h2 : (z.map Prod.snd).Perm ((swapRef p q r a).map Prod.snd))
    (hd : (z.map Prod.fst).Perm (z.map Prod.snd)) :
    z = swapRef p q r a ∨ z = revRef p q r a := by
  have he := energy_eq hm (norm_perm h1 h2)
  rw [swapRef_energy] at he
  rw [swapRef_mids] at hm
  exact unique_swap_sum p q r a z hm (by omega) (diff_perm hd)

theorem perm_diag_unique (p : List Int) (z : List Pair)
    (hm : mids z = mids (diag p))
    (h1 : (z.map Prod.fst).Perm ((diag p).map Prod.fst))
    (h2 : (z.map Prod.snd).Perm ((diag p).map Prod.snd)) : z = diag p := by
  have he := energy_eq hm (norm_perm h1 h2)
  rw [diag_energy] at he
  rw [diag_mids] at hm
  exact unique_diag_sum p z hm (by omega)

-- Link index certificates: these are isomorphisms to a single path, not
-- merely connectedness or degree checks on a candidate link.
def near (x y : Nat) : Prop := x+1=y ∨ y+1=x

def endpoint (i j : Nat) : Prop := (i=0 ∧ j=0) ∨ (0<j ∧ (i+1=j ∨ i=j))

def rankA (s : Bool) (i : Nat) : Nat := if s then 2*i+1 else 2*i

theorem rankA_cross (i j : Nat) : near (rankA true i) (rankA false j) ↔ endpoint i j := by
  simp [near,rankA,endpoint]; omega

theorem rankA_same (s : Bool) (i j : Nat) : ¬ near (rankA s i) (rankA s j) := by
  cases s <;> simp [near,rankA] <;> omega

theorem rankA_inj (s t : Bool) (i j : Nat) : rankA s i = rankA t j ↔ s=t ∧ i=j := by
  cases s <;> cases t <;> simp [rankA] <;> omega

theorem rankA_bound (r i : Nat) (s : Bool) (hi : i<r) : rankA s i < 2*r := by
  cases s <;> simp [rankA] <;> omega

theorem rankA_onto (r x : Nat) (hx : x<2*r) : ∃ s : Bool, ∃ i<r, rankA s i = x := by
  have hi : x/2<r := by omega
  by_cases h : x%2=0
  · exact ⟨false,x/2,hi,by simp [rankA]; omega⟩
  · exact ⟨true,x/2,hi,by simp [rankA]; omega⟩

-- Arm 0 consists of L0,R1,L2,...; arm 1 of R0,L1,R2,... .
-- Reverse the first arm, then append the second through the single diagonal.
def rankB (r : Nat) (s : Bool) (i : Nat) : Nat :=
    if i%2=0 then (if s then r+i else r-1-i)
    else (if s then r-1-i else r+i)

def pathPair (i j : Nat) : Prop := (i=0 ∧ j=0) ∨ near i j

theorem rankB_cross (r i j : Nat) (hi : i<r) (hj : j<r) :
    near (rankB r false i) (rankB r true j) ↔ pathPair i j := by
  by_cases h : i%2=0 <;> by_cases h' : j%2=0 <;>
    simp [rankB,near,pathPair,h,h'] <;> omega

theorem rankB_same (r i j : Nat) (s : Bool) (hi : i<r) (hj : j<r) :
    ¬ near (rankB r s i) (rankB r s j) := by
  cases s <;> by_cases h : i%2=0 <;> by_cases h' : j%2=0 <;>
    simp [rankB,near,h,h'] <;> omega

theorem rankB_bound (r i : Nat) (s : Bool) (hi : i<r) : rankB r s i < 2*r := by
  cases s <;> by_cases h : i%2=0 <;> simp [rankB,h] <;> omega

theorem rankB_inj (r i j : Nat) (s t : Bool) (hi : i<r) (hj : j<r) :
    rankB r s i = rankB r t j ↔ s=t ∧ i=j := by
  cases s <;> cases t <;> by_cases h : i%2=0 <;> by_cases h' : j%2=0 <;>
    simp [rankB,h,h'] <;> omega

theorem rankB_onto (r x : Nat) (hx : x<2*r) : ∃ s : Bool, ∃ i<r, rankB r s i = x := by
  by_cases h : x<r
  · let i := r-1-x
    have hi : i<r := by dsimp [i]; omega
    by_cases hpar : i%2=0
    · exact ⟨false,i,hi,by simp [rankB,hpar,i]; omega⟩
    · exact ⟨true,i,hi,by simp [rankB,hpar,i]; omega⟩
  · let i := x-r
    have hi : i<r := by dsimp [i]; omega
    by_cases hpar : i%2=0
    · exact ⟨true,i,hi,by simp [rankB,hpar,i]; omega⟩
    · exact ⟨false,i,hi,by simp [rankB,hpar,i]; omega⟩

#print axioms perm_swap_unique
#print axioms perm_diag_unique
#print axioms rankA_cross
#print axioms rankA_same
#print axioms rankA_inj
#print axioms rankA_bound
#print axioms rankA_onto
#print axioms rankB_cross
#print axioms rankB_same
#print axioms rankB_inj
#print axioms rankB_bound
#print axioms rankB_onto
#print axioms energy_eq
#print axioms unique_swap_sum
#print axioms unique_diag_sum
#print axioms no_wrap
end Dense75
