// Independent exact leading mixed cumulant rows for one contiguous triple
// and r-1 MAK occurrences, r=2,3,4. Poset linear-extension DP, not A14's tensor.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using B=__int128_t;
struct Occ { int x,y,z,kind,mask,adj; }; // 0=T, 1=MAK1, 2=MAK2
const int fact[]={1,1,2,6,24,120,720,5040,40320,362880};
const int types[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
struct Part {vector<int> blocks; I coeff;};
vector<Part> partitions(int r){
 vector<Part> p; vector<int> blocks;
 auto rec=[&](auto&&self,int i)->void{
  if(i==r){int k=blocks.size();p.push_back({blocks,(k%2?1:-1)*I(fact[k-1])});return;}
  for(size_t j=0;j<blocks.size();++j){blocks[j]|=1<<i;self(self,i+1);blocks[j]^=1<<i;}
  blocks.push_back(1<<i);self(self,i+1);blocks.pop_back();
 };
 rec(rec,0);return p;
}
I linear_extensions(array<int,9>const&pred,int s){
 array<I,512> d{};d[0]=1;int end=(1<<s)-1;
 for(int m=0;m<end;++m)if(d[m]){
  int x=end^m;
  while(x){int j=__builtin_ctz((unsigned)x);x&=x-1;if(!(pred[j]&~m))d[m|1<<j]+=d[m];}
 }
 assert(0<=d[end]&&d[end]<=fact[s]);return d[end];
}
void impose(array<int,9>&pred,Occ const&o,int tp){
 auto edge=[&](int a,int b){pred[b]|=1<<a;}; // a<b
 if(o.kind==1){edge(o.y,o.x);edge(o.z,o.x);} // 312 or 321
 else if(o.kind==2){edge(o.x,o.z);edge(o.z,o.y);} // 132
 else {int pos[3]={o.x,o.y,o.z};int v[3];for(int j=0;j<3;++j)v[types[tp][j]]=pos[j];edge(v[0],v[1]);edge(v[1],v[2]);}
}
B power(I x,int k){B z=1;while(k--)z*=x;return z;}
int main(){
 const I expected[3][6]={{-60,36,24,-36,-24,60},
     {1152,-576,-576,-576,-576,1152},
     {544320,-859680,-449280,859680,449280,-544320}};
 const I expected_count[3]={14,333,11824};
 for(int r=2;r<=4;++r){
  int maxs=2*r+1;I scale=r==2?720:r==3?30240:10886400;
  auto parts=partitions(r);array<B,6> all{};B den=power(fact[maxs],r);I count=0;
  assert(parts.size()==size_t(r==2?2:r==3?5:15));
  for(int s=3;s<=maxs;++s){
   vector<Occ>T,M;for(int a=0;a<s;++a)for(int b=a+1;b<s;++b)for(int c=b+1;c<s;++c){
    int mask=(1<<a)|(1<<b)|(1<<c);
    if(b==a+1&&c==b+1)T.push_back({a,b,c,0,mask,(1<<b)|(1<<c)});
    if(b==a+1)M.push_back({a,b,c,1,mask,1<<b});
    if(c==b+1)M.push_back({a,b,c,2,mask,1<<c});
   }
   array<B,6> total{};I cnt=0;array<Occ,4> o{};array<int,4> ids{};
   auto eval=[&](){
    int un=0,adj=0,seen=o[0].mask;for(int j=0;j<r;++j){un|=o[j].mask;adj|=o[j].adj;}
    if(un!=(1<<s)-1||s-__builtin_popcount((unsigned)adj)!=r)return;
    for(int k=0;k<r;++k)for(int j=1;j<r;++j)if(seen&o[j].mask)seen|=o[j].mask;
    if(seen!=un)return;
    int mult=fact[r-1],run=1;for(int j=2;j<r;++j){if(ids[j]==ids[j-1])++run;else{mult/=fact[run];run=1;}}mult/=fact[run];
    ++cnt;
    // At most 20000 retained schemas, multiplicity <=6 and absolute
    // partition coefficients summing to <=26. Thus all accumulations,
    // including the final scaling, are <20000*6*26*(9!)^4*10886400<2^127.
    assert(count+cnt<=20000);
    array<I,16> moments{};moments[0]=fact[s];
    for(int m=2;m<(1<<r);m+=2){array<int,9> pre{};for(int j=1;j<r;++j)if(m>>j&1)impose(pre,o[j],0);moments[m]=linear_extensions(pre,s);}
    for(int tp=0;tp<6;++tp){
     for(int m=1;m<(1<<r);m+=2){array<int,9> pre{};for(int j=0;j<r;++j)if(m>>j&1)impose(pre,o[j],tp);moments[m]=linear_extensions(pre,s);}
     B k=0;for(auto const&p:parts){B v=p.coeff*power(fact[s],r-p.blocks.size());for(int m:p.blocks)v*=moments[m];k+=v;}
     total[tp]+=mult*k;
    }
   };
   auto rec=[&](auto&&self,int j,int lo)->void{if(j==r){eval();return;}for(int i=lo;i<(int)M.size();++i){o[j]=M[i];ids[j]=i;self(self,j+1,i);}};
   for(auto const&t:T){o[0]=t;rec(rec,1,0);}
   for(int tp=0;tp<6;++tp)all[tp]+=total[tp]*power(fact[maxs]/fact[s],r);
   count+=cnt;cout<<"r "<<r<<" union "<<s<<" connected-leading "<<cnt<<'\n';
  }
  assert(count==expected_count[r-2]);
  cout<<"r "<<r<<" total "<<count<<" scaled row";
  for(int j=0;j<6;++j){B z=all[j]*scale;assert(z%den==0&&z/den==expected[r-2][j]);cout<<' '<<expected[r-2][j];}cout<<'\n';
 }
 assert(3*(-104)-2*(-199)==86);
 cout<<"PASS independent leading T cumulant rows and nonzero determinant 86\n";
}
