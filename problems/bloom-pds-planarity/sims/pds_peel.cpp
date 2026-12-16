#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <unordered_map>
#include <vector>
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
using namespace std;
using U=uint32_t;using Code=uint64_t;
int n;array<U,12>A;
int pc(U x){return popcount(x);}
int first(U x){return countr_zero(x);}
void decode(Code g,int N){A.fill(0);int p=0;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++,p++)if(g>>p&1){A[u]|=1u<<v;A[v]|=1u<<u;}}
Code encode(const vector<U>& cells){Code r=0;int p=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,p++)if(A[first(cells[i])]&cells[j])r|=Code(1)<<p;return r;}
vector<U> refine(vector<U> cells){for(;;){vector<U>nc;for(U S:cells){if(pc(S)==1){nc.push_back(S);continue;}map<uint64_t,U> m;while(S){int u=first(S);S&=S-1;uint64_t k=0;for(U T:cells)k=(k<<4)|pc(A[u]&T);m[k]|=1u<<u;}for(auto [k,t]:m)nc.push_back(t);}if(nc.size()==cells.size())return cells;cells.swap(nc);}}
Code canon_rec(vector<U>cells){cells=refine(move(cells));if((int)cells.size()==n)return encode(cells);int i=0;while(pc(cells[i])==1)i++;U S=cells[i],done=0;Code best=~Code(0);while(S){int u=first(S);U b=1u<<u;S^=b;bool twin=false;for(U T=done;T;T&=T-1){int v=first(T);if((A[u]&~(b|(1u<<v)))==(A[v]&~(b|(1u<<v)))){twin=true;break;}}if(twin)continue;done|=b;auto nc=cells;nc[i]=b;nc.insert(nc.begin()+i+1,cells[i]^b);best=min(best,canon_rec(move(nc)));}return best;}
Code canonical(){array<U,12>d{};for(int u=0;u<n;u++)d[pc(A[u])]|=1u<<u;vector<U>cells;for(U S:d)if(S)cells.push_back(S);return canon_rec(move(cells));}
vector<Code> gen(const vector<Code>&old,int N){n=N;unordered_set<Code>ans;ans.reserve(N==9?300000:15000);int ct=0;for(Code c:old){decode(c,n-1);auto save=A;for(U S=0;S<(1u<<(n-1));S++){int d=pc(S);bool ok=true;for(int i=0;i<n-1;i++)if(pc(save[i])+((S>>i)&1)<d){ok=false;break;}if(!ok)continue;A=save;A[n-1]=S;for(int i=0;i<n-1;i++)if(S>>i&1)A[i]|=1u<<(n-1);ans.insert(canonical());}++ct;if(ct%10000==0)cerr<<"gen "<<n<<" "<<ct<<" "<<ans.size()<<"\n";}cerr<<"count "<<n<<" "<<ans.size()<<"\n";return vector<Code>(ans.begin(),ans.end());}
bool connected(){U S=1;for(;;){U T=S;for(U R=S;R;R&=R-1)T|=A[first(R)];if(S==T)return pc(S)==n;S=T;}}
void paths(int u,U visited,int k,int limit,array<uint64_t,12>&cs){cs[k]++;if(k==limit)return;for(U S=A[u]&~visited;S;S&=S-1){int v=first(S);paths(v,visited|(1u<<v),k+1,limit,cs);}}
vector<array<uint64_t,12>> sig(int limit){vector<array<uint64_t,12>>s(n);for(int u=0;u<n;u++){s[u].fill(0);paths(u,1u<<u,0,limit,s[u]);}sort(s.begin(),s.end());return s;}
bool planar(){using G=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;G g(n);for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(A[u]>>v&1)boost::add_edge(u,v,g);return boost::boyer_myrvold_planarity_test(g);}
void dump(Code c){decode(c,n);cout<<"code "<<c<<" edges ";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(A[u]>>v&1)cout<<"("<<u<<","<<v<<"),";cout<<"\n";}
struct ShortKey{array<uint32_t,12>a{};bool operator<(const ShortKey &o)const{return a<o.a;}};
ShortKey shortkey(){ShortKey K;for(int u=0;u<n;u++){array<uint64_t,12>cs{};paths(u,1u<<u,0,3,cs);K.a[u]=(cs[1]<<20)|(cs[2]<<12)|cs[3];}sort(K.a.begin(),K.a.begin()+n);return K;}
struct RowHash{size_t operator()(const array<uint64_t,12>&a)const{size_t r=0x9e3779b97f4a7c15ULL;for(auto x:a)r^=(x+0x9e3779b97f4a7c15ULL)+(r<<6)+(r>>2);return r;}};
int main(){unordered_map<array<uint64_t,12>,int,RowHash>ids;vector<vector<int>> comps,rows;vector<pair<int,Code>>codes;vector<Code> gs{0};for(int N=1;N<=9;N++){n=N;if(N>1)gs=gen(gs,N);std::sort(gs.begin(),gs.end());
 for(Code c:gs){decode(c,n);if(!connected())continue;vector<int>r;for(int u=0;u<n;u++){array<uint64_t,12>cs{};paths(u,1u<<u,0,n-1,cs);auto [it,newr]=ids.emplace(cs,ids.size());if(newr)rows.push_back({});r.push_back(it->second);}sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());for(int j:r)rows[j].push_back(comps.size());comps.push_back(move(r));codes.emplace_back(n,c);}
 cerr<<"N "<<N<<" comps "<<comps.size()<<" rows "<<rows.size()<<"\n";}
 vector<int> degree(rows.size());vector<char> alive(comps.size(),1);vector<int> q;for(int i=0;i<(int)rows.size();i++){degree[i]=rows[i].size();if(degree[i]==1)q.push_back(i);}
 for(int i=0;i<(int)q.size();i++){int row=q[i];if(degree[row]!=1)continue;for(int g:rows[row])if(alive[g]){alive[g]=0;for(int j:comps[g])if(--degree[j]==1)q.push_back(j);break;}}
 int p=0,np=0;vector<char>isplanar(comps.size(),0);vector<char> planarRows(rows.size(),0);
 for(int i=0;i<(int)comps.size();i++)if(alive[i]){auto [N,c]=codes[i];n=N;decode(c,n);bool b=planar();isplanar[i]=b;p+=b;np+=!b;if(b)for(int j:comps[i])planarRows[j]=1;}
 int possible=0;for(int i=0;i<(int)comps.size();i++)if(alive[i]&&!isplanar[i]){bool hasExclusive=false;for(int j:comps[i])if(!planarRows[j])hasExclusive=true;if(!hasExclusive)possible++;}
 cout<<"connected components="<<comps.size()<<" distinct rows="<<rows.size()<<" core planar="<<p<<" core nonplanar="<<np<<" nonplanar without exclusive row="<<possible<<"\n";
 return possible!=0;
}
