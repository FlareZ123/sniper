// Exact triangle-free orientation search, solver-free, n <= 20.
// Input lines: n N[0] ... N[n-1] (decimal undirected adjacency bitmasks).
#include <bits/stdc++.h>
using namespace std; using U=uint32_t; using B=__uint128_t;
struct Term { B p,n; }; struct Cycle { U mask; Term t; };
int n; U ALL; vector<U> adj; vector<vector<int>> ix; vector<pair<int,int>> edges; vector<int> path; vector<Cycle> cycles;
vector<vector<Term>> clauses; vector<U> selected; B solP,solN; uint64_t nodes;
void extend(int s,U mask){int v=path.back();U choices=adj[v]&~mask&~((1u<<(s+1))-1);while(choices){int w=__builtin_ctz(choices);choices&=choices-1;U con=adj[w]&mask&~(1u<<v);if(con){if(con==(1u<<s)&&path.size()>=3&&path[1]<w){Term t{0,0};auto edge=[&](int a,int b){int x=ix[a][b];assert(x);if(x>0)t.p|=B(1)<<(x-1);else t.n|=B(1)<<(-x-1);};for(int j=1;j<(int)path.size();j++)edge(path[j-1],path[j]);edge(v,w);edge(w,s);cycles.push_back({mask|(1u<<w),t});}}else {path.push_back(w);extend(s,mask|(1u<<w));path.pop_back();}}}
bool sat(B P,B N){++nodes;int best=INT_MAX,bi=-1;for(int i=0;i<(int)clauses.size();i++){int ct=0;bool done=false;for(auto t:clauses[i]){if((t.p&N)||(t.n&P))continue;if((t.p&~P)==0&&(t.n&~N)==0){done=true;break;}ct++;}if(done)continue;if(!ct)return false;if(ct<best){best=ct;bi=i;}}if(bi<0){solP=P;solN=N;return true;}for(auto t:clauses[bi])if(!(t.p&N)&&!(t.n&P)){assert((t.p&~P)||(t.n&~N));if(sat(P|t.p,N|t.n))return true;}return false;}
void addclause(U s){vector<Term> cl;for(auto c:cycles)if((c.mask&s)==c.mask||(c.mask&s)==0){cl.push_back(c.t);cl.push_back({c.t.n,c.t.p});}clauses.push_back(move(cl));selected.push_back(s);}
// All unassigned edges are chosen negative. Count directed chordless cycles
// inside every subset via the integer subset-zeta transform.
void zeta(vector<int>& cnt){for(int b=0;b<n;b++)for(U s=0;s<(1u<<n);s+=2u<<b)for(U x=s;x<s+(1u<<b);x++)cnt[x+(1u<<b)]+=cnt[x];}
bool acyclic(U s,const vector<U>&in){while(s){U q=s;while(q){U bit=q&-q;int v=__builtin_ctz(bit);if(!(in[v]&s)){s^=bit;break;}q^=bit;}if(!q)return false;}return true;}
// Return a valid partition mask, or UINT32_MAX for a verified counterexample.
U findcolor(B P){vector<int>cnt(1u<<n);for(auto c:cycles)if((c.t.p&~P)==0&&(c.t.n&P)==0 || (c.t.n&~P)==0&&(c.t.p&P)==0)++cnt[c.mask];zeta(cnt);for(U s=0;s<(1u<<(n-1));s++)if(!cnt[s]&&!cnt[ALL^s])return s;return UINT32_MAX;}
void confirm(B P){vector<U>in(n);for(size_t j=0;j<edges.size();j++){auto [u,v]=edges[j];if(!(P&(B(1)<<j)))swap(u,v);in[v]|=1u<<u;}for(U s=0;s<(1u<<(n-1));s++)assert(!(acyclic(s,in)&&acyclic(ALL^s,in)));cout<<"WITNESS "<<n;for(int v=0;v<n;v++)cout<<' '<<in[v];cout<<'\n';}
bool check(){ALL=(1u<<n)-1;ix.assign(n,vector<int>(n));edges.clear();cycles.clear();for(int i=0;i<n;i++){assert(!(adj[i]&~ALL)&&!(adj[i]&(1u<<i)));for(int j=i+1;j<n;j++){assert(bool(adj[i]&(1u<<j))==bool(adj[j]&(1u<<i)));if(adj[i]&(1u<<j)){assert(!(adj[i]&adj[j]));int id=edges.size()+1;assert(id<=128);edges.push_back({i,j});ix[i][j]=id;ix[j][i]=-id;}}}for(int i=0;i<n;i++){path={i};extend(i,1u<<i);}vector<int>cnt(1u<<n);for(auto c:cycles)++cnt[c.mask];zeta(cnt);
 vector<pair<int,U>> rank;for(U s=0;s<(1u<<(n-1));s++)rank.push_back({cnt[s]+cnt[ALL^s],s});partial_sort(rank.begin(),rank.begin()+min(2000,(int)rank.size()),rank.end());int mn=rank[0].first;if(!mn){cout<<"PASS forest "<<rank[0].second<<'\n';return true;}
 clauses.clear();selected.clear();int lim=min(2000,(int)rank.size());for(int i=0;i<lim;i++){if(i>=64&&rank[i].first>mn+2)break;addclause(rank[i].second);assert(clauses.back().size()==2u*rank[i].first);}nodes=0;int rounds=0;
 while(sat(B(1),0)){++rounds;U s=findcolor(solP);if(s==UINT32_MAX){confirm(solP);return false;}assert(find(selected.begin(),selected.end(),s)==selected.end());addclause(s);}
 cout<<"PASS exact cycles="<<cycles.size()<<" clauses="<<clauses.size()<<" rounds="<<rounds<<" nodes="<<nodes<<'\n';return true;}
int main(){uint64_t total=0,passed=0,witnesses=0;while(cin>>n){assert(n>=3&&n<=20);adj.resize(n);for(U &x:adj)cin>>x;assert(cin);++total;bool ok=check();passed+=ok;witnesses+=!ok;cout.flush();}cerr<<"DONE total="<<total<<" excluded="<<passed<<" witnesses="<<witnesses<<'\n';return witnesses?1:0;}
