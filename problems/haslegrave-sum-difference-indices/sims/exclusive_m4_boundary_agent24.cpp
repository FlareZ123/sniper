// Agent 24: uncapped exact four-cell boundary and reverse-boundary certificate.
// Compile with C++17 and assertions enabled; the inherited finite catalogue
// and transfer are in the adjacent Agent31 programs.
#define main previous_window_main
#include "exclusive_m4_scalar_window_agent31.cpp"
#undef main
#include <unordered_set>
struct BoundaryGraph {
 int h,n,m=0;vector<vector<int>> adj;vector<vector<unsigned char>> edge;
 BoundaryGraph(const Symbol&s):h(s.n),n(2*h),adj(n),edge(n,vector<unsigned char>(n)){
  assert(h>4);set<pair<int,int>> d(s.D.begin(),s.D.end());assert(d.size()==s.D.size());
  for(auto[k,j]:d)assert((k==0||k==1||k==4)&&j>=0&&j+k<h&&j+k>=4&&j<h-4);
  for(int k:{0,1,4})for(int i=0;i<h-k;i++)if(!d.count({k,i})){int j=h+i+k;adj[i].push_back(j);adj[j].push_back(i);edge[i][j]=edge[j][i]=1;m++;}
  vector<char> seen(n);seen[0]=1;vector<int> q{0};for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!seen[j])seen[j]=1,q.push_back(j);assert((int)q.size()==n);
 }
 bool side(int v)const{return v>=h;}
};
ull revword(ull w){ull r=0;for(int i=0;i<7;i++){r=5*r+w%5;w/=5;}assert(w==0);return r;}
vector<int> revset(Automaton&a,const vector<int>&S){vector<int>T;for(int s:S)T.push_back(a.lookup(revword(a.states[s])));sort(T.begin(),T.end());return T;}
struct BoundaryDFS {
 const BoundaryGraph&g;Automaton&a;P p;vector<int>x,ass,nb,idx,F,occ[2],rslot;int B,count=0,right=0;uint64_t nodes=0;bool found=false;const vector<int>*target;vector<pair<int,int>> cand;unordered_set<int> out;
 BoundaryDFS(const BoundaryGraph&g,Automaton&a,int st,const vector<int>*target=nullptr):g(g),a(a),p(a.p),x(g.n),ass(g.n),nb(g.n),idx(g.n,-1),rslot(g.n,-1),B((g.n+2)*p[4]+1),target(target){
  occ[0].assign(2*B+1,-1);occ[1].assign(2*B+1,-1);auto&q=a.pos[st];for(int i=0;i<4;i++){place(i,q[i]);place(g.h+i,q[4+i]);}
  if(target){for(int i=0;i<4;i++){rslot[g.h-4+i]=i;rslot[2*g.h-4+i]=4+i;}for(int i=0;i<g.n;i++)if(ass[i]&&rslot[i]>=0){filter(i,x[i]);right++;}}
 }
 void addF(int i){if(idx[i]<0){idx[i]=F.size();F.push_back(i);}}
 void delF(int i){if(idx[i]>=0){int t=idx[i],j=F.back();F[t]=j;idx[j]=t;F.pop_back();idx[i]=-1;}}
 void place(int i,int z){assert(!ass[i]&&abs(z)<B);x[i]=z;ass[i]=1;count++;assert(occ[g.side(i)][B+z]==-1);occ[g.side(i)][B+z]=i;delF(i);for(int j:g.adj[i]){nb[j]++;if(!ass[j])addF(j);}}
 void undo(int i){occ[g.side(i)][B+x[i]]=-1;count--;ass[i]=0;for(int j:g.adj[i]){nb[j]--;if(!nb[j]&&!ass[j])delF(j);}if(nb[i])addF(i);}
 bool allowed(int i,int z){if(abs(z)>=B)return false;bool s=g.side(i);if(occ[s][B+z]>=0)return false;int k=0;for(ll c:p){int q=z+(s?-c:c);if(abs(q)>=B)continue;int j=occ[!s][B+q];if(j>=0){if(!g.edge[i][j])return false;k++;}}return k==nb[i];}
 void filter(int i,int z){int slot=rslot[i];if(slot<0)return;if(!right){cand.clear();cand.reserve(target->size());for(int t:*target)cand.push_back({t,z-a.pos[t][slot]});}else cand.erase(remove_if(cand.begin(),cand.end(),[&](pair<int,int> q){return a.pos[q.first][slot]+q.second!=z;}),cand.end());}
 bool permitted(int i,int z){int slot=rslot[i];if(slot<0||!right)return true;for(auto[t,q]:cand)if(a.pos[t][slot]+q==z)return true;return false;}
 void dfs(){
  if(target&&found)return;nodes++;if(target&&right&&cand.empty())return;
  if(count==g.n){found=true;if(target){assert(right==8);return;}ull w=0;for(int i=g.h-4;i<g.h;i++){if(i>g.h-4)w=w*5+a.color(x[g.h+i]-x[i-1]);w=w*5+a.color(x[g.h+i]-x[i]);}out.insert(a.lookup(w));return;}
  int best=-1,nBest=6,dBest=-1;P poss{};for(int i:F){int j=-1;for(int k:g.adj[i])if(ass[k]){j=k;break;}assert(j>=0);P q{};int n=0;for(ll c:p){int z=x[j]+(g.side(i)?c:-c);if(allowed(i,z)&&permitted(i,z))q[n++]=z;}if(!n)return;int d=nb[i]*4+g.adj[i].size()+(rslot[i]>=0?8:0);if(n<nBest||(n==nBest&&d>dBest)){best=i;nBest=n;dBest=d;poss=q;if(n==1)break;}}
  assert(best>=0);for(int j=0;j<nBest;j++){bool end=rslot[best]>=0;vector<pair<int,int>> prev;if(end){prev=cand;filter(best,poss[j]);right++;}place(best,poss[j]);dfs();undo(best);if(end){right--;cand=move(prev);}if(target&&found)break;}
 }
};
const string abc="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
int val(char c){auto i=abc.find(c);assert(i!=string::npos);return (int)i;}
vector<int> parsew(string s){vector<int>w;if(s=="-")return w;assert(s.size()%2==0);for(size_t i=0;i<s.size();i+=2)w.push_back(62*val(s[i])+val(s[i+1]));return w;}
vector<int> bstep(Automaton&a,const vector<BoundaryGraph>&G,const vector<Symbol>&sy,const vector<int>&S,int i,uint64_t &nodes){
 if(sy[i].n==5&&sy[i].D.empty())return a.step(S,0);if(sy[i].n==5&&sy[i].D==vector<pair<int,int>>{{4,0}})return a.step(S,1);
 vector<char> seen(a.states.size());vector<int> T;for(int s:S){BoundaryDFS e(G[i],a,s);e.dfs();nodes+=e.nodes;for(int j:e.out)if(!seen[j])seen[j]=1,T.push_back(j);}sort(T.begin(),T.end());return T;
}
vector<int> brun(Automaton&a,const vector<BoundaryGraph>&G,const vector<Symbol>&sy,vector<int>S,const vector<int>&w,uint64_t&nodes){for(int i:w){S=bstep(a,G,sy,S,i,nodes);if(S.empty())break;}return S;}
int main(int argc,char**argv){
 assert(argc>=5);auto cat=readp(false,argv[1]);set<P> catalogue(cat.begin(),cat.end()),seen;assert(catalogue.size()==207012);
 ifstream f0(argv[2]),fm(argv[3]),ft(argv[4]);assert(f0&&fm&&ft);string s;
 while(f0>>s){assert(s.size()==7);P p{};for(int i=0;i<5;i++)p[i]=val(s[i]);assert(seen.insert(p).second);}assert(seen.size()==141);
 vector<Symbol> sy;vector<BoundaryGraph> G;while(fm>>s){assert(s.size()%2==1);Symbol m{val(s[0]),{}};for(size_t i=1;i<s.size();i+=2)m.D.push_back({val(s[i]),val(s[i+1])});sy.push_back(m);G.emplace_back(m);}
 uint64_t nodes=0,anchors=0;int num=0,wc=0,pc=0,bc=0;set<tuple<char,vector<int>,vector<int>>> specs;string l,r;char mode;while(ft>>s>>mode>>l>>r){
  assert(s.size()==5);P p{};for(int i=0;i<5;i++)p[i]=val(s[i]);assert(seen.insert(p).second&&catalogue.count(p)&&p[0]==0&&p[4]<=40&&shortrel(p));
  auto L=parsew(l),R=parsew(r);for(int i:L)assert(i>=0&&i<(int)sy.size());for(int i:R)assert(i>=0&&i<(int)sy.size());specs.insert({mode,L,R});
  int at;size_t last;assert(!dead(p,6,word6,at,last));W=4;Automaton a(p);auto S=runword(a,a.initial(),longword(),at);S=runword(a,move(S),word4,at);assert(!S.empty());anchors+=S.size();
  if(mode=='W'){assert(R.empty());auto T=brun(a,G,sy,S,L,nodes);assert(T.empty());wc++;}
  else if(mode=='P'){auto T=brun(a,G,sy,S,L,nodes),U=revset(a,brun(a,G,sy,S,R,nodes));vector<int> inter;set_intersection(T.begin(),T.end(),U.begin(),U.end(),back_inserter(inter));assert(inter.empty());pc++;}
  else{assert(mode=='B'&&L.size()==1&&R.empty());auto T=revset(a,S);for(int k:S){BoundaryDFS e(G[L[0]],a,k,&T);e.dfs();nodes+=e.nodes;assert(!e.found);}bc++;}
  num++;if(num%20==0)cerr<<num<<" "<<nodes<<endl;
 }
 long long N=0,E=0;for(auto [k,L,R]:specs){long long n=k=='W'?1376:2*1376-4,e=k=='W'?3881:2*3881-7;for(int i:L)n+=G[i].h-4,e+=G[i].m-7;for(int i:R)n+=G[i].h-4,e+=G[i].m-7;N+=n;E+=e+1;}
 cout<<"PASS "<<num<<" targets ("<<wc<<" word, "<<pc<<" paired, "<<bc<<" both), "<<sy.size()<<" motifs, "<<specs.size()<<" specs; "<<anchors<<" initial anchors; "<<nodes<<" exact nodes; graph "<<163774+2*N<<" vertices "<<231932+E<<" edges; "<<965-num<<" remain\n";
}
