import Std
namespace PhaseFiber47
set_option maxHeartbeats 0

-- All sums are unnormalized. A common positive denominator scales finite
-- rational conditional means and residuals to integers.
def n (xs : List Int) : Int := xs.length
def s (xs : List Int) : Int := xs.sum
def q (xs : List Int) : Int := (xs.map fun x => x*x).sum
def v (xs : List Int) : Int := n xs*q xs-s xs*s xs

theorem n_append (xs ys : List Int) : n (xs++ys) = n xs+n ys := by simp [n]
theorem s_append (xs ys : List Int) : s (xs++ys) = s xs+s ys := by simp [s]
theorem q_append (xs ys : List Int) : q (xs++ys) = q xs+q ys := by simp [q]

def shift (a : Int) (xs : List Int) : List Int := xs.map (a+·)
def convolve (xs ys : List Int) : List Int := xs.flatMap (fun x => shift x ys)

theorem n_shift (a : Int) (xs : List Int) : n (shift a xs)=n xs := by simp [n,shift]
theorem s_shift (a : Int) (xs : List Int) : s (shift a xs)=n xs*a+s xs := by
  induction xs with
  | nil => simp [shift,s,n]
  | cons x xs ih => simp [shift,s,n] at *; grind

theorem q_shift (a : Int) (xs : List Int) : q (shift a xs)=n xs*a*a+2*a*s xs+q xs := by
  induction xs with
  | nil => simp [shift,q,s,n]
  | cons x xs ih => simp [shift,q,s,n] at *; grind

theorem n_convolve (xs ys : List Int) : n (convolve xs ys)=n xs*n ys := by
  induction xs with
  | nil => simp [convolve,n]
  | cons x xs ih =>
    change n (shift x ys++convolve xs ys)=_
    rw [n_append,n_shift,ih]; simp [n]; grind

theorem s_convolve (xs ys : List Int) : s (convolve xs ys)=n ys*s xs+n xs*s ys := by
  induction xs with
  | nil => simp [convolve,s,n]
  | cons x xs ih =>
    change s (shift x ys++convolve xs ys)=_
    rw [s_append,s_shift,ih]; simp [s,n]; grind

theorem q_convolve (xs ys : List Int) : q (convolve xs ys)=n ys*q xs+2*s xs*s ys+n xs*q ys := by
  induction xs with
  | nil => simp [convolve,q,s,n]
  | cons x xs ih =>
    change q (shift x ys++convolve xs ys)=_
    rw [q_append,q_shift,ih]; simp [q,s,n]; grind

theorem v_convolve (xs ys : List Int) : v (convolve xs ys)=n ys*n ys*v xs+n xs*n xs*v ys := by
  simp only [v,n_convolve,s_convolve,q_convolve]; grind

theorem v_shift (a : Int) (xs : List Int) : v (shift a xs)=v xs := by
  simp only [v,n_shift,s_shift,q_shift]; grind

theorem q_bound (xs : List Int) (D : Int) (h : ∀ x ∈ xs, x*x≤D*D) : q xs ≤ n xs*D*D := by
  induction xs with
  | nil => simp [q,n]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [q,n] at *; grind

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem v_bound (xs : List Int) (D : Int) (h : ∀ x ∈ xs, x*x≤D*D) : v xs ≤ n xs*n xs*D*D := by
  have hq := q_bound xs D h
  have hn : 0 ≤ n xs := by simp [n]
  have hm := Int.mul_le_mul_of_nonneg_left hq hn
  have hs : 0 ≤ s xs*s xs := sq_nonneg _
  unfold v
  grind

def totalSamples : List (List Int) → List Int
  | [] => [0]
  | xs::xss => convolve xs (totalSamples xss)

