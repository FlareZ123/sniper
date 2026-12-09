#include <algorithm>
#include <array>
#include <set>
#include <map>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
constexpr int N=5, E=10, R=N*(N-1)/2;
using Mask=uint16_t;
vector<pair<int,int>> pairs;
struct Part{Mask eq;int rank;array<int,N> a;};
vector<Part> parts;
vector<int> binary;
vector<array<int,N>> perms;
vector<vector<int>> pmap;
vector<vector<int>> idim;
vector<int> nonzero;
array<int,1<<R> partID;
// Valid cancellation graph = disjoint complete bipartite components.
bool cancellation(Mask m){
 int color[N];fill(color,color+N,-1);
 for(int s=0;s<N;s++)if(color[s]<0){
  int comp=0;vector<int> q={s};color[s]=0;
  for(size_t t=0;t<q.size();t++){
   int x=q[t];comp|=1<<x;
   for(int e=0;e<E;e++)if(m>>e&1){auto [a,b]=pairs[e];int y=(a==x?b:b==x?a:-1);if(y<0)continue;if(color[y]<0)color[y]=1-color[x],q.push_back(y);else if(color[y]==color[x])return false;}
  }
  for(int e=0;e<E;e++){auto [a,b]=pairs[e];if((comp>>a&1)&&(comp>>b&1)&&((bool)(m>>e&1)!=(color[a]!=color[b])))return false;}
 }
 return true;
}
vector<Mask> valid;
void init(){
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)pairs.emplace_back(i,j);
 array<int,N> a{};
 auto gen=[&](auto&&self,int i,int ma)->void{
  if(i==N){Mask m=0;for(int e=0;e<R;e++)if(a[pairs[e].first]==a[pairs[e].second])m|=1<<e;parts.push_back({m,ma,a});return;}
  for(int x=0;x<=ma+1;x++){a[i]=x;self(self,i+1,max(ma,x));}
 };gen(gen,1,0);
 partID.fill(-1);for(int i=0;i<(int)parts.size();i++){partID[parts[i].eq]=i;if(parts[i].rank==1)binary.push_back(i);if(parts[i].rank)nonzero.push_back(i);}
 assert(parts.size()==52&&binary.size()==15);
 iota(a.begin(),a.end(),0);do{perms.push_back(a);}while(next_permutation(a.begin(),a.end()));
 pmap.assign(perms.size(),vector<int>(parts.size()));
 for(int p=0;p<(int)perms.size();p++)for(int i=0;i<(int)parts.size();i++){
  Mask m=0;for(int e=0;e<R;e++){auto [x,y]=pairs[e];if(parts[i].a[perms[p][x]]==parts[i].a[perms[p][y]])m|=1<<e;}pmap[p][i]=partID[m];assert(partID[m]>=0);
 }
 idim.assign(parts.size(),vector<int>(parts.size()));
 for(int i=0;i<(int)parts.size();i++)for(int j=0;j<(int)parts.size();j++){
  int b[N];iota(b,b+N,0);auto root=[&](int x){while(b[x]!=x)x=b[x];return x;};
  for(int e=0;e<R;e++)if(((parts[i].eq|parts[j].eq)>>e)&1){auto [x,y]=pairs[e];b[root(x)]=root(y);}
  int k=0;for(int x=0;x<N;x++)k+=b[x]==x;idim[i][j]=k-1;
 }
 for(int m=0;m<1<<E;m++)if(cancellation(m))valid.push_back(m);
 cerr<<"valid cancellation graphs "<<valid.size()<<"\n";
}
constexpr int D=N*(N-1);
using Row=array<int64_t,D>;
Row coord(int v,int x,int y){Row a{};if(x)a[v*(N-1)+x-1]++;if(y)a[v*(N-1)+y-1]--;return a;}
Row plusrow(Row a,const Row&b,int sign=1){for(int i=0;i<D;i++)a[i]+=sign*b[i];return a;}
struct Basis{
 array<Row,D> mat{};array<bool,D> used{};
 static void norm(Row&r){int64_t g=0;for(auto a:r)g=gcd(g,a);if(g<0)g=-g;if(g>1)for(auto &a:r)a/=g;}
 int reduce(Row&r)const{for(int j=0;j<D;j++)if(r[j]){
  if(!used[j])return j;
  int64_t a=mat[j][j],b=r[j],g=gcd(a,b);a/=g;b/=g;
  for(int k=j;k<D;k++){
   __int128 z=(__int128)a*r[k]-(__int128)b*mat[j][k];
   if(z<numeric_limits<int64_t>::min()+1||z>numeric_limits<int64_t>::max())throw overflow_error("exact elimination exceeded int64");
   r[k]=(int64_t)z;
  }norm(r);
 }return D;}
 void add(Row r){int j=reduce(r);if(j<D){assert(!used[j]);mat[j]=r;used[j]=true;}}
 bool implied(Row r)const{return reduce(r)==D;}
 bool injective()const{for(int v=0;v<N;v++)for(auto [x,y]:pairs)if(implied(coord(v,x,y)))return false;return true;}
 bool noAffinePair()const{for(auto [u,v]:pairs){bool forced=true;for(int x=1;x<N;x++)if(!implied(plusrow(coord(u,x,0),coord(v,x,0),-1))){forced=false;break;}if(forced)return false;}return true;}
};
array<array<Row,R>,E> forms;
void initForms(){for(int e=0;e<E;e++){auto [u,v]=pairs[e];for(int r=0;r<R;r++){auto [x,y]=pairs[r];forms[e][r]=plusrow(coord(u,x,y),coord(v,x,y));}}}
Mask closure(Mask m){int b[N];iota(b,b+N,0);auto root=[&](int x){while(b[x]!=x)x=b[x];return x;};for(int r=0;r<R;r++)if(m>>r&1){auto [x,y]=pairs[r];b[root(x)]=root(y);}Mask c=0;for(int r=0;r<R;r++)if(root(pairs[r].first)==root(pairs[r].second))c|=1<<r;return c;}
using Profile=array<Mask,E>;
Profile canonical(Profile a){Profile best=a;sort(best.begin(),best.end());for(size_t g=0;g<perms.size();g++){Profile b{};for(int e=0;e<E;e++)b[e]=parts[pmap[g][partID[a[e]]]].eq;sort(b.begin(),b.end());best=min(best,b);}return best;}
// Find 4 disjoint groups of readings, each group distinguishing every row pair.
bool fourGroups(const Profile&p){
 array<Mask,1<<E> meet{};meet[0]=(1<<R)-1;
 vector<Mask> good;
 for(int s=1;s<1<<E;s++){int j=__builtin_ctz((unsigned)s);meet[s]=meet[s^(1<<j)]&p[j];if(!meet[s]&&none_of(good.begin(),good.end(),[&](Mask m){return (m&s)==m;}))good.push_back(s);}
 auto f=[&](auto&&self,Mask avail,int k,int lo)->bool{if(k==0)return true;if(__builtin_popcount((unsigned)avail)<k)return false;for(int i=lo;i<(int)good.size();i++)if((avail&good[i])==good[i]&&self(self,avail^good[i],k-1,i+1))return true;return false;};
 return f(f,(1<<E)-1,4,0);
}
struct Term{int weight;Mask m,n;bool mono;};
struct Certificate{int scale;vector<Term> terms;};
// Each term is an integer nonnegative multiple of a partition Shannon gap.
map<Profile,Certificate> certs={
 {{1,134,198,198,266,298,298,896,1008,1008},{1,{
  {1,0,1,true},
  {1,1,4,false},
  {1,1,266,false},
  {1,37,256,false},
  {1,134,293,false},
  {2,192,298,false},
  {2,198,1008,false},
  {1,347,896,false},
 }}},
 {{1,20,24,184,184,340,340,524,910,910},{5,{
  {3,1,16,false},
  {2,1,260,false},
  {2,4,134,true},
  {2,8,32,false},
  {2,16,134,false},
  {2,16,512,false},
  {3,19,524,false},
  {3,20,24,false},
  {2,20,136,false},
  {2,24,910,false},
  {2,40,340,false},
  {2,128,528,false},
  {2,136,183,false},
  {2,184,293,false},
  {4,184,340,false},
  {4,184,910,false},
  {2,340,524,false},
  {2,340,910,false},
  {2,540,896,false},
  {2,910,1008,false},
 }}},
 {{1,134,198,198,266,298,298,524,540,540},{1,{
  {1,1,2,false},
  {1,4,266,false},
  {1,4,298,false},
  {1,19,524,false},
  {1,134,540,false},
  {1,198,298,false},
  {1,198,540,false},
 }}},
 {{1,134,136,184,184,198,198,266,298,298},{1,{
  {1,1,2,false},
  {1,19,136,false},
  {1,128,266,false},
  {1,128,298,false},
  {1,134,184,false},
  {1,184,198,false},
  {1,198,298,false},
 }}},
};
bool verify(const Profile&p,const Certificate&cert){
 array<int,1<<R> coeff{};for(auto m:p)coeff[m]+=cert.scale;
 for(auto t:cert.terms){if(t.weight<0||partID[t.m]<0||partID[t.n]<0)return false;coeff[t.m]-=t.weight;if(t.mono){if((t.m&t.n)!=t.m)return false;coeff[t.n]+=t.weight;}else{coeff[t.n]-=t.weight;coeff[t.m&t.n]+=t.weight;coeff[closure(t.m|t.n)]+=t.weight;}}
 for(int m=0;m<(1<<R)-1;m++)if(coeff[m]<(m==0?4*cert.scale:0))return false;
 return true;
}
set<Profile> allProfiles,hardProfiles;uint64_t groupLeaves=0,certificateLeaves=0;
void checkLeaf(const array<int,E>&chosen){Profile p;for(int e=0;e<E;e++)p[e]=parts[chosen[e]].eq;p=canonical(p);allProfiles.insert(p);if(fourGroups(p)){groupLeaves++;return;}auto it=certs.find(p);if(it==certs.end()||!verify(p,it->second)){cerr<<"UNRESOLVED profile";for(int m:p)cerr<<" "<<m;cerr<<"\n";throw runtime_error("unresolved entropy profile");}hardProfiles.insert(p);certificateLeaves++;}
struct Search{
 Mask bm;vector<int> order;vector<array<uint8_t,1<<E>> possible;
 array<int,E> chosen{};array<Mask,R> eq{};array<int,52> den{};array<uint64_t,E+1> calls{};uint64_t leaves=0;array<uint64_t,E> linearReject{};
 vector<int> allPerms;
 Search(Mask b):bm(b){
  // Binary first, with a greedily chosen order maximizing constraints.
  Mask assigned=0;
  for(int d=0;d<E;d++){
   int best=-1,bscore=-1;
   for(int e=0;e<E;e++)if(!(assigned>>e&1)){
    auto [x,y]=pairs[e];int score=(bm>>e&1)?100:0;
    for(int f=0;f<E;f++)if(assigned>>f&1){auto [u,v]=pairs[f];if(x==u||x==v||y==u||y==v)score+=1;}
    if(score>bscore)best=e,bscore=score;
   }
   order.push_back(best);assigned|=1<<best;
  }
  possible.resize(E+1);assigned=0;for(int d=0;d<=E;d++){
   possible[d].fill(0);for(auto m:valid)possible[d][m&assigned]=1;
   if(d<E)assigned|=1<<order[d];
  }
  allPerms.resize(perms.size());iota(allPerms.begin(),allPerms.end(),0);
 }
 void rec(int d,int rank,const vector<int>& group,const Basis& base){
  calls[d]++;
  if(d==E){leaves++;checkLeaf(chosen);return;}
  int e=order[d],bit=1<<e,rb=(bm&bit)?1:2;
  int later=0;for(int j=d+1;j<E;j++)later+=(bm>>order[j]&1)?1:2;
  int maxr=15-rank-later;if(maxr<rb)return;
  Mask yes=0,no=0;
  for(int r=0;r<R;r++){
   bool c0=possible[d+1][eq[r]],c1=possible[d+1][eq[r]|bit];
   if(!c0&&!c1)return;
   if(!c0)yes|=1<<r;
   if(!c1)no|=1<<r;
  }
  for(int p:nonzero){auto pp=parts[p];if((rb==1?pp.rank!=1:pp.rank<2)||pp.rank>maxr)continue;
   if((pp.eq&yes)!=yes||(pp.eq&no))continue;
   bool canonical=true;for(int g:group)if(pmap[g][p]<p){canonical=false;break;}if(!canonical)continue;
   bool dense=false;for(int q:nonzero)if(den[q]+idim[p][q]>=4*parts[q].rank){dense=true;break;}if(dense)continue;
   Basis next=base;
   for(int r=0;r<R;r++)if(pp.eq>>r&1)next.add(forms[e][r]);
   bool feasible=next.injective()&&next.noAffinePair();
   if(feasible)for(int j=0;j<=d&&feasible;j++){
    int f=order[j];Mask em=(j==d?pp.eq:parts[chosen[f]].eq);
    for(int r=0;r<R;r++)if(!(em>>r&1)&&next.implied(forms[f][r])){feasible=false;break;}
   }
   if(!feasible){linearReject[d]++;continue;}
   chosen[e]=p;for(int r=0;r<R;r++)if(pp.eq>>r&1)eq[r]|=bit;
   for(int q:nonzero)den[q]+=idim[p][q];
   vector<int> sub;for(int g:group)if(pmap[g][p]==p)sub.push_back(g);
   rec(d+1,rank+pp.rank,sub,next);
   for(int q:nonzero)den[q]-=idim[p][q];
   for(int r=0;r<R;r++)if(pp.eq>>r&1)eq[r]^=bit;
  }
 }
 void run(){rec(0,0,allPerms,Basis{});cout<<"graph "<<bm<<" binaries "<<__builtin_popcount(bm)<<" calls ";for(auto c:calls)cout<<c<<" ";cout<<"linearReject ";for(auto c:linearReject)cout<<c<<" ";cout<<"leaves "<<leaves<<"\n"<<flush;}
};
int main(){init();initForms();vector<Mask> graphs;for(int m=0;m<1<<E;m++)if(__builtin_popcount((unsigned)m)>=5){
 bool least=true;for(auto perm:perms){int k=0;for(int e=0;e<E;e++)if(m>>e&1){auto [x,y]=pairs[e];x=perm[x];y=perm[y];if(x>y)swap(x,y);k|=1<<int(find(pairs.begin(),pairs.end(),pair<int,int>{x,y})-pairs.begin());}if(k<m){least=false;break;}}
 if(least)graphs.push_back(m);
 }
 assert(graphs.size()==20);
 for(auto b:graphs)Search(b).run();
 cout<<"canonical profiles "<<allProfiles.size()<<"; four-group leaves "<<groupLeaves<<"; Shannon-certificate leaves "<<certificateLeaves<<"; hard profiles "<<hardProfiles.size()<<"\n";
 assert(groupLeaves+certificateLeaves==189&&allProfiles.size()==26&&hardProfiles.size()==4);
 cout<<"PASS weighted five-row entropy\n";
}
