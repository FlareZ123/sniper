import Std

/-! Exact algebra for direct all-height wedge rigidity.
    Integer coefficient polynomials suffice after a common denominator clearing.
    The analytic majorant/bootstrap and geometry remain separate prose proofs. -/
namespace HexWedgeAlgebra136

abbrev Poly := Nat → Int

def Supported (f : Poly) (d : Nat) : Prop := ∀ k, d < k → f k = 0

def PosTop (f : Poly) (d : Nat) : Prop := 0 < f d ∧ Supported f d

theorem sum_map_zero (l : List Nat) (f : Nat → Int)
    (h : ∀ i, i ∈ l → f i = 0) : (l.map f).sum = 0 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.map_cons, List.sum_cons, h a (by simp), ih (by
      intro i hi; exact h i (by simp [hi]))]
    simp

theorem sum_map_single (l : List Nat) (f : Nat → Int) (d : Nat)
    (hn : l.Nodup) (hd : d ∈ l) (h : ∀ i, i ∈ l → i ≠ d → f i = 0) :
    (l.map f).sum = f d := by
  induction l with
  | nil => simp at hd
  | cons a t ih =>
    have ht := List.nodup_cons.mp hn
    by_cases e : a = d
    · subst a
      rw [List.map_cons, List.sum_cons, sum_map_zero t f]
      · simp
      · intro i hi
        exact h i (by simp [hi]) (by intro eq; subst i; exact ht.1 hi)
    · have hdt : d ∈ t := by simpa [e,Ne.symm e] using hd
      rw [List.map_cons,List.sum_cons,h a (by simp) e,ih ht.2 hdt]
      · simp
      · intro i hi hi'; exact h i (by simp [hi]) hi'

def conv (f g : Poly) : Poly := fun n =>
  ((List.range (n+1)).map fun i => f i * g (n-i)).sum

theorem conv_supported (f g : Poly) {d e : Nat}
    (hf : Supported f d) (hg : Supported g e) : Supported (conv f g) (d+e) := by
  intro n hn
  unfold conv
  apply sum_map_zero
  intro i hi
  have hi' := List.mem_range.mp hi
  by_cases h : d < i
  · rw [hf i h, Int.zero_mul]
  · rw [hg (n-i) (by omega), Int.mul_zero]

theorem conv_top (f g : Poly) {d e : Nat}
    (hf : Supported f d) (hg : Supported g e) : conv f g (d+e) = f d * g e := by
  unfold conv
  rw [sum_map_single _ _ d]
  · have eq : d+e-d=e := by omega
    rw [eq]
  · exact List.nodup_range
  · apply List.mem_range.mpr; omega
  · intro i hi hne
    have hi' := List.mem_range.mp hi
    by_cases h : d < i
    · rw [hf i h, Int.zero_mul]
    · rw [hg (d+e-i) (by omega), Int.mul_zero]

-- Binomial coefficients, including the two leading coefficients of (t+1)^n.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_above (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose] at *
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [choose]; rw [ih k (by omega), ih (k+1) (by omega)]

