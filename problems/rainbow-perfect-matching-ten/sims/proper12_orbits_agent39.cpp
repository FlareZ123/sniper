#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <numeric>
#include <fstream>
#include <string>
#include <set>
#include <vector>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;
const int N=12, NE=66, MAXP=4000, W=(MAXP+63)/64;
struct BS {array<u64,W>a{};void set(int i){a[i>>6]|=1ull<<(i&63);}void reset(int i){a[i>>6]&=~(1ull<<(i&63));}bool test(int i)const{return a[i>>6]>>(i&63)&1;}int size()const{int s=0;for(auto x:a)s+=__builtin_popcountll(x);return s;}bool empty()const{for(auto x:a)if(x)return false;return true;}BS operator&(const BS&b)const{BS c;for(int k=0;k<W;k++)c.a[k]=a[k]&b.a[k];return c;}BS operator-(const BS&b)const{BS c;for(int k=0;k<W;k++)c.a[k]=a[k]&~b.a[k];return c;}BS operator|(const BS&b)const{BS c;for(int k=0;k<W;k++)c.a[k]=a[k]|b.a[k];return c;}int countand(const BS&b,int stop=MAXP+1)const{int s=0;for(int k=0;k<W;k++){s+=__builtin_popcountll(a[k]&b.a[k]);if(s>=stop)return s;}return s;}template<class Fn>void each(Fn f)const{for(int k=0;k<W;k++)for(u64 b=a[k];b;b&=b-1)f(k*64+__builtin_ctzll(b));}};
int ei[N][N];array<pair<int,int>,NE> edges;vector<u128>C;vector<array<int,6>>CE;vector<BS>B,disj;array<BS,NE> ec;BS full;u128 F=0,allE=0;int P=0;
inline int pc(u128 x){return __builtin_popcountll((u64)x)+__builtin_popcountll((u64)(x>>64));}
void enumP(int vs,u128 m,int d,array<int,6> &es){if(!vs){C.push_back(m);CE.push_back(es);return;}int a=__builtin_ctz(vs);vs^=1<<a;for(int vv=vs;vv;vv&=vv-1){int b=__builtin_ctz(vv),e=ei[a][b];if((F>>e)&1)continue;es[d]=e;enumP(vs^(1<<b),m|((u128)1<<e),d+1,es);}}
long long nodes[10]={},prune[10]={},pcov[10]={},ptop[10]={};int chosen[9];long long limit=0,total=0;bool found=false,interrupted=false;chrono::steady_clock::time_point start;int maxDepth=0;int runmode=0;long long pforce[10]={};long long ptriple[10]={};vector<vector<int>> cycles;vector<array<int,N>> gens;
// Exact branch: candidate list includes all still-possible covers not excluded by prior branches.
void dfs(BS avail,BS unc,u128 used,int d){
 if(found||interrupted)return;
 nodes[d]++;total++;
 if(limit&&total>=limit){interrupted=true;return;}
 if(total%100000==0){double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();fprintf(stderr,"nodes=%lld d=%d elapsed=%.2f\n",total,d,sec);}
 if(d==9){if(unc.empty()&&used==allE){found=true;printf("FOUND: ");for(int i=0;i<9;i++)printf("%d ",chosen[i]);puts("");}return;}
 int best=MAXP+1;BS br;bool exact=false;int avn=avail.size();if(avn<9-d){prune[d]++;return;}
 // Every uncovered perfect matching with exactly two unassigned edges
 // forces those two edges to be of the same future color. Propagate equality.
 int par[NE],size[NE];unsigned vm[NE];u128 group[NE];
 for(int e=0;e<NE;e++){par[e]=e;size[e]=1;auto[a,b]=edges[e];vm[e]=(1u<<a)|(1u<<b);group[e]=(u128)1<<e;}
 auto root=[&](int a){while(par[a]!=a){par[a]=par[par[a]];a=par[a];}return a;};
 bool bad=false,changed=false;
 auto merge=[&](int e,int f){e=root(e);f=root(f);if(e==f)return;if(vm[e]&vm[f]||size[e]+size[f]>6){bad=true;return;}if(size[e]<size[f])swap(e,f);par[f]=e;size[e]+=size[f];vm[e]|=vm[f];group[e]|=group[f];changed=true;};
 // At depth>=3 at least two unassigned edges may be forced. No need at earlier depths.
 if(d>=3){
  do{changed=false;unc.each([&](int p){if(bad)return;int n=0,r[6];for(int e:CE[p])if(!(used>>e&1))r[n++]=root(e);if(n<2){bad=true;return;}int a=-1,b=-1,count=0;bool satisfied=false;for(int i=0;i<n&&!satisfied;i++)for(int j=i+1;j<n;j++){if(r[i]==r[j]){satisfied=true;break;}if(!(vm[r[i]]&vm[r[j]])&&size[r[i]]+size[r[j]]<=6){if(count==0){a=r[i];b=r[j];count=1;}else if(!((a==r[i]&&b==r[j])||(a==r[j]&&b==r[i])))count=2;}}if(!satisfied){if(count==0)bad=true;else if(count==1)merge(a,b);}});
  }while(changed&&!bad);
  if(bad){pforce[d]++;return;}
  for(int e=0;e<NE;e++)if(root(e)==e&&size[e]>1){BS all=full,any;for(int f=0;f<NE;f++)if((group[e]>>f)&1){all=all&ec[f];any=any|ec[f];}avail=avail-(any-all);}
 }
 // Check every residual edge; pick sparsest exact-cover column.
 for(int e=0;e<NE;e++)if((allE>>e&1)&&!(used>>e&1)){
  int z=avail.countand(ec[e],best);if(z<best){best=z;br=avail&ec[e];exact=true;if(!best){prune[d]++;return;}}}
 // Branch over the rarest required repeat; stop counting once current best is reached.
 if(runmode!=1){unc.each([&](int p){if(!best)return;int z=avail.countand(B[p],best);if(z<best){best=z;br=avail&B[p];exact=false;}});if(!best){pcov[d]++;return;}}
 // Sum-of-best-cover upper bound on residual coverage.
 if(runmode!=2){int need=unc.size(),cap[9]={};avail.each([&](int p){int z=unc.countand(B[p]);for(int i=0;i<9-d;i++)if(z>cap[i]){swap(z,cap[i]);}});if(accumulate(cap,cap+9-d,0)<need){ptop[d]++;return;}}
 vector<array<int,3>> triples;
 if(d==3){unc.each([&](int p){if(pc(C[p]&used)!=3)return;array<int,3>t;int n=0;for(int e:CE[p])if(!(used>>e&1))t[n++]=e;sort(t.begin(),t.end());triples.push_back(t);});sort(triples.begin(),triples.end());triples.erase(unique(triples.begin(),triples.end()),triples.end());}
 auto bad4=[&](u128 m){int par[NE];unsigned vm[NE];for(int e=0;e<NE;e++){par[e]=e;auto[a,b]=edges[e];vm[e]=(1u<<a)|(1u<<b);}auto rt=[&](int a){while(par[a]!=a){par[a]=par[par[a]];a=par[a];}return a;};for(auto t:triples){int n=0,r[3];for(int e:t)if(!(m>>e&1))r[n++]=e;if(n!=2)continue;int a=rt(r[0]),b=rt(r[1]);if(a==b)continue;if(vm[a]&vm[b])return true;par[b]=a;vm[a]|=vm[b];}return false;};
 vector<pair<int,int>> order;br.each([&](int p){order.emplace_back(-unc.countand(B[p]),p);});sort(order.begin(),order.end());
 for(auto [score,p]:order){if(found||interrupted)return;if(!avail.test(p))continue;if(d==3&&bad4(C[p])){ptriple[d]++;avail.reset(p);continue;}chosen[d]=p;dfs(avail&disj[p],unc-B[p],used|C[p],d+1);avail.reset(p);}
}
int main(int argc,char**argv){int k=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){ei[a][b]=ei[b][a]=k;edges[k++]={a,b};}
 if(argc<2){fprintf(stderr,"usage partition [limit] [runmode]\n");return 2;}int st=0;char* str=strdup(argv[1]);for(char*p=strtok(str,",");p;p=strtok(nullptr,",")){int q=atoi(p);vector<int> cy;for(int i=0;i<q;i++){F|=(u128)1<<ei[st+i][st+(i+1)%q];cy.push_back(st+i);}cycles.push_back(cy);st+=q;}if(st!=12)return 2;allE=(((u128)1<<NE)-1)^F;if(argc>2)limit=atoll(argv[2]);if(argc>3)runmode=atoi(argv[3]);array<int,6>es{};enumP((1<<N)-1,0,0,es);P=C.size();B.resize(P);disj.resize(P);for(int i=0;i<P;i++){full.set(i);for(int e:CE[i])ec[e].set(i);}for(int i=0;i<P;i++)for(int j=0;j<P;j++){int n=pc(C[i]&C[j]);if(n>=2)B[i].set(j);if(!n)disj[i].set(j);}
 fprintf(stderr,"P=%d\n",P);start=chrono::steady_clock::now();
 // Enumerate first-color orbits under the full missing-graph automorphism group.
 for(const auto&cy:cycles){int n=cy.size();array<int,N>p; iota(p.begin(),p.end(),0);for(int i=0;i<n;i++)p[cy[i]]=cy[(i+1)%n];gens.push_back(p);iota(p.begin(),p.end(),0);for(int i=0;i<n;i++)p[cy[i]]=cy[(n-i)%n];gens.push_back(p);}
 for(int j=0;j+1<(int)cycles.size();j++)if(cycles[j].size()==cycles[j+1].size()){array<int,N>p;iota(p.begin(),p.end(),0);for(int i=0;i<(int)cycles[j].size();i++)swap(p[cycles[j][i]],p[cycles[j+1][i]]);gens.push_back(p);}
 vector<pair<u128,int>> lookup;for(int i=0;i<P;i++)lookup.push_back({C[i],i});sort(lookup.begin(),lookup.end());BS todo=full;vector<int>reps;vector<BS>orbs;vector<int>orbidx(P,-1);
 while(!todo.empty()){int root=-1;todo.each([&](int i){if(root<0)root=i;});vector<int>queue={root};todo.reset(root);for(int k=0;k<(int)queue.size();k++){int i=queue[k];for(const auto&p:gens){u128 m=0;for(int e:CE[i]){auto[a,b]=edges[e];m|=(u128)1<<ei[p[a]][p[b]];}auto it=lower_bound(lookup.begin(),lookup.end(),pair<u128,int>{m,-1});if(it==lookup.end()||it->first!=m)abort();int j=it->second;if(todo.test(j)){todo.reset(j);queue.push_back(j);}}}BS ob;for(int i:queue){ob.set(i);orbidx[i]=reps.size();}orbs.push_back(ob);reps.push_back(root);}
 // Every full partition has one cover containing a specified residual edge.
 // It suffices to eliminate all orbits meeting that edge. Previously eliminated
 // entire orbits can be excluded in later searches, by induction.
 int edge=-1,best=MAXP+1;vector<int>selected;
 for(int e=0;e<NE;e++)if((allE>>e)&1){vector<int>hit;for(int r=0;r<(int)reps.size();r++)if(orbs[r].countand(ec[e]))hit.push_back(r);if((int)hit.size()<best){best=hit.size();edge=e;selected=hit;}}
 sort(selected.begin(),selected.end(),[&](int a,int b){int x=orbs[a].size(),y=orbs[b].size();return x!=y?x>y:a<b;});
 fprintf(stderr,"first reps=%zu hitting %zu chosen edge=(%d,%d)\n",reps.size(),selected.size(),edges[edge].first,edges[edge].second);
 // Resume is an optional convenience: the file must contain the exact prefix of
 // previously exhaustively excluded orbit indices. No file means fresh full replay.
 string progress=argc>4?argv[4]:"";double budget=argc>5?atof(argv[5]):0;
 int done=0;BS avail=full;if(!progress.empty()){
  ifstream f(progress);int r;long long n;while(f>>r>>n){if(done>=(int)selected.size()||r!=selected[done]||n<=0)abort();avail=avail-orbs[r];done++;}}
 for(int idx=done;idx<(int)selected.size();idx++){
  int r=selected[idx],i=reps[r];chosen[0]=i;long long prev=total;
  dfs(avail&disj[i],full-B[i],C[i],1);
  fprintf(stderr,"orbit %d rep %d (%d/%zu) nodes=%lld cumulative=%lld\n",r,i,idx+1,selected.size(),total-prev,total);
  if(found||interrupted)break;
  if(!progress.empty()){ofstream f(progress,ios::app);f<<r<<" "<<total-prev<<"\n";f.flush();}
  avail=avail-orbs[r];done++;
  if(budget&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>=budget)break;
 }
 printf("COMPLETED %d/%zu\n",done,selected.size());
 printf("RESULT found=%d interrupted=%d total=%lld seconds=%.3f\n",found,interrupted,total,chrono::duration<double>(chrono::steady_clock::now()-start).count());for(int d=0;d<=9;d++)printf("d=%d nodes=%lld edgeprune=%lld covprune=%lld topprune=%lld forceprune=%lld tripleprune=%lld\n",d,nodes[d],prune[d],pcov[d],ptop[d],pforce[d],ptriple[d]);if(found)for(int j=0;j<9;j++){for(int e:CE[chosen[j]])printf("(%d,%d) ",edges[e].first,edges[e].second);puts("");}
}
