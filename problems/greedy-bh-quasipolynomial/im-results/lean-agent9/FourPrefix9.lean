import FifthFormula9
import GreedyPrefix9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

theorem first_positive (h : Int) (hh : 1≤h) : GreedyPrefix h [1] := by
  apply greedy_extend h 1 [] (by trivial) (by decide)
  · intro hf
    obtain ⟨q,e,hq,hqh,he,hp,hn,hd⟩ := hf
    have he0 : e=[] := by simpa using he
    subst e
    simp [dot] at hd
    omega
  · intro y hy hy'; simp at hy; omega

theorem second_positive (h : Int) (hh : 1≤h) : GreedyPrefix h [W2 h,1] := by
  apply greedy_extend h (W2 h) [1] (first_positive h hh) (by simp [W2]; omega)
  · intro hf
    obtain ⟨q,hq,hqh,hb⟩ := forbidden_bound h 1 (W2 h) [1] (by decide) (by simp) hf
    have hm := Int.mul_le_mul_of_nonneg_right hq (show 0≤W2 h by unfold W2; omega)
    rw [Int.one_mul] at hm
    unfold W2 at *; omega
  · intro y hy hy'
    simp at hy
    have hy0 : 0≤y := by omega
    have hyh : y≤h := by unfold W2 at hy'; omega
    exact ⟨1,[y],by omega,hh,by simp,by simp [pos]; omega,by simp [neg]; omega,by simp [dot]⟩