theorem choose_diag (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [choose]; rw [ih, choose_above n (n+1) (by omega)]

theorem choose_pred (n : Nat) : choose (n+1) n = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change choose (n+1) n + choose (n+1) (n+1) = n+2
    rw [ih,choose_diag]

def shift (f : Poly) (d : Nat) : Poly := fun k =>
  ((List.range (d+1)).map fun i => f i * Int.ofNat (choose i k)).sum

theorem shift_above (f : Poly) (d k : Nat) (h : d < k) : shift f d k = 0 := by
  unfold shift
  apply sum_map_zero
  intro i hi
  have hi' := List.mem_range.mp hi
  rw [choose_above i k (by omega)]
  simp

theorem shift_top (f : Poly) (d : Nat) : shift f d d = f d := by
  unfold shift
  rw [sum_map_single _ _ d]
  · rw [choose_diag]; simp
  · exact List.nodup_range
  · apply List.mem_range.mpr; omega
  · intro i hi hne
    have hi' := List.mem_range.mp hi
    rw [choose_above i d (by omega)]; simp

theorem shift_second (f : Poly) (d : Nat) :
    shift f (d+1) d = f d + f (d+1) * Int.ofNat (d+1) := by
  unfold shift
  rw [List.range_succ, List.map_append, List.map_singleton, List.sum_append, List.sum_cons]
  change shift f d d + (f (d+1) * Int.ofNat (choose (d+1) d) + 0) = _
  rw [shift_top,choose_pred]
  simp

def square (f : Poly) : Poly := conv f f

def squareDiff (f : Poly) (d : Nat) : Poly := fun k =>
  shift (square f) (2*d) k - square f k

theorem square_pos_top (f : Poly) (d : Nat) (hs : Supported f d) (hn : f d ≠ 0) :
    PosTop (square f) (2*d) := by
  have eq : 2*d=d+d := by omega
  rw [eq]
  constructor
  · unfold square
    rw [conv_top f f hs hs]
    rcases Int.lt_trichotomy (f d) 0 with h|h|h
    · exact Int.mul_pos_of_neg_of_neg h h
    · contradiction
    · exact Int.mul_pos h h
  · exact conv_supported f f hs hs

theorem square_diff_zero (f : Poly) (hs : Supported f 0) :
    ∀ k, squareDiff f 0 k = 0 := by
  intro k
  have hsq := conv_supported f f hs hs
  by_cases hk : k=0
  · subst k
    unfold squareDiff
    simp only [Nat.mul_zero,shift_top,Int.sub_self]
  · unfold squareDiff
    rw [Nat.mul_zero,shift_above _ _ _ (by omega)]
    have hz : square f k=0 := hsq k (by omega)
    rw [hz]; rfl

theorem square_diff_pos_top (f : Poly) (d : Nat) (hd : 0 < d)
    (hs : Supported f d) (hn : f d ≠ 0) :
    PosTop (squareDiff f d) (2*d-1) := by
  have sq := square_pos_top f d hs hn
  have eq : 2*d-1+1=2*d := by omega
  constructor
  · change 0 < shift (square f) (2*d) (2*d-1) - square f (2*d-1)
    have hs2 := shift_second (square f) (2*d-1)
    rw [eq] at hs2
    rw [hs2]
    have hp : (0:Int) < Int.ofNat (2*d) := Int.natCast_pos.mpr (by omega)
    have hpos := Int.mul_pos sq.1 hp
    omega
  · intro k hk
    by_cases h : k=2*d
    · subst k
      unfold squareDiff
      rw [shift_top]; omega
    · have h' : 2*d < k := by omega
      unfold squareDiff
      rw [shift_above _ _ _ h', sq.2 k h']; rfl

theorem pos_top_add (f g : Poly) {d e : Nat} (hf : PosTop f d) (hg : PosTop g e) :
    PosTop (fun k => f k+g k) (max d e) := by
  constructor
  · have hfp := hf.1
    have hgp := hg.1
    change 0 < f (max d e) + g (max d e)
    rcases Nat.lt_trichotomy d e with h|h|h
    · rw [Nat.max_eq_right (by omega), hf.2 e h]; omega
    · subst e; simp only [Nat.max_self]; omega
    · rw [Nat.max_eq_left (by omega), hg.2 d h]; omega
  · intro k hk
    change f k + g k = 0
    rw [hf.2 k (by have := Nat.le_max_left d e; omega),
        hg.2 k (by have := Nat.le_max_right d e; omega)]
    rfl

def sumPoly (l : List Poly) : Poly := fun k => (l.map fun f => f k).sum

theorem sum_zero_or_pos_top (l : List Poly)
    (h : ∀ f ∈ l, (∀ k, f k=0) ∨ ∃ d, PosTop f d) :
    (∀ k, sumPoly l k=0) ∨ ∃ d, PosTop (sumPoly l) d := by
  induction l with
  | nil => left; intro k; rfl
  | cons f t ih =>
    have ht := ih (by intro g hg; exact h g (by simp [hg]))
    rcases h f (by simp) with hf | ⟨d,hf⟩
    · rcases ht with ht | ⟨e,he⟩
      · left; intro k; simp [sumPoly,hf k,show (t.map fun f => f k).sum=0 from ht k]
      · right; refine ⟨e,?_⟩
        have eq : sumPoly (f::t)=sumPoly t := by funext k; simp [sumPoly,hf k]
        rwa [eq]
    · rcases ht with ht | ⟨e,he⟩
      · right; refine ⟨d,?_⟩
        have eq : sumPoly (f::t)=f := by
          funext k; change f k+sumPoly t k=f k; rw [ht k]; omega
        rwa [eq]
      · right; refine ⟨max d e,?_⟩
        exact pos_top_add f (sumPoly t) hf he

-- The nonaffine cap obstruction for all finite internal-row lists.
-- Each row polynomial is supplied with its exact degree unless constant/zero.
def capPoly (z : Poly) (qs : List (Poly × Nat)) : Poly :=
  fun k => square z k + sumPoly (qs.map fun x => squareDiff x.1 x.2) k

theorem cap_nonaffine (z : Poly) (d : Nat) (hd : 0 < d)
    (hz : Supported z d) (hn : z d ≠ 0)
    (qs : List (Poly × Nat))
    (hq : ∀ x ∈ qs, Supported x.1 x.2 ∧ (x.2=0 ∨ x.1 x.2 ≠ 0)) :
    ∃ k, 1 < k ∧ capPoly z qs k ≠ 0 := by
  have zs := square_pos_top z d hz hn
  let l := qs.map fun x => squareDiff x.1 x.2
  have hl : ∀ f ∈ l, (∀ k, f k=0) ∨ ∃ e, PosTop f e := by
    intro f hf
    rcases List.mem_map.mp hf with ⟨x,hx,rfl⟩
    rcases hq x hx with ⟨hs,he|he⟩
    · left; rw [he]; exact square_diff_zero x.1 (by rwa [←he])
    · by_cases hx0 : x.2=0
      · left; rw [hx0]; exact square_diff_zero x.1 (by rwa [←hx0])
      · right; exact ⟨2*x.2-1,square_diff_pos_top x.1 x.2 (by omega) hs he⟩
  rcases sum_zero_or_pos_top l hl with hzero | ⟨e,he⟩
  · refine ⟨2*d,by omega,?_⟩
    unfold capPoly
    change square z (2*d)+sumPoly l (2*d) ≠ 0
    rw [hzero]; have := zs.1; omega
  · have ht := pos_top_add (square z) (sumPoly l) zs he
    refine ⟨max (2*d) e,by have := Nat.le_max_left (2*d) e; omega,?_⟩
    change (fun k => square z k+sumPoly l k) (max (2*d) e) ≠ 0
    have := ht.1; omega

-- Exact telescoping identity behind the finite-difference smoothing window.
def Delta (v : Nat → Int) (i : Nat) : Int := v (i+1)-v i

def triangleSum (v : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | n+1 => triangleSum v i n + (Delta v (i+n)-Delta v i)

theorem smoothing_identity (v : Nat → Int) (i n : Nat) :
    v (i+n)-v i = Int.ofNat n * Delta v i + triangleSum v i n := by
  induction n with
  | zero => simp [triangleSum]
  | succ n ih =>
    rw [triangleSum, show Int.ofNat (n+1) = Int.ofNat n + 1 by rfl, Int.add_mul]
    have e : i+(n+1)=i+n+1 := by omega
    rw [e]
    unfold Delta at *
    omega

#print axioms conv_supported
#print axioms conv_top
#print axioms shift_second
#print axioms square_diff_pos_top
#print axioms cap_nonaffine
#print axioms smoothing_identity
end HexWedgeAlgebra136
