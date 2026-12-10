import Std
set_option linter.unusedSectionVars false

/-! Elementary finite abelian group prime quotient in valuation one.
    No finite group structure theorem, Sylow theorem, or external axiom. -/
namespace Sniper.Agent14.PrimeQuotient

class Laws (G : Type) [Add G] [Zero G] [Neg G] : Prop where
  assoc : forall a b c : G, (a+b)+c=a+(b+c)
  comm : forall a b : G, a+b=b+a
  zero_add : forall a : G, 0+a=a
  neg_add : forall a : G, -a+a=0

section Group
variable {G : Type} [Add G] [Zero G] [Neg G] [Laws G]
@[simp] theorem zero_add (a : G) : 0+a=a := Laws.zero_add a
@[simp] theorem add_zero (a : G) : a+0=a := by rw [Laws.comm,zero_add]
@[simp] theorem neg_add (a : G) : -a+a=0 := Laws.neg_add a
@[simp] theorem add_neg (a : G) : a+ -a=0 := by rw [Laws.comm,neg_add]
theorem assoc (a b c : G) : (a+b)+c=a+(b+c) := Laws.assoc a b c
theorem comm (a b : G) : a+b=b+a := Laws.comm a b
local instance : Std.Associative (fun a b : G => a+b) := ⟨assoc⟩
local instance : Std.Commutative (fun a b : G => a+b) := ⟨comm⟩
theorem cancel_left {a b c : G} (h : a+b=a+c) : b=c := by
  have hh := congrArg (fun x => -a+x) h
  simpa only [← assoc,neg_add,zero_add] using hh
theorem cancel_right {a b c : G} (h : b+a=c+a) : b=c := by
  apply cancel_left (a:=a)
  rwa [comm a b,comm a c]
theorem eq_zero_of_add {a b : G} (h : a+b=a) : b=0 := cancel_left (h.trans (add_zero a).symm)

def mul : Nat -> G -> G
  | 0,_ => 0
  | n+1,x => x+mul n x
@[simp] theorem mul_zero (a : G) : mul 0 a=0 := rfl
@[simp] theorem mul_succ (n : Nat) (a : G) : mul (n+1) a=a+mul n a := rfl
@[simp] theorem mul_one (a : G) : mul 1 a=a := by simp
@[simp] theorem mul_zero_arg (n : Nat) : mul n (0:G)=0 := by induction n <;> simp [*]
theorem mul_add (n : Nat) (a b : G) : mul n (a+b)=mul n a+mul n b := by
  induction n with
  | zero => simp
  | succ n ih => simp only [mul_succ,ih]; ac_rfl
theorem mul_natadd (n m : Nat) (a : G) : mul (n+m) a=mul n a+mul m a := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_add,mul_succ,ih,mul_succ,assoc]
theorem mul_natmul (n m : Nat) (a : G) : mul (n*m) a=mul n (mul m a) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_mul,mul_natadd,ih,mul_succ,comm]

def sum : List G -> G
  | [] => 0
  | a::as => a+sum as
@[simp] theorem sum_nil : sum ([]:List G)=0 := rfl
@[simp] theorem sum_cons (a : G) (as : List G) : sum (a::as)=a+sum as := rfl
theorem sum_perm {L M : List G} (h : L.Perm M) : sum L=sum M := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b L => simp only [sum_cons]; ac_rfl
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

def shift (a : G) (L : List G) := L.map (fun x => a+x)
theorem sum_shift (a : G) (L : List G) : sum (shift a L)=mul L.length a+sum L := by
  induction L with
  | nil => simp [shift]
  | cons x L ih => simp only [shift,List.map_cons,sum_cons,List.length_cons,mul_succ] at *; rw [ih]; ac_rfl

theorem shift_map_comm (a b : G) (L : List G) : shift a (shift b L)=shift b (shift a L) := by
  simp only [shift,List.map_map,Function.comp_def]
  congr 1; funext x; ac_rfl

def orbit (k : Nat) (a : G) : List G := (List.range k).map (fun i => mul i a)

