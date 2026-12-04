#include <array>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <iostream>
#include <chrono>
#include <algorithm>
#include <cstdlib>
#include <cassert>
#include <string>
#include <cstring>
using U=uint64_t;
constexpr int WMAX=16, M=6, KMAX=16;
// State at stage j: all embeddings of the pattern alphabet whose first j+1 letters occur as a subsequence.
// A packed bitset is used separately for each prefix length.
template<int W> struct State { std::array<U,(M-1)*W> s{}; bool operator==(const State&o)const{return s==o.s;} };
template<int W> struct H {size_t operator()(const State<W>&s)const{U h=0x9e3779b97f4a7c15ull;for(U x:s.s){x^=x>>31;x*=0x9e3779b97f4a7c15ull;h=(h^(x^(x>>27)))*0xbf58476d1ce4e5b9ull;}return h^(h>>31);}};
U choose(int n,int k){if(k>n)return 0;U z=1;for(int j=1;j<=k;++j)z=z*(n-j+1)/j;return z;}
U fact(int n){U r=1;for(int i=1;i<=n;++i)r*=i;return r;}
// counts over any fixed alphabet of size k, not required to use all k symbols
// inclusion-exclusion converts these to surjective counts.
template<int W> U count(int n,int k,const std::vector<int>&p){
 int m=p.size(),a=*std::max_element(p.begin(),p.end())+1;
 std::array<std::array<std::array<U,W>,KMAX>,M> masks{};
 std::vector<int> emb(a);int index=0;
 auto build=[&](auto&&self,int d,int lo)->void{
  if(d==a){assert(index<W*64);for(int j=0;j<m;++j)masks[j][emb[p[j]]][index/64]|=1ull<<(index%64);++index;return;}
  for(int x=lo;x<=k-(a-d);++x){emb[d]=x;self(self,d+1,x+1);}
 };build(build,0,0);
 std::unordered_map<State<W>,U,H<W>> states,next; states[State<W>{}]=1;
 for(int d=0;d<n;++d){
  next.clear();
  // stage j below jlo has too few remaining letters to complete the pattern.
  int jlo=std::max(0,m-1-(n-(d+1)));
  int jhi=std::min(m-2,d);
  if(d==n-1){U ans=0;for(auto&[s,c]:states){for(int x=0;x<k;++x){bool bad=false;for(int z=0;z<W;++z)bad|=bool(s.s[(m-2)*W+z]&masks[m-1][x][z]);if(!bad)ans+=c;}}return ans;}
  for(auto&[s,c]:states){for(int x=0;x<k;++x){
   bool bad=false;for(int z=0;z<W;++z)bad|=bool(s.s[(m-2)*W+z]&masks[m-1][x][z]);if(bad)continue;
   State<W> t{};
   for(int j=jhi;j>=jlo;--j)for(int z=0;z<W;++z)t.s[j*W+z]=s.s[j*W+z]|(j==0?masks[0][x][z]:s.s[(j-1)*W+z]&masks[j][x][z]);
   // Drop candidates at earlier stages already matched at a later stage.
   // This is safe because a later stage dominates an earlier one for the same embedding.
   // Disabled here: nested bitsets are intentionally kept to simplify transition.
   next[t]+=c;
  }}
  states.swap(next);
  if(states.size()>15000000)throw std::runtime_error("too many states");
 }
 return 0;
}
U calc(int n,int k,const std::vector<int>&p){int a=*std::max_element(p.begin(),p.end())+1;U c=choose(k,a);if(!c){U t=1;for(int j=0;j<n;++j)t*=k;return t;}int w=(c+63)/64;switch(w){case 1:return count<1>(n,k,p);case 2:return count<2>(n,k,p);case 3:return count<3>(n,k,p);case 4:return count<4>(n,k,p);case 5:return count<5>(n,k,p);case 6:return count<6>(n,k,p);case 7:return count<7>(n,k,p);case 8:return count<8>(n,k,p);case 9:return count<9>(n,k,p);case 10:return count<10>(n,k,p);case 11:return count<11>(n,k,p);case 12:return count<12>(n,k,p);case 13:return count<13>(n,k,p);case 14:return count<14>(n,k,p);case 15:return count<15>(n,k,p);case 16:return count<16>(n,k,p);default:throw std::runtime_error("too many embeddings");}}
int main(int argc,char**argv){
 assert(argc>=3);int n=atoi(argv[1]);assert(n>0&&n<KMAX);
 for(int arg=2;arg<argc;++arg){
  std::string pat=argv[arg];std::vector<int>p;for(char x:pat)p.push_back(x-'1');assert(p.size()>=2&&p.size()<=M);int a=*std::max_element(p.begin(),p.end())+1;
  std::vector<U> words(n+1),packed(n+1);U total=0;auto t=std::chrono::steady_clock::now();
  for(int k=1;k<=n;++k){
   // If k>n-(m-a), no surjective word has enough repeated letters to contain p.
   // But words[k] is still reconstructed to permit inversion at higher k.
   if(k>n-((int)p.size()-a)){
    // count all surjections onto k directly by inclusion-exclusion, since all avoid.
    __int128 z=0;for(int j=0;j<=k;++j){U x=1;for(int d=0;d<n;++d)x*=j;z+=((k-j)%2?-1:1)*(__int128)choose(k,j)*x;}
    packed[k]=z;words[k]=0;for(int j=1;j<=k;++j)words[k]+=choose(k,j)*packed[j];
   }else{
    words[k]=calc(n,k,p);__int128 z=words[k];for(int j=1;j<k;++j)z-=(__int128)choose(k,j)*packed[j];assert(z>=0);packed[k]=z;
   }
   total+=packed[k];
   std::cerr<<pat<<" n="<<n<<" k="<<k<<" packed="<<packed[k]<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
  }
  std::cout<<pat<<" "<<n<<" "<<total;for(int k=1;k<=n;++k)std::cout<<" "<<packed[k];std::cout<<std::endl;
 }
}