-- Arbitrarily many conditionally independent padding modules, not just two.
theorem product_variance_bound (xss : List (List Int)) (D : Int)
    (h : ∀ xs ∈ xss, ∀ x ∈ xs, x*x≤D*D) :
    v (totalSamples xss) ≤ n (totalSamples xss)*n (totalSamples xss)*((xss.length : Int)*D*D) := by
  induction xss with
  | nil => simp [totalSamples,v,n,s,q]
  | cons xs xss ih =>
    have h1 := v_bound xs D (h xs (by simp))
    have h2 := ih (fun ys hy => h ys (by simp [hy]))
    let ys := totalSamples xss
    have hm1 := Int.mul_le_mul_of_nonneg_left h1 (sq_nonneg (n ys))
    have hm2 := Int.mul_le_mul_of_nonneg_left h2 (sq_nonneg (n xs))
    change v (convolve xs ys) ≤ n (convolve xs ys)*n (convolve xs ys)*(((xs::xss).length : Int)*D*D)
    rw [v_convolve,n_convolve]
    simp only [List.length_cons,Int.natCast_add,Int.natCast_one]
    change n ys*n ys*v xs+n xs*n xs*v ys ≤ _
    change n ys*n ys*v xs ≤ _ at hm1
    change n xs*n xs*v ys ≤ _ at hm2
    change v ys ≤ _ at h2
    grind

-- Each fiber is one exact skeleton matching.  Its common conditional score
-- is a; the residual list has zero sum (the definition of conditional mean).
structure Fiber where
  a : Int
  residual : List Int

def scored (fs : List Fiber) : List Int := fs.flatMap (fun f => f.residual.map (fun _ => f.a))
def noise (fs : List Fiber) : List Int := fs.flatMap Fiber.residual
def observed (fs : List Fiber) : List Int := fs.flatMap (fun f => shift f.a f.residual)
def pairs (fs : List Fiber) : List (Int × Int) := fs.flatMap (fun f => f.residual.map (fun r => (f.a,r)))

theorem n_const (a : Int) (xs : List Int) : n (xs.map (fun _ => a))=n xs := by simp [n]
theorem s_const (a : Int) (xs : List Int) : s (xs.map (fun _ => a))=n xs*a := by
  induction xs with
  | nil => simp [s,n]
  | cons x xs ih => simp [s,n] at *; grind

theorem q_const (a : Int) (xs : List Int) : q (xs.map (fun _ => a))=n xs*a*a := by
  induction xs with
  | nil => simp [q,n]
  | cons x xs ih => simp [q,n] at *; grind

theorem fiber_size_score (fs : List Fiber) : n (scored fs)=n (observed fs) := by
  induction fs with
  | nil => simp [scored,observed,n]
  | cons f fs ih =>
    change n (f.residual.map (fun _ => f.a) ++ scored fs)=n (shift f.a f.residual++observed fs)
    rw [n_append,n_append,n_const,n_shift,ih]

theorem fiber_size_noise (fs : List Fiber) : n (noise fs)=n (observed fs) := by
  induction fs with
  | nil => simp [noise,observed,n]
  | cons f fs ih =>
    change n (f.residual++noise fs)=n (shift f.a f.residual++observed fs)
    rw [n_append,n_append,n_shift,ih]

theorem fiber_noise_sum_zero (fs : List Fiber) (h : ∀ f ∈ fs, s f.residual=0) : s (noise fs)=0 := by
  induction fs with
  | nil => simp [noise,s]
  | cons f fs ih =>
    change s (f.residual++noise fs)=0
    rw [s_append,h f (by simp),ih (fun g hg => h g (by simp [hg]))]; simp

theorem fiber_sum (fs : List Fiber) (h : ∀ f ∈ fs, s f.residual=0) : s (observed fs)=s (scored fs) := by
  induction fs with
  | nil => simp [observed,scored,s]
  | cons f fs ih =>
    change s (shift f.a f.residual++observed fs)=s (f.residual.map (fun _ => f.a)++scored fs)
    rw [s_append,s_append,s_shift,s_const,h f (by simp),ih (fun g hg => h g (by simp [hg]))]; simp

