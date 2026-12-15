import CharacterBridge117
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

namespace DavenportLowWalsh117
open DavenportCoefficient117 DavenportCentered117 DavenportCharacter117

theorem walsh_mulChar (f : C → F) (c d : C) :
    walsh (fun u => chi d u*f u) c=walsh f (c^^^d) := by
  unfold walsh
  congr 1; funext u; rw [chi_xor]; grind

theorem walsh_delta (c : C) : walsh (fun u => if u=0 then 1 else 0) c=1 := by
  unfold walsh
  have he : (fun u : C => (if u=0 then (1:F) else 0)*chi c u)=(fun u => if u=0 then 1 else 0) := by
    funext u
    by_cases h : u=0
    · rw [ite_eq_left h,h,chi_zero]; decide
    · rw [ite_eq_right h]; exact Fin.zero_mul _
  rw [he,cube_sumList,sum_indicator _ cube_axes_nodup]
  simp [cube_axes_contains]

theorem alpha_odd : ∀ i : Fin 12, chi (alpha i) 255 = -1 := by decide

theorem pair_even (i j : Fin 12) : chi (alpha i^^^alpha j) 255=1 := by
  rw [chi_xor,alpha_odd,alpha_odd]; decide

theorem triple_odd (i j k : Fin 12) : chi (tripleCode i j k) 255 = -1 := by
  simp only [tripleCode,chi_xor,alpha_odd]; decide

theorem signed_coord (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) (k : Fin 4) :
    signedVec ys is u k=sumOver is (fun i => (3*chi (alpha i) u)*ys i k) := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    change (3*chi (alpha i) u)*ys i k+signedVec ys is u k=(3*chi (alpha i) u)*ys i k+sumOver is (fun i => (3*chi (alpha i) u)*ys i k)
    rw [ih]

theorem square_signed_expand (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) (k l : Fin 4) (a : F) :
    a*signedVec ys is u k*signedVec ys is u l=
      sumOver is (fun i => sumOver is (fun j => (4*a*ys i k*ys j l)*chi (alpha i^^^alpha j) u)) := by
  rw [signed_coord,signed_coord]
  rw [← sumOver_mul is a (fun i => (3*chi (alpha i) u)*ys i k),← sumOver_mulRight]
  apply sumOver_congr; intro i hi
  rw [← sumOver_mul]
  apply sumOver_congr; intro j hj
  rw [chi_xor]; grind

theorem walsh_square (ys : Fin 12 → V) (is : List (Fin 12)) (k l : Fin 4) (a : F) (c : C) :
    walsh (fun u => a*signedVec ys is u k*signedVec ys is u l) c=
      sumOver is (fun i => sumOver is (fun j => if alpha i^^^alpha j=c then 4*a*ys i k*ys j l else 0)) := by
  rw [funext (fun u => square_signed_expand ys is u k l a),walsh_sumOver]
  apply sumOver_congr; intro i hi; rw [walsh_sumOver]
  apply sumOver_congr; intro j hj; exact walsh_char _ _ _

theorem walsh_even_zero (p : Poly) (h : ∀ m ∈ p, m.2.length=0 ∨ m.2.length=2)
    (ys : Fin 12 → V) (c : C) (hc : c≠0) (hp : ∀ i j : Fin 12, alpha i^^^alpha j≠c) :
    walsh (fun u => eval p (signedVec ys idxs u)) c=0 := by
  induction p with
  | nil => unfold walsh; simp only [eval,Fin.zero_mul,cube_zero]
  | cons m p ih =>
    have hm := h m List.mem_cons_self
    have ht := ih (fun m' hm' => h m' (List.mem_cons_of_mem _ hm'))
    rcases m with ⟨a,is⟩
    rw [show (fun u => eval ((a,is)::p) (signedVec ys idxs u))=(fun u => a*product is (signedVec ys idxs u)+eval p (signedVec ys idxs u)) by rfl,walsh_add,ht,Fin.add_zero]
    rcases hm with hm|hm
    · have hnil : is=[] := List.length_eq_zero_iff.mp hm
      subst is
      have he : (fun u => a*product [] (signedVec ys idxs u))=(fun u => a*chi 0 u) := by
        funext u
        have hz : chi 0 u=1 := by rw [chi_sym,chi_zero]
        rw [hz]; rfl
      rw [he,walsh_char,ite_eq_right (Ne.symm hc)]
    · cases is with
      | nil => simp at hm
      | cons k is => cases is with
        | nil => simp at hm
        | cons l is =>
          have hnil : is=[] := by simpa using hm
          subst is
          have he : (fun u => a*product [k,l] (signedVec ys idxs u))=(fun u => a*signedVec ys idxs u k*signedVec ys idxs u l) := by
            funext u; simp only [product,Fin.mul_one]; grind
          rw [he,walsh_square]
          apply sumOver_allZero; intro i hi
          apply sumOver_allZero; intro j hj
          exact ite_eq_right (hp i j)

