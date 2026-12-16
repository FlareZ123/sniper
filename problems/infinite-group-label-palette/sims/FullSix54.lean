import Std
namespace FullSix54
abbrev V := Int × Int × Int
def Primitive (v : V) : Prop := ∀ p : Nat, 2≤p → ¬ ((p:Int)∣v.1 ∧ (p:Int)∣v.2.1 ∧ (p:Int)∣v.2.2)
def NoCommon (a b : Int) : Prop := ∀ p : Nat, 2≤p → ¬ ((p:Int)∣a ∧ (p:Int)∣b)
def localVec (d A B low i j : Int) : V := (d-A-B-(low-i-j),A-i,B-j)
def direct (d A B e C D : Int) : V := (d-A-B-D,A-(e-C-D),B-C)
def A14 (d : Int) : Int := if (d-2)%4=0 then (d-2)/2+1 else (d-2)/2-2
def NB (e : Int) : Int := if e%2=0 then 11 else if e%3=2 then 4 else 6

theorem no_unit (p : Nat) (hp : 2≤p) (h : (p:Int)∣(1:Int)) : False := by
  have hn := Int.natCast_dvd_natCast.mp h
  have hle := Nat.le_of_dvd (by decide : 0<1) hn
  omega

theorem div4 (p : Nat) (hp : 2≤p) (h : (p:Int)∣(4:Int)) : (2:Int)∣(p:Int) := by
  have hn := Int.natCast_dvd_natCast.mp h
  have hl := Nat.le_of_dvd (by decide : 0<4) hn
  have hc : ∀ q : Fin 5, 2≤q.val → q.val∣4 → 2∣q.val := by decide
  exact Int.natCast_dvd_natCast.mpr (hc ⟨p, by omega⟩ hp hn)

theorem div9 (p : Nat) (hp : 2≤p) (h : (p:Int)∣(9:Int)) : (3:Int)∣(p:Int) := by
  have hn := Int.natCast_dvd_natCast.mp h
  have hl := Nat.le_of_dvd (by decide : 0<9) hn
  have hc : ∀ q : Fin 10, 2≤q.val → q.val∣9 → 3∣q.val := by decide
  exact Int.natCast_dvd_natCast.mpr (hc ⟨p, by omega⟩ hp hn)

theorem div12 (p : Nat) (hp : 2≤p) (h : (p:Int)∣(12:Int)) : (2:Int)∣(p:Int) ∨ (3:Int)∣(p:Int) := by
  have hn := Int.natCast_dvd_natCast.mp h
  have hl := Nat.le_of_dvd (by decide : 0<12) hn
  have hc : ∀ q : Fin 13, 2≤q.val → q.val∣12 → 2∣q.val ∨ 3∣q.val := by decide
  rcases hc ⟨p, by omega⟩ hp hn with h2|h3
  · exact Or.inl (Int.natCast_dvd_natCast.mpr h2)
  · exact Or.inr (Int.natCast_dvd_natCast.mpr h3)

theorem even_small (p : Nat) (hp : 2≤p) {z : Int} (hz : z=2 ∨ z= -2 ∨ z=4 ∨ z= -4)
    (hd : (p:Int)∣z) : (2:Int)∣(p:Int) := by
  apply div4 p hp
  rcases hz with h|h|h|h <;> subst z
  · exact Int.dvd_trans hd (by decide)
  · exact Int.dvd_trans hd (by decide)
  · exact hd
  · exact Int.dvd_neg.mp hd

theorem odd_small (p : Nat) (hp : 2≤p) {z : Int} (hz : z= -3 ∨ z= -9)
    (hd : (p:Int)∣z) : (3:Int)∣(p:Int) := by
  apply div9 p hp
  rcases hz with h|h <;> subst z
  · exact Int.dvd_trans hd (by decide)
  · exact Int.dvd_neg.mp hd

theorem mod_zero {p : Nat} {m z : Int} (h : m∣(p:Int)) (hd : (p:Int)∣z) : z%m=0 :=
  Int.emod_eq_zero_of_dvd (Int.dvd_trans h hd)

theorem A14_props (d : Int) (h : d%30=14) :
    A14 d%2=1 ∧ A14 d%3=1 ∧ (2*A14 d-(d-2)=2 ∨ 2*A14 d-(d-2)= -4) := by
  unfold A14
  split <;> omega

theorem A14_coprime (d : Int) (h : d%30=14) : NoCommon (A14 d) (d-2) := by
  intro p hp hd
  obtain ⟨ho,_,hs⟩ := A14_props d h
  have hh := Int.dvd_sub (Int.dvd_mul_of_dvd_right (b:=2) hd.1) hd.2
  have hz : (2:Int)∣(p:Int) := even_small p hp (by omega) hh
  have he := mod_zero hz hd.1
  omega

