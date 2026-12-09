// Standalone C++17 exact diagnostics for terminal-interval shortening/inflation.
// Enumerates all ordered distance monoids through N positive ranks.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Tab=vector<vector<int>>;
using Key=vector<int>;
using U=__uint128_t;
const int MAX=16;
int n,a[MAX][MAX];
vector<pair<int,int>> cells;
uint64_t total,high,quotients,decoded,clean,inflate_count,multi_count,collisions,prefix_count;
struct Info {int k,r; vector<int> p;};
Key key(const Tab&t){Key z;for(int i=1;i<(int)t.size();i++)for(int j=i;j<(int)t.size();j++)z.push_back(t[i][j]);return z;}
Info info(const Tab&t){int N=t.size()-1;Info ans{0,0,{}};for(int x=1;x<=N;x++){vector<int> p{x};while(t[p.back()][x]>p.back())p.push_back(t[p.back()][x]);assert(t[p.back()][x]==p.back());if((int)p.size()>ans.k)ans={(int)p.size(),x,p};}return ans;}
// DP over sorted essential words: track full and least-deleted sums.
int complexity(const Tab&t){int N=t.size()-1;vector<vector<vector<int>>> best(N+1,vector<vector<int>>(N+1,vector<int>(N+1,-1)));int K=1;for(int x=1;x<=N;x++)best[x][x][0]=1;for(int x=1;x<=N;x++)for(int u=0;u<=N;u++)for(int v=u+1;v<=N;v++)if(best[x][v][u]>=0){int q=best[x][v][u];K=max(K,q);for(int y=x;y<=N;y++){int V=t[v][y],U0=t[u][y];if(V>U0){assert(U0>u);best[y][V][U0]=max(best[y][V][U0],q+1);}}}return K;}
void valid(const Tab&t){int N=t.size()-1;for(int i=0;i<=N;i++)for(int j=0;j<=N;j++){assert(t[i][j]>=max(i,j)&&t[i][j]<=N&&t[i][j]==t[j][i]);if(!i)assert(t[i][j]==j);if(i)assert(t[i-1][j]<=t[i][j]);for(int k=0;k<=N;k++)assert(t[t[i][j]][k]==t[i][t[j][k]]);}}
Tab erase_rank(const Tab&t,int c){int N=t.size()-1;vector<int>v;for(int i=0;i<=N;i++)if(i!=c)v.push_back(i);Tab q(N,vector<int>(N));for(int i=0;i<N;i++)for(int j=0;j<N;j++){int z=t[v[i]][v[j]];assert(z!=c);q[i][j]=z-(z>c);}return q;}
Tab erase_set(const Tab&t,const vector<int>&D){int N=t.size()-1;vector<int>v,idx(N+1,-1);for(int x=0;x<=N;x++)if(!binary_search(D.begin(),D.end(),x)){idx[x]=v.size();v.push_back(x);}Tab q(v.size(),vector<int>(v.size()));for(int i=0;i<(int)v.size();i++)for(int j=0;j<(int)v.size();j++){int z=t[v[i]][v[j]];assert(idx[z]>=0);q[i][j]=idx[z];}return q;}
// clone of x immediately before (upper=false) or after (upper=true) x.
Tab clone_rank(const Tab&q,int x,bool upper){int N=q.size()-1,c=x+upper;auto old=[&](int y){return y+(y>=c);};auto pi=[&](int y){return y==c?x:y-(y>c);};Tab t(N+2,vector<int>(N+2));for(int i=0;i<=N+1;i++)for(int j=0;j<=N+1;j++){if(!i)t[i][j]=j;else if(!j)t[i][j]=i;else{int z=q[pi(i)][pi(j)];t[i][j]=upper&&(i==c||j==c)&&z==x?c:old(z);}}return t;}
Tab ordinal_single(const Tab&q,bool before){int N=q.size()-1;Tab t(N+2,vector<int>(N+2));for(int i=0;i<=N+1;i++)for(int j=0;j<=N+1;j++){if(!i||!j)t[i][j]=i+j;else if(before){t[i][j]=min(i,j)==1?max(i,j):1+q[i-1][j-1];}else t[i][j]=max(i,j)==N+1?N+1:q[i][j];}return t;}
U choose(int a,int b){if(b<0||b>a)return 0;b=min(b,a-b);U z=1;for(int i=1;i<=b;i++)z=z*(a-b+i)/i;return z;}
U power(U a,int b){U z=1;while(b--)z*=a;return z;}
U polycoef(int k,int j){U z=0;for(int i=0;i<=3;i++)z+=choose(3,i)*choose(k-3,j-i)*power(2,max(0,j-i));return z;}
vector<int> eligible(const Tab&t){Info p=info(t);int N=t.size()-1;vector<int> v;if(p.r>1)v.push_back(1);if(p.p.back()<N)v.push_back(N);for(int i=0;i<p.k-1;i++){int a=p.p[i],b=p.p[i+1];if(a+1==b)continue;if(i<p.k-2&&t[p.r][a+1]==b)v.push_back(a+1);if(t[p.r][b-1]==p.p[min(i+2,p.k-1)])v.push_back(b-1);}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
int first_cut(const Tab&t){int N=t.size()-1;for(int z=1;z<N;z++){bool ok=true;for(int i=1;i<=z;i++){for(int j=1;j<=z;j++)if(t[i][j]>z)ok=false;for(int j=z+1;j<=N;j++)if(t[i][j]!=j)ok=false;}if(ok)return z;}return N;}
Tab ordinal_sum(const Tab&p,const Tab&q){int j=p.size()-1,N=q.size()-1;Tab t(j+N+1,vector<int>(j+N+1));for(int a=0;a<=j+N;a++)for(int b=0;b<=j+N;b++){if(!a||!b)t[a][b]=a+b;else if(a<=j&&b<=j)t[a][b]=p[a][b];else if(a>j&&b>j)t[a][b]=j+q[a-j][b-j];else t[a][b]=max(a,b);}return t;}
map<int,vector<Tab>> indecomp;
set<Key> prefix_seen;
struct Record{uint64_t count=0;U bound=0;Tab q;};
map<pair<int,Key>,Record> records;
map<int,map<Key,set<Key>>> target_preimages; // fixed removed size; actual Q preimages
// In all k-1 canonical-chain regions, insert at most one element, with two options for nonterminal gaps.
void inflations(const Tab&Q,int k,int j,const Key&qkey){Info z=info(Q);assert(z.k==k-1);set<Key> seen;vector<pair<int,int>> picks;
 auto rec=[&](auto&&self,int region,int left,const Tab&t,const vector<int>&D)->void{
  if(!left){valid(t);assert(complexity(t)==k-1&&info(t).k==k-1);assert(key(erase_set(t,D))==qkey);auto tt=info(t);auto elig=eligible(t);assert(elig.size()<=eligible(Q).size()+D.size());for(int c:D){assert(find(tt.p.begin(),tt.p.end(),c)==tt.p.end());assert(binary_search(elig.begin(),elig.end(),c));}Key K=key(t);assert(seen.insert(K).second);target_preimages[j][K].insert(qkey);multi_count++;return;}
  if(region>=k||k-region<left)return;
  self(self,region+1,left,t,D);
  Info tt=info(t);int C=0;auto add=[&](const Tab&v,int c){vector<int>E;for(int x:D)E.push_back(x+(x>=c));E.push_back(c);sort(E.begin(),E.end());self(self,region+1,left-1,v,E);};
  if(region==0)add(ordinal_single(t,true),1);
  else if(region==k-1)add(ordinal_single(t,false),t.size());
  else { // region i lies between anchor i and i+1, 1<=i<=k-2
   int i=region;add(clone_rank(t,tt.p[i],false),tt.p[i]);
   if(i<=k-3)add(clone_rank(t,tt.p[i-1],true),tt.p[i-1]+1);
  }
 };rec(rec,0,j,Q,{});assert((U)seen.size()==polycoef(k,j));inflate_count+=seen.size();}
void test(const Tab&M){int k=complexity(M);if(2*k<=n+1||k<3)return;Info p=info(M);assert(p.k==k);high++;int r=p.r,A=p.p[k-2],E=p.p[k-1],m=E-A-1,j=m+1,d=n-k;
 auto pi=[&](int x){return x<A?x:x<=E?A:x-j;};auto lift=[&](int x){return x<A?x:x==A?E:x+j;};Tab Q(n-j+1,vector<int>(n-j+1));for(int x=0;x<(int)Q.size();x++)for(int y=0;y<(int)Q.size();y++)Q[x][y]=pi(M[lift(x)][lift(y)]);for(int x=0;x<=n;x++)for(int y=0;y<=n;y++)assert(pi(M[x][y])==Q[pi(x)][pi(y)]);valid(Q);Info q=info(Q);assert(complexity(Q)==k-1&&q.k==k-1&&q.r==pi(r));for(int i=0;i<k-1;i++)assert(q.p[i]==pi(p.p[i]));
 vector<int>isA(n+1),gap(n+1,-1),im(n+1),T(n+1,-1),bs(k-1),all(k-1);for(int x:p.p)isA[x]=1;isA[0]=1;for(int x=0;x<=n;x++)im[M[r][x]]=1;
 for(int x=1;x<A;x++)if(!isA[x]){int t=upper_bound(p.p.begin(),p.p.end(),x)-p.p.begin();gap[x]=t;all[t]++;if(!im[x])bs[t]++;}
 // Recover all T values, with explicit storage only for last surviving gap.
 for(int x=0;x<=n;x++){if(x>=A&&x<=E)T[x]=E;else if(isA[x])T[x]=M[r][x];else{int z=Q[pi(r)][pi(x)];if(z!=A)T[x]=lift(z);else if(gap[x]==k-2)T[x]=M[r][x];else {assert(x<A);T[x]=A;}}assert(T[x]==M[r][x]);}
 // Recover every operation cell using the quotient, T, and only the stated exceptional entries.
 auto iter=[&](int x,int c){while(c--)x=T[x];return x;};auto out=[&](int x,int y){if(!x||!y)return x+y;if(isA[x]){int i=find(p.p.begin(),p.p.end(),x)-p.p.begin()+1;return iter(y,i);}if(isA[y]){int i=find(p.p.begin(),p.p.end(),y)-p.p.begin()+1;return iter(x,i);}if(x>=A&&x<=E){if(y<r)return M[x][y];return iter(y,k);}if(y>=A&&y<=E){if(x<r)return M[x][y];return iter(x,k);}int z=Q[pi(x)][pi(y)];if(z!=A)return lift(z);assert(x<A&&y<A);if(gap[x]+gap[y]<=k-3)return A;if(gap[x]+gap[y]>=k)return E;if(im[x]||im[y]){if(!im[x])swap(x,y);int w=find(T.begin(),T.end(),x)-T.begin();assert(w<x);int zz=Q[pi(w)][pi(y)];return zz==A?E:T[lift(zz)];}return M[x][y];};
 for(int x=0;x<=n;x++)for(int y=0;y<=n;y++)assert(out(x,y)==M[x][y]),decoded++;
 U bound=choose(all[k-2]+m+1,all[k-2])*power(choose(all[0]+m+1,all[0]),m);for(int t=0;t<=k-2;t++)for(int u=t;u<=k-2;u++)if(t+u==k-2||t+u==k-1){U c=t==u?power(2,bs[t]):choose(bs[t]+bs[u],bs[t]);bound*=power(c,m+1);}assert(bound>=1);
 if(!m&&bound==1)clean++;Key qkey=key(Q);auto&rec=records[{j,qkey}];if(!rec.count){rec.bound=bound;rec.q=Q;}else assert(rec.bound==bound);rec.count++;assert((U)rec.count<=bound);
}
bool rowok(int r){for(int i=1;i<=r;i++)for(int j=max(i,r);j<n;j++)for(int k=j;k<n;k++){int x=a[a[i][j]][k];if(x!=a[a[i][k]][j])return false;if(j==r&&x!=a[a[j][k]][i])return false;}return true;}
void gen(int at){if(at==(int)cells.size()){Tab t(n+1,vector<int>(n+1));for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)t[i][j]=n-a[n-i][n-j];valid(t);total++;if(n<=6&&first_cut(t)==n)indecomp[n].push_back(t);test(t);return;}auto [i,j]=cells[at];int lo=max(a[i-1][j],a[i][j-1]);for(int z=lo;z<=i;z++){a[i][j]=a[j][i]=z;if(j!=n-1||rowok(i))gen(at+1);}}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):9;for(n=1;n<=N;n++){total=high=quotients=decoded=clean=inflate_count=multi_count=collisions=prefix_count=0;prefix_seen.clear();records.clear();target_preimages.clear();cells.clear();for(auto &row:a)fill(begin(row),end(row),0);for(int i=0;i<=n;i++)a[n][i]=a[i][n]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.push_back({i,j});gen(0);for(auto&[p,rec]:records){quotients++;int j=p.first,k=info(rec.q).k+1;assert(rec.count<=rec.bound);inflations(rec.q,k,j,p.second);for(auto&P:indecomp.at(j)){Tab t=ordinal_sum(P,rec.q);valid(t);assert(complexity(t)==k-1&&first_cut(t)==j);assert(prefix_seen.insert(key(t)).second);vector<int>D;for(int x=1;x<=j;x++)D.push_back(x);assert(key(erase_set(t,D))==p.second);prefix_count++;}}for(auto&[j,mp]:target_preimages)for(auto&[K,S]:mp){int k=0; // recover k from a representative quotient key's triangular length is not enough; targets can have different k
   // Reconstruct target table and count all possible deletion subsets outside its canonical chain.
   Tab t(n+1,vector<int>(n+1));int at=0;for(int i=0;i<=n;i++)t[0][i]=t[i][0]=i;for(int i=1;i<=n;i++)for(int h=i;h<=n;h++)t[i][h]=t[h][i]=K[at++];k=info(t).k;assert((U)S.size()<=choose(eligible(t).size(),j));assert((U)S.size()<=choose(n-k,j));collisions+=S.size();}
 cout<<"n="<<n<<" monoids="<<total<<" high="<<high<<" quotient_classes="<<quotients<<" reconstructed_cells="<<decoded<<" clean_m0_lifts="<<clean<<" inflations="<<inflate_count<<" checked_preimages="<<collisions<<" ordinal_prefixes="<<prefix_count<<" PASS\n";}}