def evenLow (p : Poly) : Poly := parityPart true p

theorem evenLow_lengths (p : Poly) (hd : degreeLE 3 p) : ∀ m ∈ evenLow p, m.2.length=0 ∨ m.2.length=2 := by
  intro m hm
  have h := parity_degree true hd m hm
  have h' := parity_lengths true p m hm
  simp at h'; omega

theorem eval_low_split (p : Poly) (hd : degreeLE 3 p) (x : V) :
    eval p x=tri p x x x+lin p x+eval (evenLow p) x := by
  induction p with
  | nil => rfl
  | cons m p ih =>
    have hm := hd m List.mem_cons_self
    have ht := ih (fun m' hm' => hd m' (List.mem_cons_of_mem _ hm'))
    rcases m with ⟨a,is⟩
    have he : is.length=0 ∨ is.length=1 ∨ is.length=2 ∨ is.length=3 := by simp at hm; omega
    rcases he with h0|h1|h2|h3
    · have hnil : is=[] := List.length_eq_zero_iff.mp h0; subst is
      simp only [eval,tri,lin,triMon,linMon,evenLow,parityPart,List.filter_cons,List.length_nil,Nat.zero_mod,beq_self_eq_true,ite_true,Fin.zero_add] at ht ⊢; grind
    · have h' := cubic_mon_diag (a,is) (Or.inl h1) x
      simp only [eval,tri,lin,evenLow,parityPart,List.filter_cons,h1] at ht ⊢
      simp at ⊢; simp at h'; grind
    · cases is with
      | nil => simp at h2
      | cons i is => cases is with
        | nil => simp at h2
        | cons j is =>
          have hn : is=[] := by simpa using h2
          subst is
          simp [eval,tri,lin,triMon,linMon,evenLow,parityPart] at ht ⊢; grind
    · have h' := cubic_mon_diag (a,is) (Or.inr h3) x
      simp only [eval,tri,lin,evenLow,parityPart,List.filter_cons,h3] at ht ⊢
      simp at ⊢; simp at h'; grind

theorem walsh_tri_class (p : Poly) (ys : Fin 12 → V) (c : C) (hs : ∀ i : Fin 12, alpha i≠c) :
    walsh (fun u => tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u)) c=
      2*sumOver (sortedTriples.filter (fun t => tc t==c)) (contraction p ys) := by
  rw [ordered_walsh]
  have hd : sumOver orderedTriples (weighted p ys c)=sumOver (orderedTriples.filter distinct) (weighted p ys c) := by
    apply sumOver_filter_drop
    intro t ht hb
    obtain ⟨i,hi⟩ := repeated_code t hb
    simp [weighted,hi,hs i]
  rw [hd,sumOver_perm triple_perms_complete,sumOver_flatMap]
  have hperm : sumOver sortedTriples (fun t => sumOver (triplePerms t) (weighted p ys c))=sumOver sortedTriples (weighted p ys c) := by
    apply sumOver_congr; intro t ht; exact sum_triplePerms p ys c t
  rw [hperm]
  have he : weighted p ys c=(fun t => if tc t==c then 2*contraction p ys t else 0) := by
    funext t; simp [weighted]
  rw [he,sumOver_filter_ite,sumOver_mul]

theorem walsh_lin_zero (p : Poly) (ys : Fin 12 → V) (c : C) (hs : ∀ i : Fin 12, alpha i≠c) :
    walsh (fun u => lin p (signedVec ys idxs u)) c=0 := by
  rw [walsh_lin]; apply sumOver_allZero; intro i hi; exact ite_eq_right (hs i)

