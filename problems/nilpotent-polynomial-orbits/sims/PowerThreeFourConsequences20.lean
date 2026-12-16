import PowerThreeFourFull20

namespace PowerThreeFourFull20

theorem rep_index (a : Int) (n : Nat) : (a-1)∣rep a n-(n:Int) := by
  induction n with
  | zero => simp [rep]
  | succ n ih =>
    rw [rep]
    have he : 1+a*rep a n-((n+1:Nat):Int)=(rep a n-(n:Int))+(a-1)*rep a n := by
      simp; grind
    rw [he]
    exact Int.dvd_add ih ⟨_,rfl⟩

theorem terminal_index (a k c : Int) (t : Nat) (ha : a≠1)
    (h : terminal a k c=a^t) : (a-1)∣(t:Int)-(k*k-k+1) := by
  have hR := rep_terminal a k c t ha h
  have h1 : (a-1)∣rep a t-(k*k-k+1) := by
    rw [hR]
    refine ⟨a*k*(1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1))+k*(k-1)+c*a*k*(a*k-1),?_⟩
    simp [off]; grind
  have h2 := Int.dvd_sub h1 (rep_index a t)
  have he : rep a t-(k*k-k+1)-(rep a t-(t:Int))=(t:Int)-(k*k-k+1) := by omega
  rwa [he] at h2

theorem nine_terminal (c : Int) : terminal 9 (-1) c= -10791-408960*c := by
  simp [terminal,off]; grind

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem nine_initial : (408960:Int)∣(9:Int)^35+10791 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem nine_period : (45440:Int)∣(9:Int)^560-1 := by decide

theorem nine_progression (h : Nat) : (408960:Int)∣(9:Int)^(35+560*h)+10791 := by
  induction h with
  | zero => simpa using nine_initial
  | succ h ih =>
    have he : 35+560*(h+1)=35+560*h+560 := by omega
    rw [he,Int.pow_add]
    have hx : (9:Int)∣(9:Int)^(35+560*h) := by
      have he' : 35+560*h=1+(34+560*h) := by omega
      rw [he',Int.pow_add,Int.pow_one]
      exact ⟨_,rfl⟩
    obtain ⟨x,hx⟩ := hx
    obtain ⟨y,hy⟩ := nine_period
    have hprod : (408960:Int)∣(9:Int)^(35+560*h)*((9:Int)^560-1) := by
      refine ⟨x*y,?_⟩
      rw [hx,hy]; grind
    have hs := Int.dvd_add ih hprod
    have he' : (9:Int)^(35+560*h)+10791+(9:Int)^(35+560*h)*((9:Int)^560-1)=
        (9:Int)^(35+560*h)*(9:Int)^560+10791 := by grind
    rwa [he'] at hs

theorem every_even_progression (h : Nat) : ∃ cs : List Int, CoeffFirstHit cs ((3:Int)^(70+1120*h)) 4 := by
  apply (four_step_coeffs_iff _).mpr
  obtain ⟨m,hm⟩ := nine_progression h
  refine ⟨2,35+560*h,9,-1,-m,?_⟩
  refine ⟨by decide,by omega,by omega,by omega,Or.inl (by decide),by decide,?_⟩
  rw [nine_terminal]; grind

#print axioms terminal_index
#print axioms nine_progression
#print axioms every_even_progression
end PowerThreeFourFull20
