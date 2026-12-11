// Agent 47: field-parametric rank-three, four-distinct G1-G4 obstruction.
// Independent Walsh relation frames and projective symmetrizer/scale filtering.
// Compile: g++ -O3 -std=c++17 -fopenmp -DPRIME=11 ternary_inverse47.cpp -o ternary11
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
#include <chrono>
#include <omp.h>
using namespace std;
#ifndef PRIME
#define PRIME 11
#endif
constexpr int p=PRIME;
static_assert(p>=5 && p<=31);
using R=array<int,4>; using V=array<int,3>; using Mat=array<int,9>; using F27=array<int,27>;
int inv[p];
inline int md(int x){int y=x%p;return y<0?y+p:y;}
int sg(int t,int i){return __builtin_parity(unsigned(t&i))?-1:1;}
R norm(R x){for(int a:x) if(a){int s=inv[a];for(int &b:x)b=b*s%p;break;}return x;}
R translate(R x,int h){for(int t=0;t<4;t++)x[t]=md(sg(t,h)*x[t]);return norm(x);}
R cansign(R x){R z=x;for(int h=0;h<4;h++)z=min(z,translate(x,h));return z;}
R canall(R x){R z=x;array<int,3> perm={1,2,3};do{R y={x[0],x[perm[0]],x[perm[1]],x[perm[2]]};z=min(z,cansign(y));}while(next_permutation(perm.begin(),perm.end()));return z;}
struct Rel{R a,sign,can;array<V,4> w,phys;int missing;};
vector<Rel> make_rels(){vector<Rel> out;
 for(int code=1;code<p*p*p*p;code++){
  R a;int u=code;for(int i=0;i<4;i++){a[i]=u%p;u/=p;}
  if(norm(a)!=a)continue;
  int sw=(a[1]!=0)+(a[2]!=0)+(a[3]!=0),sm=(a[0]!=0);
  // Mean nonzero; two nonzero difference modes cannot be proportional.
  // Missing (one difference mode) allowed, at most one row across a triple.
  if(!sw || (!sm&&sw==2))continue;
  int supp=0;for(int i=0;i<4;i++){int x=0;for(int t=0;t<4;t++)x+=sg(t,i)*a[t];supp+=md(x)!=0;}
  if(supp<3)continue; // physical rank-three and four distinct + G1
  Rel z{};z.a=a;z.sign=cansign(a);z.can=canall(a);z.missing=(!sm&&sw==1);
  int q=0;while(!a[q])q++;int k=0;for(int i=0;i<4;i++)if(i!=q){z.w[i][k]=1;z.w[q][k]=md(-a[i]);k++;}
  for(int i=0;i<4;i++)for(int j=0;j<3;j++){int x=0;for(int t=0;t<4;t++)x+=sg(t,i)*z.w[t][j];z.phys[i][j]=md(x);}
  out.push_back(z);
 }
 sort(out.begin(),out.end(),[](auto& a,auto& b){return a.a<b.a;});return out;
}
template<int N> struct G {
 using Eq=array<int,N+1>;
 array<Eq,N> piv{};int rank=0;
 bool add(Eq e){
  for(int i=0;i<N;i++) if(e[i]){int k=e[i];if(piv[i][i]){for(int j=i+1;j<=N;j++)e[j]=md(e[j]-k*piv[i][j]);e[i]=0;}
   else{int s=inv[k];for(int j=i;j<=N;j++)e[j]=e[j]*s%p;piv[i]=e;rank++;return true;}}
  return !e[N];
 }
 template<class Callback> void each(Callback f)const {array<int,N> x{};auto rec=[&](auto&&self,int i)->void{if(i<0){f(x);return;}if(piv[i][i]){int s=piv[i][N];for(int j=i+1;j<N;j++)s-=piv[i][j]*x[j];x[i]=md(s);self(self,i-1);}else for(int a=0;a<p;a++){x[i]=a;self(self,i-1);}};rec(rec,N-1);}
 // Enumerate projective points in a homogeneous solution space exactly once.
 template<class Callback> void projective(Callback f)const {array<int,N> x{};auto rec=[&](auto&&self,int i,bool started)->void{if(i<0){if(started)f(x);return;}if(piv[i][i]){int s=0;for(int j=i+1;j<N;j++)s-=piv[i][j]*x[j];x[i]=md(s);self(self,i-1,started);}else if(started){for(int a=0;a<p;a++){x[i]=a;self(self,i-1,true);}}else{x[i]=0;self(self,i-1,false);x[i]=1;self(self,i-1,true);}};rec(rec,N-1,false);}
};
inline void outer(G<27>::Eq &e,const V&a,const V&b,const V&c){for(int i=0;i<3;i++)if(a[i])for(int j=0;j<3;j++)if(b[j])for(int k=0;k<3;k++)if(c[k]){int n=9*i+3*j+k;e[n]=(e[n]+a[i]*b[j]*c[k])%p;}}
bool crosssolve(const Rel&a,const Rel&b,const Rel&c,G<27>& g){
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){G<27>::Eq e{};outer(e,a.w[i],b.w[j],c.w[i^j]);e[27]=(!i&&!j)?inv[2]:0;if(!g.add(e))return false;}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){G<27>::Eq e{};for(int h=0;h<4;h++)outer(e,a.w[h],b.w[h^j],c.w[h^k]);e[27]=(!j&&!k);if(!g.add(e))return false;}return true;
}
inline int F(const F27 &f,const V&a,const V&b,const V&c){int s=0;for(int i=0;i<3;i++)if(a[i])for(int j=0;j<3;j++)if(b[j])for(int k=0;k<3;k++)s+=a[i]*b[j]*c[k]*f[i*9+j*3+k];return s%p;}
int det(const Mat&m){return md(m[0]*(m[4]*m[8]-m[5]*m[7])-m[1]*(m[3]*m[8]-m[5]*m[6])+m[2]*(m[3]*m[7]-m[4]*m[6]));}
Mat inverse(const Mat&m,int d){Mat out{};int s=inv[d];for(int i=0;i<3;i++)for(int j=0;j<3;j++){int v=m[((j+1)%3)*3+(i+1)%3]*m[((j+2)%3)*3+(i+2)%3]-m[((j+1)%3)*3+(i+2)%3]*m[((j+2)%3)*3+(i+1)%3];out[3*i+j]=md(v*s);}return out;}
V mv(const Mat&m,const V&v){V x{};for(int i=0;i<3;i++)x[i]=(m[3*i]*v[0]+m[3*i+1]*v[1]+m[3*i+2]*v[2])%p;return x;}
int pairidx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}
int ell(int d,int k){return k!=0&&k!=d;}
// M maps B frame coordinates into A's. F_l is the A x B cross slice.
G<9> symmetrizer(const F27&f){G<9> g;
 for(int l=0;l<3;l++)for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){G<9>::Eq e{};for(int k=0;k<3;k++){e[3*k+i]=f[9*k+3*j+l];e[3*k+j]=md(-f[9*k+3*i+l]);}g.add(e);}
 return g;
}
// Injectivity of a cross flattening (each physical row is full rank).
bool fullflat(const F27&f,int axis){G<3> g;for(int j=0;j<3;j++)for(int k=0;k<3;k++){G<3>::Eq e{};for(int i=0;i<3;i++){int v[3];v[axis]=i;v[(axis+1)%3]=j;v[(axis+2)%3]=k;e[i]=f[9*v[0]+3*v[1]+v[2]];}g.add(e);if(g.rank==3)return true;}return false;}
struct Counts{uint64_t triples=0,consistent=0,tensors=0,rankfull=0,symnonzero=0,projective=0,invertible=0,pairs=0,actual=0;uint64_t ns[10]{};void merge(const Counts&o){triples+=o.triples;consistent+=o.consistent;tensors+=o.tensors;rankfull+=o.rankfull;symnonzero+=o.symnonzero;projective+=o.projective;invertible+=o.invertible;pairs+=o.pairs;actual+=o.actual;for(int i=0;i<10;i++)ns[i]+=o.ns[i];}};
// Necessary singleton-C G4 equations, exact on every scale of an invertible projective embedding.
vector<Mat> pairfits(const Rel&a,const Rel&b,const Rel&c,const F27&f,Counts&cnt){
 vector<Mat> out;auto gs=symmetrizer(f);int dim=9-gs.rank;cnt.ns[dim]++;
 if(!dim)return out;cnt.symnonzero++;
 gs.projective([&](const Mat&m){cnt.projective++;int d=det(m);if(!d)return;cnt.invertible++;Mat n=inverse(m,d);
  array<bool,p> live{};for(int s=1;s<p;s++)live[s]=true;int left=p-1;
  for(int d0=1;d0<4&&left;d0++)for(int cos=0;cos<2&&left;cos++)for(int k=0;k<4&&left;k++){
   int i=pairidx(d0,cos),j=pairidx(d0,1^cos^ell(d0,k));
   int u=F(f,a.phys[i],mv(n,a.phys[i^d0]),c.phys[k]);
   int v=F(f,mv(m,b.phys[j]),b.phys[j^d0],c.phys[k^d0]);
   for(int s=1;s<p;s++)if(live[s]&&md(u+s*s*v-s)!=0){live[s]=false;left--;}
  }
  for(int s=1;s<p;s++)if(live[s]){Mat ms=m;for(int &x:ms)x=x*s%p;out.push_back(ms);cnt.pairs++;}
 });return out;
}
F27 swapBC(const F27&f){F27 g{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)g[9*i+3*j+k]=f[9*i+3*k+j];return g;}
// With both maps, reconstruct the physical tensor and check every literal equation.
bool actual(const Rel&a,const Rel&b,const Rel&c,const F27&f,const Mat&m,const Mat&n){
 Mat im=inverse(m,det(m)),in=inverse(n,det(n));
 array<array<V,4>,3> y={a.phys,b.phys,c.phys};for(auto& x:y[1])x=mv(m,x);for(auto& x:y[2])x=mv(n,x);
 auto t=[&](const V&x,const V&y,const V&z){return F(f,x,mv(im,y),mv(in,z));};
 for(int r=0;r<3;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(t(y[r][i],y[r][j],y[r][k])!=1)return false;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(t(y[0][i],y[1][j],y[2][i^j])!=1)return false;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){int s=0;for(int h=0;h<4;h++)s+=t(y[0][h],y[1][i^h],y[2][j^h]);if(s%p!=2)return false;}
 for(int r=0;r<3;r++)for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
  int X=(r+1)%3,Y=(r+2)%3,i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));
  if(md(t(y[X][i],y[X][i^d],y[r][k])+t(y[Y][j],y[Y][j^d],y[r][k^d]))!=1)return false;
 }
 return true;
}
void print(const Counts&c){cout<<"triples "<<c.triples<<" consistent "<<c.consistent<<" tensors "<<c.tensors<<" fullflat "<<c.rankfull<<" symnonzero "<<c.symnonzero<<" projective "<<c.projective<<" invertible "<<c.invertible<<" pairfits "<<c.pairs<<" actual "<<c.actual<<" dims";for(int i=0;i<10;i++)if(c.ns[i])cout<<' '<<i<<':'<<c.ns[i];cout<<endl;}
int main(int argc,char**argv){for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;assert(inv[i]);}
 auto rels=make_rels();vector<int> as,bs;for(int i=0;i<(int)rels.size();i++){if(rels[i].a==rels[i].can)as.push_back(i);if(rels[i].a==rels[i].sign)bs.push_back(i);}
 int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):(int)as.size();bool missingonly=argc>3&&string(argv[3])=="missing";
 if(first<0||last>(int)as.size()||first>last)abort();cout<<"prime "<<p<<" rels "<<rels.size()<<" canonicalA "<<as.size()<<" signB "<<bs.size()<<" shard "<<first<<' '<<last<<" missingOnly "<<missingonly<<endl;
 Counts total;
 #pragma omp parallel for schedule(dynamic,1)
 for(int aa=first;aa<last;aa++){
  const Rel&a=rels[as[aa]];Counts cnt;auto start=chrono::steady_clock::now();
  for(int ib:bs){const Rel&b=rels[ib];if(b.can<a.can)continue;for(const Rel&c:rels){if(c.can<a.can||c.sign<b.sign||a.missing+b.missing+c.missing>1)continue;if(missingonly&&a.missing+b.missing+c.missing!=1)continue;
   cnt.triples++;G<27> gs;if(!crosssolve(a,b,c,gs))continue;cnt.consistent++;
   gs.each([&](const F27&f){cnt.tensors++;if(!fullflat(f,0)||!fullflat(f,1)||!fullflat(f,2))return;cnt.rankfull++;
    auto ms=pairfits(a,b,c,f,cnt);if(ms.empty())return;Counts scratch;auto ns=pairfits(a,c,b,swapBC(f),scratch);for(const auto&m:ms)for(const auto&n:ns)if(actual(a,b,c,f,m,n)){cnt.actual++;cerr<<"SURVIVING ACTUAL SYSTEM A=";for(int x:a.a)cerr<<x<<',';cerr<<" B=";for(int x:b.a)cerr<<x<<',';cerr<<" C=";for(int x:c.a)cerr<<x<<',';cerr<<endl;}
   });
  }}
  #pragma omp critical
  {total.merge(cnt);cout<<"A "<<aa<<" relation";for(int x:a.a)cout<<' '<<x;cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<' ';print(cnt);}
 }
 cout<<"TOTAL ";print(total);return total.actual?1:0;
}
