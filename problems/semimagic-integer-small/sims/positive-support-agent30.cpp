// Agent 30, 2026-12-01. Exact positive-support saturation certificate.
// g++ -O3 -std=c++17 positive-support-agent30.cpp -o positive && ./positive
#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int P=65537,D=10;
using V=array<int,D>;using B=array<int,D>;using U=uint32_t;
vector<V>ps;int inv[P];
int mod(int64_t x,int p=P){x%=p;return x<0?x+p:x;}
int rankmod(const B&I,int r,int p){V a[10];for(int i=0;i<r;i++){a[i]=ps[I[i]];for(auto&v:a[i])v=mod(v,p);}int z=0;for(int j=0;j<D&&z<r;j++){int k=z;while(k<r&&!a[k][j])k++;if(k==r)continue;swap(a[k],a[z]);int v=a[z][j];for(k=z+1;k<r;k++)if(a[k][j]){int c=a[k][j];for(int l=j;l<D;l++)a[k][l]=mod(int64_t(v)*a[k][l]-int64_t(c)*a[z][l],p);}z++;}return z;}
bool sat(const B&I,int r,int det){det=min(det,P-det);assert(det>0&&det<=(1<<r));for(int p=2;p*p<=det;p++)if(det%p==0){if(rankmod(I,r,p)<r)return false;while(det%p==0)det/=p;}return det==1||rankmod(I,r,det)==r;}
struct Quot{array<V,24>a;B pivot{};int det;U mask;};
Quot quotient(const B&I,int r){Quot q{};copy(ps.begin(),ps.end(),q.a.begin());int det=1;for(int z=0;z<r;z++){V b=q.a[I[z]];int j=0;while(j<D&&!b[j])j++;assert(j<D);q.pivot[z]=j;det=mod(int64_t(det)*b[j]);int x=inv[b[j]];for(int&v:b)v=mod(int64_t(v)*x);for(int i=0;i<24;i++)if(q.a[i][j]){int c=q.a[i][j];for(int l=j;l<D;l++)q.a[i][l]=mod(q.a[i][l]-int64_t(c)*b[l]);}}q.det=det;q.mask=0;for(int i=0;i<24;i++)if(q.a[i]==V{})q.mask|=1u<<i;return q;}
array<V,10>bas;int pivot[10];B inds;
vector<U>bad[10];uint64_t nodes[10];
// Increasing-index DFS enumerates every independent set through rank 9.
void dfs(int start,int r,U mask,int det){nodes[r]++;if(r&&!sat(inds,r,det))bad[r].push_back(mask);if(r==9)return;for(int i=start;i<24;i++){V x=ps[i];for(int k=0;k<r;k++){int c=x[pivot[k]];if(c)for(int j=0;j<D;j++)x[j]=mod(x[j]-int64_t(c)*bas[k][j]);}int j=0;while(j<D&&!x[j])j++;if(j==D)continue;int a=x[j];pivot[r]=j;inds[r]=i;for(int&v:x)v=mod(int64_t(v)*inv[a]);bas[r]=x;dfs(i+1,r+1,mask|(1u<<i),mod(int64_t(det)*a));}}
// Work in the r pivot coordinates of an independent rank-r flat basis.
// This projection is injective on the flat, including its affine hull.
struct Facets{int r;U F;array<V,24>Y{};V basis[10];int piv[10];set<U>fs;
 // Enumerate every independent (r-1)-subset of flat vertices.
 // Its cofactor normal is exact, recovered from modular pivots.
 void dfsface(U remain,int d,int prod){if(d==r-1){V w{};int p=0;for(int i=0;i<d;i++)p|=1<<piv[i];int free=__builtin_ctz(((1<<r)-1)&~p);w[free]=prod;for(int i=d-1;i>=0;i--){int64_t s=0;for(int j=0;j<r;j++)s+=int64_t(w[j])*basis[i][j];w[piv[i]]=mod(-s);}for(int&x:w){if(x>P/2)x-=P;assert(abs(x)<=(1<<d));}bool pos=false,neg=false;U face=0;for(U b=F;b;b&=b-1){int k=__builtin_ctz(b);int s=inner_product(Y[k].begin(),Y[k].end(),w.begin(),0);pos|=s>0;neg|=s<0;if(!s)face|=1u<<k;}if(!(pos&&neg)){assert(pos||neg);fs.insert(face);}return;}
 for(U b=remain;b;b&=b-1){if(__builtin_popcount(b)<r-1-d)break;int k=__builtin_ctz(b);V x=Y[k];for(int i=0;i<d;i++){int c=x[piv[i]];if(c)for(int j=0;j<r;j++)x[j]=mod(x[j]-int64_t(c)*basis[i][j]);}int j=0;while(j<r&&!x[j])j++;if(j==r)continue;int a=x[j];piv[d]=j;for(int z=0;z<r;z++)basis[d][z]=mod(int64_t(x[z])*inv[a]);dfsface(b&(b-1),d+1,mod(int64_t(prod)*a));}}
 uint64_t simplices=0;
 // Lexicographic pulling: cone over every facet not containing first vertex.
 // Facets of a face are maximal proper intersections with global facets.
 void pull(U face,U prefix){assert(face);U v=face&-face;if(face==v){U s=prefix|v;assert(__builtin_popcount(s)==r);B I{};int z=0;for(U b=s;b;b&=b-1)I[z++]=__builtin_ctz(b);auto q=quotient(I,r);assert(q.mask==F&&sat(I,r,q.det));simplices++;return;}
 set<U>sub;for(U a:fs){U f=a&face;if(f&&f!=face)sub.insert(f);}bool seen=false;for(U f:sub){if(f&v)continue;bool maximal=true;for(U g:sub)if(f!=g&&(f&g)==f){maximal=false;break;}if(maximal){seen=true;pull(f,prefix|v);}}assert(seen);}
};
int main(){
 for(int i=2;i*i<=P;i++)assert(P%i);
 inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int(int64_t(P/i)*inv[P%i]%P);
 vector<array<int,4>>perm;array<int,4>p{0,1,2,3};
 do{perm.push_back(p);V v{};for(int i=0;i<3;i++)if(p[i]<3)v[3*i+p[i]]=1;v[9]=1;ps.push_back(v);}while(next_permutation(p.begin(),p.end()));
 // All 24*24*2 row permutations, column permutations, and transposes.
 vector<array<int,24>>action;
 for(auto p:perm)for(auto q:perm)for(int t=0;t<2;t++){array<int,24>a{};for(int i=0;i<24;i++){array<int,4>r{};for(int j=0;j<4;j++)r[j]=q[perm[i][p[j]]];if(t){array<int,4>iv{};for(int j=0;j<4;j++)iv[r[j]]=j;r=iv;}a[i]=lower_bound(perm.begin(),perm.end(),r)-perm.begin();}action.push_back(a);}
 dfs(0,0,0,1);
 const uint64_t N[10]={1,24,276,2024,10608,42144,130944,321480,614064,854144},Bbad[10]={0,0,0,0,0,0,24,360,2808,12992},O[10]={0,0,0,0,0,0,1,3,10,25};
 uint64_t nf=0,ns=0;
 for(int r=1;r<=9;r++){set<U>rem(bad[r].begin(),bad[r].end()),flats;int orbs=0;while(!rem.empty()){U m=*rem.begin();for(auto&a:action){U v=0;for(U b=m;b;b&=b-1)v|=1u<<a[__builtin_ctz(b)];rem.erase(v);}orbs++;B I{};int z=0;for(U b=m;b;b&=b-1)I[z++]=__builtin_ctz(b);auto q=quotient(I,r);if(!flats.insert(q.mask).second)continue;Facets f{};f.r=r;f.F=q.mask;for(int k=0;k<24;k++)for(int j=0;j<r;j++)f.Y[k][j]=ps[k][q.pivot[j]];f.dfsface(q.mask,0,1);assert(!f.fs.empty());f.pull(q.mask,0);cout<<"flat "<<q.mask<<" rank "<<r<<" vertices "<<__builtin_popcount(q.mask)<<" facets "<<f.fs.size()<<" saturated simplices "<<f.simplices<<"\n";nf++;ns+=f.simplices;}
 cout<<"rank "<<r<<" independent "<<nodes[r]<<" nonsaturated "<<bad[r].size()<<" orbits "<<orbs<<" checked flats "<<flats.size()<<"\n";assert(nodes[r]==N[r]&&bad[r].size()==Bbad[r]&&orbs==O[r]);}
 cout<<"TOTAL "<<nf<<" checked flats "<<ns<<" saturated simplices\n";assert(nf==20&&ns==569);
}
