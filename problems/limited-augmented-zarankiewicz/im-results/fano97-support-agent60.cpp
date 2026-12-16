#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
using namespace std;
constexpr int N=39;
struct Edge{int u,v;U uv;vector<U> patterns;};
vector<Edge> edges; int cell[N],hole[63]; long long nodes=0,leaves=0,matchingNodes=0,propagations=0,isolated=0; int target=18;
U one(int i){return U(1)<<i;}
int first(U x){return countr_zero(x);}
bool matching(U S,const array<U,N>& adj){++matchingNodes;if(!S)return true;int v=-1,deg=N;for(U X=S;X;X&=X-1){int u=first(X);int d=popcount(adj[u]&S);if(d<deg){v=u;deg=d;if(d<=1)break;}}if(deg==0)return false;for(U X=adj[v]&S;X;X&=X-1)if(matching(S^one(v)^one(first(X)),adj))return true;return false;}
// All edges compatible with a prospective support that contains S and is within A.
array<U,N> live(U S,U A,const vector<int>& prev,vector<int>& next){array<U,N> adj{};for(int e:prev){auto &q=edges[e];if((q.uv&A)!=q.uv)continue;bool ok=true;for(U p:q.patterns)if((p&S)==p){ok=false;break;}if(!ok)continue;next.push_back(e);adj[q.u]|=one(q.v);adj[q.v]|=one(q.u);}return adj;}
bool dfs(U S,U A,vector<int> P){++nodes;if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" leaves "<<leaves<<"\n";if(popcount(A)<target||popcount(S)>target)return false;array<U,N> adj{};
while(true){vector<int> next;next.reserve(P.size());adj=live(S,A,P,next);P.swap(next);U A2=A,S2=S;
for(U X=A;X;X&=X-1){int v=first(X);U ns=adj[v];if(!ns){if(S&one(v)){++isolated;return false;}A2&=~one(v);}else if((S&one(v))&&has_single_bit(ns))S2|=ns;}
if(popcount(A2)<target||popcount(S2)>target)return false;
// A selected vertex of live degree one must be matched to its unique neighbor.
// Freeze this pair for matching feasibility, deleting incident alternatives.
U locked=0;array<U,N> frozen{};
for(U X=S;X;X&=X-1){int u=first(X);if(has_single_bit(adj[u])){int v=first(adj[u]);if((frozen[u]&&frozen[u]!=one(v))||(frozen[v]&&frozen[v]!=one(u)))return false;frozen[u]=one(v);frozen[v]=one(u);locked|=one(u)|one(v);}}
// Forced pairs forbid every residual pattern. If only one cell remains missing,
// that cell is excluded in every completion of this support.
if(locked){for(int e:P){auto &q=edges[e];if(frozen[q.u]!=one(q.v))continue;for(U pat:q.patterns){U rem=pat&~S2;if(!rem)return false;if(has_single_bit(rem))A2&=~rem;}}}
if((S2&A2)!=S2||popcount(A2)<target)return false;
size_t before=P.size();if(locked)P.erase(remove_if(P.begin(),P.end(),[&](int e){auto &q=edges[e];return (frozen[q.u]&&frozen[q.u]!=one(q.v))||(frozen[q.v]&&frozen[q.v]!=one(q.u));}),P.end());
if(A2==A&&S2==S&&P.size()==before)break;
A=A2;S=S2;++propagations;}
if(popcount(S)==target||popcount(A)==target){U X=popcount(S)==target?S:A;vector<int> p;auto a=live(X,X,P,p);++leaves;if(matching(X,a)){cout<<"witness support:";for(int i=0;i<N;++i)if(X&one(i))cout<<" "<<cell[i];cout<<endl;return true;}return false;}
// A greedy independent set gives a vertex-cover upper bound on matching size.
if(popcount(A)<=28){U R=A;int independent=0;while(R){int u=-1,d=N;for(U X=R;X;X&=X-1){int v=first(X),k=popcount(adj[v]&R);if(k<d){u=v;d=k;if(d==0)break;}}++independent;R&=~(one(u)|adj[u]);}if(popcount(A)-independent<target/2)return false;}
// Selected vertices with singleton partners must not compete for the same partner.
U forced=0;for(U X=S;X;X&=X-1){int v=first(X);if(has_single_bit(adj[v])){if(forced&adj[v])return false;forced|=adj[v];}}
// Branch on the undecided vertex adjacent to most selected vertices and involved in many forbidden patterns.
int v=-1,score=-1;for(U X=A&~S;X;X&=X-1){int u=first(X);int s=3*popcount(adj[u]&S)+popcount(adj[u]);if(s>score){v=u;score=s;}}if(v<0)abort();
return dfs(S|one(v),A,P)||dfs(S,A&~one(v),move(P));}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);array<int,9> row={3,5,6,25,97,42,82,76,52};int n=0;fill(hole,hole+63,-1);for(int c=0;c<63;++c)if(!(row[c/7]>>(c%7)&1)){hole[c]=n;cell[n++]=c;}if(n!=N)abort();
auto mask=[&](initializer_list<int> cells){U m=0;for(int c:cells)if(hole[c]>=0)m|=one(hole[c]);return m;};for(int a=0;a<N;++a)for(int b=a+1;b<N;++b){int i=cell[a]/7,j=cell[a]%7,p=cell[b]/7,q=cell[b]%7;Edge e={a,b,one(a)|one(b),{}};if(i!=p&&j!=q)e.patterns.push_back(mask({7*i+q,7*p+j}));for(int k=0;k<9;++k)if(k!=i&&k!=p)for(int l=0;l<7;++l)if(l!=j&&l!=q)e.patterns.push_back(mask({7*k+l,7*k+j,7*k+q,7*i+l,7*p+l}));for(U &m:e.patterns)m&=~e.uv;sort(e.patterns.begin(),e.patterns.end());if(e.patterns[0]==0)continue;vector<U> keep;for(U m:e.patterns){bool redundant=false;for(U z:keep)if((z&m)==z){redundant=true;break;}if(!redundant)keep.push_back(m);}e.patterns.swap(keep);edges.push_back(e);}
vector<int> p;for(int e=0;e<(int)edges.size();++e)p.push_back(e);cout<<"candidates "<<edges.size()<<" target "<<target<<endl;
// Derive the entire 24-element group from permutations of the outside columns.
// A permutation of K4 edges permutes its three perfect matchings and hence L.
vector<array<int,N>> group;array<int,4> perm={3,4,5,6};do{array<int,7> col{};for(int i=0;i<4;++i)col[i+3]=perm[i];for(int i=0;i<3;++i){int u=col[3],v=col[4+i];int w=0;for(int j=0;j<3;++j)if(((row[3+2*j]>>u&1)&&(row[3+2*j]>>v&1))||((row[4+2*j]>>u&1)&&(row[4+2*j]>>v&1)))w=j;col[i]=w;}array<int,9> rp{};for(int i=0;i<9;++i){int m=0;for(int j=0;j<7;++j)if(row[i]>>j&1)m|=1<<col[j];auto it=find(row.begin(),row.end(),m);if(it==row.end())abort();rp[i]=it-row.begin();}array<int,N> g{};for(int i=0;i<N;++i){g[i]=hole[7*rp[cell[i]/7]+col[cell[i]%7]];if(g[i]<0)abort();}group.push_back(g);}while(next_permutation(perm.begin(),perm.end()));
// Each nonempty matching has an edge whose image can be sent to a canonical orbit representative.
vector<int> reps;for(int e:p){auto &q=edges[e];U mn=q.uv;for(auto &g:group)mn=min(mn,one(g[q.u])|one(g[q.v]));if(mn==q.uv)reps.push_back(e);}cout<<"group "<<group.size()<<" roots "<<reps.size()<<endl;
int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):(int)reps.size();bool yes=false;
for(int r=begin;r<end;++r){int e=reps.at(r);auto &q=edges[e];vector<int> qP;for(int a:p)if(a==e||!(edges[a].uv&q.uv))qP.push_back(a);long long n0=nodes,l0=leaves;yes=dfs(q.uv,one(N)-1,move(qP));cout<<"root "<<r<<" pair "<<cell[q.u]<<","<<cell[q.v]<<" result "<<yes<<" nodes "<<nodes-n0<<" leaves "<<leaves-l0<<endl;if(yes)break;}
cout<<"result "<<yes<<" nodes "<<nodes<<" leaves "<<leaves<<" matchingNodes "<<matchingNodes<<" propagations "<<propagations<<" isolated "<<isolated<<endl;}
