#include <array>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <numeric>
#include <functional>
#include <cassert>
using namespace std;
using Vec4=array<int,4>; using Mat=array<Vec4,4>;
int D[81][4],U[81][5],A[81][81],M[81][81],Z[81],mask[81],pw[4]={1,3,9,27};
vector<int> reps,sg;
int enc(const int *x){int r=0;for(int j=0;j<4;j++)r+=pw[j]*((x[j]%3+3)%3);return r;}
void init(){
 for(int x=0;x<81;x++)for(int j=0;j<4;j++)D[x][j]=x/pw[j]%3;
 for(int x=0;x<81;x++)for(int y=0;y<81;y++){
  int t[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)t[i+j]+=D[x][i]*D[y][j];
  for(int k=6;k>=4;k--)for(int j=0;j<4;j++)t[k-4+j]-=t[k];M[x][y]=enc(t);
  for(int j=0;j<4;j++)t[j]=D[x][j]+D[y][j];A[x][y]=enc(t);
 }
 for(int x=0;x<81;x++){
  int s=accumulate(D[x],D[x]+4,0);for(int j=0;j<5;j++){U[x][j]=((j<4?D[x][j]:0)+s)%3;if(!U[x][j]){Z[x]++;mask[x]|=1<<j;}}
 }
 int x=1;for(int j=0;j<5;j++){sg.push_back(x);sg.push_back(M[x][2]);x=M[x][3];}assert(x==1);
 for(int x=1;x<81;x++){int y=x;for(int s:sg)y=min(y,M[x][s]);if(x==y)reps.push_back(x);}assert(reps.size()==8);
 // Every nonzero element is invertible, field addition/multiplication cyclic convention.
 for(int x=1;x<81;x++){bool ok=0;for(int y=1;y<81;y++)ok|=M[x][y]==1;assert(ok);}
 for(int x=0;x<81;x++)for(int j=0;j<5;j++){assert(U[M[x][3]][(j+1)%5]==U[x][j]);assert(U[M[x][2]][j]==2*U[x][j]%3);}
}
struct W0 {vector<Vec4> basis,words;};
vector<W0> constants(){
 vector<W0> out; Vec4 v{};vector<Vec4> B;
 // All subspaces of F3^4 via unique reduced echelon matrices.
 for(int r=0;r<=3;r++)for(int p=0;p<16;p++)if(__builtin_popcount((unsigned)p)==r){
  vector<int> piv;for(int i=0;i<4;i++)if(p>>i&1)piv.push_back(i);B.assign(r,Vec4{});
  vector<pair<int,int>> free;for(int i=0;i<r;i++){B[i][piv[i]]=1;for(int j=piv[i]+1;j<4;j++)if(!(p>>j&1))free.push_back({i,j});}
  int n=1;for(auto q:free)n*=3;
  for(int t=0;t<n;t++){
   int z=t;for(auto [i,j]:free){B[i][j]=z%3;z/=3;}
   W0 w;w.basis=B;w.words.push_back(Vec4{});
   for(auto b:B){int sz=w.words.size();for(int i=0;i<sz;i++)for(int c=1;c<3;c++){Vec4 a=w.words[i];for(int j=0;j<4;j++)a[j]=(a[j]+c*b[j])%3;w.words.push_back(a);}}
   out.push_back(w);
  }
 }
 assert(out.size()==211);return out;
}
// All parameter words modulo simultaneous multiplication by +/-zeta, plus zero.
vector<Vec4> params(int k){
 vector<Vec4> X;X.push_back(Vec4{});
 for(int i=0;i<k;i++)for(int a:reps){Vec4 t{};t[i]=a;function<void(int)> f=[&](int j){if(j==k){X.push_back(t);return;}for(int b=0;b<81;b++){t[j]=b;f(j+1);}};f(i+1);}
 return X;
}
Vec4 eval(const Mat &B,int k,Vec4 x){Vec4 v{};for(int i=0;i<k;i++)if(x[i])for(int j=0;j<4;j++)v[j]=A[v[j]][M[x[i]][B[i][j]]];return v;}
int zmask(Vec4 v,Vec4 c){int b=0;for(int j=0;j<4;j++)for(int i=0;i<5;i++)if((U[v[j]][i]+c[j])%3==0)b|=1<<(5*j+i);return b;}
struct Code {
 int r;array<array<unsigned char,16>,20> cols{};
 Code(const Mat&B,int k,const W0&c){r=4*k+c.basis.size();assert(r<=16);for(int i=0;i<k;i++)for(int t=0;t<4;t++)for(int j=0;j<4;j++)for(int l=0;l<5;l++)cols[5*j+l][4*i+t]=U[M[pw[t]][B[i][j]]][l];for(int i=0;i<(int)c.basis.size();i++)for(int j=0;j<4;j++)for(int l=0;l<5;l++)cols[5*j+l][4*k+i]=c.basis[i][j];}
 bool projective() const {
  set<vector<int>> seen;for(auto c:cols){vector<int> v(c.begin(),c.begin()+r);auto j=find_if(v.begin(),v.end(),[](int a){return a!=0;});if(j==v.end())return false;if(*j==2)for(int &x:v)x=2*x%3;if(!seen.insert(v).second)return false;}return true;
 }
 bool independent(int m)const{
  if(__builtin_popcount((unsigned)m)>=r)return false;
  unsigned char E[16][16]={};bool has[16]={};
  for(int i=0;i<20;i++)if(m>>i&1){auto v=cols[i];bool ok=0;for(int j=0;j<r;j++)if(v[j]){if(!has[j]){if(v[j]==2)for(int l=j;l<r;l++)v[l]=2*v[l]%3;copy(v.begin(),v.begin()+r,E[j]);has[j]=1;ok=1;break;}int a=v[j];for(int l=j;l<r;l++)v[l]=(v[l]+(3-a)*E[j][l])%3;}if(!ok)return false;}
  return true;
 }
};
int witness(const vector<Vec4>&V,const W0&w,const Code&c){
 for(auto v:V)for(auto a:w.words){int m=zmask(v,a),z=__builtin_popcount((unsigned)m);if(z==20)continue;if(z>=15)return 1;if(z<=2)return 2;if(c.independent(m))return 3;}
 return 0;
}
int main(int argc,char**argv){init();auto C=constants();assert(C[0].basis.empty());int k=argc>1?atoi(argv[1]):2;assert(k>=1&&k<=3);auto X=params(k);cerr<<"rank "<<k<<" params "<<X.size()<<"\n";map<int,long> stats,cs;vector<Mat> hard;Mat B{};for(int i=0;i<k;i++)B[i][i]=1;
 int n=k*(4-k);vector<pair<int,int>> edges;for(int i=0;i<k;i++)for(int j=k;j<4;j++)edges.push_back({i,j});
 for(int m=0;m<(1<<n);m++){
  bool good=1;for(int j=k;j<4;j++){bool ok=0;for(int e=0;e<n;e++)if(edges[e].second==j&&(m>>e&1))ok=1;good&=ok;}if(!good)continue;
  // Normalize coefficients on a spanning forest under independent +/-zeta scalings of blocks.
  int par[4]={0,1,2,3};function<int(int)> root=[&](int i){return par[i]==i?i:root(par[i]);};vector<bool> tree(n);
  for(int e=0;e<n;e++)if(m>>e&1){auto [i,j]=edges[e];if(root(i)!=root(j)){tree[e]=1;par[root(i)]=root(j);}}
  function<void(int)> f=[&](int e){if(e==n){
    vector<Vec4> V;V.reserve(X.size());for(auto x:X)V.push_back(eval(B,k,x));Code c(B,k,C[0]);int w=witness(V,C[0],c);stats[w]++;if(!w)hard.push_back(B);return;}
   auto [i,j]=edges[e];if(!(m>>e&1)){B[i][j]=0;f(e+1);}else if(tree[e])for(int a:reps){B[i][j]=a;f(e+1);}else for(int a=1;a<81;a++){B[i][j]=a;f(e+1);}
  };f(0);
 }
 cerr<<"W1 stats";for(auto [a,b]:stats)cerr<<" "<<a<<":"<<b;cerr<<"\n";
 ofstream out(argc>2?argv[2]:("degree20-c5-hard-"+to_string(k)+".txt")); assert(out);
 for(auto B:hard){vector<Vec4>V;for(auto x:X)V.push_back(eval(B,k,x));for(auto &w:C){Code c(B,k,w);if(!c.projective()){cs[-1]++;continue;}int a=witness(V,w,c);cs[a]++;if(a==0){out<<k<<" ";for(int i=0;i<k;i++)for(int j=k;j<4;j++)out<<B[i][j]<<" ";out<<w.basis.size()<<" ";for(auto b:w.basis)for(auto x:b)out<<x<<" ";out<<"\n";}}}
 cerr<<"full projective stats for W1 hard";for(auto[a,b]:cs)cerr<<" "<<a<<":"<<b;cerr<<"\n";
 if(k==1){assert(stats[0]==360 && cs[0]==654);}else{assert(hard.empty());}
}
