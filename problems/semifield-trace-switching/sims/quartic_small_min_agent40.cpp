// Exact small-field minimum of positive quartic projective trace fibers.
// Field/relative-norm arithmetic and antipodal-pair setup adapted from
// semifield_degree4_odd_search_agent7.cpp; weighted plane pruning is new.
// Build: g++ -O3 -march=native -fopenmp -std=c++17 ...
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <tuple>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using Mask=uint32_t;
using V4=array<int,4>;
struct Field {
 int q,p,h,Q,N,H; vector<uint16_t> halfAdd; vector<int> ex,lg;
 int add(int a,int b)const{return halfAdd[(a%H)*H+b%H]+H*halfAdd[(a/H)*H+b/H];}
 int powe(long long k)const{k%=N;if(k<0)k+=N;return ex[k];}
 int mul(int a,int b)const{if(!a||!b)return 0;int t=lg[a]+lg[b];return ex[t>=N?t-N:t];}
 int pw(int a,long long k)const{return a?powe(k*lg[a]):0;}
 explicit Field(int q_):q(q_){p=2;while(q%p)p++;h=0;int x=q;while(x%p==0)x/=p,h++;assert(x==1&&q<=25);H=q*q;Q=H*H;N=Q-1;
  halfAdd.resize(H*H);for(int a=0;a<H;a++)for(int b=0;b<H;b++){int v=a,w=b,s=0,z=1;for(int k=0;k<2*h;k++,z*=p){s+=((v%p+w%p)%p)*z;v/=p;w/=p;}halfAdd[a*H+b]=s;}
  ex.resize(N);lg.resize(Q);int poly=0;for(int f=1;f<Q;f++){if(f%p==0)continue;vector<int> red(p);for(int t=1;t<p;t++){int y=f,z=1,s=0;for(int k=0;k<4*h;k++,z*=p){s+=((p-(t*(y%p))%p)%p)*z;y/=p;}red[t]=s;}
   int v=1,j=0;do{ex[j++]=v;v=add((v%(Q/p))*p,red[v/(Q/p)]);}while(v!=1&&v!=0&&j<N);if(j==N&&v==1){poly=f;break;}}
  assert(poly);for(int i=0;i<N;i++)lg[ex[i]]=i;lg[0]=-1;cerr<<"GF("<<Q<<") primitive polynomial low coefficients="<<poly<<" base "<<p<<"\n";
 }
};
struct Pair {V4 lam; int d1,d2;array<array<uint8_t,25>,4> scaled;};
struct Constraint {int j,coeff;array<uint8_t,25> a,b;};
struct Block {array<int,3> basis{{-1,-1,-1}};vector<Constraint> extra;vector<int> all;};
struct Type {array<uint8_t,25> weight{};array<uint32_t,3> id{};array<Mask,3> mask{};};
struct Witness {int r=0,k=0,c=0;V4 u{};bool thin=false;};
struct Search {
 Field F; int q,Q,N,H,M,J,one;Mask full;vector<int> small,mid,si,mi; vector<uint8_t> add,mul,sub,neg,inv,normadd,cost;vector<uint16_t> tr;vector<Type> types;vector<Mask> unique_masks,transform;vector<Pair> pairs;vector<vector<Block>> partitions;
 int A(int a,int b)const{return add[a*q+b];} int U(int a,int b)const{return mul[a*q+b];} int S(int a,int b)const{return sub[a*q+b];}
 int dot(const V4&a,const V4&b)const {int z=0;for(int i=0;i<4;i++)z=A(z,U(a[i],b[i]));return z;}
 // Solve v = sum_i lambda[i]*basis[i]. Basis is independent.
 bool solve(const V4&v,const vector<V4>&basis,V4&lambda)const {
  int n=basis.size(),m[4][5]{};lambda={};
  for(int i=0;i<4;i++){for(int j=0;j<n;j++)m[i][j]=basis[j][i];m[i][n]=v[i];}
  for(int j=0;j<n;j++) {int r=j;while(r<4&&!m[r][j])r++;assert(r<4);for(int k=0;k<=n;k++)swap(m[r][k],m[j][k]);int z=inv[m[j][j]];for(int k=j;k<=n;k++)m[j][k]=U(m[j][k],z);for(int i=0;i<4;i++)if(i!=j){int x=m[i][j];for(int k=j;k<=n;k++)m[i][k]=S(m[i][k],U(x,m[j][k]));}}
  for(int i=n;i<4;i++)if(m[i][n])return false;
  for(int j=0;j<n;j++)lambda[j]=m[j][n];
  return true;
 }
 Block makeBlock(const vector<int>& group)const {
  Block out;out.all=group;vector<V4> basis;
  for(int j:group){V4 z;if(!solve(pairs[j].lam,basis,z)){assert(basis.size()<3);out.basis[basis.size()]=j;basis.push_back(pairs[j].lam);}}
  for(int j:group){if(find(out.basis.begin(),out.basis.end(),j)!=out.basis.end())continue;V4 lam;assert(solve(pairs[j].lam,basis,lam));Constraint x;x.j=j;x.coeff=lam[2];for(int u=0;u<q;u++)x.a[u]=U(lam[0],u),x.b[u]=U(lam[1],u);out.extra.push_back(x);}
  stable_sort(out.extra.begin(),out.extra.end(),[](auto&a,auto&b){return (a.coeff==0)>(b.coeff==0);});return out;
 }
 void makePartitions(){
  mt19937 gen(20261203+q); vector<pair<vector<int>,vector<vector<int>>>> best;
  for(int it=0;it<512;it++){
   V4 a,b;for(int i=0;i<4;i++)a[i]=gen()%q,b[i]=gen()%q;
   if(all_of(a.begin(),a.end(),[](int x){return !x;}))continue;
   V4 lam;if(solve(b,{a},lam))continue;
   vector<vector<int>> blocks(q+1);bool good=true;
   for(int j=0;j<J;j++){int s=dot(a,pairs[j].lam),t=dot(b,pairs[j].lam);if(!s&&!t){good=false;break;}blocks[s?U(t,inv[s]):q].push_back(j);}
   if(!good)continue;
   vector<int> score;for(auto&v:blocks)score.push_back(v.size());sort(score.begin(),score.end());
   // Ignore duplicates of the unordered partition, retain the top four.
   auto sig=blocks;sort(sig.begin(),sig.end());bool dup=false;for(auto&v:best){auto t=v.second;sort(t.begin(),t.end());if(t==sig){dup=true;break;}}if(dup)continue;
   best.push_back({score,blocks});sort(best.begin(),best.end(),[](auto&a,auto&b){return a.first>b.first;});if(best.size()>4)best.pop_back();
  }
  assert(!best.empty());
  for(auto&entry:best){vector<Block> p;for(auto&g:entry.second)p.push_back(makeBlock(g));sort(p.begin(),p.end(),[](auto&a,auto&b){return a.all.size()>b.all.size();});partitions.push_back(move(p));}
  cerr<<"q="<<q<<" plane sizes";for(int z:best[0].first)cerr<<" "<<z;cerr<<"; partitions="<<partitions.size()<<"\n";
 }
 explicit Search(int q_):F(q_),q(q_),Q(F.Q),N(F.N),H(F.H),M(H+1),J(F.p==2?M:M/2),full((Mask(1)<<q)-1){
  si.assign(Q,-1);mi.assign(Q,-1);small={0};mid={0};for(int k=0;k<q-1;k++)small.push_back(F.powe(1LL*k*N/(q-1)));for(int k=0;k<H-1;k++)mid.push_back(F.powe(1LL*k*N/(H-1)));sort(small.begin(),small.end());sort(mid.begin(),mid.end());for(int i=0;i<q;i++)si[small[i]]=i;for(int i=0;i<H;i++)mi[mid[i]]=i;one=si[1];assert(one==1);
  add.resize(q*q);mul.resize(q*q);sub.resize(q*q);neg.resize(q);inv.resize(q);for(int a=0;a<q;a++)for(int b=0;b<q;b++){add[a*q+b]=si[F.add(small[a],small[b])];mul[a*q+b]=si[F.mul(small[a],small[b])];assert(add[a*q+b]<q&&mul[a*q+b]<q);if(!add[a*q+b])neg[a]=b;if(mul[a*q+b]==one)inv[a]=b;}
  for(int a=0;a<q;a++)for(int b=0;b<q;b++)sub[a*q+b]=A(a,neg[b]);
  tr.resize(N);for(int k=0;k<N;k++){int t=F.add(F.ex[k],F.powe(1LL*k*H));assert(mi[t]>=0);tr[k]=mi[t];}
  vector<uint8_t> nm(H);for(int a=0;a<H;a++){int v=F.pw(mid[a],q+1);assert(si[v]>=0);nm[a]=si[v];}
  normadd.resize(H*H);for(int a=0;a<H;a++)for(int b=0;b<H;b++)normadd[a*H+b]=nm[mi[F.add(mid[a],mid[b])]];
  vector<uint8_t> square(q);for(int a=1;a<q;a++)square[U(a,a)]=1;int four=si[4%F.p];assert(four>=0);cost.resize(q*q);for(int c=0;c<q;c++)for(int a=0;a<q;a++){
   if(!c)cost[c*q+a]=(!a?q+1:0);
   else if(F.p!=2){int delta=S(U(a,a),U(four,c));cost[c*q+a]=!delta?1:(square[delta]?0:2);}
   else if(!a)cost[c*q+a]=1;
   else {int x=U(c,inv[U(a,a)]),t=0;for(int k=0;k<F.h;k++){t=A(t,x);x=U(x,x);}assert(t==0||t==one);cost[c*q+a]=t?2:0;}
  }
  types.resize(q*q*q);unordered_map<Mask,uint32_t> mp;
  for(int cp=0;cp<q;cp++)for(int cm=0;cm<q;cm++)for(int c=0;c<q;c++){auto &T=types[(cp*q+cm)*q+c];for(int u=0;u<q;u++){int v=cost[cp*q+A(c,u)]+(F.p==2?0:cost[cm*q+S(c,u)]);T.weight[u]=v;if(v<=2)T.mask[v]|=Mask(1)<<u;}
   for(int v=0;v<=2;v++){auto m=T.mask[v];auto it=mp.find(m);if(it==mp.end()){T.id[v]=unique_masks.size();mp[m]=T.id[v];unique_masks.push_back(m);}else T.id[v]=it->second;}}
  transform.resize(size_t(q*q)*unique_masks.size());for(int k=0;k<q;k++)for(int off=0;off<q;off++){vector<Mask> perm(q);for(int u=0;u<q;u++)perm[A(U(k,u),off)]|=Mask(1)<<u;for(int id=0;id<(int)unique_masks.size();id++){Mask m=unique_masks[id],z=0;while(m){int b=__builtin_ctz(m);m&=m-1;z|=perm[b];}transform[(size_t(k)*q+off)*unique_masks.size()+id]=z;}}
  array<vector<int>,4> terms;for(int i=0;i<4;i++){terms[i].resize(q);int w=F.powe(1LL*i*(H-1));for(int a=0;a<q;a++)terms[i][a]=F.mul(small[a],w);}
  vector<int> coord(Q,-1);for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++){int w=F.add(F.add(terms[0][a],terms[1][b]),F.add(terms[2][c],terms[3][d]));assert(coord[w]<0);coord[w]=((d*q+c)*q+b)*q+a;}
  for(int j=0;j<J;j++){int w=F.powe(1LL*j*(H-1)),t=coord[w];Pair a;for(int i=0;i<4;i++){a.lam[i]=t%q;t/=q;for(int u=0;u<q;u++)a.scaled[i][u]=U(a.lam[i],u);}a.d1=(1LL*j*(1LL*q*q*q-1))%N;a.d2=(1LL*(j+J)*(1LL*q*q*q-1))%N;pairs.push_back(a);if(j<4)for(int i=0;i<4;i++)assert(a.lam[i]==(i==j?one:0));}
  cerr<<"q="<<q<<" mask types="<<unique_masks.size()<<" coset blocks="<<J<<"\n";makePartitions();
 }
 int code(int k,int b0,int d)const {int z=k==N?0:tr[k+d>=N?k+d-N:k+d];return normadd[b0*H+z];}
 Mask trans(int coeff,int off,uint32_t id)const{return transform[(size_t(coeff)*q+off)*unique_masks.size()+id];}
 const Type& get(int id)const{return types[id];}
 int weight(const int* ids,int j,int u)const{return j<0?0:types[ids[j]].weight[u];}
 Mask mask(const int*ids,int j,int w)const{return j<0?(w==0?full:0):types[ids[j]].mask[w];}
 bool feasible(const Block&b,const int*ids,int budget)const {
  // Each basis coordinate is a freely assignable value of a linear form.
  int j0=b.basis[0],j1=b.basis[1],j2=b.basis[2];
  Mask m0=0,m1=0;for(int k=0;k<=budget;k++)m0|=mask(ids,j0,k),m1|=mask(ids,j1,k);
  while(m0){int u0=__builtin_ctz(m0);m0&=m0-1;int r0=budget-weight(ids,j0,u0);Mask m=m1;
   while(m){int u1=__builtin_ctz(m);m&=m-1;int r=r0-weight(ids,j1,u1);if(r<0)continue;
    Mask dp[3]{};for(int k=0;k<=r;k++)dp[k]=(k?dp[k-1]:0)|mask(ids,j2,k);if(!dp[r])continue;
    for(auto&x:b.extra){int off=A(x.a[u0],x.b[u1]);auto &T=types[ids[x.j]];
     if(!x.coeff){int w=T.weight[off];if(w>r){dp[r]=0;break;}for(int k=r;k>=0;k--)dp[k]=k>=w?dp[k-w]:0;}
     else {Mask z0=trans(x.coeff,off,T.id[0]);if(r==0)dp[0]&=z0;else {Mask z1=trans(x.coeff,off,T.id[1]);if(r==2){Mask z2=trans(x.coeff,off,T.id[2]);dp[2]=(dp[2]&z0)|(dp[1]&z1)|(dp[0]&z2);}dp[1]=(dp[1]&z0)|(dp[0]&z1);dp[0]&=z0;}}
     if(!dp[r])break;
    }
    if(dp[r])return true;
   }
  }
  return false;
 }
 int lower(const vector<Block>&p,const int*ids,int threshold,int cap)const {
  // All blocks are disjoint. A lower bound for each can therefore be added.
  int bound=0;vector<int> failed;
  for(int i=0;i<(int)p.size();i++)if(!feasible(p[i],ids,0)){bound++;failed.push_back(i);if(bound>=threshold)return bound;}
  if(cap>=1){vector<int> failed2;for(int i:failed)if(!feasible(p[i],ids,1)){bound++;failed2.push_back(i);if(bound>=threshold)return bound;}
   if(cap>=2)for(int i:failed2)if(!feasible(p[i],ids,2)){bound++;if(bound>=threshold)return bound;}}
  return bound;
 }
 int exact(const int*ids,const V4&u,int limit)const {
  int sum=0;for(int j=0;j<J;j++){const auto&s=pairs[j].scaled;int v=A(A(s[0][u[0]],s[1][u[1]]),A(s[2][u[2]],s[3][u[3]]));sum+=types[ids[j]].weight[v];if(sum>=limit)return sum;}return sum;
 }
 vector<array<int,2>> aTr(int r)const {
  vector<array<int,2>> b0(J);for(int j=0;j<J;j++){b0[j][0]=tr[(r+1LL*j*(q-1))%N];b0[j][1]=tr[(r+1LL*(j+J)*(q-1))%N];}return b0;
 }
 void makeIds(const vector<array<int,2>>&b0,int k,int c,int*ids)const {for(int j=0;j<J;j++){auto&P=pairs[j];int cp=code(k,b0[j][0],P.d1),cm=F.p==2?0:code(k,b0[j][1],P.d2);ids[j]=(cp*q+cm)*q+c;}}
 int orbit(int r,int k)const {if(k==N)return k;int m=k,t=k;for(int j=0;j<3;j++){long long x=1LL*q*t-1LL*r*(1LL*q*q*q-1);x%=N;if(x<0)x+=N;t=x;m=min(m,t);}return m;}
 V4 coordsOf(int b)const {V4 u;for(int j=0;j<4;j++){int z=F.mul(b,F.powe(1LL*j*(H-1)));int t=0;for(int i=0;i<4;i++){t=F.add(t,z);z=F.pw(z,q);}assert(si[t]>=0);u[j]=si[t];}return u;}
 void run(bool useplanes=true){
  int upper=q+2;Witness wit;int tmp[313];assert(J<=313);
  for(int r=0;r<q-1;r++){auto a=aTr(r);makeIds(a,N,one,tmp);V4 u=coordsOf(F.powe(1LL*r*(q+1)));int n=exact(tmp,u,1000000000);assert(n>0);if(n<=upper){upper=n;wit={r,N,one,u,true};}}
  assert(wit.thin);atomic<int> best(upper);double start=omp_get_wtime();uint64_t cases=0,pruned=0,fallback=0,tuples=0,orbitSkipped=0;
  uint64_t minima=0,thinMin=0,bothMin=0,zeroConstMin=0;vector<Witness> nonthin;
  cout<<"BEGIN q="<<q<<" thin upper="<<upper<<endl;
  for(int c:{0,one}){int reps=c==0?gcd(q-1,4):q-1;
   for(int r=0;r<reps;r++){auto a=aTr(r);V4 thinU=coordsOf(F.powe(1LL*r*(q+1)));uint64_t cc=0,pp=0,ff=0,tt=0,ss=0;
    #pragma omp parallel for schedule(dynamic,64) reduction(+:cc,pp,ff,tt,ss)
    for(int k=0;k<=N;k++){if(orbit(r,k)!=k){ss++;continue;}cc++;int ids[313];makeIds(a,k,c,ids);int lim=best.load(memory_order_relaxed)+1;
     bool skip=false;if(useplanes&&q>=11){for(int pi=0;pi<(int)partitions.size();pi++){if(lower(partitions[pi],ids,lim,pi==0?2:1)>=lim){skip=true;break;}}}if(skip){pp++;continue;}ff++;
     // Exact enumeration of the four independent trace coordinates of b.
     for(int u0=0;u0<q;u0++)for(int u1=0;u1<q;u1++){int w01=weight(ids,0,u0)+weight(ids,1,u1);if(w01>=lim)continue;for(int u2=0;u2<q;u2++){int w012=w01+weight(ids,2,u2);if(w012>=lim)continue;for(int u3=0;u3<q;u3++){if(w012+weight(ids,3,u3)>=lim)continue;tt++;V4 u{u0,u1,u2,u3};int n=exact(ids,u,lim);if(n<lim){assert(n>0);
       #pragma omp critical
       {if(n<best.load()){best.store(n);wit={r,k,c,u,false};minima=thinMin=bothMin=zeroConstMin=0;nonthin.clear();cout<<"IMPROVE q="<<q<<" N="<<n<<" r="<<r<<" k="<<k<<" c="<<c<<" u="<<u0<<","<<u1<<","<<u2<<","<<u3<<endl;}
        if(n==best.load()){minima++;if(k!=N)bothMin++;if(c==0)zeroConstMin++;if(c==one&&k==N&&u==thinU)thinMin++;else if(nonthin.size()<10000)nonthin.push_back({r,k,c,u,false});}}
       lim=best.load(memory_order_relaxed)+1;}}}}
    }
    cases+=cc;pruned+=pp;fallback+=ff;tuples+=tt;orbitSkipped+=ss;
    cout<<"q="<<q<<" c="<<c<<" a1log="<<r<<" orbit reps="<<cc<<" plane pruned="<<pp<<" fallback="<<ff<<" tested b="<<tt<<" best="<<best.load()<<" seconds="<<omp_get_wtime()-start<<endl;
   }
  }
  auto a=aTr(wit.r);makeIds(a,wit.k,wit.c,tmp);assert(exact(tmp,wit.u,1000000000)==best.load());
  assert(cases+orbitSkipped==uint64_t(gcd(q-1,4)+q-1)*Q);
  assert(minima>0&&thinMin<=minima);
  sort(nonthin.begin(),nonthin.end(),[](const Witness&a,const Witness&b){return tie(a.c,a.r,a.k,a.u)<tie(b.c,b.r,b.k,b.u);});
  for(auto&w:nonthin)cout<<"NONTHIN q="<<q<<" r="<<w.r<<" k="<<w.k<<" c="<<w.c<<" u="<<w.u[0]<<","<<w.u[1]<<","<<w.u[2]<<","<<w.u[3]<<"\n";
  cout<<"RESULT q="<<q<<" minimum="<<best.load()<<" thin_upper="<<upper<<" cases="<<cases<<" orbit_skipped="<<orbitSkipped<<" pruned="<<pruned<<" fallback="<<fallback<<" tested_b="<<tuples<<" min_reps="<<minima<<" thin_reps="<<thinMin<<" both_outer_reps="<<bothMin<<" zero_constant_reps="<<zeroConstMin<<" witness_r="<<wit.r<<" witness_k="<<wit.k<<" witness_c="<<wit.c<<" witness_u="<<wit.u[0]<<","<<wit.u[1]<<","<<wit.u[2]<<","<<wit.u[3]<<" seconds="<<omp_get_wtime()-start<<endl;
 }
};
int main(int argc,char**argv){omp_set_num_threads(min(4,omp_get_max_threads()));bool planes=true;for(int i=1;i<argc;i++){if(string(argv[i])=="--direct"){planes=false;continue;}Search s(atoi(argv[i]));s.run(planes);}}
