// Independent exact verification of gamma(C(271;1,13)) = 57.
// First 27 perfectly covered centers are enumerated by exact cover,
// then reachable exact costs (not min-cost) are propagated on reversed windows.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint32_t; using V=uint64_t;
constexpr unsigned n=271, run=27, len=n-run, mask=(1u<<26)-1;
constexpr unsigned full=(1u<<run)-1;
std::array<U,run+26> cover{};
std::array<std::vector<unsigned>,run> incidence;
std::vector<std::pair<U,U>> endpoints;
U window(V bits,unsigned start){U w=0;for(unsigned i=start;i<start+26;++i)w=(w<<1)|((bits>>i)&1);return w;}
void exactCover(U left,V bits){
  if(!left){endpoints.emplace_back(window(bits,0),window(bits,run));return;}
  // Every exact cover selects precisely one still-disjoint column at this row.
  unsigned row=__builtin_ctz(left);
  for(unsigned j:incidence[row])if((cover[j]&left)==cover[j])exactCover(left^cover[j],bits|(V(1)<<j));
}
unsigned bit(U w,unsigned i){return (w>>i)&1;}
using Layer=std::unordered_map<U,unsigned>; // bit k = exact cost k attainable, 0<=k<=4
// Forward drops the oldest (top) bit and appends the newest (low) bit.
// Backward is the exact inverse edge relation.
std::pair<U,int> edge(U w,unsigned b,bool back){
  if(!back)return {((w<<1)&mask)|b,int(bit(w,25)+bit(w,13)+bit(w,12)+bit(w,11)+b)-1};
  return {(w>>1)|(b<<25),int(b+bit(w,14)+bit(w,13)+bit(w,12)+bit(w,0))-1};
}
Layer step(const Layer& a,bool back){
  Layer out;
  for(auto [w,c]:a)for(unsigned b=0;b<2;++b){auto [t,e]=edge(w,b,back);if(e<0)continue;unsigned z=(c<<e)&31u;if(z)out[t]|=z;}
  return out;
}
bool hit(unsigned a,unsigned b,int e){
  // Test exact costs represented by the masks, accepting total at most 9.
  for(int i=0;i<=4;++i)if((a>>i)&1)for(int j=0;j<=4;++j)if((b>>j)&1 && i+j+e<=9)return true;
  return false;
}
int main(){
  constexpr std::array<unsigned,5> off={0,12,13,14,26};
  for(unsigned i=0;i<run;++i)for(unsigned d:off){unsigned j=i+d;cover[j]|=1u<<i;incidence[i].push_back(j);}
  for(U c:cover)assert(c);
  exactCover(full,0);
  std::cout<<"exact-cover windows "<<endpoints.size()<<"\n";
  V fw=0,bw=0,bridges=0;unsigned maxlayer=0;
  for(auto [s,t]:endpoints){
    std::vector<Layer> prefix(len);prefix[0][t]=1;
    for(unsigned i=1;i<len;++i)prefix[i]=step(prefix[i-1],false);
    if(step(prefix.back(),false).count(s)){std::cerr<<"counterexample low-cost return\n";return 1;}
    for(const auto& l:prefix){fw+=l.size();if(l.size()>maxlayer)maxlayer=l.size();}
    Layer suffix; suffix[s]=1;
    for(unsigned r=0;r<len&&!suffix.empty();++r){
      bw+=suffix.size();if(suffix.size()>maxlayer)maxlayer=suffix.size();
      for(auto [u,a]:prefix[len-r-1])for(unsigned b=0;b<2;++b){
        auto [v,e]=edge(u,b,false);if(e<0)continue;++bridges;
        auto it=suffix.find(v);if(it!=suffix.end()&&hit(a,it->second,e)){
          std::cerr<<"counterexample transition "<<s<<" "<<t<<" "<<r<<"\n";return 1;
        }
      }
      suffix=step(suffix,true);
    }
  }
  unsigned count=0;std::array<bool,n> d{};
  for(unsigned i=0;i<n;++i){d[i]=(i%5==0||i==4||i==9);count+=d[i];}
  assert(count==57);
  for(unsigned i=0;i<n;++i)assert(d[i]||d[(i+1)%n]||d[(i+n-1)%n]||d[(i+13)%n]||d[(i+n-13)%n]);
  std::cout<<"PASS forward "<<fw<<" backward "<<bw<<" bridge candidates "<<bridges<<" max layer "<<maxlayer<<"; gamma=57\n";
}