-- Exact law of total variance with a common scaling and multiplicities.
theorem fiber_second_moment (fs : List Fiber) (h : ∀ f ∈ fs, s f.residual=0) :
    q (observed fs)=q (scored fs)+q (noise fs) := by
  induction fs with
  | nil => simp [observed,scored,noise,q]
  | cons f fs ih =>
    change q (shift f.a f.residual++observed fs)=q (f.residual.map (fun _ => f.a)++scored fs)+q (f.residual++noise fs)
    rw [q_append,q_append,q_append,q_shift,q_const,h f (by simp),ih (fun g hg => h g (by simp [hg]))]
    grind

theorem fiber_total_variance (fs : List Fiber) (h : ∀ f ∈ fs, s f.residual=0) :
    v (observed fs)=v (scored fs)+v (noise fs) := by
  unfold v
  rw [fiber_second_moment fs h, fiber_sum fs h, fiber_noise_sum_zero fs h, fiber_size_score, fiber_size_noise]
  grind

-- For finite equally weighted samples, these counts represent literal tail
-- probabilities after division by the total number of sample occurrences.
def cnt (xs : List Int) (p : Int → Bool) : Int := (xs.filter p).length
def high (xs : List Int) (a : Int) := cnt xs (fun x => decide (a ≤ x))
def low (xs : List Int) (a : Int) := cnt xs (fun x => decide (x ≤ -a))
def tail (xs : List Int) (a : Int) := cnt xs (fun x => decide (a ≤ x ∨ x ≤ -a))

theorem cnt_cons (x : Int) (xs : List Int) (p : Int → Bool) :
    cnt (x::xs) p = (if p x then 1 else 0)+cnt xs p := by
  cases h : p x <;> simp [cnt,h] <;> omega

theorem high_cons (x : Int) (xs : List Int) (a : Int) :
    high (x::xs) a = (if a≤x then 1 else 0)+high xs a := by
  unfold high; rw [cnt_cons]; simp

theorem low_cons (x : Int) (xs : List Int) (a : Int) :
    low (x::xs) a = (if x≤ -a then 1 else 0)+low xs a := by
  unfold low; rw [cnt_cons]; simp

theorem tail_cons (x : Int) (xs : List Int) (a : Int) :
    tail (x::xs) a = (if a≤x ∨ x≤ -a then 1 else 0)+tail xs a := by
  unfold tail; rw [cnt_cons]; simp

theorem tail_nonneg (xs : List Int) (a : Int) : 0 ≤ tail xs a := by simp [tail,cnt]
theorem high_nonneg (xs : List Int) (a : Int) : 0 ≤ high xs a := by simp [high,cnt]
theorem low_nonneg (xs : List Int) (a : Int) : 0 ≤ low xs a := by simp [low,cnt]

def pp (x : Int) : Int := if 0≤x then x else 0
def nn (x : Int) : Int := if x≤0 then -x else 0
def pos (xs : List Int) : Int := (xs.map pp).sum
def neg (xs : List Int) : Int := (xs.map nn).sum

theorem s_pos_neg (xs : List Int) : s xs=pos xs-neg xs := by
  induction xs with
  | nil => simp [s,pos,neg]
  | cons x xs ih =>
    simp [s,pos,neg,pp,nn] at *
    split <;> split <;> omega

theorem q_abs_bound (xs : List Int) (B : Int) (h : ∀ x∈xs, -B≤x ∧ x≤B) :
    q xs ≤ B*(pos xs+neg xs) := by
  induction xs with
  | nil => simp [q,pos,neg]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hpt : x*x ≤ B*(pp x+nn x) := by
      by_cases hp : 0≤x
      · have hm := Int.mul_le_mul_of_nonneg_right hx.2 hp
        by_cases hn : x≤0
        · have hz : x=0 := by omega
          simp [hz,pp,nn]
        · simp [pp,nn,hp,hn]; grind
      · have hn : x≤0 := by omega
        have hx1 : -x≤B := by omega
        have hx2 : 0≤ -x := by omega
        have hm := Int.mul_le_mul_of_nonneg_right hx1 hx2
        simp [pp,nn,hp,hn]; grind
    change x*x+q xs≤B*(pp x+pos xs+(nn x+neg xs))
    grind

