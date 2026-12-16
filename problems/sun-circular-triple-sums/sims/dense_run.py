import itertools, subprocess, math, sys
# All invariant factor lists f1|...|fr, product <=59; at most one even factor.
def lists(prefix=(),product=1):
    start=prefix[-1] if prefix else 2
    for a in range(start,59//product+1):
        if prefix and a%prefix[-1]:continue
        f=prefix+(a,);m=product*a
        if sum(x%2==0 for x in f)>1:continue
        yield f
        yield from lists(f,m)
G=sorted(lists(),key=lambda f:(math.prod(f),f))
for k in (3,4):
    for f in G:
        m=math.prod(f);bound=(28 if m%2 else 43) if k==3 else (44 if m%2 else 59)
        if m-k<=3 or m>bound:continue
        subprocess.run(['./dense',str(k),*map(str,f)],check=True)
print('ALL REQUIRED GROUPS PASS',flush=True)
