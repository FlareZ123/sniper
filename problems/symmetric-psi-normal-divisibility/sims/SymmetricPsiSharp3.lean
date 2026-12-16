import Std
namespace SymmetricPsiSharp3
set_option maxHeartbeats 3000000

def cnt : Nat → Nat × Nat
  | 0 => (1,0)
  | 1 => (1,0)
  | n+2 => let u := cnt (n+1); let v := cnt n
           (u.1+(n+1)*v.2,u.2+(n+1)*v.1)
def e (n : Nat) := (cnt n).1
def o (n : Nat) := (cnt n).2
theorem es (n : Nat) : e (n+2) = e (n+1)+(n+1)*o n := by simp [e,o,cnt]
theorem os (n : Nat) : o (n+2) = o (n+1)+(n+1)*e n := by simp [e,o,cnt]

-- Four consecutive normalized counts; p and q refer to the prior block's last pair.
structure State (k : Nat) where
  a : Nat
  b : Nat
  p : Nat
  q : Nat
  ea : e (4*(k+1)) = 2^(k+1)*a
  ob : o (4*(k+1)) = 2^(k+1)*b
  ep : e (4*k+3) = 2^k*p
  oq : o (4*k+3) = 2^k*q
  ap : a%2 = k%2
  bp : b%2 = (k+1)%2
  pp : p%2 = 1
  qp : q%2 = 1

def a1 (k a q : Nat) := a+2*(k+1)*q
def b1 (k b p : Nat) := b+2*(k+1)*p
def a2 (k a b q : Nat) := a1 k a q+(4*(k+1)+1)*b
def b2 (k a b p : Nat) := b1 k b p+(4*(k+1)+1)*a
def a3 (k a b p q : Nat) := a2 k a b q+(4*(k+1)+2)*b1 k b p
def b3 (k a b p q : Nat) := b2 k a b p+(4*(k+1)+2)*a1 k a q
def a4 (k a b p q : Nat) := 2*(2*(k+1)+1)^2*a+(6*(k+1)+3)*b+(k+1)*q+(k+1)*(8*(k+1)+5)*p
def b4 (k a b p q : Nat) := a4 k b a q p

theorem norm1e (k : Nat) (s : State k) : e (4*(k+1)+1) = 2^(k+1)*a1 k s.a s.q := by
  rw [show 4*(k+1)+1 = (4*k+3)+2 by omega, es, show 4*k+3+1=4*(k+1) by omega,s.ea,s.oq]
  simp [a1,Nat.pow_succ]; grind

theorem norm1o (k : Nat) (s : State k) : o (4*(k+1)+1) = 2^(k+1)*b1 k s.b s.p := by
  rw [show 4*(k+1)+1 = (4*k+3)+2 by omega, os, show 4*k+3+1=4*(k+1) by omega,s.ob,s.ep]
  simp [b1,Nat.pow_succ]; grind

theorem norm2e (k : Nat) (s : State k) : e (4*(k+1)+2) = 2^(k+1)*a2 k s.a s.b s.q := by
  rw [es,norm1e k s,s.ob]; grind [a2]

theorem norm2o (k : Nat) (s : State k) : o (4*(k+1)+2) = 2^(k+1)*b2 k s.a s.b s.p := by
  rw [os,norm1o k s,s.ea]; grind [b2]

theorem norm3e (k : Nat) (s : State k) : e (4*(k+1)+3) = 2^(k+1)*a3 k s.a s.b s.p s.q := by
  rw [show 4*(k+1)+3=(4*(k+1)+1)+2 by omega,es,show 4*(k+1)+1+1=4*(k+1)+2 by omega,norm2e k s,norm1o k s]; grind [a3]

theorem norm3o (k : Nat) (s : State k) : o (4*(k+1)+3) = 2^(k+1)*b3 k s.a s.b s.p s.q := by
  rw [show 4*(k+1)+3=(4*(k+1)+1)+2 by omega,os,show 4*(k+1)+1+1=4*(k+1)+2 by omega,norm2o k s,norm1e k s]; grind [b3]

theorem norm4e (k : Nat) (s : State k) : e (4*(k+2)) = 2^(k+2)*a4 k s.a s.b s.p s.q := by
  rw [show 4*(k+2)=(4*(k+1)+2)+2 by omega,es,show 4*(k+1)+2+1=4*(k+1)+3 by omega,norm3e k s,norm2o k s]
  simp [a4,a3,a2,b2,a1,b1,Nat.pow_succ]; grind

