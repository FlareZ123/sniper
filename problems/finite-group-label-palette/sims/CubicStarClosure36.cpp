// Exact four-row reserve closure for the cubic-star palette response.
// C++17, standard library only. Assertions are part of the certificate.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr Mask FULL=~Mask(0);
int add4(int x,int y){int z=0;for(int i=0;i<4;i++)z|=((((x>>(2*i))&3)+((y>>(2*i))&3))&3)<<(2*i);return z;}
int neg4(int x){int z=0;for(int i=0;i<4;i++)z|=((-((x>>(2*i))&3))&3)<<(2*i);return z;}
int parity(int x){return __builtin_popcount(x&85)%2;}
int representative(int x){return min(x,x^170);}
int index4[256],ad[64][64]; Mask table[64][8][256];
vector<int> raw;
int idx(int x){return index4[representative(x)];}
Mask translate(Mask m,int g){Mask z=0;for(int i=0;i<8;i++){z|=table[g][i][m&255];m>>=8;}return z;}
Mask sum(Mask m,Mask n){assert((m&1)&&(n&1));if(__builtin_popcountll(m)<__builtin_popcountll(n))swap(m,n);Mask z=m;while(n){int g=__builtin_ctzll(n);n&=n-1;if(g)z|=translate(m,g);if(z==FULL)break;}return z;}
using Caps=array<int,7>; // center, leaves 1/2/3, pairs 12/13/23
using Score=array<int,8>; // rich-cross, big-cross, >=3 rows, 4 rows, >=3 stubs, cross, strict, unstable
struct Group{int p;Caps cut;Score weight;};
vector<Mask> pattern,mask,stab;
vector<vector<Group>> groups;
vector<vector<int>> transitions;
vector<int> order;
void init(){
 fill(index4,index4+256,-1);
 for(int x=0;x<256;x++)if(!parity(x)&&representative(x)==x){index4[x]=raw.size();raw.push_back(x);}
 assert(raw.size()==64);
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)ad[a][b]=idx(add4(raw[a],raw[b]));
 for(int g=0;g<64;g++)for(int i=0;i<8;i++)for(int m=0;m<256;m++)for(int j=0;j<8;j++)if(m>>j&1)table[g][i][m]|=Mask(1)<<ad[g][8*i+j];
 map<Mask,vector<Group>> types;
 for(int a=0;a<=4;a++)for(int b=0;b<=4;b++)for(int c=0;c<=4;c++)for(int d=0;d<=4;d++){
  array<int,4> n={a,b,c,d};int total=a+b+c+d;if(total<2)continue;
  int rows=(a>0)+(b>0)+(c>0)+(d>0),p=0;for(int i=0;i<4;i++)p|=(n[i]%2)<<i;
  auto credit=[&](int S){int t=0;for(int i=0;i<4;i++)if(S>>i&1)t+=n[i];return min(3,min(t,total-t));};
  Group g{p,{credit(1),credit(2),credit(4),credit(8),credit(6),credit(10),credit(12)},
   {total>=3&&rows>=2,total>=4&&rows>=2,rows>=3,rows==4,total>=3,rows>=2,0,0}};
  for(int P=0;P<2;P++){
   int anchor=0;if(P){int i=0;while(!n[i])i++;anchor=1<<(2*i);}
   Mask m=0;
   for(int i=0;i<=min(a,3);i++)for(int j=0;j<=min(b,3);j++)for(int k=0;k<=min(c,3);k++)for(int l=0;l<=min(d,3);l++)
    if((i+j+k+l)%2==P)m|=Mask(1)<<idx(add4(i+4*j+16*k+64*l,neg4(anchor)));
   assert(m&1);auto &v=types[m];bool duplicate=false;
   for(const auto &h:v)if(tie(g.p,g.cut,g.weight)==tie(h.p,h.cut,h.weight))duplicate=true;
   if(!duplicate)v.push_back(g);
  }
 }
 for(auto &[m,v]:types){pattern.push_back(m);groups.push_back(v);}assert(pattern.size()==400);
 Mask B=0;for(int s=0;s<8;s++){int x=__builtin_popcount(s);for(int j=0;j<3;j++)if(s>>j&1)x|=1<<(2*(j+1));B|=Mask(1)<<idx(x);}assert(__builtin_popcountll(B)==8);
 mask={B};unordered_map<Mask,int> seen{{B,0}};
 for(int i=0;i<(int)mask.size();i++){
  Mask m=mask[i];transitions.emplace_back();for(Mask a:pattern){Mask z=sum(m,a);if(z==FULL){transitions.back().push_back(-1);continue;}auto it=seen.find(z);if(it==seen.end()){int j=mask.size();seen[z]=j;mask.push_back(z);transitions.back().push_back(j);}else transitions.back().push_back(it->second);}
 }
 assert(mask.size()==14863);order.resize(mask.size());iota(order.begin(),order.end(),0);
 sort(order.begin(),order.end(),[](int a,int b){return __builtin_popcountll(mask[a])<__builtin_popcountll(mask[b]);});
 for(Mask m:mask){Mask h=0;for(int j=0;j<64;j++)if(translate(m,j)==m)h|=Mask(1)<<j;stab.push_back(h);}
}
struct Result{int reached=0,admissible=0;Score maxima{};set<Mask> stabilizers;};
Result run(Caps cap,Mask finalH=0){
 int N=1;Caps mult{};for(int i=0;i<7;i++){mult[i]=N;N*=1+cap[i];}
 auto advance=[&](int x,const Group &g){int a=x%N,b=0;for(int i=0;i<7;i++){int t=a%(cap[i]+1);a/=cap[i]+1;b+=mult[i]*min(cap[i],t+g.cut[i]);}return ((x/N)^g.p)*N+b;};
 using States=unordered_map<int,Score>;
 vector<States> dp(mask.size());dp[0][0]=Score{};
 auto merge=[&](States &m,int y,const Score &r,const Score &w){Score z;for(int k=0;k<8;k++)z[k]=min(7,r[k]+w[k]);auto it=m.find(y);if(it==m.end()){m[y]=z;return true;}bool changed=false;for(int k=0;k<8;k++)if(z[k]>it->second[k])it->second[k]=z[k],changed=true;return changed;};
 Result result;
 for(int i:order){
  if(dp[i].empty())continue;
  if(finalH&&(stab[i]&~finalH)){dp[i].clear();continue;}
  vector<pair<int,Group>> edges;
  for(int k=0;k<(int)pattern.size();k++){int j=transitions[i][k];if(j<0||(finalH&&(stab[j]&~finalH)))continue;for(Group g:groups[k]){g.weight[6]=(i!=j);g.weight[7]=finalH&&bool(pattern[k]&~finalH);edges.push_back({j,g});}}
  queue<int> q;for(auto &[x,r]:dp[i])q.push(x);
  while(!q.empty()){int x=q.front();q.pop();Score r=dp[i].at(x);for(const auto &[j,g]:edges)if(j==i){assert(!g.weight[7]);int y=advance(x,g);if(merge(dp[i],y,r,g.weight))q.push(y);}}
  for(const auto &[x,r]:dp[i]){result.reached++;for(const auto &[j,g]:edges)if(j!=i)merge(dp[j],advance(x,g),r,g.weight);}
  auto it=dp[i].find(N-1); // row parity zero, all cut credits saturated
  if(it!=dp[i].end()&&(!finalH||stab[i]==finalH)){result.admissible++;result.stabilizers.insert(stab[i]);for(int k=0;k<8;k++)result.maxima[k]=max(result.maxima[k],it->second[k]);}
  dp[i].clear();
 }
 return result;
}
void print(const Caps &cap,const Result &r){for(int x:cap)cout<<x<<' ';cout<<"states "<<r.reached<<" masks "<<r.admissible<<" maxima";for(int x:r.maxima)cout<<' '<<x;cout<<'\n';}
int main(){init();Caps base={0,2,2,2,1,1,1};Result r=run(base);print(base,r);
 assert(r.reached==35694&&r.admissible==475&&r.stabilizers.size()==23);
 assert(r.maxima[0]==4&&r.maxima[1]==2&&r.maxima[2]==2&&r.maxima[3]==1&&r.maxima[6]==6);
 int unstable=0,count=0;for(Mask h:r.stabilizers){auto s=run(base,h);unstable=max(unstable,s.maxima[7]);count+=s.admissible;}assert(unstable==5&&count==475);cout<<"max groups outside final stabilizer "<<unstable<<'\n';
 Caps a={1,2,2,2,1,1,1};auto ra=run(a);print(a,ra);assert(ra.admissible==324&&ra.maxima[4]==4);
 Caps b={0,3,3,3,1,1,1};auto rb=run(b);print(b,rb);assert(rb.admissible==18&&rb.maxima[4]==2);
 Caps c={1,3,3,3,1,1,1};auto rc=run(c);print(c,rc);assert(rc.admissible==16&&rc.maxima[4]==1);
 Caps d={0,2,2,2,3,3,3};auto rd=run(d);print(d,rd);assert(rd.admissible==22&&rd.maxima[4]==2);
 cout<<"PASS all-order four-row closure\n";
}
