import Muniz104Density

/-! Moving the exact maximum beside an arbitrary high-sum pair permits a
three-entry local certificate, even when the pair itself is immobile. -/
namespace Muniz104Density

def MaxExact (n k : Nat) : Prop := ∀ P S a,
  Valid n [] (put P [n,a] S) → (put P [n,a] S).length≤k →
  Reach n [] (put P [n,a] S) (put P [a,n] S)

def TripleLocal (n r : Nat) : Prop := ∀ F a b, F.length≤r → n<a+b →
  Valid n F [n,a,b] → Reach n F [n,a,b] [n,b,a]

theorem maxExact_of_local {n k : Nat} (H : MaxLocal n (k-2)) : MaxExact n k := by
  intro P S a v hlen
  obtain ⟨ve,vp⟩ := (valid_ctx P [n,a] S [] n).mp v
  have vf := valid_perm (List.Perm.swap a n []) vp
  have hl : (P++S++([] : List Nat)).length≤k-2 := by simp [put] at *; omega
  exact (H (P++S++[]) a hl vf).symm.embed P S ve

theorem slide_right_max {n k : Nat} (H : MaxExact n k) (U P S : List Nat)
    (v : Valid n [] (P++[n]++U++S)) (hlen : (P++[n]++U++S).length≤k) :
    Reach n [] (P++[n]++U++S) (P++U++[n]++S) := by
  induction U generalizing P with
  | nil => simpa using Reach.refl _ v
  | cons x U ih =>
    have vv : Valid n [] (put P [n,x] (U++S)) := by simpa [put,List.append_assoc] using v
    have he := H P (U++S) x vv (by simpa [put,List.append_assoc] using hlen)
    have he' : Reach n [] (P++[n]++(x::U)++S) ((P++[x])++[n]++U++S) := by
      simpa [put,List.append_assoc] using he
    have hl : ((P++[x])++[n]++U++S).length≤k := by simp at hlen ⊢; omega
    have hg := ih (P++[x]) he'.valid_right hl
    simpa [List.append_assoc] using he'.trans hg

theorem front_max_local {n k : Nat} (H : MaxExact n k) {L : List Nat}
    (v : Valid n [] L) (hm : n∈L) (hlen : L.length≤k) : Reach n [] L (n::L.erase n) := by
  obtain ⟨P,S,h⟩ := List.append_of_mem hm
  subst L
  have hno : n∉P := by
    have hn := v.1
    simp only [List.nodup_append,List.nodup_cons] at hn
    intro hh
    exact hn.2.2 n hh n (by simp) rfl
  have he : (P++n::S).erase n=P++S := by rw [List.erase_append_right _ hno,List.erase_cons_head]
  have v' : Valid n [] (n::(P++S)) := valid_perm List.perm_middle v
  have hl' : (n::(P++S)).length≤k := by simp at hlen ⊢; omega
  have hh := slide_right_max H P [] S (by simpa using v') (by simpa using hl')
  rw [he]
  simpa [List.append_assoc] using hh.symm

theorem insert_max_reach_local {n k : Nat} (H : MaxExact n k) {L U V : List Nat}
    (v : Valid n [] L) (hm : n∈L) (hlen : L.length≤k) (he : L.erase n=U++V) :
    Reach n [] L (U++[n]++V) := by
  have h := front_max_local H v hm hlen
  rw [he] at h
  have hl : (n::(U++V)).length≤k := by
    have hl := List.length_erase_of_mem hm
    rw [he] at hl
    have hp := List.length_pos_of_mem hm
    simp at hl ⊢
    omega
  have hh := slide_right_max H U [] V (by simpa using h.valid_right) (by simpa using hl)
  exact h.trans (by simpa using hh)

theorem triple_of_highLocal {n r : Nat} (H : HighLocal (n-1) r) : TripleLocal n r := by
  intro F a b hlen hs v
  have vc := (valid_ctx [n] [a,b] [] F n).mp v
  have vp := vc.2
  have vv : Valid (n-1) F [a,b] := by
    refine ⟨vp.1,?_⟩
    intro x hx
    obtain ⟨hp,hc,hno⟩ := vp.2 x hx
    have hne : x≠n := by intro h; exact hno (by simp [h])
    exact ⟨hp,by omega,fun he => hno (by simp [he])⟩
  have h := H F a b hlen (by omega) vv
  have hh : Reach n ([n]++[]++F) [a,b] [b,a] := h.mapValid (by
    intro X vX
    refine ⟨vX.1,?_⟩
    intro x hx
    obtain ⟨hp,hc,hno⟩ := vX.2 x hx
    have hne : x≠n := by omega
    exact ⟨hp,by omega,by simpa [hne] using hno⟩)
  exact hh.embed [n] [] vc.1

theorem highExact_of_max_and_triple {n k : Nat} (Hmax : MaxLocal n (k-2))
    (Htriple : TripleLocal n (k-3)) : HighExact n k := by
  intro P S a b v hn hlen hsum
  have H := maxExact_of_local Hmax
  have hp := swap_pair_perm P S a b
  have vM := valid_perm hp v
  have hmM := hp.mem_iff.mp hn
  have hlM : (put P [b,a] S).length≤k := by rw [←hp.length_eq]; exact hlen
  by_cases ha : a=n
  · subst a
    exact H P S b v hlen
  by_cases hb : b=n
  · subst b
    exact (H P S a vM hlM).symm
  let U := P.erase n
  let W := S.erase n
  have he := erase_pair v ha hb
  have he' : (put P [a,b] S).erase n=U++([a,b]++W) := by
    simpa [put,U,W,List.append_assoc] using he
  have h₁ := insert_max_reach_local H v hn hlen he'
  have h₁' : Reach n [] (put P [a,b] S) (put U [n,a,b] W) := by
    simpa [put,List.append_assoc] using h₁
  have heM := erase_pair vM hb ha
  have heM' : (put P [b,a] S).erase n=U++([b,a]++W) := by
    simpa [put,U,W,List.append_assoc] using heM
  have h₃ := insert_max_reach_local H vM hmM hlM heM'
  have h₃' : Reach n [] (put P [b,a] S) (put U [n,b,a] W) := by
    simpa [put,List.append_assoc] using h₃
  obtain ⟨ve,vp⟩ := (valid_ctx U [n,a,b] W [] n).mp h₁'.valid_right
  have hf : (U++W++([] : List Nat)).length≤k-3 := by
    have hel := List.length_erase_of_mem hn
    rw [he'] at hel
    have hp := List.length_pos_of_mem hn
    simp at hel ⊢
    omega
  have h₂ := (Htriple (U++W++[]) a b hf hsum vp).embed U W ve
  exact h₁'.trans (h₂.trans h₃'.symm)

theorem density_of_max_and_triple {n k : Nat} {L M : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (Hmax : MaxLocal n (k-2))
    (Htriple : TripleLocal n (k-3)) (v : Valid n [] L) (hm : n∈L)
    (hlen : L.length≤k) (hp : L.Perm M) : Reach n [] L M := by
  have H := highExact_of_max_and_triple Hmax Htriple
  simpa [put] using perm_in_context hn hk H hp [] [] (by simpa [put] using v) (by simpa [put] using hm) (by simpa [put] using hlen)

#print axioms maxExact_of_local
#print axioms insert_max_reach_local
#print axioms triple_of_highLocal
#print axioms highExact_of_max_and_triple
#print axioms density_of_max_and_triple
end Muniz104Density
