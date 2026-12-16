import LPP57Core
open Lean.Grind
namespace LPP57
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {K : Type} [Field K] [DecidableEq K]

-- Tensor polynomial representation over a finite field, independently of
-- the adaptive construction.  q is the field cardinality.
theorem sm_append {A : Type} (xs ys : List A) (f : A → K) :
    sm (xs++ys) f = sm xs f + sm ys f := by
  induction xs with
  | nil => simp only [List.nil_append,sm_nil]; grind
  | cons a xs ih => simp only [List.cons_append,sm_cons,ih]; grind

theorem sm_map {A B : Type} (xs : List A) (f : A → B) (g : B → K) :
    sm (xs.map f) g = sm xs (g ∘ f) := by simp [sm,List.map_map]

theorem sm_one {A : Type} (xs : List A) : sm xs (fun _ => (1:K)) = (OfNat.ofNat xs.length : K) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sm_cons,ih,List.length_cons]
    rw [Semiring.ofNat_succ xs.length]
    exact Semiring.add_comm _ _

theorem sm_deltaA {A : Type} [DecidableEq A] (E : List A) (a : A) (f : A → K)
    (hn : E.Nodup) (hm : a ∈ E) : sm E (fun x => if x = a then f x else 0) = f a := by
  induction E with
  | nil => simp at hm
  | cons b E ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.mem_cons] at hm
    rw [sm_cons]
    by_cases h : b = a
    · subst b
      have hz : sm E (fun x => if x=a then f x else 0) = 0 := by
        apply Eq.trans (sm_congr E _ (fun _=>0) _) (sm_zero E)
        intro x hx
        have hx' : x ≠ a := fun hh => hn.1 (hh ▸ hx)
        simp [hx']
      simp only [ite_eq_left rfl,hz]; grind
    · have ha : a ∈ E := hm.resolve_left (Ne.symm h)
      simp only [ite_eq_right h,ih hn.2 ha]; grind

theorem sum_translation_card_zero (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) :
    (OfNat.ofNat E.length : K) = 0 := by
  have h := perm_sum E (perm_translate E hn he (1:K))
  rw [sm_add,sm_one] at h
  change (OfNat.ofNat E.length : K) + sm E id = sm E id at h
  have hh : (OfNat.ofNat E.length : K) + sm E id = 0 + sm E id := h.trans (by rw [Semiring.add_comm,Semiring.add_zero])
  have hh2 := congrArg (fun x : K => x - sm E id) hh
  grind

theorem pow_zero_pos (n : Nat) (hn : n>0) : (0:K)^n=0 := by
  cases n with
  | zero => omega
  | succ n => rw [Semiring.pow_succ]; grind

theorem pow_one_all (n : Nat) : (1:K)^n=1 := by
  induction n with
  | zero => exact Semiring.pow_zero _
  | succ n ih => rw [Semiring.pow_succ,ih]; grind

theorem geom (z : K) (n : Nat) :
    (z-1) * sm (List.range n) (fun k => z^k) = z^n-1 := by
  induction n with
  | zero => simp only [List.range_zero,sm_nil,Semiring.pow_zero]; grind
  | succ n ih =>
    rw [List.range_succ,sm_append,sm_cons,sm_nil,Semiring.pow_succ]
    grind

def lag (q : Nat) (a : K) (k : Nat) : K :=
    if k=0 then 1-a^(q-1) else -a^(q-1-k)

theorem lag_high (q : Nat) (hq : q>3) (a : K) : lag q a (q-1) = -(1:K) := by
  have h : q-1≠0 := by omega
  simp [lag,h,Semiring.pow_zero]

theorem lag_top (q : Nat) (hq : q>3) (a : K) : lag q a (q-2) = -a := by
  have h : q-2≠0 := by omega
  have h' : q-1-(q-2)=1 := by omega
  simp [lag,h,h',Semiring.pow_one]

theorem lag_eval (q : Nat) (hq : q>3) (hc : (OfNat.ofNat q : K)=0)
    (hp : ∀ a : K, a ≠ 0 → a^(q-1)=1) (a x : K) :
    sm (List.range q) (fun k => lag q a k * x^k) = if x=a then 1 else 0 := by
  by_cases ha : a=0
  · subst a
    have H : sm (List.range q) (fun k => lag q (0:K) k * x^k) = 1-x^(q-1) := by
      calc
        _ = sm (List.range q) (fun k => (if k=0 then 1 else 0)-(if k=q-1 then x^k else 0)) := by
          apply sm_congr
          intro k hk
          have hk' := List.mem_range.mp hk
          by_cases h0 : k=0
          · subst k
            have hq' : q-1>0 := by omega
            have hq'' : 0≠q-1 := by omega
            simp [lag,hq'',pow_zero_pos _ hq',Semiring.pow_zero]; grind
          · by_cases h1 : k=q-1
            · subst k; rw [lag_high q hq]; simp [h0]; grind
            · have hq' : q-1-k>0 := by omega
              simp [lag,h0,h1,pow_zero_pos _ hq']; grind
        _ = _ := by
          rw [sm_sub,sm_deltaA (List.range q) 0 (fun _=>1) List.nodup_range (List.mem_range.mpr (by omega)),
            sm_deltaA (List.range q) (q-1) (fun k=>x^k) List.nodup_range (List.mem_range.mpr (by omega))]
    rw [H]
    by_cases hx : x=0
    · subst x; simp [pow_zero_pos (q-1) (by omega : q-1>0)]; grind
    · simp [hx,hp x hx]; grind
  · let z := x*a⁻¹
    have H : sm (List.range q) (fun k => lag q a k * x^k) = 1-sm (List.range q) (fun k => z^k) := by
      calc
        _ = sm (List.range q) (fun k => (if k=0 then 1 else 0)-z^k) := by
          apply sm_congr
          intro k hk
          have hk' := List.mem_range.mp hk
          by_cases h0 : k=0
          · subst k; simp [lag,hp a ha,Semiring.pow_zero]; grind
          · have hq' : q-1-k+k=q-1 := by omega
            have hp' : a^(q-1-k)*a^k=1 := by rw [← Semiring.pow_add,hq',hp a ha]
            have hinv := Field.eq_inv_of_mul_eq_one hp'
            simp only [lag,ite_eq_right h0,hinv,Field.inv_pow,z,CommSemiring.mul_pow]; grind
        _ = _ := by rw [sm_sub,sm_deltaA (List.range q) 0 (fun _=>1) List.nodup_range (List.mem_range.mpr (by omega))]
    rw [H]
    have heq : z=1 ↔ x=a := by
      have h := Field.mul_inv_cancel ha
      constructor
      · intro hz
        have hz' : x*a⁻¹=1 := hz
        have hmul := congrArg (fun u : K => u*a) hz'
        grind
      · intro hx; subst x; exact h
    by_cases hx : x=a
    · have hz := heq.mpr hx
      simp only [hx,hz,pow_one_all,sm_one,List.length_range,hc]
      grind
    · have hz : z≠1 := fun hh => hx (heq.mp hh)
      have hpz : z^q=z := by
        have hq' : q=(q-1)+1 := by omega
        conv => lhs; rw [hq',Semiring.pow_succ]
        by_cases h : z=0
        · rw [h]; grind
        · rw [hp z h]; grind
      have hg := geom z q
      rw [hpz] at hg
      have hprod : (z-1)*(sm (List.range q) (fun k => z^k)-1)=0 := by grind
      have hz' : z-1≠0 := by grind
      have H' := (Field.of_mul_eq_zero hprod).resolve_left hz'
      simp [hx]; grind

theorem lag_dual (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q : Nat) (hq : q > 3)
    (hp : ∀ a : K, a ≠ 0 → a^(q-1)=1)
    (hs : ∀ e : Nat, e < 2*(q-1) → sm E (fun a => a^e) = if e=q-1 then -1 else 0)
    (j k : Nat) (hj : j<q) (hk : k<q) :
    sm E (fun a => lag q a k * a^j) = if j=k then 1 else 0 := by
  by_cases hk0 : k=0
  · subst k
    calc
      _ = sm E (fun a => if a=0 then a^j else 0) := by
        apply sm_congr
        intro a ha
        by_cases ha0 : a=0
        · subst a; simp [lag,pow_zero_pos (q-1) (by omega : q-1>0)]; grind
        · simp [lag,ha0,hp a ha0]; grind
      _ = (0:K)^j := sm_delta E 0 _ hn (he 0)
      _ = _ := by
        by_cases hj0 : j=0
        · simp [hj0,Semiring.pow_zero]
        · simp [hj0,pow_zero_pos j (by omega : j>0)]
  · have hb : q-1-k+j < 2*(q-1) := by omega
    have heq : q-1-k+j=q-1 ↔ j=k := by omega
    calc
      _ = sm E (fun a => (-1:K)*a^(q-1-k+j)) := by
        apply sm_congr
        intro a ha
        simp [lag,hk0,Semiring.pow_add]; grind
      _ = _ := by
        rw [sm_mul,hs _ hb]
        by_cases h : j=k
        · rw [if_pos h,if_pos (heq.mpr h)]; grind
        · rw [if_neg h,if_neg (fun h' => h (heq.mp h'))]; grind

-- A tensor is indexed by a list of exponents in [0,q), of fixed length.
def coeff (E : List K) (q : Nat) : List Nat → (List K → K) → K
  | [], F => F []
  | k::ks, F => sm E (fun a => lag q a k * coeff E q ks (fun xs => F (a::xs)))

def polyEval (q : Nat) : List K → (List Nat → K) → K
  | [], C => C []
  | a::xs, C => sm (List.range q) (fun k => a^k * polyEval q xs (fun ks => C (k::ks)))

def Reduced (q : Nat) (ks : List Nat) : Prop := ∀ k ∈ ks, k < q

def ExactDegree (q n d : Nat) (C : List Nat → K) : Prop :=
    (∀ ks, ks.length=n → Reduced q ks → d<ks.sum → C ks=0) ∧
    (∃ ks, ks.length=n ∧ Reduced q ks ∧ ks.sum=d ∧ C ks ≠ 0)

theorem coeff_mul (E : List K) (q : Nat) (ks : List Nat) (a : K) (F : List K → K) :
    coeff E q ks (fun xs => a * F xs) = a * coeff E q ks F := by
  induction ks generalizing F with
  | nil => rfl
  | cons k ks ih =>
    simp only [coeff,ih,← sm_mul]
    apply sm_congr
    intro x _; grind

theorem coeff_sm {A : Type} (E : List K) (q : Nat) (ks : List Nat) (D : List A) (F : A → List K → K) :
    coeff E q ks (fun xs => sm D (fun a => F a xs)) = sm D (fun a => coeff E q ks (F a)) := by
  induction ks generalizing F with
  | nil => rfl
  | cons k ks ih =>
    simp only [coeff,ih,← sm_mul]
    exact sm_swap E D _

theorem coeff_congr (E : List K) (q : Nat) (ks : List Nat) (F G : List K → K)
    (h : ∀ xs, xs.length=ks.length → F xs=G xs) : coeff E q ks F = coeff E q ks G := by
  induction ks generalizing F G with
  | nil => exact h [] rfl
  | cons k ks ih =>
    simp only [coeff]
    apply sm_congr
    intro a ha
    rw [ih (fun xs => F (a::xs)) (fun xs => G (a::xs)) (by intro xs hxs; exact h _ (by simp [hxs]))]

theorem eval_mul (q : Nat) (xs : List K) (a : K) (C : List Nat → K) :
    polyEval q xs (fun ks => a*C ks) = a * polyEval q xs C := by
  induction xs generalizing C with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,ih,← sm_mul]
    apply sm_congr; intro k _; grind

theorem eval_sm {A : Type} (q : Nat) (xs : List K) (D : List A) (C : A → List Nat → K) :
    polyEval q xs (fun ks => sm D (fun a => C a ks)) = sm D (fun a => polyEval q xs (C a)) := by
  induction xs generalizing C with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,ih,← sm_mul]
    exact sm_swap _ _ _

theorem reconstruct (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q : Nat) (hq : q>3) (hc : (OfNat.ofNat q : K)=0)
    (hp : ∀ a : K, a≠0 → a^(q-1)=1) (xs : List K) (F : List K → K) :
    polyEval q xs (fun ks => coeff E q ks F) = F xs := by
  induction xs generalizing F with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,coeff,eval_sm,eval_mul,ih,← sm_mul]
    rw [sm_swap]
    calc
      _ = sm E (fun a => (if x=a then 1 else 0)*F (a::xs)) := by
        apply sm_congr; intro a ha
        calc
          _ = sm (List.range q) (fun k => F (a::xs)*(lag q a k*x^k)) := by
            apply sm_congr; intro k hk; grind
          _ = _ := by rw [sm_mul,lag_eval q hq hc hp]; grind
      _ = F (x::xs) := by
        calc
          _ = sm E (fun a => if a=x then F (a::xs) else 0) := by
            apply sm_congr; intro a ha; by_cases h : a=x <;> simp [h,eq_comm] <;> grind
          _ = _ := sm_delta E x _ hn (he x)

