from collections import deque
n=16
f=(1<<n)-1
def forward(s,x,y): return (s^(1<<x))|(1<<y) if s>>x&1 else s
q=deque([f]); prev={f:None}
while q:
 s=q.popleft()
 if s&(s-1)==0:
  path=[];t=s
  while prev[t] is not None:t,c=prev[t];path.append(c)
  path=''.join(path[::-1]);break
 for c,t in zip('abc',[((s<<1)&f)|(s>>(n-1)),forward(s,0,3),forward(s,1,4)]):
  if t not in prev:prev[t]=(s,c);q.append(t)
assert len(path)==196
word=('c'+'a'*13)*13+'c'+'a'*12+'b'
assert len(word)==196
s=f
for c in word:
 s={'a':lambda s:((s<<1)&f)|(s>>(n-1)),'b':lambda s:forward(s,0,3),'c':lambda s:forward(s,1,4)}[c](s)
assert s.bit_count()==1
print('threshold',len(path),'explicit witness',word)
