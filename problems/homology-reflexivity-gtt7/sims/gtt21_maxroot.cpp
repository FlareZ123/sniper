#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t; using I=int64_t; using W=__int128_t;
static constexpr int NMAX=8, KMAX=18, LMAX=2*KMAX+1;
int pc(U x){return __builtin_popcountll(x);} int first(U x){assert(x);return __builtin_ctzll(x);}
U bit(int i){return U(1)<<i;}
bool rel(U P,int i,int j){return (P>>(8*i+j))&1;}
// Canonical directed posets: sort invariant degree pairs, permute within ties.
// This does not require natural labelings or linear-extension orbit marking.
U canon(U P,int n){
  array<int,8> in{},out{},order{},perm{}; array<bool,8> used{};
  for(int i=0;i<n;++i){order[i]=i;for(int j=0;j<n;++j){in[i]+=rel(P,j,i);out[i]+=rel(P,i,j);}}
  auto typ=[&](int i){return pair<int,int>{in[i],out[i]};};
  for(int i=1;i<n;++i){int v=order[i],j=i;while(j>0&&typ(v)<typ(order[j-1])){order[j]=order[j-1];--j;}order[j]=v;}
  U best=~U(0);
  auto rec=[&](auto&&self,int d)->void{
    if(d==n){U Q=0;for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(rel(P,perm[i],perm[j]))Q|=bit(8*i+j);best=min(best,Q);return;}
    for(int ii=0;ii<n;++ii){int i=order[ii];if(used[i]||typ(i)!=typ(order[d]))continue;
      // Vertices with identical full predecessor/successor sets are twins.
      bool dup=false;for(int jj=0;jj<ii;++jj){int j=order[jj];if(used[j]||typ(j)!=typ(i))continue;bool same=true;for(int k=0;k<n;++k)if(rel(P,i,k)!=rel(P,j,k)||rel(P,k,i)!=rel(P,k,j)){same=false;break;}if(same){dup=true;break;}}
      if(dup)continue;
      used[i]=true;perm[d]=i;self(self,d+1);used[i]=false;
    }
  };rec(rec,0);assert(best!=~U(0));return best;
}
vector<U> all_posets(int n){vector<U> P{0};for(int m=0;m<n;++m){unordered_set<U> Q;for(U p:P)for(int S=0;S<(1<<m);++S){bool ideal=true;for(int i=0;i<m&&ideal;++i)if(S&(1<<i))for(int j=0;j<m;++j)if(rel(p,j,i)&&!(S&(1<<j))){ideal=false;break;}if(!ideal)continue;U q=p;for(int i=0;i<m;++i)if(S&(1<<i))q|=bit(8*i+m);Q.insert(canon(q,m+1));}P.assign(Q.begin(),Q.end());sort(P.begin(),P.end());cerr<<"posets "<<m+1<<" "<<P.size()<<"\n";}return P;}
U natural(U p,int n){array<int,8> a{};U remaining=(bit(n)-1);for(int i=0;i<n;++i){int v=-1;for(int j=0;j<n;++j)if((remaining&bit(j))){bool minimal=true;for(int k=0;k<n;++k)if((remaining&bit(k))&&rel(p,k,j))minimal=false;if(minimal){v=j;break;}}assert(v>=0);a[i]=v;remaining^=bit(v);}U q=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(rel(p,a[i],a[j]))q|=bit(8*i+j);return q;}
// Literals: 0 is zero, 2*i+1 is +u_i, 2*i+2 is -u_i.
int opp(int x){return x==0?0:((x&1)?x+1:x-1);}int lit(int j,int sign){return 2*j+(sign==1?1:2);}
struct Tri{array<int,3> v;array<int,3> l;};
struct H{array<int,3> v;int a,b;}; // comparison literal a <= literal b
struct Stats{U pos=0,states=0,pruned=0,nostrict=0,rankStates=0,bases=0,invertible=0,patterns=0,box=0,feasible=0,maxroot=0;};
using Reach=array<U,LMAX>;
// Maintain exact reachability after adding a single directed arc.
void arc(Reach &R,int a,int b,int L){if(R[a]&bit(b))return;U dest=R[b];for(int i=0;i<L;++i)if(R[i]&bit(a))R[i]|=dest;}
bool eq(const Reach&R,int a,int b){return (R[a]&bit(b))&&(R[b]&bit(a));}
void zero_close(Reach &R,int L){bool changed=true;while(changed){changed=false;for(int a=1;a<L;++a)if(eq(R,a,opp(a))&&!eq(R,a,0)){arc(R,a,0,L);arc(R,0,a,L);changed=true;}}}
struct Labels{array<int,LMAX> v{};int k=0;string key;};
Labels labels(const Reach &R,int K){Labels z;int L=2*K+1;array<int,LMAX> rep{},id{};for(int a=0;a<L;++a){int r=0;while(!eq(R,a,r))++r;assert(r<L);rep[a]=r;}
 for(int j=0;j<K;++j){int a=2*j+1,b=a+1,ra=rep[a],rb=rep[b];if(ra==0){assert(rb==0);}else if(!id[ra]){assert(ra!=rb&&!id[rb]);id[ra]=++z.k;id[rb]=-z.k;}z.v[a]=id[ra];z.v[b]=id[rb];assert(z.v[b]==-z.v[a]);z.key.push_back(char(z.v[a]+KMAX));}return z;}
