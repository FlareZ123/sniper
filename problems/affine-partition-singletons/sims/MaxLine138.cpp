// Exact finite ingredients for the maximal-line exclusion in PG(3,17).
// g++ -O3 -std=c++17 MaxLine138.cpp -o maxline && ./maxline
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mom=array<int,6>;
int pows[17][17];
int mod(int x){ x%=17;return x<0?x+17:x; }
struct Half { uint64_t key,packed; bool operator<(const Half &b)const {return key<b.key;} };
vector<Half> lefts;
int row[17];long long joins=0,leftN=0,rightN=0;
uint64_t key(int mass,const Mom&m){uint64_t k=mass;for(int a:m)k=k*17+a;return k;}
void verify17(){
 int paircost=0;for(int x:row)paircost+=x*(x-1)/2;
 bool ok=true;for(int x:row)if(x!=1)ok=false;
 if(ok){assert(paircost==0);return;}
 for(int a:{1,16,9,8})for(int b=0;b<17;b++){
  bool good=true;for(int x=0;x<17;x++)if(row[x]!=mod((a==1||a==16?1:9)+a*pows[mod(x-b)][8]))good=false;
  if(good){assert(paircost==(a==1||a==16?8:36));return;}
 }
 assert(false&&"unexpected mass17 degree<=9 row");
}
void enumerate17(int i,int end,int mass,Mom m,uint64_t packed,bool left){
 if(i==end){
  if(left){lefts.push_back({key(mass,m),packed});leftN++;}
  else{rightN++;for(int &x:m)x=mod(-x);uint64_t k=key(17-mass,m);
    auto lo=lower_bound(lefts.begin(),lefts.end(),Half{k,0});auto hi=upper_bound(lo,lefts.end(),Half{k+1,0});
    // upper_bound(k+1) could include key k+1; use exact check below.
    for(auto it=lo;it!=hi&&it->key==k;++it){for(int j=0;j<8;j++)row[j]=(it->packed>>(5*j))&31;verify17();joins++;}
  }
  return;
 }
 for(int x=0;x<=16&&mass+x<=17;x++){
  row[i]=x;enumerate17(i+1,end,mass+x,m,packed|(left?(uint64_t(x)<<(5*i)):0),left);
  for(int j=0;j<6;j++)m[j]=(m[j]+pows[i][j+1])%17;
 }
}
int chi(int x){x=mod(x);if(!x)return 0;return pows[x][8]==1?1:-1;}
int main(){
 for(int x=0;x<17;x++){pows[x][0]=1;for(int j=1;j<17;j++)pows[x][j]=pows[x][j-1]*x%17;}
 enumerate17(0,8,0,{},0,true);sort(lefts.begin(),lefts.end());enumerate17(8,17,0,{},0,false);
 assert(joins==69);cout<<"mass17 degree<=9: "<<joins<<" rows, halves "<<leftN<<","<<rightN<<"\n";
 long long low=0;
 for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)for(int e=0;e<17;e++){
  int sum=0;for(int x=0;x<17;x++){int y=(((a*x+b)*x+c)*x+d)*x+e;sum+=y%17;if(sum>34)break;}
  if(sum==34){++low;assert(a==0&&b==0&&c==0&&d==0&&e==2);}
 }
 assert(low==1);cout<<"mass34 degree<=4: "<<low<<" row\n";
 set<pair<int,int>> allowed={{1,2},{16,2},{2,2},{15,2},{7,10},{10,10},{8,10},{9,10}};
 int cnt=0;
 for(int a=1;a<17;a++)for(int c=0;c<17;c++)for(int b=0;b<17;b++)for(int l=0;l<17;l++)for(int d=0;d<17;d++){
  int sum=0;bool ok=1;
  for(int x=0;x<17;x++){int y=(d+l*x+b*pows[x][2]+c*pows[x][3]+a*pows[x][8])%17;if(y>13){ok=0;break;}sum+=y;if(sum>34){ok=0;break;}}
  if(ok&&sum==34){assert(c==0&&b==0&&l==0&&allowed.count({a,d}));cnt++;}
 }
 assert(cnt==8);cout<<"mass34 capped centered profiles: "<<cnt<<" rows\n";
 vector<pair<int,int>> V;for(int t=0;t<17;t++)V.emplace_back(1,t);V.emplace_back(0,1);
 int A[18][18];for(int i=0;i<18;i++)for(int j=0;j<18;j++)A[i][j]=chi(V[i].first*V[j].second-V[i].second*V[j].first);
 set<unsigned> masks,sub;
 for(int i=0;i<18;i++)for(int j=i+1;j<18;j++)for(int sig:{-1,1}){
  unsigned u=0;for(int k=0;k<18;k++)if(A[k][i]*A[k][j]*sig==-1)u|=1u<<k;
  assert(__builtin_popcount(u)==8);assert(masks.insert(u).second);
  for(int k=0;k<18;k++)if((u>>k)&1u)assert(sub.insert(u^(1u<<k)).second);
 }
 assert(masks.size()==306&&sub.size()==2448);cout<<"uniform direction masks: "<<masks.size()<<", distinct size-seven subsets: "<<sub.size()<<"\n";
}
