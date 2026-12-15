// Independent literal finite-field catalogue for actual221 five-row low slices.
// Direct truncated products in F17[v,t], not the original term-partition solver.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17, V=28, J=14;
using Poly=array<int,V>;
using Series=array<Poly,J>;
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int x){for(int i=1;i<p;i++)if(x*i%p==1)return i;abort();}
Poly mult(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<V;i++)if(a[i])for(int j=0;j<V-i;j++)if(b[j])c[i+j]=(c[i+j]+a[i]*b[j])%p;return c;}
Poly power[17][14];
struct Node{array<int,p> next;Node(){next.fill(-1);}};
vector<Node> trie(1);int roots[14];
void buildtrie(){for(int n=1;n<=13;n++){roots[n]=trie.size();trie.emplace_back();}
 for(int mask=1;mask<(1<<17);mask++){int n=__builtin_popcount((unsigned)mask);if(n>13)continue;array<int,14> c{};c[0]=1;int k=0;
  for(int b=0;b<p;b++)if(mask>>b&1){for(int j=++k;j>=1;j--)c[j]=mod(c[j]-b*c[j-1]);}
  int u=roots[n];for(int j=1;j<=n;j++){int z=c[j];if(trie[u].next[z]<0){trie[u].next[z]=trie.size();trie.emplace_back();}u=trie[u].next[z];}
 }
}
vector<array<int,5>> rowsets(){vector<array<int,5>> ans;vector<char> seen(1<<p);for(int m=0;m<(1<<p);m++)if(__builtin_popcount((unsigned)m)==5&&!seen[m]){array<int,5>a{};int k=0;for(int x=0;x<p;x++)if(m>>x&1)a[k++]=x;ans.push_back(a);for(int s=1;s<p;s++)for(int t=0;t<p;t++){int b=0;for(int x:a)b|=1<<mod(s*x+t);seen[b]=1;}}return ans;}
struct Level{int j,lo,hi,h;vector<int> active,piv,free;vector<vector<int>> E;};
struct Solver{
 array<int,5>A;array<int,6>n;int e,nmax;array<array<int,J>,6>c{};array<int,6>ptr{};vector<Level>L;long long nodes=0,leaves=0;
 Solver(array<int,5>a,array<int,6>b,int e):A(a),n(b),e(e){nmax=*max_element(n.begin(),n.end());for(int i=0;i<6;i++){c[i][0]=1;ptr[i]=roots[n[i]];}
  for(int j=1;j<=nmax;j++){
   Level l{};l.j=j;l.lo=max(0,14-j);l.hi=min(16,30-j);l.h=l.hi-l.lo+1;for(int i=0;i<6;i++)if(n[i]>=j)l.active.push_back(i);int w=l.active.size(),h=l.h;l.E.assign(h,vector<int>(w+h));
   for(int a=0;a<w;a++){int i=l.active[a];Poly f{};f[0]=1;for(int k=0;k<5;k++)f=mult(f,power[A[k]][n[k]-(i==k?j:0)]);for(int r=0;r<h;r++)l.E[r][a]=f[l.lo+r];}
   for(int r=0;r<h;r++)l.E[r][w+r]=1;int row=0;
   for(int a=0;a<w;a++){int k=row;while(k<h&&!l.E[k][a])++k;if(k==h){l.free.push_back(a);continue;}swap(l.E[k],l.E[row]);int v=inv(l.E[row][a]);for(int &x:l.E[row])x=x*v%p;for(k=0;k<h;k++)if(k!=row&&l.E[k][a]){int z=l.E[k][a];for(int b=0;b<w+h;b++)l.E[k][b]=mod(l.E[k][b]-z*l.E[row][b]);}l.piv.push_back(a);++row;}
   L.push_back(move(l));
  }
 }
 Poly residual(int j){
  Series f{};f[0][0]=1;
  for(int i=0;i<6;i++){
   Series g{};
   for(int k=0;k<j&&k<=n[i];k++)if(c[i][k]){Poly a{};if(i==5)a[0]=1;else a=power[A[i]][n[i]-k];for(int u=0;u<=j-k;u++)for(int v=0;v<V;v++)if(f[u][v])for(int b=0;b<V-v;b++)if(a[b])g[u+k][v+b]=(g[u+k][v+b]+f[u][v]*a[b]*c[i][k])%p;}
   f=g;
  }
  return f[j];
 }
 void terminal(){vector<pair<int,int>>B;int bad=0;for(int i=0;i<6;i++){int cnt=0;for(int z=0;z<p;z++){int a=1;for(int j=1;j<=n[i];j++)a=mod(a*z+c[i][j]);if(!a){++cnt;if(i<5)B.emplace_back(A[i],z);else bad|=1<<z;}}assert(cnt==n[i]);}
  for(int s=0;s<p;s++)if(!(bad>>s&1)){int mask=0;for(auto [x,y]:B)mask|=1<<mod(y-s*x);if(mask!=(1<<p)-1)return;}
  ++leaves;cout<<"B "<<e<<' '<<bad;for(auto [x,y]:B)cout<<' '<<x*p+y;cout<<'\n';
 }
 void dfs(int j){++nodes;if(j>nmax){terminal();return;}const auto&l=L[j-1];int w=l.active.size(),h=l.h;Poly f=residual(j);vector<int>rhs(h),val(w),options(w);
  for(int r=0;r<h;r++){int z=0;for(int k=0;k<h;k++)z-=l.E[r][w+k]*f[l.lo+k];rhs[r]=mod(z);}for(int r=l.piv.size();r<h;r++)if(rhs[r])return;
  for(int k=0;k<w;k++){int i=l.active[k];for(int z=0;z<p;z++)if(trie[ptr[i]].next[z]>=0&&(j!=1||(i!=0&&i!=5)||z==0))options[k]|=1<<z;if(!options[k])return;}
  function<void(int)>rec=[&](int r){if(r==(int)l.free.size()){
    for(int a=0;a<(int)l.piv.size();a++){int z=rhs[a];for(int b:l.free)z-=l.E[a][b]*val[b];int k=l.piv[a];val[k]=mod(z);if(!(options[k]>>val[k]&1))return;}
    auto old=ptr;for(int k=0;k<w;k++){int i=l.active[k];c[i][j]=val[k];ptr[i]=trie[ptr[i]].next[val[k]];assert(ptr[i]>=0);}dfs(j+1);ptr=old;return;}
   int k=l.free[r];for(int z=0;z<p;z++)if(options[k]>>z&1){val[k]=z;rec(r+1);}};rec(0);
 }
};
int main(int argc,char**argv){for(int a=0;a<p;a++){power[a][0][0]=1;Poly b{};b[0]=mod(-a);b[1]=1;for(int n=1;n<=13;n++)power[a][n]=mult(power[a][n-1],b);}buildtrie();cerr<<"trie nodes "<<trie.size()<<'\n';auto As=rowsets();assert(As.size()==25);
 for(int e:{4,5,8,10}){if(argc>1&&stoi(argv[1])!=e)continue;int raw=0,normalized=0;long long leaves=0,nodes=0;
  for(auto A:As){vector<array<int,5>> stab;for(int s=1;s<p;s++)for(int t=0;t<p;t++){array<int,5> perm{};bool ok=true;for(int i=0;i<5;i++){int a=mod(s*A[i]+t);auto it=find(A.begin(),A.end(),a);if(it==A.end()){ok=false;break;}perm[i]=it-A.begin();}if(ok)stab.push_back(perm);}
   array<int,6>n{};n[5]=13-e;
   function<void(int,int,Poly)> rec=[&](int i,int rem,Poly f){if(i==5){if(rem)return;for(int k=e+1;k<=e+3;k++)if(f[17+e-k])return;++raw;for(auto perm:stab){auto m=n;for(int k=0;k<5;k++)m[perm[k]]=n[k];if(m<n)return;}++normalized;Solver S(A,n,e);S.dfs(1);leaves+=S.leaves;nodes+=S.nodes;cerr<<"profile "<<e<<' '<<normalized<<" nodes "<<S.nodes<<" leaves "<<S.leaves<<'\n';return;}
    for(int k=max(1,rem-13*(4-i));k<=min(13,rem-(4-i));k++){n[i]=k;rec(i+1,rem-k,mult(f,power[A[i]][k]));}};Poly f{};f[0]=1;rec(0,17+e,f);
  }
  cerr<<"FINAL "<<e<<" raw "<<raw<<" normalized "<<normalized<<" leaves "<<leaves<<" nodes "<<nodes<<'\n';cout.flush();
 }
}
