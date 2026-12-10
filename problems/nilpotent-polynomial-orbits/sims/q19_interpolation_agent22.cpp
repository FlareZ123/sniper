#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
constexpr int P=104311; constexpr int GEN=6; constexpr int SQ=11627;
using Poly=vector<int>;
using Row=vector<Poly>;
int add(int a,int b){int x=a+b;return x>=P?x-P:x;}
int sub(int a,int b){int x=a-b;return x<0?x+P:x;}
int mul(int a,int b){return (long long)a*b%P;}
int powm(int a,int b){int z=1;while(b){if(b&1)z=mul(z,a);a=mul(a,a);b>>=1;}return z;}
int inv(int a){assert(a);return powm(a,P-2);}
void trim(Poly &a){while(!a.empty()&&!a.back())a.pop_back();}
void submul(Poly&a,const Poly&b,int c){if(a.size()<b.size())a.resize(b.size());for(size_t i=0;i<b.size();++i)a[i]=sub(a[i],mul(c,b[i]));trim(a);}
void linmul(Poly&a,int alpha){if(a.empty())return;a.push_back(0);for(int i=(int)a.size()-1;i>0;--i)a[i]=sub(a[i-1],mul(alpha,a[i]));a[0]=sub(0,mul(alpha,a[0]));}
int eval(const Poly&a,int x){int v=0;for(int i=(int)a.size()-1;i>=0;--i)v=add(mul(v,x),a[i]);return v;}
Poly rem(Poly a,const Poly&b){assert(!b.empty());int il=inv(b.back());while(a.size()>=b.size()){int c=mul(a.back(),il),s=a.size()-b.size();for(size_t j=0;j<b.size();++j)a[s+j]=sub(a[s+j],mul(c,b[j]));trim(a);}return a;}
Poly gcdp(Poly a,Poly b){while(!b.empty()){Poly c=rem(a,b);a=move(b);b=move(c);}return a;}
struct Interp{
 int D,gn,gd,W;
 vector<Row> rows;
 vector<int> wd;
 vector<vector<int>> binom;
 long long conditions=0;
 Interp(int DD,int ggn,int ggd,int WW):D(DD),gn(ggn),gd(ggd),W(WW),rows(D+1,Row(D+1)),wd(D+1),binom(D+1,vector<int>(D+1)){
  for(int i=0;i<=D;++i){rows[i][i]={1};wd[i]=i*gn;binom[i][0]=binom[i][i]=1;for(int j=1;j<i;++j)binom[i][j]=add(binom[i-1][j-1],binom[i-1][j]);}
 }
 void point(int A,int K,int e){
  if(!e)return;assert(e<=D+1);
  vector<vector<int>> z(D+1,vector<int>(e*e));
  vector<vector<int>> kpow(D+1,vector<int>(e));
  for(int d=0;d<=D;++d)for(int j=0;j<e&&j<=d;++j)kpow[d][j]=mul(binom[d][j],powm(K,d-j));
  for(int r=0;r<=D;++r){
   for(int d=0;d<=D;++d){
    const Poly &p=rows[r][d];if(p.empty())continue;
    vector<int> a(e);int used=0;
    for(int l=(int)p.size()-1;l>=0;--l){int hi=min(e-1,used);for(int i=hi;i>0;--i)a[i]=add(mul(a[i],A),a[i-1]);a[0]=add(mul(a[0],A),p[l]);++used;}
    for(int i=0;i<e;++i)if(a[i])for(int j=0;j<e-i&&j<=d;++j)if(kpow[d][j])z[r][i*e+j]=add(z[r][i*e+j],mul(a[i],kpow[d][j]));
   }
  }
  for(int s=0;s<e;++s)for(int i=0;i<=s;++i){
   int j=s-i,idx=i*e+j,pivot=-1;
   for(int r=0;r<=D;++r)if(z[r][idx]&&(pivot<0||tie(wd[r],r)<tie(wd[pivot],pivot)))pivot=r;
   ++conditions;
   if(pivot<0)continue;
   int iv=inv(z[pivot][idx]);
   for(int r=0;r<=D;++r)if(r!=pivot&&z[r][idx]){
    int c=mul(z[r][idx],iv);
    for(int d=0;d<=D;++d)if(!rows[pivot][d].empty())submul(rows[r][d],rows[pivot][d],c);
    for(int x=0;x<e;++x)for(int y=0;y<e-x;++y)z[r][x*e+y]=sub(z[r][x*e+y],mul(c,z[pivot][x*e+y]));
   }
   for(int d=0;d<=D;++d)linmul(rows[pivot][d],A);
   for(int x=e-1;x>=0;--x)for(int y=0;y<e-x;++y)z[pivot][x*e+y]=(x==0?0:z[pivot][(x-1)*e+y]);
   wd[pivot]+=gd;
  }
 }
 void verify_weights(){for(int r=0;r<=D;++r){pair<int,int> best(-1,-1);for(int j=0;j<=D;++j)if(!rows[r][j].empty())best=max(best,make_pair(gd*((int)rows[r][j].size()-1)+gn*j,j));assert(best==make_pair(wd[r],r));}}
 Poly value(const Row&r,int a){Poly p(D+1);for(int j=0;j<=D;++j)p[j]=eval(r[j],a);trim(p);return p;}
 Row combo(const vector<int>&idx,int seed){Row H(D+1);for(int i:idx){int c=powm(seed,i+1);for(int j=0;j<=D;++j)submul(H[j],rows[i][j],sub(0,c));}return H;}
 int res(Poly a,Poly b){if(a.empty()||b.empty())return 0;int z=1;while(b.size()>1){int m=a.size()-1,n=b.size()-1;Poly c=rem(a,b);if(c.empty())return 0;int r=c.size()-1;if((m*n)&1)z=sub(0,z);z=mul(z,powm(b.back(),m-r));a=move(b);b=move(c);}return mul(z,powm(b[0],a.size()-1));}
 // Assignment bound; verify dual feasibility and equality on the matching.
 int degree_cap(){int n=2*D;const int INF=100000000;vector<int> u(n+1),v(n+1),p(n+1),way(n+1);for(int i=1;i<=n;++i){p[0]=i;int j0=0;vector<int> minv(n+1,INF);vector<char> used(n+1);do{used[j0]=1;int i0=p[j0],delta=INF,j1=0;for(int j=1;j<=n;++j)if(!used[j]){int k=j-1-(i0-1)%D;int c=(k<0||k>D||W<gn*k)?INF/2:-(W-gn*k)/gd;int cur=c-u[i0]-v[j];if(cur<minv[j])minv[j]=cur,way[j]=j0;if(minv[j]<delta)delta=minv[j],j1=j;}for(int j=0;j<=n;++j)if(used[j])u[p[j]]+=delta,v[j]-=delta;else minv[j]-=delta;j0=j1;}while(p[j0]!=0);do{int j1=way[j0];p[j0]=p[j1];j0=j1;}while(j0);}for(int i=1;i<=n;++i){for(int j=1;j<=n;++j){int k=j-1-(i-1)%D;if(k>=0&&k<=D&&W>=gn*k)assert(-(W-gn*k)/gd>=u[i]+v[j]);}}int sum=0;for(int j=1;j<=n;++j){int k=j-1-(p[j]-1)%D;assert(k>=0&&k<=D&&W>=gn*k);int c=-(W-gn*k)/gd;assert(c==u[p[j]]+v[j]);sum+=c;}assert(sum==-v[0]);return v[0];}
 void residual(int h,int m,int u,int v){vector<int> idx;for(int r=0;r<=D;++r)if(wd[r]<=W)idx.push_back(r);assert(idx.size()>=3);vector<int> pts={1};if(m)for(int j=1;j<19;++j)pts.push_back(powm(GEN,(P-1)/19*j));if(u||v)for(int j=1;j<18;++j)pts.push_back(powm(GEN,(P-1)/18*j));Row H;int seed=0;for(int z=2;z<1000;++z){auto f=combo(idx,z);if(!f[D].empty()&&all_of(pts.begin(),pts.end(),[&](int a){return eval(f[D],a)!=0;})){H=move(f);seed=z;break;}}assert(seed);
  int gdg=2*h*h+18*m*m+17*(u*u+v*v),cap=degree_cap()-gdg;assert(cap>=0);vector<int> xs,den;vector<Poly> vals;for(int a=0;(int)xs.size()<=cap&&a<P;++a){int q=sub(a,1);if(!q||!eval(H[D],a))continue;int n=mul(sub(powm(a,19),1),inv(q)),M=mul(sub(powm(a,18),1),inv(q));int z=mul(powm(q,2*h*h),mul(powm(n,m*m),powm(M,u*u+v*v)));if(!z)continue;xs.push_back(a);den.push_back(inv(z));vals.push_back(value(H,a));}assert((int)xs.size()==cap+1);
  Poly G;bool stable=false;vector<int> degrees;
  for(int i:idx){Poly f,B={1};for(int z=0;z<=cap;++z){int a=xs[z];Poly q=value(rows[i],a);int n=q.empty()?-1:(int)q.size()-1;int y=n<0?0:mul(den[z],mul(powm(vals[z].back(),D-n),res(vals[z],q)));int c=mul(sub(y,eval(f,a)),inv(eval(B,a)));submul(f,B,sub(0,c));linmul(B,a);}trim(f);degrees.push_back((int)f.size()-1);if((int)f.size()==cap+1)stable=true;G=gcdp(G,f);if(G.size()==1)break;}assert(G.size()==1);
  cout<<" RESIDUAL cap="<<cap<<" seed="<<seed<<" degrees=";for(int d:degrees)cout<<d<<",";cout<<" gcd="<<(int)G.size()-1<<" stable="<<stable<<"\n";
 }
 void run(int h,int m,int u,int v){
  assert(powm(GEN,P-1)==1&&powm(GEN,(P-1)/2)!=1&&powm(GEN,(P-1)/3)!=1&&powm(GEN,(P-1)/19)!=1);
  assert(mul(SQ,SQ)==73);
  point(1,mul(add(1,SQ),inv(2)),h);
  point(1,mul(sub(1,SQ),inv(2)),h);
  for(int i=1;i<19;++i){int A=powm(GEN,(P-1)/19*i);point(A,sub(0,inv(mul(A,sub(A,1)))),m);}
  for(int i=1;i<18;++i){int A=powm(GEN,(P-1)/18*i);point(A,0,u);point(A,inv(A),v);}
  verify_weights();
  int N=0,dim=0,active=0;for(int j=0;j<=D;++j){if(W>=gn*j)N+=(W-gn*j)/gd+1;if(W>=wd[j]){dim+=(W-wd[j])/gd+1;++active;}}
  int R=h*(h+1)+9*m*(m+1)+17*(u*(u+1)+v*(v+1))/2;
  assert(conditions==R);
  int rank=N-dim;assert(rank==R);
  cout<<"D="<<D<<" g="<<gn<<"/"<<gd<<" W="<<W<<"/"<<gd<<" h,m,u,v="<<h<<","<<m<<","<<u<<","<<v<<" N="<<N<<" R="<<R<<" rank="<<rank<<" dim="<<dim<<" active="<<active<<"\n";
  residual(h,m,u,v);cout.flush();
 }
};
int main(){for(int p=2;p*p<=P;++p)assert(P%p);int count=0;for(int D,gn,gd,W,h,m,u,v;cin>>D>>gn>>gd>>W>>h>>m>>u>>v;){Interp a(D,gn,gd,W);a.run(h,m,u,v);++count;}assert(count==54);cout<<"ALL 54 MODULAR SYSTEMS PASS\n";}
