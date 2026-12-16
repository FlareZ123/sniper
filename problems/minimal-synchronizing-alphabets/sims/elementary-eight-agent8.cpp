// Exact elementary-abelian order-eight exclusion; compile g++ -std=c++20 -O3.
// No symmetry pruning. All nonempty Walsh subsets are literal bit positions.
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <unordered_map>
#include <vector>
#include <algorithm>
#include <functional>
using namespace std;
using U=__uint128_t;
struct Profile { U inv; array<uint8_t,7> dep; int d; uint32_t f; };
int maxsafe(U x){int k=0;for(int m=1;m<128;m++) if((x>>m)&1)k|=m;return k;}
struct Key {uint64_t a,b; bool operator==(const Key& o)const{return a==o.a&&b==o.b;}};
struct Hash {size_t operator()(const Key& k)const{return k.a*0x9e3779b97f4a7c15ULL ^ (k.b+0x9e3779b97f4a7c15ULL+(k.a<<6)+(k.a>>2));}};
int main(){
 int wal[256]={0};for(int m=0;m<256;m++)for(int c=0;c<8;c++){int v=0;for(int x=0;x<8;x++)v+=((m>>x&1)^(__builtin_parity(c&x)))?-1:1;if(v)wal[m]|=1<<c;}
 unordered_map<Key,Profile,Hash> uniq;long long eligible=0;
 for(uint32_t f=0;f<(1u<<21);f++){
   int mask[8]={0},seen=1;
   for(int x=1;x<8;x++){int y=(f>>(3*(x-1)))&7;seen|=1<<y;for(int c=1;c<8;c++)if(__builtin_parity(c&y))mask[c]|=1<<x;}
   if(seen==255)continue;
   array<uint8_t,7> dep;int unsafe=0;
   for(int c=1;c<8;c++){dep[c-1]=wal[mask[c]];if(dep[c-1]&1)unsafe|=1<<(c-1);}
   for(;;){int next=unsafe;for(int c=1;c<8;c++)if(dep[c-1]&(unsafe<<1))next|=1<<(c-1);if(next==unsafe)break;unsafe=next;}
   int d=__builtin_popcount((unsigned)unsafe);if(d>2)continue;
   eligible++;U inv=0;int safe=127^unsafe;
   for(int m=safe;m;m=(m-1)&safe){bool ok=true;for(int c=1;c<8;c++)if((m>>(c-1)&1)&&(dep[c-1]&~(m<<1))){ok=false;break;}if(ok)inv|=U(1)<<m;}
   Key key{(uint64_t)inv,(uint64_t)(inv>>64)};uniq.emplace(key,Profile{inv,dep,d,f});
 }
 vector<Profile> ps;for(auto& [key,p]:uniq)ps.push_back(p);
 sort(ps.begin(),ps.end(),[](auto&a,auto&b){if(a.d!=b.d)return a.d<b.d;return a.inv<b.inv;});
 int d1=0;for(auto&p:ps)d1+=p.d==1;printf("eligible=%lld profiles=%zu d1=%d d2=%zu\n",eligible,ps.size(),d1,ps.size()-d1);
 array<long long,7> nodes{};array<int,6> chosen{};bool found=false;
 function<void(int,int,U,array<U,6>)> dfs=[&](int start,int k,U common,array<U,6> wit){
   nodes[k]++;
   if(k==6){if(common==0){found=true;printf("WITNESS");for(int i:chosen)printf(" %d:%u",i,ps[i].f);puts("");}return;}
   for(int i=start;i<=(int)ps.size()-(6-k);i++){
     U inv=ps[i].inv,newc=common&inv,neww=common&~inv;
     if(neww==0)continue;
     if(newc==0&&k+1<6)continue;
     if(newc!=0&&k+1==6)continue;
     int d=7-__builtin_popcount((unsigned)maxsafe(newc));
     if(d>k+2)continue;
     auto next=wit;bool ok=true;for(int j=0;j<k;j++){next[j]&=inv;if(next[j]==0){ok=false;break;}}
     if(!ok)continue;
     next[k]=neww;chosen[k]=i;dfs(i+1,k+1,newc,next);if(found)return;
   }
 };
 dfs(0,0,~U(1),{});
 printf("nodes");for(auto z:nodes)printf(" %lld",z);printf(" found=%d\n",found);
 if(eligible!=1680||ps.size()!=336||d1!=231||nodes!=array<long long,7>{1,331,11804,29070,6924,84,0}||found)return 1;
 return 0;
}
