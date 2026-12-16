#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <set>
#include <tuple>
using namespace std;
using I=__int128_t; using L=int64_t;
constexpr L D=1024, E=745, M=125;
constexpr L g[8]={0,25,50,75,100,116,129,142};
constexpr int pi[6]={0,0,0,1,1,2},pj[6]={1,2,3,2,3,3};
constexpr int ti[4]={0,0,0,1},tj[4]={1,1,2,2},tk[4]={2,3,3,3};
constexpr int tp[4][3]={{0,1,3},{0,2,4},{1,2,5},{3,4,5}};
constexpr I DEN=I(250)*D*D*D*D, TARGET=I(4490)*DEN;
using W=array<L,4>;
struct Box {W lo,hi; int depth=0;};
struct Dual{L r; int mode;};
long long nodes=0,leaves=0,empties=0;int maxdepth=0;I maxbound=0;
L psum(const W&w){L s=0;for(int p=0;p<6;p++)s+=w[pi[p]]*w[pj[p]];return s;}
L wsum(const W&w){return w[0]+w[1]+w[2]+w[3];}
int modes(const W&w,L r){int b=0;for(int p=0;p<6;p++)if(w[pi[p]]*w[pj[p]]<=r*(w[pi[p]]+w[pj[p]]))b|=1<<p;return b;}
// Evaluate the separately convex bound times 250*D^4. A mode bit
// picks p_ij instead of rho*(w_i+w_j) for the triple upper bound.
I val(const W&w,Dual a){
 L P[6],Z[6],sum=0;I bet=0,tt=0,RR=0;
 for(int p=0;p<6;p++){
  L s=w[pi[p]]+w[pj[p]]; P[p]=w[pi[p]]*w[pj[p]];sum+=P[p];L cost=a.r*s;Z[p]=(a.mode>>p&1)?P[p]:cost;
  L b=0; for(int d=1;d<=7;d++)b=max(b,g[d]*P[p]-25*cost*d);bet+=b;
 }
 for(int q=0;q<4;q++){
  I t=I(w[ti[q]])*w[tj[q]]*w[tk[q]];tt+=t;
  L s=w[ti[q]]+w[tj[q]]+w[tk[q]];
  I r=I(25)*D*(Z[tp[q][0]]+Z[tp[q][1]]+Z[tp[q][2]]-a.r*s)-3*t;
  RR+=max(I(0),r);
 }
 I f=I(w[0])*w[1]*w[2]*w[3];
 return 250*D*tt-30*f+I(717*D+250*a.r)*D*(E*D*D-sum)+10*I(D)*D*bet+40*I(D)*RR;
}
// All bounds are OUTWARD rounded; grid endpoints cover real weights.
bool tighten(Box&b){
 for(int it=0;it<3;it++){
  for(int j=2;j>=0;j--)b.lo[j]=max(b.lo[j],b.lo[j+1]);
  for(int j=1;j<4;j++)b.hi[j]=min(b.hi[j],b.hi[j-1]);
  for(int j=0;j<4;j++)if(b.lo[j]>b.hi[j])return false;
  L eL=psum(b.lo), eH=psum(b.hi),sL=wsum(b.lo),sH=wsum(b.hi);
  if(eL>E*D*D || eH+10*D*sH<E*D*D)return false;
  bool changed=false;
  for(int j=0;j<4;j++){
   L s=sL-b.lo[j],e=eL-b.lo[j]*s;
   if(s>0){L H=(E*D*D-e+s-1)/s;if(H<b.hi[j]){b.hi[j]=H;changed=true;}}
  }
  eH=psum(b.hi);sH=wsum(b.hi);
  if(eH+10*D*sH<E*D*D)return false;
  W hi=b.hi;
  for(int j=0;j<4;j++){
   L s=sH-hi[j],e=eH-hi[j]*s;
   L num=E*D*D-e-10*D*s,den=s+10*D;
   if(num>0){L low=num/den;if(low>b.lo[j]){b.lo[j]=low;changed=true;}}
   if(b.lo[j]>b.hi[j])return false;
  }
  if(!changed)break;
 }
 return true;
}
// Proposals are optional. Only exact corner comparisons certify a box.
vector<Dual> propose(const W&w){
 vector<L> rs={0};
 for(int p=0;p<6;p++){
  L s=w[pi[p]]+w[pj[p]];if(!s)continue;L n=w[pi[p]]*w[pj[p]];
  for(int k: {25,16,13}){L v=(n*k)/(25*s);rs.push_back(v);rs.push_back(v+1);}
 }
 for(L r=D/4;r<=16*D;r+=D/4)rs.push_back(r);
 sort(rs.begin(),rs.end());rs.erase(unique(rs.begin(),rs.end()),rs.end());
 vector<pair<I,Dual>> v;v.reserve(rs.size());
 for(L r:rs){Dual a{r,modes(w,r)};v.push_back({val(w,a),a});}
 sort(v.begin(),v.end(),[](auto &a,auto &b){return tie(a.first,a.second.r,a.second.mode)<tie(b.first,b.second.r,b.second.mode);});
 vector<Dual> ans;for(size_t i=0;i<min(size_t(6),v.size());i++)ans.push_back(v[i].second);
 return ans;
}
I corner(const Box&b,Dual a){
 I mx=-(I(1)<<120);
 for(int bits=0;bits<16;bits++){
  W w;for(int j=0;j<4;j++)w[j]=(bits>>j&1)?b.hi[j]:b.lo[j];
  mx=max(mx,val(w,a));if(mx>=TARGET)return mx;
 }
 return mx;
}
// Exact profile enumeration for K_(3,3,3,3,3,4) minus one edge.
void profiles(){
 set<tuple<int,int,int>> p1;set<pair<int,int>> p2;
 L actual_g[8]={0,-100000,-100000,-100000,-100000,-100000,-100000,-100000};
 bool sharp_h=false;
 for(int code=0;code<5120;code++){
  int x=code;array<int,6>a;for(int j=0;j<5;j++){a[j]=x%4;x/=4;}a[5]=x;
  for(int defect=0;defect<2;defect++){
   if(defect&&(!a[0]||!a[5]))continue;
   if(!defect&&a[0]==3&&a[5]==4)continue;
   array<int,7>z{1,0,0,0,0,0,0};
   for(int s:a)for(int j=6;j>=1;j--)z[j]+=s*z[j-1];
   if(defect){array<int,5>q{1,0,0,0,0};for(int j=1;j<=4;j++)for(int k=4;k>=1;k--)q[k]+=a[j]*q[k-1];for(int j=2;j<=6;j++)z[j]-=q[j-2];}
   int r=6;while(r&&z[r]==0)r--;
   if(r<=3){assert(z[1]<=10);assert(250*z[2]-30*z[3]<=717*z[1]);if(z[1]){p1.emplace(z[1],z[2],z[3]);sharp_h|=(250*z[2]-30*z[3]==717*z[1]);}}
   if(r<=2){assert(z[1]<=7);p2.emplace(z[1],z[2]);actual_g[z[1]]=max(actual_g[z[1]],L(25*z[1]-3*z[2]));}
   if(r<=1)assert(z[1]<=4);
  }
 }
 assert(p1.size()==53&&p2.size()==20&&sharp_h);
 for(int d=0;d<=7;d++)assert(actual_g[d]==g[d]&&g[d]<=25*d);
 assert(I(717)*E*3*M*M*M+I(E)*E*375*M*M+I(E)*E*E*125<I(4490)*750*M*M*M);
 cout<<"PASS 53 single and 20 pair profiles; exact tail"<<endl;
}
string dec(I x){if(!x)return "0";assert(x>0);string s;while(x){s.push_back(char('0'+x%10));x/=10;}reverse(s.begin(),s.end());return s;}
int main(){
 profiles();
 vector<Box> todo{{W{0,0,0,0},W{M*D,M*D,M*D,M*D},0}};
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();nodes++;maxdepth=max(maxdepth,b.depth);
  if(!tighten(b)){empties++;continue;}
  W w;for(int j=0;j<4;j++)w[j]=(b.lo[j]+b.hi[j])/2;
  auto cand=propose(w);bool ok=false;
  for(auto a:cand){I ub=corner(b,a);if(ub<TARGET){ok=true;maxbound=max(maxbound,ub);break;}}
  if(ok){leaves++;}
  else{
   int j=0;for(int k=1;k<4;k++)if(b.hi[k]-b.lo[k]>b.hi[j]-b.lo[j])j=k;
   if(b.hi[j]-b.lo[j]<=1){cerr<<"UNRESOLVED ";for(int k=0;k<4;k++)cerr<<b.lo[k]<<":"<<b.hi[k]<<" ";cerr<<" nodes "<<nodes<<"\n";return 1;}
   Box l=b,r=b;l.depth=r.depth=b.depth+1;L mid=(b.lo[j]+b.hi[j])/2;l.hi[j]=mid;r.lo[j]=mid;todo.push_back(r);todo.push_back(l);
  }
  
 }
 cout<<"PASS nodes "<<nodes<<" leaves "<<leaves<<" empties "<<empties<<" maxdepth "<<maxdepth<<" maxbound "<<dec(maxbound)<<"/"<<dec(DEN)<<"\n";
}
