// Exact labelled lift and unit-pivot integral rank, for nearmax-mixed.cpp output.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; using P=uint16_t;
int j,F;
vector<string> perms; map<string,P> pind; vector<P> inverse,table;
P comp(P a,P b){return table[size_t(a)*F+b];}
P pid(const string&s){return pind.at(s);}
void prepare(){string s;for(int k=0;k<j;k++)s+=char('0'+k);do{pind[s]=perms.size();perms.push_back(s);}while(next_permutation(s.begin(),s.end()));F=perms.size();table.resize(size_t(F)*F);inverse.resize(F);
// All permutations are stored lexicographically. Lehmer rank avoids map lookups.
vector<int> fact(j+1,1);for(int k=1;k<=j;k++)fact[k]=k*fact[k-1];
for(int a=0;a<F;a++){for(int b=0;b<F;b++){int rank=0,used=0;for(int k=0;k<j;k++){int v=perms[a][perms[b][k]-'0']-'0';rank+=(v-__builtin_popcount(unsigned(used&((1<<v)-1))))*fact[j-1-k];used|=1<<v;}table[size_t(a)*F+b]=rank;if(rank==0)inverse[a]=b;}}}
struct Arc{int w;P p;}; using Graph=vector<vector<Arc>>;
void link(Graph&g,int v,int w,P p){g[v].push_back({w,p});g[w].push_back({v,inverse[p]});}
struct Edge{int r,c;P rp,cp;}; struct Term{int e,c;P p;};
vector<P> subgroup(const set<P>&gens){vector<P> H{0};vector<char> seen(F);seen[0]=1;for(size_t i=0;i<H.size();i++)for(P g:gens){P x=comp(H[i],g);if(!seen[x]){seen[x]=1;H.push_back(x);}}return H;}
vector<int> component(const Graph&g,int root,vector<int>&state,set<P>&gens){vector<int> nodes{root};state[root]=0;for(size_t i=0;i<nodes.size();i++){int v=nodes[i];for(auto [w,p]:g[v]){P t=comp(state[v],inverse[p]);if(state[w]<0){state[w]=t;nodes.push_back(w);}else if(t!=state[w])gens.insert(comp(t,inverse[state[w]]));}}return nodes;}
I checked(__int128 v){assert(v>=INT64_MIN&&v<=INT64_MAX);return I(v);}
int unitRank(vector<map<int,I>>& cols,int nr){vector<set<int>> rows(nr);queue<int> todo;for(int c=0;c<int(cols.size());c++){for(auto [r,v]:cols[c])rows[r].insert(c);todo.push(c);}int rank=0;
while(!todo.empty()){int c=todo.front();todo.pop();int r=-1;for(auto [x,v]:cols[c])if(v==1||v==-1){if(r<0||rows[x].size()<rows[r].size())r=x;}if(r<0)continue;I sign=cols[c].at(r);auto pivot=move(cols[c]);cols[c].clear();vector<int> affected(rows[r].begin(),rows[r].end());for(auto [x,v]:pivot)rows[x].erase(c);for(int d:affected)if(d!=c){I a=checked(__int128(cols[d].at(r))*sign);for(auto [x,v]:pivot){auto it=cols[d].find(x);I old=it==cols[d].end()?0:it->second;I t=checked(__int128(old)-__int128(a)*v);if(!t){if(it!=cols[d].end()){cols[d].erase(it);rows[x].erase(d);}}else{cols[d][x]=t;rows[x].insert(d);}}todo.push(d);}rank++;}
for(auto &col:cols)if(!col.empty()){cerr<<"Nonunit residual; no conclusion. rank so far="<<rank<<"\n";return -1;}return rank;}
struct DSU{vector<int> p;DSU(int n):p(n,-1){}int root(int x){while(p[x]>=0){if(p[p[x]]>=0)p[x]=p[p[x]];x=p[x];}return x;}bool join(int a,int b){a=root(a);b=root(b);if(a==b)return false;if(p[a]>p[b])swap(a,b);p[a]+=p[b];p[b]=a;return true;}};
struct Four{int a,b,c,d;};
// Relations with a zero reference have either two opposite bad terms, or
// one good term minus two bad terms. Eliminate equalities and good pivots
// first. This avoids materializing millions of map/set nodes.
int compressedRank(const vector<int>&es,const vector<int>&rs,const vector<P>&H,const vector<int>&state,const vector<int>&erank,const vector<Edge>&edges,const vector<vector<Term>>&rels,int ne){int h=H.size(),n=es.size()*h;vector<int> hi(F,-1);for(int k=0;k<h;k++)hi[H[k]]=k;DSU eq(n);int rank=0;
auto row=[&](int r,Term t,P a){P g=comp(comp(state[ne+r],inverse[t.p]),inverse[state[t.e]]);int b=hi[comp(a,g)];assert(b>=0);return erank[t.e]*h+b;};
for(int r:rs)if(rels[r].size()==2){auto a=rels[r][0],b=rels[r][1];assert(a.c==-b.c&&!(edges[a.e].r&&edges[a.e].c)&&!(edges[b.e].r&&edges[b.e].c));for(P p:H)rank+=eq.join(row(r,a,p),row(r,b,p));}
vector<array<int,2>> first(n,{-1,-1});vector<Four> res;
for(int r:rs){auto&rel=rels[r];if(rel.size()==2)continue;assert(rel.size()==3);Term g,b,c;int ng=0,nb=0;for(auto t:rel){if(edges[t.e].r&&edges[t.e].c){g=t;ng++;}else if(nb++==0)b=t;else c=t;}assert(ng==1&&nb==2&&b.c==c.c&&g.c==-b.c);for(P p:H){int v=row(r,g,p),x=eq.root(row(r,b,p)),y=eq.root(row(r,c,p));auto&f=first[v];if(f[0]<0){f={x,y};rank++;}else if(!((f[0]==x&&f[1]==y)||(f[0]==y&&f[1]==x)))res.push_back({x,y,f[0],f[1]});}}
first.clear();first.shrink_to_fit();
// Each remaining column is x+y-u-v. Cancel common terms, and exhaust unit
// differences before allocating the general sparse matrix.
while(true){int before=rank;size_t out=0;for(auto f:res){f={eq.root(f.a),eq.root(f.b),eq.root(f.c),eq.root(f.d)};if(f.a==f.c){rank+=eq.join(f.b,f.d);continue;}if(f.a==f.d){rank+=eq.join(f.b,f.c);continue;}if(f.b==f.c){rank+=eq.join(f.a,f.d);continue;}if(f.b==f.d){rank+=eq.join(f.a,f.c);continue;}res[out++]=f;}res.resize(out);if(rank==before)break;}
if(n>100000)cerr<<"Compressed component rows="<<n<<" rank="<<rank<<" residual cols="<<res.size()<<endl;
if(res.empty())return rank;
DSU cc(n);for(auto f:res){cc.join(f.a,f.b);cc.join(f.a,f.c);cc.join(f.a,f.d);}vector<pair<int,int>> order;order.reserve(res.size());for(int i=0;i<int(res.size());i++)order.push_back({cc.root(res[i].a),i});sort(order.begin(),order.end());vector<int> ri(n,-1);for(size_t i=0;i<order.size();){size_t k=i;int nr=0;vector<map<int,I>> cols;while(k<order.size()&&order[k].first==order[i].first){auto f=res[order[k++].second];map<int,I> col;for(auto [x,c]:array<pair<int,int>,4>{{{f.a,1},{f.b,1},{f.c,-1},{f.d,-1}}}){if(ri[x]<0)ri[x]=nr++;col[ri[x]]+=c;}for(auto it=col.begin();it!=col.end();)if(!it->second)it=col.erase(it);else ++it;cols.push_back(move(col));}if(nr>100000)cerr<<"General residual rows="<<nr<<" cols="<<cols.size()<<endl;int add=unitRank(cols,nr);if(add<0)return -1;rank+=add;i=k;}return rank;}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);int q,ne,nr,nc,nz;I n2;in>>q>>j>>ne>>nr>>nc>>n2>>nz;assert(in&&j<=7);prepare();vector<Edge> edges(ne);for(auto&e:edges){string r,c;in>>e.r>>e.c>>r>>c;e.rp=pid(r);e.cp=pid(c);}vector<vector<Term>> rels(nz);Graph adj(ne+nz);map<int,I> rsz;for(int i=0;i<nz;i++){int n;in>>n;rsz[n]++;for(int k=0;k<n;k++){int e,c;string s;in>>e>>c>>s;P p=pid(s);rels[i].push_back({e,c,p});link(adj,ne+i,e,p);}}assert(in);cerr<<"Loaded. F="<<F<<" relation sizes:";for(auto [n,c]:rsz)cerr<<" "<<n<<":"<<c;cerr<<"\n";
vector<int> state(ne+nz,-1), erank(ne,-1);map<array<int,4>,I> hist;I totalrank=0,maxsize=0;for(int root=0;root<ne+nz;root++)if(state[root]<0){set<P> gens;auto nodes=component(adj,root,state,gens);auto H=subgroup(gens);int h=H.size();assert(F%h==0);vector<int> es,rs;for(int v:nodes)if(v<ne){erank[v]=es.size();es.push_back(v);}else rs.push_back(v-ne);int rank=0;if(!rs.empty()){maxsize=max(maxsize,I(nodes.size())*h);rank=compressedRank(es,rs,H,state,erank,edges,rels,ne);if(rank<0)return 2;totalrank+=I(F/h)*rank;}hist[{int(es.size()),int(rs.size()),h,rank}]++;}
cout<<"Relation component histogram (edges,relations,monodromy,lifted rank):\n";for(auto [a,c]:hist)cout<<a[0]<<" "<<a[1]<<" "<<a[2]<<" "<<a[3]<<" : "<<c<<"\n";cout<<"Largest lifted component "<<maxsize<<"\nrank d2 "<<totalrank<<"; all nonzero pivots units\n"<<flush;
adj.clear();adj.shrink_to_fit();rels.clear();rels.shrink_to_fit();Graph g(nr+nc);vector<char> touch(nr+nc);for(auto e:edges){if(e.r&&e.c){P p=comp(e.cp,inverse[e.rp]);link(g,e.r-1,nr+e.c-1,p);}else if(e.r)touch[e.r-1]=1;else if(e.c)touch[nr+e.c-1]=1;else assert(false);}state.assign(nr+nc,-1);I bottom=0;map<pair<int,int>,I> gh;for(int r=0;r<nr+nc;r++)if(state[r]<0){set<P> gens;auto nodes=component(g,r,state,gens);auto H=subgroup(gens);int h=H.size();assert(F%h==0);bool dead=false;for(int v:nodes)dead|=touch[v];gh[{dead,h}]++;if(!dead)bottom+=F/h;}
I d1=I(nr+nc)*F-bottom,b1=I(ne)*F-d1-totalrank,b2=n2*F-totalrank;assert(b1>=0&&b2>=0);cout<<"Graph components (touch basepoint, monodromy order):\n";for(auto [a,c]:gh)cout<<a.first<<" "<<a.second<<" : "<<c<<"\n";cout<<"Reduced ranks "<<bottom<<" "<<b1<<" "<<b2<<" Euler "<<bottom-b1+b2<<"\n";}
