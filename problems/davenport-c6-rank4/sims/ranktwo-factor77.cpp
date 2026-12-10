#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <string>
#include <cassert>
using namespace std;
using U=array<int,12>;using V=array<int,2>;using Q=array<int,4>;using Poly=array<int,25>;
const V rep[7]={{0,0},{1,0},{1,1},{1,2},{1,3},{1,4},{0,1}};const Q forms[4]={{0,0,1,0},{0,1,0,1},{0,1,0,2},{1,0,1,1}};
int inv[]={0,1,3,2,4};int mod(int x){return (x%5+5)%5;}int dir(int a){int x=a/5,y=a%5;return x?1+y*inv[x]%5:y?6:0;}int kind(int d,int a){return d==0?0:dir(d)==dir(a)?1:2;}
int polar(Q f,V a,V b,V c){return mod(f[0]*a[0]*b[0]*c[0]+2*f[1]*(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0])+2*f[2]*(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0])+f[3]*a[1]*b[1]*c[1]);}
Poly mult(Poly p,int v){Poly q{};for(int a=0;a<5;a++)for(int b=0;b<5;b++){if(a<4)q[5*(a+1)+b]+=p[5*a+b]*(v/5);if(b<4)q[5*a+b+1]+=p[5*a+b]*(v%5);}for(auto&c:q)c%=5;return q;}
struct Y{int f;U y;int ell;};vector<Y>ys;
int main(int argc,char**argv){ifstream y("projections.txt");int f;while(y>>f){Y p{};p.f=f;for(auto&a:p.y)y>>a;y>>p.ell;ys.push_back(p);}assert(ys.size()==41600);int f0=argc>1?atoi(argv[1]):-1;ifstream in(argc>2?argv[2]:"capacity_pass.txt");ofstream out(f0<0?"factor_pass.txt":"factor_pass"+to_string(f0)+".txt");int n,d,id;string s;long long cnt[4][3][3]{};set<int>ids[4][3],ts[4][3];set<pair<int,int>>td[4];while(in>>n>>f>>d>>id>>s){if(f0>=0&&f!=f0)continue;auto&y=ys[n];assert(f==y.f);int k=kind(d,y.y[0]);cnt[f][k][0]++;int w[7]{};Poly q{};q[0]=1;for(int i=0;i<13;i++){int v=i==12?d:y.y[i],r=i==12?1:s[i]-'0'-(i==0);assert(r>=0);w[dir(v)]+=r;for(int j=0;j<r&&v;j++)q=mult(q,v);}if(any_of(q.begin(),q.end(),[](int c){return c!=0;}))continue;cnt[f][k][1]++;
 bool ok=true;for(int l=1;l<7;l++){int inside=w[0]+w[l],outside=13-inside;if(outside>4)continue;V v=rep[l],u=rep[l==1?6:1];int least=0;if(polar(forms[f],v,v,v))least=9;else if(polar(forms[f],v,v,u))least=10;else if(polar(forms[f],v,u,u))least=11;else if(polar(forms[f],u,u,u))least=12;assert(least);if(inside!=least){ok=false;break;}}if(!ok)continue;cnt[f][k][2]++;ids[f][k].insert(id);ts[f][k].insert(n);td[f].insert({n,d});out<<n<<' '<<f<<' '<<d<<' '<<id<<' '<<s<<'\n';}
for(int f=0;f<4;f++)if(f0<0||f==f0){for(int k=0;k<3;k++)cerr<<f<<' '<<k<<" stages "<<cnt[f][k][0]<<' '<<cnt[f][k][1]<<' '<<cnt[f][k][2]<<" ids "<<ids[f][k].size()<<" tuples "<<ts[f][k].size()<<endl;cerr<<"tuple-delta "<<td[f].size()<<endl;}}
