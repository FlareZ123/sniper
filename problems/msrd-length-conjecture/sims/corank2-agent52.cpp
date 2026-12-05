#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <algorithm>
using namespace std;
using V=array<int,4>;
int M[64][64],I[64];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&64)a^=67;}return c;}
V add(V a,const V&b){for(int i=0;i<4;i++)a[i]^=b[i];return a;}
V scale(V a,int x){for(int&i:a)i=M[x][i];return a;}
int dot(V a,V b){int t=0;for(int i=0;i<4;i++)t^=M[a[i]][b[i]];return t;}
int rnk(vector<V> a){int r=0;for(int j=0;j<4;j++){int k=r;while(k<(int)a.size()&&!a[k][j])k++;if(k==(int)a.size())continue;swap(a[r],a[k]);a[r]=scale(a[r],I[a[r][j]]);for(int z=r+1;z<(int)a.size();z++)if(a[z][j])a[z]=add(a[z],scale(a[r],a[z][j]));r++;}return r;}
vector<int> basis(uint64_t a){vector<int>b;uint64_t s=1;for(int i=1;i<64;i++)if((a>>i&1)&&!(s>>i&1)){b.push_back(i);uint64_t old=s;for(int j=0;j<64;j++)if(old>>j&1)s|=uint64_t(1)<<(j^i);}assert(s==a);return b;}
vector<V> points(){vector<V>p;for(int first=0;first<4;first++){int n=1<<(6*(3-first));for(int j=0;j<n;j++){V a{};a[first]=1;for(int t=first+1;t<4;t++)a[t]=(j>>(6*(t-first-1)))&63;p.push_back(a);}}return p;}
void print(V a){for(int x:a)cout<<x<<",";}
int main(){for(int a=0;a<64;a++)for(int b=0;b<64;b++)M[a][b]=mul(a,b);for(int a=1;a<64;a++){for(int b=1;b<64;b++)if(M[a][b]==1){I[a]=b;break;}assert(I[a]);}
set<uint64_t> sub{1},sub2;for(int d=1;d<=3;d++){set<uint64_t>next;for(uint64_t a:sub)for(int i=1;i<64;i++)if(!(a>>i&1)){uint64_t s=a;for(int j=0;j<64;j++)if(a>>j&1)s|=uint64_t(1)<<(i^j);next.insert(s);}sub=move(next);cout<<"binary "<<d<<"-spaces="<<sub.size()<<"\n";assert(sub.size()==(d==1?63:d==2?651:1395));if(d==2)sub2=sub;}
array<V,64> U{};for(int b=0;b<64;b++){int x0=b&1,x1=(b>>1)&1,mu=M[x1^M[2][x0]][I[6]],lam=x0^mu;for(int j=2;j<6;j++){int a=1<<j;U[b][j-2]=((b>>j)&1)^M[lam][a]^M[mu][M[a][a]];}if(b)assert(U[b]!=V{});}auto pts=points();cout<<"projective points="<<pts.size()<<"\n";assert(pts.size()==266305);vector<V>good=pts;
for(auto a:sub){auto b=basis(a);assert(b.size()==3);assert(rnk({U[b[0]],U[b[1]],U[b[2]]})==3);V n{}; // determinant of three-by-three column minors, char 2
for(int j=0;j<4;j++){int t[3],k=0;for(int l=0;l<4;l++)if(l!=j)t[k++]=l;for(int p=0;p<3;p++)for(int q=0;q<3;q++)if(q!=p){int r=3-p-q;n[j]^=M[M[U[b[0]][t[p]]][U[b[1]][t[q]]]][U[b[2]][t[r]]];}}assert(n!=V{});for(int i:b)assert(!dot(n,U[i]));good.erase(remove_if(good.begin(),good.end(),[&](V a){return dot(n,a)==0;}),good.end());}
cout<<"eligible points="<<good.size()<<"\n";for(V a:good){print(a);cout<<"\n";}assert((good==vector<V>{{1,15,40,28},{1,22,51,31}}));
for(auto a:sub2){auto b=basis(a);assert(rnk({good[0],good[1],U[b[0]],U[b[1]]})==4);}cout<<"pair 0,1 ok=1\n"; }
