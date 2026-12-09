w7 = ('242131213531213124213161312421312135312131242131213531357531353121312'
      '4213121353121312421316131242131213531213124213121353135753135312135313575357')
w = w7 + '8' + w7[::-1]
palindromes = {''}
squares = []
for i in range(len(w)):
    for j in range(i + 1, len(w) + 1):
        v = w[i:j]
        if v == v[::-1]:
            palindromes.add(v)
        if len(v) % 2 == 0 and v[:len(v)//2] == v[len(v)//2:]:
            squares.append((i,j))
print("w7 length", len(w7), "w8 length", len(w), "letters", len(set(w)), "palindromes", len(palindromes), "squares", len(squares))
assert len(w7) == 145 and len(w) == 291 and len(set(w)) == 8 and len(palindromes) == 292 and not squares
