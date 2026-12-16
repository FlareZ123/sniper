import Std
namespace GapExtrema99

/-- The literal k-fold sumset of {0,a,b,d}, with zero factors implicit. -/
def Mem (a b d k s : Nat) : Prop :=
  ∃ i j w : Nat, i+j+w ≤ k ∧ s = i*a+j*b+w*d

def Gap (a b d k p q : Nat) : Prop :=
  Mem a b d k p ∧ Mem a b d k q ∧ p < q ∧
  ∀ s : Nat, p < s → s < q → ¬ Mem a b d k s

def bound (a b d k : Nat) := max (max a (d-b)) (max (b-k*a) (d-a-k*(d-b)))

theorem mem_bound {a b d k s : Nat} (ha : a ≤ d) (hb : b ≤ d)
    (hs : Mem a b d k s) : s ≤ k*d := by
  obtain ⟨i,j,w,hk,hs⟩ := hs
  have h1 := Nat.mul_le_mul_left i ha
  have h2 := Nat.mul_le_mul_left j hb
  have h3 := Nat.mul_le_mul_right d hk
  simp only [Nat.add_mul] at h3
  omega

theorem pure_mem {a b d k j : Nat} (h : j ≤ k) : Mem a b d k (j*d) := by
  exact ⟨0,0,j,by omega,by simp⟩

theorem left_chain {a b d k j i : Nat} (h : j+i ≤ k) :
    Mem a b d k (j*d+i*a) := by
  exact ⟨i,0,j,by omega,by simp [Nat.add_comm]⟩

theorem right_chain {a b d k n i : Nat} (hn : n ≤ k) (hi : i ≤ n) (hb : b ≤ d) :
    Mem a b d k (n*b+i*(d-b)) := by
  refine ⟨0,n-i,i,by omega,?_⟩
  have h1 : (n-i)*b+i*b=n*b := by
    rw [← Nat.add_mul]; congr 1; omega
  have h2 : i*b+i*(d-b)=i*d := by
    rw [← Nat.mul_add]; congr 1; omega
  simp only [Nat.zero_mul, Nat.zero_add]
  omega

/-- Next point in a bounded integer progression. -/
theorem next_point {x step n p q : Nat} (hs : 0 < step) (hx : x ≤ p)
    (he : p < x+n*step) (hg : p+step < q) :
    ∃ i : Nat, i ≤ n ∧ p < x+i*step ∧ x+i*step < q := by
  let u := (p-x)/step
  have hm := Nat.mod_lt (p-x) hs
  have hd := Nat.mod_add_div (p-x) step
  have hp : step*u+(p-x)%step=p-x := by
    dsimp [u]; omega
  have hp' : u*step+(p-x)%step=p-x := by
    rw [Nat.mul_comm u step]; exact hp
  have hu : u < n := by
    apply Classical.byContradiction
    intro h
    have hh := Nat.mul_le_mul_right step (show n ≤ u by omega)
    omega
  refine ⟨u+1,by omega,?_,?_⟩
  all_goals rw [Nat.add_mul]; simp only [Nat.one_mul]; omega

/-- Previous point in a bounded integer progression. -/
theorem previous_point {x step n p q : Nat} (hs : 0 < step) (hx : x < q)
    (he : q ≤ x+n*step) (hg : p+step < q) :
    ∃ i : Nat, i ≤ n ∧ p < x+i*step ∧ x+i*step < q := by
  let u := (q-1-x)/step
  have hm := Nat.mod_lt (q-1-x) hs
  have hd := Nat.mod_add_div (q-1-x) step
  have hp : u*step+(q-1-x)%step=q-1-x := by
    dsimp [u]; rw [Nat.mul_comm]; omega
  have hu : u ≤ n := by
    apply Classical.byContradiction
    intro h
    have hh := Nat.mul_le_mul_right step (show n+1 ≤ u by omega)
    rw [Nat.add_mul, Nat.one_mul] at hh
    omega
  exact ⟨u,hu,by omega,by omega⟩