theorem local_B1 (d A : Int) (hc : NoCommon A (d-2)) (i j : Fin 3)
    (hij : i.val=0 ∨ j.val=0) : Primitive (localVec d A 1 2 i.val j.val) := by
  intro p hp hd
  have hj : j.val=0 ∨ j.val=1 ∨ j.val=2 := by omega
  rcases hj with hj|hj|hj
  · apply no_unit p hp
    simpa [localVec,hj] using hd.2.2
  · have hi : i.val=0 := by omega
    apply hc p hp
    have hx := hd.1
    have hy := hd.2.1
    simp [localVec,hi,hj] at hx hy
    exact ⟨hy, by have hh := Int.dvd_add hx hy; rw [show (d-A-1-1)+A=d-2 by omega] at hh; exact hh⟩
  · apply no_unit p hp
    have hh := hd.2.2
    simp [localVec,hj] at hh
    exact Int.dvd_neg.mp (by simpa using hh)

theorem local_A14 (d : Int) (h : d%30=14) (i j : Fin 3) (hij : i.val=0 ∨ j.val=0) :
    Primitive (localVec d (A14 d) 1 2 i.val j.val) := local_B1 d _ (A14_coprime d h) i j hij

theorem leaf_B1 (d A : Int) : Primitive (localVec d A 1 1 0 0) := by
  intro p hp hd
  apply no_unit p hp
  simpa [localVec] using hd.2.2

theorem N_to_A14 (d e : Int) (h : d%30=14) : Primitive (direct e 7 (NB e) d (A14 d) 1) := by
  intro p hp hd
  obtain ⟨ho,h3,hs⟩ := A14_props d h
  have hb : (p:Int)∣(NB e-A14 d) := hd.2.2
  have hc : (p:Int)∣(7-(d-A14 d-1)) := hd.2.1
  have hh := Int.dvd_neg.mpr (Int.dvd_add hc hb)
  rw [show -((7-(d-A14 d-1))+(NB e-A14 d))=d-8-NB e by omega] at hh
  have hx := Int.dvd_neg.mpr hb
  rw [show -(NB e-A14 d)=A14 d-NB e by omega] at hx
  have hz := Int.dvd_sub (Int.dvd_mul_of_dvd_right (b:=2) hx) hh
  by_cases he : e%2=0
  · simp [NB,he] at hh hz
    have hdiv : (3:Int)∣(p:Int) := odd_small p hp (by omega) hz
    have hm := mod_zero hdiv hh
    omega
  · by_cases he3 : e%3=2
    · simp [NB,he,he3] at hx hz
      have hdiv : (2:Int)∣(p:Int) := even_small p hp (by omega) hz
      have hm := mod_zero hdiv hx
      omega
    · simp [NB,he,he3] at hx hz
      have hdiv : (2:Int)∣(p:Int) := even_small p hp (by omega) hz
      have hm := mod_zero hdiv hx
      omega

theorem B1_to_N (d e A : Int) (heven : d%2=0) (h : d%3=2) (ho : A%2=1) (h3 : A%3=1) : Primitive (direct d A 1 e 7 (NB e)) := by
  intro p hp hd
  have hz : (p:Int)∣(-6:Int) := hd.2.2
  have h12 : (p:Int)∣(12:Int) := Int.dvd_trans hz (by decide)
  rcases div12 p hp h12 with h2|h3p
  · have hfirst := mod_zero h2 hd.1
    have hsecond := mod_zero h2 hd.2.1
    simp [direct] at hfirst hsecond
    unfold NB at hfirst hsecond
    split at hfirst <;> split at hsecond <;> try omega
    all_goals split at hfirst <;> split at hsecond <;> omega
  · have hfirst := mod_zero h3p hd.1
    have hsecond := mod_zero h3p hd.2.1
    simp [direct] at hfirst hsecond
    unfold NB at hfirst hsecond
    split at hfirst <;> split at hsecond <;> try omega
    all_goals split at hfirst <;> split at hsecond <;> omega

theorem A14_to_N (d e : Int) (h : d%30=14) : Primitive (direct d (A14 d) 1 e 7 (NB e)) := by
  obtain ⟨ho,h3,_⟩ := A14_props d h
  exact B1_to_N d e _ (by omega) (by omega) ho h3

theorem A14_to_J (d e C : Int) (h : d%30=14) (hc : C=3 ∨ C=5 ∨ C=13) :
    Primitive (direct d (A14 d) 1 e C 5) := by
  intro p hp hd
  obtain ⟨ho,h3,_⟩ := A14_props d h
  have hz : (p:Int)∣(1-C) := hd.2.2
  have h12 : (p:Int)∣(12:Int) := by
    rcases hc with h0|h0|h0 <;> subst C <;> exact Int.dvd_trans hz (by decide)
  rcases div12 p hp h12 with h2|h3p
  · have hm := mod_zero h2 hd.1
    simp [direct] at hm
    omega
  · have hm := mod_zero h3p hd.1
    simp [direct] at hm
    omega

