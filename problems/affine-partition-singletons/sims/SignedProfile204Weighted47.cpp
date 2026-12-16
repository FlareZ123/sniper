#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <unordered_map>
#include <cstdint>
#include <cassert>
using namespace std;
using Arr=array<int,17>;
int pows[17][17];
using V=array<int,5>;
uint64_t key(int mass,V v){uint64_t k=mass;for(auto x:v)k=k*17+x;return k;}
unordered_map<uint64_t,vector<uint64_t>> bucket;
uint64_t pack(Arr&a){uint64_t x=0;for(int i=1;i<=8;++i)x|=uint64_t(a[i])<<(5*(i-1));return x;}
long long first=0,second=0,join=0,hist[17][200]{};
void emit(Arr&a){int coeff[17]={};int degree=0,cost=0;for(int x=0;x<17;++x)cost+=a[x]*(a[x]-1)/2;
 for(int d=1;d<=16;++d){int c=0;for(int x=0;x<17;++x)c+=a[x]*pows[x][16-d];coeff[d]=(-c%17+17)%17;if(coeff[d])degree=d;}
 assert(degree<=10);++join;hist[degree][cost]++;
 cout<<degree<<' '<<cost;for(int d=1;d<=11;++d)cout<<' '<<coeff[d];for(auto x:a)cout<<' '<<x;cout<<'\n';
}
void rec(Arr&a,int i,int end,int mass,V v,bool left){
 if(i==end){if(left){bucket[key(mass,v)].push_back(pack(a));++first;}else{++second;for(int&x:v)x=(17-x)%17;auto it=bucket.find(key(18-mass,v));if(it!=bucket.end())for(uint64_t u:it->second){for(int j=1;j<=8;++j)a[j]=(u>>(5*(j-1)))&31;emit(a);}}return;}
 for(int x=0;x<=16 && x+mass<=18;++x){a[i]=x;rec(a,i+1,end,mass+x,v,left);for(int k=0;k<5;++k)v[k]=(v[k]+pows[i][k+1])%17;}
}
int main(){for(int x=0;x<17;++x){pows[x][0]=1;for(int k=1;k<17;++k)pows[x][k]=pows[x][k-1]*x%17;}
 Arr a{};a[0]=-1;rec(a,1,9,0,{},true);rec(a,9,17,0,{},false);
 cerr<<"half "<<first<<' '<<second<<" join "<<join<<'\n';for(int d=0;d<=10;++d){cerr<<d<<":";for(int c=0;c<200;++c)if(hist[d][c])cerr<<' '<<c<<'='<<hist[d][c];cerr<<'\n';}}