theorem norm4o (k : Nat) (s : State k) : o (4*(k+2)) = 2^(k+2)*b4 k s.a s.b s.p s.q := by
  rw [show 4*(k+2)=(4*(k+1)+2)+2 by omega,os,show 4*(k+1)+2+1=4*(k+1)+3 by omega,norm3o k s,norm2e k s]
  simp [b4,a4,b3,a2,b2,a1,b1,Nat.pow_succ]; grind

theorem parity1 (k a q : Nat) : a1 k a q %2=a%2 := by
  unfold a1; simp [Nat.add_mod,Nat.mul_mod]

theorem parity2 (k a b q : Nat) : a2 k a b q %2=(a+b)%2 := by
  unfold a2 a1
  simp [Nat.add_mod,Nat.mul_mod]

theorem parity3 (k a b p q : Nat) : a3 k a b p q %2=(a+b)%2 := by
  unfold a3 a2 a1 b1
  simp [Nat.add_mod,Nat.mul_mod]

theorem parity4 (k a b p q : Nat) (hp : p%2=1) (hq : q%2=1) : a4 k a b p q %2=b%2 := by
  unfold a4
  simp [Nat.add_mod,Nat.mul_mod,hp,hq,Nat.pow_succ]; omega

def start : State 0 := ⟨2,3,1,3,by decide,by decide,by decide,by decide,by decide,by decide,by decide,by decide⟩

def advance (k : Nat) (s : State k) : State (k+1) where
  a := a4 k s.a s.b s.p s.q
  b := b4 k s.a s.b s.p s.q
  p := a3 k s.a s.b s.p s.q
  q := b3 k s.a s.b s.p s.q
  ea := norm4e k s
  ob := norm4o k s
  ep := norm3e k s
  oq := norm3o k s
  ap := by rw [parity4 k _ _ _ _ s.pp s.qp,s.bp]
  bp := by unfold b4; rw [parity4 k _ _ _ _ s.qp s.pp,s.ap]; omega
  pp := by rw [parity3,Nat.add_mod,s.ap,s.bp]; omega
  qp := by
    change (a3 k s.b s.a s.q s.p)%2=1
    rw [parity3,Nat.add_mod,s.bp,s.ap]; omega

def state : (k : Nat) → State k
  | 0 => start
  | k+1 => advance k (state k)

-- For n≥4, exactly characterize the normalized involution parities.
theorem involution_block (k : Nat) : ∃ a b c d f g h i : Nat,
    e (4*(k+1))=2^(k+1)*a ∧ o (4*(k+1))=2^(k+1)*b ∧
    e (4*(k+1)+1)=2^(k+1)*c ∧ o (4*(k+1)+1)=2^(k+1)*d ∧
    e (4*(k+1)+2)=2^(k+1)*f ∧ o (4*(k+1)+2)=2^(k+1)*g ∧
    e (4*(k+1)+3)=2^(k+1)*h ∧ o (4*(k+1)+3)=2^(k+1)*i ∧
    a%2=k%2 ∧ b%2=(k+1)%2 ∧ c%2=k%2 ∧ d%2=(k+1)%2 ∧
    f%2=1 ∧ g%2=1 ∧ h%2=1 ∧ i%2=1 := by
  let s := state k
  refine ⟨s.a,s.b,a1 k s.a s.q,b1 k s.b s.p,a2 k s.a s.b s.q,b2 k s.a s.b s.p,a3 k s.a s.b s.p s.q,b3 k s.a s.b s.p s.q,s.ea,s.ob,norm1e k s,norm1o k s,norm2e k s,norm2o k s,norm3e k s,norm3o k s,s.ap,s.bp,?_,?_,?_,?_,?_,?_⟩
  · rw [parity1,s.ap]
  · change (a1 k s.b s.p)%2=(k+1)%2; rw [parity1,s.bp]
  · rw [parity2,Nat.add_mod,s.ap,s.bp]; omega
  · change (a2 k s.b s.a s.p)%2=1; rw [parity2,Nat.add_mod,s.bp,s.ap]; omega
  · rw [parity3,Nat.add_mod,s.ap,s.bp]; omega
  · change (a3 k s.b s.a s.q s.p)%2=1; rw [parity3,Nat.add_mod,s.bp,s.ap]; omega

