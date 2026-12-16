import Std

namespace Sniper27.Euclid

structure State where
  A : Int
  B : Int
  a : Int
  b : Int
  deriving DecidableEq, Repr

def pos (s : State) : Prop := 0 < s.A ∧ 0 < s.B ∧ 0 < s.a ∧ 0 < s.b

def M (s : State) : Int := s.A*s.b+s.B*s.a

def qa (s : State) : Int := s.A*s.a

def qb (s : State) : Int := s.B*s.b

def qu (s : State) : Int := s.B*s.a-s.A*s.b -- twice u

def L (s : State) : State := ⟨s.A,s.A+s.B,s.a,s.b-s.a⟩
def R (s : State) : State := ⟨s.A+s.B,s.B,s.a-s.b,s.b⟩
def invL (s : State) : State := ⟨s.A,s.B-s.A,s.a,s.b+s.a⟩
def invR (s : State) : State := ⟨s.A-s.B,s.B,s.a+s.b,s.b⟩
def rev (s : State) : State := ⟨s.a,s.b,s.A,s.B⟩
def mir (s : State) : State := ⟨s.B,s.A,s.b,s.a⟩

theorem discriminant (s : State) : qu s * qu s + 4*qa s*qb s=M s*M s := by
  cases s
  simp [qu,qa,qb,M]
  grind

theorem L_M (s : State) : M (L s)=M s := by cases s; simp [M,L]; grind

theorem R_M (s : State) : M (R s)=M s := by cases s; simp [M,R]; grind

theorem L_coeff (s : State) : qa (L s)=qa s ∧ qu (L s)=qu s+2*qa s ∧ qb (L s)=qb s-qa s-qu s := by
  cases s; simp [L,qa,qb,qu]; grind

theorem R_coeff (s : State) : qa (R s)=qa s+qu s-qb s ∧ qu (R s)=qu s-2*qb s ∧ qb (R s)=qb s := by
  cases s; simp [R,qa,qb,qu]; grind

theorem L_iff (s : State) (h : pos s) : pos (L s) ↔ s.a<s.b := by
  simp [pos,L] at *; omega

theorem R_iff (s : State) (h : pos s) : pos (R s) ↔ s.b<s.a := by
  simp [pos,R] at *; omega

theorem L_decrease (s : State) (h : pos s) : (L s).a+(L s).b<s.a+s.b := by
  simp [pos,L] at *; omega

theorem R_decrease (s : State) (h : pos s) : (R s).a+(R s).b<s.a+s.b := by
  simp [pos,R] at *; omega

theorem invL_L (s : State) : invL (L s)=s := by cases s; simp [invL,L] <;> omega
theorem invR_R (s : State) : invR (R s)=s := by cases s; simp [invR,R] <;> omega

theorem reversal_L (s : State) : rev (L s)=invL (rev s) := by cases s; simp [rev,L,invL] <;> omega
theorem reversal_R (s : State) : rev (R s)=invR (rev s) := by cases s; simp [rev,R,invR] <;> omega

theorem mirror_L (s : State) : mir (L s)=R (mir s) := by cases s; simp [mir,L,R] <;> omega
theorem mirror_R (s : State) : mir (R s)=L (mir s) := by cases s; simp [mir,L,R] <;> omega

theorem rev_coeff (s : State) : qa (rev s)=qa s ∧ qb (rev s)=qb s ∧ qu (rev s)= -qu s := by
  cases s; simp [rev,qa,qb,qu]; grind

-- At modulus two, nonzero factor parity vectors and vanishing determinant
-- force the two vectors to coincide. This is the exact step permitting
-- Euclidean-run parity to be read from the smaller ordinary remainder.
theorem parity_vectors (A B a b : Int)
    (hAB : A%2=1 ∨ B%2=1) (hab : a%2=1 ∨ b%2=1)
    (hM : (A*b+B*a)%2=0) :
    A%2=a%2 ∧ B%2=b%2 ∧ (A*a)%2=a%2 ∧ (B*b)%2=b%2 := by
  rw [Int.add_emod, Int.mul_emod A b, Int.mul_emod B a] at hM
  rw [Int.mul_emod A a, Int.mul_emod B b]
  have hA : A%2=0 ∨ A%2=1 := by omega
  have hB : B%2=0 ∨ B%2=1 := by omega
  have ha : a%2=0 ∨ a%2=1 := by omega
  have hb : b%2=0 ∨ b%2=1 := by omega
  rcases hA with hA|hA <;> rcases hB with hB|hB <;>
    rcases ha with ha|ha <;> rcases hb with hb|hb <;>
    simp_all

-- A divisibility witness formulation of the modular-inverse invariant.
-- z is the initial source numerator; d is the constant determinant M.
def con (s : State) (z d : Int) : Prop :=
  ∃ x y : Int, s.a-z*s.A=d*x ∧ s.b+z*s.B=d*y

theorem source_con (z d : Int) : con ⟨1,1,z,d-z⟩ z d := by
  refine ⟨0,1,?_⟩
  simp

theorem con_L (s : State) (z d : Int) (h : con s z d) : con (L s) z d := by
  obtain ⟨x,y,hx,hy⟩ := h
  refine ⟨x,y-x,?_⟩
  simp [L] at *
  grind

theorem con_R (s : State) (z d : Int) (h : con s z d) : con (R s) z d := by
  obtain ⟨x,y,hx,hy⟩ := h
  refine ⟨x-y,y,?_⟩
  simp [R] at *
  grind

theorem terminal_inverse (s : State) (z d : Int) (h : con s z d)
    (ha : s.a=1) : ∃ k : Int, z*s.A-1=d*k := by
  obtain ⟨x,y,hx,hy⟩ := h
  refine ⟨-x,?_⟩
  rw [ha] at hx
  grind

-- Unique center edge at odd exponent (N>=8): in the proof one already
-- knows a=2^t, hence a/4 either 1 or positive even. This scalar step rules
-- out the latter, because an odd residual forces a=N and u=a/2.
theorem center_impossible (N a b u : Int) (hN : 8≤N) (ha : a=N)
    (hu : 2*u=a) (hb : 0<b) (h : u*u+a*b=N) : False := by
  have hp : a*b≥a := by
    have hb' : 0≤b-1 := by omega
    have ht := Int.mul_nonneg (show 0≤a by omega) hb'
    grind
  have hu' : 4≤u := by omega
  have hs : 0<u*u := Int.mul_pos (by omega) (by omega)
  omega

-- Doubling an odd-rational-part Pell unit preserves that odd part and
-- doubles the sqrt(2)-coefficient times an odd factor.
def pellA (A B : Int) : Int := A*A+2*B*B
def pellB (A B : Int) : Int := 2*A*B

theorem pell_square_norm (A B : Int) :
    pellA A B * pellA A B - 2*pellB A B*pellB A B = (A*A-2*B*B)*(A*A-2*B*B) := by
  simp [pellA,pellB]; grind

theorem pell_square_Aodd (A B : Int) (h : A%2=1) : pellA A B%2=1 := by
  have hb : (2*B*B)%2=0 := by
    rw [show 2*B*B=2*(B*B) by grind]
    simp
  simp [pellA, Int.add_emod, Int.mul_emod A A, h, hb]

#print axioms discriminant
#print axioms L_coeff
#print axioms R_coeff
#print axioms L_iff
#print axioms R_iff
#print axioms reversal_L
#print axioms reversal_R
#print axioms parity_vectors
#print axioms con_L
#print axioms con_R
#print axioms terminal_inverse
#print axioms center_impossible
#print axioms pell_square_norm
#print axioms pell_square_Aodd
end Sniper27.Euclid
