// Exact quotient-cover lift search for translation weight four.
// Each of nine layers has a set of 27 quotient symbols of fixed size.
// Layer domains are filtered by necessary coverage and Hall-capacity tests.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using M=uint32_t;
constexpr M FULL=(1u<<27)-1;
inline int pc(M m){return __builtin_popcount(m);}
struct Mask{M c,i;};
using Dom=vector<Mask>;
using State=array<Dom,9>;
array<M,27> ball;
array<array<int,4>,9> nb;
array<int,9> countz,extz;
array<array<bool,9>,9> adjacent{};
uint64_t nodes=0,propagations=0;
int zbase,delta;
M orbbase;
int add3(int a,int b,int dim){
 int c=0,p=1;for(int i=0;i<dim;i++,p*=3){c+=((a%3+b%3)%3)*p;a/=3;b/=3;}return c;
}
void init(){
 for(int a=0;a<27;a++){
    ball[a]=1u<<a;
    for(int b:{1,2,3,6,9,18,13,26})ball[a]|=1u<<add3(a,b,3);
    assert(pc(ball[a])==9);
 }
 for(int z=0;z<9;z++){int j=0;for(int d:{1,2,3,6}){int y=add3(z,d,2);nb[z][j++]=y;adjacent[z][y]=true;extz[z]+=countz[y];}}
}
void domain_rec(Dom& out,int lo,int k,M c,M i,int target){
 if(!k){if(pc(i)>=target)out.push_back({c,i});return;}
 for(int a=lo;a<=27-k;a++)domain_rec(out,a+1,k-1,c|(1u<<a),i|ball[a],target);
}
struct Info{M poss=0,mand=FULL,iposs=0,imand=FULL;int rem;};

