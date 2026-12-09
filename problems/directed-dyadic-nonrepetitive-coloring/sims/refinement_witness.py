from collections import deque
W = "000212002101202000101002112202000211112101201000011112212110001010211201102110000202111101002000201211010012110002112001011110000"
def verify(n, word):
    m = (1 << n) + 1
    assert len(word) == m
    out = [[] for _ in range(m)]
    for e in range(n + 1):
        s = 1 << e
        for i in range(0, m-s, s):
            out[i].append(i+s)
    explored = 0
    for u in range(m):
        for w in out[u]:
            seen = {(a,w) for a in range(u+1) if word[a] == word[w]}
            todo = deque(seen)
            while todo:
                x,y = todo.popleft()
                explored += 1
                assert x != u, (u,w,x,y)
                for a in out[x]:
                    if a > u: continue
                    for b in out[y]:
                        if word[a] == word[b] and (a,b) not in seen:
                            seen.add((a,b))
                            todo.append((a,b))
    return explored
if __name__ == "__main__":
    c = [(i % 3, int(w)) for i,w in enumerate(W)]
    assert [len({c[i] for i in range(len(c)) if i % 3 == r}) for r in range(3)] == [3,2,3]
    print("D_7 refinement: 8 colors; states",verify(7,c))
