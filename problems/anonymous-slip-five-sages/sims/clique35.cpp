// Exact shared-colour clique CSP, ordered-neighbor five-sage model.
// New in this solver: all nonstar maximal cliques and joint repeated-view
// colours conditioned before Hall support. Optional short-trade constraints.
#include <algorithm>
#include <array>
#include <cassert>
#include <bitset>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;using U64=uint64_t;using U128=__uint128_t;
int pc(U x){return __builtin_popcount(x);}int lo(U x){return __builtin_ctz(x);}int pc128(U128 x){return __builtin_popcountll((U64)x)+__builtin_popcountll((U64)(x>>64));}int lo128(U128 x){return (U64)x?__builtin_ctzll((U64)x):64+__builtin_ctzll((U64)(x>>64));}
struct B{
 U64 x[4]{};
 bool any()const{return x[0]|x[1]|x[2]|x[3];}
 bool eq(B b)const{return x[0]==b.x[0]&&x[1]==b.x[1]&&x[2]==b.x[2]&&x[3]==b.x[3];}
 int count()const{return __builtin_popcountll(x[0])+__builtin_popcountll(x[1])+__builtin_popcountll(x[2])+__builtin_popcountll(x[3]);}
 void set(int i){x[i>>6]|=1ull<<(i&63);}
 B operator&(B b)const{return {{x[0]&b.x[0],x[1]&b.x[1],x[2]&b.x[2],x[3]&b.x[3]}};}
 B operator|(B b)const{return {{x[0]|b.x[0],x[1]|b.x[1],x[2]|b.x[2],x[3]|b.x[3]}};}
 B operator~()const{return {{~x[0],~x[1],~x[2],~x[3]}};}
 void add(B b){for(int i=0;i<4;i++)x[i]|=b.x[i];}
};
using V=array<int,3>;using P=array<int,5>;
vector<P> perms;vector<V> views;vector<array<int,5>> seats;
vector<int> stars[100];int pos[120][100];U128 adj[120]{};
int wordhist[243],wordcol[243][5],ht[21][3],epidx[3][3];
B all,cm[5][3],hm[21],pm[5][5][3][3],em[6];
struct Edge{int s,t,a,b,c,d;};vector<Edge> edges;
struct Shared{int v;vector<pair<int,int>> at;};
struct Clique{vector<int> s;vector<Shared> shared;int central=-1;};vector<Clique> cliques;
struct Trade{vector<int> a,b;};vector<Trade> trades;
struct Constraint{int kind,id,level;};vector<Constraint> constraints;vector<int> watchers[120];vector<int> vwatch[100];
vector<int> interior;int mark[2];
U types(B b){U h=0;if(b.count()<=20){for(int j=0;j<4;j++)for(U64 z=b.x[j];z;z&=z-1)h|=1u<<wordhist[64*j+__builtin_ctzll(z)];}else for(int j=0;j<21;j++)if((b&hm[j]).any())h|=1u<<j;return h;}
B hwords(U t){B b;for(;t;t&=t-1)b.add(hm[lo(t)]);return b;}
U colors(B b,int p){U u=0;for(int c=0;c<3;c++)if((b&cm[p][c]).any())u|=1u<<c;return u;}
B cwords(U d,int p){B b;for(;d;d&=d-1)b.add(cm[p][lo(d)]);return b;}
int histid(int a,int b,int c){for(int i=0;i<21;i++)if(ht[i][0]==a&&ht[i][1]==b&&ht[i][2]==c)return i;abort();}
void addclique(vector<int> s,int central){sort(s.begin(),s.end());Clique q;q.s=s;q.central=central;for(int i:s)for(int j:s)if(i!=j)assert((adj[i]>>j)&1);
 for(int v=0;v<100;v++){Shared x;x.v=v;for(int i=0;i<(int)s.size();i++)if(pos[s[i]][v]>=0)x.at.emplace_back(i,pos[s[i]][v]);if(x.at.size()>1)q.shared.push_back(x);}
 sort(q.shared.begin(),q.shared.end(),[](auto&a,auto&b){if(a.at.size()!=b.at.size())return a.at.size()>b.at.size();return a.v<b.v;});
 cliques.push_back(move(q));
}
void maxcliques(U128 R,U128 P0,U128 X,vector<vector<int>>&out){if(!P0&&!X){vector<int>s;for(U128 z=R;z;z&=z-1)s.push_back(lo128(z));out.push_back(s);return;}int pivot=-1,best=-1;for(U128 z=P0|X;z;z&=z-1){int v=lo128(z),a=pc128(P0&adj[v]);if(a>best)best=a,pivot=v;}U128 cand=pivot<0?P0:(P0&~adj[pivot]);while(cand){U128 b=cand&-cand;cand-=b;int v=lo128(b);maxcliques(R|b,P0&adj[v],X&adj[v],out);P0&=~b;X|=b;}}
int addconstraint(int kind,int id,int level,vector<int> s){int j=constraints.size();constraints.push_back({kind,id,level});for(int t:s)watchers[t].push_back(j);return j;}
void prep(int mask){
 int k=0;for(int a=0;a<=5;a++)for(int b=0;b<=5-a;b++){ht[k][0]=a;ht[k][1]=b;ht[k++][2]=5-a-b;}assert(k==21);
 k=0;for(int a=0;a<3;a++)for(int b=a;b<3;b++)epidx[a][b]=epidx[b][a]=k++;
 for(int w=0;w<243;w++){all.set(w);int z=w,h[3]={};for(int p=0;p<5;p++){int c=z%3;z/=3;wordcol[w][p]=c;cm[p][c].set(w);h[c]++;}int j=histid(h[0],h[1],h[2]);wordhist[w]=j;hm[j].set(w);em[epidx[wordcol[w][0]][wordcol[w][4]]].set(w);for(int a=0;a<5;a++)for(int b=0;b<5;b++)pm[a][b][wordcol[w][a]][wordcol[w][b]].set(w);}
 P p={0,1,2,3,4};vector<array<V,5>> raw;set<V> vs;do{perms.push_back(p);array<V,5>w;for(int j=0;j<5;j++){w[j]={j?p[j-1]:-1,p[j],j<4?p[j+1]:-1};vs.insert(w[j]);}raw.push_back(w);}while(next_permutation(p.begin(),p.end()));views.assign(vs.begin(),vs.end());assert(views.size()==100);map<V,int> ix;int mi=0;for(int v=0;v<100;v++){ix[views[v]]=v;if(views[v][0]>=0&&views[v][2]>=0){int j=interior.size();if(j==3||j==12)mark[mi++]=v;interior.push_back(v);}}assert(mi==2&&mask==4104); // explicit rep6, no silently mismatched mark masks
 for(int s=0;s<120;s++){fill(pos[s],pos[s]+100,-1);array<int,5>w;for(int j=0;j<5;j++){int v=ix[raw[s][j]];w[j]=v;stars[v].push_back(s);pos[s][v]=j;}seats.push_back(w);}
 int nedge=0;for(int s=0;s<120;s++)for(int t=s+1;t<120;t++){vector<int>sh;for(int v:seats[s])if(pos[t][v]>=0)sh.push_back(v);if(sh.empty())continue;nedge++;adj[s]|=U128(1)<<t;adj[t]|=U128(1)<<s;assert(sh.size()<=2);if(sh.size()==2)edges.push_back({s,t,pos[s][sh[0]],pos[s][sh[1]],pos[t][sh[0]],pos[t][sh[1]]});}assert(nedge==1260&&edges.size()==240);
 for(int v=0;v<100;v++){assert(stars[v].size()==6);addclique(stars[v],v);}
 vector<vector<int>> allcl;maxcliques(0,(U128(1)<<120)-1,0,allcl);sort(allcl.begin(),allcl.end());int counts[7]={};for(auto s:allcl){assert(s.size()>=4&&s.size()<=6);counts[s.size()]++;if(s.size()==6){int n=0;for(int v=0;v<100;v++)n+=s==stars[v];assert(n==1);continue;}addclique(s,-1);auto&q=cliques.back();vector<int> mult;for(auto&x:q.shared)mult.push_back(x.at.size());sort(mult.begin(),mult.end());assert((s.size()==4&&mult==vector<int>{2,2,3,3})||(s.size()==5&&mult==vector<int>{3,3,3,3,3}));}assert(counts[4]==240&&counts[5]==24&&counts[6]==100&&cliques.size()==364);
 auto orb=[&](vector<string>A,vector<string>D,int expected){set<pair<vector<int>,vector<int>>> out;for(P p:perms)for(int rev=0;rev<2;rev++){vector<int>a,b;for(int j=0;j<2;j++)for(string w:j?D:A){if(rev)reverse(w.begin(),w.end());P t;for(int i=0;i<5;i++)t[i]=p[w[i]-'0'];int s=lower_bound(perms.begin(),perms.end(),t)-perms.begin();assert(s<120);(j?b:a).push_back(s);}sort(a.begin(),a.end());sort(b.begin(),b.end());if(b<a)swap(a,b);out.emplace(a,b);}assert(int(out.size())==expected);for(auto&[a,b]:out){int d[100]={};for(int s:a)for(int v:seats[s])d[v]++;for(int s:b)for(int v:seats[s])d[v]--;for(int x:d)assert(!x);trades.push_back({a,b});}};
 orb({"02341","10243","12034","20431"},{"02431","10234","12043","20341"},30);
 orb({"03142","04231","13240","14032","23041","24130"},{"03241","04132","13042","14230","23140","24031"},10);
 // kind 0 colour consensus, 1 two-shared-view arc, 2 endpoint nonconstancy,
 // 3 cheap clique support, 4 joint clique support, 5 short trades.
 for(int v=0;v<100;v++){int j=addconstraint(0,v,0,stars[v]);vwatch[v].push_back(j);}
 for(int i=0;i<(int)edges.size();i++){auto e=edges[i];addconstraint(1,i,1,{e.s,e.t});}
 for(int v:interior)if(v!=mark[0]&&v!=mark[1])addconstraint(2,v,1,stars[v]);
 for(int i=0;i<(int)cliques.size();i++)addconstraint(3,i,2,cliques[i].s);
 for(int i=0;i<(int)cliques.size();i++)addconstraint(4,i,3,cliques[i].s);
 for(int i=0;i<(int)trades.size();i++){auto s=trades[i].a;s.insert(s.end(),trades[i].b.begin(),trades[i].b.end());addconstraint(5,i,4,s);}
}
// All tight Hall sets occupy their whole union, hence ban those labels from
// rows outside. Necessity alone proves soundness; no matching theorem needed.
bool hall(int n,U a[6],U ban[6]){bool easy=true;for(int i=0;i<n;i++){if(!a[i])return false;if(pc(a[i])<n)easy=false;}if(easy)return true;U u[64]={};for(int m=1;m<(1<<n);m++){int k=lo(m);u[m]=u[m&(m-1)]|a[k];int p=pc(u[m]),q=pc(m);if(p<q)return false;if(p==q&&m+1!=(1<<n))for(int j=0;j<n;j++)if(!(m>>j&1))ban[j]|=u[m];}return true;}
struct State{B w[120];U H[120];uint8_t D[100];};
struct Counters{uint64_t nodes=0,steps[6]{},fails[6]{},changes[6]{},jointLeaves=0;};
struct Engine{
 State& st;Counters& stats;int cap,mode;array<deque<int>,5> queues;vector<uint8_t> in;int kind=0;
 Engine(State&s,Counters&c,int cap,int mode):st(s),stats(c),cap(cap),mode(mode),in(constraints.size()){}
 bool enabled(const Constraint&q){if(q.kind==3&&cliques[q.id].central<0&&!(mode&1))return false;if(q.kind==4&&(!(mode&2)||cap<=1))return false;if(q.kind==4&&cliques[q.id].central<0&&!(mode&1))return false;if(q.kind==5&&!(mode&4))return false;return true;}
 void enq(int j){if(!in[j]&&enabled(constraints[j])){in[j]=1;queues[constraints[j].level].push_back(j);}}
 void touch(int s){for(int j:watchers[s])enq(j);}
 bool narrow(int s,B b){B q=st.w[s]&b;if(q.eq(st.w[s]))return q.any();if(!q.any())return false;st.w[s]=q;st.H[s]=types(q);assert(st.H[s]);stats.changes[kind]++;touch(s);return true;}
 bool view(int v){U d=st.D[v];for(int s:stars[v])d&=colors(st.w[s],pos[s][v]);if(!d)return false;st.D[v]=d;for(int s:stars[v])if(!narrow(s,cwords(d,pos[s][v])))return false;return true;}
 bool pairarc(int i){auto e=edges[i];B A=st.w[e.s],D=st.w[e.t],a,b;for(int c=0;c<3;c++)for(int d=0;d<3;d++){B x=A&pm[e.a][e.b][c][d],y=D&pm[e.c][e.d][c][d];if(!x.any()||!y.any())continue;U hx=types(x),hy=types(y);if(pc(hy)==1)x=x&~hm[lo(hy)];if(pc(hx)==1)y=y&~hm[lo(hx)];a.add(x);b.add(y);}return narrow(e.s,a)&&narrow(e.t,b);}
 bool unmarked(int v){int count=0,last=-1;U common=0;for(int s:stars[v]){U m=0;for(int h=0;h<6;h++)if((st.w[s]&em[h]).any())m|=1u<<h;assert(m);if(pc(m)!=1){last=s;continue;}if(common&&common!=m)return true;common=m;count++;}if(count==6)return false;if(count==5)return narrow(last,~em[lo(common)]);return true;}
 bool clique(int qi,bool strong){auto&q=cliques[qi];int n=q.s.size();B orig[6],sup[6];for(int i=0;i<n;i++)orig[i]=st.w[q.s[i]];
  vector<const Shared*> sel;int prod=1;
  if(!strong){if(q.central>=0&&pc(st.D[q.central])>1)for(auto&x:q.shared)if(x.v==q.central){sel.push_back(&x);prod=pc(st.D[x.v]);break;}}
  else{vector<const Shared*> cand;for(auto&x:q.shared)if(pc(st.D[x.v])>1)cand.push_back(&x);sort(cand.begin(),cand.end(),[&](auto*a,auto*b){if(a->at.size()!=b->at.size())return a->at.size()>b->at.size();int x=pc(st.D[a->v]),y=pc(st.D[b->v]);if(x!=y)return x<y;return a->v<b->v;});for(auto*x:cand){int d=pc(st.D[x->v]);if(prod*d<=cap){prod*=d;sel.push_back(x);}}
   // Cheap stage already considered the only shared colour in this case.
   if(sel.empty()||(sel.size()==1&&q.central==sel[0]->v))return true;
  }
  auto rec=[&](auto&&self,int j,const B inw[6])->bool{if(j==(int)sel.size()){stats.jointLeaves+=strong;U a[6]{},ban[6]{};for(int i=0;i<n;i++)a[i]=types(inw[i]);if(!hall(n,a,ban))return false;bool done=true;for(int i=0;i<n;i++){sup[i].add(ban[i]?inw[i]&~hwords(ban[i]):inw[i]);done&=sup[i].eq(orig[i]);}return done;}
   auto*x=sel[j];for(U d=st.D[x->v];d;d&=d-1){int c=lo(d);B y[6];copy(inw,inw+n,y);bool ok=true;for(auto [i,p]:x->at){y[i]=y[i]&cm[p][c];if(!y[i].any()){ok=false;break;}}if(ok&&self(self,j+1,y))return true;}return false;};
  if(rec(rec,0,orig))return true;for(int i=0;i<n;i++)if(!narrow(q.s[i],sup[i]))return false;return true;
 }
 using Q=bitset<1024>;
 Q conv(Q a,U t){Q b;for(;t;t&=t-1){int h=lo(t);b|=a<<(32*ht[h][0]+ht[h][1]);}return b;}
 bool trade(int i){auto&t=trades[i];Q sum[2];for(int j=0;j<2;j++){sum[j][0]=1;for(int s:j?t.b:t.a)sum[j]=conv(sum[j],st.H[s]);}Q both=sum[0]&sum[1];if(both.none())return false;for(int j=0;j<2;j++){if(both==sum[j])continue;auto&ss=j?t.b:t.a;for(int s:ss)if(pc(st.H[s])>1){Q z;z[0]=1;for(int u:ss)if(u!=s)z=conv(z,st.H[u]);U allowed=0;for(U a=st.H[s];a;a&=a-1){int h=lo(a);if(((z<<(32*ht[h][0]+ht[h][1]))&both).any())allowed|=1u<<h;}if(!narrow(s,hwords(allowed)))return false;}}return true;}
 bool run(){while(true){int lev=0;while(lev<5&&queues[lev].empty())lev++;if(lev==5)return true;int j=queues[lev].front();queues[lev].pop_front();in[j]=0;auto q=constraints[j];kind=q.kind;stats.steps[kind]++;bool ok;switch(kind){case 0:ok=view(q.id);break;case 1:ok=pairarc(q.id);break;case 2:ok=unmarked(q.id);break;case 3:ok=clique(q.id,false);break;case 4:ok=clique(q.id,true);break;case 5:ok=trade(q.id);break;default:abort();}if(!ok){stats.fails[kind]++;return false;}}}
 bool init(const string&w){for(int v=0;v<100;v++)st.D[v]=w[v]=='-'?7:1u<<(w[v]-'0');for(int s=0;s<120;s++){B b=all;for(int p=0;p<5;p++)b=b&cwords(st.D[seats[s][p]],p);assert(b.any());st.w[s]=b;st.H[s]=types(b);}for(int i=0;i<(int)constraints.size();i++)enq(i);return run();}
 bool branch(bool hist,int j,U value){if(hist){if(!narrow(j,hm[lo(value)]))return false;}else{st.D[j]=value;for(int s:stars[j])if(!narrow(s,cm[pos[s][j]][lo(value)]))return false;}return run();}
};
// Verify full assignment directly, independent of propagation, including exact marks.
bool literal(const State&s,string&w){w.clear();for(int v=0;v<100;v++){if(pc(s.D[v])!=1)return false;w+=char('0'+lo(s.D[v]));}int h[120],ep[120];for(int i=0;i<120;i++){int c[3]={};for(int v:seats[i])c[w[v]-'0']++;h[i]=histid(c[0],c[1],c[2]);ep[i]=epidx[w[seats[i][0]]-'0'][w[seats[i][4]]-'0'];}for(int i=0;i<120;i++)for(U128 z=adj[i];z;z&=z-1)if(h[i]==h[lo128(z)])return false;for(int v:interior){int e=ep[stars[v][0]];bool same=true;for(int i:stars[v])same&=e==ep[i];if(same!=(v==mark[0]||v==mark[1]))return false;}return true;}
// 0=excluded, 1=literal witness, 2=budget exhausted. An excluded node
// must either contradict a necessary constraint or exhaust every child.
int dfs(State&s,Counters&c,uint64_t budget,int cap,int mode,string&wit){if(budget&&c.nodes>=budget)return 2;c.nodes++;int best=99,score=-1,j=-1;bool ish=false;
 for(int v=0;v<100;v++){int n=pc(s.D[v]);if(n<2)continue;int q=0;for(int i:stars[v]){q+=21-pc(s.H[i]);for(int u:seats[i])if(u!=v)q+=3-pc(s.D[u]);}if(n<best||(n==best&&q>score))best=n,score=q,j=v,ish=false;}
 for(int i=0;i<120;i++){int n=pc(s.H[i]);if(n<2||n>best)continue;int q=0;for(int v:seats[i])q+=6*(3-pc(s.D[v]));if(n<best||(n==best&&q>score))best=n,score=q,j=i,ish=true;}
 if(j<0){if(literal(s,wit))return 1;return 0;}
 U values=ish?s.H[j]:s.D[j];for(U a=values;a;a&=a-1){if(budget&&c.nodes>=budget)return 2;U b=a&-a;State t=s;Engine e(t,c,cap,mode);if(!e.branch(ish,j,b))continue;int r=dfs(t,c,budget,cap,mode,wit);if(r)return r;}return 0;}