// For a fixed prospective internal mask, exactly solve its four-neighbor
// coverage requirement by meet-in-the-middle union masks. A subset-zeta
// transform answers whether a complementary superset can be supplied.
bool local_support(const State& s,int z,Mask a,array<vector<char>,4>& support){
 M need=FULL^a.i;
 int q=pc(need);
 assert(q<=15);
 int lim=1<<q,all=lim-1;
 array<int,27> map{};
 int bit=0;for(M x=need;x;x&=x-1)map[__builtin_ctz(x)]=1<<bit++;
 auto compress=[&](M x){
   int k=0;for(x&=need;x;x&=x-1)k|=map[__builtin_ctz(x)];
   return k;
 };
 array<vector<int>,4> proj,distinct;
 for(int i=0;i<4;i++){
   vector<char> seen(lim);
   int y=nb[z][i];
   proj[i].reserve(s[y].size());
   for(auto d:s[y]){
      int p=compress(d.c);proj[i].push_back(p);
      if(!seen[p]){seen[p]=1;distinct[i].push_back(p);}
   }
 }
 // Select the cheapest pairing.
 array<int,4> order{0,1,2,3},best=order;
 uint64_t cost=UINT64_MAX;
 for(int j=1;j<4;j++){
    array<int,4> o{0,j,0,0};int pos=2;for(int i=1;i<4;i++)if(i!=j)o[pos++]=i;
    uint64_t v=uint64_t(distinct[o[0]].size())*distinct[o[1]].size()+uint64_t(distinct[o[2]].size())*distinct[o[3]].size();
    if(v<cost){cost=v;best=o;}
 }
 auto pair_supersets=[&](int i,int j){
   vector<char> can(lim);
   for(int a:distinct[i])for(int b:distinct[j])can[a|b]=1;
   for(int b=1;b<lim;b<<=1)for(int x=0;x<lim;x++)if(!(x&b))can[x]|=can[x|b];
   return can;
 };
 auto left=pair_supersets(best[0],best[1]);
 auto right=pair_supersets(best[2],best[3]);
 array<vector<char>,4> good;
 for(auto& v:good)v.resize(lim);
 bool feasible=false;
 for(int t=0;t<4;t+=2){
    int i=best[t],j=best[t+1];const auto& other=t?left:right;
    for(int a:distinct[i])for(int b:distinct[j])if(other[all^(a|b)]){
       good[i][a]=good[j][b]=1;feasible=true;
    }
 }
 if(!feasible)return false;
 for(int i=0;i<4;i++)for(size_t j=0;j<proj[i].size();j++)if(good[i][proj[i][j]])support[i][j]=1;
 return true;
}
bool propagate(State& s){
 bool change=true;
 while(change){
  propagations++;change=false;
  array<Info,9> info;
  for(int z=0;z<9;z++){
    if(s[z].empty())return false;
    for(auto v:s[z]){
      info[z].poss|=v.c;info[z].mand&=v.c;info[z].iposs|=v.i;info[z].imand&=v.i;
    }
    info[z].rem=countz[z]-pc(info[z].mand);
  }

  // Arc consistency on pairwise necessary constraints. Every wasted external
  // center consumes one unit of local slack, including duplicate centers in
  // two neighboring layers or an external center in the internal covered set.
  array<int,9> maxslack{},minslack{};
  for(int z=0;z<9;z++){
    maxslack[z]=-1;minslack[z]=27;
    for(auto d:s[z]){int q=pc(d.i)+extz[z]-27;maxslack[z]=max(maxslack[z],q);minslack[z]=min(minslack[z],q);}
  }
  for(int x=0;x<9;x++)for(int y=x+1;y<9;y++){
    int bound=27;
    for(int q=0;q<9;q++)if(adjacent[q][x]&&adjacent[q][y])bound=min(bound,maxslack[q]);
    bool ax=adjacent[x][y]&&minslack[x]<countz[y];
    bool ay=adjacent[x][y]&&minslack[y]<countz[x];
    bool overlap=bound<min(countz[x],countz[y]);
    if(!ax&&!ay&&!overlap)continue;
    if(s[x].size()*s[y].size()>8000000ULL)continue; // optional pruning only
    vector<char> support(s[y].size());
    auto& dx=s[x];auto& dy=s[y];size_t k=0;
    auto compatible=[&](Mask a,Mask b){
       return (!overlap||pc(a.c&b.c)<=bound)
         &&(!ax||pc(a.i&b.c)<=pc(a.i)+extz[x]-27)
         &&(!ay||pc(b.i&a.c)<=pc(b.i)+extz[y]-27);
    };
    for(auto a:dx){
       for(size_t j=0;j<dy.size();j++)if(compatible(a,dy[j])){
          support[j]=1;dx[k++]=a;break;
       }
    }
    if(k!=dx.size()){dx.resize(k);change=true;}
    if(!k)return false;
    k=0;
    for(size_t j=0;j<dy.size();j++){
       bool ok=support[j];
       if(!ok)for(auto a:dx)if(compatible(a,dy[j])){ok=true;break;}
       if(ok)dy[k++]=dy[j];
    }
    if(k!=dy.size()){dy.resize(k);change=true;}
    if(!k)return false;
  }

  if(change)continue;
  // Exact local support for small internal domains. Optional threshold only
  // controls cost, never completeness.
  for(int z=0;z<9;z++){
    if(s[z].size()>16||minslack[z]>2)continue;
    if(any_of(s[z].begin(),s[z].end(),[](Mask d){return pc(FULL^d.i)>15;}))continue;
    array<vector<char>,4> support;
    for(int i=0;i<4;i++)support[i].resize(s[nb[z][i]].size());
    auto& dz=s[z];size_t k=0;
    for(auto a:dz)if(local_support(s,z,a,support))dz[k++]=a;
    if(k!=dz.size()){dz.resize(k);change=true;}
    if(!k)return false;
    for(int i=0;i<4;i++){
       auto& dy=s[nb[z][i]];k=0;
       for(size_t j=0;j<dy.size();j++)if(support[i][j])dy[k++]=dy[j];
       if(k!=dy.size()){dy.resize(k);change=true;}
       if(!k)return false;
    }
    if(change)break;
  }
  if(change)continue;
  array<M,9> force{},forceinternal{};

  // Every symbol must be covered by a unique or multiple possible sources.
  for(int z=0;z<9;z++){
    M have=info[z].imand;
    for(int y:nb[z])have|=info[y].mand;
    for(M todo=FULL^have;todo;todo&=todo-1){
      M b=todo&-todo;
      int k=0,last=-1;
      if(info[z].iposs&b){k++;last=z;}
      for(int y:nb[z])if(info[y].poss&b){k++;last=y;}
      if(!k)return false;
      if(k==1){
        if(last==z)forceinternal[z]|=b;
        else force[last]|=b;
      }
    }
  }
  // Hall necessary conditions for assigning missing symbols to external fibers.
  // Fix a prospective internal mask; mandatory selected external symbols are
  // already covered. For each subset of neighbors, all remaining symbols
  // that cannot be supplied by the complement must fit its remaining quota.
  for(int z=0;z<9;z++){
    M extmand=0;
    array<M,16> unionp{};
    array<int,16> capacity{};
    for(int y:nb[z])extmand|=info[y].mand;
    for(int sub=1;sub<16;sub++){
      int i=__builtin_ctz((unsigned)sub),rest=sub&(sub-1),y=nb[z][i];
      unionp[sub]=unionp[rest]|(info[y].poss&~info[y].mand);
      capacity[sub]=capacity[rest]+info[y].rem;
    }
    array<M,16> impossible;
    for(int sub=0;sub<16;sub++)impossible[sub]=FULL&~unionp[15^sub];
    // External centers themselves are fixed across all prospective masks.
    auto& v=s[z];size_t n=0;
    for(auto d:v){
      if((d.c&force[z])!=force[z]||(d.i&forceinternal[z])!=forceinternal[z])continue;
      M need=FULL&~(d.i|extmand);
      bool ok=true;
      for(int sub=0;sub<16;sub++)if(pc(need&impossible[sub])>capacity[sub]){ok=false;break;}
      if(ok)v[n++]=d;
    }
    if(n!=v.size()){v.resize(n);change=true;}
    if(!n)return false;
  }
 }
 return true;
}
bool dfs(State s){
 nodes++;
 if(!propagate(s))return false;
 int z=-1;size_t best=SIZE_MAX;
 for(int i=0;i<9;i++)if(s[i].size()>1 && s[i].size()<best){z=i;best=s[i].size();}
 if(z<0){
    for(int i=0;i<9;i++){
       M have=s[i][0].i;for(int y:nb[i])have|=s[y][0].c;
       assert(have==FULL&&pc(s[i][0].c)==countz[i]);
    }
    cout<<"COVER";for(int i=0;i<9;i++)for(M x=s[i][0].c;x;x&=x-1)cout<<" "<<27*i+__builtin_ctz(x);
    cout<<"\n"<<flush;return true;
 }
 // Branch on the least frequent not-yet-fixed center instead of whole masks
 // only if domains are large. Otherwise enumerate each mask.
 if(best>40){
    array<int,27> f{};
    for(auto d:s[z])for(M x=d.c;x;x&=x-1)f[__builtin_ctz(x)]++;
    int c=-1;long long score=-1;
    for(int i=0;i<27;i++)if(f[i]>0&&f[i]<(int)best){
       long long q=1LL*f[i]*(best-f[i]);if(q>score){score=q;c=i;}
    }
    assert(c>=0);M b=1u<<c;
    for(bool take:{true,false}){
       State t=s;auto& v=t[z];v.erase(remove_if(v.begin(),v.end(),[&](Mask d){return bool(d.c&b)!=take;}),v.end());
       if(dfs(move(t)))return true;
    }
 }else{
    for(auto d:s[z]){State t=s;t[z]={d};if(dfs(move(t)))return true;}
 }
 return false;
}
int main(int argc,char**argv){
 if(argc!=12){cerr<<"usage: lift base delta m0 ... m8\n";return 2;}
 zbase=atoi(argv[1]);delta=atoi(argv[2]);for(int z=0;z<9;z++)countz[z]=atoi(argv[z+3]);
 assert(accumulate(countz.begin(),countz.end(),0)==24);
 init();
 State s;
 for(int z=0;z<9;z++){
   int ext=0;for(int y:nb[z])ext+=countz[y];
   if(z==zbase){
      assert(countz[z]==2&&delta>0&&delta<27);
      M m=1u|(1u<<delta);s[z]={{m,ball[0]|ball[delta]}};
   }else domain_rec(s[z],0,countz[z],0,0,27-ext);
   cout<<s[z].size()<<" ";
 }
 cout<<"\n"<<flush;
 bool ok=false;
 array<int,9> diagprof={2,3,3,3,2,3,3,3,2};
 if(countz==diagprof && zbase==0){
    int pairs=0;
    M u0=FULL^s[0][0].i;
    for(auto a:s[4])for(auto b:s[8]){
       M u4=FULL^a.i,u8=FULL^b.i;
       if(pc(u0^u4^u8)>36-pc(u0)-pc(u4)-pc(u8))continue;
       pairs++;
       State t=s;t[4]={a};t[8]={b};
       if(dfs(move(t))){ok=true;break;}
    }
    cout<<"parity branches="<<pairs<<"\n";
 }else ok=dfs(move(s));
 cout<<"result="<<ok<<" nodes="<<nodes<<" propagations="<<propagations<<"\n";
}
