"""Explicit 78-word covers invariant under translations of weights 4, 5, 6."""
from itertools import product

QUOTIENTS={
    4:[180,152,75,108,89,224,104,166,199,179,95,165,47,25,54,230,218,31,151,154,214,32,42,150,129,10],
    5:[8,47,92,123,64,165,78,187,35,45,140,12,1,202,173,216,183,211,135,193,149,158,106,204,70,112],
    6:[22,240,104,49,42,190,229,170,13,194,61,109,126,199,44,92,146,123,174,242,182,106,72,0,56,138],
}

def lift(w, reps):
    return {tuple([t]+[(q//3**j%3+(t if j<w-1 else 0))%3
                        for j in range(5)]) for q in reps for t in range(3)}

if __name__=="__main__":
    for w,reps in QUOTIENTS.items():
        C=lift(w,reps)
        assert len(reps)==len(set(reps))==26 and len(C)==78
        assert all(tuple((c[j]+(j<w))%3 for j in range(6)) in C for c in C)
        # Direct original-space Hamming distance check, independent of quotient solver.
        distances=[min(sum(a!=b for a,b in zip(x,c)) for c in C)
                   for x in product(range(3),repeat=6)]
        assert len(distances)==729 and max(distances)==1
        print(f"weight={w} size={len(C)} covered={len(distances)} radius={max(distances)}")