// Exact inverse via fraction-free Gauss-Jordan; verify A V = d I.
using Row=array<int,KMAX>;
bool inv(const vector<Row>&A,int k,array<array<I,KMAX>,KMAX>&V,I&d){
  I m[KMAX][2*KMAX]{};for(int i=0;i<k;++i){for(int j=0;j<k;++j)m[i][j]=A[i][j];m[i][k+i]=1;}
  I prev=1;
  for(int p=0;p<k;++p){int j=p;while(j<k&&!m[j][p])++j;if(j==k)return false;if(j!=p)for(int c=0;c<2*k;++c)swap(m[j][c],m[p][c]);I piv=m[p][p];
    for(int r=0;r<k;++r)if(r!=p){I t=m[r][p];for(int c=0;c<2*k;++c)if(c!=p){W v=W(piv)*m[r][c]-W(t)*m[p][c];assert(v%prev==0);W q=v/prev;assert(q>=INT64_MIN&&q<=INT64_MAX);m[r][c]=I(q);}m[r][p]=0;}
    prev=piv;
  }
  d=m[0][0];assert(d);for(int i=0;i<k;++i){assert(m[i][i]==d);for(int j=0;j<k;++j){assert(i==j||!m[i][j]);V[i][j]=m[i][k+j];}}
  if(d<0){d=-d;for(int i=0;i<k;++i)for(int j=0;j<k;++j)V[i][j]=-V[i][j];}
  for(int i=0;i<k;++i)for(int j=0;j<k;++j){W s=0;for(int t=0;t<k;++t)s+=W(A[i][t])*V[t][j];assert(s==(i==j?d:0));}
  return true;
}
int norm(const Row&r,int k){int s=0;for(int j=0;j<k;++j)s+=abs(r[j]);return s;}
I val(int lit,const Labels&z,const array<I,KMAX>&w){int a=z.v[lit];return a>0?w[a-1]:a<0?-w[-a-1]:0;}
Row compress(const Tri&t,const Labels&z){Row r{};for(int a:t.l){int j=z.v[a];if(j>0)++r[j-1];else if(j<0)--r[-j-1];}return r;}
struct Search{
 int n,K,L,r;bool maxprune;U poset;Stats &s;vector<H> hs;vector<Tri> ts;array<int,8> base{};unordered_set<string> seen;
 set<I>&denoms;map<I,vector<I>>&witnesses;int ordinal;
 Search(int n_,U p,Stats&st,bool mp,set<I>&ds,map<I,vector<I>>&ws,int o):n(n_),maxprune(mp),poset(p),s(st),denoms(ds),witnesses(ws),ordinal(o){
   int idx[8][8];K=0;r=pc(p);for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){if(rel(p,i,j)){idx[i][j]=-1;++base[i];++base[j];}else idx[i][j]=K++;}assert(K<=KMAX);L=2*K+1;
   for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)for(int c=b+1;c<n;++c){array<int,3> v{a,b,c};array<int,3> ii{idx[a][b],idx[b][c],idx[a][c]};int sg[3]={1,1,-1};int fixed=0,m=0;array<int,3> ls{};for(int j=0;j<3;++j)if(ii[j]<0)fixed+=sg[j];else ls[m++]=lit(ii[j],sg[j]);
     if(m==0){assert(abs(fixed)==1);for(int x:v)++base[x];}
     if(m==1)assert(fixed==0);
     if(m==2){assert(abs(fixed)==1);if(fixed==-1){ls[0]=opp(ls[0]);ls[1]=opp(ls[1]);}hs.push_back({v,ls[0],opp(ls[1])});}
     if(m==3){assert(fixed==0);ts.push_back({v,ls});}
   }
 }
 void candidate(const Labels&z,const vector<Row>&rs){int k=z.k;vector<Row>A;
   auto comb=[&](auto&&self,int start)->void{if((int)A.size()==k){++s.bases;array<array<I,KMAX>,KMAX>V{};I d;if(!inv(A,k,V,d))return;++s.invertible;
       // Exact necessary strict-box bound for all sign vectors.
       for(int i=0;i<k;++i){I sum=0,mx=0;for(int j=0;j<k;++j){I a=llabs(V[i][j]);sum+=a;mx=max(mx,a);}if(2*mx-sum>=d)return;}
       array<I,KMAX>w{};
       auto signs=[&](auto&&re,int j)->void{if(j==k){++s.patterns;for(int i=0;i<k;++i)if(llabs(w[i])>=d)return;++s.box;
           for(const H&h:hs)if(val(h.a,z,w)>val(h.b,z,w))return;
           array<int,8> deg=base;for(const H&h:hs)if(val(h.a,z,w)==val(h.b,z,w))for(int v:h.v)++deg[v];
           for(const Tri&t:ts){I v=0;for(int a:t.l)v+=val(a,z,w);if(llabs(v)>d)return;if(llabs(v)==d)for(int x:t.v)++deg[x];}
           if(maxprune&&*max_element(deg.begin(),deg.begin()+n)>r)return;
           ++s.feasible; // exact candidate satisfying all original inequalities
           I common=d;for(int i=0;i<k;++i)common=gcd(common,llabs(w[i]));I centered=d/common;
           // Full GTT numerator coordinate denominators after x=(z+1)/2.
           I gd=2*d;for(int i=0;i<K;++i)gd=gcd(gd,d+val(2*i+1,z,w));I den=2*d/gd;
           if(denoms.insert(den).second){vector<I> full;full.push_back(d);full.push_back(centered);full.push_back(ordinal);full.push_back((I)poset);for(int i=0;i<K;++i)full.push_back(val(2*i+1,z,w));witnesses[den]=full;cout<<"NEW denominator "<<den<<" centered="<<centered<<" poset="<<ordinal<<" mask="<<poset<<" d="<<d<<" free=";for(int i=0;i<K;++i)cout<<val(2*i+1,z,w)<<",";cout<<"\n"<<flush;}
           return;}
         // Branch over all signs. No numerical pruning.
         for(int sign:{-1,1}){for(int i=0;i<k;++i)w[i]+=sign*V[i][j];re(re,j+1);for(int i=0;i<k;++i)w[i]-=sign*V[i][j];}
       };signs(signs,0);return;}
     int need=k-(int)A.size();for(int i=start;i+need<=(int)rs.size();++i){A.push_back(rs[i]);self(self,i+1);A.pop_back();}};comb(comb,0);
 }
 void dfs(Reach R){zero_close(R,L);Labels z=labels(R,K);if(!seen.insert(z.key).second)return;++s.states;
   if(!z.k)return;
   array<int,8> deg=base;
   for(const H&h:hs)if(eq(R,h.a,h.b))for(int x:h.v)++deg[x];
   if(maxprune&&*max_element(deg.begin(),deg.begin()+n)>r){++s.pruned;return;}
   int budget=0;for(int i=0;i<n;++i)budget+=r-deg[i];
   // Descendants decrease k by at most the number of newly forced tight
   // homogeneous rows; each such row costs three units of degree budget.
   if(maxprune&&budget<3*z.k){++s.pruned;return;}
   // Every already forced type-2 row consumes degree at its three vertices.
   // A type-3 row touching a saturated vertex cannot be tight in a maximal-root chart.
   vector<Row> rs;array<bool,KMAX> support{};bool any=false;
   for(int j=0;j<(int)ts.size();++j){auto&t=ts[j];if(maxprune&&any_of(t.v.begin(),t.v.end(),[&](int v){return deg[v]>=r;}))continue;Row a=compress(t,z);if(norm(a,z.k)<2)continue;any=true;for(int i=0;i<z.k;++i)if(a[i]){support[i]=true;}
     for(int i=0;i<z.k;++i)if(a[i]){if(a[i]<0)for(int j=0;j<z.k;++j)a[j]=-a[j];break;}
     rs.push_back(a);}
   // A norm<=1 row stays norm<=1 under further signed identification,
   // and degree saturation is monotone. If none can be tight, descendants
   // cannot contain a nonzero vertex.
   if(!any){++s.nostrict;return;}
   sort(rs.begin(),rs.end());rs.erase(unique(rs.begin(),rs.end()),rs.end());
   if((int)rs.size()>=z.k&&all_of(support.begin(),support.begin()+z.k,[](bool b){return b;})&&(!maxprune||budget>=3*z.k)){++s.rankStates;candidate(z,rs);}
   // Every possible active homogeneous comparison is an equality branch.
   // Existing transitive reachability plus the reverse and its antipode
   // gives the exact new closure. Canonical SCC partition is the state key.
   bool tried[LMAX][LMAX]{};
   for(const H&h:hs)if(!eq(R,h.a,h.b)){
     int a=h.a,b=h.b;int va=z.v[a]+KMAX,vb=z.v[b]+KMAX;
     if(tried[va][vb])continue;
     tried[va][vb]=tried[2*KMAX-vb][2*KMAX-va]=true;
     // A non-cover equality is implied by equality along a saturated chain.
     bool cover=true;for(int c=0;c<L;++c)if((R[a]&bit(c))&&(R[c]&bit(b))&&!eq(R,a,c)&&!eq(R,c,b)){cover=false;break;}
     if(!cover)continue;
     Reach Q=R;arc(Q,b,a,L);arc(Q,opp(a),opp(b),L);dfs(Q);
   }
 }
 void run(){if(K==0||ts.empty()||K>(int)(hs.size()+ts.size()))return;Reach R{};for(int i=0;i<L;++i)R[i]=bit(i);for(const H&h:hs){arc(R,h.a,h.b,L);arc(R,opp(h.b),opp(h.a),L);}dfs(R);}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):7;assert(n==7||n==8);int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):1000000;bool maxprune=argc<=4||atoi(argv[4])!=0;auto t0=chrono::steady_clock::now();auto P=all_posets(n);int total=0,usable=0;Stats s;set<I> denoms;map<I,vector<I>> witnesses;int d=n*(n-1)/2,threshold=(3*d+n)/(n+1);for(U p:P)if(pc(p)>=threshold){int j=total++;if(j<start||j>=end)continue;U q=natural(p,n);assert(pc(q)==pc(p));Search S(n,q,s,maxprune,denoms,witnesses,j);++s.pos;if(S.K&& !S.ts.empty()&&S.K<=(int)(S.hs.size()+S.ts.size()))++usable;S.run();if(j%500==499)cerr<<"processed "<<j+1<<" states "<<s.states<<"\n";}
 cout<<"n="<<n<<" all="<<P.size()<<" threshold="<<threshold<<" eligible="<<total<<" shard="<<start<<":"<<end<<" processed="<<s.pos<<" usable="<<usable<<" states="<<s.states<<" maxroot_pruned="<<s.pruned<<" no_possible_type3="<<s.nostrict<<" rankstates="<<s.rankStates<<" bases="<<s.bases<<" invertible="<<s.invertible<<" signs="<<s.patterns<<" strict_box="<<s.box<<" feasible="<<s.feasible<<" denominators=";for(I a:denoms)cout<<a<<",";cout<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"s\n";
 if(n==7){assert(P.size()==2045&&total==1790);assert(s.feasible==0);}if(n==8)assert(P.size()==16999);}
