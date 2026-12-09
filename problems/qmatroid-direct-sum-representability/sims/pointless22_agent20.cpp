#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// Exact enumeration of projective bihomogeneous forms of bidegree (2,2).
// q=4 uses GF(2)[w]/(w^2+w+1); the other q are prime.
int add[6][6],mul[6][6];
int times4(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&4)a^=7;}return c;}
void run(int q){
 for(int a=0;a<q;++a)for(int b=0;b<q;++b){add[a][b]=q==4?a^b:(a+b)%q;mul[a][b]=q==4?times4(a,b):a*b%q;}
 vector<array<int,3>> P={{0,0,1}};for(int a=0;a<q;++a)P.push_back({1,a,mul[a][a]});
 vector<array<int,9>> rows;for(auto x:P)for(auto y:P){array<int,9> v{};for(int i=0;i<3;++i)for(int j=0;j<3;++j)v[3*i+j]=mul[x[i]][y[j]];rows.push_back(v);}
 uint64_t max=1,total=0,pointless=0;for(int i=0;i<9;++i)max*=q;
 for(uint64_t n=1;n<max;++n){array<int,9> c{};auto k=n;int first=-1;for(int i=0;i<9;++i){c[i]=k%q;k/=q;if(first<0&&c[i])first=c[i];}if(first!=1)continue;++total;
   bool good=true;for(const auto &v:rows){int z=0;for(int i=0;i<9;++i)z=add[z][mul[c[i]][v[i]]];if(!z){good=false;break;}}
   pointless+=good;
 }
 uint64_t i2=q*(q-1)/2,sub=q*(q-1)*(q-2)/2,norm=sub*q*(q*q-1)/2;
 assert(total==(max-1)/(q-1));assert(pointless==i2*i2+norm);
 cout<<"q="<<q<<" projective="<<total<<" product="<<i2*i2<<" norm="<<norm<<" pointless="<<pointless<<'\n';
}
int main(){for(int q:{2,3,4,5})run(q);}
