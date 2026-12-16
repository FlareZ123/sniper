import Std

set_option maxHeartbeats 3000000

def M (k : Int) : Int := (2*k+1)*(2*k)*(2*k+2)
def Q (k : Int) : Int := 1-2*(2*k+1)+(k-1)*(2*k+1)*(2*k)
def G (k c z : Int) : Int := 1-2*z+(k-1)*z*(z-1)+c*z*(z-1)*(z+1)

theorem q_plus (k : Int) : Q k+1=2*k*(k+1)*(2*k-3) := by unfold Q; grind

theorem q_minus (k : Int) : Q k-1=2*(2*k+1)*(k*k-k-1) := by unfold Q; grind

theorem q_involution (k : Int) : Q k*Q k-1=M k*(2*k-3)*(k*k-k-1) := by
  have h : Q k*Q k-1=(Q k+1)*(Q k-1) := by grind
  rw [h,q_plus,q_minus]
  unfold M
  grind

theorem q_symmetry (k : Int) : Q (-k-1)=Q k-M k := by unfold Q M; grind

theorem m_symmetry (k : Int) : M (-k-1)= -M k := by unfold M; grind

theorem g0 (k c : Int) : G k c 0=1 := by unfold G; grind

theorem g1 (k c : Int) : G k c 1= -1 := by unfold G; grind

theorem gneg1 (k c : Int) : G k c (-1)=2*k+1 := by unfold G; grind

theorem gb (k c : Int) : G k c (2*k+1)=Q k+c*M k := by unfold G Q M; grind

theorem terminal_involution (k c : Int) : M k ∣ (Q k+c*M k)*(Q k+c*M k)-1 := by
  refine ⟨(2*k-3)*(k*k-k-1)+2*c*Q k+c*c*M k, ?_⟩
  have h := q_involution k
  grind

theorem pow_square_multiple (s m : Int) (h : m ∣ s*s-1) (n : Nat) :
    m ∣ s^(2*n+1)-s := by
  induction n with
  | zero => rw [show 2*0+1=1 by decide, Int.pow_one, Int.sub_self]; refine Exists.intro 0 ?_; simp
  | succ n ih =>
    obtain ⟨a,ha⟩ := h
    obtain ⟨b,hb⟩ := ih
    refine ⟨b*s*s+s*a, ?_⟩
    have he : 2*(n+1)+1=(2*n+1)+2 := by omega
    rw [he, Int.pow_add]
    have hs : s^2=s*s := by rw [Int.pow_succ, Int.pow_one]
    rw [hs]
    grind

theorem odd_power_terminal (k c : Int) (n : Nat) :
    ∃ c' : Int, (Q k+c*M k)^(2*n+1)=Q k+c'*M k := by
  obtain ⟨z,hz⟩ := pow_square_multiple (Q k+c*M k) (M k) (terminal_involution k c) n
  refine ⟨c+z,?_⟩
  grind

def F (e r k c x : Int) : Int := r+e*G k c (e*(x-r))

theorem literal_first_four (e r k c : Int) (he : e=1 ∨ e= -1)
    (hr : 1<r) (hb : 0<r+e*(2*k+1))
    (hs : Q k+c*M k= -e*r) :
    F e r k c r=r+e ∧
    F e r k c (F e r k c r)=r-e ∧
    F e r k c (F e r k c (F e r k c r))=r+e*(2*k+1) ∧
    F e r k c (F e r k c (F e r k c (F e r k c r)))=0 ∧
    r≠0 ∧ r+e≠0 ∧ r-e≠0 ∧ r+e*(2*k+1)≠0 := by
  have h0 : F e r k c r=r+e := by unfold F; have h := g0 k c; grind
  have h1 : F e r k c (r+e)=r-e := by
    have H : e*(r+e-r)=1 := by rcases he with h|h <;> rw [h] <;> grind
    unfold F
    rw [H,g1]
    grind
  have h2 : F e r k c (r-e)=r+e*(2*k+1) := by
    have H : e*(r-e-r)= -1 := by rcases he with h|h <;> rw [h] <;> grind
    unfold F
    rw [H,gneg1]
  have h3 : F e r k c (r+e*(2*k+1))=0 := by
    have H : e*(r+e*(2*k+1)-r)=2*k+1 := by rcases he with h|h <;> rw [h] <;> grind
    unfold F
    rw [H,gb,hs]
    rcases he with h|h <;> rw [h] <;> grind
  rw [h0,h1,h2,h3]
  omega

#print axioms q_plus
#print axioms q_minus
#print axioms q_involution
#print axioms q_symmetry
#print axioms m_symmetry
#print axioms g0
#print axioms g1
#print axioms gneg1
#print axioms gb
#print axioms terminal_involution
#print axioms pow_square_multiple
#print axioms odd_power_terminal
#print axioms literal_first_four
