from pathlib import Path
def params(h):
 k=1
 while 2**k-1<h+2*k:k+=1
 d=h+2*k-(2**(k-1)-1)
 U=max(2*h+4*(k-2)+1+2**(k-2),2*h+4*(k-1)+1+d)
 return U,4*h*k+4*k*k-2*k
Q=lambda n:n*(n+1)//2
def certificate(s):
 H=7*s//5+1-s; J=s+H
 intervals=[]
 U,C=params(H)
 if U<=J: intervals.append((C,s*H,0,H))
 for l in range(1,s+1):
  if Q(l)>=l+H:intervals.append((0,s-l,l,0))
  for h in range(1,H+1):
   U,C=params(h)
   if U-h<=l and Q(l)>=C+l+H:
    intervals.append((C,s*H if h==H else (h+1)*(s-l+1)-1,l,h))
 end=-1; chosen=[]
 while end<s*H:
  poss=[a for a in intervals if a[0]<=end+1<=a[1]]
  if not poss:return None
  b=max(poss,key=lambda a:a[1]);chosen.append((b[2],b[3]));end=b[1]
 return chosen
rows=[(s,certificate(s)) for s in range(97,202)]
assert all(r for s,r in rows) and certificate(96) is None
print('rows',len(rows),'blocks',sum(len(r) for s,r in rows),'max',max(len(r) for s,r in rows))
text='''import Std

def kpos (h : Nat) : Nat := (List.range 16).find? (fun k => 2^k-1 >= max 1 h+2*k) |>.getD 16
def U (h : Nat) := let k := kpos h; max (2*h+4*(k-2)+1+2^(k-2)) (2*h+4*(k-1)+1+(h+2*k-(2^(k-1)-1)))
def C (h : Nat) := let k := kpos h; 4*h*k+4*k*k-2*k
def Q (s : Nat) := s*(s+1)/2
def HH (s : Nat) := 7*s/5+1-s
def interval (s l h : Nat) : Option (Nat × Nat) :=
  let H := HH s
  if h > H || l > s then none
  else if l == 0 then
    if h == H && U h <= s+H then some (C h, s*H) else none
  else if h == 0 then
    if Q l >= l+H then some (0,s-l) else none
  else if U h-h <= l && Q l >= C h+l+H then
    some (C h, if h == H then s*H else (h+1)*(s-l+1)-1)
  else none

def covered (s e : Nat) (rs : List (Nat × Nat)) : Bool :=
  if e > s*HH s then true else
  match rs with
  | [] => false
  | (l,h)::tail => match interval s l h with
    | none => false
    | some (lo,hi) => lo <= e && e <= hi && covered s (hi+1) tail

def certificates : List (Nat × List (Nat × Nat)) := [
'''
text+=',\n'.join('  ('+str(s)+', ['+', '.join('('+str(l)+','+str(h)+')' for l,h in r)+'])' for s,r in rows)+']\n'
text+='''
def check (s : Nat) : List (Nat × List (Nat × Nat)) → Bool
  | [] => s == 202
  | (t,rs)::tail => s == t && covered s 0 rs && check (s+1) tail

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem dense97_certificate : check 97 certificates = true := by decide

set_option maxHeartbeats 0 in
theorem dense97_monotone : (List.range 81).all (fun h => U h-h <= U (h+1)-(h+1) && C h <= C (h+1)) = true := by decide

#print axioms dense97_certificate
#print axioms dense97_monotone
'''
Path('Dense97.lean').write_text(text)
