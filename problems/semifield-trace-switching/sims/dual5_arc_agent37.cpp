// Exact zero-collinear-triple count via anchored affine arcs.
#include "dual5_base_agent37.hpp"
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using u64=uint64_t;
using Base=Dual5Base;
using Arc=array<int,6>;
using Poly=array<int,6>; // coeffs in increasing exponent of s, t=1
using V3=array<int,3>;
struct Count{
 Base F;int q;vector<V3> coeffs;vector<array<int,2>> irred2;set<Arc> seen;
 u64 total=0,reps=0,sets=0,conic=0,actual=0;
 Count(int q):F(q),q(q){
  for(int a=0;a<q;a++)for(int b=0;b<q;b++)coeffs.push_back({1,a,b});
  for(int a=0;a<q;a++)coeffs.push_back({0,1,a});
  coeffs.push_back({0,0,1});
  for(int a=0;a<q;a++)for(int b=0;b<q;b++){bool root=false;for(int z=0;z<q;z++)if(!F.a[F.a[F.m[z][z]][F.m[b][z]]][a])root=true;if(!root)irred2.push_back({a,b});}
  assert(irred2.size()==size_t(q*(q-1)/2));
 }
 int det(int a,int b,int c,int d){return F.s[F.m[a][d]][F.m[b][c]];}
 bool col(int x,int y,int z){int a=F.s[y/q][x/q],b=F.s[z/q][x/q],c=F.s[y%q][x%q],d=F.s[z%q][x%q];return !det(a,b,c,d);}
 bool arc(const Arc &A,int k){for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(col(A[i],A[j],A[k]))return false;return true;}
 // Invert the evaluation matrix; columns 3..5 represent the moment coordinates on R.
 bool inverse(const Arc&A,int out[6][3]){
  int M[6][12]{};for(int i=0;i<6;i++){int a=A[i]/q,b=A[i]%q;M[0][i]=1;M[1][i]=a;M[2][i]=b;M[3][i]=F.m[a][a];M[4][i]=F.m[a][b];M[5][i]=F.m[b][b];M[i][6+i]=1;}
  for(int k=0;k<6;k++){int p=k;while(p<6&&!M[p][k])p++;if(p==6)return false;for(int j=0;j<12;j++)swap(M[p][j],M[k][j]);int inv=F.iv[M[k][k]];for(int j=k;j<12;j++)M[k][j]=F.m[M[k][j]][inv];for(int i=0;i<6;i++)if(i!=k&&M[i][k]){int c=M[i][k];for(int j=k;j<12;j++)M[i][j]=F.s[M[i][j]][F.m[c][M[k][j]]];}}
  for(int i=0;i<6;i++)for(int j=0;j<3;j++)out[i][j]=M[i][9+j];
  return true;
 }
 // All unordered normalized copies of an affine 6-arc, with the three reference points included.
 set<Arc> images(const Arc&A){set<Arc> S;for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(j!=i)for(int k=0;k<6;k++)if(k!=i&&k!=j){int a=F.s[A[j]/q][A[i]/q],b=F.s[A[k]/q][A[i]/q],c=F.s[A[j]%q][A[i]%q],d=F.s[A[k]%q][A[i]%q],inv=F.iv[det(a,b,c,d)];assert(inv);Arc B{};for(int h=0;h<6;h++){int x=F.s[A[h]/q][A[i]/q],y=F.s[A[h]%q][A[i]%q];int u=F.m[det(x,b,y,d)][inv],v=F.m[det(a,x,c,y)][inv];B[h]=u*q+v;}sort(B.begin(),B.end());S.insert(B);}assert(120%S.size()==0);return S;}
 Poly mul(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<6;i++)if(a[i])for(int j=0;j<6-i;j++)if(b[j])c[i+j]=F.a[c[i+j]][F.m[a[i]][b[j]]];return c;}
 Poly sub(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<6;i++)c[i]=F.s[a[i]][b[i]];return c;}
 bool irr(const Poly&p){if(!p[5])return false;for(int z=0;z<q;z++){int x=p[5];for(int i=4;i>=0;i--)x=F.a[F.m[x][z]][p[i]];if(!x)return false;}for(auto g:irred2){Poly w=p;for(int i=5;i>=2;i--){int c=w[i];w[i-2]=F.s[w[i-2]][F.m[c][g[0]]];w[i-1]=F.s[w[i-1]][F.m[c][g[1]]];}if(!w[0]&&!w[1])return false;}return true;}
 u64 good(const Arc&A,int B[6][3]){
  array<Poly,3> r{},v{},h{};r[0][0]=1;r[1][1]=F.neg(1);r[2][2]=1;
  for(int i=0;i<6;i++){int a=A[i]/q,b=A[i]%q;V3 mom{F.m[a][a],F.m[a][b],F.m[b][b]};for(int k=0;k<3;k++)for(int j=0;j<3;j++){
    int c=F.m[mom[k]][F.m[B[i][j]][r[j][j]]];v[k][j]=F.a[v[k][j]][F.m[c][b]];v[k][j+1]=F.a[v[k][j+1]][F.m[c][a]];
  }}
  h[0]=sub(mul(r[1],v[2]),mul(r[2],v[1]));h[1]=sub(mul(r[2],v[0]),mul(r[0],v[2]));h[2]=sub(mul(r[0],v[1]),mul(r[1],v[0]));
  u64 count=0;for(auto l:coeffs){bool ok=true;for(int i=0;i<6&&ok;i++){int x=0;for(int j=0;j<3;j++)x=F.a[x][F.m[B[i][j]][l[j]]];if(!x)ok=false;}if(!ok)continue;Poly p{};for(int j=0;j<3;j++)for(int k=0;k<6;k++)p[k]=F.a[p[k]][F.m[l[j]][h[j][k]]];assert(any_of(p.begin(),p.end(),[](int x){return x!=0;}));if(irr(p))count++;}return count;
 }
 void run(){Arc A{0,1,q,0,0,0};
  vector<int> candidates;for(int x=2;x<q*q;x++)if(x!=q){A[3]=x;if(arc(A,3))candidates.push_back(x);}
  for(size_t i=0;i<candidates.size();i++){A[3]=candidates[i];for(size_t j=i+1;j<candidates.size();j++){A[4]=candidates[j];if(!arc(A,4))continue;for(size_t k=j+1;k<candidates.size();k++){A[5]=candidates[k];if(!arc(A,5))continue;sets++;Arc key=A;sort(key.begin(),key.end());if(seen.count(key))continue;int B[6][3];bool full=inverse(A,B);auto S=images(A);for(auto a:S){assert(seen.insert(a).second);}reps++;actual+=S.size();if(!full){conic+=S.size();continue;}u64 n=good(A,B);total+=n*S.size();}}}
  assert(actual==sets&&seen.size()==sets);assert(total%24==0);cout<<"q="<<q<<" normalized affine sets="<<sets<<" orbits="<<reps<<" conic sets="<<conic<<" weighted good="<<total<<" T0="<<total/24<<"\n";
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++){int q=atoi(argv[i]);assert(q>=3&&q<=17);Count(q).run();}}