theorem pos_tail_bound (xs : List Int) (a B : Int) (ha : 0≤a) (hB : 0≤B)
    (h : ∀ x∈xs, x≤B) : pos xs≤n xs*a+B*high xs a := by
  induction xs with
  | nil => simp [pos,n,high,cnt]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    rw [high_cons]
    change pp x+pos xs≤((xs.length : Int)+1)*a+B*((if a≤x then 1 else 0)+high xs a)
    change pos xs≤(xs.length : Int)*a+B*high xs a at ht
    have hl : pp x ≤ a+B*(if a≤x then 1 else 0) := by
      unfold pp; split <;> split <;> grind
    grind

theorem neg_tail_bound (xs : List Int) (a B : Int) (ha : 0≤a) (hB : 0≤B)
    (h : ∀ x∈xs, -B≤x) : neg xs≤n xs*a+B*low xs a := by
  induction xs with
  | nil => simp [neg,n,low,cnt]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    rw [low_cons]
    change nn x+neg xs≤((xs.length : Int)+1)*a+B*((if x≤ -a then 1 else 0)+low xs a)
    change neg xs≤(xs.length : Int)*a+B*low xs a at ht
    have hl : nn x ≤ a+B*(if x≤ -a then 1 else 0) := by
      unfold nn; split <;> split <;> grind
    grind

-- A centered bounded score with a large second moment has two escaping
-- tails, not merely a large absolute deviation (new strengthening).
theorem centered_high (xs : List Int) (a B : Int) (ha : 0≤a) (hB : 0≤B)
    (h : ∀ x∈xs, -B≤x ∧ x≤B) (hz : s xs=0) :
    q xs≤2*B*n xs*a+2*B*B*high xs a := by
  have hq := q_abs_bound xs B h
  have hs := s_pos_neg xs
  have ht := pos_tail_bound xs a B ha hB (fun x hx => (h x hx).2)
  have he : pos xs=neg xs := by omega
  have hm := Int.mul_le_mul_of_nonneg_left ht (show 0≤2*B by omega)
  grind

theorem centered_low (xs : List Int) (a B : Int) (ha : 0≤a) (hB : 0≤B)
    (h : ∀ x∈xs, -B≤x ∧ x≤B) (hz : s xs=0) :
    q xs≤2*B*n xs*a+2*B*B*low xs a := by
  have hq := q_abs_bound xs B h
  have hs := s_pos_neg xs
  have ht := neg_tail_bound xs a B ha hB (fun x hx => (h x hx).1)
  have he : pos xs=neg xs := by omega
  have hm := Int.mul_le_mul_of_nonneg_left ht (show 0≤2*B by omega)
  grind

theorem tail_square (xs : List Int) (a : Int) (ha : 0≤a) : tail xs a*a*a ≤ q xs := by
  induction xs with
  | nil => simp [tail,cnt,q]
  | cons x xs ih =>
    rw [tail_cons]
    change ((if a≤x ∨ x≤ -a then 1 else 0)+tail xs a)*a*a≤x*x+q xs
    have hl : (if a≤x ∨ x≤ -a then 1 else 0)*a*a≤x*x := by
      by_cases ht : a≤x ∨ x≤ -a
      · simp [ht]
        rcases ht with hp|hn
        · have hx : 0≤x := by omega
          have h1 := Int.mul_le_mul_of_nonneg_right hp ha
          have h2 := Int.mul_le_mul_of_nonneg_left hp hx
          grind
        · have hp : a≤ -x := by omega
          have hx : 0≤ -x := by omega
          have h1 := Int.mul_le_mul_of_nonneg_right hp ha
          have h2 := Int.mul_le_mul_of_nonneg_left hp hx
          grind
      · simp [ht,sq_nonneg]
    grind

