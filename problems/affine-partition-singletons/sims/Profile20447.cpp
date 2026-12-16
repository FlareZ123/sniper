#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <cstdint>
using namespace std;
constexpr int q=17;
using Arr=array<unsigned char,17>;
struct Half { uint64_t pack; };
int pows[17][17];
int key(int mass,array<int,4> v){int k=mass;for(auto x:v)k=k*17+x;return k;}
uint64_t getpack(const Arr&a,int l,int r){uint64_t u=0;for(int i=l;i<r;++i)u|=uint64_t(a[i])<<(5*(i-l));return u;}
vector<vector<uint64_t>> bucket(18*17*17*17*17);
long long first=0,second=0,join=0;
long long hist[17][137]{};
void emit(Arr &a){
  int degree=0, coeff[17]={};int cost=0;
  for(int x=0;x<17;++x)cost+=a[x]*(a[x]-1)/2;
  for(int d=1;d<=16;++d){int c=0;for(int x=0;x<17;++x)c+=a[x]*pows[x][16-d];coeff[d]=(17-c%17)%17;if(coeff[d])degree=d;}
  assert(degree<=11);++join;hist[degree][cost]++;
  if(degree<=9){
    bool ok=degree==0 && all_of(a.begin(),a.end(),[](int r){return r==1;});
    for(int t=0;t<17;++t)for(int e:{1,16})for(int b:{1,9}){
      bool match=true;for(int x=0;x<17;++x)if(a[x]!=(b*(1+e*pows[(x-t+17)%17][8]))%17)match=false;
      if(match){assert(degree==8 && cost==(b==1?8:36));ok=true;}
    }assert(ok);
  }
  cout<<degree<<' '<<cost;for(int d=1;d<=11;++d)cout<<' '<<coeff[d];for(auto x:a)cout<<' '<<int(x);cout<<'\n';
}
void rec(Arr&a,int i,int end,int mass,array<int,4> v,bool left){
 if(i==end){if(left){bucket[key(mass,v)].push_back(getpack(a,0,8));++first;}else{++second;for(int &x:v)x=(17-x)%17;for(uint64_t u:bucket[key(17-mass,v)]){for(int j=0;j<8;++j)a[j]=(u>>(5*j))&31;emit(a);}}return;}
 for(int x=0;x<=16 && x+mass<=17;++x){a[i]=x;rec(a,i+1,end,mass+x,v,left);for(int k=0;k<4;++k)v[k]=(v[k]+pows[i][k+1])%17;}
}
int main(){for(int x=0;x<17;++x){pows[x][0]=1;for(int k=1;k<17;++k)pows[x][k]=pows[x][k-1]*x%17;}
 Arr a{};rec(a,0,8,0,{},true);rec(a,8,17,0,{},false);
 assert(first==1081567 && second==3124541 && join==14213);
 assert(hist[0][0]==1 && hist[8][8]==34 && hist[8][36]==34);
 for(int d=1;d<=11;++d)for(int c=0;c<(d==11?6:8);++c)assert(hist[d][c]==0);
 cerr<<"half "<<first<<' '<<second<<" join "<<join<<'\n';for(int d=0;d<=11;++d){cerr<<d<<":";for(int c=0;c<=136;++c)if(hist[d][c])cerr<<' '<<c<<'='<<hist[d][c];cerr<<'\n';}}