theorem extract (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q : Nat) (hq : q>3)
    (hp : ∀ a : K, a≠0 → a^(q-1)=1)
    (hs : ∀ e : Nat, e < 2*(q-1) → sm E (fun a => a^e) = if e=q-1 then -1 else 0)
    (ks : List Nat) (hks : Reduced q ks) (C : List Nat → K) :
    coeff E q ks (fun xs => polyEval q xs C) = C ks := by
  induction ks generalizing C with
  | nil => rfl
  | cons k ks ih =>
    have hk : k<q := hks k (by simp)
    have hks' : Reduced q ks := by intro j hj; exact hks j (by simp [hj])
    simp only [coeff,polyEval,coeff_sm,coeff_mul,ih hks',← sm_mul]
    rw [sm_swap]
    calc
      _ = sm (List.range q) (fun j => (if j=k then 1 else 0)*C (j::ks)) := by
        apply sm_congr; intro j hj
        calc
          _ = sm E (fun a => C (j::ks)*(lag q a k*a^j)) := by
            apply sm_congr; intro a ha; grind
          _ = _ := by rw [sm_mul,lag_dual E hn he q hq hp hs j k (List.mem_range.mp hj) hk]; grind
      _ = C (k::ks) := by
        calc
          _ = sm (List.range q) (fun j => if j=k then C (j::ks) else 0) := by
            apply sm_congr; intro j hj; by_cases h : j=k <;> simp [h] <;> grind
          _ = _ := sm_deltaA (List.range q) k _ List.nodup_range (List.mem_range.mpr hk)

theorem coeff_zero (E : List K) (q : Nat) (ks : List Nat) : coeff E q ks (fun _ => 0) = 0 := by
  induction ks with
  | nil => rfl
  | cons k ks ih => simp only [coeff,ih]; apply Eq.trans (sm_congr E _ (fun _=>0) _) (sm_zero E); intro a _; grind

theorem coeff_high_zero_aux (E : List K) (q n : Nat) (hq : q>3) (hz : sm E id=0)
    (F : List K → K) (hL : LPP E n F) (ks : List Nat) (pre : List K)
    (hn : pre.length+ks.length=n) (hh : q-1 ∈ ks) :
    coeff E q ks (fun xs => F (pre++xs)) = 0 := by
  induction ks generalizing pre with
  | nil => simp at hh
  | cons k ks ih =>
    simp only [List.mem_cons] at hh
    rcases hh with h | h
    · subst k
      simp only [coeff,lag_high q hq,sm_mul,← coeff_sm]
      have hz' : coeff E q ks (fun xs => sm E (fun a => F (pre++a::xs))) = 0 := by
        rw [coeff_congr E q ks _ (fun _=>0) (by
          intro xs hxs
          apply Eq.trans (perm_sum E (hL pre xs (by simp only [List.length_cons] at hn; omega))) hz),coeff_zero]
      rw [hz']; grind
    · simp only [coeff]
      apply Eq.trans (sm_congr E _ (fun _=>0) _) (sm_zero E)
      intro a ha
      have H := ih (pre++[a]) (by simp only [List.length_append,List.length_cons,List.length_nil] at *; omega) h
      simp only [List.append_assoc,List.singleton_append] at H
      rw [H]; grind

theorem coeff_high_zero (E : List K) (q n : Nat) (hq : q>3) (hz : sm E id=0)
    (F : List K → K) (hL : LPP E n F) (ks : List Nat) (hn : ks.length=n) (hh : q-1 ∈ ks) :
    coeff E q ks F = 0 := by
  simpa using coeff_high_zero_aux E q n hq hz F hL ks [] (by simp [hn]) hh

theorem coeff_top (E : List K) (q n : Nat) (hq : q>3) (F : List K → K) :
    coeff E q (List.replicate n (q-2)) F = ((-1:K)^n)*moment E n F := by
  induction n generalizing F with
  | zero => simp [coeff,moment,wt,Semiring.pow_zero]; grind
  | succ n ih =>
    simp only [List.replicate_succ,coeff,lag_top q hq,ih,moment,wt,Semiring.pow_succ,← sm_mul]
    apply sm_congr; intro a _; grind

theorem sum_bound (ks : List Nat) (m : Nat) (h : ∀ k ∈ ks, k ≤ m) : ks.sum ≤ ks.length*m := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    have hk := h k (by simp)
    have hs := ih (by intro j hj; exact h j (by simp [hj]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]; omega

theorem neg_one_pow_ne (n : Nat) : (-1:K)^n ≠ 0 := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact Ne.symm Field.zero_ne_one
  | succ n ih =>
    rw [Semiring.pow_succ]
    intro h
    rcases Field.of_mul_eq_zero h with h | h
    · exact ih h
    · grind

theorem moment_exact_degree (E : List K) (q n : Nat) (hq : q>3) (hz : sm E id=0)
    (F : List K → K) (hL : LPP E n F) (hm : moment E n F ≠ 0) :
    ExactDegree q n (n*(q-2)) (fun ks => coeff E q ks F) := by
  constructor
  · intro ks hn hR hd
    apply coeff_high_zero E q n hq hz F hL ks hn
    by_cases h : q-1 ∈ ks
    · exact h
    · have H := sum_bound ks (q-2) (by intro k hk; have hq' := hR k hk; have hk' : k≠q-1 := fun hh => h (hh ▸ hk); omega)
      rw [hn] at H; omega
  · refine ⟨List.replicate n (q-2),by simp,?_,?_,?_⟩
    · intro k hk; have hh := List.eq_of_mem_replicate hk; omega
    · generalize (q-2) = m
      clear hL hm
      induction n with
      | zero => simp
      | succ n ih => simp only [List.replicate_succ,List.sum_cons,ih,Nat.succ_mul]; omega
    · change coeff E q (List.replicate n (q-2)) F ≠ 0
      rw [coeff_top E q n hq F]
      intro h; rcases Field.of_mul_eq_zero h with h | h
      · exact neg_one_pow_ne n h
      · exact hm h

theorem unique_reduced (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q n : Nat) (hq : q>3) (hp : ∀ a : K, a≠0 → a^(q-1)=1)
    (hs : ∀ e : Nat, e < 2*(q-1) → sm E (fun a => a^e) = if e=q-1 then -1 else 0)
    (F : List K → K) (C : List Nat → K) (hC : ∀ xs, xs.length=n → polyEval q xs C=F xs)
    (ks : List Nat) (hks : ks.length=n) (hR : Reduced q ks) : C ks=coeff E q ks F := by
  rw [← extract E hn he q hq hp hs ks hR C]
  apply coeff_congr; intro xs hxs; exact hC xs (hxs.trans hks)

end LPP57
