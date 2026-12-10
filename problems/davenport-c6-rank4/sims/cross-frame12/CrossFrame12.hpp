#pragma once
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <map>
#include <cstdint>
#include <fstream>
using namespace std;
using R=array<int,4>; using V=array<int,3>; using Eq=array<uint8_t,28>;
const int inv[5]={0,1,3,2,4};
int mod(int n){return (n%5+5)%5;}
R norm(R a){for(int x:a)if(x){for(int &y:a)y=mod(y*inv[x]);return a;}return a;}
R canon(R a){R best=a;sort(a.begin(),a.end());do{best=min(best,norm(a));}while(next_permutation(a.begin(),a.end()));return best;}
int id(R a){int r=0;for(int x:a)r=r*5+x;return r;}
struct Rel{R a,can;array<V,4> v;array<vector<pair<int,int>>,4> sparse;};
vector<Rel> make_rels(){vector<Rel> r; for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){
 R z={a,b,c,d};int s=0,sum=0;for(int x:z){s+=x!=0;sum+=x;}if(s<2||norm(z)!=z||(s==2&&sum%5!=0))continue;
 Rel t; t.a=z;t.can=canon(z);int p=0;while(!z[p])p++;int k=0;t.v={};for(int i=0;i<4;i++)if(i!=p){t.v[i][k]=1;t.v[p][k]=mod(-z[i]*inv[z[p]]);k++;}
 for(int i=0;i<4;i++)for(int j=0;j<3;j++)if(t.v[i][j])t.sparse[i].push_back({j,t.v[i][j]});r.push_back(t);
 }return r;}
inline void add_outer(Eq& e,const Rel& a,const Rel& b,const Rel& c,int i,int j,int k){for(auto [x,u]:a.sparse[i])for(auto [y,v]:b.sparse[j])for(auto [z,w]:c.sparse[k]){int idx=x*9+y*3+z;e[idx]=(e[idx]+u*v*w)%5;}}
struct Sol{int dim;array<Eq,27> basis;};
Sol solve(const Rel& a,const Rel& b,const Rel& c){Sol s;s.basis={};int rank=0;
 auto insert=[&](Eq& e){for(int i=0;i<27;i++)if(e[i]){int x=e[i];if(s.basis[i][i]){for(int j=i;j<28;j++)e[j]=(e[j]+(5-x)*s.basis[i][j])%5;}else{for(int j=i;j<28;j++)e[j]=e[j]*inv[x]%5;s.basis[i]=e;rank++;return true;}}return e[27]==0;};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){Eq e={};add_outer(e,a,b,c,i,j,i^j);e[27]=1;if(!insert(e)){s.dim=-1;return s;}}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){Eq e={};for(int h=0;h<4;h++)add_outer(e,a,b,c,h,j^h,k^h);e[27]=2;if(!insert(e)){s.dim=-1;return s;}}
 s.dim=27-rank;return s;}
