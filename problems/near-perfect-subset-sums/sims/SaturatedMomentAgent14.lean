import Std
namespace Sniper.Agent14

-- All lists are indexed by their positions; repeated integer labels are allowed.
def ls {A : Type} (xs : List A) (f : A -> Int) : Int :=
  match xs with | [] => 0 | x::xs => f x + ls xs f
@[simp] theorem ls_nil {A : Type} (f : A -> Int) : ls [] f = 0 := rfl
@[simp] theorem ls_cons {A : Type} (x : A) (xs : List A) (f : A -> Int) : ls (x::xs) f = f x + ls xs f := rfl

theorem ls_congr {A : Type} (xs : List A) (f g : A -> Int)
    (h : forall x, x ∈ xs -> f x = g x) : ls xs f = ls xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [ls_cons,ls_cons,h x (by simp),ih (fun y hy => h y (by simp [hy]))]
theorem ls_append {A : Type} (xs ys : List A) (f : A -> Int) : ls (xs++ys) f = ls xs f + ls ys f := by
  induction xs <;> simp [*,Int.add_assoc]
theorem ls_map {A B : Type} (xs : List A) (f : A -> B) (g : B -> Int) : ls (xs.map f) g = ls xs (fun x => g (f x)) := by
  induction xs <;> simp [*]
theorem ls_add {A : Type} (xs : List A) (f g : A -> Int) : ls xs (fun x => f x+g x) = ls xs f+ls xs g := by
  induction xs <;> simp [*] <;> omega
theorem ls_sub {A : Type} (xs : List A) (f g : A -> Int) : ls xs (fun x => f x-g x) = ls xs f-ls xs g := by
  induction xs <;> simp [*] <;> omega
theorem ls_mul {A : Type} (xs : List A) (f : A -> Int) (a : Int) : ls xs (fun x => a*f x) = a*ls xs f := by
  induction xs <;> simp [*,Int.mul_add]
theorem ls_const {A : Type} (xs : List A) (a : Int) : ls xs (fun _ => a) = (xs.length : Int)*a := by
  induction xs <;> simp [*,Int.add_mul] <;> omega
theorem ls_dvd {A : Type} (xs : List A) (f : A -> Int) (c : Int)
    (h : forall x, x ∈ xs -> c ∣ f x) : c ∣ ls xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => exact Int.dvd_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))
theorem ls_perm {A : Type} {xs ys : List A} (h : xs.Perm ys) (f : A -> Int) : ls xs f = ls ys f := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y xs => simp only [ls_cons]; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- Complete list of all positional sublists, and its fixed-cardinality slice.
def subs {A : Type} : List A -> List (List A)
  | [] => [[]]
  | x::xs => subs xs ++ (subs xs).map (x::·)
def choices {A : Type} : List A -> Nat -> List (List A)
  | _,0 => [[]]
  | [],_+1 => []
  | x::xs,k+1 => choices xs (k+1) ++ (choices xs k).map (x::·)

theorem subs_len {A : Type} (xs : List A) (s : List A) (h : s ∈ subs xs) : s.length <= xs.length := by
  induction xs generalizing s with
  | nil => simp [subs] at h; simp [h]
  | cons x xs ih =>
    simp only [subs,List.mem_append,List.mem_map] at h
    rcases h with h | ⟨t,ht,rfl⟩
    · have := ih s h; simp; omega
    · have := ih t ht; simp; omega

-- Exactly Pascal's binomial coefficients, including the zero-outside-range convention.
def choose : Nat -> Nat -> Int
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n (k+1) + choose n k
@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

def weight (m k d : Nat) : Int := if d<=k then choose (m-d) (k-d) else 0

theorem weight_exclude (m k d : Nat) (h : d<=m) :
    weight (m+1) (k+1) d = weight m (k+1) d + weight m k d := by
  unfold weight
  by_cases hk : d<=k
  · have hks : d<=k+1 := by omega
    simp only [if_pos hk,if_pos hks]
    have hm : m+1-d = m-d+1 := by omega
    have hkk : k+1-d = k-d+1 := by omega
    rw [hm,hkk,choose]
  · by_cases hks : d<=k+1
    · have he : d=k+1 := by omega
      subst d
      simp [hk]
    · simp [hk,hks]

