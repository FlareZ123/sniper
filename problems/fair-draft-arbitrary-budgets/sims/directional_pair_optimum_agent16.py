"""Exact replay for the sharp isolated leaf-first tail (Agent 16)."""

def negative_defect(word, counts, h, observer, target):
    H, target_seen, walk = 0, 0, []
    for i in word:
        if i == observer:
            H -= 1
        elif i == target:
            target_seen += 1
            if target_seen <= counts[target] - h:
                H += 1
        walk.append(H)
    J = None
    defect = 0
    for i, H in zip(reversed(word), reversed(walk)):
        J = H if J is None else max(J, H)
        defect += H if i in (observer, target) else J
    assert max(walk) <= 1
    return -defect

def main():
    tested = 0
    for h in range(1, 81):
        for u in range(h+1):
            # A=0, B=1, C=2.
            word = [0]*u + [1,2]*u + [1]*h + [2]*(2*h) + [0]*(h-u)
            counts = [h, h+u, 2*h+u]
            actual = tuple(negative_defect(word, counts, h, i, j)
                           for i,j in ((1,0),(0,1),(1,2),(2,1)))
            expected = ((7*h*h+h)//2+3*h*u+u,
                        u*u+(h-u)*(h-u+1)//2,
                        h*h+u, 4*h*h-2*h*u+h-2*u)
            assert actual == expected, (h,u,actual,expected)
            tested += 1
    print(f"PASS: {tested} isolated leaf-first tails, four exact formulas each")

if __name__ == "__main__":
    main()
