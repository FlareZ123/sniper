// Exhaustive three-rank-two row-space classification, binary 4 by 4 matrices.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint16_t;
Mask kr[65536],kl[65536]; int rk[65536];
constexpr int Z=0x21, W=0x8400;
int mul(int a,int v){int x=0;for(int i=0;i<4;i++)if(v>>i&1)x^=(a>>(4*i))&15;return x;}
int mm(int a,int b){int x=0;for(int i=0;i<4;i++)x|=mul(a,(b>>(4*i))&15)<<(4*i);return x;}
int tr(int a){int b=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)b|=1<<(4*j+i);return b;}
vector<int> span(const vector<int>&b){vector<int>s={0};for(int a:b){int n=s.size();for(int j=0;j<n;j++)s.push_back(a^s[j]);}sort(s.begin(),s.end());return s;}
bool has(const vector<int>&s,int a){return binary_search(s.begin(),s.end(),a);}
int red(int a,const vector<int>&s){int r=a;for(int t:s)r=min(r,a^t);return r;}
struct Coset{int v,l,r,n2;};
int main(){
 for(int a=0;a<65536;a++){
  int t=tr(a);for(int x=1;x<16;x++){if(mul(a,x)==0)kr[a]|=1<<x;if(mul(t,x)==0)kl[a]|=1<<x;}
  rk[a]=4-__builtin_ctz((unsigned)(__builtin_popcount(kr[a])+1));
 }
 int nThird=0,nBase=0;long long total[6]={},n41=0,n40=0,n5=0;
 set<vector<int>> marked;
 for(int t=1;t<65536;t++)if(rk[t]==2&&!(kr[t]&(kr[Z]|kr[W]))&&!(kl[t]&(kl[Z]|kl[W]))){
  nThird++;auto s=span({Z,W,t});assert(s.size()==8);int l=0,r=0,n2=0;bool ok=true;
  for(int x:s)if(x){if(rk[x]<2||(l&kl[x])||(r&kr[x])){ok=false;break;}l|=kl[x];r|=kr[x];n2+=rk[x]==2;}
  if(!ok)continue;nBase++;
  vector<Coset>cs;vector<int>idx(65536,-1);
  for(int v=1;v<65536;v++)if(red(v,s)==v){
   int ll=l,rr=r,nn=0;bool ok=true;
   for(int a:s){int x=v^a;if(rk[x]<2||(ll&kl[x])||(rr&kr[x])){ok=false;break;}ll|=kl[x];rr|=kr[x];nn+=rk[x]==2;}
   if(ok){for(int a:s)idx[v^a]=cs.size();cs.push_back({v,ll^l,rr^r,nn});}
  }
  for(int i=0;i<(int)cs.size();i++)for(int j=i+1;j<(int)cs.size();j++){
   auto u=cs[i],v=cs[j];if((u.l&v.l)||(u.r&v.r))continue;int k=idx[u.v^v.v];if(k<=j)continue;
   auto w=cs[k];if((w.l&(u.l|v.l))||(w.r&(u.r|v.r)))continue;
   int nr=n2+u.n2+v.n2+w.n2;assert(nr>=3&&nr<=5);total[nr]++;if(nr!=3)continue;
   auto M=span({Z,W,t,u.v,v.v});assert(M.size()==32);vector<int> R2,R3;
   for(int x:M){if(rk[x]==2)R2.push_back(x);if(rk[x]==3)R3.push_back(x);}
   assert(R2.size()==3&&R3.size()==6);bool f41=false,f40=false,f5=false;
   for(int z:R2){vector<int> p;bool ok=true;
    for(int x:R3){if(!has(R3,x^z)){ok=false;break;}if(x<(x^z))p.push_back(x);}
    if(!ok)continue;assert(p.size()==3);int sum=p[0]^p[1]^p[2];
    if(sum==0||sum==z)f41=true;else{
     f40=true;auto S=span({z,p[0],p[1],p[2]});assert(S.size()==16);
     int extra=0;for(int x:R2)if(x!=z&&has(S,x)){assert(!extra);extra=x;}assert(extra);
     assert(extra==sum||extra==(sum^z));
     if(z==Z&&extra==W)assert(marked.insert(M).second);
    }
   }
   vector<array<int,3>> pl[3];
   for(int i=0;i<3;i++)for(int x:R3)if(x<(x^R2[i])&&has(R3,x^R2[i]))pl[i].push_back({R2[i],x,x^R2[i]});
   for(auto a:pl[0])for(auto b:pl[1])for(auto c:pl[2]){
    set<int>T;for(auto u:{a,b,c})for(int x:u)T.insert(x);if(T.size()!=9)continue;
    int m=0;for(int x:a)for(int y:b)for(int z:c)m+=(x^y^z)==0;
    if(m==1)f5=true;
   }
   n41+=f41;n40+=f40;n5+=f5;
  }
 }
 cout<<"third="<<nThird<<" bases="<<nBase<<" ext="<<total[3]<<","<<total[4]<<","<<total[5]<<"\n";
 cout<<"s4 exception="<<n41<<" s4 chain="<<n40<<" s5="<<n5<<" role-normalized="<<marked.size()<<"\n";
 assert(nThird==216&&nBase==216&&total[3]==21816&&total[4]==1560&&total[5]==246);
 assert(n41==0&&n40==72&&n5==0&&marked.size()==12);
 const auto rep=span({0x21,0x968e,0xa7d4,0xb55a,0x6d6d});assert(marked.count(rep));
 // Stabilizer fixing Z and W: L=diag(A,B), R=L^-1, with A,B in GL2.
 set<vector<int>> orbit;
 for(int a=1;a<4;a++)for(int b=1;b<4;b++)if(a!=b)
 for(int c=1;c<4;c++)for(int d=1;d<4;d++)if(c!=d){
  int L=a|(b<<4)|(c<<10)|(d<<14),R=0;
  for(int i=0;i<4;i++)for(int j=1;j<16;j++)if(mul(L,j)==(1<<i))R|=j<<(4*i);
  assert(mm(L,R)==0x8421&&mm(mm(L,Z),R)==Z&&mm(mm(L,W),R)==W);
  vector<int>M;for(int x:rep)M.push_back(mm(mm(L,x),R));sort(M.begin(),M.end());orbit.insert(M);
 }
 assert(orbit==marked);cout<<"one marked orbit of size "<<orbit.size()<<"\n";
}
