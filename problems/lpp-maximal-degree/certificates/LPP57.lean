import LPP57Tensor
open Lean.Grind
namespace LPP57
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {K : Type} [Field K] [DecidableEq K]

-- Fixed elements of a field automorphism. For F_(p^r) with the Frobenius
-- x |-> x^p this predicate is exactly membership in F_p.
structure Symmetry (phi : K → K) : Prop where
  zero : phi 0 = 0
  one : phi 1 = 1
  add : ∀ a b, phi (a+b)=phi a+phi b
  mul : ∀ a b, phi (a*b)=phi a*phi b
  inv : ∀ a, phi a⁻¹=(phi a)⁻¹
  inj : Function.Injective phi
  surj : Function.Surjective phi

theorem sym_neg {phi : K → K} (h : Symmetry phi) (a : K) : phi (-a) = -phi a := by
  have ha := h.add a (-a)
  have hz : a+(-a)=0 := by grind
  rw [hz,h.zero] at ha
  grind

theorem sym_sub {phi : K → K} (h : Symmetry phi) (a b : K) : phi (a-b) = phi a-phi b := by
  have he : a-b=a+(-b) := by grind
  rw [he,h.add,sym_neg h]; grind

theorem sym_pow {phi : K → K} (h : Symmetry phi) (a : K) (n : Nat) : phi (a^n) = (phi a)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero,h.one]
  | succ n ih => rw [Semiring.pow_succ,h.mul,ih,Semiring.pow_succ]

theorem sym_sm {A : Type} {phi : K → K} (h : Symmetry phi) (D : List A) (f : A → K) :
    phi (sm D f) = sm D (phi ∘ f) := by
  induction D with
  | nil => exact h.zero
  | cons a D ih => simp only [sm_cons,h.add,ih,Function.comp_apply]

theorem sym_tr {phi : K → K} (h : Symmetry phi) (a b x : K) (ha : phi a=a) (hb : phi b=b) :
    phi (tr a b x) = tr a b (phi x) := by
  by_cases hx : x=a
  · subst x; simp [ha,hb,tr_left]
  · by_cases hy : x=b
    · subst x; simp [hb,ha,tr_right]
    · have hx' : phi x≠a := fun he => hx (h.inj (he.trans ha.symm))
      have hy' : phi x≠b := fun he => hy (h.inj (he.trans hb.symm))
      rw [tr_other a b x hx hy,tr_other a b _ hx' hy']

theorem built_equivariant {phi : K → K} (h : Symmetry phi) {n : Nat} {F : List K → K}
    (hb : Built (fun x => phi x=x) n F) : ∀ xs, phi (F xs)=F (xs.map phi) := by
  induction hb with
  | base => intro xs; cases xs with | nil => exact h.zero | cons a as => exact h.inv a
  | growId hb ih =>
    intro xs; cases xs with
    | nil => exact h.zero
    | cons a as => simp only [extend,List.map_cons,id_eq,h.add,h.inv,ih]
  | growSwap hb ha hb' ih =>
    intro xs; cases xs with
    | nil => exact h.zero
    | cons a as => simp only [extend,List.map_cons,h.add,h.inv,sym_tr h _ _ _ ha hb',ih]
  | relabel hb ha hb' ih => intro xs; simp only [Function.comp_apply,sym_tr h _ _ _ ha hb',ih]

theorem lag_equivariant {phi : K → K} (h : Symmetry phi) (q : Nat) (a : K) (k : Nat) :
    phi (lag q a k)=lag q (phi a) k := by
  by_cases hk : k=0
  · simp [lag,hk,sym_sub h,sym_pow h,h.one]
  · simp [lag,hk,sym_neg h,sym_pow h]

theorem coeff_equivariant (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    {phi : K → K} (h : Symmetry phi) (q : Nat) (ks : List Nat) (F : List K → K)
    (hF : ∀ xs, phi (F xs)=F (xs.map phi)) : phi (coeff E q ks F)=coeff E q ks F := by
  -- More general identity for a possibly nonequivariant F.
  have H (ks : List Nat) (G H : List K → K)
      (hGH : ∀ xs, phi (G xs)=H (xs.map phi)) :
      phi (coeff E q ks G)=coeff E q ks H := by
    induction ks generalizing G H with
    | nil => exact hGH []
    | cons k ks ih =>
      simp only [coeff,sym_sm h,Function.comp_apply,h.mul,lag_equivariant h]
      calc
        _ = sm E (fun a => lag q (phi a) k * coeff E q ks (fun xs => H (phi a::xs))) := by
          apply sm_congr; intro a ha
          simp only [Function.comp_apply,h.mul,lag_equivariant h]
          rw [ih (fun xs => G (a::xs)) (fun xs => H (phi a::xs)) (by intro xs; exact hGH (a::xs))]
        _ = _ := by
          change sm E ((fun a => lag q a k * coeff E q ks (fun xs => H (a::xs))) ∘ phi) = _
          rw [← sm_map E phi (fun a => lag q a k * coeff E q ks (fun xs => H (a::xs)))]
          exact sm_perm (perm_of_bij E hn he phi h.inj h.surj) _
  exact H ks F F hF

-- The actual target is the unique reduced polynomial, not just a moment.
-- The explicit finite-field hypotheses are standard identities for F_q.
theorem maximal_prime_subfield (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q : Nat) (hcard : E.length=q) (hq : q>3)
    (hp : ∀ a : K, a≠0 → a^(q-1)=1)
    (hs : ∀ e : Nat, e < 2*(q-1) → sm E (fun a => a^e) = if e=q-1 then -1 else 0)
    {phi : K → K} (hphi : Symmetry phi)
    (hmid : ∀ a b, phi a=a → phi b=b → phi ((a+b)/2)=(a+b)/2)
    (h2 : (2:K)≠0) (h3 : (3:K)≠0) (n : Nat) :
    ∃ (F : List K → K) (C : List Nat → K),
      LPP E (n+1) F ∧ ExactDegree q (n+1) ((n+1)*(q-2)) C ∧
      (∀ ks, phi (C ks)=C ks) ∧
      (∀ xs, xs.length=n+1 → polyEval q xs C=F xs) ∧
      (∀ D : List Nat → K, (∀ xs, xs.length=n+1 → polyEval q xs D=F xs) →
        ∀ ks, ks.length=n+1 → Reduced q ks → D ks=C ks) := by
  obtain ⟨F,hB,hL,hNC,hM⟩ := adaptive_all_arities E hn he (fun x=>phi x=x) hphi.zero hphi.one hmid h2 h3 n
  have hc := sum_translation_card_zero E hn he
  rw [hcard] at hc
  have hz : sm E id=0 := by
    have H := hs 1 (by omega)
    have hne : 1≠q-1 := by omega
    change sm E (fun a => a)=0
    simpa [hne,Semiring.pow_one] using H
  refine ⟨F,fun ks => coeff E q ks F,hL,moment_exact_degree E q (n+1) hq hz F hL hM,?_,?_,?_⟩
  · intro ks; exact coeff_equivariant E hn he hphi q ks F (built_equivariant hphi hB)
  · intro xs hx; exact reconstruct E hn he q hq hc hp xs F
  · intro D hD ks hks hR; exact unique_reduced E hn he q (n+1) hq hp hs F D hD ks hks hR

#print axioms reconstruct
#print axioms extract
#print axioms moment_exact_degree
#print axioms maximal_prime_subfield

end LPP57
