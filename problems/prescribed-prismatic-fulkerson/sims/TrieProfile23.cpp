// A99 exact Tait-profile lift search, trie pruning by literal alternating circuits.
// Inputs: canonical paired-boundary records and every rooted oriented non-Tait
// compressed complement. Every discarded trie node has a sufficient support.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <omp.h>
using namespace std; using U=uint32_t;using L=uint64_t;using P=vector<int>;
constexpr int N=23;using A=array<int,N>;using Adj=array<U,N>;constexpr U FULL=(1u<<N)-1;
struct Bound{int p,q;P b;};
vector<Bound> loadbound(string f,int w){ifstream in(f);assert(in);vector<Bound>out;int p,q;while(in>>p>>q){P b(w);for(int&v:b)in>>v;P tmp=b;sort(tmp.begin(),tmp.end());for(int i=0;i<w;i++)assert(tmp[i]==i);out.push_back({p,q,b});}return out;}
vector<P> comp(int k,int m,int flags){P a(k);vector<P>out;auto rec=[&](auto&&self,int i,int left)->void{int l=1-(flags>>i&1);if(i==k-1){if(left>=l&&(left-l)%2==0){a[i]=left;out.push_back(a);}return;}for(int z=l;z<=left;z+=2){a[i]=z;self(self,i+1,left-z);}};rec(rec,0,m);return out;}
A make(int w,const P&order,const P&a){A x{};int j=0,c=0;for(int i=0;i<w/2;i++){x[j++]=order[2*i];x[j++]=order[2*i+1];for(int t=0;t<a[i];t++)x[j++]=-1-c++;}assert(j==N&&c==N-w);return x;}
void add(Adj &a,int u,int v){assert(u!=v&&!(a[u]>>v&1));a[u]|=1u<<v;a[v]|=1u<<u;}
void del(Adj &a,int u,int v){assert(a[u]>>v&1);a[u]^=1u<<v;a[v]^=1u<<u;}
Adj adj(const A&o){Adj a{};for(int i=0;i<N;i++)add(a,o[i],o[(i+1)%N]);return a;}
// Check whether one new BLUE edge closes a simple alternating circuit.
// Paths in existing edges start and end RED, with no repeated labels.
// short path lengths 1,3,7 give supports 2,4,8. C-only may use 1,3,...,11.
struct Detector{const Adj&r;Adj&b;U C;int disjointMax;
  template<bool ALL> bool walk(int u,U target,U seen,int len,int maxlen,U allowed)const{
    U nr=r[u]&allowed&~seen;
    if((nr&target)&&(ALL||len!=5))return true;
    if(len>=maxlen)return false;
    nr&=~target;
    while(nr){int x=__builtin_ctz(nr);nr&=nr-1;U xs=1u<<x;U nb=b[x]&allowed&~(seen|xs|target);while(nb){int y=__builtin_ctz(nb);nb&=nb-1;if(walk<ALL>(y,target,seen|xs|(1u<<y),len+2,maxlen,allowed))return true;}}
    return false;
  }
  int closes(int u,int v)const{
    U x=1u<<u,y=1u<<v;
    if(r[u]&y)return 1;
    U t=r[u];while(t){int a=__builtin_ctz(t);t&=t-1;if(b[a]&r[v])return 1;}
    if(walk<false>(u,y,x,1,7,FULL))return 1;
    if((C&x)&&(C&y)&&walk<true>(u,y,x,1,disjointMax-1,C))return 2;
    return 0;
  }
};
struct Node{int child[17];int leaves=0;int terminal=-1;Node(){fill(child,child+17,-1);}};
struct Trie{vector<Node>t{Node{}};int m;int terminals=0;explicit Trie(int M):m(M){}
  void insert(const P&p){int node=0;t[node].leaves++;U seen=0;for(int v:p){assert(v>=0&&v<m&&!(seen>>v&1));seen|=1u<<v;int j=t[node].child[v];if(j<0){j=t.size();t[node].child[v]=j;t.emplace_back();}node=j;t[node].leaves++;}assert(t[node].terminal<0);t[node].terminal=terminals++;}
  void loadCanonical(const string&name,int lo,int hi){ifstream in(name);assert(in);P p(m);int index=0;while(in>>p[0]){for(int j=1;j<m;j++)assert(bool(in>>p[j]));if(index>=hi)break;if(index++<lo)continue;set<P>orb;for(int z=0;z<m;z++)for(int s:{1,-1})for(int a=0;a<m;a++)for(int d:{1,-1}){P q(m);for(int i=0;i<m;i++)q[i]=(s*p[(a+d*i+m)%m]+z+m)%m;orb.insert(q);}for(auto&q:orb)insert(q);}assert(index>=hi);cerr<<"canonical range "<<lo<<' '<<hi<<" trie "<<t.size()<<" leaves "<<t[0].leaves<<"\n";}
  void load(const string&name){ifstream in(name);assert(in);P p(m);while(in>>p[0]){for(int j=1;j<m;j++)assert(bool(in>>p[j]));insert(p);}cerr<<"trie "<<t.size()<<" leaves "<<t[0].leaves<<"\n";}
};
// Literal odd-gap check, and exact signed two-class solver (A80 criterion).
bool good(const A&o,U S){int first=-1,last=-1;for(int j=0;j<N;j++)if(S>>o[j]&1){if(first<0)first=j;else if((j-last)%2==0)return false;last=j;}return first>=0&&(N+first-last)%2==1;}
struct DSU{int p[N],s[N],x[N];DSU(){iota(p,p+N,0);fill(s,s+N,1);fill(x,x+N,0);}pair<int,int> get(int a){if(p[a]==a)return {a,0};auto [r,v]=get(p[a]);x[a]^=v;p[a]=r;return {r,x[a]};}bool join(int a,int b,int z){auto[i,u]=get(a);auto[j,v]=get(b);if(i==j)return (u^v)==z;if(s[i]>s[j])swap(i,j);p[i]=j;x[i]=u^v^z;s[j]+=s[i];return true;}};
bool signedLayer(const A&o,U W,DSU&d){int w[N],pos[N],k=0,par=-1;for(int i=0;i<N;i++)if(W>>o[i]&1){w[k]=o[i];pos[k++]=i;}assert(k%2==0&&k>0);int mark[N];for(int i=0;i<k;i++){int gap=(pos[(i+1)%k]-pos[i]+N)%N;assert(gap>0);mark[i]=!(gap&1);if(mark[i]){if(par>=0&&par!=i%2)return false;par=i%2;}}assert(par>=0);for(int i=par;i<k;i+=2)if(!d.join(w[i],w[(i+1)%k],mark[i]))return false;return true;}
bool split(const A&r,const A&b,U W,U&X,U&Y){DSU d;if(!signedLayer(r,W,d)||!signedLayer(b,W,d))return false;X=Y=0;for(int u=0;u<N;u++)if(W>>u&1){if(d.get(u).second)X|=1u<<u;else Y|=1u<<u;}assert((X|Y)==W&&!(X&Y)&&good(r,X)&&good(b,X)&&good(r,Y)&&good(b,Y));return true;}
bool triple(const A&r,const A&b){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){U S=(1u<<i)|(1u<<j)|(1u<<k),X,Y;if(split(r,b,FULL^S,X,Y)){return true;}}return false;}
// An actual common cyclic interval with both sides nontrivial is sufficient by
// A50's compression and the established n<=21 theorem.
bool interval(const A&r,const A&b){int bp[N];for(int i=0;i<N;i++)bp[b[i]]=i;for(int i=0;i<N;i++){U S=0;for(int len=1;len<=N/2;len++){S|=1u<<bp[r[(i+len-1)%N]];if(len>=2){U shifted=((S<<1)|(S>>(N-1)))&FULL;if(__builtin_popcount(S&~shifted)==1)return true;}}}return false;}
struct Counts{L leaves=0,shorts=0,disjoint=0,intervals=0,triples=0,fail=0,nodes=0,wp=0;Counts&operator+=(const Counts&o){leaves+=o.leaves;shorts+=o.shorts;disjoint+=o.disjoint;intervals+=o.intervals;triples+=o.triples;fail+=o.fail;nodes+=o.nodes;wp+=o.wp;return *this;}};
struct Job{int id;A r,s;};
struct Runner{int w,m;const Trie&t;A r,b;Adj R,B{};Detector det;int cpos[N];Counts z;int id;
 Runner(int W,const Trie&T,const Job&j):w(W),m(N-W),t(T),r(j.r),b(j.s),R(adj(r)),det{R,B,FULL^((1u<<w)-1),min(12,N-w-1)},id(j.id){for(int i=0;i<N;i++)if(b[i]<0)cpos[-1-b[i]]=i;}
 void traverse(int node,int d){z.nodes++;if(d==m){assert(t.t[node].terminal>=0);z.leaves++;if(interval(r,b)){z.intervals++;return;}if(triple(r,b)){z.triples++;return;}z.fail++;
 #pragma omp critical
 {cerr<<"RESIDUAL "<<id<<" R";for(int u:r)cerr<<' '<<u;cerr<<" B";for(int u:b)cerr<<' '<<u;cerr<<'\n';}return;}
 int i=cpos[d],l=b[(i+N-1)%N],rr=b[(i+1)%N];assert(l>=0);for(int v=0;v<m;v++){int j=t.t[node].child[v];if(j<0)continue;int u=w+v;int a=det.closes(l,u);if(a){if(a==1)z.shorts+=t.t[j].leaves;else z.disjoint+=t.t[j].leaves;continue;}add(B,l,u);if(rr>=0){a=det.closes(u,rr);if(a){if(a==1)z.shorts+=t.t[j].leaves;else z.disjoint+=t.t[j].leaves;del(B,l,u);continue;}add(B,u,rr);}b[i]=u;traverse(j,d+1);b[i]=-1-d;if(rr>=0)del(B,u,rr);del(B,l,u);}}
 Counts run(){for(int i=0;i<N;i++){int u=b[i],v=b[(i+1)%N];if(u>=0&&v>=0){int a=det.closes(u,v);if(a){assert(a==1);z.shorts=t.t[0].leaves;z.wp=1;return z;}add(B,u,v);}}traverse(0,0);assert(z.shorts+z.disjoint+z.leaves==(L)t.t[0].leaves&&z.leaves==z.intervals+z.triples+z.fail);return z;}
};
int main(int argc,char**argv){assert(argc>=5);int w=atoi(argv[1]);auto bd=loadbound(argv[2],w);Trie t(N-w);if(argc>=10)t.loadCanonical(argv[3],atoi(argv[8]),atoi(argv[9]));else t.load(argv[3]);P rr(w);iota(rr.begin(),rr.end(),0);int lo=atoi(argv[4]),hi=argc>=6?atoi(argv[5]):bd.size();assert(lo>=0&&hi<=(int)bd.size()&&lo<hi);int begin=argc>=7?atoi(argv[6]):0,end=argc>=8?atoi(argv[7]):-1;vector<Job> jobs;for(int k=lo;k<hi;k++){auto&b=bd[k];auto rc=comp(w/2,N-w,b.p),bc=comp(w/2,N-w,b.q);for(auto&a:rc){auto r=make(w,rr,a);for(int i=0;i<N;i++)if(r[i]<0)r[i]=w-1-r[i];for(auto&c:bc)jobs.push_back({k,r,make(w,b.b,c)});}}if(end<0||end>(int)jobs.size())end=jobs.size();assert(begin>=0&&begin<end);cerr<<"jobs "<<jobs.size()<<" range "<<begin<<' '<<end<<"\n";auto st=chrono::steady_clock::now();Counts all;vector<Counts>sum(bd.size());
 #pragma omp parallel for schedule(dynamic,8)
 for(int j=begin;j<end;j++){Runner s(w,t,jobs[j]);Counts z=s.run();
 #pragma omp critical
 {sum[jobs[j].id]+=z;all+=z;}}
 for(int j=lo;j<hi;j++){auto z=sum[j];cout<<j<<' '<<z.shorts<<' '<<z.disjoint<<' '<<z.leaves<<' '<<z.intervals<<' '<<z.triples<<' '<<z.fail<<' '<<z.nodes<<' '<<z.wp<<'\n';}assert(all.shorts+all.disjoint+all.leaves==L(end-begin)*t.t[0].leaves);cout<<"TOTAL "<<all.shorts<<' '<<all.disjoint<<' '<<all.leaves<<' '<<all.intervals<<' '<<all.triples<<' '<<all.fail<<' '<<all.nodes<<' '<<all.wp<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<'\n';return all.fail?1:0;}
