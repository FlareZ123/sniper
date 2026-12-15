// Exhaustive balanced high-core reduction h=12 (z=13 or 14, target seven).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int C=6,H=12,ALL=(1<<C)-1,HALL=(1<<H)-1;
using U=uint64_t;
int excess=0;
int pc(int m){return __builtin_popcount((unsigned)m);}
int first(int m){return __builtin_ctz((unsigned)m);}
struct Side{
 array<int,C> adj{},deg{},tri{};
 array<int,C> typ{};
 vector<array<int,1<<C>> autos;
 int ecount=0;
};
vector<array<int,C>> perms(int t,int f){
 array<int,C> p{};iota(p.begin(),p.end(),0);vector<array<int,C>> out;
 auto type=[&](int i){return i<t?0:i<t+f?1:2;};
 do{bool ok=true;for(int i=0;i<C;i++)ok&=type(i)==type(p[i]);if(ok)out.push_back(p);}while(next_permutation(p.begin(),p.end()));return out;
}
int idx[C][C];
int permcode(int code,const array<int,C>&p){int ans=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(code&(1<<idx[i][j]))ans|=1<<idx[p[i]][p[j]];return ans;}
vector<Side> sides(int t,int f,int maxrich){
 auto ps=perms(t,f);vector<char> seen(1<<(C*(C-1)/2));vector<Side> out;
 for(int code=0;code<(int)seen.size();code++)if(!seen[code]){
  for(auto&p:ps)seen[permcode(code,p)]=1;
  Side s;for(int i=0;i<C;i++)s.typ[i]=i<t?0:i<t+f?1:2;
  for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(code&(1<<idx[i][j]))s.adj[i]|=1<<j,s.adj[j]|=1<<i,s.ecount++;
  int rich=0;bool ok=true;
  for(int i=0;i<C;i++){
   int a=s.deg[i]=pc(s.adj[i]);rich+=a>=2;
   if(s.typ[i]==0&&a!=1)ok=false;
   if(s.typ[i]==1&&a>2)ok=false;
   if(a>=C)ok=false;
   for(int m=s.adj[i];m;m&=m-1)s.tri[i]+=pc(s.adj[first(m)]&s.adj[i]);s.tri[i]/=2;
  }
  if(!ok||rich>maxrich)continue;
  for(auto&p:ps)if(permcode(code,p)==code){array<int,1<<C> mp{};for(int m=0;m<=ALL;m++){int v=0;for(int i=0;i<C;i++)if(m&(1<<i))v|=1<<p[i];mp[m]=v;}s.autos.push_back(mp);}
  out.push_back(s);
 }
 return out;
}
int needlow(int a,int b,int typ){
 if(b<a+1)return -1;
 if(typ==0)return a==1&&b==2?0:-1;
 if(typ==1)return b<=3&&a+b+3-b>=3?3-b:-1;
 return max({0,4-b,3-a-b});
}
U domain(const Side&s,int i,int oppT){U m=0;for(int b=0;b<=ALL;b++){
 int l=needlow(s.deg[i],pc(b),s.typ[i]);if(l<0)continue;
 if(s.deg[i]+l>=2&&!(b&oppT))continue;
 m|=U(1)<<b;
}return m;}
int inside(const Side&s,int m){int z=0;for(int v=m;v;v&=v-1)z+=pc(s.adj[first(v)]&m);return z/2;}
U bitdom[C];
struct Counts{U pairs=0,prune=0,roots=0,swap=0,distinct=0,high=0,matchnodes=0,critical=0;};
struct Search{
 const Side&A,&B;int tA,tB,fA,fB;Counts&ct;
 array<U,C> rowdom{},coldom{};array<int,C> rows{},cols{},order{};
 array<int,H> adj{},l{},base{},typ{};
 Search(const Side&a,const Side&b,int ta,int tb,int fa,int fb,Counts&co):A(a),B(b),tA(ta),tB(tb),fA(fa),fB(fb),ct(co){}
 bool feasible(int S,const array<int,H>&low)const{for(int m=S;m;m&=m-1){int v=first(m);if(pc(adj[v]&~S)+low[v]<2)return false;}return true;}
 bool match_feasible(const array<int,H>&low,const vector<pair<int,int>>&M)const{
  for(int S=0;S<=HALL;S++){
   int k=pc(S);if(k<7-(int)M.size())continue;
   for(auto [a,b]:M)if(!(S&(1<<a))&&!(S&(1<<b)))k++;
   if(k>=7&&feasible(S,low))return true;
  }return false;
 }
 bool distinct_possible(const array<int,H>&boostAllowed)const{
  for(int discard=-1;discard<H;discard++){
   if(!excess&&discard!=-1)break;
   vector<pair<int,int>> vals;bool ok=true;
   for(int v=0;v<H;v++)if(v!=discard){int lo=max(2,base[v]),hi=base[v]+boostAllowed[v];if(lo>hi){ok=false;break;}vals.push_back({hi,lo});}
   if(!ok)continue;
   sort(vals.begin(),vals.end());set<int> taken;
   for(auto [hi,lo]:vals){int x=lo;while(taken.count(x))x++;if(x>hi){ok=false;break;}taken.insert(x);}if(ok)return true;
  }return false;
 }
 bool swap_necessary(const Side&s,const Side&opp,const array<int,C>&cross,int t,int f,int ot,const array<int,H>&low,int offset){
  int T=(1<<t)-1,F=((1<<(t+f))-1)^T,OT=(1<<ot)-1;
  for(int i=0;i<C;i++)for(int j=i+1;j<C;j++){
   bool rich1=s.deg[i]+low[offset+i]>=2,rich2=s.deg[j]+low[offset+j]>=2;
   int ti=cross[i]&OT,tj=cross[j]&OT;
   if(rich1&&rich2&&ti==tj&&pc(ti)==1){
    int OF=((1<<(ot+(offset==0?fB:fA)))-1)^OT;
    if(!(cross[i]&cross[j]&OF))return false;
   }
   if(!ti&&!tj&&s.deg[i]+low[offset+i]>=1&&s.deg[j]+low[offset+j]>=1&&!(s.adj[i]&(1<<j))&&(cross[i]&cross[j])){
    int OF=((1<<(ot+(offset==0?fB:fA)))-1)^OT;
    if(pc(cross[i]&cross[j]&OF)<2)return false;
   }
  }return true;
 }
 // These exact complement checks are included defensively; no tested root reaches them.
 void match_rec(int i,int usedB,array<int,H>&low,array<int,H>&vals,vector<pair<int,int>>&M){
  ct.matchnodes++;
  if(match_feasible(low,M))return;
  if(i==C){
   set<int> d;for(int v:vals)if(v>=2)d.insert(v);if(d.size()<H-excess)return;
   ct.critical++;
   cerr<<"RELAXATION SURVIVOR: rows";for(int x:rows)cerr<<' '<<x;cerr<<" low";for(int x:low)cerr<<' '<<x;cerr<<" counts";for(int x:vals)cerr<<' '<<x;cerr<<'\n';
   return;
  }
  match_rec(i+1,usedB,low,vals,M);
  if(typ[i]==0||(typ[i]==1&&l[i]==0))return;
  for(int j=0;j<C;j++)if(!(usedB&(1<<j))&&typ[C+j]!=0&&!(typ[C+j]==1&&l[C+j]==0)){
   int b=C+j;int li=low[i],lj=low[b];low[i]=max(li,1);low[b]=max(lj,1);
   int delta=bool(rows[i]&(1<<j));vals[i]+=delta;vals[b]+=delta;M.push_back({i,b});
   match_rec(i+1,usedB|(1<<j),low,vals,M);
   M.pop_back();vals[i]-=delta;vals[b]-=delta;low[i]=li;low[b]=lj;
  }
 }
 void full(){
  ct.roots++;
  cols.fill(0);for(int i=0;i<C;i++)for(int j=0;j<C;j++)if(rows[i]&(1<<j))cols[j]|=1<<i;
  array<int,H> boost{};
  for(int i=0;i<C;i++){
   l[i]=needlow(A.deg[i],pc(rows[i]),A.typ[i]);l[C+i]=needlow(B.deg[i],pc(cols[i]),B.typ[i]);
   assert(l[i]>=0&&l[C+i]>=0);
   typ[i]=A.typ[i];typ[C+i]=B.typ[i];
   boost[i]=typ[i]==2||l[i]>0;boost[C+i]=typ[C+i]==2||l[C+i]>0;
   adj[i]=A.adj[i]|(rows[i]<<C);adj[C+i]=(B.adj[i]<<C)|cols[i];
  }
  if(!swap_necessary(A,B,rows,tA,fA,tB,l,0)||!swap_necessary(B,A,cols,tB,fB,tA,l,C)){ct.swap++;return;}
  for(int i=0;i<C;i++){
   base[i]=A.tri[i]+inside(B,rows[i]);for(int m=A.adj[i];m;m&=m-1)base[i]+=pc(rows[i]&rows[first(m)]);
   base[C+i]=B.tri[i]+inside(A,cols[i]);for(int m=B.adj[i];m;m&=m-1)base[C+i]+=pc(cols[i]&cols[first(m)]);
  }
  if(!distinct_possible(boost)){ct.distinct++;return;}
  for(int S=0;S<=HALL;S++)if(pc(S)==7&&feasible(S,l)){ct.high++;return;}
  vector<pair<int,int>> M;auto low=l,vals=base;
  match_rec(0,0,low,vals,M);
 }
 bool upper_gate(){
  vector<int> u;
  for(int side=0;side<2;side++){
   auto&s=side?B:A;auto&o=side?A:B;auto&ds=side?coldom:rowdom;
   for(int i=0;i<C;i++){
    int best=-1;
    for(U mm=ds[i];mm;mm&=mm-1){int m=__builtin_ctzll(mm),b=pc(m);int val=s.tri[i]+inside(o,m);
     for(int nb=s.adj[i];nb;nb&=nb-1){int j=first(nb),z=0;for(U kk=ds[j];kk;kk&=kk-1)z=max(z,pc(m&__builtin_ctzll(kk)));val+=z;}
     if(s.typ[i]==2||needlow(s.deg[i],b,s.typ[i])>0)val++;
     best=max(best,val);
    }u.push_back(best);
   }
  }
  sort(u.begin(),u.end());for(int i=excess;i<H;i++)if(u[i]<i-excess+2)return false;return true;
 }
 void dfs(int depth,const array<U,C>&doms,const vector<int>&stab){
  if(depth==C){full();return;}
  int i=order[depth];U cand=rowdom[i];
  for(int j=0;j<C;j++){
   if(!(doms[j]&bitdom[i])){
    U keep=0;for(U x=cand;x;x&=x-1){int m=__builtin_ctzll(x);if(!(m&(1<<j)))keep|=U(1)<<m;}cand=keep;
   }
   if(!(doms[j]&~bitdom[i])){
    U keep=0;for(U x=cand;x;x&=x-1){int m=__builtin_ctzll(x);if(m&(1<<j))keep|=U(1)<<m;}cand=keep;
   }
  }
  for(U x=cand;x;x&=x-1){int m=__builtin_ctzll(x);bool minimal=true;for(int p:stab)if(B.autos[p][m]<m){minimal=false;break;}if(!minimal)continue;
   array<U,C> nd=doms;bool ok=true;for(int j=0;j<C;j++){nd[j]&=(m&(1<<j))?bitdom[i]:~bitdom[i];if(!nd[j]){ok=false;break;}}
   if(!ok)continue;
   rows[i]=m;vector<int> st;for(int p:stab)if(B.autos[p][m]==m)st.push_back(p);
   dfs(depth+1,nd,st);
  }
 }
 void run(){
  ct.pairs++;
  for(int i=0;i<C;i++){rowdom[i]=domain(A,i,(1<<tB)-1);coldom[i]=domain(B,i,(1<<tA)-1);if(!rowdom[i]||!coldom[i]){ct.prune++;return;}order[i]=i;}
  if(!upper_gate()){ct.prune++;return;}
  sort(order.begin(),order.end(),[&](int a,int b){return make_pair(__builtin_popcountll(rowdom[a]),a)<make_pair(__builtin_popcountll(rowdom[b]),b);});
  vector<int> st(B.autos.size());iota(st.begin(),st.end(),0);dfs(0,coldom,st);
 }
};
int main(int argc,char**argv){
 if(argc!=2)return 2;excess=atoi(argv[1]);assert(excess==0||excess==1);
 int k=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)idx[i][j]=idx[j][i]=k++;
 for(int i=0;i<C;i++)for(int m=0;m<=ALL;m++)if(m&(1<<i))bitdom[i]|=U(1)<<m;
 int ta,tb,fa,fb,n=0;while(cin>>ta>>tb>>fa>>fb){n++;
  Counts c;auto A=sides(ta,fa,min(2*tb,(3*tb+fb)/2)),B=sides(tb,fb,min(2*ta,(3*ta+fa)/2));
  cerr<<"tuple "<<ta<<' '<<tb<<' '<<fa<<' '<<fb<<" sides "<<A.size()<<' '<<B.size()<<endl;
  for(auto&a:A)for(auto&b:B)Search(a,b,ta,tb,fa,fb,c).run();
  cout<<"tuple "<<ta<<' '<<tb<<' '<<fa<<' '<<fb<<" pairs "<<c.pairs<<" pruned "<<c.prune<<" roots "<<c.roots<<" swaps "<<c.swap<<" distinct "<<c.distinct<<" high "<<c.high<<" matching nodes "<<c.matchnodes<<" critical "<<c.critical<<endl;
  if(c.critical||c.high||c.matchnodes||c.swap+c.distinct!=c.roots)return 1;
 }
 assert(n==(excess?81:4));cout<<"PASS balanced h=12 tuples "<<n<<" excess "<<excess<<"\n";
}
