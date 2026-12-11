import Std

namespace LauCyclic56

/-- Exact frequency of residue r in the prefix 0,...,n-1 of a periodic hub sequence. -/
theorem residue_frequency (h r n : Nat) (hh : 0<h) (hr : r<h) :
    (List.range' 0 n).countP (fun i => i%h == r) = n/h + if r<n%h then 1 else 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have he := List.range'_append (s:=0) (m:=n) (n:=1) (step:=1)
    simp only [Nat.one_mul,Nat.zero_add] at he
    have hsingle : List.range' n 1 = [n] := by simp
    rw [hsingle] at he
    rw [←he,List.countP_append,List.countP_singleton,ih,Nat.succ_div]
    simp only [Nat.dvd_iff_mod_eq_zero]
    have hm : (n+1)%h=(n%h+1)%h := (Nat.mod_add_mod n h 1).symm
    rw [hm]
    have hb := Nat.mod_lt n hh
    by_cases hlt : n%h+1<h
    · rw [Nat.mod_eq_of_lt hlt]
      simp only [beq_iff_eq]
      by_cases h1 : r<n%h
      · have h2 : r<n%h+1 := by omega
        have h3 : n%h≠r := by omega
        simp [h1,h2,h3]
      · by_cases h2 : n%h=r
        · have h3 : r<n%h+1 := by omega
          simp [h1,h2,h3]
        · have h3 : ¬r<n%h+1 := by omega
          simp [h1,h2,h3]
    · have heq : n%h+1=h := by omega
      rw [heq,Nat.mod_self]
      simp only [beq_iff_eq,ite_true,Nat.not_lt_zero,ite_false,Nat.add_zero]
      by_cases h1 : r<n%h
      · have h2 : n%h≠r := by omega
        simp [h1,h2]
      · have h2 : n%h=r := by omega
        simp [h2]

/-- Every length-d chunk has distinct residues when d<=h. -/
theorem cyclic_chunk_injective (h a d i j : Nat) (hh : 0<h) (hd : d≤h)
    (hi : i<d) (hj : j<d) (he : (a+i)%h=(a+j)%h) : i=j := by
  have ha := Nat.mod_lt a hh
  have hx (x : Nat) (hx : x<h) : ((a+x)%h+(h-a%h))%h=x := by
    rw [← Nat.mod_add_mod a h x] at *
    rw [Nat.mod_add_mod (a%h+x) h (h-a%h)]
    have heq : a%h+x+(h-a%h)=h+x := by omega
    rw [heq,Nat.add_mod]
    simp [Nat.mod_eq_of_lt hx]
  have ei := hx i (by omega)
  have ej := hx j (by omega)
  rw [he] at ei
  omega

/-- For any fixed residue a, translation by a is a bijection of hub indices. -/
theorem translation_unique (h a u : Nat) (hh : 0<h) (ha : a<h) (hu : u<h) :
    ∃ s : Nat, s<h ∧ (s+a)%h=u ∧ ∀ t<h, (t+a)%h=u → t=s := by
  let s := (u+h-a)%h
  have hs : s<h := Nat.mod_lt _ hh
  have hsum : (s+a)%h=u := by
    unfold s
    rw [Nat.mod_add_mod]
    have he : u+h-a+a=u+h := by omega
    rw [he,Nat.add_mod]
    simp [Nat.mod_eq_of_lt hu]
  refine ⟨s,hs,hsum,?_⟩
  intro t ht he
  exact cyclic_chunk_injective h a h t s hh (by omega) ht hs (by simpa [Nat.add_comm] using he.trans hsum.symm)

/-- Hence all vertices have the floor or ceiling of the ideal incidence count. -/
theorem balanced_incidence (h d Q r : Nat) (hh : 0<h) (hr : r<h) :
    let c := (List.range' 0 (d*Q)).countP (fun i => i%h == r)
    (d*Q)/h ≤ c ∧ c ≤ (d*Q)/h+1 := by
  dsimp
  rw [residue_frequency h r (d*Q) hh hr]
  split <;> omega

#print axioms residue_frequency
#print axioms cyclic_chunk_injective
#print axioms translation_unique
#print axioms balanced_incidence

end LauCyclic56