-- Global normalized parity of both involution counts.
theorem normalized (n : Nat) : ∃ a b : Nat, e n=2^(n/4)*a ∧ o n=2^(n/4)*b ∧
    a%2=(if n%4<2 then (n/4+1)%2 else 1) ∧
    b%2=(if n%4<2 then (n/4)%2 else 1) := by
  by_cases hn : n<4
  · have hh : n=0 ∨ n=1 ∨ n=2 ∨ n=3 := by omega
    rcases hh with h|h|h|h <;> subst n
    · exact ⟨1,0,by decide,by decide,by decide,by decide⟩
    · exact ⟨1,0,by decide,by decide,by decide,by decide⟩
    · exact ⟨1,1,by decide,by decide,by decide,by decide⟩
    · exact ⟨1,3,by decide,by decide,by decide,by decide⟩
  · let k := n/4-1
    have hk : n/4=k+1 := by omega
    obtain ⟨a,b,c,d,f,g,h,i,hea,hob,hec,hod,hef,hog,heh,hoi,ha,hb,hc,hd,hf,hg,hh,hi⟩ := involution_block k
    have hcases : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
    rcases hcases with h0|h1|h2|h3
    · have heq : n=4*(k+1) := by omega
      refine ⟨a,b,?_,?_,?_,?_⟩
      · rw [hk,heq]; exact hea
      · rw [hk,heq]; exact hob
      · rw [h0,hk,ha]; simp; omega
      · rw [h0,hk,hb]; simp
    · have heq : n=4*(k+1)+1 := by omega
      refine ⟨c,d,?_,?_,?_,?_⟩
      · rw [hk,heq]; exact hec
      · rw [hk,heq]; exact hod
      · rw [h1,hk,hc]; simp; omega
      · rw [h1,hk,hd]; simp
    · have heq : n=4*(k+1)+2 := by omega
      refine ⟨f,g,?_,?_,?_,?_⟩
      · rw [hk,heq]; exact hef
      · rw [hk,heq]; exact hog
      · rw [h2,hf]; simp
      · rw [h2,hg]; simp
    · have heq : n=4*(k+1)+3 := by omega
      refine ⟨h,i,?_,?_,?_,?_⟩
      · rw [hk,heq]; exact heh
      · rw [hk,heq]; exact hoi
      · rw [h3,hh]; simp
      · rw [h3,hi]; simp

theorem involution_dvd (n : Nat) : 2^(n/4) ∣ e n ∧ 2^(n/4) ∣ o n := by
  obtain ⟨a,b,he,ho,_,_⟩ := normalized n
  exact ⟨⟨a,he⟩,⟨b,ho⟩⟩


def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem factorial_two (n : Nat) : 2^(n/2) ∣ fact n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | j+2 =>
      have h := ih j (by omega)
      have hpair : 2 ∣ (j+2)*(j+1) := by
        rw [Nat.dvd_iff_mod_eq_zero,Nat.mul_mod]
        have hp : (j+2)%2=j%2 := by omega
        rw [hp]
        rcases Nat.mod_two_eq_zero_or_one j with h0|h1
        · rw [h0]; simp
        · have hz : (j+1)%2=0 := by omega
          rw [hz]; simp
      have hp : (j+2)/2=j/2+1 := by omega
      rw [hp,Nat.pow_succ,Nat.mul_comm (2^(j/2)) 2]
      change 2*2^(j/2) ∣ (j+2)*((j+1)*fact j)
      rw [←Nat.mul_assoc]
      exact Nat.mul_dvd_mul hpair h

