#include <array>
#include <vector>
#include <unordered_map>
#include <string>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
using namespace std;

// Exact finite-state filter for cross-spine PS4 candidates.
// D_L(z)=sum_{unordered {u,v}} z^{dist(u,v)} is a necessary invariant.
// For L=6, equality with a five-spine target implies
//   N_7-k N_6+k(ae) == 0 (mod k^2), k=2,3,
// where ae is the five-spine endpoint-leaf product.
// For L>=7, deg D_5<=6 gives
//   N_{L+1}-k N_L == 0 (mod k^2), k=2,3.
// We enumerate all unbounded leaf counts exactly: for l>=149 the
// min-plus block state is constant, and 149..184 covers every residue mod 36.

constexpr int CAP=149, MAXC=8, M=36, LIM=CAP+M-1, WORDS=(M*M+63)/64;
struct State { array<uint16_t,64> a{}; bool operator==(const State&o)const{return a==o.a;} };
struct Hash {
 size_t operator()(const State&s)const {
  uint64_t h=0x9e3779b97f4a7c15ull;
  for(int i=0;i<64;i+=4) {
   uint64_t v=uint64_t(s.a[i])|(uint64_t(s.a[i+1])<<16)|
               (uint64_t(s.a[i+2])<<32)|(uint64_t(s.a[i+3])<<48);
   h^=v+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);
  }
  return h;
 }
};
struct Term { int col,mask,cost,n; };
array<vector<Term>,LIM+1> blocks;
inline int costv(int v){return (v-1)/CAP;}
inline int countv(int v){return (v-1)%CAP+1;}
inline uint16_t enc(int c,int n){return c*CAP+min(n,CAP);}
inline void add(uint16_t&x,int c,int n){
 if(c>MAXC||!n)return;
 if(!x||c<costv(x))x=enc(c,n);
 else if(c==costv(x))x=enc(c,countv(x)+n);
}
void initblocks(){
 for(int l=0;l<=LIM;l++)for(int col=0;col<4;col++)for(int mask=1;mask<16;mask++){
  if(!(mask>>col&1))continue;
  int cnt=0,sm=0,mn=9;
  for(int j=0;j<4;j++)if(j!=col&&(mask>>j&1)){cnt++;sm+=j;mn=min(mn,j);}
  if(l==0){if(!cnt)blocks[l].push_back({col,mask,col,1});}
  else if(cnt&&cnt<=l){
   int c=col+sm+(l-cnt)*mn,n=1;
   for(int j=0;j<cnt-1;j++)n=min(CAP,n*(l-j));
   if(c<=MAXC)blocks[l].push_back({col,mask,c,n});
  }
 }
}
State initstate(int l){
 State s;
 for(auto t:blocks[l])s.a[t.col*16+t.mask]=enc(t.cost,t.n);
 return s;
}
State prevstate(const State&s){
 State p;
 for(int m=1;m<16;m++)for(int c=0;c<4;c++)for(int k=0;k<4;k++)if(c!=k){
  int v=s.a[k*16+m];if(v)add(p.a[c*16+m],costv(v),countv(v));
 }
 return p;
}
State trans(const State&p,int l){
 State s;
 for(auto t:blocks[l])for(int m=1;m<16;m++){
  int v=p.a[t.col*16+m];
  if(v)add(s.a[t.col*16+(m|t.mask)],costv(v)+t.cost,countv(v)*t.n);
 }
 return s;
}
bool empty(const State&s){return all_of(s.a.begin(),s.a.end(),[](auto x){return x==0;});}
using Sig=array<int,4>;
Sig sig(const State&s){
 int m3=99,c3=0,m4=99,c4=0;
 for(int c=0;c<4;c++)for(int m=1;m<16;m++){
  int v=s.a[c*16+m];if(!v)continue;
  int pc=__builtin_popcount((unsigned)m),w=countv(v),x=costv(v);
  if(pc==2||pc==3){
   w*=4-pc;
   if(x<m3){m3=x;c3=min(CAP,w);}
   else if(x==m3)c3=min(CAP,c3+w);
  }else if(pc==4){
   if(x<m4){m4=x;c4=w;}
   else if(x==m4)c4=min(CAP,c4+w);
  }
 }
 return {m3,c3,m4,c4};
}
const vector<Sig> residual={
 {5,2,8,50},{5,2,8,62},{6,1,8,18},{6,1,8,20},{6,2,8,30},
 {6,3,8,18},{6,3,8,20},{6,3,8,24},{6,3,8,32},{6,3,8,40},
 {6,4,8,30},{6,5,8,32},{6,5,8,40},{7,4,8,8},{7,5,8,8},
 {7,5,8,10},{7,6,8,8},{7,6,8,10},{7,7,8,8},{7,7,8,10},
 {7,8,8,8},{7,8,8,10},{7,9,8,8},{7,9,8,10},{7,11,8,8},{7,11,8,10}
};
int sigIndex(const Sig&s){for(int i=0;i<(int)residual.size();i++)if(residual[i]==s)return i;return -1;}
struct Group { array<array<uint64_t,WORDS>,M> bits{}; };
using Map=unordered_map<State,Group,Hash>;
Map extend(const Map&cur){
 Map nxt;nxt.reserve(cur.size()*2+1000);
 for(const auto&kv:cur){
  array<uint64_t,WORDS> init{};
  for(int r=0;r<M;r++)for(int w=0;w<WORDS;w++)init[w]|=kv.second.bits[r][w];
  if(all_of(init.begin(),init.end(),[](uint64_t x){return x==0;}))continue;
  State p=prevstate(kv.first);
  for(int l=0;l<=LIM;l++){
   State ns=trans(p,l);if(empty(ns))continue;
   auto&dest=nxt[ns].bits[l%M];
   for(int w=0;w<WORDS;w++)dest[w]|=init[w];
  }
 }
 return nxt;
}
using Bits=array<uint64_t,WORDS>;
using Mask=array<Bits,M>;
using MaskBank=array<Mask,M>;
inline bool congruence(int i1,int i2,int prev,int last,int ae,int k,bool includeAe){
 int v=i1*last-k*(i1+last+i1*prev+i2*last);
 if(includeAe)v+=k*ae;
 int mod=k*k;v%=mod;if(v<0)v+=mod;return v==0;
}
MaskBank makeMask(int aeMask,bool includeAe){
 MaskBank bank{};
 for(int prev=0;prev<M;prev++)for(int last=0;last<M;last++){
  Bits&bits=bank[prev][last];
  for(int i1=0;i1<M;i1++)for(int i2=0;i2<M;i2++){
   bool ok=false;
   if(includeAe){
    for(int ae=0;ae<6;ae++)if((aeMask>>ae&1)&&
       congruence(i1,i2,prev,last,ae,2,true)&&
       congruence(i1,i2,prev,last,ae,3,true)){ok=true;break;}
   }else ok=congruence(i1,i2,prev,last,0,2,false)&&
            congruence(i1,i2,prev,last,0,3,false);
   if(ok){int ip=i1*M+i2;bits[ip/64]|=1ull<<(ip%64);}
  }
 }
 return bank;
}
bool intersects(const Bits&a,const Bits&b){
 for(int i=0;i<WORDS;i++)if(a[i]&b[i])return true;
 return false;
}
int main(){
 initblocks();
 Map cur;cur.reserve(5000);
 for(int l1=1;l1<=LIM;l1++){
  State s1=initstate(l1),p=prevstate(s1);
  for(int l2=0;l2<=LIM;l2++){
   State s2=trans(p,l2);if(empty(s2))continue;
   int ip=(l1%M)*M+(l2%M),lr=l2%M;
   cur[s2].bits[lr][ip/64]|=1ull<<(ip%64);
  }
 }
 cout<<"prefix2 states="<<cur.size()<<endl;
 cur=extend(cur);cout<<"prefix3 states="<<cur.size()<<endl;
 cur=extend(cur);cout<<"prefix4 states="<<cur.size()<<endl;
 array<int,26> aeMasks{};
 for(const auto&kv:cur){
  State p=prevstate(kv.first);
  for(int l5=1;l5<=LIM;l5++){
   State ns=trans(p,l5);if(empty(ns))continue;
   int si=sigIndex(sig(ns));if(si<0)continue;
   for(int last=0;last<M;last++)for(int w=0;w<WORDS;w++){
    uint64_t x=kv.second.bits[last][w];
    while(x){
     int b=__builtin_ctzll(x),ip=w*64+b;
     if(ip<M*M){
      int i1=ip/M,ae=(i1%6)*(l5%6)%6;
      aeMasks[si]|=1<<ae;
     }
     x&=x-1;
    }
   }
  }
 }
 for(int i=0;i<26;i++)cout<<"target sig "<<i<<" aeMask="<<aeMasks[i]<<endl;
 cur=extend(cur);cout<<"prefix5 states="<<cur.size()<<endl;
 vector<MaskBank> maskCache6;maskCache6.reserve(26);
 for(int i=0;i<26;i++)maskCache6.push_back(makeMask(aeMasks[i],true));
 array<bool,26> survives6{};array<string,26>witness6{};
 for(const auto&kv:cur){
  State p=prevstate(kv.first);
  for(int l6=1;l6<=LIM;l6++){
   State ns=trans(p,l6);if(empty(ns))continue;
   int si=sigIndex(sig(ns));if(si<0||!aeMasks[si])continue;
   int lr=l6%M;
   for(int prev=0;prev<M;prev++)
    if(!survives6[si]&&intersects(kv.second.bits[prev],maskCache6[si][prev][lr])){
     survives6[si]=true;
     witness6[si]="prev="+to_string(prev)+" last="+to_string(lr);
     break;
    }
  }
 }
 for(int i=0;i<26;i++)cout<<"L6 sig "<<i<<" survives="<<survives6[i]<<" "<<witness6[i]<<endl;
 cur=extend(cur);cout<<"prefix6 states="<<cur.size()<<endl;
 MaskBank maskNoTarget=makeMask(0,false);
 array<bool,26> survives7{};array<string,26>witness7{};
 for(const auto&kv:cur){
  State p=prevstate(kv.first);
  for(int l7=1;l7<=LIM;l7++){
   State ns=trans(p,l7);if(empty(ns))continue;
   int si=sigIndex(sig(ns));if(si<0)continue;
   int lr=l7%M;
   for(int prev=0;prev<M;prev++)
    if(!survives7[si]&&intersects(kv.second.bits[prev],maskNoTarget[prev][lr])){
     survives7[si]=true;
     witness7[si]="prev="+to_string(prev)+" last="+to_string(lr);
     break;
    }
  }
 }
 for(int i=0;i<26;i++)cout<<"L7 sig "<<i<<" survives="<<survives7[i]<<" "<<witness7[i]<<endl;
 cur=extend(cur);cout<<"prefix7 states="<<cur.size()<<endl;
 array<bool,26> survives8{};array<string,26>witness8{};
 for(const auto&kv:cur){
  State p=prevstate(kv.first);
  for(int l8=1;l8<=LIM;l8++){
   State ns=trans(p,l8);if(empty(ns))continue;
   int si=sigIndex(sig(ns));if(si<0)continue;
   int lr=l8%M;
   for(int prev=0;prev<M;prev++)
    if(!survives8[si]&&intersects(kv.second.bits[prev],maskNoTarget[prev][lr])){
     survives8[si]=true;
     witness8[si]="prev="+to_string(prev)+" last="+to_string(lr);
     break;
    }
  }
 }
 for(int i=0;i<26;i++)cout<<"L8 sig "<<i<<" survives="<<survives8[i]<<" "<<witness8[i]<<endl;
 int n6=count(survives6.begin(),survives6.end(),true);
 int n7=count(survives7.begin(),survives7.end(),true);
 int n8=count(survives8.begin(),survives8.end(),true);
 cout<<"survivor counts: L6="<<n6<<" L7="<<n7<<" L8="<<n8<<endl;
 assert(n6==11&&n7==15&&n8==1);
 cout<<"PASS: exhaustive mod-36 distance-moment filter"<<endl;
}
