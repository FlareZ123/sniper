"""Exact C19 lower-174 certificate, conditional on C18 and contraction/link theorem."""
from itertools import combinations
from pathlib import Path
import subprocess, tempfile
A18 = "02f 02g 035 03f 05f 06e 06f 07c 07d 07e 07f 08b 08c 08d 08e 09b 09c 09d 135 136 13f 15f 16c 16d 16e 16f 17c 17d 17e 18b 18c 19b 26c 26d 26e 26f 27b 27c 28b 28c 29b 2fh 35c 35d 35e 35f 35h 36c 36d 36e 36f 379 37a 37b 37c 38a 38b 39b 3fh 46c 479 47a 47b 47c 4fh 579 57a 57b 57c 5fh 6fh 7eg 7eh 7fh 8dg 8dh 8eg 8eh 9bh 9cg 9ch 9dg 9dh 9eg ace acg ach adg aeg beg ceg"
B18 = "03a 049 04a 058 059 068 0dg 0eg 13a 13h 148 149 14a 158 159 168 1ah 1bh 1ch 1dg 1dh 1eg 246 247 248 249 24a 257 258 268 2ah 2bg 2bh 2cf 2cg 2ch 2df 2dg 2dh 2eg 3ah 3bg 3bh 3cf 3cg 3df 49g 49h 4ae 4af 4ag 4ah 4bd 4be 4bf 4bg 4bh 4cf 4cg 4df 58g 58h 59e 59f 59g 59h 5ae 5af 5ag 5bd 5be 68f 68g 68h 69e 69f 69g 6ad 6ae 6bd 6be 79e 79f 7ad 7ae 7bd 8ac 8ad 8ae 8bd bdf"
A19 = "05f 06e 06f 07c 07d 07e 08b 08c 09b 135 136 13f 13i 14i 15f 15i 16c 16d 16e 16f 17c 17d 17e 18b 18c 19b 1fi 1gi 26c 26d 26e 26f 27b 27c 28b 28c 29b 2fh 2fi 2gi 35c 35d 35e 35f 35h 35i 36c 36d 36e 36f 379 37a 37b 37c 38a 38b 39b 3fh 3fi 46c 479 47a 47b 47c 4fh 579 57a 57b 57c 5fh 5fi 6ei 6fh 6fi 7ci 7di 7eg 7eh 7ei 7fh 7fi 8bi 8ci 8dg 8dh 8di 8eg 8eh 8ei 9bh 9bi 9cg 9ch 9ci 9dg 9dh 9di 9eg ace acg ach adg aeg beg ceg"
B19 = "02a 02b 02c 02d 02h 03a 03h 049 04a 058 059 068 0ah 0bh 0ch 0dg 0dh 0eg 13a 148 149 14a 158 159 168 1dg 1dh 1eg 246 247 248 249 24a 257 258 268 2ah 2bg 2bh 2cf 2cg 2ch 2df 2dg 2dh 2eg 3ah 3ai 3bg 3bh 3cf 3cg 3df 49g 49h 49i 4ae 4af 4ag 4ah 4ai 4bd 4be 4bf 4bg 4bh 4cf 4cg 4df 58g 58h 58i 59e 59f 59g 59h 59i 5ae 5af 5ag 5bd 5be 68f 68g 68h 68i 69e 69f 69g 6ad 6ae 6bd 6be 79e 79f 7ad 7ae 7bd 8ac 8ad 8ae 8bd bdf dgi egi"
def decode(s):
    return {tuple(int(c,19) for c in t) for t in s.split()}
def sep(t,n):
    return len(t)==3 and min(t[1]-t[0],t[2]-t[1],n+t[0]-t[2])>=2