theorem reflect_mem {a b d k s : Nat} (ha : a ≤ d) (hb : b ≤ d)
    (h : Mem a b d k s) : Mem (d-b) (d-a) d k (k*d-s) := by
  obtain ⟨i,j,w,hn,hs⟩ := h
  have hi : i*a+i*(d-a)=i*d := by
    rw [← Nat.mul_add]; congr 1; omega
  have hj : j*b+j*(d-b)=j*d := by
    rw [← Nat.mul_add]; congr 1; omega
  have hk : (k-(i+j+w))*d+(i*d+j*d+w*d)=k*d := by
    rw [← Nat.add_mul, ← Nat.add_mul, ← Nat.add_mul]; congr 1; omega
  exact ⟨j,i,k-(i+j+w),by omega,by omega⟩

theorem reflect_gap {a b d k p q : Nat} (ha : a ≤ d) (hb : b ≤ d)
    (g : Gap a b d k p q) : Gap (d-b) (d-a) d k (k*d-q) (k*d-p) := by
  obtain ⟨hp,hq,hlt,hgap⟩ := g
  have hp' := mem_bound ha hb hp
  have hq' := mem_bound ha hb hq
  refine ⟨reflect_mem ha hb hq,reflect_mem ha hb hp,by omega,?_⟩
  intro s h1 h2 hs
  have hr := reflect_mem (a:=d-b) (b:=d-a) (by omega) (by omega) hs
  have hr' : Mem a b d k (k*d-s) := by
    have hda : d-(d-a)=a := by omega
    have hdb : d-(d-b)=b := by omega
    rw [hda,hdb] at hr
    exact hr
  exact hgap (k*d-s) (by omega) (by omega) hr'

/-- Upper bound in the case where the left edge gap is the smaller one. -/
theorem upper_ordered {a b d k p q : Nat} (ha : 0 < a) (hab : a < b) (hbd : b < d)
    (hord : a ≤ d-b) (g : Gap a b d k p q) : q-p ≤ max (d-b) (b-k*a) := by
  obtain ⟨hp,hq,hpq,hgap⟩ := g
  have hd : 0 < d := by omega
  have hc : 0 < d-b := by omega
  have hp' := mem_bound (a:=a) (b:=b) (d:=d) (by omega) (by omega) hp
  have hq' := mem_bound (a:=a) (b:=b) (d:=d) (by omega) (by omega) hq
  let j := p/d
  have hmod := Nat.mod_lt p hd
  have hdiv := Nat.mod_add_div p d
  have hblock : j*d + p%d = p := by
    dsimp [j]; rw [Nat.mul_comm]; omega
  have hj : j < k := by
    apply Classical.byContradiction
    intro hh
    have hm := Nat.mul_le_mul_right d (show k ≤ j by omega)
    omega
  have hnext : (j+1)*d = j*d+d := by simp [Nat.add_mul]
  have hqblock : q ≤ (j+1)*d := by
    apply Classical.byContradiction
    intro hh
    exact hgap ((j+1)*d) (by omega) (by omega) (pure_mem (by omega))
  apply Classical.byContradiction
  intro hbig
  have hg1 : p+a < q := by omega
  have hg2 : p+(d-b) < q := by omega
  have hleft : j*d+(k-j)*a ≤ p := by
    apply Classical.byContradiction
    intro hh
    obtain ⟨i,hi,h1,h2⟩ := next_point ha (show j*d ≤ p by omega)
      (show p < j*d+(k-j)*a by omega) hg1
    exact hgap (j*d+i*a) h1 h2 (left_chain (by omega))
  have hrightend : (j+1)*b+(j+1)*(d-b)=(j+1)*d := by
    rw [← Nat.mul_add]; congr 1; omega
  have hright : q ≤ (j+1)*b := by
    apply Classical.byContradiction
    intro hh
    obtain ⟨i,hi,h1,h2⟩ := previous_point hc (show (j+1)*b < q by omega)
      (show q ≤ (j+1)*b+(j+1)*(d-b) by omega) hg2
    exact hgap ((j+1)*b+i*(d-b)) h1 h2 (right_chain (by omega) hi (by omega))
  have hmul := Nat.mul_le_mul_left j (show a+b ≤ d by omega)
  rw [Nat.mul_add] at hmul
  have hka : (k-j)*a+j*a=k*a := by
    rw [← Nat.add_mul]; congr 1; omega
  rw [Nat.add_mul, Nat.one_mul] at hright
  omega

