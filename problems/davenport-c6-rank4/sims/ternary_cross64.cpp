// Field-parametric adaptation of A12's relation-frame exclusion, targeted p=7.
// A12 reference: TernaryCross12.cpp 8d13cf3dbdf9a62ec049de3031087188ea2c1e65,
// CrossFrame12.hpp 100c3e13444c61927ab414ee3121b6e13bd00518.
// Exact arithmetic. Only physical rank-three row profiles are searched.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <map>
#include <cstdint>
#include <functional>
#include <cstdlib>
#include <cassert>
#include <chrono>
#ifndef PRIME
#define PRIME 7
#endif
using namespace std;
constexpr int P=PRIME;
using R=array<int,4>; using V=array<int,3>; using Eq=array<uint8_t,28>;
using FT=array<int,27>;
int inv[P];
inline int md(int x){ x%=P; return x<0?x+P:x; }
R norm(R a){for(int x:a)if(x){for(int &y:a)y=md(y*inv[x]);return a;}return a;}
R canon(R a){R best=a;sort(a.begin(),a.end());do{best=min(best,norm(a));}while(next_permutation(a.begin(),a.end()));return best;}
struct Rel{R a,can;array<V,4> v;array<vector<pair<int,int>>,4> sparse;};
vector<Rel> make_rels(){vector<Rel> r; for(int a=0;a<P;a++)for(int b=0;b<P;b++)for(int c=0;c<P;c++)for(int d=0;d<P;d++){
 R z={a,b,c,d};int s=0,sum=0;for(int x:z){s+=x!=0;sum+=x;}if(s<2||norm(z)!=z||(s==2&&sum%P!=0))continue;
 Rel t; t.a=z;t.can=canon(z);int p=0;while(!z[p])p++;int k=0;t.v={};for(int i=0;i<4;i++)if(i!=p){t.v[i][k]=1;t.v[p][k]=md(-z[i]*inv[z[p]]);k++;}
 for(int i=0;i<4;i++)for(int j=0;j<3;j++)if(t.v[i][j])t.sparse[i].push_back({j,t.v[i][j]});r.push_back(t);
 }return r;}
// All inputs are in 0..P-1; no overflow at target small primes.
struct Gauss{
 int n,r=0;bool ok=true;array<Eq,27> a{};
 explicit Gauss(int n):n(n){assert(n<=27);}
 bool add(Eq e){if(!ok)return false;for(int i=0;i<n;i++)if(e[i]){int x=e[i];if(a[i][i]){for(int j=i;j<=n;j++)e[j]=(e[j]+(P-x)*a[i][j])%P;}else{for(int j=i;j<=n;j++)e[j]=e[j]*inv[x]%P;a[i]=e;r++;return true;}}if(e[n])ok=false;return ok;}
 template<class F> void each(const F& f)const{if(!ok)return;array<int,27>x{};auto rec=[&](auto&&self,int i)->void{if(i<0){f(x);return;}if(a[i][i]){int v=a[i][n];for(int j=i+1;j<n;j++)v-=a[i][j]*x[j];x[i]=md(v);self(self,i-1);}else for(int z=0;z<P;z++){x[i]=z;self(self,i-1);}};rec(rec,n-1);}
};
inline void add_outer(Eq& e,const Rel& a,const Rel& b,const Rel& c,int i,int j,int k){for(auto [x,u]:a.sparse[i])for(auto [y,v]:b.sparse[j])for(auto [z,w]:c.sparse[k]){int idx=x*9+y*3+z;e[idx]=(e[idx]+u*v*w)%P;}}
Gauss solve(const Rel& a,const Rel& b,const Rel& c){Gauss s(27);
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){Eq e={};add_outer(e,a,b,c,i,j,i^j);e[27]=1;if(!s.add(e))return s;}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){Eq e={};for(int h=0;h<4;h++)add_outer(e,a,b,c,h,j^h,k^h);e[27]=2;if(!s.add(e))return s;}
 return s;}
