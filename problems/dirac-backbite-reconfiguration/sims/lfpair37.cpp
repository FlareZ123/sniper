#include <bits/stdc++.h>
using namespace std;
using E=pair<int,int>; using M=uint64_t;
struct DSU{int p[64],d[64];DSU(){iota(p,p+64,0);fill(d,d+64,0);}int root(int x){while(x!=p[x])x=p[x];return x;}bool add(E e){auto [u,v]=e;if(d[u]>=2||d[v]>=2||root(u)==root(v))return false;d[u]++;d[v]++;p[root(u)]=root(v);return true;}};
int k,nv,delta,shapeIndex=0,shapeLo=0,shapeHi=1000000,commonLo=0,commonHi=1000000;
vector<E> F; vector<int> degF,comp,pos; uint64_t checked=0,shapes=0,bad=0,extProof=0,intProof=0,pairProof=0,unresolved=0,bfsCalls=0;
bool reachable(const vector<E>&U,M s,M t){++bfsCalls;int common=__builtin_popcountll(s&t);unordered_set<M>A;vector<M>q{s};A.insert(s);M all=(1ull<<U.size())-1;for(size_t h=0;h<q.size();h++){M m=q[h];for(M aa=m;aa;aa&=aa-1){M x=aa&-aa, base=m^x;DSU d;for(M z=base;z;z&=z-1){bool ok=d.add(U[__builtin_ctzll(z)]);assert(ok);}for(M bb=all^m;bb;bb&=bb-1){M y=bb&-bb,n=base|y;if(A.count(n))continue;auto [u,v]=U[__builtin_ctzll(y)];if(d.d[u]>=2||d.d[v]>=2||d.root(u)==d.root(v))continue;if(__builtin_popcountll(n&t)>common)return true;A.insert(n);q.push_back(n);}}}return false;}
bool bridge(const vector<E>& U,M t){M s=(1ull<<k)-1;return reachable(U,s,t)||reachable(U,t,s);}
// Check whether any subset of 'need' extra edge types is pairwise compatible.
bool compatible(vector<E>& U,M t,const vector<E>& es,int need){if(need<=1)return (int)es.size()>=need;int N=es.size();vector<vector<signed char>> cache(N,vector<signed char>(N,-1));vector<int> chosen;
 auto conflict=[&](int a,int b){auto &v=cache[min(a,b)][max(a,b)];if(v<0){U.push_back(es[a]);U.push_back(es[b]);v=bridge(U,t);U.pop_back();U.pop_back();}return v;};
 function<bool(int)> dfs=[&](int i){if((int)chosen.size()==need)return true;for(int a=i;a<=N-(need-(int)chosen.size());a++){bool ok=true;for(int b:chosen)if(conflict(a,b)){ok=false;break;}if(!ok)continue;chosen.push_back(a);if(dfs(a+1))return true;chosen.pop_back();}return false;};return dfs(0);}
bool connect(const vector<E>& B,int C){vector<E>U=F;for(auto e:B)U.push_back(e);M t=C;for(int i=k;i<(int)U.size();i++)t|=1ull<<i;if(bridge(U,t))return true;bad++;
 // A support vertex whose external-neighbour type is forbidden has only finitely many possible neighbours.
 vector<int>out(nv),du(nv);int oc=0;for(auto [u,v]:U){du[u]++;du[v]++;}
 for(int u=0;u<nv;u++){U.push_back({u,nv});out[u]=!bridge(U,t);U.pop_back();oc+=out[u];}
 bool oo=false;if(nv<k+2){U.push_back({nv,nv+1});oo=!bridge(U,t);U.pop_back();if(!oo&&oc<delta){extProof++;return true;}}
 vector<int>order(nv);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return du[a]<du[b];});
 vector<vector<E>>safe(nv);vector<int>done(nv);
 for(int u:order)if(!out[u]&&du[u]<delta){for(int v=0;v<nv;v++)if(v!=u){E e=minmax(u,v);if(find(U.begin(),U.end(),e)!=U.end())continue;U.push_back(e);bool ok=!bridge(U,t);U.pop_back();if(ok)safe[u].push_back(e);}done[u]=1;if(du[u]+(int)safe[u].size()<delta){intProof++;return true;}}
 // New: pairwise conflict, and when outside-outside is forbidden, an obligatory outside vertex too.
 for(int u:order)if(done[u]&&!compatible(U,t,safe[u],delta-du[u])){pairProof++;return true;}
 if(nv<k+2&&!oo){vector<E> es;for(int u=0;u<nv;u++)if(out[u])es.push_back({u,nv});if(!compatible(U,t,es,delta)){pairProof++;return true;}}
 // If two edges to distinct fresh vertices conflict, the outside contribution is at most one.
 for(int u:order)if(out[u]&&du[u]<delta){U.push_back({u,nv});U.push_back({u,nv+1});bool cap1=bridge(U,t);U.pop_back();U.pop_back();if(!cap1)continue;vector<E> es{{u,nv}};for(int v=0;v<nv;v++)if(v!=u){E e=minmax(u,v);if(find(U.begin(),U.end(),e)!=U.end())continue;U.push_back(e);bool ok=!bridge(U,t);U.pop_back();if(ok)es.push_back(e);}if(du[u]+(int)es.size()<delta||!compatible(U,t,es,delta-du[u])){pairProof++;return true;}}
 // If two edges from an obligatory outside vertex to other outside vertices conflict, same cap.
 if(nv<k+2&&oo){U.push_back({nv,nv+1});U.push_back({nv,nv+2});bool cap1=bridge(U,t);U.pop_back();U.pop_back();if(cap1){vector<E>es{{nv,nv+1}};for(int u=0;u<nv;u++)if(out[u])es.push_back({u,nv});if((int)es.size()<delta||!compatible(U,t,es,delta)){pairProof++;return true;}}}
 ++unresolved;cerr<<"UNRESOLVED k="<<k<<" shape="<<shapeIndex-1<<" F";for(auto [u,v]:F)cerr<<" "<<u<<","<<v;cerr<<" C="<<C<<" missing";for(auto [u,v]:B)cerr<<" "<<u<<","<<v;cerr<<" extcap="<<oc<<endl;return false;}