theorem orbit_shift (k : Nat) (a : G) (h : mul k a=0) : (shift a (orbit k a)).Perm (orbit k a) := by
  cases k with
  | zero => simp [orbit,shift]
  | succ k =>
    unfold shift orbit
    rw [List.range_succ,List.map_append,List.map_append]
    simp only [List.map_map,Function.comp_def,List.map_cons,List.map_nil]
    have he : a+mul k a=0 := h
    rw [he]
    have hr : (List.range k ++ [k]).map (fun i => mul i a) = 0 :: (List.range k).map (fun i => a+mul i a) := by
      rw [← List.range_succ,List.range_succ_eq_map]
      simp [List.map_map,Function.comp_def]
    simp only [List.map_append,List.map_cons,List.map_nil] at hr
    rw [hr]
    exact List.perm_append_singleton _ _

def combine (L M : List G) : List G := L.flatMap (fun x => shift x M)
theorem combine_shift_left (a : G) (L M : List G) : shift a (combine L M)=combine (shift a L) M := by
  unfold shift combine
  rw [List.map_flatMap,List.flatMap_map]
  congr 1; funext x
  simp only [shift,List.map_map,Function.comp_def]
  congr 1; funext y; exact (assoc a x y).symm

theorem combine_shift_right (a : G) (L M : List G) : shift a (combine L M)=combine L (shift a M) := by
  unfold combine
  rw [shift, List.map_flatMap]
  congr 1; funext x
  exact shift_map_comm a x M

