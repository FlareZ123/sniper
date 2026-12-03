// On-demand wide-state automaton with exact occupied-coordinate constraints.
#include <bits/stdc++.h>
#define main prior_main
#include "exclusive_m4_scalar_window_agent31.cpp"
#undef main
const string abc="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
using State=uint64_t;
int dig(char c){auto i=abc.find(c);assert(i!=string::npos);return i;}
P parsep(string s){P p{};for(int i=0;i<5;i++)p[i]=dig(s[i]);return p;}
struct G {
 int h,n,m=0;vector<pair<int,int>> D;vector<vector<int>> adj;vector<vector<char>> edge;bool connected=false;
 G(int h,vector<pair<int,int>> D):h(h),n(2*h),D(move(D)),adj(n),edge(n,vector<char>(n)){set<pair<int,int>> d(this->D.begin(),this->D.end());assert(d.size()==this->D.size());for(auto[k,i]:d)assert((k==0||k==1||k==4)&&i>=0&&i+k<h);for(int k:{0,1,4})for(int i=0;i<h-k;i++)if(!d.count({k,i})){int j=h+i+k;adj[i].push_back(j);adj[j].push_back(i);edge[i][j]=edge[j][i]=1;m++;}vector<char> vis(n);vector<int> q{0};vis[0]=1;for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!vis[j])vis[j]=1,q.push_back(j);connected=(int)q.size()==n;}
 bool side(int v)const{return v>=h;}
};
G readg(string s){vector<pair<int,int>> D;assert(s.size()%2==1);for(int i=1;i<(int)s.size();i+=2)D.push_back({dig(s[i]),dig(s[i+1])});return G(dig(s[0]),D);}
string codeg(G const&g){assert(g.h<62);string s(1,abc[g.h]);for(auto[k,i]:g.D)s+=string(1,abc[k])+abc[i];return s;}
G pad(G const&g,int w){auto D=g.D;for(auto&[d,i]:D)i+=w-4;return G(g.h+2*(w-4),D);}
G reflect(G const&g){auto D=g.D;for(auto&[d,i]:D)i=g.h-1-i-d;sort(D.begin(),D.end());return G(g.h,D);}
G glue(G const&a,G const&b,int w){auto d=a.D;for(auto[k,i]:b.D)d.push_back({k,i+a.h-w});return G(a.h+b.h-w,d);}
vector<int> decode(P const&p,int w,State s){vector<int>d(2*w-1),x(2*w);for(int i=2*w-2;i>=0;i--)d[i]=s%5,s/=5;assert(!s);for(int i=0;i<w;i++){if(i)x[w+i]=x[i-1]+p[d[2*i-1]];x[i]=x[w+i]-p[d[2*i]];}return x;}
State reverse_state(State s,int w){State r=0;for(int i=0;i<2*w-1;i++)r=5*r+s%5,s/=5;assert(!s);return r;}
vector<State> revset(vector<State>const&s,int w){vector<State>r;for(State x:s)r.push_back(reverse_state(x,w));sort(r.begin(),r.end());return r;}
bool disj(vector<State>const&a,vector<State>const&b){auto i=a.begin(),j=b.begin();while(i!=a.end()&&j!=b.end()){if(*i==*j)return false;if(*i<*j)i++;else j++;}return true;}
struct Exact {
 const G&g;P p;int wi,wo;vector<int>x,ass,nb,idx,F,occ[2];int B,count=0;uint64_t nodes=0,cap;bool unknown=false;unordered_set<State>out;
 Exact(G const&g,P const&p,int wi,int wo,State st,uint64_t cap):g(g),p(p),wi(wi),wo(wo),x(g.n),ass(g.n),nb(g.n),idx(g.n,-1),B((g.n+2)*p[4]+1),cap(cap){assert(wi<=g.h&&wo<=g.h&&wi<=14&&wo<=14&&g.connected);occ[0].assign(2*B+1,-1);occ[1].assign(2*B+1,-1);auto q=decode(p,wi,st);for(int i=0;i<wi;i++){place(i,q[i]);place(g.h+i,q[wi+i]);}}
 void addF(int i){if(idx[i]<0){idx[i]=F.size();F.push_back(i);}}
 void delF(int i){if(idx[i]>=0){int t=idx[i],j=F.back();F[t]=j;idx[j]=t;F.pop_back();idx[i]=-1;}}
 void place(int i,int z){assert(!ass[i]&&abs(z)<B);x[i]=z;ass[i]=1;count++;assert(occ[g.side(i)][B+z]==-1);occ[g.side(i)][B+z]=i;delF(i);for(int j:g.adj[i]){nb[j]++;if(!ass[j])addF(j);}}
 void undo(int i){occ[g.side(i)][B+x[i]]=-1;count--;ass[i]=0;for(int j:g.adj[i]){nb[j]--;if(!nb[j]&&!ass[j])delF(j);}if(nb[i])addF(i);}
 bool allowed(int i,int z){if(abs(z)>=B)return false;bool s=g.side(i);if(occ[s][B+z]>=0)return false;int k=0;for(ll c:p){int q=z+(s?-c:c);if(abs(q)>=B)continue;int j=occ[!s][B+q];if(j>=0){if(!g.edge[i][j])return false;k++;}}return k==nb[i];}
 int color(int d){auto it=find(p.begin(),p.end(),d);assert(it!=p.end());return it-p.begin();}
 void dfs(){if(unknown)return;if(cap&&nodes>=cap){unknown=true;return;}nodes++;if(count==g.n){State w=0;for(int i=g.h-wo;i<g.h;i++){if(i>g.h-wo)w=w*5+color(x[g.h+i]-x[i-1]);w=w*5+color(x[g.h+i]-x[i]);}out.insert(w);return;}
  int best=-1,nBest=6,dBest=-1;P poss{};for(int i:F){int j=-1;for(int k:g.adj[i])if(ass[k]){j=k;break;}assert(j>=0);P q{};int n=0;for(ll c:p){int z=x[j]+(g.side(i)?c:-c);if(allowed(i,z))q[n++]=z;}if(!n)return;int d=nb[i]*4+g.adj[i].size();if(n<nBest||(n==nBest&&d>dBest)){best=i;nBest=n;dBest=d;poss=q;if(n==1)break;}}
  assert(best>=0);for(int j=0;j<nBest;j++){place(best,poss[j]);dfs();undo(best);if(unknown)break;}
 }
};
// Full single-column transition exact on the W+1-cell induced subgraph.
vector<State> fullstep(P const&p,int w,State st){auto q=decode(p,w,st);auto has=[&](int a){return find(p.begin(),p.end(),a)!=p.end();};State mod=1;for(int j=0;j<2*w-3;j++)mod*=5;vector<State>out;for(int c=0;c<5;c++){int u=q[w-1]+p[c];bool ok=true;for(int j=0;j<w;j++)if(u==q[w+j]||has(u-q[j])!=(j==w-1||j==w-4)){ok=false;break;}if(!ok)continue;for(int d=0;d<5;d++){int v=u-p[d];ok=true;for(int j=0;j<w;j++)if(v==q[j]||has(q[w+j]-v)){ok=false;break;}if(ok)out.push_back((st%mod)*25+5*c+d);}}return out;}
vector<string> split(string s){vector<string>v;if(s=="-")return v;stringstream f(s);while(getline(f,s,','))v.push_back(s);return v;}
vector<State> init(P p,int w,uint64_t&nodes){W=4;Automaton a(p);int at;auto S=runword(a,a.initial(),longword(),at);S=runword(a,move(S),word4,at);if(S.empty())return {};unordered_set<State>o;G g(w,{});for(int s:S){Exact e(g,p,4,w,a.states[s],0);e.dfs();nodes+=e.nodes;o.insert(e.out.begin(),e.out.end());}vector<State>t(o.begin(),o.end());sort(t.begin(),t.end());return t;}
bool rank3(P p){using R=array<int,4>;R u{},v{};int r=0;for(int a=-5;a<=5;a++)for(int b=-5;b<=5;b++)for(int c=-5;c<=5;c++)for(int d=-5;d<=5;d++){R w{a,b,c,d};if(!(a||b||c||d)||max(0,-a-b-c-d)+max(0,a)+max(0,b)+max(0,c)+max(0,d)>5||a*p[1]+b*p[2]+c*p[3]+d*p[4])continue;if(!r){u=w;r=1;continue;}if(r==1){bool independent=false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(u[i]*w[j]!=u[j]*w[i])independent=true;if(independent)v=w,r=2;continue;}for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(u[i]*(v[j]*w[k]-v[k]*w[j])-u[j]*(v[i]*w[k]-v[k]*w[i])+u[k]*(v[i]*w[j]-v[j]*w[i]))return true;}return false;}
vector<State> propagate(P p,int w,vector<State>S,string s,uint64_t &nodes){for(string x:split(s)){G g=readg(x);assert(g.h>w&&g.connected);for(auto[d,i]:g.D)assert(i+d>=w&&i<g.h-w);unordered_set<State>out;for(State st:S){if(g.h==w+1&&g.D.empty()){auto t=fullstep(p,w,st);out.insert(t.begin(),t.end());}else{Exact e(g,p,w,w,st,0);e.dfs();assert(!e.unknown);nodes+=e.nodes;out.insert(e.out.begin(),e.out.end());}}S.assign(out.begin(),out.end());sort(S.begin(),S.end());}return S;}
int main(int argc,char**argv){assert(argc==5);set<P>seen;string s,line;for(int f=1;f<=3;f++){ifstream in(argv[f]);assert(in);int n=0;while(getline(in,line)){if(line.empty())continue;assert(line.size()>=5);assert(seen.insert(parsep(line.substr(0,5))).second);n++;}if(f<=2)assert(n==(f==1?141:375));}int previous=seen.size()-516;ifstream in(argv[4]);assert(in);int count=0,nw=0,np=0;uint64_t nodes=0,anchors=0;long long N=0,E=0;set<tuple<int,int,string,string,string>>specs;int w,guard;string l,r,mode;
 while(in>>s>>w>>guard>>l>>r>>mode){assert(s.size()==5&&w>=5&&w<=14&&guard>=0&&guard<=30);P p=parsep(s),rev{};for(int i=0;i<5;i++)rev[i]=p[4]-p[4-i];assert(p[0]==0&&p[4]<=40&&p<=rev&&is_sorted(p.begin(),p.end())&&set<ll>(p.begin(),p.end()).size()==5&&gcd(gcd(p[1],p[2]),gcd(p[3],p[4]))==1&&shortrel(p)&&rank3(p));assert(seen.insert(p).second);int at;size_t last;assert(!dead(p,6,word6,at,last));W=4;Automaton a(p);auto old=runword(a,a.initial(),longword(),at);old=runword(a,move(old),word4,at);assert(!old.empty());auto S=init(p,w,nodes);anchors+=S.size();for(int i=0;i<guard;i++){unordered_set<State>out;for(State st:S){auto t=fullstep(p,w,st);out.insert(t.begin(),t.end());}S.assign(out.begin(),out.end());sort(S.begin(),S.end());}auto L=propagate(p,w,S,l,nodes),R=propagate(p,w,S,r,nodes);if(mode=="word"){assert(r=="-"&&L.empty());nw++;}else{assert(mode=="pair"&&disj(L,revset(R,w)));np++;}specs.emplace(w,guard,l,r,mode);count++;cout<<s<<" "<<L.size()<<" "<<R.size()<<" "<<nodes<<endl;
 }
 for(auto const&[w,g,l,r,mode]:specs){long long b=1376+w-4+g,be=3881+3*(w-4+g),n=mode=="word"?b:2*b-w,e=mode=="word"?be:2*be-(3*w-5);auto words=split(l),v=split(r);words.insert(words.end(),v.begin(),v.end());for(string x:words){auto G=readg(x);assert(G.h>w&&G.connected);for(auto[d,i]:G.D)assert(i+d>=w&&i<G.h-w);n+=G.h-w;e+=G.m-(3*w-5);}N+=n;E+=e+1;}
 cout<<"PASS "<<count<<" targets ("<<nw<<" word, "<<np<<" pair), "<<specs.size()<<" distinct pieces, "<<anchors<<" wide initial anchors, "<<nodes<<" nodes; add "<<2*N<<" vertices "<<E<<" edges; "<<590-previous-count<<" remain\n";
}
