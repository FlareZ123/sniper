import Std

set_option maxHeartbeats 0
namespace ThresholdNorm32

abbrev State := Int × Int
abbrev Run := Bool × Int -- false = isolate; true = dominate

def step (r : Run) (x : Int) (s : State) : State :=
  if r.1 then ((x+1)*s.1-r.2*s.2,(x+1)*s.2)
  else (x*s.1,r.2*s.1+x*s.2)

def runAll : List Run → Int → State → State
  | [], _, s => s
  | r::rs, x, s => runAll rs x (step r x s)

def eval (rs : List Run) (x : Int) : State := runAll rs x (1,1)

def cross (x : Int) (s s' : State) : Int := x*s'.1*s.2+(x+1)*s.1*s'.2

theorem cross_step (r : Run) (x : Int) (s s' : State) :
  cross x (step r x s) (step r (-x-1) s') = -(x*(x+1))*cross x s s' := by
  rcases r with ⟨b,k⟩
  rcases s with ⟨P,V⟩
  rcases s' with ⟨P',V'⟩
  cases b <;> simp [step,cross] <;> grind

theorem cross_runs (rs : List Run) (x : Int) (s s' : State) :
  cross x (runAll rs x s) (runAll rs (-x-1) s') = (-(x*(x+1)))^rs.length*cross x s s' := by
  induction rs generalizing s s' with
  | nil => simp [runAll]
  | cons r rs ih =>
    simp only [runAll,List.length_cons]
    rw [ih,cross_step,Int.pow_succ]
    grind

theorem transfer_norm (rs : List Run) (x : Int) :
  cross x (eval rs x) (eval rs (-x-1)) = (-(x*(x+1)))^rs.length*(2*x+1) := by
  unfold eval
  rw [cross_runs]
  unfold cross
  grind

def F (t x : Int) (s : State) : Int := (4*x+2-t)*s.1-t*s.2
def H (t x : Int) (s : State) : Int := (t+2)*(2*x+1)*s.1+x*F t x s

theorem raw_norm (t x : Int) (s s' : State) :
  H t x s * H t (-x-1) s' =
    t*(t+2)*(2*x+1)*cross x s s' - x*(x+1)*F t x s*F t (-x-1) s' := by
  rcases s with ⟨p,v⟩
  rcases s' with ⟨p',v'⟩
  unfold H F cross
  grind

theorem all_run_norm (rs : List Run) (t x : Int) :
  H t x (eval rs x)*H t (-x-1) (eval rs (-x-1)) =
    t*(t+2)*(2*x+1)^2*(-(x*(x+1)))^rs.length-
      x*(x+1)*F t x (eval rs x)*F t (-x-1) (eval rs (-x-1)) := by
  rw [raw_norm,transfer_norm]
  grind

def R (t x k : Int) (s : State) : Int := (4*x+t+2)*(step (true,k) x s).1-t*x*s.2

theorem last_D_divides (t x k : Int) (s : State) :
  H t x (step (true,k) x s)=(x+1)*R t x k s := by
  rcases s with ⟨p,v⟩
  simp [H,F,R,step]
  grind

theorem norm_terminal (t x k : Int) (rs : List Run) (hx : x*(x+1)≠0) :
  R t x k (eval rs x)*R t (-x-1) k (eval rs (-x-1)) =
    F t x (step (true,k) x (eval rs x))*F t (-x-1) (step (true,k) (-x-1) (eval rs (-x-1)))+
      t*(t+2)*(2*x+1)^2*(-(x*(x+1)))^rs.length := by
  let s := eval rs x
  let s' := eval rs (-x-1)
  let z := x*(x+1)
  have h := raw_norm t x (step (true,k) x s) (step (true,k) (-x-1) s')
  rw [last_D_divides,last_D_divides,cross_step] at h
  have hn : cross x s s'=(-z)^rs.length*(2*x+1) := transfer_norm rs x
  rw [hn] at h
  have hp : (-z)*(R t x k s*R t (-x-1) k s') =
      (-z)*(F t x (step (true,k) x s)*F t (-x-1) (step (true,k) (-x-1) s')+
        t*(t+2)*(2*x+1)^2*(-z)^rs.length) := by
    dsimp [z] at h ⊢
    grind
  exact Int.eq_of_mul_eq_mul_left (by dsimp [z]; omega) hp

#print axioms cross_step
#print axioms cross_runs
#print axioms transfer_norm
#print axioms raw_norm
#print axioms all_run_norm
#print axioms last_D_divides
#print axioms norm_terminal
end ThresholdNorm32