theorem upper {a b d k p q : Nat} (ha : 0 < a) (hab : a < b) (hbd : b < d)
    (g : Gap a b d k p q) : q-p ≤ bound a b d k := by
  by_cases ho : a ≤ d-b
  · have h := upper_ordered ha hab hbd ho g
    unfold bound; omega
  · have rg := reflect_gap (show a ≤ d by omega) (show b ≤ d by omega) g
    have hp := mem_bound (a:=a) (b:=b) (d:=d) (by omega) (by omega) g.1
    have hq := mem_bound (a:=a) (b:=b) (d:=d) (by omega) (by omega) g.2.1
    have h := upper_ordered (a:=d-b) (b:=d-a) (d:=d) (by omega) (by omega) (by omega)
       (by omega) rg
    have he : d-(d-a)=a := by omega
    rw [he] at h
    unfold bound; omega

theorem gap_first {a b d k : Nat} (ha : 0 < a) (hab : a < b) (hbd : b < d)
    (hk : 0 < k) : Gap a b d k 0 a := by
  refine ⟨⟨0,0,0,by omega,by simp⟩,⟨1,0,0,by omega,by simp⟩,ha,?_⟩
  intro s h0 hsa hs
  obtain ⟨i,j,w,_,hs⟩ := hs
  have hi : i=0 := by
    apply Classical.byContradiction
    intro hi
    have hm := Nat.mul_le_mul_right a (show 1 ≤ i by omega)
    simp at hm; omega
  have hj : j=0 := by
    apply Classical.byContradiction
    intro hj
    have hm := Nat.mul_le_mul_right b (show 1 ≤ j by omega)
    simp at hm; omega
  have hw : w=0 := by
    apply Classical.byContradiction
    intro hw
    have hm := Nat.mul_le_mul_right d (show 1 ≤ w by omega)
    simp at hm; omega
  simp [hi,hj,hw] at hs
  omega

theorem gap_bridge {a b d k : Nat} (_ha : 0 < a) (_hab : a < b) (hbd : b < d)
    (hk : 0 < k) (h : k*a < b) : Gap a b d k (k*a) b := by
  refine ⟨⟨k,0,0,by omega,by simp⟩,⟨0,1,0,by omega,by simp⟩,h,?_⟩
  intro s h1 h2 hs
  obtain ⟨i,j,w,hn,hs⟩ := hs
  have hj : j=0 := by
    apply Classical.byContradiction
    intro hj
    have hm := Nat.mul_le_mul_right b (show 1 ≤ j by omega)
    simp at hm; omega
  have hw : w=0 := by
    apply Classical.byContradiction
    intro hw
    have hm := Nat.mul_le_mul_right d (show 1 ≤ w by omega)
    simp at hm; omega
  have hm := Nat.mul_le_mul_right a (show i ≤ k by omega)
  simp [hj,hw] at hs
  omega