void dfs(const vector<E>&cand,int i,int need,DSU d,vector<E>&B,int C){if(!need){checked++;connect(B,C);return;}if((int)cand.size()-i<need)return;for(int j=i;j<=(int)cand.size()-need;j++){DSU z=d;if(z.add(cand[j])){B.push_back(cand[j]);dfs(cand,j+1,need-1,z,B,C);B.pop_back();}}}
void shape(vector<int> lengths){int shapeId=shapeIndex++;if(shapeId<shapeLo||shapeId>=shapeHi)return;F.clear();comp.clear();pos.clear();nv=0;for(int c=0;c<(int)lengths.size();c++){int l=lengths[c];for(int j=0;j<=l;j++){comp.push_back(c);pos.push_back(j);if(j)F.push_back({nv-1,nv});nv++;}}degF.assign(nv,0);map<E,int> idx;for(int i=0;i<k;i++){auto [u,v]=F[i];degF[u]++;degF[v]++;idx[F[i]]=i;}uint64_t before=checked;shapes++;
for(int C=commonLo;C<min(commonHi,(1<<k)-1);C++){DSU d;for(int i=0;i<k;i++)if(C>>i&1)assert(d.add(F[i]));vector<E> cand;
 for(int u=0;u<nv;u++)for(int v=u+1;v<nv;v++){if(idx.count({u,v})||d.d[u]>=2||d.d[v]>=2)continue;if(degF[u]==2&&degF[v]==2){cand.push_back({u,v});continue;}if(degF[u]!=2&&degF[v]!=2)continue;if(comp[u]!=comp[v])continue;int z=degF[u]==2?u:v,w=u+v-z;int y=z+(pos[w]>pos[z]?1:-1);int id=idx.at(minmax(z,y));if(C>>id&1)cand.push_back({u,v});}
 int need=k-__builtin_popcount((unsigned)C);vector<E>B;dfs(cand,0,need,d,B,C);
}
 cerr<<"shape "<<shapeId<<":";for(int l:lengths)cerr<<" "<<l;cerr<<" blocked="<<checked-before<<" total="<<checked<<" unresolved="<<unresolved<<endl;
}
void parts(int rem,int lo,vector<int>&a){if(!rem){shape(a);return;}for(int l=lo;l<=rem;l++){a.push_back(l);parts(rem-l,l,a);a.pop_back();}}
int main(int argc,char**argv){k=atoi(argv[1]);delta=argc>2?atoi(argv[2]):(k+2)/2;assert(k<16);if(argc>3)shapeLo=atoi(argv[3]);if(argc>4)shapeHi=atoi(argv[4]);if(argc>5)commonLo=atoi(argv[5]);if(argc>6)commonHi=atoi(argv[6]);vector<int>a;parts(k,1,a);cout<<(unresolved?"RESIDUAL":"PASS")<<" k="<<k<<" shapes="<<shapes<<" blocked="<<checked<<" bad="<<bad<<" external="<<extProof<<" internal="<<intProof<<" pair="<<pairProof<<" unresolved="<<unresolved<<" bfs="<<bfsCalls<<" delta="<<delta<<endl;return unresolved?2:0;}
