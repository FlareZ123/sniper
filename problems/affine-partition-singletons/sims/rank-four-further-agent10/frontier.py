from math import ceil
x=[]
for e in range(4,14):
 for h in range(e+4,18):
  for r in range(min(h,17-h)+1):
   d=13-e;m=17-h;c=4 if e==4 and h<=9 else 3 if e==5 and h==9 else 0
   s=max(0,h-r-c);d0=max(1,min(s,16)-e-3)
   rd=ceil(((26 if h>=11 else 25 if h>=10 else 24)-e)/8)
   if (m or not d) and r*(rd-1)<=h-e-4 and m*d0+r*max(0,rd-d0)<=d:
    if (h==16 and r==0 and e!=12) or (h==e+4 and e in [6,7,9]):continue
    x.append((e,h,r))
expected=[(4,8,0),(4,9,0),(4,16,1),(5,9,0),(5,16,1),(6,16,1),(7,15,2),(7,16,1),(8,12,0),(8,16,1),(9,16,1),(10,14,0),(10,15,1),(10,16,1),(11,15,0),(11,16,1),(12,16,0),(13,17,0)]
assert x==expected
print(len(x));print(x)
