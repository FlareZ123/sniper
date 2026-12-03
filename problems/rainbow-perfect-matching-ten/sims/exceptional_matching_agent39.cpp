#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <queue>
#include <cassert>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=__uint128_t;
const int N=12,NE=66;int ei[N][N];array<pair<int,int>,NE>E;array<unsigned,NE>V;vector<vector<int>> CE,DE;vector<U>C,D;vector<array<int,N>>gens;
void rec(unsigned vs,U m,vector<int>&es,int d,vector<U>&out,vector<vector<int>>&oe){if(!vs){if(d!=(int)es.size())abort();out.push_back(m);oe.push_back(es);return;}int a=__builtin_ctz(vs);vs^=1u<<a;for(unsigned q=vs;q;q&=q-1){int b=__builtin_ctz(q),e=ei[a][b];es[d]=e;rec(vs^(1u<<b),m|((U)1<<e),es,d+1,out,oe);}}
void allmatch(int k,vector<U>&out,vector<vector<int>>&oe){vector<int>es(k);for(unsigned v=0;v<(1u<<N);v++)if(__builtin_popcount(v)==2*k)rec(v,0,es,0,out,oe);}
int dual(const int*w,U forbidden,int*y){int z=0;for(int a=0;a<N;a++)z+=6*y[a];for(int e=0;e<NE;e++)if(!(forbidden>>e&1)){auto[a,b]=E[e];z-=max(0,y[a]+y[b]-2*w[e]);}return z;}
int improve(const int*w,U forbidden,int*y){int z=dual(w,forbidden,y);for(int it=0;it<100;it++){bool ch=false;for(int a=0;a<N;a++){int ws[11],p=0;for(int b=0;b<N;b++)if(a!=b&&!(forbidden>>ei[a][b]&1))ws[p++]=2*w[ei[a][b]]-y[b];sort(ws,ws+p);int v=y[a];if(v<ws[5])v=ws[5];else if(p>6&&v>ws[6])v=ws[6];if(v!=y[a]){y[a]=v;ch=true;}}int zz=dual(w,forbidden,y);if(zz<z)abort();if(!ch||zz==z)return zz;z=zz;}return z;}


// Exact optimum in the bipartite directed double cover, with degree six
// at every copy and arc capacity one. Every feasible undirected six-regular
// graph induces a flow of value 72 and cost twice its weighted edge sum.
// A residual negative-cycle audit proves optimality of the integral flow.
int flowbound(const int*w,U forbidden){
 struct Arc{int to,rev,cap,cost;}; const int NN=26,S=24,T=25,INF=100000000;
 vector<Arc> A[NN];
 auto add=[&](int a,int b,int c,int d){int i=A[a].size(),j=A[b].size();A[a].push_back({b,j,c,d});A[b].push_back({a,i,0,-d});};
 for(int a=0;a<N;a++){add(S,a,6,0);add(N+a,T,6,0);}
 for(int e=0;e<NE;e++)if(!(forbidden>>e&1)){auto [a,b]=E[e];add(a,N+b,1,w[e]);add(b,N+a,1,w[e]);}
 int sent=0,value=0;
 while(sent<72){int d[NN],pv[NN],pe[NN];bool in[NN]={};fill(d,d+NN,INF);d[S]=0;queue<int>q;q.push(S);in[S]=true;
  while(!q.empty()){int u=q.front();q.pop();in[u]=false;for(int j=0;j<(int)A[u].size();j++){auto &a=A[u][j];if(a.cap&&d[a.to]>d[u]+a.cost){d[a.to]=d[u]+a.cost;pv[a.to]=u;pe[a.to]=j;if(!in[a.to]){in[a.to]=true;q.push(a.to);}}}}
  if(d[T]==INF)return INF;int amount=72-sent;for(int v=T;v!=S;v=pv[v])amount=min(amount,A[pv[v]][pe[v]].cap);
  for(int v=T;v!=S;v=pv[v]){auto &a=A[pv[v]][pe[v]];a.cap-=amount;A[v][a.rev].cap+=amount;}sent+=amount;value+=amount*d[T];
 }
 int d[NN]={};bool change=false;
 for(int k=0;k<NN;k++){change=false;for(int u=0;u<NN;u++)for(auto&a:A[u])if(a.cap&&d[a.to]>d[u]+a.cost){d[a.to]=d[u]+a.cost;change=true;}if(!change)break;}
 assert(!change);return value;
}
unsigned support(const vector<int>&a){unsigned s=0;for(int e:a)s|=V[e];return s;}
bool allowed333(const vector<int>&a,const vector<int>&b,const vector<int>&c){
 int deg[N]={};vector<int>adj[N];for(auto p:{&a,&b,&c})for(int e:*p){auto [u,v]=E[e];deg[u]++;deg[v]++;adj[u].push_back(v);adj[v].push_back(u);}
 for(int u=0;u<N;u++)if(deg[u]>2)return false;
 bool vis[N]={};vector<int>sizes;int cy=0;
 for(int u=0;u<N;u++)if(!vis[u]){vector<int>q={u};vis[u]=true;bool cycle=true;for(int i=0;i<(int)q.size();i++){int v=q[i];if(deg[v]!=2)cycle=false;for(int w:adj[v])if(!vis[w]){vis[w]=true;q.push_back(w);}}sizes.push_back(q.size());if(cycle&&q.size()==6)cy++;}
 sort(sizes.begin(),sizes.end());return !(cy==1&&sizes==vector<int>{2,2,2,6});
}