theorem even_edge (d A B e C D : Int) (hd : d%2=0) (ha : A%2=1)
    (hb : B%2=1) (hD : D%2=1) (hc : B-C=2 ∨ B-C= -2 ∨ B-C=4 ∨ B-C= -4) :
    Primitive (direct d A B e C D) := by
  intro p hp h
  have hp2 := even_small p hp hc h.2.2
  have hm := mod_zero hp2 h.1
  simp [direct] at hm
  omega

theorem N_to_P16 (d e : Int) (h : d%30=16) : Primitive (direct e 7 (NB e) d 5 3) := by
  intro p hp hd
  have hz : (p:Int)∣(NB e-5) := hd.2.2
  unfold NB at hz
  split at hz
  · rename_i he
    have h12 : (p:Int)∣(12:Int) := Int.dvd_trans hz (by decide)
    rcases div12 p hp h12 with h2|h3
    · have hm := mod_zero h2 hd.1
      simp [direct,NB,he] at hm
      omega
    · have hm := mod_zero h3 hd.2.1
      simp [direct] at hm
      omega
  · split at hz
    · exact no_unit p hp (Int.dvd_neg.mp (by simpa using hz))
    · exact no_unit p hp (by simpa using hz)

theorem P16_to_N (d e : Int) (hd0 : d%2=0) : Primitive (direct d 5 3 e 7 (NB e)) := by
  intro p hp hd
  have hz : (p:Int)∣(-4:Int) := hd.2.2
  have h2 := div4 p hp (Int.dvd_neg.mp hz)
  have hfirst := mod_zero h2 hd.1
  have hsecond := mod_zero h2 hd.2.1
  simp [direct] at hfirst hsecond
  by_cases he : e%2=0
  · simp [NB,he] at hfirst
    omega
  · by_cases h3 : e%3=2 <;> simp [NB,he,h3] at hsecond <;> omega

theorem local_P16 (d : Int) (h : d%30=16) (i j : Fin 3)
    (hij : i.val=0 ∨ j.val=0) : Primitive (localVec d 5 3 2 i.val j.val) := by
  intro p hp hd
  have hi : i.val=0 ∨ i.val=1 ∨ i.val=2 := by omega
  have hj : j.val=0 ∨ j.val=1 ∨ j.val=2 := by omega
  have hx := hd.2.1
  have hy := hd.2.2
  rcases hi with hi|hi|hi <;> rcases hj with hj|hj|hj <;> simp [localVec,hi,hj] at hx hy <;> try omega
  · have hh := Int.dvd_sub hx hy
    have h1 := Int.dvd_sub hy hh
    exact no_unit p hp (by simpa using h1)
  · have hh := Int.dvd_sub hx (Int.dvd_mul_of_dvd_right (b:=2) hy)
    exact no_unit p hp (by simpa using hh)
  · exact no_unit p hp hy
  · have hh := Int.dvd_sub hx hy
    exact no_unit p hp (by simpa using hh)
  · have hp3 := div9 p hp (Int.dvd_trans hy (by decide))
    have hm := mod_zero hp3 hd.1
    simp [localVec,hi,hj] at hm
    omega

theorem leaf_P16 (d : Int) : Primitive (localVec d 5 3 1 0 0) := by
  intro p hp hd
  have hx : (p:Int)∣(5:Int) := hd.2.1
  have hy : (p:Int)∣(3:Int) := hd.2.2
  have hh := Int.dvd_sub hx hy
  exact no_unit p hp (by simpa using Int.dvd_sub hy hh)

theorem old_S5_residues (d : Int) (he : d%2=0) (h1 : ¬(d%3≠1 ∧ d%5≠4))
    (h3 : ¬(d%3≠2 ∧ d%5≠1)) : d%30=14 ∨ d%30=16 := by omega

theorem A14_capacity (d L T C q delta t : Int) (h : d%30=14) (hmin : 14≤d)
    (ht : 1≤t) (hL : 6*t≤L) (hq : 0≤q ∧ q≤t) (hdel : 0≤delta ∧ delta≤t+1)
    (hC : C≤10) (hdegree : d=L+T+C+q+delta) (hsmall : L<A14 d) :
    (d=14 ∧ L=6 ∧ A14 d=7) ∨ (44≤d ∧ A14 d+5≤L+T) := by
  unfold A14 at hsmall ⊢
  split at hsmall <;> split <;> omega

#print axioms A14_props
#print axioms A14_coprime
#print axioms local_A14
#print axioms leaf_B1
#print axioms N_to_A14
#print axioms B1_to_N
#print axioms A14_to_N
#print axioms A14_to_J
#print axioms even_edge
#print axioms N_to_P16
#print axioms P16_to_N
#print axioms local_P16
#print axioms leaf_P16
#print axioms old_S5_residues
#print axioms A14_capacity
end FullSix54