constexpr pair<int,int> sym2[6]={{0,0},{0,1},{0,2},{1,1},{1,2},{2,2}};
struct Frame {int r=0; array<int,3> bas{}; array<V,4> v{};};
struct Local {int flat; Frame two;};
Local local(const FT& f,int mode,const Rel& rel){
 int m[3][9]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){
 int a[3]={i,j,k};int p=a[mode],q=a[(mode+1)%3],r=a[(mode+2)%3];m[p][q*3+r]=f[i*9+j*3+k];}
 Gauss gs(9);Local L{};int nr=0;
 for(int i=0;i<3;i++){Eq e{};for(int j=0;j<9;j++)e[j]=m[i][j];int old=gs.r;gs.add(e);if(gs.r>old)L.two.bas[nr++]=i;}
 L.flat=nr;if(nr!=2)return L;
 L.two.r=2;int c0=L.two.bas[0],c1=L.two.bas[1];V co[3]{};co[c0][0]=1;co[c1][1]=1;int other=3-c0-c1;
 bool found=false;for(int x=0;x<P&&!found;x++)for(int y=0;y<P;y++){bool ok=true;for(int j=0;j<9;j++)if((x*m[c0][j]+y*m[c1][j])%P!=m[other][j]){ok=false;break;}if(ok){co[other][0]=x;co[other][1]=y;found=true;break;}}
 assert(found);for(int i=0;i<4;i++)for(int j=0;j<2;j++)for(int q=0;q<3;q++)L.two.v[i][j]=(L.two.v[i][j]+rel.v[i][q]*co[q][j])%P;
 return L;
}
Frame frame(const Rel& rel,const Local& l,int r){if(r==3)return {3,{0,1,2},rel.v};assert(l.flat==2);return l.two;}
inline int fval(const FT& f,const array<int,3>& perm,int a,int b,int c){int p[3];p[perm[0]]=a;p[perm[1]]=b;p[perm[2]]=c;return f[p[0]*9+p[1]*3+p[2]];}
int ell(int d,int i){return i!=0&&i!=d;}
int pairidx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}
long long lin_ok=0,lin_systems=0,lin_total=0,lin_embedding=0,lin_max=0;
// Exact rank/inverse of a 3x3 matrix, with modular cofactors.
int inverse3(const int M[3][3],int I[3][3]){
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)I[j][i]=md(M[(i+1)%3][(j+1)%3]*M[(i+2)%3][(j+2)%3]-M[(i+1)%3][(j+2)%3]*M[(i+2)%3][(j+1)%3]);
 int d=md(M[0][0]*I[0][0]+M[0][1]*I[1][0]+M[0][2]*I[2][0]);if(!d)return 0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)I[i][j]=I[i][j]*inv[d]%P;return d;
}
// A is a full rank physical frame. Exact linear projection and inverse test
// adapted from A12, with independent cofactor shortcut when rb=3.
vector<array<int,27>> fitB(const Frame& A,const Frame& B,const Frame& C,const FT& F,const array<int,3>& perm,const array<int,24>* rhs=nullptr){
 int rb=B.r,rc=C.r,nb=3*rb,ns=6*rc,n=nb+ns;Gauss gs(n);lin_systems++;
 int f[3][3][3]={};for(int p=0;p<3;p++)for(int q=0;q<rb;q++)for(int l=0;l<rc;l++)f[p][q][l]=fval(F,perm,p,B.bas[q],C.bas[l]);
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
 int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));Eq e={};
 for(int l=0;l<rc;l++)for(int h=0;h<6;h++){auto [p,q]=sym2[h];e[6*l+h]=(C.v[k][l]*(A.v[i][p]*A.v[i^d][q]+(p!=q?A.v[i][q]*A.v[i^d][p]:0)))%P;}
 for(int p=0;p<3;p++){int u=0;for(int q=0;q<rb;q++)for(int l=0;l<rc;l++)u+=f[p][q][l]*B.v[j^d][q]*C.v[k^d][l];u%=P;for(int b=0;b<rb;b++)e[ns+p*rb+b]=u*B.v[j][b]%P;}
 e[n]=rhs?(*rhs)[(d-1)*8+s*4+k]:1;if(!gs.add(e))return {};
 }
 for(int l=0;l<rc;l++)for(int a=0;a<rb;a++)for(int b=a+1;b<rb;b++){
 Eq e={};for(int p=0;p<3;p++){e[ns+p*rb+a]=f[p][b][l];e[ns+p*rb+b]=md(-f[p][a][l]);}if(!gs.add(e))return {};
 }
 Gauss proj(nb);for(int i=ns;i<n;i++)if(gs.a[i][i]){Eq e={};for(int j=ns;j<=n;j++)e[j-ns]=gs.a[i][j];if(!proj.add(e))abort();}
 lin_ok++;long long cnt=1;for(int i=proj.r;i<nb;i++)cnt*=P;lin_max=max(lin_max,cnt);
 vector<array<int,27>> out;
 proj.each([&](const array<int,27>& x){lin_total++;int M[3][3]{};for(int p=0;p<3;p++)for(int q=0;q<rb;q++)M[p][q]=x[p*rb+q];
  if(rb==3){int I[3][3];if(!inverse3(M,I))return;int ss[18]{};
   for(int l=0;l<rc;l++)for(int h=0;h<6;h++){auto [p,q]=sym2[h];int u=0,v=0;for(int j=0;j<3;j++){u+=f[p][j][l]*I[j][q];v+=f[q][j][l]*I[j][p];}if(md(u-v))return;ss[6*l+h]=u%P;}
   for(int i=0;i<ns;i++)if(gs.a[i][i]){int v=-gs.a[i][n];for(int j=i;j<ns;j++)v+=gs.a[i][j]*ss[j];for(int j=0;j<nb;j++)v+=gs.a[i][ns+j]*x[j];if(md(v))return;}
  }else{
   bool indep=false;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(md(M[i][0]*M[j][1]-M[i][1]*M[j][0]))indep=true;if(!indep)return;
   Gauss contractions(ns);for(int i=0;i<ns;i++)if(gs.a[i][i]){Eq e={};for(int j=0;j<ns;j++)e[j]=gs.a[i][j];int rhs=gs.a[i][n];for(int j=0;j<nb;j++)rhs-=gs.a[i][ns+j]*x[j];e[ns]=md(rhs);if(!contractions.add(e))return;}
   for(int l=0;l<rc;l++)for(int p=0;p<3;p++)for(int b=0;b<rb;b++){Eq e={};for(int h=0;h<6;h++){auto [i,j]=sym2[h];if(i==p)e[6*l+h]=M[j][b];else if(j==p)e[6*l+h]=M[i][b];}e[ns]=f[p][b][l];if(!contractions.add(e))return;}
  }
  lin_embedding++;out.push_back(x);
 });return out;
}
// Synthetic positive calibrations for each pair of physical ranks, including
// full-rank inverse path. Verify inverse on every invertible 3x3 matrix for P=7
// separately only on request; all 4 calibration embeddings must survive.
int tid(int i,int j,int k){array<int,3>a={i,j,k};sort(a.begin(),a.end());int h=0;for(int x=0;x<3;x++)for(int y=x;y<3;y++)for(int z=y;z<3;z++,h++)if(a==array<int,3>{x,y,z})return h;abort();}
V emb(const int M[3][3],V u,int r){V v{};for(int i=0;i<3;i++)for(int j=0;j<r;j++)v[i]=(v[i]+M[i][j]*u[j])%P;return v;}
int value(const V&a,const V&b,const V&c){constexpr int t[10]={1,4,2,3,1,1,0,2,4,3};int s=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)s+=t[tid(i,j,k)]*a[i]*b[j]*c[k];return s%P;}
void calibrate(){
 Frame A{3,{0,1,2},{{{1,0,0},{0,1,0},{0,0,1},{2,3,4}}}};
 for(int rb=2;rb<=3;rb++)for(int rc=2;rc<=3;rc++){
  Frame B{rb,{0,1,2},{{{1,0,0},{0,1,0},{2,1,0},{1,3,0}}}};
  Frame C{rc,{0,1,2},{{{1,0,0},{0,1,0},{1,2,0},{2,3,0}}}};
  if(rb==3){B.v[2][2]=1;B.v[3][2]=3;}if(rc==3){C.v[2][2]=1;C.v[3][2]=2;}
  int MB[3][3]={{1,2,0},{2,0,0},{3,1,1}},MC[3][3]={{0,1,0},{1,3,0},{2,1,1}};
  FT F={};for(int p=0;p<3;p++)for(int b=0;b<rb;b++)for(int c=0;c<rc;c++){V e={},f={},g={};e[p]=f[b]=g[c]=1;F[p*9+b*3+c]=value(e,emb(MB,f,rb),emb(MC,g,rc));}
  array<int,24> rhs={};for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));rhs[(d-1)*8+s*4+k]=(value(A.v[i],A.v[i^d],emb(MC,C.v[k],rc))+value(emb(MB,B.v[j],rb),emb(MB,B.v[j^d],rb),emb(MC,C.v[k^d],rc)))%P;}
  auto es=fitB(A,B,C,F,{0,1,2},&rhs);bool ok=false;for(auto& x:es){bool eq=true;for(int i=0;i<3;i++)for(int j=0;j<rb;j++)if(x[i*rb+j]!=MB[i][j])eq=false;if(eq)ok=true;}assert(ok);
 }
 lin_ok=lin_systems=lin_total=lin_max=lin_embedding=0;
}
int main(int argc,char**argv){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;calibrate();auto rels=make_rels();vector<int> ca;for(int i=0;i<(int)rels.size();i++)if(rels[i].a==rels[i].can)ca.push_back(i);
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):ca.size();assert(0<=start&&start<=end&&end<=(int)ca.size());cerr<<"p "<<P<<" relations "<<rels.size()<<" canonical "<<ca.size()<<" shard "<<start<<":"<<end<<" calibration PASS\n";
 long long relations=0,consistent=0,tensors=0,profiles=0,rank222=0;map<int,long long> nullities,flat;
 for(int ix=start;ix<end;ix++){const Rel&a=rels[ca[ix]];for(int ib=0;ib<(int)rels.size();ib++)if(rels[ib].can>=a.can)for(int ic=ib;ic<(int)rels.size();ic++)if(rels[ic].can>=a.can){const Rel&b=rels[ib],&c=rels[ic];relations++;auto gs=solve(a,b,c);if(!gs.ok)continue;consistent++;nullities[27-gs.r]++;
   gs.each([&](const array<int,27>& x){tensors++;FT F=x;array<const Rel*,3> rs={&a,&b,&c};array<Local,3>L={local(F,0,a),local(F,1,b),local(F,2,c)};int fr[3]={L[0].flat,L[1].flat,L[2].flat};assert(*min_element(fr,fr+3)>=2);flat[100*fr[0]+10*fr[1]+fr[2]]++;if(fr[0]==2&&fr[1]==2&&fr[2]==2)rank222++;
    for(int r0=fr[0];r0<=3;r0++)for(int r1=fr[1];r1<=3;r1++)for(int r2=fr[2];r2<=3;r2++){int rr[3]={r0,r1,r2};int p=0;while(p<3&&rr[p]!=3)p++;if(p==3)continue;profiles++;int q=(p+1)%3,r=(p+2)%3;
     Frame A=frame(*rs[p],L[p],3),B=frame(*rs[q],L[q],rr[q]),C=frame(*rs[r],L[r],rr[r]);auto es=fitB(A,B,C,F,{p,q,r});
     if(!es.empty()){cerr<<"SURVIVING full-row embedding at canonical "<<ix<<" B,C relations "<<ib<<","<<ic<<" profile "<<r0<<r1<<r2<<"\n";cerr<<"relation frames ";for(auto rp:rs){for(int a:rp->a)cerr<<a;cerr<<' ';}cerr<<"\nF ";for(int a:F)cerr<<a;cerr<<"\nM ";for(int i=0;i<3*B.r;i++)cerr<<es[0][i];cerr<<"\n";exit(2);}
    }
   });
  }
  cerr<<"done "<<ix<<" cumulative relations "<<relations<<" consistent "<<consistent<<" tensors "<<tensors<<" profiles "<<profiles<<" assignments "<<lin_total<<"\n";
 }
 cout<<"p "<<P<<" shard "<<start<<" "<<end<<" relations "<<relations<<" consistent "<<consistent<<" tensors "<<tensors<<" profiles "<<profiles<<" linear_ok "<<lin_ok<<" projected "<<lin_total<<" max "<<lin_max<<" embeds "<<lin_embedding<<" rank222 "<<rank222<<"\n";
 cout<<"nullities";for(auto [k,v]:nullities)cout<<' '<<k<<':'<<v;cout<<"\nflat";for(auto[k,v]:flat)cout<<' '<<k<<':'<<v;cout<<"\n";
 return lin_embedding?1:0;
}
