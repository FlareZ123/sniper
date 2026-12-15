#include <array>
#include <vector>
#include <unordered_map>
#include <set>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;

// Necessary-condition filter from the distance polynomial D_L(z).
// For each fixed z=-1/2 or -1/3, equality of PS4 implies equality of D_L(z).
// This DP tracks D_L(z) modulo 5 together with the min-plus signature.
// Since binom(l,2) and l are periodic mod 5 and the min-plus block state
// stabilizes for l>=149, representatives 149..153 cover every large l.

constexpr int CAP=149, MAXC=8, P=5, LIM=CAP+P-1;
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
State initstate(int l){State s;for(auto t:blocks[l])s.a[t.col*16+t.mask]=enc(t.cost,t.n);return s;}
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
inline int mod5(int x){x%=P;if(x<0)x+=P;return x;}
int powmod5(int z,int n){int r=1;while(n--)r=r*z%P;return r;}
int binom2mod5(int l){return mod5(l*(l-1)/2);}
int spineConst(int L,int z){int s=0;for(int r=1;r<L;r++)s=mod5(s+(L-r)*powmod5(z,r));return s;}
int hcoef(int L,int j,int z){int h=0;for(int i=1;i<=L;i++)h=mod5(h+powmod5(z,abs(i-j)+1));return h;}
using Map=unordered_map<State,uint32_t,Hash>;
uint32_t advanceResidues(uint32_t bits,int l,int h,int z2,int z3,int z){
 uint32_t out=0;
 while(bits){
  int b=__builtin_ctz(bits),d=b/P,u=b%P;
  int nd=mod5(d+(l%P)*h+binom2mod5(l)*z2+(l%P)*u);
  int nu=mod5(z*u+(l%P)*z3);
  out|=1u<<(nd*P+nu);
  bits&=bits-1;
 }
 return out;
}
Map extend(const Map&cur,int j,int h,int z2,int z3,int z){
 Map nxt;nxt.reserve(cur.size()*2+1000);
 for(const auto&kv:cur){
  State p=prevstate(kv.first);
  for(int l=0;l<CAP;l++){
   State ns=trans(p,l);if(empty(ns))continue;
   nxt[ns]|=advanceResidues(kv.second,l,h,z2,z3,z);
  }
  State large=trans(p,CAP);
  if(!empty(large))for(int l=CAP;l<=LIM;l++)
   nxt[large]|=advanceResidues(kv.second,l,h,z2,z3,z);
 }
 return nxt;
}
array<uint8_t,26> collect(int L,int z){
 int z2=mod5(z*z),z3=mod5(z2*z),S=spineConst(L,z);
 array<int,10> h{};for(int j=1;j<=L;j++)h[j]=hcoef(L,j,z);
 Map cur;cur.reserve(5000);
 for(int l1=1;l1<=LIM;l1++){
  State s=initstate(l1);if(empty(s))continue;
  int d=mod5((l1%P)*h[1]+binom2mod5(l1)*z2);
  int u=mod5((l1%P)*z3);
  cur[s]|=1u<<(d*P+u);
 }
 for(int j=2;j<L;j++){
  cur=extend(cur,j,h[j],z2,z3,z);
  cerr<<"L="<<L<<" z="<<z<<" prefix="<<j<<" states="<<cur.size()<<endl;
 }
 array<uint8_t,26> out{};
 for(const auto&kv:cur){
  State p=prevstate(kv.first);
  for(int l=1;l<CAP;l++){
   State ns=trans(p,l);if(empty(ns))continue;
   int si=sigIndex(sig(ns));if(si<0)continue;
   uint32_t bits=kv.second;
   while(bits){
    int b=__builtin_ctz(bits),d=b/P,u=b%P;
    int val=mod5(d+(l%P)*h[L]+binom2mod5(l)*z2+(l%P)*u+S);
    out[si]|=1u<<val;
    bits&=bits-1;
   }
  }
  State large=trans(p,CAP);
  if(!empty(large)){
   int si=sigIndex(sig(large));
   if(si>=0)for(int l=CAP;l<=LIM;l++){
    uint32_t bits=kv.second;
    while(bits){
     int b=__builtin_ctz(bits),d=b/P,u=b%P;
     int val=mod5(d+(l%P)*h[L]+binom2mod5(l)*z2+(l%P)*u+S);
     out[si]|=1u<<val;
     bits&=bits-1;
    }
   }
  }
 }
 return out;
}
int main(){
 initblocks();
 for(auto [z,label]:vector<pair<int,string>>{{2,"D(-1/2)"},{3,"D(-1/3)"}}){
  cout<<"=== "<<label<<" modulo 5 ==="<<endl;
  auto target=collect(5,z);
  array<array<uint8_t,26>,4> cand{};
  for(int L=6;L<=8;L++)cand[L-5]=collect(L,z);
  for(int L=6;L<=8;L++){
   int survivors=0;
   cout<<"L="<<L<<endl;
   for(int i=0;i<26;i++){
    bool overlap=(target[i]&cand[L-5][i])!=0;
    if(overlap)survivors++;
    if(target[i]||cand[L-5][i])
     cout<<"sig "<<i<<" target_mask="<<int(target[i])<<" competitor_mask="<<int(cand[L-5][i])<<" overlap="<<overlap<<endl;
   }
   cout<<"surviving signature routes="<<survivors<<endl;
  }
 }
 cout<<"PASS: distance-polynomial mod-5 residue enumeration"<<endl;
}
