# Reproduce the C8/Q8 lower-order exclusion

Use Python 3, NetworkX, SymPy, and GCC C++17 (128-bit extension).
```sh
python - <<'PY'
import networkx as nx
with open('atlas7.txt','w') as f:
    for G in nx.graph_atlas_g():
        if len(G)==7:
            print(sum(1<<(max(i,j)*(max(i,j)-1)//2+min(i,j)) for i,j in G.edges),file=f)
PY
for name in canon dom9 dom10 filter; do g++ -O3 -std=c++17 "$name.cpp" -o "$name"; done
./canon 8 atlas7.txt atlas8.txt
./canon 9 atlas8.txt atlas9.txt
./dom9 atlas9.txt dom9.txt
for i in 0 1 2 3 4 5; do ./dom10 atlas9.txt "dom10_$i.txt" "$((i*50000))" "$(((i+1)*50000))"; done
./filter 9 dom9.txt > survivors9.txt
./filter 10 dom10_*.txt > survivors10.txt
python verify.py survivors9.txt survivors10.txt
```
Expected atlas counts 1044/12346/274668; order-9 connected 261080; order-9 polynomial count 11848, octic count 1953; order-10 octic count 78253, 199 modular survivors, all reducible. Files are compact equivalent versions of the executed code: the order-9 original used Python modular factorization, and order-10 original deduplicated packed coefficient vectors. Here the same arithmetic test is applied to both orders and deduplication uses full coefficient tuples, avoiding any packing-key ambiguity. Generated data are not checked in.
