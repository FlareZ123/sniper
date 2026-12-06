// Exact branch-and-bound for a negative geometric-capacity coefficient.
// Usage: geom_exhaust67 S [p q] [node_limit=0]
// Without p,q: no active marker, t=S+1 in the score.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=long long; using U=uint64_t;
int wordlen(int w){return 31-__builtin_clz((unsigned)w);}
int residual(int u,int v){int a=wordlen(u),b=wordlen(v);if(a>b){swap(u,v);swap(a,b);}int d=b-a;return (v>>d)==u?((1<<d)|(v&((1<<d)-1))):0;}
int word(int i,int rank,int x,int y,int j){int w=1;w<<=i;w=(w<<1)|1;w<<=x; if(rank>=2)w=(w<<1)|1;if(rank>=3){w<<=y;w=(w<<1)|1;}w<<=j;return w;}
string literal(int w){string s;for(int j=wordlen(w)-1;j>=0;--j)s+=((w>>j)&1)?'a':'b';return s;}
struct Code {
 vector<int>C,Q;vector<unsigned char> reach;
 explicit Code(int l):reach(1<<(l+1),0){}
 void undo(size_t nc,size_t nq){while(Q.size()>nq){reach[Q.back()]=0;Q.pop_back();}C.resize(nc);}
 bool add(int w){size_t nc=C.size(),nq=Q.size();if(reach[w]||find(C.begin(),C.end(),w)!=C.end())return false;
  auto push=[&](int t){if(t&&!reach[t]){reach[t]=1;Q.push_back(t);}};
  for(int u:C)push(residual(u,w));
  for(size_t j=0;j<nq;j++)push(residual(Q[j],w));
  for(size_t j=nq;j<Q.size();j++){int t=Q[j];if((t&(t-1))==0){undo(nc,nq);return false;}for(int u:C)push(residual(t,u));push(residual(t,w));}
  C.push_back(w);return true;
 }
 bool test(int w){size_t nc=C.size(),nq=Q.size();bool b=add(w);if(b)undo(nc,nq);return b;}
};
struct Cand{int w,rank,B,x,y,i,j,group;I wt;};
vector<Cand> V;vector<vector<U>> adj;int N,nbits,groups,SS,tt,pp,qq; bool MARK; I CAP,best=0;uint64_t nodes=0,tests=0,limit=0,pruneG=0,pruneC=0,pruneP=0;bool interrupted=false;vector<int> bestCode;
I pow3[30];
int first(const vector<U>& p){for(int i=0;i<nbits;i++)if(p[i])return 64*i+__builtin_ctzll(p[i]);return -1;}
void eraseV(vector<U>&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
void put(vector<U>&p,int i){p[i>>6]|=1ULL<<(i&63);}
bool has(const vector<U>&p,int i){return (p[i>>6]>>(i&63))&1;}
vector<int> indices(const vector<U>& p){vector<int> out;for(int k=0;k<nbits;k++){U a=p[k];while(a){int i=__builtin_ctzll(a);out.push_back(k*64+i);a&=a-1;}}return out;}
I groupbound(const vector<U>& p){vector<unsigned char>seen(groups,0);I w=0;for(int i:indices(p)){if(!seen[V[i].group]){seen[V[i].group]=1;w+=V[i].wt;}}return w;}
// Greedy partition into independent sets in the compatibility graph.
// Weight of each color is its largest vertex weight. Every clique takes <=1.
I colorbound(vector<U> p,I stop){I z=0;for(int i=first(p);i>=0;i=first(p)){z+=V[i].wt;if(z>stop)return z;vector<U> q=p;while(i>=0){eraseV(p,i);eraseV(q,i);for(int k=0;k<nbits;k++)q[k]&=~adj[i][k];i=first(q);}}return z;}
// Cumulative Parikh score and geometric objective are related by summation
// by parts. The known S<=6 bound and the active-marker local excess theorem
// can be intersected with the optimistic core-wise minima at every threshold.
I prefbound(const vector<U>& p,const vector<int>& chosen){
 int hist2[30]={},hist3[30]={};
 vector<int> minidx(groups,-1);vector<vector<int>> E(SS+1,vector<int>(SS+1));
 auto insert=[&](int i,bool fixed){auto &v=V[i];if(fixed || minidx[v.group]<0){if(!fixed)minidx[v.group]=i;if(v.rank==2)hist2[v.B]++;else hist3[v.B]++;}
  if(MARK && v.rank==2){for(int s=v.B;s<=SS;s++){int U=s-v.x+1,L=qq+v.i,R=pp+v.j;int e=0;if(U<tt)e=max(0,tt-U-max(0,L-U)-max(0,R-U));E[s][v.x]=max(E[s][v.x],e);}}};
 for(int i:chosen)insert(i,true);for(int i:indices(p))insert(i,false);
 I ans=0;int n2=0,F=0,A=0;for(int s=0;s<=SS;s++){n2+=hist2[s];F+=n2+hist3[s];A+=min(tt,s+1);int upper=F;if(s<=6)upper=min(upper,A);if(MARK){int e=accumulate(E[s].begin(),E[s].end(),0);upper=min(upper,A+e);}I w=s==SS?1:2*pow3[SS-s-1];ans+=w*upper;}
 return ans;
}
void show(const Code& c){for(int w:c.C)cerr<<literal(w)<<",";cerr<<"\n";}
vector<int> chosen;
bool dfs(Code& c,vector<U> p,I score){
 ++nodes;if(limit&&nodes>limit){interrupted=true;return false;}
 if(score>best){best=score;bestCode=c.C;}
 if(score>CAP){cerr<<"VIOLATION score="<<score<<" cap="<<CAP<<" nodes="<<nodes<<" tests="<<tests<<"\n";show(c);return true;}
 if(nodes%100000==0)cerr<<"nodes="<<nodes<<" tests="<<tests<<" best="<<best<<" cap="<<CAP<<" pruneG="<<pruneG<<" pruneP="<<pruneP<<" pruneC="<<pruneC<<"\n";
 if(score+groupbound(p)<=CAP){++pruneG;return false;}
 if(prefbound(p,chosen)<=CAP){++pruneP;return false;}
 if(score+colorbound(p,CAP-score)<=CAP){++pruneC;return false;}
 int i=first(p);assert(i>=0);eraseV(p,i);
 // Candidates ordered by descending objective weight; choose include then exclude.
 size_t nc=c.C.size(),nq=c.Q.size();++tests;
 if(c.add(V[i].w)){
  vector<U> q(nbits);for(int k=0;k<nbits;k++)q[k]=p[k]&adj[i][k];
  for(int j:indices(q)){++tests;if(!c.test(V[j].w))eraseV(q,j);}
  chosen.push_back(i);
  if(dfs(c,move(q),score+V[i].wt))return true;
  chosen.pop_back(); c.undo(nc,nq);
 }
 if(interrupted)return false;
 return dfs(c,move(p),score);
}
int main(int argc,char**argv){if(argc<2){cerr<<"usage: S [p q] [limit]\n";return 2;}int S=atoi(argv[1]);if(S<0||S>19)return 2;int p=-1,q=-1;if(argc>=4){p=atoi(argv[2]);q=atoi(argv[3]);}if(argc>=5)limit=strtoull(argv[4],nullptr,10);bool mark=p>=0;if(mark&&q<0)return 2;int t=mark?p+q:S+1;if(t<1||t>23)return 2;SS=S;tt=t;pp=p;qq=q;MARK=mark;int maxL=max(S+3,mark?t+1:1);if(maxL>=26)return 2;
 pow3[0]=1;for(int j=1;j<=S+1;j++)pow3[j]=3*pow3[j-1];CAP=0;for(int s=0;s<=S;s++)CAP+=pow3[S-s]*min(t,s+1);
 Code c(maxL);assert(c.add(2));if(mark)assert(c.add(word(p,1,0,0,q)));
 // Enumerate all words of full b-count <= S. Every V has distinct short
 // internal gap; every T has distinct core and at least one short gap.
 // t=S+1 in the no-marker case does not restrict any enumerated gap.
 int vgroups=S+1;groups=vgroups+(S+1)*(S+1);
 for(int x=0;x<=S&&x<t;x++)for(int i=0;i+x<=S;i++)for(int j=0;i+x+j<=S;j++){int B=i+x+j,w=word(i,2,x,0,j);if(c.test(w))V.push_back({w,2,B,x,0,i,j,x,(pow3[S-B+1]-1)/2});}
 for(int x=0;x<=S;x++)for(int y=0;x+y<=S;y++)if(x<t||y<t)for(int i=0;i+x+y<=S;i++)for(int j=0;i+x+y+j<=S;j++){int B=i+x+y+j,w=word(i,3,x,y,j);if(c.test(w))V.push_back({w,3,B,x,y,i,j,vgroups+x*(S+1)+y,pow3[S-B]});}
 stable_sort(V.begin(),V.end(),[](auto&a,auto&b){if(a.wt!=b.wt)return a.wt>b.wt;return a.w<b.w;});N=V.size();nbits=(N+63)/64;adj.assign(N,vector<U>(nbits));
 uint64_t edges=0;for(int i=0;i<N;i++){size_t nc=c.C.size(),nq=c.Q.size();assert(c.add(V[i].w));for(int j=i+1;j<N;j++)if(V[i].group!=V[j].group&&c.test(V[j].w)){put(adj[i],j);put(adj[j],i);edges++;}c.undo(nc,nq);}
 vector<U>P(nbits);for(int i=0;i<N;i++)put(P,i);
 cerr<<"S="<<S<<" p="<<p<<" q="<<q<<" candidates="<<N<<" edges="<<edges<<" capacity="<<CAP<<" groupbound="<<groupbound(P)<<"\n";
 bool b=dfs(c,move(P),0);
 cout<<(b?"FAIL":interrupted?"INCOMPLETE":"PASS")<<" S="<<S<<" p="<<p<<" q="<<q<<" cap="<<CAP<<" best="<<best<<" nodes="<<nodes<<" tests="<<tests<<" pruneG="<<pruneG<<" pruneP="<<pruneP<<" pruneC="<<pruneC<<"\n";
 if(!b){cerr<<"BEST ";for(int w:bestCode)cerr<<literal(w)<<",";cerr<<"\n";}
 return b?1:interrupted?3:0;
}
