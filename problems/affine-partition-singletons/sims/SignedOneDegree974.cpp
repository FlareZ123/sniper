#include <cstdint>
#include <array>
#include <vector>
#include <unordered_map>
#include <iostream>
#include <algorithm>
using namespace std;
int p=17,pw[17][6],a[17];
using V=array<int,6>;
struct H{uint64_t pack;};
unordered_map<uint64_t,vector<uint64_t>> tab;
uint64_t key(int mass,V v){uint64_t k=mass;for(int x:v)k=k*17+x;return k;}
void rec(int i,int end,int mass,V v,bool left){
 if(i==end){if(left){uint64_t k=0;for(int j=1;j<=8;j++)k|=uint64_t(a[j])<<(5*(j-1));tab[key(mass,v)].push_back(k);}else{V w;for(int j=0;j<6;j++)w[j]=(17-v[j])%17;auto it=tab.find(key(18-mass,w));if(it==tab.end())return;for(auto k:it->second){for(int j=1;j<=8;j++)a[j]=(k>>(5*(j-1)))&31;int cost=1;for(int x=1;x<17;x++)cost+=a[x]*(a[x]-1)/2;cout<<cost;for(int x=0;x<17;x++)cout<<' '<<a[x];cout<<'\n';}}return;}
 for(int x=0;x<=12&&mass+x<=18;x++){a[i]=x;rec(i+1,end,mass+x,v,left);for(int j=0;j<6;j++)v[j]=(v[j]+pw[i][j])%17;}
}
int main(){for(int x=1;x<17;x++){int y=x;for(int j=0;j<6;j++){pw[x][j]=y;y=y*x%17;}}a[0]=-1;rec(1,9,0,{},true);rec(9,17,0,{},false);}
