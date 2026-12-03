// Exact threshold-poset reconstruction and decorated-chain count diagnostics.
// g++ -O3 -std=c++17 terminal_poset_agent25.cpp -o /tmp/terminal_poset
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Tab=vector<vector<int>>; using Key=vector<int>; using U=__uint128_t;
const int MAX=16; int n,A[MAX][MAX]; vector<pair<int,int>> cells;
uint64_t total,high,rone,quotients,action_count,long_count,short_count,threshold_nodes,decorated_count,terminal_count;
struct Info {int k,r; vector<int> p;};
Key key(const Tab&t){Key z;for(int i=1;i<(int)t.size();i++)for(int j=i;j<(int)t.size();j++)z.push_back(t[i][j]);return z;}
Info info(const Tab&t){int N=t.size()-1;Info ans{0,0,{}};for(int x=1;x<=N;x++){vector<int> p{x};while(t[p.back()][x]>p.back())p.push_back(t[p.back()][x]);assert(t[p.back()][x]==p.back());if((int)p.size()>ans.k)ans={(int)p.size(),x,p};}return ans;}
int complexity(const Tab&t){int N=t.size()-1;vector<vector<vector<int>>> best(N+1,vector<vector<int>>(N+1,vector<int>(N+1,-1)));int K=1;for(int x=1;x<=N;x++)best[x][x][0]=1;for(int x=1;x<=N;x++)for(int u=0;u<=N;u++)for(int v=u+1;v<=N;v++)if(best[x][v][u]>=0){int q=best[x][v][u];K=max(K,q);for(int y=x;y<=N;y++){int V=t[v][y],U0=t[u][y];if(V>U0){assert(U0>u);best[y][V][U0]=max(best[y][V][U0],q+1);}}}return K;}
void valid(const Tab&t){int N=t.size()-1;for(int i=0;i<=N;i++)for(int j=0;j<=N;j++){assert(t[i][j]>=max(i,j)&&t[i][j]<=N&&t[i][j]==t[j][i]);if(!i)assert(t[i][j]==j);if(i)assert(t[i-1][j]<=t[i][j]);for(int k=0;k<=N;k++)assert(t[t[i][j]][k]==t[i][t[j][k]]);}}
struct Record{Tab q;set<Key> longKeys;};
map<pair<int,Key>,Record> records;
map<pair<int,int>,set<Key>> shortImages;
map<pair<int,int>,uint64_t> decor,terminal;
// Enumerate all monotone inflationary maps on [0,h], fixed at h.
vector<vector<int>> maps(int h){vector<vector<int>> res;vector<int>f(h+1);auto rec=[&](auto&&self,int i,int lo)->void{if(i>h){res.push_back(f);return;}for(int x=max(i,lo);x<=h;x++){f[i]=x;self(self,i+1,x);}};rec(rec,0,0);return res;}
struct Implications{
 int N,T,F;vector<vector<int>> g,rg;Implications(int n):N(n),T(n),F(n+1),g(n+2),rg(n+2){}
 void add(int x,int y){g[x].push_back(y);rg[y].push_back(x);}
 void eq(int x,int y){add(x,y);add(y,x);}
 bool force(vector<int>&a,int x,int val)const{if(a[x]>=0)return a[x]==val;a[x]=val;const auto&vs=val?g[x]:rg[x];for(int y:vs)if(!force(a,y,val))return false;return true;}
 template<class Callback>void enumerate(Callback cb)const{vector<int>a(N+2,-1);if(!force(a,T,1)||!force(a,F,0))return;auto rec=[&](auto&&self,const vector<int>&s)->void{int x=0;while(x<N&&s[x]>=0)x++;if(x==N){cb(s);return;}for(int v=0;v<=1;v++){auto t=s;if(force(t,x,v))self(self,t);}};rec(rec,a);}
};
void lifts(Record&rec,int h){
 const Tab&q=rec.q;int N=q.size()-1;Info in=info(q);int K=in.k,k=K+1,r=in.r,E=in.p.back();assert(N+h==n&&2*k>n+1&&K>=2);quotients++;if(r==1)rone++;
 vector<pair<int,int>> vars;Tab vid(N+1,vector<int>(N+1,-1));for(int x=1;x<E;x++)for(int y=x;y<E;y++)if(q[x][y]==E){vid[x][y]=vid[y][x]=vars.size();vars.push_back({x,y});}
 int V=vars.size(),c=vid[r][in.p[K-2]];assert(c>=0);vector<int>id(h+1),top(h+1,h);for(int t=0;t<=h;t++)id[t]=t;
 auto allMaps=maps(h);vector<vector<int>> f(r+1,top);f[0]=id; // f[r] is also the constant-top map
 set<Key> recovered;
 auto enumerate_actions=[&](auto&&self,int p)->void{
  if(p<r){for(auto&a:allMaps){bool ok=true;for(int i=0;i<=h;i++)if(a[i]<f[p-1][i])ok=false;if(ok){f[p]=a;self(self,p+1);}}return;}
  for(int x=1;x<r;x++)for(int y=x;y<r;y++)for(int i=0;i<=h;i++){int w=q[x][y];if(f[y][f[x][i]]!=f[min(w,r)][i]||f[x][f[y][i]]!=f[min(w,r)][i])return;}
  action_count++;
  for(int shortMode=0;shortMode<=1;shortMode++){
   Implications I(V*h);threshold_nodes+=V*h;
   auto lit=[&](int v,const vector<int>&map,int t){int i=0;while(i<=h&&map[i]<t)i++;if(i==0)return I.T;if(i>h)return I.F;assert(v>=0);return v*h+i-1;};
   for(int v=0;v<V;v++)for(int t=2;t<=h;t++)I.add(v*h+t-1,v*h+t-2);
   for(int v=0;v<V;v++)for(int w=0;w<V;w++)if(vars[v].first<=vars[w].first&&vars[v].second<=vars[w].second)for(int t=1;t<=h;t++)I.add(v*h+t-1,w*h+t-1);
   for(int v=0;v<V;v++){auto [x,y]=vars[v];if(x<r)for(int t=f[x][0]+1;t<=h;t++)I.add(v*h+t-1,I.F);if(y<r)for(int t=f[y][0]+1;t<=h;t++)I.add(v*h+t-1,I.F);}
   for(int t=1;t<=h;t++)if(shortMode)I.add(I.T,c*h+t-1);else I.add(c*h+t-1,I.F);
   // Associativity for triples outside the split interval with quotient total E.
   auto expr=[&](int x,int y,int z,int t){int w=q[x][y];if(w==E)return lit(vid[x][y],f[min(z,r)],t);assert(w<E&&vid[w][z]>=0);return lit(vid[w][z],id,t);};
   for(int x=1;x<E;x++)for(int y=x;y<E;y++)for(int z=y;z<E;z++)if(q[q[x][y]][z]==E)for(int t=1;t<=h;t++){int a=expr(x,y,z,t),b=expr(x,z,y,t),c0=expr(y,z,x,t);I.eq(a,b);I.eq(a,c0);}
   // Low generators must stabilize strictly earlier than r.
   for(int x=1;x<r;x++){vector<int>p{x};while(q[p.back()][x]>p.back())p.push_back(q[p.back()][x]);assert((int)p.size()<K);if(p.back()!=E)continue;int t=p.size(),steps=(shortMode?K-1:k-1)-t;assert(t>=2&&steps>=0);vector<int>g=id;for(int s=0;s<steps;s++)for(int i=0;i<=h;i++)g[i]=f[x][g[i]];I.add(I.T,lit(vid[x][p[t-2]],g,h));}
   I.enumerate([&](const vector<int>&a){vector<int>value(V);for(int v=0;v<V;v++)for(int t=1;t<=h;t++)value[v]+=a[v*h+t-1];auto pi=[&](int x){return x<E?x:x<=E+h?E:x-h;};auto un=[&](int x){assert(x!=E);return x<E?x:x+h;};Tab M(n+1,vector<int>(n+1));for(int x=0;x<=n;x++)for(int y=x;y<=n;y++){int z;if(!x)z=y;else{int u=pi(x),v=pi(y),w=q[u][v];if(w!=E)z=un(w);else if(u==E&&v==E)z=E+h;else if(v==E)z=E+f[min(u,r)][y-E];else {assert(u<E&&v<E&&vid[u][v]>=0);z=E+value[vid[u][v]];}}M[x][y]=M[y][x]=z;}
    valid(M);Info z=info(M);assert(z.r==r&&z.k==(shortMode?K:k));assert(complexity(M)==z.k);Key mk=key(M);if(shortMode){assert((shortImages[{K,h}].insert(mk).second));short_count++;}else{assert(rec.longKeys.count(mk));assert(recovered.insert(mk).second);long_count++;}
   });
  }
 };enumerate_actions(enumerate_actions,1);assert(recovered==rec.longKeys);
}
void classify_decor(const Tab&t){int r=1;while(r<=n&&t[r][r]==r)r++;if(r>n)return;vector<int>p{r};while(t[r][p.back()]>p.back())p.push_back(t[r][p.back()]);int k=p.size(),b=r-1;if(k<3||p.back()!=n)return;for(int x=1;x<r;x++)if(t[x][r]!=r)return;vector<int>ix(n+1,-1);for(int i=0;i<k;i++)ix[p[i]]=i+1;for(int x=r;x<=n;x++)for(int y=x;y<=n;y++)if(ix[t[x][y]]<0)return;
 assert(complexity(t)==k&&info(t).r==r&&info(t).k==k);vector<int>w(n+1),side(n+1);w[n]=k;for(int x=r;x<n;x++){w[x]=ix[t[r][x]]-1;assert(w[x]>=1&&w[x]<k);side[x]=(x>p[w[x]-1])-(x<p[w[x]-1]);assert(ix[x]<0||side[x]==0);}
 for(int x=r;x<n;x++)for(int y=x;y<n;y++){int s=w[x]+w[y],z=ix[t[x][y]];if(s==k-1&&side[x]==1&&side[y]==1)assert(z==k-1||z==k);else if(s==k&&side[x]==-1&&side[y]==-1)assert(z==k-1||z==k);else assert(z==min(k,s));}
 for(int x=r;x<=n;x++)for(int i=1;i<r;i++){int z=t[i][x];assert(z>=x);if(x==n)assert(z==n);else if(z!=n){assert(w[z]==w[x]);assert((side[x]==-1&&side[z]<=0)||(side[x]==0&&z==x)||(side[x]==1&&side[z]==1));}else assert(w[x]>=k-1);for(int y=r;y<=n;y++)assert(t[z][y]==t[x][y]);}
 decor[{k,b}]++;decorated_count++;
}
void classify_terminal(const Tab&t){vector<int>p{1};while(t[1][p.back()]>p.back())p.push_back(t[1][p.back()]);int k=p.size();if(k<3||p.back()!=n)return;int a=p[k-2],m=n-a-1;vector<int>ix(n+1,-1);for(int i=0;i<k;i++)ix[p[i]]=i+1;for(int x=1;x<=n;x++)for(int y=x;y<=n;y++)if(ix[t[x][y]]<0&&t[x][y]<a)return;assert(complexity(t)==k);terminal[{k,m}]++;terminal_count++;
 if(k==3){for(int x=1;x<=n;x++)for(int y=x;y<=n;y++){assert(t[x][y]>=a);if(y>=a)assert(t[x][y]==n);}return;}
 int G0=p[k-3];vector<int>w(n+1),side(n+1);for(int x=1;x<=G0;x++){assert(ix[t[1][x]]>=2);w[x]=ix[t[1][x]]-1;side[x]=(x>p[w[x]-1])-(x<p[w[x]-1]);}
 for(int x=1;x<=n;x++)for(int y=x;y<=n;y++){int z=t[x][y];if(y>=a)assert(z==n);else if(y>G0){if(x<=G0&&w[x]==1)assert(z>=a);else assert(z==n);}else{int s=w[x]+w[y];if(s==k-1&&side[x]==1&&side[y]==1)assert(z>=a);else if(s==k&&side[x]==-1&&side[y]==-1)assert(z>=a);else assert(z==p[min(k,s)-1]);}}
}
void test(const Tab&M){classify_decor(M);classify_terminal(M);Info p=info(M);int k=p.k;if(k<3||2*k<=n+1)return;assert(complexity(M)==k);high++;int a=p.p[k-2],e=p.p[k-1],h=e-a;
 auto pi=[&](int x){return x<a?x:x<=e?a:x-h;};auto un=[&](int x){return x<a?x:x==a?e:x+h;};Tab q(n-h+1,vector<int>(n-h+1));for(int x=0;x<(int)q.size();x++)for(int y=0;y<(int)q.size();y++)q[x][y]=pi(M[un(x)][un(y)]);auto&rec=records[{h,key(q)}];if(rec.longKeys.empty())rec.q=q;assert(rec.longKeys.insert(key(M)).second);
}
bool rowok(int r){for(int i=1;i<=r;i++)for(int j=max(i,r);j<n;j++)for(int k=j;k<n;k++){int x=A[A[i][j]][k];if(x!=A[A[i][k]][j])return false;if(j==r&&x!=A[A[j][k]][i])return false;}return true;}
void gen(int at){if(at==(int)cells.size()){Tab t(n+1,vector<int>(n+1));for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)t[i][j]=n-A[n-i][n-j];total++;test(t);return;}auto [i,j]=cells[at];int lo=max(A[i-1][j],A[i][j-1]);for(int z=lo;z<=i;z++){A[i][j]=A[j][i]=z;if(j!=n-1||rowok(i))gen(at+1);}}
U choose(int a,int b){if(b<0||b>a)return 0;b=min(b,a-b);U z=1;for(int i=1;i<=b;i++)z=z*(a-b+i)/i;return z;}U powi(int a,int b){U z=1;while(b--)z*=a;return z;}
U formula(int n,int k,int b){int D=n-k-b,a=b+1;if(D<0||k<3)return 0;U z=0;for(int s=0;s<=D;s++){U hs=s==0?1:powi(a,s-1)*(a+s);z+=hs*powi(a+1,D-s)*choose(k+D-s-3,D-s);}return z;}
using Big=boost::multiprecision::cpp_int;
Big pp(int p,int q,int H,bool sym=false){Big a=1,b=1;for(int i=1;i<=p;i++)for(int j=sym?i:1;j<=q;j++){a*=i+j+H-1;b*=i+j-1;}assert(a%b==0);return a/b;}
vector<Big> mul(const vector<Big>&a,const vector<Big>&b,int D){vector<Big>z(D+1);for(int i=0;i<=D;i++)for(int j=0;j<=D-i;j++)z[i+j]+=a[i]*b[j];return z;}
Big term_formula(int n,int k,int m){int D=n-k-m,H=m+1;if(D<0||k<3)return 0;if(k==3)return pp(D+1,D+1,H,true)-pp(D+1,D+1,H-1,true);vector<Big>R(D+1),S(D+1),B(D+1);for(int t=0;t<=D;t++){S[t]=pp(t,t,H,true);for(int p=0;p<=t;p++){R[t]+=pp(p,t-p,H);B[t]+=pp(p,t-p+1,H);}}auto V=mul(S,B,D);for(int i=0;i<k-4;i++)V=mul(V,R,D);return V[D];}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):10;assert(N<=12);for(n=1;n<=N;n++){total=high=rone=quotients=action_count=long_count=short_count=threshold_nodes=decorated_count=terminal_count=0;records.clear();shortImages.clear();decor.clear();terminal.clear();cells.clear();for(auto&row:A)fill(begin(row),end(row),0);for(int i=0;i<=n;i++)A[n][i]=A[i][n]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.push_back({i,j});gen(0);for(auto&[p,rec]:records)lifts(rec,p.first);assert(high==long_count);int comparisons=0;for(int k=3;k<=n;k++)for(int b=0;b<=n-k;b++){assert(((U)decor[{k,b}]==formula(n,k,b)));assert((Big(terminal[{k,b}])==term_formula(n,k,b)));comparisons++;if(k>=4&&2*k>n+1)assert(formula(n,k-1,b)>formula(n,k,b));}for(int k=4;k<=n;k++)if(2*k>n+1){Big x=0,y=0;for(int m=0;m<=n-k;m++){x+=term_formula(n,k,m);y+=term_formula(n,k-1,m);}y+=term_formula(n,k-1,n-k+1);assert(y>x);}cout<<"n="<<n<<" monoids="<<total<<" high="<<high<<" quotient_classes="<<quotients<<" r1_quotients="<<rone<<" action_families="<<action_count<<" threshold_nodes="<<threshold_nodes<<" long="<<long_count<<" short="<<short_count<<" decorated="<<decorated_count<<" terminal="<<terminal_count<<" formula_comparisons="<<comparisons<<" PASS\n"<<flush;}}
