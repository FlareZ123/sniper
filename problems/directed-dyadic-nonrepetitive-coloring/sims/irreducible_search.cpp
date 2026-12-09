#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <random>
#include <string>
#include <vector>
using namespace std;
#ifndef NV
#define NV 129
#endif
#ifndef NC
#define NC 6
#endif
constexpr int M=NV,Q=NC;
struct Clause { vector<int> pairs; int neq=0,weight=1,pos=-1; };
vector<Clause>C;vector<int>in[M],out[M],inc[M*M],bad;
bool edge[M][M];int col[M];mt19937 rng(44);int cap=5;
int pid(int a,int b){return a*M+b;}int aof(int p){return p/M;}int bof(int p){return p%M;}
void add_bad(int id){C[id].pos=bad.size();bad.push_back(id);}
void del_bad(int id){int p=C[id].pos;assert(p>=0);int z=bad.back();bad[p]=z;C[z].pos=p;bad.pop_back();C[id].pos=-1;}
void add_clause(const vector<int>&p){int id=C.size();C.push_back({p});for(int k:p)inc[k].push_back(id);}
bool minimal(const vector<int>&p){int m=p.size();for(int i=0;i<m;i++)for(int j=i;j<m;j++){
 if((i!=0||j!=m-1)&&edge[aof(p[j])][bof(p[i])])return false;
 if(j>=i+2&&edge[aof(p[i])][aof(p[j])]&&edge[bof(p[i])][bof(p[j])])return false;
}return true;}
vector<int> reduce(vector<int> p){while(!minimal(p)){int m=p.size();bool found=false;for(int i=0;i<m&&!found;i++)for(int j=i;j<m&&!found;j++){
 if((i!=0||j!=m-1)&&edge[aof(p[j])][bof(p[i])]){p=vector<int>(p.begin()+i,p.begin()+j+1);found=true;}
 else if(j>=i+2&&edge[aof(p[i])][aof(p[j])]&&edge[bof(p[i])][bof(p[j])]){p.erase(p.begin()+i+1,p.begin()+j);found=true;}
}assert(found);}return p;}
void paths(vector<int>&p){int m=p.size();if(m%2==0){int k=m/2;vector<int>r;for(int i=0;i<k;i++)r.push_back(pid(p[i],p[k+i]));if(minimal(r))add_clause(r);}if(m<2*cap)for(int v:out[p.back()]){p.push_back(v);paths(p);p.pop_back();}}
void reset(){bad.clear();for(int v=0;v<M;v++)col[v]=rng()%Q;for(int id=0;id<(int)C.size();id++){auto &c=C[id];c.neq=0;c.weight=1;c.pos=-1;for(int p:c.pairs)c.neq+=col[aof(p)]!=col[bof(p)];if(!c.neq)add_bad(id);}}
int score(int v,int x){int delta=0,old=col[v];for(int u=0;u<M;u++)if(u!=v){if(col[u]!=old&&col[u]!=x)continue;int p=pid(min(u,v),max(u,v));if(col[u]==old){for(int id:inc[p])if(C[id].neq==0)delta-=C[id].weight;}else{for(int id:inc[p])if(C[id].neq==1)delta+=C[id].weight;}}return delta;}
void move(int v,int x){int old=col[v];assert(old!=x);for(int u=0;u<M;u++)if(u!=v){if(col[u]!=old&&col[u]!=x)continue;int p=pid(min(u,v),max(u,v));if(col[u]==old){for(int id:inc[p]){auto &c=C[id];if(!c.neq)del_bad(id);c.neq++;}}else{for(int id:inc[p]){auto &c=C[id];c.neq--;if(!c.neq)add_bad(id);}}}col[v]=x;}
vector<int> violation(){int prev[M*M];vector<int> q;for(int b=1;b<M;b++){fill(prev,prev+M*M,-2);q.clear();int mx=in[b].back();for(int a=0;a<=mx;a++)if(col[a]==col[b]){prev[pid(a,b)]=-1;q.push_back(pid(a,b));}
 for(size_t h=0;h<q.size();h++){int p=q[h],a=aof(p),y=bof(p);if(edge[a][b]){vector<int> r;for(int t=p;t!=-1;t=prev[t])r.push_back(t);reverse(r.begin(),r.end());return reduce(r);}for(int x:out[a])if(x<=mx)for(int z:out[y])if(col[x]==col[z]&&prev[pid(x,z)]==-2){prev[pid(x,z)]=p;q.push_back(pid(x,z));}}
 }return {};}
int main(int argc,char**argv){if(argc>1)cap=stoi(argv[1]);if(argc>2)rng.seed(stoi(argv[2]));uint64_t budget=argc>3?stoull(argv[3]):500000;for(int s=1;s<M;s*=2)for(int i=0;i+s<M;i+=s){in[i+s].push_back(i);out[i].push_back(i+s);edge[i][i+s]=true;}for(auto&a:in)sort(a.begin(),a.end());for(int i=0;i<M;i++){vector<int>p{i};paths(p);}cerr<<"clauses "<<C.size()<<"\n";int globalbest=1e9;reset();int stagn=0;int lastv=-1;for(uint64_t step=0;step<budget;step++){
 if((int)bad.size()<globalbest){globalbest=bad.size();cerr<<"best "<<globalbest<<" step "<<step<<"\n";stagn=0;}
 if(bad.empty()){auto p=violation();if(p.empty()){cout<<"WITNESS ";for(int x:col)cout<<x;cout<<"\n";return 0;}add_clause(p);add_bad(C.size()-1);cerr<<"lazy period "<<p.size()<<"\n";}
 int id=bad[rng()%bad.size()];auto p=C[id].pairs;vector<int> vs;for(int k:p){vs.push_back(aof(k));vs.push_back(bof(k));}int best=1e9,vbest=-1,xbest=-1,ties=0;
 if(rng()%100<4){vbest=vs[rng()%vs.size()];xbest=(col[vbest]+1+rng()%(Q-1))%Q;}else{for(int v:vs)for(int x=0;x<Q;x++)if(x!=col[v]){int s=score(v,x);if(v==lastv)s+=1;if(s<best){best=s;ties=0;}if(s==best&&rng()%(++ties)==0){vbest=v;xbest=x;}}if(best>=0){for(int j:bad)C[j].weight++;}}
 assert(vbest>=0&&xbest>=0);move(vbest,xbest);lastv=vbest;
 if(++stagn>=50000){cerr<<"restart "<<step<<" bad "<<bad.size()<<"\n";reset();stagn=0;lastv=-1;}
 if(step%10000==0)cerr<<"step "<<step<<" bad "<<bad.size()<<"\n";
}cerr<<"limit; globalbest "<<globalbest<<"\n";}