theorem weight_include (m k d : Nat) :
    weight (m+1) (k+1) (d+1) = weight m k d := by
  unfold weight
  simp

theorem weight_zero {A : Type} (xs : List A) (f : List A -> Int) :
    ls (subs xs) (fun s => weight xs.length 0 s.length * f s) = f [] := by
  induction xs with
  | nil => simp [subs,weight]
  | cons x xs ih =>
    rw [subs,ls_append,ls_map]
    have hz : ls (subs xs) (fun s => weight (x::xs).length 0 (x::s).length * f (x::s)) = 0 := by
      calc
        _ = ls (subs xs) (fun _ => 0) := by apply ls_congr; intro s hs; simp [weight]
        _ = 0 := by simp [ls_const]
    rw [hz,Int.add_zero,← ih]
    apply ls_congr
    intro s hs
    cases s <;> simp [weight]

-- Every selected support is contained in exactly choose(m-d,k-d) k-sublists.
-- This double-counts by positions, not by distinct numerical labels.
theorem completion {A : Type} (xs : List A) (k : Nat) (f : List A -> Int) :
    ls (choices xs k) (fun s => ls (subs s) f) =
      ls (subs xs) (fun s => weight xs.length k s.length * f s) := by
  induction xs generalizing k f with
  | nil => cases k <;> simp [choices,subs,weight,choose]
  | cons x xs ih =>
    cases k with
    | zero =>
      change ls (choices (x::xs) 0) (fun s => ls (subs s) f) = _
      rw [weight_zero]
      simp [choices,subs]
    | succ k =>
      simp only [choices,ls_append,ls_map,subs,List.length_cons]
      rw [ls_add,ih,ih,ih]
      have he : ls (subs xs) (fun s => weight (xs.length+1) (k+1) s.length*f s) =
          ls (subs xs) (fun s => weight xs.length (k+1) s.length*f s) +
          ls (subs xs) (fun s => weight xs.length k s.length*f s) := by
        rw [← ls_add]
        apply ls_congr
        intro s hs
        rw [weight_exclude _ _ _ (subs_len xs s hs),Int.add_mul]
      have hi : ls (subs xs) (fun s => weight (xs.length+1) (k+1) (s.length+1)*f (x::s)) =
          ls (subs xs) (fun s => weight xs.length k s.length*f (x::s)) := by
        apply ls_congr
        intro s hs
        rw [weight_include]
      rw [he,hi]
      omega

-- Discrete mixed difference. No division, analytic expansion or field is used.
def mix (xs : List Int) (f : Int -> Int) (z : Int) : Int :=
  match xs with
  | [] => f z
  | x::xs => mix xs f (z+x) - mix xs f z

theorem mix_const (xs : List Int) (a z : Int) (h : xs ≠ []) : mix xs (fun _ => a) z = 0 := by
  induction xs generalizing z with
  | nil => contradiction
  | cons x xs ih =>
    cases xs with
    | nil => simp [mix]
    | cons y ys =>
      rw [mix,ih (z+x) (by simp),ih z (by simp)]
      simp

theorem mix_fun (xs : List Int) (f g : Int -> Int) (z : Int) (h : forall z, f z=g z) : mix xs f z = mix xs g z := by
  induction xs generalizing z <;> simp [mix,h, *]

def deletions : List Int -> List (Int × List Int)
  | [] => []
  | x::xs => (x,xs)::(deletions xs).map (fun (y,ys) => (y,x::ys))
def delsum (xs : List Int) (f : Int -> Int) (z : Int) : Int :=
  ls (deletions xs) (fun (x,ys) => x*mix ys f z)

theorem del_cons (x : Int) (xs : List Int) (f : Int -> Int) (z : Int) :
    delsum (x::xs) f z = x*mix xs f z + delsum xs f (z+x)-delsum xs f z := by
  unfold delsum
  simp only [deletions,ls_cons,ls_map,mix]
  have he : ls (deletions xs) (fun a => a.1 * (mix a.2 f (z+x)-mix a.2 f z)) =
      ls (deletions xs) (fun a => a.1 * mix a.2 f (z+x)-a.1*mix a.2 f z) := by
    apply ls_congr; intro a ha; exact Int.mul_sub _ _ _
  rw [he,ls_sub]
  omega

