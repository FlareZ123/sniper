#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Score=int16_t;
constexpr Score NEG=-30000;
struct Entry { uint32_t id, sub; uint8_t wt; };
struct Group { uint32_t all; vector<Entry> a; };
int pc(Mask x){return __builtin_popcountll(x);}
Mask reverse_mask(Mask x,int w){Mask y=0;for(int i=0;i<w;i++)y|=((x>>i)&1)<<(w-1-i);return y;}
uint32_t squeeze(Mask a,Mask free){uint32_t s=0;for(int j=0;free;j++,free&=free-1)if(a&(free&-free))s|=1u<<j;return s;}
void gen(int i,int w,Mask mask,vector<Mask>&v){if(i>=w){v.push_back(mask);return;}gen(i+1,w,mask,v);gen(i+3,w,mask|(Mask(1)<<i),v);}
uint32_t half(Mask m,int p,int w){uint32_t a=0;for(int i=p;i<w;i+=2)a|=((m>>i)&1)<<(i/2);return a;}
vector<Group> groups(const vector<Mask>& M,int w,int p){int h=(w+p)/2;uint32_t all=(1u<<h)-1;unordered_map<uint32_t,uint32_t> mp;vector<Group> G;for(uint32_t i=0;i<M.size();i++){uint32_t b=half(M[i],p,w),a=half(M[i],1-p,w);uint32_t f=all&~(p?(b|(b<<1)):(b|(b>>1)));assert(!(a&~f));auto it=mp.find(b);uint32_t j;if(it==mp.end()){j=G.size();mp[b]=j;G.push_back({(1u<<pc(f))-1,{}});}else j=it->second;G[j].a.push_back({i,squeeze(a,f),uint8_t(pc(a))});}return G;}
void step(const vector<Group>&G,const vector<Score>&d,vector<Score>&e,const vector<uint32_t>* rev){vector<Score> tmp;for(auto&g:G){int n=g.all+1;tmp.assign(n,NEG);for(auto a:g.a)tmp[a.sub]=d[a.id];for(int bit=1;bit<n;bit*=2)for(int j=0;j<n;j+=2*bit)for(int k=0;k<bit;k++)tmp[j+bit+k]=max(tmp[j+bit+k],tmp[j+k]);for(auto a:g.a){Score v=tmp[g.all^a.sub];e[rev?(*rev)[a.id]:a.id]=v==NEG?NEG:v+a.wt;}}}
int main(int argc,char**argv){assert(argc>=3);int w=atoi(argv[1]),N=atoi(argv[2]);assert(w>=1&&w<=40&&N>=1&&N*w<30000);vector<Mask>M;gen(0,w,0,M);assert(M[0]==0);vector<Group> G[2];G[0]=groups(M,w,0);if(w%2)G[1]=groups(M,w,1);vector<uint32_t> rev;if(!(w%2)){unordered_map<Mask,uint32_t> idx;for(uint32_t i=0;i<M.size();i++)idx[M[i]]=i;rev.resize(M.size());for(uint32_t i=0;i<M.size();i++)rev[i]=idx.at(reverse_mask(M[i],w));}
 cerr<<"width="<<w<<" states="<<M.size()<<" groups="<<G[0].size()<<","<<G[1].size()<<"\n";
 int p=w%2?(w%4==1?4:2):w+1;int delta=w%2?p*(w+1)/8:(w/2)*(w/2+1)/2;
 vector<vector<Score>> ring(p+1,vector<Score>(M.size(),NEG));ring[0][0]=0;cout<<"0 0\n";
 for(int n=1;n<=N;n++){auto& d=ring[(n-1)%(p+1)];auto&e=ring[n%(p+1)];int par=w%2?(n-1)%2:0;step(G[par],d,e,w%2?nullptr:&rev);int best=*max_element(e.begin(),e.end());cout<<n<<" "<<best<<"\n";if(n>=p){auto&old=ring[(n-p)%(p+1)];bool good=true;for(size_t i=0;i<M.size();i++)if(e[i]!=(old[i]==NEG?NEG:old[i]+delta)){good=false;break;}if(good){cerr<<"AFFINE "<<n-p<<" "<<p<<" "<<delta<<"\n";return 0;}}}
 cerr<<"NO AFFINE\n";return 1;
}