theorem walsh_eval_oddclass (p : Poly) (hd : degreeLE 3 p) (ys : Fin 12 → V) (c : C)
    (hc : chi c 255 = -1) (hs : ∀ i : Fin 12, alpha i≠c) :
    walsh (fun u => eval p (signedVec ys idxs u)) c=2*sumOver (sortedTriples.filter (fun t => tc t==c)) (contraction p ys) := by
  rw [funext (fun u => eval_low_split p hd (signedVec ys idxs u)),walsh_add,walsh_add,walsh_tri_class p ys c hs,walsh_lin_zero p ys c hs]
  have hz : c≠0 := by intro h; subst c; rw [chi_sym,chi_zero] at hc; contradiction
  have hp : ∀ i j : Fin 12, alpha i^^^alpha j≠c := by
    intro i j h; rw [← h,pair_even] at hc; contradiction
  rw [walsh_even_zero (evenLow p) (evenLow_lengths p hd) ys c hz hp]; grind

theorem walsh_eval_missing (p : Poly) (hd : degreeLE 3 p) (ys : Fin 12 → V) (c : C)
    (hz : c≠0) (hs : ∀ i : Fin 12, alpha i≠c) (hp : ∀ i j : Fin 12, alpha i^^^alpha j≠c)
    (ht : ∀ i j k : Fin 12, tripleCode i j k≠c) : walsh (fun u => eval p (signedVec ys idxs u)) c=0 := by
  rw [funext (fun u => eval_low_split p hd (signedVec ys idxs u)),walsh_add,walsh_add,walsh_tri,walsh_lin_zero p ys c hs,walsh_even_zero _ (evenLow_lengths p hd) ys c hz hp]
  have h : sumOver idxs (fun i => sumOver idxs (fun j => sumOver idxs (fun k => if tripleCode i j k=c then 2*tri p (ys i) (ys j) (ys k) else 0)))=0 := by
    apply sumOver_allZero; intro i hi; apply sumOver_allZero; intro j hj; apply sumOver_allZero; intro k hk; exact ite_eq_right (ht i j k)
  rw [h]; decide

def avoids (g : Fin 12) (c : C) : Prop := ∀ i j k : Fin 12, tripleCode i j k=c → i≠g ∧ j≠g ∧ k≠g

theorem shifted_missing (g : Fin 12) (c : C) (hc : chi c 255 = -1) (hs : ∀ i : Fin 12, alpha i≠c) (ha : avoids g c) :
    (c^^^alpha g)≠0 ∧ (∀ i : Fin 12, alpha i≠c^^^alpha g) ∧
      (∀ i j : Fin 12, alpha i^^^alpha j≠c^^^alpha g) ∧ (∀ i j k : Fin 12, tripleCode i j k≠c^^^alpha g) := by
  have he : chi (c^^^alpha g) 255=1 := by rw [chi_xor,hc,alpha_odd]; decide
  refine ⟨?_,?_,?_,?_⟩
  · intro h; exact hs g ((BitVec.xor_eq_zero_iff.mp h).symm)
  · intro i h; rw [← h,alpha_odd] at he; contradiction
  · intro i j h
    have h' : tripleCode i j g=c := by simp only [tripleCode,h,BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]
    exact (ha i j g h').2.2 rfl
  · intro i j k h; rw [← h,triple_odd] at he; contradiction

theorem walsh_shifted_avoiding (p : Poly) (hd : degreeLE 3 p) (ys : Fin 12 → V) (g : Fin 12) (c : C)
    (hc : chi c 255 = -1) (hs : ∀ i : Fin 12, alpha i≠c) (ha : avoids g c) :
    walsh (fun u => chi (alpha g) u*eval p (signedVec ys idxs u)) c=0 := by
  rw [walsh_mulChar]
  obtain ⟨hz,hs',hp,ht⟩ := shifted_missing g c hc hs ha
  exact walsh_eval_missing p hd ys _ hz hs' hp ht

#print axioms walsh_square
#print axioms walsh_even_zero
#print axioms eval_low_split
#print axioms walsh_eval_oddclass
#print axioms shifted_missing
#print axioms walsh_shifted_avoiding
end DavenportLowWalsh117