theorem four_dvd (j : Nat) : 8 ∣ (j+4)*(j+3)*(j+2)*(j+1) := by
  have h : j%4=0 ∨ j%4=1 ∨ j%4=2 ∨ j%4=3 := by omega
  rcases h with h|h|h|h
  · have h4 : 4 ∣ j+4 := ⟨j/4+1,by omega⟩
    have h2 : 2 ∣ j+2 := ⟨2*(j/4)+1,by omega⟩
    have hd := Nat.mul_dvd_mul h4 h2
    exact Nat.dvd_trans hd (by refine ⟨(j+3)*(j+1),?_⟩; grind)
  · have h4 : 4 ∣ j+3 := ⟨j/4+1,by omega⟩
    have h2 : 2 ∣ j+1 := ⟨2*(j/4)+1,by omega⟩
    have hd := Nat.mul_dvd_mul h4 h2
    exact Nat.dvd_trans hd (by refine ⟨(j+4)*(j+2),?_⟩; grind)
  · have h4 : 4 ∣ j+2 := ⟨j/4+1,by omega⟩
    have h2 : 2 ∣ j+4 := ⟨2*(j/4)+3,by omega⟩
    have hd := Nat.mul_dvd_mul h4 h2
    exact Nat.dvd_trans hd (by refine ⟨(j+3)*(j+1),?_⟩; grind)
  · have h4 : 4 ∣ j+1 := ⟨j/4+1,by omega⟩
    have h2 : 2 ∣ j+3 := ⟨2*(j/4)+3,by omega⟩
    have hd := Nat.mul_dvd_mul h4 h2
    exact Nat.dvd_trans hd (by refine ⟨(j+4)*(j+2),?_⟩; grind)

theorem factorial_eight (n : Nat) : 2^(3*(n/4)) ∣ fact n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n<4
    · have hp : n/4=0 := by omega
      rw [hp]; simp
    · let j := n-4
      have hj : n=j+4 := by omega
      have hd := ih j (by omega)
      have hp : 3*(n/4)=3*(j/4)+3 := by omega
      rw [hp,Nat.pow_add,hj]
      have he := Nat.mul_dvd_mul (four_dvd j) hd
      rw [Nat.mul_comm] at he
      simpa [fact,Nat.mul_assoc] using he

theorem longfactor (k : Nat) (h : 3≤k) : 2^((k+3)/4) ∣ fact (k-1) :=
  Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) (factorial_two (k-1))
theorem longfactor_strong (k : Nat) (h : 5≤k) : 2^((k+3)/4+1) ∣ fact (k-1) :=
  Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) (factorial_eight (k-1))

def arrangements (ls : List Nat) : Nat := (ls.map (fun k => fact (k-1))).prod

theorem arr_dvd (ls : List Nat) (h : ∀ k ∈ ls, 3≤k) : 2^((ls.sum+3)/4) ∣ arrangements ls := by
  induction ls with
  | nil => decide
  | cons k ks ih =>
    have hk : 3≤k := h k (by simp)
    have hs : ∀ x∈ks,3≤x := fun x hx => h x (by simp [hx])
    have hd := Nat.mul_dvd_mul (longfactor k hk) (ih hs)
    rw [←Nat.pow_add] at hd
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by simp; omega)) hd

theorem arr_strong (ls : List Nat) (h : ∀ k ∈ ls, 3≤k) (hg : ∃ k∈ls,5≤k) :
    2^((ls.sum+3)/4+1) ∣ arrangements ls := by
  induction ls with
  | nil => simp at hg
  | cons k ks ih =>
    have hk : 3≤k := h k (by simp)
    have hs : ∀ x∈ks,3≤x := fun x hx => h x (by simp [hx])
    by_cases hbig : 5≤k
    · have hd := Nat.mul_dvd_mul (longfactor_strong k hbig) (arr_dvd ks hs)
      rw [←Nat.pow_add] at hd
      exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by simp; omega)) hd
    · have htail : ∃ x∈ks,5≤x := by
        obtain ⟨x,hx,hxx⟩ := hg
        have hh : x=k ∨ x∈ks := by simpa using hx
        rcases hh with hh|hh
        · omega
        · exact ⟨x,hh,hxx⟩
      have hd := Nat.mul_dvd_mul (longfactor k hk) (ih hs htail)
      rw [←Nat.pow_add] at hd
      exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by simp; omega)) hd

def lc (ls : List Nat) : Nat := ls.foldr Nat.lcm 1

theorem member_dvd_lc (ls : List Nat) (k : Nat) (h : k∈ls) : k ∣ lc ls := by
  induction ls with
  | nil => simp at h
  | cons x xs ih =>
    have hh : k=x ∨ k∈xs := by simpa using h
    rcases hh with hh|hh
    · subst k; exact Nat.dvd_lcm_left x (lc xs)
    · exact Nat.dvd_trans (ih hh) (Nat.dvd_lcm_right x (lc xs))

