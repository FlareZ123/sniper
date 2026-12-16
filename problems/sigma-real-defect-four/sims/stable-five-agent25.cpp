// Exhaustive connected triangular rank <= 5, max degree <= 5 augmentation.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;using G=vector<int>;using P=array<int,6>;
int pc(int x){return __builtin_popcount((unsigned)x);}int low(int x){return __builtin_ctz((unsigned)x);}
U code(const G&g,const vector<int>&p){U z=0;for(int i=1;i<(int)p.size();++i)for(int j=0;j<i;++j)z=2*z+((g[p[i]]>>p[j])&1);return z;}
G decode(U z,int n){G g(n);for(int i=n-1;i>=1;--i)for(int j=i-1;j>=0;--j){if(z&1){g[i]|=1<<j;g[j]|=1<<i;}z>>=1;}assert(z==0);return g;}
struct Can{
 const G&g;int n;U best=~U(0);Can(const G&g):g(g),n(g.size()){}
 void rec(vector<int> cells){
  for(;;){vector<int> next;bool changed=false;
   for(int C:cells){vector<pair<U,int>> a;for(int v=C;v;v&=v-1){int i=low(v);U key=0;for(int D:cells)key=(key<<3)|pc(g[i]&D);a.emplace_back(key,1<<i);}sort(a.begin(),a.end());int m=0;U k=~U(0);for(auto [key,b]:a){if(m&&key!=k){next.push_back(m);m=0;changed=true;}m|=b;k=key;}if(m)next.push_back(m);}
   cells.swap(next);if(!changed)break;
  }
  if((int)cells.size()==n){vector<int>p;for(int c:cells)p.push_back(low(c));best=min(best,code(g,p));return;}
  int t=-1;for(int i=0;i<(int)cells.size();++i)if(pc(cells[i])>1&&(t<0||pc(cells[i])<pc(cells[t])))t=i;
  int C=cells[t];vector<int> reps;
  for(int m=C;m;m&=m-1){int v=low(m);bool twin=false;for(int u:reps)if(((g[v]^g[u])&~((1<<u)|(1<<v)))==0){twin=true;break;}if(twin)continue;reps.push_back(v);vector<int> child=cells;child[t]=1<<v;child.insert(child.begin()+t+1,C^(1<<v));rec(move(child));}
 }
 U run(){vector<int>cells;for(int d=0;d<=5;++d){int c=0;for(int i=0;i<n;++i)if(pc(g[i])==d)c|=1<<i;if(c)cells.push_back(c);}rec(move(cells));return best;}
};
struct Rank{
 const G&g;int n,f;vector<unsigned char>cl,r;vector<int>cliques;Rank(const G&g):g(g),n(g.size()),f((1<<n)-1),cl(1<<n),r(1<<n){cl[0]=1;cliques.push_back(0);for(int m=1;m<=f;++m){int i=low(m),s=m^(1<<i);cl[m]=cl[s]&&!(s&~g[i]);if(cl[m])cliques.push_back(m);int N=s&g[i],v=0;for(int t=N;;t=(t-1)&N){if(cl[t])v=max(v,pc(t)+r[s^t]);if(!t)break;}r[m]=v;}}
 vector<P> polys(){vector<P> p(f+1);p[0][0]=1;for(int m=1;m<=f;++m){int i=low(m),s=m^(1<<i),N=s&g[i];for(int t=N;;t=(t-1)&N){if(cl[t]){int k=pc(t);for(int j=0;j+k<=5;++j)p[m][j+k]+=p[s^t][j];}if(!t)break;}}return p;}
};
G add(G g,int N){int n=g.size();for(int i=0;i<n;++i)if(N>>i&1)g[i]|=1<<n;g.push_back(N);return g;}
void upward(vector<unsigned char>&bad,int n){for(int i=0;i<n;++i)for(int N=0;N<(1<<n);++N)if(N>>i&1)bad[N]|=bad[N^(1<<i)];}
map<P,pair<int,U>> stablePolys;uint64_t totalStable=0;
void emit(P p,int n,U z){assert(p[0]==1&&p[5]>0);stablePolys.emplace(p,make_pair(n,z));}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):11;assert(maxn>=3&&maxn<=11);vector<U>gs={7};auto start=chrono::steady_clock::now();for(int n=3;n<=maxn;++n){int f=(1<<n)-1;uint64_t st=0;unordered_set<U> next;uint64_t checked=0;for(U z:gs){G g=decode(z,n);Rank r(g);assert(r.r[f]<=5);bool stable=r.r[f]==5;for(int i=0;i<n;++i)if(r.r[f^(1<<i)]!=5)stable=false;if(stable){++st;emit(r.polys()[f],n,z);}if(n==maxn)continue;int forbidden=0,leaves=0;for(int i=0;i<n;++i){if(pc(g[i])==5)forbidden|=1<<i;if(pc(g[i])==1)leaves|=1<<i;}int allowed=f^forbidden;vector<unsigned char>bad(f+1);for(int t:r.cliques)if(pc(t)+r.r[f^t]>5)bad[t]=1;upward(bad,n);
 bool last=n+1==maxn;vector<unsigned char>good(f+1,1);if(last){if(r.r[f]!=5)continue;for(int i=0;i<n;++i)if(r.r[f^(1<<i)]<5){vector<unsigned char>yes(f+1);for(int t:r.cliques)if(!(t>>i&1)&&pc(t)+r.r[f^(1<<i)^t]>=5)yes[t]=1;upward(yes,n);for(int N=0;N<=f;++N)good[N]&=yes[N];}}
 vector<P> p;if(last)p=r.polys();
 for(int N=allowed;N;N=(N-1)&allowed){if(pc(N)>5||bad[N])continue;if(last){if(pc(N)<2||(leaves&~N)||!good[N])continue;++checked;P v{};for(int S=N;;S=(S-1)&N){if(r.cl[S]){int k=pc(S);for(int j=0;j+k<=5;++j)v[j+k]+=p[f^S][j];}if(!S)break;}if(!stablePolys.count(v)){G h=add(g,N);vector<int>p(n+1);for(int i=0;i<=n;++i)p[i]=i;emit(v,n+1,code(h,p));}}
 else {G h=add(g,N);next.insert(Can(h).run());}}
 }
 totalStable+=st;cerr<<"n="<<n<<" connected triangular classes="<<gs.size()<<" stable="<<st<<" cumulative polynomials="<<stablePolys.size()<<" last-extension candidates="<<checked<<" next="<<next.size()<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(n==maxn-1){cerr<<"Final stable polynomial enumeration deduplicated by coefficients; labelled augmentations (not classes)="<<checked<<"\n";break;}
 gs.assign(next.begin(),next.end());sort(gs.begin(),gs.end());}
 for(auto&[p,w]:stablePolys){for(int c:p)cout<<c<<' ';cout<<w.first<<' '<<w.second<<'\n';}
}