theorem mix_linear (xs : List Int) (f : Int -> Int) (z : Int) :
    mix xs (fun t => t*f t) z = (z+xs.sum)*mix xs f z+delsum xs f z := by
  induction xs generalizing z with
  | nil => simp [mix,delsum,deletions]
  | cons x xs ih =>
    simp only [mix,ih,List.sum_cons,del_cons]
    grind

theorem deletions_length (xs : List Int) : (deletions xs).length=xs.length := by
  induction xs <;> simp [deletions, *]
theorem deletion_shape (xs : List Int) (a : Int × List Int) (h : a ∈ deletions xs) :
    a.2.length+1=xs.length ∧ a.1*a.2.prod=xs.prod := by
  induction xs generalizing a with
  | nil => simp [deletions] at h
  | cons x xs ih =>
    simp only [deletions,List.mem_cons,List.mem_map] at h
    rcases h with h | ⟨b,hb,rfl⟩
    · subst a; simp
    · have := ih b hb
      simp only [List.length_cons,List.prod_cons] at *
      constructor
      · omega
      · grind

def fact : Nat -> Int | 0 => 1 | n+1 => (n+1 : Nat)*fact n

theorem mix_pow_top (d : Nat) (xs : List Int) (z : Int) (h : d<=xs.length) :
    mix xs (fun t => t^d) z = if xs.length=d then fact d*xs.prod else 0 := by
  induction d generalizing xs z with
  | zero =>
    cases xs with
    | nil => simp [mix,fact]
    | cons x xs =>
      rw [mix_fun _ _ (fun _ => 1) _ (by intro t; simp),mix_const _ _ _ (by simp)]
      simp
  | succ d ih =>
    have hfun : forall t : Int, t^(d+1)=t*t^d := by intro t; rw [Int.pow_succ,Int.mul_comm]
    rw [mix_fun _ _ _ _ hfun,mix_linear,ih xs z (by omega)]
    have hne : xs.length ≠ d := by omega
    simp only [hne,if_false,Int.mul_zero,Int.zero_add]
    unfold delsum
    by_cases he : xs.length=d+1
    · have hd : ls (deletions xs) (fun a => a.1*mix a.2 (fun t => t^d) z) =
          ls (deletions xs) (fun _ => fact d*xs.prod) := by
        apply ls_congr
        intro a ha
        have hs := deletion_shape xs a ha
        have hn : a.2.length=d := by omega
        rw [ih a.2 z (by omega),if_pos hn]
        grind
      rw [hd,ls_const,deletions_length,if_pos he,he,fact]
      grind
    · have hd : ls (deletions xs) (fun a => a.1*mix a.2 (fun t => t^d) z) =
          ls (deletions xs) (fun _ => 0) := by
        apply ls_congr
        intro a ha
        have hs := (deletion_shape xs a ha).1
        rw [ih a.2 z (by omega),if_neg (by omega),Int.mul_zero]
      rw [hd,ls_const,Int.mul_zero,if_neg he]

theorem mobius_sum (xs : List Int) (f : Int -> Int) (z : Int) :
    ls (subs xs) (fun s => mix s f z) = f (z+xs.sum) := by
  induction xs generalizing z with
  | nil => simp [subs,mix]
  | cons x xs ih =>
    simp only [subs,ls_append,ls_map,mix,List.sum_cons]
    rw [ls_sub,ih,ih]
    have he : z+x+xs.sum=z+(x+xs.sum) := by omega
    rw [he]
    omega

def moment (xs : List Int) (k d : Nat) : Int := ls (choices xs k) (fun s => s.sum^d)

theorem moment_support (xs : List Int) (k d : Nat) :
    moment xs k d = ls (subs xs) (fun s => weight xs.length k s.length * mix s (fun t => t^d) 0) := by
  unfold moment
  rw [← completion]
  apply ls_congr
  intro s hs
  rw [mobius_sum,Int.zero_add]

-- The sum of products over the positional subsets, independently of labels.
def elem (xs : List Int) (d : Nat) : Int := ls (choices xs d) List.prod