int main(int argc,char**argv){int n=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){ei[a][b]=ei[b][a]=n;E[n]={a,b};V[n++]=(1u<<a)|(1u<<b);}int k0=argc>1?atoi(argv[1]):5,k1=argc>2?atoi(argv[2]):5,k2=argc>3?atoi(argv[3]):5;allmatch(k1,C,CE);allmatch(k2,D,DE);U first=0;vector<int>f(k0);for(int i=0;i<k0;i++){f[i]=ei[2*i][2*i+1];first|=(U)1<<f[i];}for(int i=0;i<k0;i++){array<int,N>p;iota(p.begin(),p.end(),0);swap(p[2*i],p[2*i+1]);gens.push_back(p);}for(int i=0;i<k0-1;i++){array<int,N>p;iota(p.begin(),p.end(),0);swap(p[2*i],p[2*i+2]);swap(p[2*i+1],p[2*i+3]);gens.push_back(p);}for(int i=2*k0;i+1<N;i++){array<int,N>p;iota(p.begin(),p.end(),0);swap(p[i],p[i+1]);gens.push_back(p);}map<U,int>ix;set<int>todo;for(int i=0;i<(int)C.size();i++){ix[C[i]]=i;if(!(first&C[i]))todo.insert(i);}vector<int>reps;while(!todo.empty()){int r=*todo.begin();todo.erase(r);reps.push_back(r);vector<int>q={r};for(int k=0;k<(int)q.size();k++){int i=q[k];for(auto&p:gens){U m=0;for(int e:CE[i]){auto[a,b]=E[e];m|=(U)1<<ei[p[a]][p[b]];}int j=ix.at(m);auto it=todo.find(j);if(it!=todo.end()){todo.erase(it);q.push_back(j);}}}}
 printf("second reps %zu\n",reps.size());fflush(stdout);long long total=0,fail=0;int worst=100000;auto start=chrono::steady_clock::now();FILE*out=argc>4?fopen(argv[4],"w"):nullptr;long long simplefail=0,flowcalls=0,skipcover=0,skip333=0;
 for(int jj=0;jj<(int)reps.size();jj++){int j=reps[jj];U used=first|C[j];long long tested=0,bad=0;int low=100000;for(int k=0;k<(int)D.size();k++){if(used&D[k])continue;U forbidden=used|D[k];if((support(f)|support(CE[j])|support(DE[k]))!=(1u<<N)-1){skipcover++;continue;}if(k0==3&&k1==3&&k2==3&&!allowed333(f,CE[j],DE[k])){skip333++;continue;}int w[NE]={},T=0;
  for(int e:f)for(int g:CE[j])if(!(V[e]&V[g]))for(int h:DE[k])if(!((V[e]|V[g])&V[h])){unsigned s=V[e]|V[g]|V[h];T++;for(unsigned q=s;q;q&=q-1){int a=__builtin_ctz(q);for(unsigned r=q&(q-1);r;r&=r-1){int b=__builtin_ctz(r);w[ei[a][b]]++;}}}
  int lower=0,y[N];for(int a=0;a<N;a++){int ws[11],p=0;for(int b=0;b<N;b++)if(a!=b&&!(forbidden>>ei[a][b]&1))ws[p++]=w[ei[a][b]];if(p<6)abort();sort(ws,ws+p);lower+=accumulate(ws,ws+6,0);y[a]=ws[5];}int margin=lower-12*T;if(margin<=0){simplefail++;margin=improve(w,forbidden,y)-12*T;if(margin<=0){flowcalls++;margin=flowbound(w,forbidden)-12*T;}}low=min(low,margin);worst=min(worst,margin);tested++;if(margin<=0){bad++;if(out)fprintf(out,"%d %d %d %d\n",j,k,T,margin);if(fail+bad<=3){printf("FAIL j=%d k=%d T=%d margin=%d\n",j,k,T,margin);for(auto A:{f,CE[j],DE[k]}){for(int e:A)printf("(%d,%d) ",E[e].first,E[e].second);puts("");}}}}
 total+=tested;fail+=bad;printf("rep %d j=%d tested=%lld fail=%lld low=%d cumulative=%lld seconds=%.2f\n",jj,j,tested,bad,low,total,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}
 printf("TOTAL %lld SIMPLEFAIL %lld FLOWCALLS %lld FAIL %lld MIN %d SKIPCOVER %lld SKIP333 %lld\n",total,simplefail,flowcalls,fail,worst,skipcover,skip333);if(out)fclose(out);return fail!=0;
}