theorem third_positive (h : Int) (hh : 1≤h) : GreedyPrefix h [W3 h,W2 h,1] := by
  have hw2 : 0<W2 h := by unfold W2; omega
  have hwp := Int.mul_nonneg (show 0≤h-1 by omega) (show 0≤W2 h by omega)
  rw [Int.sub_mul,Int.one_mul] at hwp
  have hw3 : W2 h<W3 h := by unfold W3; omega
  apply greedy_extend h (W3 h) [W2 h,1] (second_positive h hh) (by simpa using hw3)
  · intro hf
    have hw : ∀ w∈[W2 h,1], 0≤w ∧ w≤W2 h := by
      intro w hw; simp at hw; rcases hw with rfl|rfl <;> omega
    obtain ⟨q,hq,hqh,hb⟩ := forbidden_bound h (W2 h) (W3 h) [W2 h,1] (by omega) hw hf
    have hm := Int.mul_le_mul_of_nonneg_right hq (show 0≤W3 h by omega)
    rw [Int.one_mul] at hm
    have hcomm : W2 h*h=h*W2 h := Int.mul_comm _ _
    unfold W3 at *; omega
  · intro y hy hy'
    simp at hy
    let d := y/W2 h
    let c := y%W2 h
    have he : d*W2 h+c=y := Int.ediv_mul_add_emod _ _
    have hd0 : 0≤d := Int.ediv_nonneg (show 0≤y by omega) (by omega)
    have hc0 : 0≤c := Int.emod_nonneg _ (by omega)
    have hc1 : c<W2 h := Int.emod_lt_of_pos _ hw2
    have hl := (pair_lex (W2 h) d c h 1 hw2 ⟨hc0,hc1⟩ (by unfold W2; omega)).mp (by unfold W3 at hy'; omega)
    by_cases hdc : d+c≤h
    · refine ⟨1,[d,c],by omega,hh,by simp,?_,?_,?_⟩
      · simp [pos]; omega
      · simp [neg]; omega
      · simp [dot]; grind
    · have hcarry : d<h ∧ 2≤c := by omega
      refine ⟨1,[d+1,c-W2 h],by omega,hh,by simp,?_,?_,?_⟩
      · simp [pos]; omega
      · simp [neg]; unfold W2 at *; omega
      · simp [dot]; grind

-- Four carry choices suffice for all values below the known fourth term.
theorem fourth_cover (h B C a b c : Int) (hh : 6≤h) (hBC : B+C=h)
    (hB : 0≤B ∧ 2*B≤h+1) (hC : 0≤C ∧ 2*C≤h)
    (hc : Canonical h (B+1) B C a b c) :
    ∃ s u : Int, pos [a+s,b-h*s+u,c-s-(h+1)*u]≤h ∧
      neg [a+s,b-h*s+u,c-s-(h+1)*u]≤h-1 := by
  unfold Canonical at hc
  by_cases h0 : a+b+c≤h
  · refine ⟨0,0,?_,?_⟩ <;> simp [pos,neg] <;> omega
  by_cases h1 : a+b+1≤h ∧ 2≤c
  · refine ⟨0,1,?_,?_⟩ <;> simp [pos,neg] <;> omega
  by_cases h2 : a+c≤h
  · refine ⟨1,0,?_,?_⟩ <;> simp [pos,neg] <;> omega
  · refine ⟨1,1,?_,?_⟩ <;> simp [pos,neg] <;> omega

theorem fourth_forbidden_below (n : Int) (r : Nat) (hn : 1≤n) (hr : r<6) (x : Int)
    (hx : 0≤x ∧ x<W4 n r) : Forbidden (H n r) [W3 (H n r),W2 (H n r),1] x := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  obtain ⟨d,a,b,c,hd,hc,he⟩ := canonical_decomposition n r hn hr x hx.1
  have hv := canonical_value n r hn hr a b c hc
  have hd0 : d=0 := by
    by_cases h0 : d=0
    · exact h0
    · have hh := Int.mul_le_mul_of_nonneg_right (show (1:Int)≤d by omega) (show 0≤W4 n r by omega)
      rw [Int.one_mul] at hh
      omega
  rw [hd0,Int.zero_mul,Int.zero_add] at he
  have hc' : Canonical (H n r) (B n r+1) (B n r) (C n r) a b c := by
    have hAB : A n r=B n r+1 := by omega
    rwa [hAB] at hc
  obtain ⟨s,u,hp,hm⟩ := fourth_cover (H n r) (B n r) (C n r) a b c (by omega) (by omega) (by omega) (by omega) hc'
  refine ⟨1,[a+s,b-H n r*s+u,c-s-(H n r+1)*u],by omega,by omega,by simp,hp,hm,?_⟩
  simp [dot,W3,W2] at *; grind

-- The fourth term's q>=2 witnesses are ruled out before the small carry enumeration.
theorem fourth_twice (n : Int) (r : Nat) (hn : 1≤n) (hr : r<6) : H n r*W3 (H n r)<2*W4 n r := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have hB : H n r≤2*B n r := by omega
  have hw := W4_canonical n r hn hr
  have hAB : A n r-1=B n r := by omega
  rw [hAB] at hw
  have hc0 := Int.mul_nonneg (show 0≤H n r-B n r by omega) (show 0≤W2 (H n r) by omega)
  have hb := Int.mul_le_mul_of_nonneg_right hB (show 0≤W3 (H n r) by omega)
  rw [Int.mul_assoc] at hb
  omega

theorem fourth_exclusion_carries (h B C s u : Int) (hh : 6≤h) (hBC : B+C=h)
    (hB : 0≤B ∧ 2*B≤h+1) (hC : 0≤C ∧ 2*C≤h)
    (hs : -2≤s ∧ s≤2) (hu : -2≤u ∧ u≤2) :
    ¬ (pos [B+s,C-h*s+u,C+1-s-(h+1)*u]≤h ∧
      neg [B+s,C-h*s+u,C+1-s-(h+1)*u]≤h-1) := by
  rcases (show s=-2∨s=-1∨s=0∨s=1∨s=2 by omega) with rfl|rfl|rfl|rfl|rfl <;>
    rcases (show u=-2∨u=-1∨u=0∨u=1∨u=2 by omega) with rfl|rfl|rfl|rfl|rfl <;>
    simp [pos,neg] <;> omega

theorem fourth_admissible (n : Int) (r : Nat) (hn : 1≤n) (hr : r<6) :
    ¬ Forbidden (H n r) [W3 (H n r),W2 (H n r),1] (W4 n r) := by
  intro hf
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have ht := fourth_twice n r hn hr
  obtain ⟨q,es,hq,hqh,he,hp,hm,hd⟩ := hf
  have hw : ∀ w∈[W3 (H n r),W2 (H n r),1], 0≤w ∧ w≤W3 (H n r) := by
    intro w' hw; simp at hw; rcases hw with rfl|rfl|rfl <;> omega
  have hb := dot_upper _ es _ (by omega) hw
  have hbp := Int.mul_le_mul_of_nonneg_left hp (show 0≤W3 (H n r) by omega)
  have hq1 : q=1 := by
    by_cases h0 : q=1
    · exact h0
    · have hprod := Int.mul_le_mul_of_nonneg_right (show 2≤q by omega) (show 0≤W4 n r by omega)
      have hc : H n r*W3 (H n r)=W3 (H n r)*H n r := Int.mul_comm _ _
      omega
  subst q
  simp at he
  rcases es with _|⟨e3,es⟩
  · simp at he
  rcases es with _|⟨e2,es⟩
  · simp at he
  rcases es with _|⟨e1,es⟩
  · simp at he
  have he0 : es=[] := by simp at he; exact he
  subst es
  simp only [dot,Int.one_mul,Int.add_zero] at hd
  have he4 := W4_canonical n r hn hr
  have hAB : A n r-1=B n r := by omega
  have hBC : H n r-B n r=C n r := by omega
  rw [hAB,hBC] at he4
  let s := e3-B n r
  let u := e2-C n r+H n r*s
  have hS : s*W3 (H n r) = (C n r-e2)*W2 (H n r)+(C n r+1-e1) := by
    dsimp [s]; grind
  have hp0 : pos [e3,e2,e1]≤H n r := hp
  have hm0 : neg [e3,e2,e1]≤H n r-1 := hm
  simp [pos,neg] at hp hm
  have hS1 := mul_interval (C n r-e2) (2*H n r) (W2 (H n r)) (by omega) (by omega)
  have hS2 : -(2*H n r)≤C n r+1-e1 ∧ C n r+1-e1≤2*H n r := by omega
  have hSr : 2*H n r*W2 (H n r)+2*H n r < 3*W3 (H n r) := by
    have hh := Int.mul_nonneg (show 0≤H n r by omega) (show 0≤H n r-1 by omega)
    have hid : 3*W3 (H n r)-(2*H n r*W2 (H n r)+2*H n r) = H n r*(H n r-1)+3 := by unfold W3 W2; grind
    omega
  have hs : -2≤s ∧ s≤2 := by
    have hs' := strict_cancel s (W3 (H n r)) 3 (by omega) (by omega)
    omega
  have hU : u*W2 (H n r)=C n r+1-e1-s := by
    unfold W3 at hS
    dsimp [u]; grind
  have hUr : 2*H n r+2=2*W2 (H n r) := by unfold W2; omega
  have hu : -2≤u ∧ u≤2 := by
    have hl := Int.le_of_mul_le_mul_right (show (-2:Int)*W2 (H n r)≤u*W2 (H n r) by omega) w.1
    have hr := Int.le_of_mul_le_mul_right (show u*W2 (H n r)≤2*W2 (H n r) by omega) w.1
    exact ⟨hl,hr⟩
  have he3 : e3=B n r+s := by dsimp [s]; omega
  have he2 : e2=C n r-H n r*s+u := by dsimp [u]; omega
  have he1 : e1=C n r+1-s-(H n r+1)*u := by
    have hw2 : W2 (H n r)=H n r+1 := rfl
    rw [hw2,Int.mul_comm u (H n r+1)] at hU
    omega
  apply fourth_exclusion_carries (H n r) (B n r) (C n r) s u (by omega) (by omega) (by omega) (by omega) hs hu
  rw [← he3,← he2,← he1]
  exact ⟨hp0,hm0⟩

theorem fourth_positive (n : Int) (r : Nat) (hn : 1≤n) (hr : r<6) : GreedyPrefix (H n r) (weights4 n r) := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  unfold weights4
  apply greedy_extend (H n r) (W4 n r) [W3 (H n r),W2 (H n r),1] (third_positive _ (by omega)) (by simpa using w.2.2.1)
    (fourth_admissible n r hn hr)
  intro x hx hx'
  simp at hx
  exact fourth_forbidden_below n r hn hr x ⟨by omega,hx'⟩

-- Fully unconditional original greedy-prefix theorem for every h>=6.
theorem fifth_positive (n : Int) (r : Nat) (hn : 1≤n) (hr : r<6) : GreedyPrefix (H n r) (target5 n r::weights4 n r) := by
  have w := weight_bounds n r hn hr
  have ht := target_bounds n r hn hr
  apply greedy_extend (H n r) (target5 n r) (weights4 n r) (fourth_positive n r hn hr) (by simpa [weights4] using ht.1)
    (target_admissible n r hn hr)
  intro x hx hx'
  simp [weights4] at hx
  exact all_below_forbidden n r hn hr x ⟨by omega,hx'⟩

#print axioms first_positive
#print axioms second_positive
#print axioms third_positive
#print axioms fourth_positive
#print axioms fifth_positive
end GreedyBh9