def inter(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
def check(T,n,k):
    assert len(T)==k and all(sep(t,n) for t in T)
    assert not any(inter(x,y) for x,y in combinations(T,2))
def shrink(t):
    return tuple(sorted({0 if i==0 else i-1 for i in t}))
def contract(T):
    return {shrink(t) for t in T if sep(shrink(t),18)}
def rot(T):
    return {tuple(sorted((x-1)%18 for x in t)) for t in T}
edges=[e for e in combinations(range(2,19),2) if 1<e[1]-e[0]<16]
def link(T):
    triangles=[s for s in combinations(range(2,19),3)
               if all(t in T for t in combinations((0,1)+s,3) if sep(t,19))]
    assert len(triangles)==15
    diagonals={e for s in triangles for e in combinations(s,2) if e in edges}
    assert len(diagonals)==14
    assert not any(a<c<b<d or c<a<d<b for (a,b),(c,d) in combinations(diagonals,2))
    return diagonals
if __name__ == "__main__":
    a,b=decode(A19),decode(B19)
    for T,U in [(a,decode(A18)),(b,decode(B18))]:
        check(T,19,105)
        check(U,18,91)
        assert contract(T)==rot(U)
    assert not a&b
    inc=[sum(v in t for t in a|b) for v in range(19)]
    assert inc==[27,29,35,33,33,35,34,34,35,34,34,34,33,34,34,34,34,33,31]
    x,y=link(a),link(b)
    assert not x&y
    assert 28-max(sum(v in e for e in x|y) for v in range(2,19))==23
    mask=lambda T:sum(1<<edges.index(e) for e in T)
    assert (mask(x),mask(y))==(498460498429129230443551586359705600,14278816360970775987479264742613952)
    source=r"""
    #include <bits/stdc++.h>
    using namespace std; using U=__uint128_t; using ll=uint64_t;
    struct H{size_t operator()(U x)const{return hash<ll>()((ll)x^((ll)(x>>64)*0x9e3779b97f4a7c15ULL));}};
    U readu(string s){U x=0;for(char c:s)x=x*10+c-'0';return x;}
    int main(int argc,char**argv){
     int n=17; vector<pair<int,int>> e;
     for(int i=0;i<n;i++)for(int j=i+2;j<n;j++)if(j-i<n-1)e.emplace_back(i,j);
     int m=e.size(); vector<U> f(m);
     for(int i=0;i<m;i++)for(int j=0;j<m;j++){
       auto[a,b]=e[i];auto[c,d]=e[j];
       if((a<c&&c<b&&b<d)||(c<a&&a<d&&d<b))f[i]|=(U)1<<j;
     }
     U a=readu(argv[1]),b=readu(argv[2]);
     unordered_map<U,uint8_t,H> A,B; A.reserve(1000000); B.reserve(1000000);
     A[a]=0; B[b]=0; vector<U> x{a},y{b}; int da=0,db=0;
     while(!x.empty()&&!y.empty()){
       bool sw=x.size()>y.size(); auto &front=sw?y:x; auto &own=sw?B:A;
       auto &other=sw?A:B; int &depth=sw?db:da;
       vector<U> next; int hit=1000;
       for(U s:front)for(int j=0;j<m;j++){
         U q=(U)1<<j;if(s&q)continue;U c=s&f[j];if(!c||(c&(c-1)))continue;
         U t=s^c^q;auto k=own.emplace(t,depth+1);if(!k.second)continue;
         auto k2=other.find(t);if(k2!=other.end())hit=min(hit,depth+1+k2->second);
         next.push_back(t);
       }
       depth++;front.swap(next);
       if(hit<1000){cout<<hit<<" "<<A.size()<<" "<<B.size()<<endl;return 0;}
     }
     return 1;
    }
    """
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)
        (p/"bfs.cpp").write_text(source)
        subprocess.run(["g++","-O3","-std=c++17",str(p/"bfs.cpp"),"-o",str(p/"bfs")],check=True)
        out=subprocess.check_output([str(p/"bfs"),str(mask(x)),str(mask(y))],text=True)
    assert tuple(map(int,out.split()))==(23,1981685,1260488),out
    print("link distance 23; C19 distance >= 174; pair upper 175; global upper 176")
