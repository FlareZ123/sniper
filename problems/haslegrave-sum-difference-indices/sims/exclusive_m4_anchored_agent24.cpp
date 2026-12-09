// Exact anchored exclusions, using the previously published fixed-word transfer.
// g++ -O3 -std=c++17 exclusive_m4_anchored_agent24.cpp -o check
// ./check m4_scalar_k5.txt m4_anchored_motifs_agent24.txt m4_anchored_targets_agent24.txt
#define main previous_window_main
#include "exclusive_m4_scalar_window_agent31.cpp"
#undef main

struct FullGraph {
 int h,n,m=0;vector<vector<int>> adj;vector<vector<unsigned char>> edge;
 FullGraph(int h,const vector<pair<int,int>>& del):h(h),n(2*h),adj(n),edge(n,vector<unsigned char>(n)){
  assert(h>4);set<pair<int,int>> D(del.begin(),del.end());assert(D.size()==del.size());
  for(auto [d,i]:D)assert((d==0||d==1||d==4)&&i>=0&&i+d<h&&i+d>=4);
  for(int d:{0,1,4})for(int i=0;i<h-d;i++)if(!D.count({d,i})){int j=h+i+d;adj[i].push_back(j);adj[j].push_back(i);edge[i][j]=edge[j][i]=1;m++;}
  vector<char> seen(n);seen[0]=1;vector<int> q{0};for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!seen[j])seen[j]=1,q.push_back(j);assert((int)q.size()==n);
 }
 bool side(int v)const{return v>=h;}
};
struct Exact {
 const FullGraph& g;P p;vector<int>x,ass,nb,occ[2],F,idx;int B,count=0;uint64_t nodes=0;bool found=false;
 template<class Q> Exact(const FullGraph&g,P p,const Q&q):g(g),p(p),x(g.n),ass(g.n),nb(g.n),idx(g.n,-1),B((g.n+2)*p[4]+1){occ[0].assign(2*B+1,-1);occ[1].assign(2*B+1,-1);for(int i=0;i<4;i++){place(i,q[i]);place(g.h+i,q[4+i]);}}
 void addF(int i){if(idx[i]>=0)return;idx[i]=F.size();F.push_back(i);}
 void delF(int i){if(idx[i]<0)return;int t=idx[i],j=F.back();F[t]=j;idx[j]=t;F.pop_back();idx[i]=-1;}
 void place(int i,int z){assert(!ass[i]&&abs(z)<B);x[i]=z;ass[i]=1;count++;assert(occ[g.side(i)][B+z]==-1);occ[g.side(i)][B+z]=i;delF(i);for(int j:g.adj[i]){nb[j]++;if(!ass[j])addF(j);}}
 void undo(int i){occ[g.side(i)][B+x[i]]=-1;count--;ass[i]=0;for(int j:g.adj[i]){nb[j]--;if(!nb[j]&&!ass[j])delF(j);}if(nb[i])addF(i);}
 bool allowed(int i,int z){if(abs(z)>=B)return false;bool s=g.side(i);if(occ[s][B+z]>=0)return false;int k=0;for(int c:p){int q=z+(s?-c:c);if(abs(q)>=B)continue;int j=occ[!s][B+q];if(j>=0){if(!g.edge[i][j])return false;k++;}}return k==nb[i];}
 void dfs(){if(found)return;nodes++;if(count==g.n){found=true;return;}int best=-1,nBest=6,dBest=-1;P poss{};for(int i:F){int j=-1;for(int k:g.adj[i])if(ass[k]){j=k;break;}assert(j>=0);P q{};int n=0;for(int c:p){int z=x[j]+(g.side(i)?c:-c);if(allowed(i,z))q[n++]=z;}if(!n)return;int d=nb[i]*4+g.adj[i].size();if(n<nBest||(n==nBest&&d>dBest)){best=i;nBest=n;dBest=d;poss=q;if(n==1)break;}}
  assert(best>=0);for(int j=0;j<nBest;j++){place(best,poss[j]);dfs();undo(best);if(found)break;}}
};
const string alphabet="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
int val(char c){auto i=alphabet.find(c);assert(i!=string::npos);return (int)i;}
int main(int argc,char**argv){assert(argc==4);
 auto cat=readp(false,argv[1]);set<P> catalogue(cat.begin(),cat.end()),seen;assert(catalogue.size()==207012);
 ifstream fm(argv[2]),ft(argv[3]);assert(fm&&ft);string s;vector<FullGraph> motifs;long long cells=0,edges=0;
 while(fm>>s){assert(s.size()%2==1);vector<pair<int,int>> D;for(size_t i=1;i<s.size();i+=2)D.push_back({val(s[i]),val(s[i+1])});motifs.emplace_back(val(s[0]),D);cells+=1376-4+motifs.back().h;edges+=3881-7+motifs.back().m+1;}
 assert(motifs.size()==53&&15720+2*cells==163774&&23193+edges==231932);
 uint64_t nodes=0,anchors=0;int num=0;vector<int> used(motifs.size());
 while(ft>>s){assert(s.size()==7);P p{};for(int i=0;i<5;i++)p[i]=val(s[i]);int j=62*val(s[5])+val(s[6]);assert(j>=0&&j<(int)motifs.size());used[j]++;
  assert(seen.insert(p).second&&catalogue.count(p)&&p[0]==0&&p[4]<=40&&shortrel(p));
  int at;size_t last;assert(!dead(p,6,word6,at,last));W=4;Automaton a(p);auto S=runword(a,a.initial(),longword(),at);S=runword(a,move(S),word4,at);
  assert(!S.empty());anchors+=S.size();for(int k:S){Exact e(motifs[j],p,a.pos[k]);e.dfs();assert(!e.found);nodes+=e.nodes;}
  num++;if(num%20==0)cerr<<num<<" "<<nodes<<endl;
 }
 assert(num==141&&all_of(used.begin(),used.end(),[](int x){return x>0;}));cout<<"PASS "<<num<<" palettes; "<<anchors<<" anchored states; "<<nodes<<" exhaustive DFS nodes; 965 remain\n";
}