def pscore (ps : List (Int × Int)) : List Int := ps.map Prod.fst
def pnoise (ps : List (Int × Int)) : List Int := ps.map Prod.snd
def pobs (ps : List (Int × Int)) : List Int := ps.map (fun p => p.1+p.2)

theorem pscore_fibers (fs : List Fiber) : pscore (pairs fs)=scored fs := by
  induction fs with
  | nil => simp [pscore,pairs,scored]
  | cons f fs ih =>
    change pscore (f.residual.map (fun r => (f.a,r))++pairs fs)=f.residual.map (fun _ => f.a)++scored fs
    simp [pscore,List.map_map,Function.comp_def] at *
    rw [ih]

theorem pnoise_fibers (fs : List Fiber) : pnoise (pairs fs)=noise fs := by
  induction fs with
  | nil => simp [pnoise,pairs,noise]
  | cons f fs ih =>
    change pnoise (f.residual.map (fun r => (f.a,r))++pairs fs)=f.residual++noise fs
    simp [pnoise,List.map_map,Function.comp_def] at *
    rw [ih]

theorem pobs_fibers (fs : List Fiber) : pobs (pairs fs)=observed fs := by
  induction fs with
  | nil => simp [pobs,pairs,observed]
  | cons f fs ih =>
    change pobs (f.residual.map (fun r => (f.a,r))++pairs fs)=shift f.a f.residual++observed fs
    simp [pobs,shift,List.map_map,Function.comp_def] at *
    rw [ih]

theorem high_transfer (ps : List (Int × Int)) (a : Int) (ha : 0≤a) :
    high (pscore ps) (2*a) ≤ high (pobs ps) a+tail (pnoise ps) a := by
  induction ps with
  | nil => simp [pscore,pobs,pnoise,high,tail,cnt]
  | cons p ps ih =>
    change high (p.1::pscore ps) (2*a)≤high ((p.1+p.2)::pobs ps) a+tail (p.2::pnoise ps) a
    rw [high_cons,high_cons,tail_cons]
    split <;> split <;> split <;> omega

theorem low_transfer (ps : List (Int × Int)) (a : Int) (ha : 0≤a) :
    low (pscore ps) (2*a) ≤ low (pobs ps) a+tail (pnoise ps) a := by
  induction ps with
  | nil => simp [pscore,pobs,pnoise,low,tail,cnt]
  | cons p ps ih =>
    change low (p.1::pscore ps) (2*a)≤low ((p.1+p.2)::pobs ps) a+tail (p.2::pnoise ps) a
    rw [low_cons,low_cons,tail_cons]
    split <;> split <;> split <;> omega

theorem outer_transfer (ps : List (Int × Int)) (a B : Int) (ha : 0≤a)
    (h : ∀ p∈ps, -B≤p.1 ∧ p.1≤B) :
    tail (pobs ps) (B+a) ≤ tail (pnoise ps) a := by
  induction ps with
  | nil => simp [pobs,pnoise,tail,cnt]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    change tail ((p.1+p.2)::pobs ps) (B+a)≤tail (p.2::pnoise ps) a
    rw [tail_cons,tail_cons]
    split <;> split <;> omega