#include <functional>
#include <set>
using Vec=vector<int>;
using Mat=vector<Vec>;
using FT=array<int,27>;
const vector<pair<int,int>> sym2={{0,0},{0,1},{0,2},{1,1},{1,2},{2,2}};
const vector<array<int,3>> sym3={{0,0,0},{0,0,1},{0,0,2},{0,1,1},{0,1,2},{0,2,2},{1,1,1},{1,1,2},{1,2,2},{2,2,2}};
int sym3id[3][3][3];
int rank5(Mat a){if(a.empty())return 0;int m=a.size(),n=a[0].size(),k=0;for(int j=0;j<n&&k<m;j++){int p=k;while(p<m&&!a[p][j])p++;if(p==m)continue;swap(a[p],a[k]);int v=inv[a[k][j]];for(int z=j;z<n;z++)a[k][z]=a[k][z]*v%5;for(int i=k+1;i<m;i++)if(a[i][j]){int c=5-a[i][j];for(int z=j;z<n;z++)a[i][z]=(a[i][z]+c*a[k][z])%5;}k++;}return k;}
struct Gauss{
 int n,r=0;bool ok=true;vector<Eq> a;
 Gauss(int n):n(n),a(n){}
 bool add(Eq e){if(!ok)return false;for(int i=0;i<n;i++)if(e[i]){int x=e[i];if(a[i][i]){for(int j=i;j<=n;j++)e[j]=(e[j]+(5-x)*a[i][j])%5;}else{for(int j=i;j<=n;j++)e[j]=e[j]*inv[x]%5;a[i]=e;r++;return true;}}if(e[n])ok=false;return ok;}
 long long count()const{if(!ok)return 0;long long t=1;for(int i=r;i<n;i++)t*=5;return t;}
 void each(const function<void(const Vec&)>& f)const{if(!ok)return;Vec x(n);auto rec=[&](auto&&self,int i)->void{if(i<0){f(x);return;}if(a[i][i]){int v=a[i][n];for(int j=i+1;j<n;j++)v-=a[i][j]*x[j];x[i]=mod(v);self(self,i-1);}else for(int z=0;z<5;z++){x[i]=z;self(self,i-1);}};rec(rec,n-1);}
};
// Abstract local frame quotient induced by cross tensor flattening.
struct Local {int flat; vector<int> bas; array<V,4> v; Mat frows;};
Local local(const FT& f,int mode,const Rel& rel){
 Mat m(3,Vec(9));for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){
 int a[3]={i,j,k};int p=a[mode],q=a[(mode+1)%3],r=a[(mode+2)%3];m[p][q*3+r]=f[i*9+j*3+k];}
 Local L;L.frows=m;L.flat=rank5(m);Mat chosen;for(int i=0;i<3;i++){auto next=chosen;next.push_back(m[i]);if(rank5(next)>int(chosen.size())){chosen=next;L.bas.push_back(i);}}
 // Coordinates of every abstract unit vector modulo the flattening kernel.
 Mat coords(3,Vec(L.flat));for(int i=0;i<3;i++){
 bool found=false;int count=1;for(int j=0;j<L.flat;j++)count*=5;
 for(int code=0;code<count;code++){Vec u(L.flat);int t=code;for(int j=0;j<L.flat;j++){u[j]=t%5;t/=5;}bool eq=true;for(int col=0;col<9;col++){int z=0;for(int j=0;j<L.flat;j++)z+=u[j]*chosen[j][col];if(z%5!=m[i][col]){eq=false;break;}}if(eq){coords[i]=u;found=true;break;}}
 if(!found){cerr<<"coordinate failure\n";abort();}}
 L.v={};for(int i=0;i<4;i++)for(int j=0;j<L.flat;j++)for(int p=0;p<3;p++)L.v[i][j]=(L.v[i][j]+rel.v[i][p]*coords[p][j])%5;
 return L;
}
struct Frame {int r; vector<int> bas; array<V,4> v;};
Frame frame(const Rel& rel,const Local& l,int r){if(r==3)return {3,{0,1,2},rel.v};return {2,l.bas,l.v};}
int fval(const FT& f,const array<int,3>& perm,int a,int b,int c){int p[3];p[perm[0]]=a;p[perm[1]]=b;p[perm[2]]=c;return f[p[0]*9+p[1]*3+p[2]];}
int ell(int d,int i){return i!=0&&i!=d;}
int pairidx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}
V emb(const Mat& m,V u){V v={};for(int p=0;p<3;p++)for(int q=0;q<(int)m[p].size();q++)v[p]=(v[p]+m[p][q]*u[q])%5;return v;}
void coeff(Eq& e,V a,V b,V c){for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){int h=sym3id[i][j][k];e[h]=(e[h]+a[i]*b[j]*c[k])%5;}}
int value(const Vec& t,V a,V b,V c){int s=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)s+=t[sym3id[i][j][k]]*a[i]*b[j]*c[k];return s%5;}
using Cross=array<uint8_t,64>;
Cross physical(const FT& f,const array<Rel,3>& rel){Cross E={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){int s=0;for(auto [a,x]:rel[0].sparse[i])for(auto [b,y]:rel[1].sparse[j])for(auto [c,z]:rel[2].sparse[k])s+=f[a*9+b*3+c]*x*y*z;E[i*16+j*4+k]=s%5;}return E;}
Cross canonical(Cross E){Cross best=E;array<int,3> rows={0,1,2};do{array<int,3> map={1,2,3};do{int m[4]={0,map[0],map[1],map[2]};for(int a=0;a<4;a++)for(int b=0;b<4;b++){int shift[3]={a,b,a^b};Cross e;for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){int p[3];p[rows[0]]=m[i]^shift[0];p[rows[1]]=m[j]^shift[1];p[rows[2]]=m[k]^shift[2];e[i*16+j*4+k]=E[p[0]*16+p[1]*4+p[2]];}best=min(best,e);}}while(next_permutation(map.begin(),map.end()));}while(next_permutation(rows.begin(),rows.end()));return best;}
Frame physical_frame(Cross E,int mode){Mat m(4,Vec(16));for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){int p[3]={i,j,k};m[p[mode]][4*p[(mode+1)%3]+p[(mode+2)%3]]=E[i*16+j*4+k];}if(rank5(m)!=2)abort();Frame f;f.r=2;Mat chosen;for(int i=0;i<4;i++){auto next=chosen;next.push_back(m[i]);if(rank5(next)>int(chosen.size())){chosen=next;f.bas.push_back(i);}}
 for(int i=0;i<4;i++){bool found=false;for(int x=0;x<5;x++)for(int y=0;y<5;y++){bool ok=true;for(int j=0;j<16;j++)if((x*chosen[0][j]+y*chosen[1][j])%5!=m[i][j]){ok=false;break;}if(ok){f.v[i]={x,y,0};found=true;}}if(!found)abort();}return f;}
int cross_value(Cross E,array<int,3> perm,int i,int j,int k){int p[3];p[perm[0]]=i;p[perm[1]]=j;p[perm[2]]=k;return E[p[0]*16+p[1]*4+p[2]];}
int double_dir(const Frame& f){for(int d=1;d<4;d++)if(f.v[0]==f.v[d]){int k=pairidx(d,1);if(f.v[k]==f.v[k^d]&&f.v[k]!=f.v[0])return d;}return 0;}

struct CrossCounts{long long relations=0,consistent=0,tensors=0;map<int,long long> nullities;};
template<class Callback> CrossCounts enumerate_cross(const Callback& callback){
 auto rels=make_rels();CrossCounts counts;
 for(int ia=0;ia<(int)rels.size();ia++)if(rels[ia].a==rels[ia].can){
  const auto& a=rels[ia];
  for(int ib=0;ib<(int)rels.size();ib++)if(rels[ib].can>=a.can)
   for(int ic=ib;ic<(int)rels.size();ic++)if(rels[ic].can>=a.can){
    const auto& b=rels[ib];const auto& c=rels[ic];counts.relations++;
    auto s=solve(a,b,c);if(s.dim<0)continue;counts.consistent++;counts.nullities[s.dim]++;
    Gauss gs(27);gs.r=27-s.dim;for(int i=0;i<27;i++)gs.a[i]=s.basis[i];
    gs.each([&](const Vec& f){counts.tensors++;FT F;copy(f.begin(),f.end(),F.begin());callback(F,a,b,c);});
   }
 }
 return counts;
}
void init_sym3(){for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){
 array<int,3>a={i,j,k};sort(a.begin(),a.end());sym3id[i][j][k]=find(sym3.begin(),sym3.end(),a)-sym3.begin();}}
