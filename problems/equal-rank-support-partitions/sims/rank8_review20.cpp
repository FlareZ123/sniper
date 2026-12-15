// Independent direct-bitvector verification of A29's two projected obstructions.
// Arguments: column|row, shard, shard_count, matrix_file.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using U=uint32_t;
constexpr int N=18, CAP=6;
int pivot(U x){assert(x);return 31-__builtin_clz(x);}
struct Bin {
  std::array<U,N> b{}; int rank=0;
  U reduce(U x) const {for(int i=N-1;i>=0;--i) if((x>>i)&1) x^=b[i];return x;}
  bool insert(U x,int cap=CAP){x=reduce(x); if(!x)return true; if(rank==cap)return false;
    int i=pivot(x);for(U& y:b)if((y>>i)&1)y^=x;b[i]=x;++rank;return true;}
};
// Disjoint bit masks for residues 1 and 2. A zero is implicit.
struct F3 {U a=0,b=0;};
F3 sum(F3 x,F3 y){return {(x.a&~(y.a|y.b))|(y.a&~(x.a|x.b))|(x.b&y.b),
                            (x.b&~(y.a|y.b))|(y.b&~(x.a|x.b))|(x.a&y.a)};}
F3 sub(F3 x,F3 y){return sum(x,{y.b,y.a});}
struct Ter {
  std::array<F3,N> b{}; int rank=0;
  bool insert(U x){F3 v{x,0};
    for(int i=N-1;i>=0;--i){if((v.a>>i)&1)v=sub(v,b[i]);else if((v.b>>i)&1)v=sum(v,b[i]);}
    U nz=v.a|v.b;if(!nz)return true;if(rank==CAP)return false;
    int i=pivot(nz);if((v.b>>i)&1)std::swap(v.a,v.b);
    for(F3& y:b){if((y.a>>i)&1)y=sub(y,v);else if((y.b>>i)&1)y=sum(y,v);}
    b[i]=v;++rank;return true;
  }
};
using Key=std::array<U,36>;
struct Hash {size_t operator()(const Key& k) const {uint64_t h=0xcbf29ce484222325ULL;for(U x:k)h=(h^x)*0x100000001b3ULL;return h;}};
struct Search {
  std::vector<U> whole;std::vector<std::vector<U>> options;
  std::vector<std::unordered_set<Key,Hash>> dead;
  uint64_t nodes=0;
  explicit Search(std::vector<U> c):whole(std::move(c)){}
  static Key key(const Bin& a,const Bin& b,const Ter& c,const Ter& d){Key k{};int j=0;
    for(const Bin* z:{&a,&b}){int start=j;for(U x:z->b)if(x)k[j++]=x;j=start+6;}
    j=12;for(const Ter* z:{&c,&d}){int start=j;for(F3 x:z->b)if(x.a){k[j++]=x.a;k[j++]=x.b;}j=start+12;}
    return k;
  }
  bool dfs(size_t i,const Bin& ar,const Bin& ab,const Ter& tr,const Ter& tb){
    if(i==whole.size())return true;
    ++nodes;Key k=key(ar,ab,tr,tb);if(dead[i].count(k))return false;
    for(U x:options[i]){U y=whole[i]^x;if(i==0 && x>y)continue;
      Bin a=ar,b=ab;if(!a.insert(x)||!b.insert(y))continue;
      Ter c=tr,d=tb;if(!c.insert(x)||!d.insert(y))continue;
      if(dfs(i+1,a,b,c,d))return true;
    }
    dead[i].insert(k);return false;
  }
  bool run(const std::vector<U>& cols,const std::vector<std::vector<std::vector<U>>>& buckets,U p,U q){
    std::vector<std::vector<U>> o(cols.size());std::array<U,4> qs{0,p,q,p^q};int cnt=q?4:p?2:1;
    for(size_t j=0;j<cols.size();++j)for(int z=0;z<cnt;++z){const auto& a=buckets[j][qs[z]];o[j].insert(o[j].end(),a.begin(),a.end());}
    std::vector<size_t> perm(cols.size());std::iota(perm.begin(),perm.end(),0);
    std::stable_sort(perm.begin(),perm.end(),[&](size_t i,size_t j){return o[i].size()<o[j].size();});
    whole.clear();options.clear();for(size_t j:perm){whole.push_back(cols[j]);options.push_back(std::move(o[j]));}
    dead.clear();dead.resize(cols.size());return dfs(0,{},{},{},{});
  }
};
int main(int argc,char**argv){
  assert(argc==5);std::string mode=argv[1];assert(mode=="column"||mode=="row");
  int shard=std::atoi(argv[2]),nshards=std::atoi(argv[3]);assert(shard>=0&&shard<nshards);
  std::ifstream in(argv[4]);std::vector<std::string> M;std::string line;while(in>>line){assert(line.size()==22&&line.find_first_not_of("01")==std::string::npos);M.push_back(line);}assert(M.size()==26);
  std::vector<U> cols;int n;
  if(mode=="column"){
    const std::vector<int> I{1,2,3,4,5,6,7,9,11,12,14,15,16,17,18,19,20};n=I.size();
    for(int j=0;j<22;++j){U x=0;for(int i=0;i<n;++i)x|=U(M[I[i]][j]-'0')<<i;cols.push_back(x);}
  }else{
    const std::vector<int> J{0,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,21};n=J.size();
    for(int i=0;i<26;++i){U x=0;for(int j=0;j<n;++j)x|=U(M[i][J[j]]-'0')<<j;cols.push_back(x);}
  }
  Bin W;for(U x:cols)assert(W.insert(x,N));assert(W.rank==8);
  std::vector<int> free;for(int i=0;i<n;++i)if(!W.b[i])free.push_back(i);int Q=1<<free.size();
  auto quotient=[&](U x){U z=W.reduce(x),q=0;for(size_t j=0;j<free.size();++j)q|=((z>>free[j])&1)<<j;return q;};
  std::vector<std::vector<std::vector<U>>> buckets(cols.size(),std::vector<std::vector<U>>(Q));
  for(size_t j=0;j<cols.size();++j){U c=cols[j];assert(quotient(c)==0);uint64_t count=0;
    for(U x=c;;x=(x-1)&c){buckets[j][quotient(x)].push_back(x);++count;if(!x)break;}
    assert(count==(1ULL<<__builtin_popcount(c)));
  }
  uint64_t ordinal=0,done=0;Search s(cols);
  auto test=[&](U p,U q){uint64_t id=ordinal++;if(id%unsigned(nshards)!=unsigned(shard))return;
    if(s.run(cols,buckets,p,q)){std::cerr<<"SPLIT "<<mode<<" "<<id<<"\n";std::exit(1);}++done;};
  if(mode=="column"){for(U p=1;p<U(Q);++p)for(U q=p+1;q<U(Q);++q)if(q<(p^q))test(p,q);assert(ordinal==43435);}
  else{for(U p=0;p<U(Q);++p)test(p,0);assert(ordinal==1024);}
  assert(done==ordinal/unsigned(nshards)+(unsigned(shard)<ordinal%unsigned(nshards)));
  std::cout<<"PASS "<<mode<<" shard "<<shard<<"/"<<nshards<<" extensions "<<done<<" of "<<ordinal<<" nodes "<<s.nodes<<"\n";
}
