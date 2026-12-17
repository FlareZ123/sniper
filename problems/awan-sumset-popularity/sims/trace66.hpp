// Exact second-root-jet test; same mathematical certificate as cubic_trace66.py.
#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <numeric>
#include <random>
#include <vector>
namespace trace66 {
using V=std::vector<int>;using Mat=std::vector<V>;
struct F {
 int p; V inverses;
 explicit F(int prime):p(prime),inverses(p){for(int i=1;i<p;++i)for(int j=1;j<p;++j)if(i*j%p==1){inverses[i]=j;break;}}
 int mod(int a)const{a%=p;return a<0?a+p:a;}
 V trim(V a)const{while(!a.empty()&&!a.back())a.pop_back();return a;}
 V scale(V a,int c)const{for(int&v:a)v=mod(v*c);return trim(a);}
 V add(V a,const V&b,int c=1)const{a.resize(std::max(a.size(),b.size()));for(unsigned i=0;i<b.size();i++)a[i]=mod(a[i]+c*b[i]);return trim(a);}
 V mul(const V&a,const V&b)const{if(a.empty()||b.empty())return {};V c(a.size()+b.size()-1);for(unsigned i=0;i<a.size();i++)for(unsigned j=0;j<b.size();j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return trim(c);}
 V deriv(const V&a)const{if(a.empty())return {};V c(a.size()-1);for(unsigned i=1;i<a.size();i++)c[i-1]=mod(i*a[i]);return trim(c);}
 std::pair<V,V> div(V a,const V&b)const{assert(!b.empty());V q(a.size()>=b.size()?a.size()-b.size()+1:0);int iv=inverses[b.back()];while(a.size()>=b.size()){int k=a.size()-b.size(),v=a.back()*iv%p;q[k]=v;for(unsigned i=0;i<b.size();i++)a[k+i]=mod(a[k+i]-v*b[i]);a=trim(a);}return {trim(q),a};}
 V inv(const V&a,const V&b)const{V r=a,s=b,u={1},v;while(!s.empty()){auto[q,t]=div(r,s);r=s;s=t;V z=add(u,mul(q,v),-1);u=v;v=z;}if(r.size()!=1)return {};return div(scale(u,inverses[r[0]]),b).second;}
 bool invertible(Mat a)const{int n=a.size();for(int j=0;j<n;j++){int k=j;while(k<n&&!a[k][j])k++;if(k==n)return false;std::swap(a[k],a[j]);int inv=inverses[a[j][j]];for(int k=j+1;k<n;k++)if(a[k][j]){int t=a[k][j]*inv%p;for(int l=j+1;l<n;l++)a[k][l]=mod(a[k][l]-t*a[j][l]);a[k][j]=0;}}return true;}
};
inline bool test(const F&F,int n,const V&h0,const V&h1,const V&h2){
 V f=F.trim(h0);if((int)f.size()!=n+1)return false;
 V fp=F.deriv(f),iv=F.inv(fp,f);if(iv.empty())return false;
 auto mm=[&](const V&a,const V&b){return F.div(F.mul(a,b),f).second;};
 V r1=F.scale(mm(h1,iv),-1);
 V r2=F.scale(mm(F.add(F.add(h2,mm(F.deriv(h1),r1)),F.scale(mm(F.deriv(fp),mm(r1,r1)),F.inverses[2])),iv),-1);
 Mat M(n,V(n));V a=r2;for(int j=0;j<n;j++){for(unsigned i=0;i<a.size();i++)M[i][j]=a[i];a.insert(a.begin(),0);a=F.div(F.trim(a),f).second;}
 std::vector<std::array<int,3>> triples;int pos[8][8][8]={};for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){pos[i][j][k]=triples.size();triples.push_back({i,j,k});}
 int d=triples.size();Mat A(d,V(d));for(int j=0;j<d;j++){auto t=triples[j];for(int k=0;k<3;k++)for(int i=0;i<n;i++){int c=M[i][t[k]];if(!c)continue;auto u=t;u[k]=i;if(u[0]==u[1]||u[0]==u[2]||u[1]==u[2])continue;int sign=((u[0]>u[1])+(u[0]>u[2])+(u[1]>u[2]))%2?-1:1;std::sort(u.begin(),u.end());int h=pos[u[0]][u[1]][u[2]];A[h][j]=F.mod(A[h][j]+sign*c);}}
 return F.invertible(std::move(A));
}
inline int C(int n,int j){int x=1;for(int i=1;i<=j;i++)x=x*(n-i+1)/i;return x;}
inline bool witness(const std::vector<V>&forms,const V&coeff,int n,uint64_t seed){
 static const std::array<F,3> fields={F(101),F(103),F(107)};int d=forms[0].size();std::mt19937_64 rng(seed);
 for(auto&F:fields)for(int attempt=0;attempt<3;attempt++){
  Mat u(3,V(d));for(auto&v:u)for(int&x:v)x=rng()%F.p;
  V h[3]={V(n+1),V(n),V(n-1)};
  for(unsigned i=0;i<forms.size();i++)if(coeff[i]){
   int z[3]={0,0,0};for(int a=0;a<3;a++)z[a]=F.mod(std::inner_product(forms[i].begin(),forms[i].end(),u[a].begin(),0));
   int pow[3][9];for(int a=0;a<3;a++){pow[a][0]=1;for(int j=1;j<=n;j++)pow[a][j]=pow[a][j-1]*z[a]%F.p;}
   for(int a=0;a<3;a++){int k=n-a,t=F.mod(coeff[i]*C(n,a)*pow[2][a]);for(int j=0;j<=k;j++)h[a][j]=F.mod(h[a][j]+t*C(k,j)*pow[0][j]*pow[1][k-j]);}
  }
  if(test(F,n,h[0],h[1],h[2]))return true;
 }
 return false;
}
} // namespace trace66
