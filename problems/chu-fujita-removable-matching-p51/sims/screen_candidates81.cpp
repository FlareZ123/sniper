#define main bridge_main
#include "bridge_atoms81.cpp"
#undef main
#include <omp.h>
#include <atomic>
using EM=uint64_t;
EM EB(int i){return EM(1)<<i;}int ebit(EM m){assert(m);return __builtin_ctzll(m);}int ecnt(EM m){return __builtin_popcountll(m);}
// If a Hamilton cycle of the parent contains both subdivided edges, it
// lifts to a Hamilton cycle of the child. Screen such pairs before extension.
struct PairScreen{
 const Graph&g;vector<Edge> es;array<array<int,MAX>,MAX> ix{};array<EM,3*MAX/2> want{},cover{};int left=0;uint64_t cycles=0,nodes=0;
 PairScreen(const Graph&h):g(h),es(edges(h)){for(int i=0;i<(int)es.size();i++){auto[u,v]=es[i];ix[u][v]=ix[v][u]=i;for(int j=i+1;j<(int)es.size();j++){auto[x,y]=es[j];if(u!=x&&u!=y&&v!=x&&v!=y){want[i]|=EB(j);left++;}}}}
 void mark(EM cyc){cycles++;for(EM a=cyc;a;a&=a-1){int i=ebit(a);EM b=want[i]&cyc&~cover[i];cover[i]|=b;left-=ecnt(b);}assert(left>=0);}
 bool rec(int v,Mask todo,EM path,int first){nodes++;if(!todo){if((g.a[v]&1)&&first<v)mark(path|EB(ix[v][0]));return left==0;}if(!(g.a[0]&todo))return false;Mask allowed=todo|B(v)|1;for(Mask m=todo;m;m&=m-1)if(cnt(g.a[bit(m)]&allowed)<2)return false;Mask a=g.a[v]&todo;for(;a;a&=a-1){int w=bit(a);if(rec(w,todo^B(w),path|EB(ix[v][w]),first))return true;}return false;}
 void run(){Mask all=B(g.n)-1;for(Mask a=g.a[0];a;a&=a-1){int v=bit(a);if(rec(v,all^1^B(v),EB(ix[0][v]),v))break;}}
};
int main(int argc,char**argv){assert(argc>=3);ifstream in(argv[1]);ofstream out(argv[2]);int threads=argc>3?atoi(argv[3]):4;omp_set_num_threads(threads);vector<Graph> gs;int n;while(in>>n){Graph g;g.n=n;for(int i=0;i<3*n/2;i++){int a,b;in>>a>>b;add(g,a,b);}gs.push_back(g);}assert(!gs.empty());n=gs[0].n;assert(n+2<=MAX);bool keep=argc>4;vector<unordered_set<Graph,Hash>> sets(threads), candsets(threads);uint64_t allpairs=0,candidate=0,raw=0,cycles=0,nodes=0,complete=0;atomic<uint64_t> done{0};
 #pragma omp parallel for schedule(dynamic,32) reduction(+:allpairs,candidate,raw,cycles,nodes,complete)
 for(size_t k=0;k<gs.size();k++){auto&g=gs[k];assert(g.n==n);PairScreen s(g);allpairs+=s.left;s.run();candidate+=s.left;cycles+=s.cycles;nodes+=s.nodes;complete+=s.left==0;auto&se=sets[omp_get_thread_num()];for(int i=0;i<(int)s.es.size();i++)for(EM a=s.want[i]&~s.cover[i];a;a&=a-1){auto h=bridge(g,s.es[i],s.es[ebit(a)]);if(keep){auto c=canonical(h);candsets[omp_get_thread_num()].insert(c);if(!hamilton(h)){raw++;se.insert(c);}}else if(!hamilton(h)){raw++;se.insert(canonical(h));}}uint64_t z=++done;if(z%100000==0){
 #pragma omp critical
 {cerr<<"PARENTS "<<z<<"/"<<gs.size()<<endl;}}}
 if(keep){unordered_set<Graph,Hash> cs;for(auto&se:candsets)cs.insert(se.begin(),se.end());ofstream fo(argv[4]);vector<Graph> cg(cs.begin(),cs.end());sort(cg.begin(),cg.end());for(auto&g:cg)writeGraph(fo,g);cerr<<"CANDIDATE_TYPES "<<cg.size()<<endl;}unordered_set<Graph,Hash> seen;for(auto&se:sets)seen.insert(se.begin(),se.end());vector<Graph> hs(seen.begin(),seen.end());sort(hs.begin(),hs.end());uint64_t roots=0,d1=0,d2=0;for(auto&g:hs){writeGraph(out,g);for(int r=0;r<g.n;r++){roots++;if(remmatch(g,r,1))continue;if(remmatch(g,r,3)){d1++;continue;}d2++;cout<<"DEFECT2 n "<<g.n<<" root "<<r<<" graph ";writeGraph(cout,g);cout.flush();}}
 cout<<"SCREEN parent "<<n<<" graphs "<<gs.size()<<" pairs "<<allpairs<<" covered_parents "<<complete<<" candidates "<<candidate<<" nonham_raw "<<raw<<" nonham_types "<<hs.size()<<" cycles "<<cycles<<" path_nodes "<<nodes<<" roots "<<roots<<" defect1 "<<d1<<" defect_ge2 "<<d2<<endl;return 0;}