-- Binomial coefficients by Pascal recurrence. Only parity at k=3 is needed.
def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)

theorem choose_four_three (n : Nat) : choose (n+4) 3=choose n 3+4*choose n 2+6*choose n 1+4 := by
  simp [choose]; omega

theorem choose_three_parity (n : Nat) : choose n 3%2=(if n%4=3 then 1 else 0) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n<4
    · have hh : n=0 ∨ n=1 ∨ n=2 ∨ n=3 := by omega
      rcases hh with h|h|h|h <;> subst n <;> decide
    · let j := n-4
      have hj : n=j+4 := by omega
      have hp := ih j (by omega)
      rw [hj,choose_four_three]
      have hh : (choose j 3+4*choose j 2+6*choose j 1+4)%2=choose j 3%2 := by omega
      rw [hh,hp]
      have hm : (j+4)%4=j%4 := by omega
      rw [hm]

def triplePartitions (r : Nat) := fact (3*r)/(6^r*fact r)
def tripleSupports (n r : Nat) := choose n (3*r)*triplePartitions r

theorem small_triple_support_even (n r : Nat) (hr : 0<r) (hsmall : n%4+r<4) :
    2 ∣ tripleSupports n r := by
  have hh : r=1 ∨ r=2 ∨ r=3 := by omega
  rcases hh with h|h|h <;> subst r
  · have hch := choose_three_parity n
    have hne : ¬n%4=3 := by omega
    rw [ite_eq_right hne] at hch
    have hd : 2 ∣ choose n 3 := Nat.dvd_iff_mod_eq_zero.mpr hch
    exact Nat.dvd_mul_right_of_dvd hd _
  · exact Nat.dvd_mul_left_of_dvd (by decide : 2 ∣ triplePartitions 2) _
  · exact Nat.dvd_mul_left_of_dvd (by decide : 2 ∣ triplePartitions 3) _

theorem all_three_sum (ls : List Nat) (h : ∀ x∈ls,x=3) : ls.sum=3*ls.length := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp [hx,hh]; omega

theorem all_three_arr (ls : List Nat) (h : ∀ x∈ls,x=3) : arrangements ls=2^ls.length := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp [arrangements,hx,fact,Nat.pow_succ] at *
    rw [hh]; grind

structure Class where
  remaining : Nat
  lengths : List Nat
  blocks : Nat

def Valid (n : Nat) (c : Class) : Prop :=
  c.remaining+c.lengths.sum=n ∧ (∀ k∈c.lengths,3≤k) ∧ c.lengths≠[] ∧
  ((∀ k∈c.lengths,k=3) → c.blocks=tripleSupports n c.lengths.length)

def signOdd (ls : List Nat) : Bool := ((ls.map (fun k => k-1)).sum%2==1)
def count (c : Class) := if signOdd c.lengths then e c.remaining else o c.remaining
def contribution (c : Class) := c.blocks*arrangements c.lengths*Nat.lcm 2 (lc c.lengths)*count c

theorem count_dvd (c : Class) : 2^(c.remaining/4) ∣ count c := by
  unfold count
  split
  · exact (involution_dvd c.remaining).1
  · exact (involution_dvd c.remaining).2