/-- Literal maximum gap theorem, not just an upper bound. -/
theorem exact_max {a b d k : Nat} (ha : 0 < a) (hab : a < b) (hbd : b < d)
    (hk : 0 < k) : (∀ p q, Gap a b d k p q → q-p ≤ bound a b d k) ∧
    ∃ p q, Gap a b d k p q ∧ q-p = bound a b d k := by
  refine ⟨fun p q g => upper ha hab hbd g,?_⟩
  have hf := gap_first (a:=a) (b:=b) (d:=d) (k:=k) ha hab hbd hk
  have hfr := gap_first (a:=d-b) (b:=d-a) (d:=d) (k:=k) (by omega) (by omega) (by omega) hk
  have hr := reflect_gap (a:=d-b) (b:=d-a) (d:=d) (by omega) (by omega) hfr
  have hda : d-(d-a)=a := by omega
  have hdb : d-(d-b)=b := by omega
  rw [hda,hdb] at hr
  have haD : a ≤ k*d := by
    have hm := Nat.mul_le_mul_right d (show 1 ≤ k by omega)
    simp at hm; omega
  have hcD : d-b ≤ k*d := mem_bound (a:=d-b) (b:=d-a) (d:=d) (by omega) (by omega) hfr.2.1
  unfold bound
  by_cases hL : max a (d-b) ≥ max (b-k*a) (d-a-k*(d-b))
  · rw [Nat.max_eq_left hL]
    by_cases hAC : d-b ≤ a
    · exact ⟨0,a,hf,by omega⟩
    · exact ⟨k*d-(d-b),k*d-0,hr,by omega⟩
  · have hLR : max a (d-b) ≤ max (b-k*a) (d-a-k*(d-b)) := by omega
    rw [Nat.max_eq_right hLR]
    by_cases hBC : d-a-k*(d-b) ≤ b-k*a
    · have hba : k*a < b := by omega
      exact ⟨k*a,b,gap_bridge ha hab hbd hk hba,by omega⟩
    · have hba : k*(d-b) < d-a := by omega
      have gb := gap_bridge (a:=d-b) (b:=d-a) (d:=d) (k:=k) (by omega) (by omega) (by omega) hk hba
      have gr := reflect_gap (a:=d-b) (b:=d-a) (d:=d) (by omega) (by omega) gb
      rw [hda,hdb] at gr
      have hh := mem_bound (a:=d-b) (b:=d-a) (d:=d) (by omega) (by omega) gb.2.1
      exact ⟨k*d-(d-a),k*d-k*(d-b),gr,by omega⟩

#print axioms upper
#print axioms exact_max
end GapExtrema99

namespace GapExtrema99

def famB (a t : Nat) := (t*(a+1))*a
def famD (a t : Nat) := famB a t+a+1

theorem family_mod_b (a t : Nat) : famB a t % a = 0 := by
  unfold famB
  exact Nat.mul_mod_left _ _

theorem family_mod_d {a t : Nat} (ha : 1 < a) : famD a t % a = 1 := by
  unfold famD
  rw [Nat.add_mod (famB a t+a) 1 a, Nat.add_mod (famB a t) a a, family_mod_b]
  simp [Nat.mod_eq_of_lt ha]

theorem family_small_gap {a t k j : Nat} (ha : 1 < a) (hj : j<a) (hk : 2*j+1 ≤ k)
    (ht : 2 ≤ t) : Gap a (famB a t) (famD a t) k (j*famD a t) (j*famD a t+a-j) := by
  let b := famB a t
  let d := famD a t
  change Gap a b d k (j*d) (j*d+a-j)
  have hd : d=b+a+1 := rfl
  have hab : a < b := by
    have h1 : 2 ≤ t*(a+1) := by
      have hm := Nat.mul_le_mul_right (a+1) ht
      rw [Nat.mul_comm 2, Nat.mul_succ, Nat.mul_one] at hm
      omega
    have h2 := Nat.mul_le_mul_right a h1
    change a < t*(a+1)*a
    rw [Nat.mul_comm 2, Nat.mul_succ, Nat.mul_one] at h2
    omega
  have hpq : j*d+a-j=(j+1)*a+j*b := by
    have h1 : j*d=j*b+j*a+j := by
      rw [hd]; simp only [Nat.mul_add,Nat.mul_one]
    rw [Nat.add_mul, Nat.one_mul]
    omega
  have hpa : j*d+a-j < (j+1)*d := by
    rw [Nat.add_mul,Nat.one_mul]; omega
  refine ⟨pure_mem (by omega),?_,by omega,?_⟩
  · exact ⟨j+1,j,0,by omega,by simpa using hpq⟩
  intro s h1 h2 hs
  obtain ⟨i,l,w,_,hw⟩ := hs
  have hwj : w ≤ j := by
    apply Classical.byContradiction
    intro h
    have hm := Nat.mul_le_mul_right d (show j+1 ≤ w by omega)
    omega
  have hbmod : b%a=0 := family_mod_b a t
  have hdmod : d%a=1 := family_mod_d ha
  have hsmod : s%a=w := by
    rw [hw, Nat.add_mod (i*a+l*b) (w*d) a, Nat.add_mod (i*a) (l*b) a,
      Nat.mul_mod_left, Nat.mul_mod l b a, hbmod, Nat.mul_zero, Nat.zero_mod, Nat.mul_mod w d a, hdmod]
    have hwa : w<a := by omega
    simp [Nat.mod_eq_of_lt hwa]
  let r := s-j*d
  have hr : r+j < a := by dsimp [r]; omega
  have he : s=j*d+r := by dsimp [r]; omega
  have hsr : s%a=j+r := by
    rw [he, Nat.add_mod, Nat.mul_mod j d a, hdmod, Nat.mod_eq_of_lt hj]
    simp [Nat.mod_eq_of_lt hj,Nat.mod_eq_of_lt (show r<a by omega),Nat.mod_eq_of_lt (show j+r<a by omega)]
  dsimp [r] at hsr
  omega

