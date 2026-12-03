#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);} U bit(int i){return U(1)<<i;}
vector<int> members(U x){vector<int> v;while(x){int i=ct(x);v.push_back(i);x^=bit(i);}return v;}
struct Rep {int a,b,t; U mask;};
U arc(int l,int a,int b){U s=0;for(int i=a;;i=(i+1)%l){s|=bit(i);if(i==b)return s;}}
vector<Rep> reps(int l,U blocked){vector<Rep> r;for(int a=0;a<l;a++){int b=(a+1)%l;if(blocked&bit(a))continue;for(int t=0;t<l;t++)if(t!=a&&t!=b&&t!=(a+l-1)%l&&t!=(a+2)%l)r.push_back({a,b,t,bit(a)|bit(b)|bit(t)});}return r;}
bool adj(int l,const Rep&p,const Rep&q){return (q.mask&~arc(l,p.b,p.t))&&(q.mask&~arc(l,p.t,p.a));}
// Signed literal represented by 2*variable + forbidden value; a clause
// is violated precisely when all encoded assignments hold.
struct Clause {array<int,3> a{-1,-1,-1};bool operator<(const Clause&c)const{return a<c.a;}};
struct Candidate{int var,val;U touch;};
struct DSU{int p[12];DSU(){for(int i=0;i<12;i++)p[i]=i;}int find(int x){while(x!=p[x]){x=p[x];}return x;}bool join(int a,int b){a=find(a);b=find(b);if(a==b)return false;p[a]=b;return true;}};
struct Core {
 int l,b;U S,blocked;vector<Rep> r;vector<vector<unsigned char>> A;set<Clause> clauses;
 Core(int l_,int b_,U blocked_):l(l_),b(b_),S(bit(0)|bit(1)|bit(b_)|bit(b_+1)),blocked(blocked_),r(reps(l_,blocked_)),A(r.size(),vector<unsigned char>(r.size())){for(int i=0;i<(int)r.size();i++)for(int j=0;j<i;j++){A[i][j]=A[j][i]=adj(l,r[i],r[j]);assert(A[i][j]==adj(l,r[j],r[i]));}}
 void oneD(U D,int nr){
  // No blocked cycle edge may have both endpoints deleted.
  for(int j:members(blocked))if((D&bit(j))&&(D&bit((j+1)%l)))return;
  U C=((bit(l)-1)^D); int cmp[32];for(int&i:cmp)i=-1;DSU d; // components of retained cycle plus z (index l in cmp but DSU only components)
  vector<U> parts;U unseen=C;
  while(unseen){int j=ct(unseen);U part=0;vector<int> q{j};unseen^=bit(j);for(size_t k=0;k<q.size();k++){int x=q[k];part|=bit(x);for(int y:{(x+1)%l,(x+l-1)%l})if(unseen&bit(y)){unseen^=bit(y);q.push_back(y);}}parts.push_back(part);}
  // z merges precisely those components which contain a retained S point.
  int cnt=1;cmp[l]=0;
  for(U part:parts){int num=pc(part&S);if(num>=2)return;int id=num?0:cnt++;for(int j:members(part))cmp[j]=id;}
  vector<Candidate> c; c.reserve(2*r.size());
  for(int i=0;i<(int)r.size();i++){
   U t=0;bool ok=true;for(int j:members(r[i].mask&C)){U h=bit(cmp[j]);if(t&h){ok=false;break;}t|=h;}
   if(!ok)continue;c.push_back({i,0,t});if(!(t&1))c.push_back({i,1,t|1});
  }
  // Forest + nr reps is a tree iff the contracted graph is a tree.
  const int need=cnt+nr-1;
  auto emit=[&](const Candidate*x,const Candidate*y,const Candidate*z,int e){
   if(e!=need)return;
   DSU f; const Candidate* p[3]={x,y,z};
   for(int i=0;i<nr;i++){
    U t=p[i]->touch;while(t){int j=ct(t);t^=bit(j);if(!f.join(cnt+i,j))return;}
    for(int j=0;j<i;j++)if(A[p[i]->var][p[j]->var]&&!f.join(cnt+i,cnt+j))return;
   }
   // At need edges and no cycles, connected. Independently check literal graph.
   vector<int> chosen=members(C);chosen.push_back(l);for(int i=0;i<nr;i++)chosen.push_back(l+1+p[i]->var);
   assert((int)chosen.size()==l);int edges=0;DSU dummy; // literal BFS over <= 22 vertices
   auto edge=[&](int a,int b){if(a>b)swap(a,b);if(b<l)return (b-a==1)||(a==0&&b==l-1);if(b==l)return (S&bit(a))!=0;if(a<l)return (r[b-l-1].mask&bit(a))!=0;if(a==l){for(int i=0;i<nr;i++)if(p[i]->var==b-l-1)return p[i]->val!=0;assert(false);}return A[a-l-1][b-l-1]!=0;};
   U seen=1;for(int i=0;i<l;i++)for(int j=0;j<i;j++)edges+=edge(chosen[i],chosen[j]);
   for(;;){U now=seen;for(int i:members(seen))for(int j=0;j<l;j++)if(edge(chosen[i],chosen[j])&&i!=j)now|=bit(j);if(now==seen)break;seen=now;}
   assert(edges==l-1&&pc(seen)==l);
   Clause cl;for(int i=0;i<nr;i++)cl.a[i]=2*p[i]->var+p[i]->val;
   clauses.insert(cl);
  };
  for(int i=0;i<(int)c.size();i++){
   int e1=pc(c[i].touch);if(e1>need)continue;
   if(nr==1){emit(&c[i],nullptr,nullptr,e1);continue;}
   for(int j=i+1;j<(int)c.size();j++)if(c[i].var!=c[j].var){
    int e2=e1+pc(c[j].touch)+A[c[i].var][c[j].var];if(e2>need)continue;
    if(nr==2){emit(&c[i],&c[j],nullptr,e2);continue;}
    for(int k=j+1;k<(int)c.size();k++)if(c[j].var!=c[k].var){int e3=e2+pc(c[k].touch)+A[c[i].var][c[k].var]+A[c[j].var][c[k].var];emit(&c[i],&c[j],&c[k],e3);}
   }
  }
 }
 void gen(int maxr=3){for(int nr=1;nr<=maxr;nr++){
  int t=nr+1;auto rec=[&](auto&&self,int at,int left,U D)->void{if(left==0){oneD(D,nr);return;}for(int i=at;i<=l-left;i++)self(self,i+1,left-1,D|bit(i));};rec(rec,0,t,0);
 }}
};
struct Solver {
 vector<Clause> clauses;int n;long long nodes=0;
 Solver(const Core&c):clauses(c.clauses.begin(),c.clauses.end()),n(c.r.size()){
  stable_sort(clauses.begin(),clauses.end(),[](const Clause&a,const Clause&b){return count_if(a.a.begin(),a.a.end(),[](int x){return x>=0;})<count_if(b.a.begin(),b.a.end(),[](int x){return x>=0;});});}
 bool prop(vector<int>&a){bool change=true;while(change){change=false;for(const auto&c:clauses){int u=-1,num=0;bool sat=false;for(int t:c.a)if(t>=0){int i=t/2,v=t%2;if(a[i]==1-v){sat=true;break;}if(a[i]<0){u=t;num++;}}if(sat)continue;if(num==0)return false;if(num==1){a[u/2]=1-u%2;change=true;}}}return true;}
 bool sat(vector<int>a){nodes++;if(!prop(a))return false;vector<int>score(n);bool unresolved=false;for(const auto&c:clauses){bool sat=false;for(int t:c.a)if(t>=0&&a[t/2]==1-t%2){sat=true;break;}if(sat)continue;unresolved=true;for(int t:c.a)if(t>=0&&a[t/2]<0)score[t/2]++;}if(!unresolved)return true;int i=max_element(score.begin(),score.end())-score.begin();assert(score[i]>0);a[i]=0;if(satfn(a))return true;a[i]=1;return satfn(a);}
 bool satfn(vector<int>a){return sat(move(a));}
 bool prove(const vector<pair<int,int>>& ass){vector<int>a(n,-1);for(auto [i,v]:ass){if(a[i]==1-v)return true;a[i]=v;}return !sat(move(a));}
};
int type(int l,int b,const Rep&q){ // -2 forced0, -1 forced1, >=0 optional group indexed by isolated vertex
 U A=arc(l,1,b),B=arc(l,b+1,0);
 if(!(q.mask&~A)||!(q.mask&~B))return -2;
 U base=bit(q.a)|bit(q.b),Ai=A&~(bit(1)|bit(b)),Bi=B&~(bit(b+1)|bit(0));
 if((!(base&~A)&&(Bi&bit(q.t)))||(!(base&~B)&&(Ai&bit(q.t))))return q.t;
 return -1;
}