theorem nonempty_dvd (n : Nat) (c : Class) (h : Valid n c) : 2^(n/4+2) ∣ contribution c := by
  obtain ⟨ht,hls,hne,hblocks⟩ := h
  have hcount := count_dvd c
  have hlcm : 2 ∣ Nat.lcm 2 (lc c.lengths) := Nat.dvd_lcm_left _ _
  have harr := arr_dvd c.lengths hls
  by_cases hbig : ∃ k∈c.lengths,5≤k
  · have hs := arr_strong c.lengths hls hbig
    have hd := Nat.mul_dvd_mul (Nat.dvd_mul_left_of_dvd hs c.blocks) hlcm
    have hf := Nat.mul_dvd_mul hd hcount
    change (2^((c.lengths.sum+3)/4+1)*2)*2^(c.remaining/4) ∣ contribution c at hf
    rw [←Nat.pow_succ,←Nat.pow_add] at hf
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hf
  by_cases hfour : 4∈c.lengths
  · have h4 := Nat.dvd_trans (member_dvd_lc _ _ hfour) (Nat.dvd_lcm_right 2 (lc c.lengths))
    have hd := Nat.mul_dvd_mul (Nat.dvd_mul_left_of_dvd harr c.blocks) h4
    have hf := Nat.mul_dvd_mul hd hcount
    change (2^((c.lengths.sum+3)/4)*2^2)*2^(c.remaining/4) ∣ contribution c at hf
    rw [←Nat.pow_add,←Nat.pow_add] at hf
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hf
  have hall : ∀ k∈c.lengths,k=3 := by
    intro k hk
    have hh := hls k hk
    have hn : ¬5≤k := fun h5 => hbig ⟨k,hk,h5⟩
    have h4 : k≠4 := fun he => hfour (he ▸ hk)
    omega
  have hsum := all_three_sum c.lengths hall
  have harr' := all_three_arr c.lengths hall
  have hpos : 0<c.lengths.length := by
    cases he : c.lengths with
    | nil => exact False.elim (hne he)
    | cons x xs => simp
  by_cases hlarge : 4≤n%4+c.lengths.length
  · have hd : 2^c.lengths.length ∣ arrangements c.lengths := ⟨1,by simp [harr']⟩
    have hf := Nat.mul_dvd_mul (Nat.mul_dvd_mul (Nat.dvd_mul_left_of_dvd hd c.blocks) hlcm) hcount
    change (2^c.lengths.length*2)*2^(c.remaining/4) ∣ contribution c at hf
    rw [←Nat.pow_succ,←Nat.pow_add] at hf
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hf
  · have hb : 2 ∣ c.blocks := by
      rw [hblocks hall]
      exact small_triple_support_even n c.lengths.length hpos (by omega)
    have hd := Nat.mul_dvd_mul hb harr
    have hf := Nat.mul_dvd_mul (Nat.mul_dvd_mul hd hlcm) hcount
    change ((2*2^((c.lengths.sum+3)/4))*2)*2^(c.remaining/4) ∣ contribution c at hf
    rw [Nat.mul_comm 2 (2^((c.lengths.sum+3)/4)),←Nat.pow_succ,←Nat.pow_succ,←Nat.pow_add] at hf
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hf

def extraSum (cs : List Class) := (cs.map contribution).sum

theorem extra_dvd (n : Nat) (cs : List Class) (h : ∀ c∈cs,Valid n c) : 2^(n/4+2) ∣ extraSum cs := by
  induction cs with
  | nil => exact Nat.dvd_zero _
  | cons c cs ih =>
    exact Nat.dvd_add (nonempty_dvd n c (h c (by simp))) (ih (fun x hx => h x (by simp [hx])))

theorem sharp_odd_sum (n : Nat) (cs : List Class) (h : ∀ c∈cs,Valid n c) :
    (2*o n+extraSum cs)%2^(n/4+2) = (if n%8<2 then 0 else 2^(n/4+1)) := by
  have hd := Nat.dvd_iff_mod_eq_zero.mp (extra_dvd n cs h)
  rw [Nat.add_mod,hd,Nat.add_zero,Nat.mod_mod]
  obtain ⟨a,b,he,ho,ha,hb⟩ := normalized n
  rw [ho]
  have heq : 2*2^(n/4)*b=2^(n/4+1)*b := by rw [Nat.pow_succ,Nat.mul_comm (2^(n/4)) 2]
  rw [←Nat.mul_assoc,heq,Nat.pow_succ 2 (n/4+1),Nat.mul_mod_mul_left,hb]
  by_cases hh : n%8<2
  · have h1 : n%4<2 := by omega
    have h2 : (n/4)%2=0 := by omega
    rw [ite_eq_left hh,ite_eq_left h1,h2,Nat.mul_zero]
  · rw [ite_eq_right hh]
    by_cases h1 : n%4<2
    · have h2 : (n/4)%2=1 := by omega
      rw [ite_eq_left h1,h2,Nat.mul_one]
    · rw [ite_eq_right h1,Nat.mul_one]

#print axioms normalized
#print axioms involution_dvd
#print axioms longfactor_strong
#print axioms choose_three_parity
#print axioms nonempty_dvd
#print axioms sharp_odd_sum
end SymmetricPsiSharp3