/-- All gap lengths at and after the exact largest-gap onset. -/
theorem family_spectrum {a t k : Nat} (ha : 1 < a) (ht : 2 ≤ t)
    (hk : t*(a+1)-1 ≤ k) : ∀ g : Nat,
    (∃ p q, Gap a (famB a t) (famD a t) k p q ∧ q-p=g) ↔ 1 ≤ g ∧ g ≤ a+1 := by
  have htc : 2*(a+1) ≤ t*(a+1) := Nat.mul_le_mul_right _ ht
  rw [Nat.mul_comm 2,Nat.mul_succ,Nat.mul_one] at htc
  have hkpos : 0<k := by omega
  have hab : a < famB a t := by
    have hm := Nat.mul_le_mul_right a (show 2 ≤ t*(a+1) by omega)
    rw [Nat.mul_comm 2,Nat.mul_succ,Nat.mul_one] at hm
    exact show a < t*(a+1)*a by omega
  have hbd : famB a t < famD a t := by unfold famD; omega
  have hc : famD a t-famB a t = a+1 := by unfold famD; omega
  have hb : famB a t ≤ k*a+a := by
    have hm := Nat.mul_le_mul_right a (show t*(a+1) ≤ k+1 by omega)
    rw [Nat.add_mul,Nat.one_mul] at hm
    exact hm
  intro g
  constructor
  · intro ⟨p,q,hg,he⟩
    have h := upper_ordered (by omega) hab hbd (by omega) hg
    rw [hc] at h
    exact ⟨by have := hg.2.2.1; omega,by omega⟩
  · intro ⟨h0,h1⟩
    by_cases h : g=a+1
    · have hfr := gap_first (a:=famD a t-famB a t) (b:=famD a t-a) (d:=famD a t) (k:=k)
        (by omega) (by omega) (by omega) hkpos
      have hr := reflect_gap (a:=famD a t-famB a t) (b:=famD a t-a) (d:=famD a t)
        (by omega) (by omega) hfr
      have hda : famD a t-(famD a t-a)=a := by omega
      have hdb : famD a t-(famD a t-famB a t)=famB a t := by omega
      rw [hda,hdb] at hr
      have hbnd := mem_bound (a:=famD a t-famB a t) (b:=famD a t-a) (d:=famD a t)
        (by omega) (by omega) hfr.2.1
      exact ⟨k*famD a t-(famD a t-famB a t),k*famD a t-0,hr,by omega⟩
    · let j := a-g
      have hj : j<a := by dsimp [j]; omega
      have hjk : 2*j+1 ≤ k := by omega
      have hgap := family_small_gap ha hj hjk ht
      exact ⟨j*famD a t,j*famD a t+a-j,hgap,by dsimp [j]; omega⟩

#print axioms family_small_gap
#print axioms family_spectrum
end GapExtrema99