theorem ls_subs_slice {A : Type} (xs : List A) (d : Nat) (f : List A -> Int) :
    ls (subs xs) (fun s => if s.length=d then f s else 0) = ls (choices xs d) f := by
  induction xs generalizing d f with
  | nil => cases d <;> simp [subs,choices]
  | cons x xs ih =>
    simp only [subs,ls_append,ls_map,List.length_cons]
    cases d with
    | zero =>
      have hz : ls (subs xs) (fun s => if s.length+1=0 then f (x::s) else 0) = 0 := by
        simp [ls_const]
      rw [ih 0 f,hz]
      simp [choices]
    | succ d =>
      simp only [Nat.succ.injEq]
      rw [ih (d+1) f,ih d (fun s => f (x::s))]
      simp only [choices,ls_append,ls_map]

theorem elem_rec (x : Int) (xs : List Int) (d : Nat) :
    elem (x::xs) (d+1) = elem xs (d+1) + x*elem xs d := by
  simp only [elem,choices,ls_append,ls_map,List.prod_cons,ls_mul]
@[simp] theorem elem_zero (xs : List Int) : elem xs 0=1 := by simp [elem,choices]

theorem elem_empty (d : Nat) : elem [] (d+1)=0 := by simp [elem,choices]

-- If all lower completion coefficients vanish modulo c, the first possible
-- indexed moment is the elementary symmetric coefficient with exact scale.
theorem moment_top_congr (xs : List Int) (k d : Nat) (c : Int)
    (h : forall i : Nat, i<d -> i<=k -> c ∣ choose (xs.length-i) (k-i)) :
    c ∣ moment xs k d - (fact d*weight xs.length k d*elem xs d) := by
  rw [moment_support]
  have he : fact d*weight xs.length k d*elem xs d =
      ls (subs xs) (fun s => if s.length=d then fact d*weight xs.length k d*s.prod else 0) := by
    rw [ls_subs_slice,ls_mul,elem]
  rw [he,← ls_sub]
  apply ls_dvd
  intro s hs
  by_cases hlt : s.length<d
  · have hn : s.length≠d := by omega
    rw [if_neg hn,Int.sub_zero]
    by_cases hk : s.length<=k
    · have hp := h s.length hlt hk
      unfold weight
      rw [if_pos hk]
      exact Int.dvd_mul_of_dvd_left hp
    · simp [weight,hk]
  · have hd : d<=s.length := by omega
    rw [mix_pow_top d s 0 hd]
    by_cases he : s.length=d
    · simp only [he,if_true]
      have hh : weight xs.length k d*(fact d*s.prod)=fact d*weight xs.length k d*s.prod := by grind
      rw [hh,Int.sub_self]
      simp
    · simp [he]

-- Same completion formula for an arbitrary test function, using no
-- division or assumptions on projected labels.
def testMoment (xs : List Int) (k : Nat) (f : Int -> Int) : Int := ls (choices xs k) (fun s => f s.sum)

theorem testMoment_support (xs : List Int) (k : Nat) (f : Int -> Int) :
    testMoment xs k f = ls (subs xs) (fun s => weight xs.length k s.length * mix s f 0) := by
  unfold testMoment
  rw [← completion]
  apply ls_congr
  intro s hs
  rw [mobius_sum,Int.zero_add]

theorem mix_affine (xs : List Int) (f : Int -> Int) (a b z : Int) :
    mix xs (fun t => f (a+b*t)) z = mix (xs.map (fun x => b*x)) f (a+b*z) := by
  induction xs generalizing z with
  | nil => rfl
  | cons x xs ih =>
    simp only [mix,List.map_cons,ih,Int.mul_add,Int.add_assoc]

theorem prod_scale (xs : List Int) (b : Int) : (xs.map (fun x => b*x)).prod = b^xs.length*xs.prod := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.prod_cons,List.length_cons,Int.pow_succ,ih]; grind

theorem mix_affine_top (xs : List Int) (d : Nat) (a b : Int) (h : d<=xs.length) :
    mix xs (fun t => (a+b*t)^d) 0 = b^d * mix xs (fun t => t^d) 0 := by
  rw [mix_affine xs (fun t => t^d) a b 0,mix_pow_top _ _ _ (by simpa using h),mix_pow_top _ _ _ h]
  simp only [List.length_map,prod_scale]
  by_cases he : xs.length=d
  · simp only [he,if_true]
    grind
  · simp [he]

