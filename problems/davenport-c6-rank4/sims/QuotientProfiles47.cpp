// Exact projected multiplicity/profile exclusion for F5^4 pair domains.
// Independent of the prefix DFS and of any rank or type-cap theorem.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <bitset>
#include <sstream>
#include <vector>
using namespace std;
using V4=array<int,4>; using V3=array<int,3>; using Vec=vector<int>;
using Mask=uint8_t; using Table=array<Mask,125>;
int ad[625][625],mul[5][625],ad3[125][125],mul3[5][125];
Mask conv[32][32],rot[5][32];
int mod(int x){x%=5;return x<0?x+5:x;}
int inv(int x){static const int a[5]={0,1,3,2,4};assert(x>0&&x<5);return a[x];}
template<size_t N> array<int,N> dec(int x){array<int,N> a{};for(int &v:a){v=x%5;x/=5;}return a;}
template<size_t N> int enc(array<int,N> a){int r=0;for(int i=N-1;i>=0;i--)r=r*5+mod(a[i]);return r;}
template<size_t N> int addN(int x,int y){auto a=dec<N>(x),b=dec<N>(y);for(size_t i=0;i<N;i++)a[i]+=b[i];return enc(a);}
template<size_t N> int mulN(int x,int t){auto a=dec<N>(x);for(int &v:a)v*=t;return enc(a);}
int pop(Mask x){return __builtin_popcount((unsigned)x);}
Vec masks;
void init(){
 for(int x=0;x<625;x++){for(int y=0;y<625;y++)ad[x][y]=addN<4>(x,y);for(int t=0;t<5;t++)mul[t][x]=mulN<4>(x,t);}
 for(int x=0;x<125;x++){for(int y=0;y<125;y++)ad3[x][y]=addN<3>(x,y);for(int t=0;t<5;t++)mul3[t][x]=mulN<3>(x,t);}
 for(int t=0;t<5;t++)for(int x=0;x<32;x++)rot[t][x]=((x<<t)|(x>>(5-t)))&31;
 for(int x=0;x<32;x++)for(int y=0;y<32;y++)for(int t=0;t<5;t++)if(y>>t&1)conv[x][y]|=rot[t][x];
 for(int m=1;m<4095;m++){int x=0;for(int g=0;g<12;g++)if(m>>g&1)x^=g+4;if(!x)masks.push_back(m);}assert(masks.size()==254);
}
struct Projection{
 int line=0,pivot=0;array<int,625> q{},t{};
 explicit Projection(int d){line=d;auto a=dec<4>(d);while(!a[pivot])pivot++;assert(a[pivot]==1);
  for(int x=0;x<625;x++){auto v=dec<4>(x);t[x]=v[pivot];V3 b{};int j=0;
   for(int i=0;i<4;i++)if(i!=pivot)b[j++]=mod(v[i]-t[x]*a[i]);
   q[x]=enc(b);
  }
 }
};
vector<int> lines;
Projection choose(const Vec&D){int best=-1,n=126;for(int k:lines){Projection p(k);array<bool,125> h{};for(int x:D)h[p.q[x]]=true;int c=count(h.begin(),h.end(),true);if(c<n){n=c;best=k;}}
 assert(best>0);return Projection(best);
}
struct Option{int total;vector<Mask> sums;};
// All unordered lift multisets, with the necessary at-most-four-copies bound.
// S_r records the exact lift sums of all size-r submultisets.
vector<Option> options(Mask A,int n){vector<Option> out;array<int,5> c{};
 function<void(int,int)> rec=[&](int i,int left){if(i==5){if(left)return;Option o{0,vector<Mask>(n+1)};o.sums[0]=1;int k=0;
   for(int v=0;v<5;v++)for(int j=0;j<c[v];j++){o.total=(o.total+v)%5;k++;for(int r=k;r>0;r--)o.sums[r]|=rot[v][o.sums[r-1]];}
   assert(k==n&&o.sums[n]==(1<<o.total));out.push_back(move(o));return;}
  int top=(A>>i&1)?min(4,left):0;for(int z=0;z<=top;z++){c[i]=z;rec(i+1,left-z);}
 };rec(0,n);return out;
}
struct Group{int q,cap;Mask A;map<int,vector<Option>> cache;};
struct Stats{uint64_t profiles=0,empty=0,linear=0,option=0,search=0,nodes=0,joins=0,solutions=0,profileNodes=0;};
// RREF, independent from previous puncture and prefix solvers.
bool reduce(vector<Vec>&a,int n){int r=0;for(int c=0;c<n;c++){int k=r;while(k<(int)a.size()&&!a[k][c])k++;if(k==(int)a.size())continue;swap(a[r],a[k]);int f=inv(a[r][c]);for(int j=c;j<=n;j++)a[r][j]=a[r][j]*f%5;
  for(int i=0;i<(int)a.size();i++)if(i!=r&&a[i][c]){int f=5-a[i][c];for(int j=c;j<=n;j++)a[i][j]=(a[i][j]+f*a[r][j])%5;}
  r++;
 }
 for(int i=r;i<(int)a.size();i++)if(a[i][n])return false;
 a.resize(r);return true;
}
// Check the addition of one whole projected group to a partial sequence.
// A nonfinal table contains all NONEMPTY subset sums; all are proper in
// the desired 13-term sequence and avoid bad (including 0 and S).
// In the final step only the full+full combination is exempt.  A partial
// full sum has no other representation by a proper sublist, because
// otherwise its nonempty complement would have sum zero.
bool join(const Table&old,Table&out,const Table&bad,int q,const Option&o,int n,int used,int fq,int ft,bool final,int sq,int st){
 out=old;
 if(final&&(ad3[fq][mul3[n%5][q]]!=sq||(ft+o.total)%5!=st))return false;
 for(int r=1;r<=n;r++){
  int u=mul3[r%5][q];Mask m=o.sums[r];assert(m);
  // Subsets entirely in the new group.
  if(!(final&&used==0&&r==n)){if(m&bad[u])return false;out[u]|=m;}
  // Subsets meeting both old and new groups.
  for(int v=0;v<125;v++)if(old[v]){Mask x=old[v];if(final&&r==n&&v==fq)x&=~(1<<ft);if(!x)continue;
   int w=ad3[v][u];Mask z=conv[x][m];if(z&bad[w])return false;out[w]|=z;
  }
 }
 return true;
}
struct Solver{
 vector<Group> G; Table bad{};int sq,st;Stats S;Vec counts;
 // Check all projected count vectors without assigning any actual lifts.
 // Cauchy-Davenport is only used for the individual-size implication
 // |S_i(r_i)| <= |allowed fiber|, which follows just by translation.
 bool analyzeProfile(){
  S.profiles++;Vec idx;for(int i=0;i<(int)G.size();i++)if(counts[i])idx.push_back(i);int k=idx.size();
  Vec n(k),q(k);vector<Vec> maxsize(k);vector<bool> force(k,false);for(int i=0;i<k;i++){n[i]=counts[idx[i]];q[i]=G[idx[i]].q;maxsize[i]=Vec(n[i]+1,5);}
  vector<pair<Vec,int>> unique;Vec r(k);bool ok=true;
  function<void(int,int,int)> scan=[&](int i,int u,int len){if(!ok)return;if(i==k){if(len==0||len==13)return;Mask A=31^bad[u];int a=pop(A);if(!a){ok=false;return;}
    for(int j=0;j<k;j++){maxsize[j][r[j]]=min(maxsize[j][r[j]],a);if(a==1&&r[j]&&r[j]<n[j])force[j]=true;}
    if(a==1)unique.push_back({r,__builtin_ctz((unsigned)A)});
    return;}
   for(int z=0;z<=n[i];z++){r[i]=z;scan(i+1,ad3[u][mul3[z%5][q[i]]],len+z);if(!ok)return;}
  };scan(0,0,0);if(!ok){S.empty++;return false;}
  // For a uniquely allowed lift, all partially selected groups must
  // consist of one repeated lift (exchange one selected/unselected term).
  // Variables are that common lift when forced, otherwise the group total.
  vector<Vec> E;Vec row(k+1);for(int i=0;i<k;i++)row[i]=force[i]?n[i]%5:1;row[k]=st;E.push_back(row);
  for(auto&[s,a]:unique){for(int i=0;i<k;i++){assert(force[i]||s[i]==0||s[i]==n[i]);row[i]=force[i]?s[i]%5:(s[i]==n[i]);}row[k]=a;E.push_back(row);}
  if(!reduce(E,k)){S.linear++;return false;}
  vector<Mask> feasible(k,31);for(const Vec&v:E){int j=-1,c=0;for(int i=0;i<k;i++)if(v[i]){j=i;c++;}if(c==1)feasible[j]=1<<mod(v[k]*inv(v[j]));}
  vector<vector<const Option*>> O(k);for(int i=0;i<k;i++){
   auto& g=G[idx[i]];if(!g.cache.count(n[i]))g.cache.emplace(n[i],options(g.A,n[i]));
   for(const auto&o:g.cache.at(n[i])){
    bool keep=true;for(int z=1;z<=n[i];z++)if(pop(o.sums[z])>maxsize[i][z]){keep=false;break;}
    if(!keep||(force[i]&&pop(o.sums[1])!=1))continue;
    int v=force[i]?__builtin_ctz((unsigned)o.sums[1]):o.total;
    if(!(feasible[i]>>v&1))continue;
    // All nonempty subsets lying in this single group must avoid bad,
    // except the full sequence if k==1 (verified in join).
    for(int z=1;z<=n[i];z++)if(!(k==1&&z==n[i])&&(o.sums[z]&bad[mul3[z%5][q[i]]])){keep=false;break;}
    if(keep)O[i].push_back(&o);
   }
   if(O[i].empty()){S.option++;return false;}
  }
  S.search++;Vec order(k);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return make_pair(O[a].size(),a)<make_pair(O[b].size(),b);});
  // Suffix possible scalar totals, an exact necessary test independent
  // of the subset-sum state.  The projected total is already fixed.
  vector<Mask> tail(k+1);tail[k]=1;for(int j=k-1;j>=0;j--){Mask t=0;for(auto o:O[order[j]])t|=1<<o->total;tail[j]=conv[tail[j+1]][t];}
  Vec vals(k,-1);
  function<bool(int,int,int,int,const Table&)> dfs=[&](int depth,int used,int fq,int ft,const Table&T){S.nodes++;if(depth==k)return true;int i=order[depth];
   for(const auto*o:O[i]){if(!(tail[depth+1]>>mod(st-ft-o->total)&1))continue;
    vals[i]=force[i]?__builtin_ctz((unsigned)o->sums[1]):o->total;
    bool eqok=true;for(const Vec&v:E){int t=v[k];bool unknown=false;for(int j=0;j<k;j++)if(v[j]){if(vals[j]<0){unknown=true;break;}t-=v[j]*vals[j];}if(!unknown&&mod(t)){eqok=false;break;}}
    if(eqok){Table next;S.joins++;if(join(T,next,bad,q[i],*o,n[i],used,fq,ft,depth+1==k,sq,st))
      if(dfs(depth+1,used+n[i],ad3[fq][mul3[n[i]%5][q[i]]],(ft+o->total)%5,next))return true;}
    vals[i]=-1;
   }
   return false;
  };
  Table start{};if(dfs(0,0,0,0,start)){S.solutions++;return true;}return false;
 }
 // Enumerate projected multiplicities exactly, with length and total.
 bool run(){int k=G.size();counts=Vec(k);vector<array<array<bool,125>,14>> reach(k+1);reach[k][0][0]=true;
  for(int i=k-1;i>=0;i--)for(int n=0;n<=13;n++)for(int z=0;z<=min(n,G[i].cap);z++)for(int u=0;u<125;u++)if(reach[i+1][n-z][u])reach[i][n][ad3[u][mul3[z%5][G[i].q]]]=true;
  function<bool(int,int,int)> dfs=[&](int i,int len,int u){S.profileNodes++;if(!reach[i][len][u])return false;if(i==k){assert(len==0&&u==0);return analyzeProfile();}
   for(int z=0;z<=min(len,G[i].cap);z++){counts[i]=z;if(dfs(i+1,len-z,ad3[u][mul3[mod(-z)][G[i].q]]))return true;}return false;
  };return dfs(0,13,sq);
 }
};
Solver buildSolver(const Vec& D,const array<bool,625>&F,int S){
 Projection p=choose(D);Solver s;s.sq=p.q[S];s.st=p.t[S];
 for(int x=0;x<625;x++)if(F[x]||x==0||x==S)s.bad[p.q[x]]|=1<<p.t[x];
 array<Mask,125>A{};for(int x:D)A[p.q[x]]|=1<<p.t[x];
 for(int q=0;q<125;q++)if(A[q])s.G.push_back(Group{q,min(q?13:4,4*pop(A[q])),A[q],{}});
 sort(s.G.begin(),s.G.end(),[](const Group&a,const Group&b){return make_pair(a.cap,a.q)<make_pair(b.cap,b.q);});
 return s;
}
// Deliberately simple independent literal subset-state brute force on
// tiny synthetic domains. Tests both positive and negative outcomes.
bool brute(const Vec&D,const array<bool,625>&F,int S){
 function<bool(int,int,int,int,const bitset<625>&)> rec=[&](int i,int n,int sum,int copies,const bitset<625>&B){
  if(n==13)return sum==S;
  for(int j=i;j<(int)D.size();j++){
   if(j==i&&copies==4)continue;
   int x=D[j],ss=ad[sum][x];
   if(n==12&&ss!=S)continue;
   bitset<625>C=B;bool ok=true;
   for(int a=0;a<625;a++)if(B[a]){if(n==12&&a==sum)continue;int z=ad[a][x];if(!z||z==S||F[z]){ok=false;break;}C[z]=1;}
   if(ok&&rec(j,n+1,ss,j==i?copies+1:1,C))return true;
  }return false;
 };bitset<625>B;B[0]=1;return rec(0,0,0,0,B);
}
void selftest(){
 mt19937 rng(471247);int yes=0,no=0;
 for(int i=0;i<120;i++){
  Vec D{1,5,25,125};array<bool,625>F{};int S=0;
  if(i<40){Vec a{1,5,25,125};for(int j=0;j<4;j++)S=ad[S][mul[j==3?1:4][a[j]]];
   // The basis sequence is zero-sum-free; F chosen outside its entire box.
   for(int x=0;x<625;x++)if(dec<4>(x)[3]>1&&(rng()%5==0))F[x]=true;
  }else{for(int&x:D)x=1+rng()%624;S=1+rng()%624;for(int x=1;x<625;x++)if(rng()%7==0)F[x]=true;}
  if(i%3==0)D.push_back(1+rng()%624);
  sort(D.begin(),D.end());D.erase(unique(D.begin(),D.end()),D.end());D.erase(remove_if(D.begin(),D.end(),[&](int x){return x==S||F[x];}),D.end());
  auto solver=buildSolver(D,F,S);bool a=solver.run(),b=brute(D,F,S);assert(a==b);if(a)yes++;else no++;
 }
 assert(yes&&no);cerr<<"selftest exact positive "<<yes<<" negative "<<no<<endl;
}
int main(int argc,char**argv){assert(argc>=2);init();for(int d=1;d<625;d++){auto a=dec<4>(d);int i=0;while(!a[i])i++;if(a[i]==1)lines.push_back(d);}assert(lines.size()==156);
 if(string(argv[1])=="--selftest"){selftest();return 0;}
 ifstream in(argv[1]);assert(in);int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):1000000;string line;int cid=-1,tested=0,surv=0;Stats total;map<int,int> gh;
 while(getline(in,line)){if(line.empty())continue;cid++;if(cid<start)continue;if(cid>=end)break;istringstream is(line);array<int,12> y{};for(int&x:y){is>>x;assert(is&&x>=0&&x<625);}array<bool,625> pair{},F{};int S=0;for(int x:y)S=ad[S][mul[4][x]];
  for(int g=0;g<12;g++){int n;is>>n;assert(is&&n>0);Vec d(n);for(int&x:d){is>>x;assert(is&&x>=0&&x<625);}assert(find(d.begin(),d.end(),y[g])!=d.end());for(int u:d)for(int v:d)pair[ad[u][v]]=true;}
  int extra;assert(!(is>>extra));for(int m:masks){int x=0;for(int g=0;g<12;g++)if(m>>g&1)x=ad[x][mul[4][y[g]]];F[x]=true;}
  assert(S&&!F[0]&&!F[S]);Vec D;for(int x=1;x<625;x++)if(pair[x]&&x!=S&&!F[x]&&!F[ad[S][mul[4][x]]])D.push_back(x);
  Projection p=choose(D);Solver s;s.sq=p.q[S];s.st=p.t[S];F[0]=F[S]=true;
  for(int x=0;x<625;x++)if(F[x])s.bad[p.q[x]]|=1<<p.t[x];
  array<Mask,125>A{};for(int x:D)A[p.q[x]]|=1<<p.t[x];
  for(int q=0;q<125;q++)if(A[q])s.G.push_back(Group{q,min(q?13:4,4*pop(A[q])),A[q],{}});
  sort(s.G.begin(),s.G.end(),[](const Group&a,const Group&b){return make_pair(a.cap,a.q)<make_pair(b.cap,b.q);});gh[s.G.size()]++;
  cerr<<"start case "<<cid<<" groups "<<s.G.size()<<" D "<<D.size()<<endl;bool yes=s.run();tested++;surv+=yes;auto z=s.S;
  cout<<"case "<<cid<<" groups "<<s.G.size()<<" line "<<p.line<<" domain "<<D.size()<<" profiles "<<z.profiles<<" empty "<<z.empty<<" linear "<<z.linear<<" options "<<z.option<<" searches "<<z.search<<" nodes "<<z.nodes<<" joins "<<z.joins<<" profileNodes "<<z.profileNodes<<" survivor "<<yes<<endl;
  total.profiles+=z.profiles;total.empty+=z.empty;total.linear+=z.linear;total.option+=z.option;total.search+=z.search;total.nodes+=z.nodes;total.joins+=z.joins;total.profileNodes+=z.profileNodes;
 }
 cerr<<"tested "<<tested<<" survivors "<<surv<<" profiles "<<total.profiles<<" empty "<<total.empty<<" linear "<<total.linear<<" options "<<total.option<<" searches "<<total.search<<" nodes "<<total.nodes<<" joins "<<total.joins<<" profileNodes "<<total.profileNodes<<'\n';for(auto[k,v]:gh)cerr<<"groups "<<k<<' '<<v<<'\n';
 return surv?1:0;
}
