import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def F (m : Nat) := 1+(m+1)^2/4
def D (h : Nat) := (List.range 16).find? (fun k => h<=2^k) |>.getD 16
def J (h : Nat) := D h+D (D h)
def acap (h : Nat) := min (((List.range 32).find? (fun k => 4*h-5<k*k) |>.getD 32)-2) (if h%2==0 then h/2-1 else h-1)
def trim (h : Nat) := if h%2==0 then 0 else
  let t:=2*(J h-1)
  if h+1<=2*J h then min t ((h+1)/2) else t

def poly (m h l a b : Int) :=
  4*l*h+h*(m-a-b)^2+2*l*h*(m-a-b)-l*(m*m+2*m+5)
def deriv (m h l a b : Int) := 2*(h-l)*m-2*h*(a+b)+2*l*(h-1)
def gate (m h l a b : Nat) : Bool :=
  a+b<=m && poly m h l a b >= 0 && deriv m h l a b >= 0

def budget (m h l a p d : Nat) : Bool :=
  let M : Int := m; let H : Int := h; let L : Int := l
  let A : Int := a; let P : Int := p; let R : Int := d
  let c := P*M-R*A
  c>=0 && H*P*P>=L*R*R &&
  4*L*H*R*R+H*c*c+2*L*H*c*R-L*(M*M+2*M+5)*R*R>=0 &&
  2*H*c*P+2*L*H*P*R-L*(2*M+2)*R*R>=0

def seedGate (h : Nat) := gate 256 h (if h%2==0 then h/2 else h-1) (acap h) (2*J h)
def virtualGate (h : Nat) := (if h>=7 then gate 256 h h (acap h) 2 else true) &&
  (if h>=17 then gate 256 h h (acap h) 4 else true)
def budgetGate (h : Nat) := budget 256 h (h/2) (acap h+trim h) 3 4 &&
  budget (if h==33 then 608 else 600) h (h/2) (acap h+trim h) 5 7

def exactBound (c l : Nat) := let k:=c/l;let r:=c%l;1+(l-r)*(F k-1)+r*(F (k+1)-1)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem extraction_certificate : (List.range 254).all (fun n =>
  let h:=n+2;seedGate h && virtualGate h && budgetGate h) = true := by decide
#print axioms extraction_certificate

theorem exceptional_33 : (List.range 8).all (fun n => let m:=600+n;
  33*exactBound (m-acap 33-trim 33-2*m/7) 16 >= F m) = true := by decide
#print axioms exceptional_33

theorem small_virtual : (List.range 3).all (fun a =>
  gate 256 6 3 a 2 && poly 256 5 5 a 2+4*5*(F a : Int)>=0 && deriv 256 5 5 a 2 >= 0) = true := by decide
#print axioms small_virtual
