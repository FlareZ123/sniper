from itertools import product

def arcs(w,a,h,b):
    p={x:[i for i,c in enumerate(w) if c==x] for x in set(w)}
    return {(x,y) for x in p for y in p if x!=y and len(p[x])>=a+b and sum(p[x][a-1]<i<p[x][-b] for i in p[y])>=h}

def cyc(k): return {(i,(i+1)%k) for i in range(k)}
def pad(w,a,b,k):return [i for i in range(k) for _ in range(a)] + w + [i for i in range(k) for _ in range(b)]
def base(h):return [0]+[1]*h+[2]+[0]*(h-1)+[2]*(h-1)+[1,0,2,1,2]
def long(h,k):
    # a=1,b=2; all effective intervals properly crossing.
    w=[0]+[j for j in range(1,k) for _ in range(h-1)]+[0]*(h-2)
    for i in range(k):
        if i<k-1:w.append(i+1)
        else:w.append(0)
        w.append(i)
    w.extend(range(1,k))
    return w

def separated(h,k):
    # a=1,b=h+1. Chain overlaps only consecutive source spans;
    # label 0 uses all h tails inside final effective interval.
    w=[0]
    for i in range(k-1):w += [i+1]*h+[i]
    w += [0]*h+[k-1]
    w.extend(i for i in range(1,k) for _ in range(h))
    return w
n=0
for a,b,h in product(range(1,7),repeat=3):
    if h==1 and min(a,b)>=2:
        w=pad(list(map('ABC'.index,'AABABCBBCACC')),a-2,b-2,3)
    elif h>=2 and b>=2:w=pad(base(h),a-1,b-2,3)
    elif h>=2 and a>=2:w=pad(base(h),b-1,a-2,3)[::-1]
    else:continue
    assert arcs(w,a,h,b)==cyc(3),(a,h,b,w,arcs(w,a,h,b))
    n+=1
for h,k in product(range(3,10),range(3,40)):
    w=long(h,k); assert arcs(w,1,h,2)==cyc(k),(h,k,arcs(w,1,h,2))
for h,k in product(range(2,10),range(3,40)):
    w=separated(h,k); assert arcs(w,1,h,h+1)==cyc(k),(h,k,arcs(w,1,h,h+1))
print('PASS',n,'triangle instances, 259 long-cycle and 296 separated-cycle tests')
