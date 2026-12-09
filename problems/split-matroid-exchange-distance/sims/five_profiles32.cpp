#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=5,MAXL=17;
using Key=array<uint16_t,MAXL>;
struct Hash{size_t operator()(const Key&a)const{size_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct G{int x,y;};
vector<int> subsets;
vector<array<int,32>> perms;
vector<array<int,5>> porder;
int pcount[32];
// Canonical key among row orders sorted by a label-independent incidence invariant,
// and among both endpoint orientations. Equal keys are actual isomorphisms.
Key signature(const vector<G>&gs){
 Key best;best.fill(65535);
 for(int rev=0;rev<2;rev++){
  array<uint64_t,N> colors{};
  for(int i=0;i<N;i++){
   vector<int>a,b;
   for(auto g:gs){int x=rev?g.y:g.x,y=rev?g.x:g.y;int z=6*pcount[x]+pcount[y];if(x>>i&1)a.push_back(z);if(y>>i&1)b.push_back(z);}
   sort(a.begin(),a.end());sort(b.begin(),b.end());
   uint64_t c=0;for(int z:a)c=37*c+z+1;for(int j=a.size();j<3;j++)c*=37;
   c*=37;for(int z:b)c=37*c+z+1;for(int j=b.size();j<3;j++)c*=37;colors[i]=c;
  }
  // porder[p] is old indices in new order; masks transform using inverse.
  for(int p=0;p<(int)perms.size();p++){
   auto&o=porder[p];bool ok=true;for(int i=1;i<N;i++)if(colors[o[i-1]]>colors[o[i]]){ok=false;break;}if(!ok)continue;
   Key k{};int j=0;for(auto g:gs){int x=rev?g.y:g.x,y=rev?g.x:g.y;k[j++]=32*perms[p][x]+perms[p][y];}
   sort(k.begin(),k.begin()+j);if(k<best)best=k;
  }
 }
 return best;
}
vector<G> decode(const Key&k){vector<G>g;for(auto z:k){if(!z)break;g.push_back({z/32,z%32});}return g;}
bool subcuts(const vector<G>&gs){
 for(auto s:subsets){int a=0,cap=3*pcount[s]-3;for(auto g:gs){a+=min(pcount[g.x&s],pcount[g.y&s]);if(a>cap)return false;}}
 return true;
}
unordered_set<Key,Hash> partialSeen,finalSeen;
vector<Key> partial;
long long mergecount=0,fillcount=0;
void merge_rec(const vector<pair<int,int>>&e,int rem,vector<G>&gs){
 if(!rem){++mergecount;if(!subcuts(gs))return;auto k=signature(gs);if(partialSeen.insert(k).second)partial.push_back(k);return;}
 int i=countr_zero((unsigned)rem);auto [a,b]=e[i];int rest=rem^(1<<i);
 gs.push_back({1<<a,1<<b});merge_rec(e,rest,gs);gs.pop_back();
 int last=-1;
 for(int t=rest;t;t&=t-1){int j=countr_zero((unsigned)t);auto[c,d]=e[j];int z=5*c+d;if(z==last)continue;last=z;if(pcount[(1<<a)|(1<<b)|(1<<c)|(1<<d)]!=4)continue;gs.push_back({(1<<a)|(1<<c),(1<<b)|(1<<d)});merge_rec(e,rest^(1<<j),gs);gs.pop_back();}
}
// All profiles output as canonical incidence groups; exact equality, not hash identity.
ofstream out;
vector<pair<int,int>> slots;
vector<int> filled;
void fillrec(vector<G>&g,int j,int srcused){
 if(j==4){
  ++fillcount;
  bool rx=false,ry=false;for(auto z:g){rx|=pcount[z.x]>1;ry|=pcount[z.y]>1;}if(!rx||!ry)return;
  array<uint32_t,N>X{},Y{};for(int l=0;l<(int)g.size();l++)for(int i=0;i<N;i++){if(g[l].x>>i&1)X[i]|=1u<<l;if(g[l].y>>i&1)Y[i]|=1u<<l;}
  for(auto a:X)for(auto b:Y)if(a==b)return;
  if(!subcuts(g))return;
  auto k=signature(g);if(finalSeen.insert(k).second){out.write(reinterpret_cast<const char*>(k.data()),sizeof(k));}return;
 }
 auto [t,i]=slots[j];int bit=1<<i,L=g.size();
 for(int l=0;l<=L;l++){
  if(j&&slots[j]==slots[j-1]&&l<filled[j-1])continue;
  if(t&&(srcused>>l&1))continue;
  if(l==L)g.push_back({0,0});
  if(!((g[l].x|g[l].y)&bit)){
   if(t)g[l].y|=bit;else g[l].x|=bit;
   // Exact monotone necessary cut bound.
   filled[j]=l;if(subcuts(g))fillrec(g,j+1,t?srcused:srcused|(1<<l));
   if(t)g[l].y^=bit;else g[l].x^=bit;
  }
  if(l==L)g.pop_back();
 }
}
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage mats.txt profiles.bin [partial-only]\n";return 1;}
 for(int s=0;s<32;s++){pcount[s]=popcount((unsigned)s);if(pcount[s]>=2&&pcount[s]<=4)subsets.push_back(s);}
 array<int,5>p{};iota(p.begin(),p.end(),0);do{array<int,32>q{};for(int s=0;s<32;s++)for(int i=0;i<N;i++)if(s>>p[i]&1)q[s]|=1<<i;perms.push_back(q);porder.push_back(p);}while(next_permutation(p.begin(),p.end()));
 ifstream in(argv[1]);string line;int mc=0;
 while(in>>line){vector<pair<int,int>>e;for(int i=0;i<N;i++)for(int j=0;j<N;j++)for(int k=0;k<line[5*i+j]-'0';k++)e.push_back({i,j});if(e.size()!=13)abort();vector<G>g;merge_rec(e,(1<<13)-1,g);if(++mc%100==0)cerr<<"matrix "<<mc<<" merges "<<mergecount<<" partial "<<partial.size()<<"\n";}
 cerr<<"FINAL matrices "<<mc<<" merges "<<mergecount<<" partial "<<partial.size()<<"\n";
 if(argc==4)return 0;
 int lo=argc>4?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):(int)partial.size();
 out.open(argv[2],ios::binary);filled.resize(4);
 int z=0;for(auto&k:partial){if(z<lo||z>=hi){++z;continue;}auto g=decode(k);slots.clear();for(int t=0;t<2;t++)for(int i=0;i<N;i++){int count=0;for(auto a:g)count+=((t?a.y:a.x)>>i)&1;for(int j=count;j<3;j++)slots.push_back({t,i});}if(slots.size()!=4)abort();fillrec(g,0,0);if(++z%10000==0)cerr<<"at partial "<<z<<" fills "<<fillcount<<" final "<<finalSeen.size()<<"\n";}
 cerr<<"FINAL fills "<<fillcount<<" profiles "<<finalSeen.size()<<"\n";
}