int main(int argc,char**argv){if(argc<8){cerr<<"usage: clique35 words out start end budget cap mode [rootonly]\n";return 2;}int start=stoi(argv[3]),end=stoi(argv[4]);uint64_t budget=stoull(argv[5]);int cap=stoi(argv[6]),mode=stoi(argv[7]),rootonly=argc>8?stoi(argv[8]):0;prep(4104);ifstream f(argv[1]);assert(f);vector<int> ids;vector<string> words;int id,k=0;string w;while(f>>id>>w){assert(w.size()==100);if(k>=start&&k<end){ids.push_back(id);words.push_back(w);}k++;}assert(end<=k&&start>=0&&start<=end);ofstream o(argv[2]);assert(o);vector<Counters> cc(ids.size());vector<int> result(ids.size());vector<string>wits(ids.size());vector<int> rootpass(ids.size());
 #pragma omp parallel for schedule(dynamic,8)
 for(int i=0;i<(int)ids.size();i++){State s;Engine e(s,cc[i],cap,mode);if(!e.init(words[i]))result[i]=0;else{rootpass[i]=1;result[i]=rootonly?2:dfs(s,cc[i],budget,cap,mode,wits[i]);}}
 uint64_t counts[3]{},root=0;Counters total;for(int i=0;i<(int)ids.size();i++){counts[result[i]]++;root+=rootpass[i];total.nodes+=cc[i].nodes;total.jointLeaves+=cc[i].jointLeaves;for(int j=0;j<6;j++){total.steps[j]+=cc[i].steps[j];total.fails[j]+=cc[i].fails[j];total.changes[j]+=cc[i].changes[j];}o<<ids[i]<<' '<<result[i]<<' '<<rootpass[i]<<' '<<cc[i].nodes;if(result[i]==1)o<<' '<<wits[i];o<<'\n';}cout<<"range "<<start<<" "<<end<<" excluded "<<counts[0]<<" witness "<<counts[1]<<" unresolved "<<counts[2]<<" rootpass "<<root<<" nodes "<<total.nodes<<" jointLeaves "<<total.jointLeaves<<"\n";for(int j=0;j<6;j++)cout<<"kind "<<j<<" steps "<<total.steps[j]<<" fails "<<total.fails[j]<<" changes "<<total.changes[j]<<"\n";
}