-- One direct, cross-multiplied consequence of the full conditional model.
-- Given centered total and bounded score, the observed positive and negative
-- tails each have lower bound proportional to the second-moment gap, with
-- explicit correction for the conditional noise. No real division is used.
theorem fiber_two_tail (fs : List Fiber) (a B : Int) (ha : 0≤a) (hB : 0≤B)
    (hzero : ∀ f∈fs, s f.residual=0)
    (hcent : s (observed fs)=0)
    (hbound : ∀ x∈scored fs, -B≤x ∧ x≤B) :
    a*a*q (observed fs) ≤
      4*B*n (observed fs)*a*a*a +
      2*B*B*a*a*high (observed fs) a +
      (a*a+2*B*B)*q (noise fs) ∧
    a*a*q (observed fs) ≤
      4*B*n (observed fs)*a*a*a +
      2*B*B*a*a*low (observed fs) a +
      (a*a+2*B*B)*q (noise fs) := by
  have hs : s (scored fs)=0 := by rw [←fiber_sum fs hzero,hcent]
  have hq := fiber_second_moment fs hzero
  have hn := fiber_size_score fs
  have hh := centered_high (scored fs) (2*a) B (by omega) hB hbound hs
  have hl := centered_low (scored fs) (2*a) B (by omega) hB hbound hs
  have ht := tail_square (noise fs) a ha
  have h1 := high_transfer (pairs fs) a ha
  have h2 := low_transfer (pairs fs) a ha
  rw [pscore_fibers,pobs_fibers,pnoise_fibers] at h1 h2
  have hnn : 0≤2*B*B*a*a := by
    have hbb := sq_nonneg B
    have haa := sq_nonneg a
    have hm := Int.mul_nonneg hbb haa
    grind
  have hbb : 0≤2*B*B := by have := sq_nonneg B; grind
  have aux (u v t : Int)
      (hu : q (scored fs) ≤ 2*B*n (scored fs)*(2*a)+2*B*B*u)
      (hv : u ≤ v+t)
      (ht' : t*a*a ≤ q (noise fs)) :
      a*a*q (observed fs) ≤ 4*B*n (observed fs)*a*a*a +
        2*B*B*a*a*v + (a*a+2*B*B)*q (noise fs) := by
    calc
      a*a*q (observed fs) = a*a*q (scored fs)+a*a*q (noise fs) := by rw [hq]; grind
      _ ≤ a*a*(2*B*n (scored fs)*(2*a)+2*B*B*u)+a*a*q (noise fs) :=
        Int.add_le_add_right (Int.mul_le_mul_of_nonneg_left hu (sq_nonneg a)) _
      _ = 4*B*n (observed fs)*a*a*a + 2*B*B*a*a*u + a*a*q (noise fs) := by rw [hn]; grind
      _ ≤ 4*B*n (observed fs)*a*a*a + 2*B*B*a*a*(v+t) + a*a*q (noise fs) :=
        Int.add_le_add_right (Int.add_le_add_left (Int.mul_le_mul_of_nonneg_left hv hnn) _) _
      _ = (4*B*n (observed fs)*a*a*a + 2*B*B*a*a*v + a*a*q (noise fs)) + 2*B*B*(t*a*a) := by grind
      _ ≤ (4*B*n (observed fs)*a*a*a + 2*B*B*a*a*v + a*a*q (noise fs)) + 2*B*B*q (noise fs) :=
        Int.add_le_add_left (Int.mul_le_mul_of_nonneg_left ht' hbb) _
      _ = 4*B*n (observed fs)*a*a*a + 2*B*B*a*a*v + (a*a+2*B*B)*q (noise fs) := by grind
  exact ⟨aux _ _ _ hh h1 ht,aux _ _ _ hl h2 ht⟩

-- The exact support concentration bound for arbitrary finite conditional
-- fibers; q(noise) / N is the mean squared residual in the common units.
theorem fiber_outer_tail (fs : List Fiber) (a B : Int) (ha : 0≤a)
    (h : ∀ p∈pairs fs, -B≤p.1 ∧ p.1≤B) :
    tail (observed fs) (B+a)*a*a ≤ q (noise fs) := by
  have ht := outer_transfer (pairs fs) a B ha h
  rw [pobs_fibers,pnoise_fibers] at ht
  have hsq := tail_square (noise fs) a ha
  have hm := Int.mul_le_mul_of_nonneg_right ht (sq_nonneg a)
  grind

#print axioms product_variance_bound
#print axioms fiber_noise_sum_zero
#print axioms fiber_second_moment
#print axioms fiber_total_variance
#print axioms centered_high
#print axioms centered_low
#print axioms tail_square
#print axioms fiber_two_tail
#print axioms fiber_outer_tail
end PhaseFiber47
