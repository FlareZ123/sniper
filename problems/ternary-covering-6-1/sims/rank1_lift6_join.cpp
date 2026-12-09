// Alternative exact lift for the loose balanced full-weight quotient cases.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using M=__uint128_t;
constexpr M FULL=(M(1)<<81)-1;
constexpr uint32_t F=(1u<<27)-1;
M B[81],E[81];int trans[81][81],en[81],de[81];
M intcov[27][8],external[27][8],centers[27][8];
uint8_t sup[81][27],cm[4];
vector<int> vars[81];
int pc(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int low(M x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
int demand(M U){
 uint32_t a=U&F,b=(U>>27)&F,c=(U>>54)&F;
 return __builtin_popcount(a|b|c)+__builtin_popcount(a&b&c);
}
int add(int a,int b){int x=0,p=1;for(int i=0;i<4;i++,p*=3){x+=(a%3+b%3)%3*p;a/=3;b/=3;}return x;}
int enc(int a){int t=a/27,q=0,p=1;for(int j=0;j<3;j++,p*=3){q+=(a%3-t+3)%3*p;a/=3;}return 27*t+q;}
void init(){
 for(int a=0;a<81;a++){en[a]=enc(a);de[en[a]]=a;}
 for(int a=0;a<81;a++){
  for(int b=0;b<81;b++)trans[a][b]=add(a,b);
  for(int b:{0,1,2,3,6,9,18,27,54})B[en[a]]|=M(1)<<en[add(a,b)];
  E[en[a]]=(M(1)<<en[add(a,40)])|(M(1)<<en[add(a,80)]);
 }
 for(int q=0;q<27;q++)for(int p=0;p<8;p++){
  for(int t=0;t<3;t++)if(p>>t&1){int x=q+27*t;intcov[q][p]|=B[x];external[q][p]|=E[x];centers[q][p]|=M(1)<<x;}
  cm[__builtin_popcount(p)]|=1u<<p;
  for(M x=intcov[q][p];x;x&=x-1)sup[low(x)][q]|=1u<<p;
 }
 for(int x=0;x<81;x++)for(int q=0;q<27;q++)if(sup[x][q])vars[x].push_back(q);
}
M exp(M S,M* b){M x=0;for(;S;S&=S-1)x|=b[low(S)];return x;}
struct Candidate{M I,E,C;};
vector<Candidate> lib[17];
void library(const char*file,int maxdem){
 ifstream in(file);assert(in);
 array<int,8>s;uint64_t n=0;
 if(maxdem>=9)lib[9].reserve(6480);
 if(maxdem>=10)lib[10].reserve(3888);
 if(maxdem>=11)lib[11].reserve(107892);
 if(maxdem>=12)lib[12].reserve(440316);
 if(maxdem>=13)lib[13].reserve(2810052);
 if(maxdem>=14)lib[14].reserve(13039380);
 while(in>>s[0]){
  for(int i=1;i<8;i++)in>>s[i];
  M I=0;for(int x:s)I|=B[en[x]];
  int d=demand(FULL^I);if(d>maxdem)continue;
  n++;
  // Each unanchored mask occurs exactly once: the translation of zero
  // must be its smallest center.
  for(int t=0;t<81;t++){
   bool ok=true;
   for(int x:s)if(trans[t][x]<t){ok=false;break;}
   if(!ok)continue;
   M I1=0,E1=0,C=0;
   for(int x:s){int y=en[trans[t][x]];I1|=B[y];E1|=E[y];C|=M(1)<<y;}
   lib[d].push_back({I1,E1,C});
  }
 }
 uint64_t total=0;
 for(int d=0;d<=maxdem;d++)total+=lib[d].size();
 assert(total*8==n*81);
 cerr<<"library anchored="<<n<<" all="<<total<<"\n";
}
using State=array<uint8_t,27>;
M target,C2found;uint64_t nodes=0;
int mincount(uint8_t d){for(int c=0;c<=3;c++)if(d&cm[c])return c;return 4;}
bool complete(State s){
 nodes++;
 while(true){
  int lo[27],sum=0;
  for(int q=0;q<27;q++){if(!s[q])return false;lo[q]=mincount(s[q]);sum+=lo[q];}
  if(sum>8)return false;
  bool change=false;
  for(int q=0;q<27;q++){
   int hi=min(3,8-sum+lo[q]);
   uint8_t keep=0;for(int c=lo[q];c<=hi;c++)keep|=cm[c];
   uint8_t t=s[q]&keep;
   if(t!=s[q]){s[q]=t;change=true;}
  }
  if(change)continue;
  int best=28,pt=-1;
  for(M a=target;a;a&=a-1){
   int x=low(a),n=0,last=-1;bool guaranteed=false;
   for(int q:vars[x]){
    uint8_t h=s[q]&sup[x][q];
    if(!h)continue;
    if(h==s[q]){guaranteed=true;break;}
    n++;last=q;
   }
   if(guaranteed)continue;
   if(!n)return false;
   if(n==1){s[last]&=sup[x][last];change=true;break;}
   if(n<best){best=n;pt=x;}
  }
  if(change)continue;
  if(pt<0){
   C2found=0;
   for(int q=0;q<27;q++){int a=__builtin_ctz(s[q]&cm[lo[q]]);C2found|=centers[q][a];}
   assert(pc(C2found)<=8&&(exp(C2found,B)&target)==target);
   return true;
  }
  for(int q:vars[pt])if(s[q]&sup[pt][q]){
   State t=s;t[q]&=sup[pt][q];
   if(complete(t))return true;
   s[q]&=~sup[pt][q];
   if(!s[q])break;
  }
  return false;
 }
}
bool lift(M R,M t){
 target=t;State s{};
 for(int q=0;q<27;q++){
  M L=(M(1)<<q)|(M(1)<<(q+27))|(M(1)<<(q+54)),r=R&L;
  for(int a=0;a<8;a++)if((external[q][a]&r)==r)s[q]|=1u<<a;
 }
 return complete(s);
}
void print(M x){for(;x;x&=x-1)cout<<de[low(x)]<<" ";cout<<"\n";}
int main(int argc,char**argv){
 assert(argc==3);
 init();int maxdem=atoi(argv[2]);assert(maxdem>=0&&maxdem<=16);
 library(argv[1],maxdem);
 int id;
 while(cin>>id){
  M C0=0;
  for(int i=0;i<8;i++){int x;cin>>x;C0|=M(1)<<en[x];}
  M I0=exp(C0,B),E0=exp(C0,E),U0=FULL^I0;
  int d0=demand(U0);assert(d0<=maxdem);
  uint64_t passed=0,examined=0;nodes=0;
  for(int d=0;d<=d0;d++)for(const auto& a:lib[d]){
   examined++;
   M R=(U0&~a.E)|(FULL&~(a.I|E0));
   if(demand(R)>8)continue;
   passed++;
   if(lift(R,FULL&~(E0|a.E))){
    assert((I0|a.E|exp(C2found,E))==FULL);
    assert((a.I|E0|exp(C2found,E))==FULL);
    assert((exp(C2found,B)|E0|a.E)==FULL);
    cout<<id<<" COVER\n";print(C0);print(a.C);print(C2found);return 1;
   }
  }
  cout<<id<<" 0 "<<examined<<" "<<passed<<" "<<nodes<<"\n"<<flush;
 }
}
