"""Independent replay of a legal three-new-square move, previous-turn-only rule."""
D = ((1,0),(-1,0),(0,1),(0,-1))
def adj(p):
    return [(p[0]+a,p[1]+b) for a,b in D]
def blocks(s):
    return {(a,b) for a,b in s if (a+1,b) in s and (a,b+1) in s and (a+1,b+1) in s}
def moves(s,h,hor,P):
    old=blocks(s); yes=[]; no=[]
    for x in adj(h):
        if x in s: continue
        for y in adj(x):
            if y in s: continue
            C=blocks(s|{x,y})-old
            if P and any(not any(r!=a and c!=b for a,b in P) for r,c in C): continue
            if C: yes.append((x,y,C))
            elif (x[0]==y[0])!=hor: no.append((x,y,C))
    return yes or no
word=[((0,0),(0,1)),((1,1),(1,0)),((1,-1),(2,-1)),((2,0),(3,0)),((4,0),(4,1)),((3,1),(2,1))]
s=set(word[0]); h=word[0][1]; hor=True; P=set()
for i,(x,y) in enumerate(word[1:],2):
    options=moves(s,h,hor,P)
    C=next(C for a,b,C in options if (a,b)==(x,y))
    print(i, "legal alternatives",len(options),"memory",sorted(P),"new",sorted(C))
    s.update((x,y)); h=y; hor=x[0]==y[0]; P=C
assert P=={(1,0),(2,0),(3,0)}