theorem combine_perm_left {L L' M : List G} (h : L.Perm L') : (combine L M).Perm (combine L' M) :=
  h.flatMap_right _
theorem combine_perm_right {L M M' : List G} (h : M.Perm M') : (combine L M).Perm (combine L M') := by
  induction L with
  | nil => simp [combine]
  | cons x L ih => simp only [combine,List.flatMap_cons] at *; exact (h.map _).append ih

theorem combine_length (L M : List G) : (combine L M).length=L.length*M.length := by
  induction L with
  | nil => simp [combine]
  | cons x L ih =>
    change ((shift x M) ++ combine L M).length=(x::L).length*M.length
    simp [shift,ih,Nat.succ_mul,Nat.add_comm]

def span (k : Nat) : List G -> List G
  | [] => [0]
  | a::as => combine (orbit k a) (span k as)

theorem span_length (k : Nat) (L : List G) : (span k L).length=k^L.length := by
  induction L with
  | nil => simp [span]
  | cons a L ih => rw [span,combine_length,ih,List.length_cons,Nat.pow_succ,Nat.mul_comm]; simp [orbit]

theorem span_shift (k : Nat) (L : List G) (h : forall a, a∈L -> mul k a=0) (a : G) (ha : a∈L) :
    (shift a (span k L)).Perm (span k L) := by
  induction L with
  | nil => simp at ha
  | cons b L ih =>
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · rw [span,combine_shift_left]
      exact combine_perm_left (orbit_shift k a (h a (by simp)))
    · rw [span,combine_shift_right]
      exact combine_perm_right (ih (fun x hx => h x (by simp [hx])) ha)

theorem span_mem (k : Nat) (L C : List G) (h0 : (0:G)∈C) (hadd : forall a b, a∈C -> b∈C -> a+b∈C)
    (hL : forall a, a∈L -> a∈C) : forall x, x∈span k L -> x∈C := by
  have hmul : forall n a, a∈C -> mul n a∈C := by
    intro n a ha
    induction n with
    | zero => exact h0
    | succ n ih => exact hadd a _ ha ih
  induction L with
  | nil => intro x hx; simp [span] at hx; simpa [hx] using h0
  | cons a L ih =>
    intro x hx
    rw [span,combine,List.mem_flatMap] at hx
    obtain ⟨y,hy,hx⟩ := hx
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hy
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
    exact hadd _ _ (hmul i a (hL a (by simp))) (ih (fun z hz => hL z (by simp [hz])) b hb)

section Counting
variable [DecidableEq G]

theorem count_shift (a : G) (L : List G) : (shift a L).count a=L.count 0 := by
  induction L with
  | nil => simp [shift]
  | cons x L ih =>
    simp only [shift,List.map_cons,List.count_cons] at *
    rw [ih]
    have he : a+x=a ↔ x=0 := ⟨eq_zero_of_add,fun h => by simp [h]⟩
    simp [he]

theorem count_nodup (C : List G) (nd : C.Nodup) (x : G) : C.count x=if x∈C then 1 else 0 := by
  induction C with
  | nil => simp
  | cons a C ih =>
    obtain ⟨ha,hC⟩ := List.nodup_cons.mp nd
    rw [List.count_cons,ih hC]
    by_cases h : a=x
    · subst x; simp [ha]
    · simp [h,Ne.symm h]

theorem perm_same_mem {L M : List G} (hL : L.Nodup) (hM : M.Nodup) (he : forall x, x∈L ↔ x∈M) : L.Perm M := by
  rw [List.perm_iff_count]
  intro x; simp [count_nodup L hL,count_nodup M hM,he x]

theorem shift_nodup (a : G) (L : List G) (nd : L.Nodup) : (shift a L).Nodup := by
  rw [shift,List.nodup_iff_pairwise_ne,List.pairwise_map]
  exact (List.nodup_iff_pairwise_ne.mp nd).imp (fun h he => h (cancel_left he))

theorem carrier_shift (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (a : G) : (shift a C).Perm C := by
  apply perm_same_mem (shift_nodup a C nd) nd
  intro x
  constructor
  · intro; exact all x
  · intro; apply List.mem_map.mpr; exact ⟨-a+x,all _,by rw [← assoc,add_neg,zero_add]⟩

theorem annihilator (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (a : G) : mul C.length a=0 := by
  have h := sum_perm (carrier_shift C nd all a)
  rw [sum_shift] at h
  apply cancel_right (a:=sum C)
  rw [h,zero_add]

def copies (C : List G) (c : Nat) : List G := C.flatMap (fun x => List.replicate c x)
theorem copies_length (C : List G) (c : Nat) : (copies C c).length=C.length*c := by
  induction C with
  | nil => simp [copies]
  | cons a C ih =>
    change (List.replicate c a ++ copies C c).length=(a::C).length*c
    simp [ih,Nat.succ_mul,Nat.add_comm]

theorem copies_count (C : List G) (nd : C.Nodup) (c : Nat) (x : G) : (copies C c).count x=if x∈C then c else 0 := by
  induction C with
  | nil => simp [copies]
  | cons a C ih =>
    obtain ⟨ha,hC⟩ := List.nodup_cons.mp nd
    simp only [copies,List.flatMap_cons,List.count_append,List.count_replicate] at *
    rw [ih hC]
    by_cases h : a=x
    · subst x; simp [ha]
    · simp [h,Ne.symm h]

theorem uniform_length (L C : List G) (nd : C.Nodup) (sub : forall x, x∈L -> x∈C)
    (c : Nat) (unif : forall x, x∈C -> L.count x=c) : L.length=C.length*c := by
  have hp : L.Perm (copies C c) := by
    rw [List.perm_iff_count]
    intro x
    rw [copies_count C nd]
    by_cases hx : x∈C
    · simp [hx,unif x hx]
    · simp [hx,List.count_eq_zero.mpr (fun hm => hx (sub x hm))]
  exact hp.length_eq.trans (copies_length C c)

-- If k annihilates an additively closed finite list C containing zero, then
-- |C| divides k^|C|. The coefficient tuples give an exactly uniform multiset.
theorem bounded_exponent_card_divides (C : List G) (nd : C.Nodup) (h0 : (0:G)∈C)
    (hadd : forall a b, a∈C -> b∈C -> a+b∈C) (k : Nat) (hk : forall x, x∈C -> mul k x=0) :
    C.length ∣ k^C.length := by
  have hu : forall x, x∈C -> (span k C).count x=(span k C).count 0 := by
    intro x hx
    have hp := span_shift k C hk x hx
    exact (hp.count_eq x).symm.trans (count_shift x _)
  have he := uniform_length (span k C) C nd (span_mem k C C h0 hadd (fun _ h => h)) ((span k C).count 0) hu
  rw [span_length] at he
  exact ⟨_,he⟩

-- Cardinality of the image of multiplication by k divides the carrier size,
-- by the same uniform-multiset argument (now applied to the actual map).
def image (C : List G) (k : Nat) : List G := C.filter (fun x => decide (x∈C.map (mul k)))
theorem image_mem (C : List G) (all : forall x : G, x∈C) (k : Nat) (x : G) :
    x∈image C k ↔ ∃ a : G, mul k a=x := by
  simp [image,all,List.mem_map]
theorem image_nodup (C : List G) (nd : C.Nodup) (k : Nat) : (image C k).Nodup :=
  List.filter_sublist.nodup nd
theorem image_zero (C : List G) (all : forall x : G, x∈C) (k : Nat) : (0:G)∈image C k :=
  (image_mem C all k 0).mpr ⟨0,mul_zero_arg k⟩
theorem image_add (C : List G) (all : forall x : G, x∈C) (k : Nat) (a b : G)
    (ha : a∈image C k) (hb : b∈image C k) : a+b∈image C k := by
  obtain ⟨x,rfl⟩ := (image_mem C all k a).mp ha
  obtain ⟨y,rfl⟩ := (image_mem C all k b).mp hb
  exact (image_mem C all k _).mpr ⟨x+y,mul_add k x y⟩
theorem image_card_divides (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (k : Nat) :
    (image C k).length ∣ C.length := by
  have hu : forall b, b∈image C k -> (C.map (mul k)).count b=(C.map (mul k)).count 0 := by
    intro b hb
    obtain ⟨a,rfl⟩ := (image_mem C all k b).mp hb
    have hp := (carrier_shift C nd all a).map (mul k)
    have he : (shift a C).map (mul k)=shift (mul k a) (C.map (mul k)) := by
      simp [shift,List.map_map,Function.comp_def,mul_add]
    rw [he] at hp
    exact (hp.count_eq _).symm.trans (count_shift _ _)
  have he := uniform_length (C.map (mul k)) (image C k) (image_nodup C nd k) (fun x hx => by
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    exact (image_mem C all k _).mpr ⟨a,rfl⟩) _ hu
  rw [List.length_map] at he
  exact ⟨_,he⟩

-- Generic list subset length, keeping the duplicate-free hypothesis explicit.
theorem filter_perm_subset (C D : List G) (ndC : C.Nodup) (ndD : D.Nodup)
    (sub : forall x, x∈D -> x∈C) : (C.filter (fun x => decide (x∈D))).Perm D := by
  apply perm_same_mem (List.filter_sublist.nodup ndC) ndD
  intro x; simp [List.mem_filter]
  exact fun h => sub x h

theorem subset_len (C D : List G) (ndC : C.Nodup) (ndD : D.Nodup)
    (sub : forall x, x∈D -> x∈C) : D.length<=C.length := by
  have he := (filter_perm_subset C D ndC ndD sub).length_eq
  have hl := List.length_filter_le (fun x => decide (x∈D)) C
  omega

theorem subset_perm (C D : List G) (ndC : C.Nodup) (ndD : D.Nodup)
    (sub : forall x, x∈D -> x∈C) (he : D.length=C.length) : D.Perm C := by
  have hp := filter_perm_subset C D ndC ndD sub
  have hf := List.Sublist.eq_of_length List.filter_sublist (hp.length_eq.trans he)
  rw [hf] at hp
  exact hp.symm

theorem image_card_gt_one (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (k : Nat) (z : G) (hz : z∈image C k) (hne : z≠0) : 1<(image C k).length := by
  have h := subset_len (image C k) [0,z] (image_nodup C nd k) (by simp [Ne.symm hne]) (by
    intro x hx
    simp at hx
    rcases hx with rfl | rfl
    · exact image_zero C all k
    · exact hz)
  simp at h
  omega

-- Use exactly the elementary primality predicate of the saturated proof.
def Prime (p : Nat) : Prop := 1<p ∧ forall d : Nat, d∣p -> d=1 ∨ d=p

theorem prime_coprime (p k : Nat) (hp : Prime p) (h : ¬p∣k) : Nat.Coprime p k := by
  apply Nat.gcd_eq_one_iff.mpr
  intro d hd hk
  rcases hp.2 d hd with h1 | h2
  · exact h1
  · subst d; exact False.elim (h hk)

-- No Cauchy theorem is assumed: bounded_exponent_card_divides proves
-- existence of a nonzero p-torsion element after applying the cofactor.
theorem cofactor_nonzero (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p k : Nat) (hp : Prime p) (hN : C.length=p*k) (hpk : ¬p∣k) : ∃ a : G, mul k a≠0 := by
  by_cases hn : ∃ a : G, mul k a≠0
  · exact hn
  exfalso
  have hk : forall x, x∈C -> mul k x=0 := by
    intro x hx; by_cases hh : mul k x=0
    · exact hh
    · exact False.elim (hn ⟨x,hh⟩)
  have hd := bounded_exponent_card_divides C nd (all 0) (fun a b _ _ => all (a+b)) k hk
  have hpd : p∣C.length := by rw [hN]; exact Nat.dvd_mul_right p k
  have hdiv := Nat.dvd_trans hpd hd
  have hc := (prime_coprime p k hp hpk).pow_right C.length
  have h1 := hc.eq_one_of_dvd hdiv
  have := hp.1; omega

theorem cofactor_killed (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p k : Nat) (hN : C.length=p*k) (y : G) (hy : y∈image C k) : mul p y=0 := by
  obtain ⟨x,rfl⟩ := (image_mem C all k y).mp hy
  rw [← mul_natmul,← hN]
  exact annihilator C nd all x

theorem cofactor_image_size (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p k : Nat) (hp : Prime p) (hN : C.length=p*k) (hpk : ¬p∣k) : (image C k).length=p := by
  let D := image C k
  have hdiv := image_card_divides C nd all k
  have hpow := bounded_exponent_card_divides D (image_nodup C nd k) (image_zero C all k)
    (image_add C all k) p (cofactor_killed C nd all p k hN)
  have hc : Nat.Coprime D.length k := (prime_coprime p k hp hpk |>.pow_left D.length).coprime_dvd_left hpow
  have hd : D.length∣p := hc.dvd_of_dvd_mul_right (hN ▸ hdiv)
  obtain ⟨x,hx⟩ := cofactor_nonzero C nd all p k hp hN hpk
  have hlarge := image_card_gt_one C nd all k (mul k x) ((image_mem C all k _).mpr ⟨x,rfl⟩) hx
  rcases hp.2 D.length hd with h | h
  · exact False.elim (by change 1<D.length at hlarge; omega)
  · exact h

-- Euclidean algorithm on annihilating integers.
theorem mul_gcd (a b : Nat) (x : G) (ha : mul a x=0) (hb : mul b x=0) : mul (Nat.gcd a b) x=0 := by
  by_cases h : a=0
  · subst a; simpa using hb
  · rw [Nat.gcd_rec]
    have he : mul (b%a) x=0 := by
      have hm := Nat.mod_add_div b a
      have hh := congrArg (fun n => mul n x) hm
      rw [mul_natadd,Nat.mul_comm a (b/a),mul_natmul,ha,mul_zero_arg,add_zero,hb] at hh
      exact hh
    exact mul_gcd (b%a) a x he ha
termination_by a
decreasing_by exact Nat.mod_lt _ (by omega)

theorem prime_order_inj (p : Nat) (hp : Prime p) (z : G) (hz : z≠0) (hkill : mul p z=0)
    (i j : Nat) (hi : i<p) (hj : j<p) (he : mul i z=mul j z) : i=j := by
  have hsmall : forall a b : Nat, a<b -> b<p -> mul a z=mul b z -> False := by
    intro a b hab hbp he
    have he' : mul (b-a) z=0 := by
      have hn : a+(b-a)=b := by omega
      have hh := mul_natadd a (b-a) z
      rw [hn,← he] at hh
      exact eq_zero_of_add hh.symm
    have hnd : ¬p∣b-a := by
      intro hd; have hl := Nat.le_of_dvd (show 0<b-a by omega) hd; omega
    have hc := prime_coprime p (b-a) hp hnd
    have hg := mul_gcd p (b-a) z hkill he'
    rw [hc.gcd_eq_one,mul_one] at hg
    exact hz hg
  by_cases h : i<j
  · exact False.elim (hsmall i j h hj he)
  by_cases h' : j<i
  · exact False.elim (hsmall j i h' hi he.symm)
  omega

theorem prime_orbit_nodup (p : Nat) (hp : Prime p) (z : G) (hz : z≠0) (hkill : mul p z=0) : (orbit p z).Nodup := by
  unfold orbit
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply (List.nodup_iff_pairwise_ne.mp List.nodup_range).imp_of_mem
  intro a b ha hb hne he
  exact hne (prime_order_inj p hp z hz hkill a b (List.mem_range.mp ha) (List.mem_range.mp hb) he)

theorem orbit_mem_image (C : List G) (all : forall x : G, x∈C) (k p : Nat) (z : G)
    (hz : z∈image C k) : forall y, y∈orbit p z -> y∈image C k := by
  have hm : forall n, mul n z∈image C k := by
    intro n
    induction n with
    | zero => exact image_zero C all k
    | succ n ih => exact image_add C all k z _ hz ih
  intro y hy
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hy
  exact hm i

theorem mul_mod (p n : Nat) (z : G) (hz : mul p z=0) : mul (n%p) z=mul n z := by
  have hh := congrArg (fun a => mul a z) (Nat.mod_add_div n p)
  rw [mul_natadd,Nat.mul_comm p (n/p),mul_natmul,hz,mul_zero_arg,add_zero] at hh
  exact hh

-- An onto canonical natural-residue additive projection, for p dividing
-- the carrier order exactly once. Every hypothesis is explicit.
structure Projection (p : Nat) (pi : G -> Nat) : Prop where
  bounded : forall x, pi x<p
  zero : pi 0=0
  add : forall x y, pi (x+y)=(pi x+pi y)%p
  onto : forall i : Nat, i<p -> ∃ x : G, pi x=i

theorem prime_quotient_once (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p k : Nat) (hp : Prime p) (hN : C.length=p*k) (hpk : ¬p∣k) : ∃ pi : G -> Nat, Projection p pi := by
  obtain ⟨a,ha⟩ := cofactor_nonzero C nd all p k hp hN hpk
  let z := mul k a
  have hz : z∈image C k := (image_mem C all k _).mpr ⟨a,rfl⟩
  have hkill := cofactor_killed C nd all p k hN z hz
  have hperm : (orbit p z).Perm (image C k) := by
    apply subset_perm _ _ (image_nodup C nd k) (prime_orbit_nodup p hp z ha hkill) (orbit_mem_image C all k p z hz)
    rw [cofactor_image_size C nd all p k hp hN hpk]
    simp [orbit]
  have hrep : forall x : G, ∃ i : Nat, i<p ∧ mul i z=mul k x := by
    intro x
    have hmem := hperm.symm.subset ((image_mem C all k _).mpr ⟨x,rfl⟩)
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hmem
    exact ⟨i,List.mem_range.mp hi,he⟩
  let pi : G -> Nat := fun x => Classical.choose (hrep x)
  have hpi : forall x, pi x<p ∧ mul (pi x) z=mul k x := fun x => Classical.choose_spec (hrep x)
  have huniq : forall x i, i<p -> mul i z=mul k x -> pi x=i := by
    intro x i hi he
    exact prime_order_inj p hp z ha hkill _ _ (hpi x).1 hi ((hpi x).2.trans he.symm)
  refine ⟨pi,⟨fun x => (hpi x).1,?_,?_,?_⟩⟩
  · apply huniq 0 0 (by have := hp.1; omega)
    simp
  · intro x y
    apply huniq (x+y) ((pi x+pi y)%p) (Nat.mod_lt _ (by have := hp.1; omega))
    rw [mul_mod p _ z hkill,mul_natadd,(hpi x).2,(hpi y).2,mul_add]
  · intro i hi
    have hm : mul i z∈image C k := hperm.subset (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
    obtain ⟨x,hx⟩ := (image_mem C all k _).mp hm
    exact ⟨x,huniq x i hi hx.symm⟩

#print axioms bounded_exponent_card_divides
#print axioms image_card_divides
#print axioms cofactor_nonzero
#print axioms cofactor_image_size
#print axioms prime_quotient_once
end Counting
end Group
end Sniper.Agent14.PrimeQuotient
