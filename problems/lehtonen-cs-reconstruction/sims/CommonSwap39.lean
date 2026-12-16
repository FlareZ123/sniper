import Std

namespace CommonSwap39

def evalEdge (k N : Nat) : List (Nat × Nat) → Nat → Nat × Nat
  | [], _ => (0,0)
  | (a,b)::ws, z =>
    let (x,y) := evalEdge k N ws (z/k)
    let r := z % k
    if r+1 = k then (x,y) else
      (x + a*(N+1)^r, y + b*(N+1)^r)

def pathEnd (k N : Nat) (ws : List (Nat × Nat)) : Bool → Nat → List Nat → Option (Bool × Nat)
  | side, x, [] => some (side,x)
  | side, x, a::as =>
    if a < k^ws.length then
      let (l,r) := evalEdge k N ws a
      if side then
        if x = r then pathEnd k N ws false l as else none
      else
        if x = l then pathEnd k N ws true r as else none
    else none

def value {α : Type} (f g : Nat → α) (side : Bool) (x : Nat) := if side then g x else f x

theorem path_sound {α : Type} (k N : Nat) (ws : List (Nat × Nat)) (f g : Nat → α)
    (h : ∀ a, a < k^ws.length → f (evalEdge k N ws a).1 = g (evalEdge k N ws a).2)
    (path : List Nat) (side side' : Bool) (x y : Nat)
    (hp : pathEnd k N ws side x path = some (side',y)) :
    value f g side x = value f g side' y := by
  induction path generalizing side x with
  | nil =>
    simp [pathEnd] at hp
    rcases hp with ⟨rfl,rfl⟩
    rfl
  | cons a as ih =>
    by_cases ha : a < k^ws.length
    · have he := h a ha
      cases side with
      | false =>
        by_cases hx : x = (evalEdge k N ws a).1
        · simp [pathEnd,ha,hx] at hp
          subst x
          exact he.trans (ih true (evalEdge k N ws a).2 hp)
        · simp [pathEnd,ha,hx] at hp
      | true =>
        by_cases hx : x = (evalEdge k N ws a).2
        · simp [pathEnd,ha,hx] at hp
          subst x
          exact he.symm.trans (ih false (evalEdge k N ws a).1 hp)
        · simp [pathEnd,ha,hx] at hp
    · simp [pathEnd,ha] at hp

def verify (k N : Nat) (ws : List (Nat × Nat)) : List Nat → List (List Nat) → Bool
  | [], [] => true
  | x::xs, p::ps => (pathEnd k N ws false x p == some (true,x)) && verify k N ws xs ps
  | _, _ => false

theorem verify_sound {α : Type} (k N : Nat) (ws : List (Nat × Nat)) (f g : Nat → α)
    (h : ∀ a, a < k^ws.length → f (evalEdge k N ws a).1 = g (evalEdge k N ws a).2)
    (xs : List Nat) (ps : List (List Nat)) (ok : verify k N ws xs ps = true) :
    ∀ x ∈ xs, f x = g x := by
  induction xs generalizing ps with
  | nil => simp
  | cons x xs ih =>
    cases ps with
    | nil => simp [verify] at ok
    | cons p ps =>
      simp [verify] at ok
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact path_sound k N ws f g h p false true y y ok.1
      · exact ih ps ok.2 y hy

def parts : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n == 0 then [[]] else []
  | k+1, n, lo => (List.range (n+1)).flatMap fun x =>
    if lo ≤ x ∧ x*(k+1) ≤ n then (parts k (n-x) x).map (fun xs => x::xs) else []

def encode (B : Nat) : List Nat → Nat
  | [] => 0
  | a::as => if as.isEmpty then 0 else a+B*encode B as

def reps (k N : Nat) : List Nat := (parts k N 2).map (encode (N+1))

#print axioms path_sound
#print axioms verify_sound
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- minimal case k=4, m=3, t=2
def ws0 : List (Nat × Nat) := [(1,1),(1,1),(1,1),(2,3),(2,3),(3,2),(3,2)]
def cert0 : List (List Nat) := [[15984,13205,5114],[15216,9173,5098],[15200,13162,13221],[10224,9205,13162],[10208,9189,9086,13162,12926],[10176,15157,15658]]
theorem checked0 : verify 4 13 ws0 (reps 4 13) cert0 = true := by decide

-- minimal case k=5, m=4, t=2
def ws1 : List (Nat × Nat) := [(1,1),(1,1),(1,1),(1,1),(2,3),(2,3),(3,2),(3,2)]
def cert1 : List (List Nat) := [[385775,89374,93587],[373275,342325,342800],[366825,170906,169836,241871,93087],[280775,93587,89374],[186825,171206,248062,92466,89371]]
theorem checked1 : verify 5 14 ws1 (reps 5 14) cert1 = true := by decide

-- minimal case k=6, m=6, t=2
def ws2 : List (Nat × Nat) := [(1,1),(1,1),(1,1),(1,1),(1,1),(1,1),(2,3),(2,3),(3,2),(3,2)]
def cert2 : List (List Nat) := [[60064668,23141340,23505012],[58664988,55323900,55361484],[58084380,11057428,11708834],[47000988,23505012,23141340],[35222940,11708834,11057428]]
theorem checked2 : verify 6 16 ws2 (reps 6 16) cert2 = true := by decide

-- minimal case k=6, m=5, t=3
def ws3 : List (Nat × Nat) := [(1,1),(1,1),(1,1),(1,1),(1,1),(2,3),(2,3),(2,3),(3,2),(3,2),(3,2)]
def cert3 : List (List Nat) := [[362399436,314025854,132689397],[360999756,314070998,132681873],[360998460,313971508,314078594],[360719820,345934008,265371012],[350922060,285514488,265369716],[349335756,253618862,132674068],[349334460,314063301,314025926],[349289100,275444568,265368420],[359084268,204858144,204547664,345541809,285515784],[349286508,345927780,345935304],[277135596,253621490,313971508],[277134300,253620194,313971292],[277127820,275448456,345927780],[337544748,314030642,313969995],[277103664,193144693,132678775,324041211,354000535],[277130412,253618861,313971289],[204905088,273768847,344148609],[204903756,277125228,277103916,283820882,283124157],[204904944,203225370,273745524,253598154,313969974],[204903648,349273807,360050529]]
theorem checked3 : verify 6 20 ws3 (reps 6 20) cert3 = true := by decide

-- minimal case k=7, m=8, t=2
def ws4 : List (Nat × Nat) := [(1,1),(1,1),(1,1),(1,1),(1,1),(1,1),(1,1),(1,1),(2,3),(2,3),(3,2),(3,2)]
def cert4 : List (List Nat) := [[13786501575,6727520758,6778424359],[13544379933,12981311819,12986135428],[13460613845,4421599525,4513681893],[11296107543,6778424359,6727520758],[9033246677,4513681893,4421599525]]
theorem checked4 : verify 7 18 ws4 (reps 7 18) cert4 = true := by decide

-- minimal case k=7, m=6, t=3
def ws5 : List (Nat × Nat) := [(1,1),(1,1),(1,1),(1,1),(1,1),(1,1),(2,3),(2,3),(2,3),(3,2),(3,2),(3,2)]
def cert5 : List (List Nat) := [[13833443526,12508550901,6577617900],[13798854720,12507617696,12509460880],[13786458357,12184769501,4277361483],[13793089919,10524526544,10532134137],[13477672950,12509245182,12508558104],[13753559855,4270541034,4277227419],[13476849407,13396180609,13396279050],[13475139895,12183828423,12185707655],[11177870298,10532251786,12507615295],[13154255849,12508637337,12507598488],[11177454925,8877630664,8877185156,13312802282,13591377507],[8877671481,8232014569,12183828423],[8877654674,10209305297,10194991735],[8877645070,13032799663,13577969073],[6576575670,6536222119,13443574699,12486656589,4269717270]]
theorem checked5 : verify 7 21 ws5 (reps 7 21) cert5 = true := by decide

#print axioms checked0
#print axioms checked5
end CommonSwap39