-- The first nonzero moment transforms homogeneously under every affine map.
theorem affine_moment_congr (xs : List Int) (k d : Nat) (a b c : Int)
    (h : forall i : Nat, i<d -> i<=k -> c ∣ choose (xs.length-i) (k-i)) :
    c ∣ testMoment xs k (fun t => (a+b*t)^d) - b^d*moment xs k d := by
  rw [testMoment_support,moment_support,← ls_mul,← ls_sub]
  apply ls_dvd
  intro s hs
  by_cases hlt : s.length<d
  · by_cases hk : s.length<=k
    · have hp := h s.length hlt hk
      simp only [weight,if_pos hk]
      have h1 : c ∣ choose (xs.length-s.length) (k-s.length)*mix s (fun t => (a+b*t)^d) 0 := Int.dvd_mul_of_dvd_left hp
      have h2 : c ∣ choose (xs.length-s.length) (k-s.length)*mix s (fun t => t^d) 0 := Int.dvd_mul_of_dvd_left hp
      exact Int.dvd_sub h1 (Int.dvd_mul_of_dvd_right h2)
    · simp [weight,hk]
  · rw [mix_affine_top _ _ _ _ (by omega)]
    have he : weight xs.length k s.length*(b^d*mix s (fun t => t^d) 0) =
        b^d*(weight xs.length k s.length*mix s (fun t => t^d) 0) := by grind
    rw [he,Int.sub_self]
    simp

-- A congruence modulo any integer is preserved by nonnegative powers.
theorem pow_congr_dvd (c x y : Int) (d : Nat) (h : c ∣ x-y) : c ∣ x^d-y^d := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Int.pow_succ,Int.pow_succ]
    have he : x^d*x-y^d*y = (x^d-y^d)*x+y^d*(x-y) := by grind
    rw [he]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_left ih) (Int.dvd_mul_of_dvd_right h)

theorem mod_pow_diff (c x : Int) (d : Nat) : c ∣ x^d-(x%c)^d := by
  apply pow_congr_dvd
  rw [Int.dvd_iff_emod_eq_zero,← Int.emod_eq_emod_iff_emod_sub_eq_zero,Int.emod_emod]

-- The modular affine-permutation hypothesis means precisely that the two
-- indexed residue multisets agree, even when the projected values repeat.
theorem perm_moment_congr (xs : List Int) (k d : Nat) (a b c : Int)
    (hp : ((choices xs k).map (fun s => s.sum%c)).Perm
      ((choices xs k).map (fun s => (a+b*s.sum)%c))) :
    c ∣ moment xs k d-testMoment xs k (fun t => (a+b*t)^d) := by
  have he := ls_perm hp (fun x => x^d)
  rw [ls_map,ls_map] at he
  have h1 : c ∣ ls (choices xs k) (fun s => s.sum^d-(s.sum%c)^d) := by
    apply ls_dvd; intro s hs; exact mod_pow_diff c s.sum d
  have h2 : c ∣ ls (choices xs k) (fun s => (a+b*s.sum)^d-((a+b*s.sum)%c)^d) := by
    apply ls_dvd; intro s hs; exact mod_pow_diff c (a+b*s.sum) d
  rw [ls_sub] at h1 h2
  have hh := Int.dvd_sub h1 h2
  unfold moment testMoment
  rw [he] at hh
  have hv : (ls (choices xs k) (fun s => s.sum^d)-ls (choices xs k) (fun s => ((a+b*s.sum)%c)^d)) -
      (ls (choices xs k) (fun s => (a+b*s.sum)^d)-ls (choices xs k) (fun s => ((a+b*s.sum)%c)^d)) =
      ls (choices xs k) (fun s => s.sum^d)-ls (choices xs k) (fun s => (a+b*s.sum)^d) := by omega
  rw [hv] at hh
  exact hh

