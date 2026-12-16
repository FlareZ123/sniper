#include <algorithm>
#include <bitset>
#include <cmath>
#include <iostream>
#include <vector>
#include <array>
#include <random>
#include <fstream>
using namespace std;
using P=pair<int,int>;using V=vector<P>;
const int M=1024;
vector<V> codes={
{{0,0},{0,1},{0,7},{0,13},{0,14},{3,0},{3,2},{3,4},{3,6},{8,0},{8,2},{8,4},{8,6},{11,0},{11,1},{11,2}},
{{0,0},{0,2},{0,8},{0,10},{1,8},{1,10},{4,0},{4,2},{5,0},{5,3},{5,6},{9,0},{9,2}},
{{0,1},{0,3},{0,9},{0,11},{1,8},{1,10},{4,0},{4,2},{5,0},{5,3},{5,6},{9,0},{9,2}},
{{0,2},{0,8},{0,10},{1,0},{1,8},{1,10},{4,2},{5,0},{5,3},{5,6},{6,0},{9,2},{10,0}},
{{0,2},{0,8},{0,10},{1,8},{1,10},{2,0},{4,2},{5,3},{5,6},{6,0},{7,0},{9,2},{11,0}},
{{5,0},{0,5},{0,14},{13,0},{0,3},{5,1},{0,15},{0,4},{13,1},{3,11},{8,0},{5,10},{8,6},{13,2},{3,12},{8,4},{8,2}},
{{0,15},{0,16},{0,5},{8,8},{13,3},{0,14},{3,13},{13,1},{5,1},{0,4},{5,2},{5,11},{13,2},{3,12},{8,6},{8,4},{8,2},{16,0}},
{{2,6},{0,6},{0,0},{14,0},{2,0},{16,0},{9,7},{12,0},{1,7},{4,6},{0,13},{12,1},{6,7},{16,1},{14,1},{4,0},{2,13},{4,7},{4,13}}
};
// exact Cordero no-return graph, with direct 0->d->0 prefilter
bool ud(const V&z){
 bitset<M> I,J;int n=z.size();
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
  int x=abs(z[i].first-z[j].first),y=abs(z[i].second-z[j].second);
  if(!x){if(I[y])return false;J[y]=1;}if(!y){if(J[x])return false;I[x]=1;}
 }
 array<bitset<M>,M> A{};
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int x=abs(z[i].first-z[j].first),y=abs(z[i].second-z[j].second);A[x][y]=1;}
 bitset<M> R=A[0],Q=R;
 while(Q.any()){size_t i=Q._Find_first();Q[i]=0;auto r=A[i];if(r[0])return false;Q|=r&~R;R|=r;}
 return true;
}
int main(){for(int i=0;i<8;i++){V z=codes[i];for(auto&p:z)swap(p.first,p.second);codes.push_back(z);}int bestN=13,bestK=12;long long tried=0,passed=0;for(int a=0;a<16;a++)for(int b=0;b<16;b++)for(int u=2;u<=30;u++)for(int v=2;v<=30;v++){
 int k=0;V z;for(auto x:codes[a])for(auto y:codes[b]){P t{x.first+u*y.first,x.second+v*y.second};z.push_back(t);k=max(k,t.first+t.second+1);}if((long long)z.size()*bestK<=k*bestN)continue;sort(z.begin(),z.end());z.erase(unique(z.begin(),z.end()),z.end());if((long long)z.size()*bestK<=k*bestN)continue;tried++;if(!ud(z))continue;passed++;bestN=z.size();bestK=k;cout<<"NEW "<<bestN<<'/'<<bestK<<" codes="<<a<<','<<b<<" scales="<<u<<','<<v<<endl;ofstream f("bayonet-aniso-best.txt");for(auto p:z)f<<p.first<<' '<<p.second<<'\n';
 }cout<<"DONE tested="<<tried<<" improved="<<passed<<" ratio="<<bestN<<'/'<<bestK<<endl;}
