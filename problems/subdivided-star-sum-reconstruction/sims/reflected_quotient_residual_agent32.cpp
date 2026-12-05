// Exact modular prefix-rank certificate for the reflected-quotient theorem.
// Input from reflected_quotient_residual_agent32.py. No floating-point arithmetic.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using V=vector<int>;
const int MOD=1000003;
int norm(long long x){x%=MOD;return x<0?x+MOD:x;}
int inv(int x){assert(x);int e=MOD-2,r=1;for(;e;e>>=1,x=(long long)x*x%MOD)if(e&1)r=(long long)r*x%MOD;return r;}
void add(V &a,const V&b,int k,int sign){for(int s=0;s<(int)b.size();++s)if(b[s])a[s+k]+=sign*b[s];}
int matrix_rank(vector<V> a){int r=0,n=a.size(),m=a[0].size();for(int j=0;j<m&&r<n;++j){int k=r;while(k<n&&!a[k][j])++k;if(k==n)continue;swap(a[r],a[k]);int iv=inv(a[r][j]);for(int t=j;t<m;++t)a[r][t]=(long long)a[r][t]*iv%MOD;for(int u=r+1;u<n;++u){int c=a[u][j];if(c)for(int t=j;t<m;++t)a[u][t]=norm(a[u][t]-(long long)c*a[r][t]);}++r;}return r;}
int main(){
 for(int x=2;x*x<=MOD;++x)assert(MOD%x);
 int i,d,g,N;long long cases=0,triples=0,fail=0;int maxdim=0;
 while(cin>>i>>d>>g>>N){
  ++triples;int p=2*i+d,e=2*i+g-1,m=p+g+1,n=i+g-2;
  vector<int> hs(N);for(int &h:hs)cin>>h;assert(is_sorted(hs.begin(),hs.end()));
  V f(m+1);for(int s:{0,p,p+1}){f[s+g]++;f[s]--;};assert(f[m]==1);
  vector<pair<int,int>> red;for(int s=0;s<m;++s)if(f[s])red.emplace_back(s,-f[s]);
  vector<V>C(n,V(m)),D(n,V(m));V boundary(n);
  for(int z=0;z<n;++z){
   V L(i),G(g),Q(i+g-1),T(g-1),E(e+1);
   if(z<i-1){for(int a=z+1;a<i;++a)L[a]=1;fill(G.begin(),G.end(),1);}
   else for(int a=z-(i-1)+1;a<g;++a)G[a]=1;
   for(int a=0;a<i;++a)add(Q,G,a,1);
   for(int a=0;a<g;++a)add(Q,L,a,-1);
   int t=0;for(int a=0;a<g-1;++a){t+=G[a]-G[g-1-a];T[a]=t;}
   add(E,T,i,1); V QR=Q;reverse(QR.begin(),QR.end());add(E,QR,0,-1);add(E,Q,i,-1);add(E,Q,i+1,-1);
   add(C[z],E,0,1);add(C[z],E,1,-1);
   for(int a:{0,p,p+1}){add(C[z],G,a,-1);add(D[z],G,a,1);}
   add(D[z],T,0,-1);add(D[z],T,1,1);
   for(int &v:C[z])v=norm(v);for(int &v:D[z])v=norm(v);
   boundary[z]=norm(E[0]+G[g-1]-G[0]);
  }
  int hcur=0;
  for(int h:hs){
   while(hcur<h){for(V &v:D){int c=v.back();for(int j=m-1;j>0;--j)v[j]=v[j-1];v[0]=0;if(c)for(auto [j,k]:red)v[j]=norm(v[j]+k*c);}++hcur;}
   vector<V>A(n,V(m+1));for(int z=0;z<n;++z){for(int s=0;s<m;++s)A[z][s]=norm(C[z][s]+D[z][s]);A[z][m]=boundary[z];}
   ++cases;maxdim=max(maxdim,n);int r=matrix_rank(move(A));if(r!=n){++fail;cerr<<"DEFECT "<<i<<' '<<d<<' '<<g<<' '<<h<<' '<<r<<'/'<<n<<'\n';}
  }
 }
 cout<<"Checked "<<triples<<" triples, "<<cases<<" prefix matrices, maximum dimension "<<maxdim<<", defects "<<fail<<" modulo "<<MOD<<'\n';
 return fail?1:0;
}