-- Main unbounded kernel theorem. All lower binomial coefficients are
-- divisible by c. Affine invariance forces a congruence on the jth elementary
-- symmetric coefficient of the omitted-index list.
theorem conditional_obstruction (xs : List Int) (k j : Nat) (a b c : Int)
    (hc : forall i : Nat, i<j -> i<=k -> c ∣ choose (xs.length-i) (k-i))
    (hp : ((choices xs k).map (fun s => s.sum%c)).Perm
      ((choices xs k).map (fun s => (a+b*s.sum)%c))) :
    c ∣ (1-b^j)*(fact j*weight xs.length k j*elem xs j) := by
  have h1 := perm_moment_congr xs k j a b c hp
  have h2 := affine_moment_congr xs k j a b c hc
  have h3 := moment_top_congr xs k j c hc
  have hh := Int.dvd_add h1 h2
  have h4 : c ∣ (1-b^j)*(moment xs k j-fact j*weight xs.length k j*elem xs j) := Int.dvd_mul_of_dvd_right h3
  have hv : moment xs k j-testMoment xs k (fun t => (a+b*t)^j) +
      (testMoment xs k (fun t => (a+b*t)^j)-b^j*moment xs k j) = (1-b^j)*moment xs k j := by grind
  rw [hv] at hh
  have hx := Int.dvd_sub hh h4
  have hy : (1-b^j)*moment xs k j -
      (1-b^j)*(moment xs k j-fact j*weight xs.length k j*elem xs j) =
      (1-b^j)*(fact j*weight xs.length k j*elem xs j) := by grind
  rw [hy] at hx
  exact hx

-- A Bezout certificate discharges cancellation modulo any prime power,
-- without adding a field axiom or assuming the coefficient invertible.
theorem cancel_unit (c u v A B : Int) (hunit : A*u+B*c=1) (h : c ∣ u*v) : c ∣ v := by
  have h1 : c ∣ A*(u*v) := Int.dvd_mul_of_dvd_right h
  have h2 : c ∣ (B*c)*v := Int.dvd_mul_of_dvd_left (Int.dvd_mul_left B c)
  have hh := Int.dvd_add h1 h2
  have he : A*(u*v)+(B*c)*v=v := by grind
  rw [he] at hh
  exact hh

-- Nonresonant first-moment root certificate, with explicit coefficient
-- invertibility encoded by Bezout. This is the exact algebraic bridge used
-- by the finite noncentral sieve, independent of prime testing.
theorem conditional_root (xs : List Int) (k j : Nat) (a b c A B : Int)
    (hc : forall i : Nat, i<j -> i<=k -> c ∣ choose (xs.length-i) (k-i))
    (hp : ((choices xs k).map (fun s => s.sum%c)).Perm
      ((choices xs k).map (fun s => (a+b*s.sum)%c)))
    (hu : A*((1-b^j)*fact j*weight xs.length k j)+B*c=1) : c ∣ elem xs j := by
  apply cancel_unit c ((1-b^j)*fact j*weight xs.length k j) (elem xs j) A B hu
  have h := conditional_obstruction xs k j a b c hc hp
  have he : (1-b^j)*(fact j*weight xs.length k j*elem xs j) =
      ((1-b^j)*fact j*weight xs.length k j)*elem xs j := by grind
  rw [he] at h
  exact h

-- Polynomial built from the full list and evaluated at the deleted label.
def evalTrunc (xs : List Int) (x : Int) : Nat -> Int
  | 0 => 1
  | k+1 => x*evalTrunc xs x k+(-1 : Int)^(k+1)*elem xs (k+1)

theorem delete_eval (x : Int) (xs : List Int) (j : Nat) :
    evalTrunc (x::xs) x j = (-1 : Int)^j*elem xs j := by
  induction j with
  | zero => simp [evalTrunc]
  | succ j ih => simp only [evalTrunc,ih,elem_rec,Int.pow_succ]; grind

theorem conditional_polynomial_root (xs : List Int) (x : Int) (k j : Nat) (a b c A B : Int)
    (hc : forall i : Nat, i<j -> i<=k -> c ∣ choose (xs.length-i) (k-i))
    (hp : ((choices xs k).map (fun s => s.sum%c)).Perm
      ((choices xs k).map (fun s => (a+b*s.sum)%c)))
    (hu : A*((1-b^j)*fact j*weight xs.length k j)+B*c=1) : c ∣ evalTrunc (x::xs) x j := by
  rw [delete_eval]
  exact Int.dvd_mul_of_dvd_right (conditional_root xs k j a b c A B hc hp hu)

#print axioms completion
#print axioms mix_pow_top
#print axioms moment_top_congr
#print axioms affine_moment_congr
#print axioms conditional_obstruction
#print axioms conditional_polynomial_root
end Sniper.Agent14
