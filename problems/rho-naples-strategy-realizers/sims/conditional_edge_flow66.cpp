#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <unordered_map>
#include <vector>
using namespace std; using ll=long long; using ull=unsigned long long;
struct Dinic {
 struct Edge {int to,rev;ll cap;};
 vector<vector<Edge>> g;vector<int> lv,it;
 Dinic(int n):g(n),lv(n),it(n){}
 void add(int v,int w,ll c){Edge a{w,(int)g[w].size(),c},b{v,(int)g[v].size(),0};g[v].push_back(a);g[w].push_back(b);}
 bool bfs(int s,int t){fill(lv.begin(),lv.end(),-1);queue<int>q;q.push(s);lv[s]=0;while(!q.empty()){int v=q.front();q.pop();for(auto&e:g[v])if(e.cap&&lv[e.to]<0){lv[e.to]=lv[v]+1;q.push(e.to);}}return lv[t]>=0;}
 ll dfs(int v,int t,ll f){if(v==t)return f;for(int &i=it[v];i<(int)g[v].size();++i){auto&e=g[v][i];if(e.cap&&lv[e.to]==lv[v]+1){ll z=dfs(e.to,t,min(f,e.cap));if(z){e.cap-=z;g[e.to][e.rev].cap+=z;return z;}}}return 0;}
 ll flow(int s,int t){ll z=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);while(ll f=dfs(s,t,1LL<<60))z+=f;}return z;}
};
using C=unordered_map<ull,ll>;
struct Model{int q,u,n,base;vector<ull> pow;vector<vector<C>> ds;ll valid=0;
 Model(int q,int u):q(q),u(u),n(q+u),base(n+1),pow(u+1),ds(u+1){pow[0]=1;for(int i=1;i<=u;i++)pow[i]=pow[i-1]*base;for(int l=0;l<=u;l++)ds[l].resize(l+1);}
 void census(){ull total=1;for(int i=0;i<u;i++)total*=n;vector<int> p(u),roots(u),paths(u);for(ull k=0;k<total;k++){ull t=k;for(int i=0;i<u;i++){p[i]=t%n;t/=n;}bool ok=true;ull state=0;for(int i=0;i<u;i++){int v=q+i,b=0;while(v>=q&&!(b&(1<<(v-q)))){b|=1<<(v-q);v=p[v-q];}if(v>=q){ok=false;break;}roots[i]=v;paths[i]=b;if(v!=0)state+=(p[i]+1)*pow[i];}if(!ok)continue;valid++;for(int l=0;l<=u;l++){int e=(1<<l)-1,a=0;for(int i=0;i<u;i++)if(roots[i]==0&&!(paths[i]&~e))a++;ds[l][a][state]++;}}
 cerr<<"valid "<<q<<" "<<u<<" "<<valid<<endl;}
 bool check(int l,int a){auto &P=ds[l][a],&Q=ds[l][a+1];ll pt=0,qt=0;for(auto [k,v]:P)pt+=v;for(auto [k,v]:Q)qt+=v;ll g=gcd(pt,qt),ps=qt/g,qs=pt/g,cap=pt*ps;int s=P.size()+Q.size(),t=s+1;Dinic f(t+1);unordered_map<ull,int> idx;idx.reserve(Q.size()*2);int k=P.size();for(auto [state,mass]:Q){idx[state]=k;f.add(k++,t,mass*qs);}int pidx=0;vector<int> dig(u),par(u);ll edges=0;for(auto [state,mass]:P){f.add(s,pidx,mass*ps);ull x=state;int active=0;for(int i=0;i<u;i++){dig[i]=x%base;x/=base;par[i]=dig[i]-1;if(dig[i])active|=1<<i;}for(int sub=active;;sub=(sub-1)&active){bool closed=true;ull substate=0;for(int i=0;i<u;i++)if(sub>>i&1){if(par[i]>=q&&!(sub>>(par[i]-q)&1)){closed=false;break;}substate+=dig[i]*pow[i];}if(closed){auto it=idx.find(substate);if(it!=idx.end()){f.add(pidx,it->second,mass*ps);edges++;}}if(!sub)break;}pidx++;}ll got=f.flow(s,t);cout<<"case "<<q<<" "<<u<<" l="<<l<<" a="<<a+1<<" support "<<P.size()<<" "<<Q.size()<<" edges "<<edges<<" flow "<<got<<"/"<<cap<<endl;if(got!=cap){f.bfs(s,t);int ix=0;cout<<"SOURCE_REACHABLE:";for(auto [state,mass]:P){if(f.lv[ix]>=0)cout<<" "<<state;ix++;}cout<<endl;return false;}return true;}
};
int main(int argc,char**argv){int q=atoi(argv[1]),u=atoi(argv[2]);Model m(q,u);m.census();for(int l=1;l<=u;l++)for(int a=0;a<l;a++)if(!m.check(l,a))return 1;}