struct Test {U q,p;int kind;bool operator<(const Test&t)const{return tie(q,p,kind)<tie(t.q,t.p,t.kind);}};
int compressedBlock(int l,U marked){vector<int> v=members(marked);U B=0;for(int i=0;i<(int)v.size();i++){int d=(v[(i+1)%v.size()]-v[i]+l)%l;if(d>3)return -1;if(d==3)B|=bit((v[i]+1)%l);}return (int)B;}
int main(int argc,char**argv){
 // Enumerate all compressed configurations. Two disjoint marked edges in S;
 // target(s) use at most eight marked vertices. Hence l <= 24 suffices,
 // with the observed sharper bound 16 arising from the forced unit gaps.
 map<tuple<int,int,U>,set<Test>> groups;
 for(int l=6;l<=24;l++)for(int b=2;b<=l/2;b++){
  U S=bit(0)|bit(1)|bit(b)|bit(b+1);auto R=reps(l,0);
  map<U,Rep> all;for(auto q:R)all.emplace(q.mask,q);
  auto put=[&](U q,U p,int k){int B=compressedBlock(l,S|q|p);if(B<0)return;groups[{l,b,(U)B}].insert({q,p,k});};
  for(auto q:R){int k=type(l,b,q);if(k<0)put(q.mask,0,k);else{
    U other=bit(q.b)|bit((q.b+1)%l)|bit(q.t);
    auto it=all.find(other);if(it!=all.end()&&it->second.a==q.b&&type(l,b,it->second)==k)put(q.mask,other,0);
  }}
  vector<U> canonical;
  for(int t=2;t<b;t++)canonical.push_back(bit(b+1)|bit((b+2)%l)|bit(t));
  for(int t=b+2;t<l;t++)canonical.push_back(bit(1)|bit(2)|bit(t));
  for(U q:canonical)assert(all.count(q)&&type(l,b,all.at(q))>=0);
  for(int i=0;i<(int)canonical.size();i++)for(int j=0;j<i;j++)put(canonical[i],canonical[j],1);
 }
 long long total=0,fail=0,nodes=0,clauses=0;int done=0;auto t0=chrono::steady_clock::now();map<int,array<long long,5>>stats;
 int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):100000;
 for(auto&[key,tests]:groups){int id=done++;if(id<start||id>=end)continue;auto[l,b,B]=key;Core c(l,b,B);c.gen();Solver s(c);map<U,int>ix;for(int i=0;i<(int)c.r.size();i++)ix[c.r[i].mask]=i;int count=0,f=0;
  for(auto T:tests){assert(ix.count(T.q));int i=ix.at(T.q);auto prove=[&](vector<pair<int,int>>a){count++;if(!s.prove(a)){f++;cerr<<"FAIL group "<<id<<" l="<<l<<" b="<<b<<" B="<<B<<" q="<<T.q<<" p="<<T.p<<" kind="<<T.kind<<"\n";}};
   if(T.kind<0)prove({{i,T.kind==-2?1:0}});else{assert(ix.count(T.p));int j=ix.at(T.p);if(T.kind==0){prove({{i,0},{j,1}});prove({{i,1},{j,0}});}else prove({{i,0},{j,0}});}
  }
  total+=count;fail+=f;nodes+=s.nodes;clauses+=c.clauses.size();auto&a=stats[l];a[0]++;a[1]+=count;a[2]+=f;a[3]+=s.nodes;a[4]+=c.clauses.size();
  if(id%10==0||f)cerr<<"group "<<id<<"/"<<groups.size()<<" l="<<l<<" b="<<b<<" B="<<B<<" tests="<<count<<" fail="<<f<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
 }
 for(auto[l,a]:stats)cout<<l<<" "<<a[0]<<" "<<a[1]<<" "<<a[2]<<" "<<a[3]<<" "<<a[4]<<"\n";
 cout<<"groups="<<groups.size()<<" tests="<<total<<" fail="<<fail<<" nodes="<<nodes<<" clauses="<<clauses<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";return fail?1:0;
}
