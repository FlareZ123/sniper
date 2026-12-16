// C++20. Exact exhaustive census of tight double-Hall systems and *all*
// row-saturating first matchings. No timeouts, random sampling or symmetry
// assumption other than permuting interchangeable row labels.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint32_t;
using Count = uint64_t;
struct Census {
  int n,m; U full; std::vector<U> opts,rows; std::vector<int> mat;
  Count systems=0,good=0,matchings=0,rawDead=0;
  bool P() const {
    for (U t=full;t;t=(t-1)&full) {
      int h=0; for(U e:rows) h+=std::popcount(e&t)>=2;
      if(h+1<std::popcount(t)) return false;
    } return true;
  }
  bool extend(int u,U visited,int root) const {
    if(visited==full) return u==root;
    if(u==root) return false;
    U choices=rows[mat[u]]&~visited;
    while(choices){int v=std::countr_zero(choices);choices&=choices-1;
      if(extend(v,visited|(1u<<v),root)) return true;
    } return false;
  }
  bool allMatchings(int i,U used) {
    if(i==m){++matchings;int root=std::countr_zero(full^used);
      for(int u=0;u<n;++u) if(extend(u,1u<<u,root))return true;
      std::cerr<<"Fixed matching fails: ";for(U e:rows)std::cerr<<e<<' ';
      std::cerr<<" mat=";for(int e:mat)std::cerr<<e<<' ';std::cerr<<'\n';return false;
    }
    U choices=rows[i]&~used;
    while(choices){int v=std::countr_zero(choices);choices&=choices-1;
      mat[v]=i;if(!allMatchings(i+1,used|(1u<<v)))return false;mat[v]=-1;
    }return true;
  }
  bool check(){++systems;if(!P())return true;++good;
    // Intersect all tight sets meeting each row at least twice.
    std::vector<U> safe=rows;
    for(U t=full;t;t=(t-1)&full){int h=0;for(U e:rows)h+=std::popcount(e&t)>=2;
      if(h+1==std::popcount(t))for(int i=0;i<m;++i)
        if(std::popcount(rows[i]&t)>=2)safe[i]&=t;
    }
    if(std::all_of(safe.begin(),safe.end(),[](U x){return x==0;}))++rawDead;
    mat.assign(n,-1);Count before=matchings;
    return allMatchings(0,0)&&matchings>before;
  }
  bool enumerate(int i,int start){if(i==m)return check();
    for(int j=start;j<(int)opts.size();++j){rows.push_back(opts[j]);
      if(!enumerate(i+1,j))return false;rows.pop_back();}return true;
  }
  explicit Census(int N):n(N),m(N-1),full((1u<<N)-1){
    for(U t=1;t<=full;++t)if(std::popcount(t)>=2)opts.push_back(t);
  }
};
int main(){for(int n=2;n<=6;++n){Census c(n);if(!c.enumerate(0,0))return 1;
  std::cout<<"n="<<n<<" systems="<<c.systems<<" good="<<c.good<<" matchings="<<c.matchings<<" raw_dead="<<c.rawDead<<std::endl;
}}
