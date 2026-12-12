#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error "Compile without NDEBUG; assertions certify the theorem."
#endif
using namespace std;
using W=uint64_t;
constexpr int FULL=4095;
W down[64]; int bit[3][3];
int pc(int x){return __builtin_popcount((unsigned)x);}
struct P{array<int,3> u{},a{};};
// 0: all distinct, 1: 0=1, 2: 0=2, 3: 1=2, 4: all equal
int part(int x,int y,int z){return x==y?(x==z?4:1):x==z?2:y==z?3:0;}
int pairs[5]={0,1,2,4,7};
int cnt[5]={3,2,2,2,1};
int adjbit(int i,int j){if(i>j)swap(i,j);return i==0?(j==1?1:2):4;}
// for each equality partition: unrestricted, r<=7, r<=8, t=0, t<=1
using Sig=array<array<W,5>,5>;
W rev(W x){
 x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);
 x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);
 x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);
 x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);
 x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);
 return (x<<32)|(x>>32);
}
Sig signature(const P&p,int adj){
 Sig out{}; int uni=p.u[0]|p.u[1]|p.u[2], inter=p.u[0]&p.u[1]&p.u[2];

 for(int x=p.a[0];x;x&=x-1){int X=x&-x;
 for(int y=p.a[1];y;y&=y-1){int Y=y&-y;
 for(int z=p.a[2];z;z&=z-1){int Z=z&-z, v[]={X,Y,Z}, m=0;
 int q=part(X,Y,Z);if(pairs[q]&adj)continue;
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j&&!(v[i]&p.u[j]))m|=bit[i][j];
 int r=pc(uni&~(X|Y|Z)),t=pc(inter&~(X|Y|Z));
 out[q][0]|=down[m];if(r<=7)out[q][1]|=down[m];if(r<=8)out[q][2]|=down[m];if(!t)out[q][3]|=down[m];if(t<=1)out[q][4]|=down[m];}}}
 return out;
}
bool subset(const Sig&a,const Sig&b){
 for(int q=0;q<5;q++)for(int j=0;j<5;j++)if(a[q][j]&~b[q][j])return false;
 return true;
}
struct Census{
 int high,adj;P p;vector<pair<Sig,P>> sig;uint64_t count=0;
 Census(int h,int f):high(h),adj(f){}
 int nu(int i){return 2+(high>>i&1);}
 int na(int i){int z=0;for(int j=0;j<3;j++)if(i!=j&&(adj&adjbit(i,j)))z++;return 4-(high>>i&1)+z;}
 void add(){if(pc(adj)==2&&(p.u[0]&p.u[1]&p.u[2]))return; ++count;auto s=signature(p,adj);
  for(auto&[t,v]:sig)if(subset(t,s))return;
  sig.erase(remove_if(sig.begin(),sig.end(),[&](auto&v){return subset(s,v.first);}),sig.end());
  sig.emplace_back(s,p);
 }
 void rows(int i,const vector<int>& groups){
  if(i==3){add();return;}
  vector<int> next;
  function<void(int,int,int,int,int)> fill=[&](int j,int ru,int ra,int um,int am){
   if(j==(int)groups.size()){if(!ru&&!ra){for(int k=0;k<i;k++)if((adj&adjbit(k,i))&&pc(um&p.u[k])!=1)return;p.u[i]=um;p.a[i]=am;rows(i+1,next);}return;}
   int g=groups[j],n=pc(g),rem=0;
   for(int k=j+1;k<(int)groups.size();k++)rem+=pc(groups[k]);
   bool allowU=true,allowA=true;for(int k=0;k<i;k++)if(adj&adjbit(k,i)){if(g&p.a[k])allowU=false;if(g&p.u[k])allowA=false;}
   for(int cu=max(0,ru-rem);cu<=min(n,ru)&&(!cu||allowU);cu++)
   for(int ca=max(0,ra-rem);ca<=min(n-cu,ra)&&(!ca||allowA);ca++){
    if(ru+ra-cu-ca>rem)continue;
    int rest=g,U=0,A=0;
    for(int k=0;k<cu;k++){int b=rest&-rest;U|=b;rest^=b;}
    for(int k=0;k<ca;k++){int b=rest&-rest;A|=b;rest^=b;}
    size_t old=next.size();if(U)next.push_back(U);if(A)next.push_back(A);if(rest)next.push_back(rest);
    fill(j+1,ru-cu,ra-ca,um|U,am|A);next.resize(old);
   }
  };fill(0,nu(i),na(i),0,0);
 }
 void run(){int u=nu(0),a=na(0);p.u[0]=(1<<u)-1;p.a[0]=((1<<(u+a))-1)^p.u[0];rows(1,{p.u[0],p.a[0],FULL^(p.u[0]|p.a[0])});}
};
bool compatible(const Sig&a,const Sig&b,int hA,int hB){
 if(pc(hB)>=2)return compatible(b,a,hB,hA);
 bool concentrated=pc(hA)>=2;
 for(int q=0;q<5;q++){
  if(!concentrated||cnt[q]==1){if(a[q][0]&rev(b[q][0]))return true;}
  else if(cnt[q]==2){if((a[q][2]&rev(b[q][0]))||(a[q][0]&rev(b[q][4])))return true;}
  else{if((a[q][1]&rev(b[q][0]))||(a[q][2]&rev(b[q][4]))||(a[q][0]&rev(b[q][3])))return true;}
 }
 return false;
}
void printp(const P&p){for(int i=0;i<3;i++)cout<<p.u[i]<<","<<p.a[i]<<" ";cout<<"\n";}
int main(){
 int t=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)bit[i][j]=1<<t++;
 for(int m=0;m<64;m++){int s=m;do{down[m]|=W(1)<<s;if(!s)break;s=(s-1)&m;}while(true);}
 vector<Census>C;for(int h=0;h<8;h++)for(int f=0;f<7;f++){
  bool ok=true;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if((f&adjbit(i,j))&&(h>>i&1)&&(h>>j&1))ok=false;
  if(!ok)continue;
  C.emplace_back(h,f);auto&c=C.back();c.run();cout<<"case "<<h<<","<<f<<": "<<c.count<<" orbits, "<<c.sig.size()<<" minimal signatures\n"<<flush;
 }
 uint64_t checked=0,failures=0,provedPairs=0,provedCases=0,orbits=0,minima=0;
 for(auto& c:C){orbits+=c.count;minima+=c.sig.size();}
 for(auto& a:C)for(auto& b:C)if(make_pair(a.high,a.adj)<=make_pair(b.high,b.adj)&&!(a.high&b.high)&&(a.adj|b.adj)!=7){
  uint64_t k=0,bad=0;
  for(auto&[s,p]:a.sig)for(auto&[u,v]:b.sig){
   ++k;if(!compatible(s,u,a.high,b.high)){
    if(!bad){cout<<"FAIL "<<a.high<<","<<a.adj<<" vs "<<b.high<<","<<b.adj<<"\n";printp(p);printp(v);}
    bad++;
   }
  }
  checked+=k;failures+=bad;
  bool theoremCase=(a.high!=7&&b.high!=7)||pc(a.adj|b.adj)==2;
  if(theoremCase){assert(bad==0);provedPairs+=k;++provedCases;}
  cout<<"compat "<<a.high<<","<<a.adj<<" / "<<b.high<<","<<b.adj<<": "<<k<<" pairs, "<<bad<<" failures\n"<<flush;
 }
 P obstructionA{{3,192,768},{60,3840,195}};
 P obstructionB{{7,7,448},{56,448,7}};
 assert(!compatible(signature(obstructionA,0),signature(obstructionB,0),0,7));
 cout<<"total "<<checked<<" failures "<<failures<<"\n";
 cout<<"orbits "<<orbits<<" minima "<<minima<<" cases "<<C.size()<<"\n";
 cout<<"proved case pairs "<<provedCases<<" minimal-signature pairs "<<provedPairs<<" PASS\n";
}
