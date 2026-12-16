// Exact enumeration of full-dimensional 0/1 down-set polytopes, d<=5.
// A universal list of nonnegative primitive facet normals is obtained from
// all d-tuples of affinely independent cube vertices. No floating point.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
using Vec=array<int,5>;
int d,N;
vector<Vec> normals;
set<Vec> nset;
vector<array<int,32>> perms;
vector<int> order;
vector<U> immediate;
long long families=0,orbits=0;
int det(const int a[5][5],int n){if(n==0)return 1;if(n==1)return a[0][0];int z=0;for(int j=0;j<n;++j)if(a[0][j]){int b[5][5]{};for(int i=1;i<n;++i){int k=0;for(int l=0;l<n;++l)if(l!=j)b[i-1][k++]=a[i][l];}z+=(j%2?-1:1)*a[0][j]*det(b,n-1);}return z;}
void normal(const vector<int>&v){Vec a{};for(int j=0;j<d;++j){int b[5][5]{};for(int i=1;i<d;++i){int k=0;for(int l=0;l<d;++l)if(l!=j)b[i-1][k++]=((v[i]>>l)&1)-((v[0]>>l)&1);}a[j]=(j%2?-1:1)*det(b,d-1);}int lo=*min_element(a.begin(),a.begin()+d),hi=*max_element(a.begin(),a.begin()+d);if(lo<0&&hi>0)return;if(hi<=0)for(int&i:a)i=-i;int g=0;for(int i:a)g=gcd(g,i);if(!g)return;for(int&i:a)i/=g;nset.insert(a);}
void genNormals(vector<int>&v,int a){if((int)v.size()==d){normal(v);return;}int need=d-v.size();for(int i=a;i<=N-need;++i){v.push_back(i);genNormals(v,i+1);v.pop_back();}}
int dot(const Vec&a,int m){int z=0;for(int j=0;j<d;++j)if(m>>j&1)z+=a[j];return z;}
U permute(U F,const array<int,32>&p){U z=0;for(U R=F;R;R&=R-1)z|=U(1)<<p[countr_zero(R)];return z;}
struct Ineq{Vec a;int b;};
uint64_t countGrid(const vector<Ineq>&I,int s){Vec x{};uint64_t n=0;while(true){bool ok=true;for(auto&i:I){int z=0;for(int j=0;j<d;++j)z+=i.a[j]*x[j];if(z>s*i.b){ok=false;break;}}n+=ok;int k=0;while(k<d&&x[k]==s)x[k++]=0;if(k==d)break;++x[k];}return n;}
void process(U F){++families;for(auto&p:perms)if(permute(F,p)<F)return;++orbits;
 vector<Ineq>I;for(const Vec&a:normals){int b=-1,k=0;for(U R=F;R;R&=R-1){int z=dot(a,countr_zero(R));if(z>b){b=z;k=1;}else if(z==b)++k;}if(k>=d)I.push_back({a,b});}assert(!I.empty());
 // The universal normal list contains every nonlower facet; bounds [0,s]^d
 // include coordinate-lower facets and all unit-cube constraints.
 cout<<d<<" "<<F<<" "<<I.size();for(int s=0;s<=d;++s)cout<<" "<<countGrid(I,s);cout<<"\n";
}
void dfs(int i,U F){if(i==(int)order.size()){process(F);return;}int x=order[i];if(popcount(U(x))<=1){dfs(i+1,F|(U(1)<<x));return;}dfs(i+1,F);if((immediate[x]&F)==immediate[x])dfs(i+1,F|(U(1)<<x));}
int main(){for(d=1;d<=5;++d){N=1<<d;families=orbits=0;normals.clear();nset.clear();perms.clear();order.clear();immediate.assign(N,0);vector<int>v;genNormals(v,0);normals.assign(nset.begin(),nset.end());
 vector<int> p(d);iota(p.begin(),p.end(),0);do{array<int,32>a{};for(int x=0;x<N;++x)for(int j=0;j<d;++j)if(x>>j&1)a[x]|=1<<p[j];perms.push_back(a);}while(next_permutation(p.begin(),p.end()));
 order.resize(N);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[](int a,int b){return popcount(U(a))<popcount(U(b));});for(int x=0;x<N;++x)for(int j=0;j<d;++j)if(x>>j&1)immediate[x]|=U(1)<<(x^(1<<j));
 dfs(0,0);cerr<<"DIM "<<d<<" NORMALS "<<normals.size()<<" FAMILIES "<<families<<" ORBITS "<<orbits<<"\n";
 }}
