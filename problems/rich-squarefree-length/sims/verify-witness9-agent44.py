from pathlib import Path
w = Path(__file__).with_name("witness9-agent44.txt").read_text().strip()
palindromes = {''}
squares = []
for i in range(len(w)):
    for j in range(i+1,len(w)+1):
        v=w[i:j]
        if v==v[::-1]: palindromes.add(v)
        if len(v)%2==0 and v[:len(v)//2]==v[len(v)//2:]: squares.append((i,j))
print("length",len(w),"letters",len(set(w)),"palindromes",len(palindromes),"squares",len(squares))
assert len(w)==629 and len(set(w))==9 and len(palindromes)==630 and not squares
