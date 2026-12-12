import Std

set_option maxHeartbeats 0
namespace LadderTail3

def reps : Array (Nat × Nat × Nat) := #[(0,0,0),(0,4,1),(3,5,0),(1,0,0),(1,4,1),(4,5,0),(2,0,0),(0,6,0),(5,5,0),(3,0,0),(1,6,0),(0,0,4),(4,0,0),(2,6,0),(0,1,0),(5,0,0),(3,6,0),(1,1,0),(6,0,0),(4,6,0),(2,1,0),(7,0,0),(0,0,1),(3,1,0),(8,0,0),(1,0,1),(4,1,0),(9,0,0),(0,2,0),(5,1,0),(10,0,0),(1,2,0),(6,1,0),(0,0,5),(2,2,0),(7,1,0),(0,1,1),(3,2,0),(8,1,0),(1,1,1),(4,2,0),(9,1,0),(0,3,0),(5,2,0),(0,0,2),(1,3,0),(6,2,0),(1,0,2),(2,3,0),(7,2,0),(0,2,1),(3,3,0),(8,2,0),(1,2,1),(4,3,0),(0,0,6),(0,4,0),(5,3,0),(0,1,2),(1,4,0),(6,3,0),(1,1,2),(2,4,0),(7,3,0),(0,3,1),(3,4,0),(0,0,3),(1,3,1),(4,4,0),(1,0,3),(0,5,0),(5,4,0),(0,2,2),(1,5,0),(6,4,0),(1,2,2),(2,5,0)]
def rep (r : Fin 77) : Nat × Nat × Nat := reps[r.val]!
def cert (r : Fin 77) : Prop :=
  let (a,b,c) := rep r
  let w := 3*a+14*b+22*c
  w%77=r.val ∧ w≤132 ∧ 77*(4*a+7*b+8*c)≤14*w+3122

theorem residue : ∀ r : Fin 77, cert r := by
  unfold cert
  decide +kernel

theorem deficit (S D : Int) (hD : 56≤D) (hcap : 14*D+3122≤77*(S-10)) :
    ∃ a b c t u : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ 0≤t ∧ 0≤u ∧
      D=3*a+14*b+22*c+77*t ∧ S=10+4*a+7*b+8*c+14*t+u := by
  let r : Fin 77 := ⟨(D%77).toNat, by omega⟩
  rcases he : rep r with ⟨a,b,c⟩
  have h := residue r
  unfold cert at h
  rw [he] at h
  simp only at h
  have hr : (r.val : Int)=D%77 := by dsimp [r]; omega
  let W : Int := 3*(a:Int)+14*(b:Int)+22*(c:Int)
  have hw : W%77=D%77 ∧ W≤132 ∧ 77*(4*(a:Int)+7*(b:Int)+8*(c:Int))≤14*W+3122 := by
    dsimp [W];omega
  let t : Int := (D-W)/77
  have ht : 0≤t ∧ D=W+77*t := by dsimp [t];omega
  let u := S-10-4*(a:Int)-7*(b:Int)-8*(c:Int)-14*t
  have hu : 0≤u := by dsimp [u];omega
  exact ⟨a,b,c,t,u,by omega,by omega,by omega,ht.1,hu,by omega,by omega⟩

theorem nat_min (P : Nat -> Prop) (h : ∃ j, P j) :
    ∃ j, P j ∧ ∀ i, i<j -> ¬P i := by
  classical
  obtain ⟨j,hj⟩ := h
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases hsmall : ∃ i, i<j ∧ P i
    · obtain ⟨i,hi,hpi⟩ := hsmall
      exact ih i hi hpi
    · exact ⟨j,hj,fun i hi hpi => hsmall ⟨i,hi,hpi⟩⟩

def U2 (S : Int) : Int := S*(S-1)-124
def dmax (S : Int) : Int := (77*(S-10)-3122)/14
def L2 (S : Int) : Int := S*(S-1)-12-2*dmax S

theorem baseL : L2 73 = 4998 := by decide

theorem overlap (S : Int) (hs : 74≤S) : L2 S≤U2 (S-1)+2 := by
  have hd : S+54≤dmax S := by unfold dmax;omega
  unfold L2 U2
  grind

theorem prod_even (s : Int) : (s*(s-1))%2=0 := by
  rw [Int.mul_emod,Int.sub_emod]
  have h : s%2=0 ∨ s%2=1 := by omega
  rcases h with h | h <;> rw [h] <;> decide

theorem interval (C : Int) (hC : 2499≤C) :
    ∃ S : Int, 73≤S ∧ L2 S≤2*C ∧ 2*C≤U2 S := by
  let P (j : Nat) := 2*C≤U2 (73+(j:Int))
  have hex : ∃ j,P j := by
    refine ⟨C.toNat,?_⟩
    have hc : (C.toNat:Int)=C := by omega
    dsimp [P,U2];rw [hc]
    have hc2 : 0≤C*C := Int.mul_nonneg (by omega) (by omega)
    grind
  obtain ⟨j,hj,hm⟩ := nat_min P hex
  let S : Int := 73+j
  have hS : 73≤S := by dsimp [S];omega
  have hU : 2*C≤U2 S := hj
  refine ⟨S,hS,?_,hU⟩
  by_cases hz : j=0
  · have hh : S=73 := by dsimp [S];omega
    rw [hh,baseL];omega
  · have hprev : ¬P (j-1) := hm (j-1) (by omega)
    have he : (73+(j-1:Nat):Int)=S-1 := by dsimp [S];omega
    dsimp [P] at hprev
    rw [he] at hprev
    have hl := overlap S (by dsimp [S];omega)
    have hp := prod_even (S-1)
    unfold U2 at hprev hl
    omega

theorem all_tail (C : Int) (hC : 2499≤C) :
    ∃ S a b c t u : Int, 73≤S ∧ 0≤a ∧ 0≤b ∧ 0≤c ∧ 0≤t ∧ 0≤u ∧
      S=10+4*a+7*b+8*c+14*t+u ∧
      2*C+2*(6+3*a+14*b+22*c+77*t)=S*(S-1) := by
  obtain ⟨S,hS,hL,hU⟩ := interval C hC
  let D := (S*(S-1)-2*C)/2-6
  have he := prod_even S
  have hD : 56≤D := by dsimp [D];unfold U2 at hU;omega
  have hcap : 14*D+3122≤77*(S-10) := by
    dsimp [D];unfold L2 dmax at hL;omega
  obtain ⟨a,b,c,t,u,ha,hb,hc,ht,hu,hd,hbud⟩ := deficit S D hD hcap
  exact ⟨S,a,b,c,t,u,hS,ha,hb,hc,ht,hu,hbud,by dsimp [D] at hd;omega⟩

#print axioms residue
#print axioms deficit
#print axioms interval
#print axioms all_tail
end LadderTail3
