import sys,math,hashlib,collections,re
sys.set_int_max_str_digits(0)
N=1000000; Q=8192
lo=[(i**Q).bit_length()-1 for i in range(1,21)]; hi=[l+int(i**Q != 1<<l) for i,l in zip(range(1,21),lo)]
print('LO',lo);print('HI',hi)
s=bytearray(b'\x01')*(N+1);s[:2]=b'\x00\x00'
for p in range(2,math.isqrt(N)+1):
 if s[p]:s[p*p::p]=b'\x00'*((N-p*p)//p+1)
P=[p for p in range(2,N+1) if s[p]]
pts=[tuple(map(int,m.groups())) for m in re.finditer(r'^LEAF (\d+) (\d+) (\d+) (\d+)$',open(sys.argv[1]).read(),re.M)]
def factors(n,k):
 h=collections.Counter();f=[]
 for p in P:
  if p>n:break
  # Kummer borrow recurrence in base p: count digit subtraction borrows.
  a,b=n,k;borrow=0;e=0
  while a or b or borrow:
   borrow=int(a%p<b%p+borrow);e+=borrow;a//=p;b//=p
  if e:h[e]+=1;f.append((p,e))
 return h,f
results=[]
for n,k,L,U in pts:
 h,f=factors(n,k); assert L==sum(lo[e]*c for e,c in h.items()); assert U==sum(hi[e]*c for e,c in h.items())
 val=math.prod((e+1)**c for e,c in h.items())
 results.append((val,n,k,h,f))
results.sort(reverse=True,key=lambda x:x[0]);top=results[0][0]
for val,n,k,h,f in results:
 print(n,k,'ratio',str(__import__('fractions').Fraction(val,top)),'exponents',dict(sorted(h.items())))
assert results[1][0]*2>top
for val,n,k,h,f in results[:2]:
 fc=collections.Counter()
 for e,c in h.items():
  a=e+1
  for p in range(2,21):
   while a%p==0:fc[p]+=c;a//=p
  assert a==1
 print('EXACT',n,k,dict(fc),'digits',len(str(val)), 'decimal sha256',hashlib.sha256(str(val).encode()).hexdigest(),'prime exp sha256',hashlib.sha256(''.join(f'{p}^{e}\n' for p,e in f).encode()).hexdigest())
