from itertools import permutations
tuples = [(0,1,2,5),(0,1,2,6),(0,1,3,6),(0,2,3,5),(0,1,2,8),(0,2,3,6),(0,2,4,5),(0,1,2,9),(0,1,3,8),(0,1,4,7),(0,1,5,6)]
support = {int("1"+"1".join("0"*e for e in p), 2) for t in tuples for p in permutations(t)}
assert len(support)==264 and max(w.bit_length()-1 for w in support)==15
print(*sorted(support))
