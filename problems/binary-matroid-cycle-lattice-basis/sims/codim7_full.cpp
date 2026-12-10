// Exact rank-deficient codimension-seven certificate. C++17, GNU 128-bit masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <set>
#include <map>
#include <unordered_set>
using namespace std;
using Mask=__uint128_t; using V=array<long long,7>; using Mat=array<V,7>;
const Mask ALL=~Mask(1);
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(Mask x){assert(x);return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
vector<int> bits(Mask x){vector<int>v;while(x){v.push_back(first(x));x&=x-1;}return v;}
struct MH{size_t operator()(Mask x)const{return hash<uint64_t>{}((uint64_t)x)^((uint64_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
struct CH{size_t operator()(const pair<Mask,Mask>&x)const{return MH{}(x.first)*0x517cc1b727220a95ull+MH{}(x.second);}};
V bv(int t){V v{};for(int j=0;j<7;j++)v[j]=t>>j&1;return v;}
long long det(Mat a){long long prev=1,sign=1;for(int k=0;k<6;k++){int p=k;while(p<7&&!a[p][k])p++;if(p==7)return 0;if(p!=k){swap(a[p],a[k]);sign=-sign;}long long x=a[k][k];for(int i=k+1;i<7;i++){for(int j=k+1;j<7;j++){long long t=x*a[i][j]-a[i][k]*a[k][j];assert(t%prev==0);a[i][j]=t/prev;}a[i][k]=0;}prev=x;}return sign*a[6][6];}
template<class F> void bk(const array<Mask,128>&adj,Mask R,Mask P,Mask X,F&callback){if(!(P|X)){callback(R);return;}int u=-1,best=-1;for(Mask s=P|X;s;s&=s-1){int i=first(s),n=pc(P&adj[i]);if(n>best){best=n;u=i;}}for(Mask s=P&~adj[u];s;s&=s-1){int v=first(s);Mask b=Mask(1)<<v;bk(adj,R|b,P&adj[v],X&adj[v],callback);P^=b;X|=b;}}
Mask pairmask(Mask T,Mask doubles){Mask p=doubles;for(Mask s=T;s;s&=s-1){int a=first(s);for(Mask t=s&(s-1);t;t&=t-1){int b=first(t);if(a&b)p|=Mask(1)<<(a&b);}}return p;}
int brank(Mask rows){int basis[7]{},r=0;for(int t:bits(rows))for(int j=6;j>=0;j--)if(t>>j&1){if(basis[j])t^=basis[j];else{basis[j]=t;r++;break;}}return r;}
bool valid(Mask T,Mask D){auto ts=bits(T);for(int i=0;i<7;i++){int n=0;for(int t:ts)if(t>>i&1)n+=1+((D>>t)&1);if(n<2)return false;for(int j=0;j<i;j++){bool diff=false;for(int t:ts)if((t>>i&1)!=(t>>j&1))diff=true;if(!diff)return false;}}return true;}
vector<V> gen(Mask T,Mask D){auto ts=bits(T);assert(ts.size()<=11);vector<V> rows;vector<array<unsigned char,7>> counts(1<<ts.size());for(int s=1;s<(int)counts.size();s++){int i=__builtin_ctz(s);counts[s]=counts[s&(s-1)];V v{};for(int j=0;j<7;j++){counts[s][j]+=ts[i]>>j&1;v[j]=counts[s][j]/2;}if(v!=V{})rows.push_back(v);}for(int t:bits(D))rows.push_back(bv(t));sort(rows.begin(),rows.end());rows.erase(unique(rows.begin(),rows.end()),rows.end());return rows;}
// Candidate search only. Determinant certificate below is independent of pivot heuristic.
Mat choose(const vector<V>&rows,int shift){int m=rows.size();vector<V>D;vector<int>I;for(int i=0;i<m;i++){int j=(i+shift)%m;D.push_back(rows[j]);I.push_back(j);}long long prev=1;for(int k=0;k<7;k++){int pi=-1,pj=-1,w=100;for(int i=k;i<m;i++)for(int j=k;j<7;j++)if(D[i][j]){int z=__builtin_ctzll((uint64_t)llabs(D[i][j]));if(z<w){w=z;pi=i;pj=j;}}if(pi<0)return {};swap(D[pi],D[k]);swap(I[pi],I[k]);if(pj!=k)for(auto&r:D)swap(r[pj],r[k]);long long p=D[k][k];for(int i=k+1;i<m;i++){long long c=D[i][k];for(int j=k+1;j<7;j++){long long x=p*D[i][j]-c*D[k][j];assert(x%prev==0);D[i][j]=x/prev;}D[i][k]=0;}prev=p;}Mat B{};for(int j=0;j<7;j++)B[j]=rows[I[j]];return B;}
long long verify(const vector<V>&rows,const Mat&B,int lb){long long d=llabs(det(B));if(!d)return 0;if(d==lb)return d;if(d%lb)return 0;for(auto&r:rows)for(int j=0;j<7;j++){auto A=B;A[j]=r;if(det(A)%d)return 0;}return d;}
vector<array<int,128>> permutations(int h){vector<array<int,128>> out;array<int,7>p{0,1,2,3,4,5,6};do{array<int,128> f{};for(int x=0;x<128;x++)for(int j=0;j<7;j++)if(x>>j&1)f[x]|=1<<p[j];out.push_back(f);}while(next_permutation(p.begin(),p.end()) && all_of(p.begin(),p.begin()+h,[&](int i){return i<h;}));return out;}
// All permutations preserving the two blocks; enumerate independently.
vector<array<int,128>> blockperms(int h){vector<array<int,128>>out;array<int,7>p{0,1,2,3,4,5,6};do{do{array<int,128>f{};for(int x=0;x<128;x++)for(int j=0;j<7;j++)if(x>>j&1)f[x]|=1<<p[j];out.push_back(f);}while(next_permutation(p.begin()+h,p.end()));}while(next_permutation(p.begin(),p.begin()+h));return out;}
Mask permute(Mask T,const array<int,128>&f){Mask U=0;for(Mask s=T;s;s&=s-1)U|=Mask(1)<<f[first(s)];return U;}

bool valid_h(Mask T,Mask D,int h){auto ts=bits(T);for(int i=0;i<h;i++){int n=0;for(int t:ts)if(t>>i&1)n+=1+((D>>t)&1);if(n<2)return false;for(int j=0;j<i;j++){bool diff=false;for(int t:ts)if((t>>i&1)!=(t>>j&1))diff=true;if(!diff)return false;}}return true;}
bool minimal_full(Mask P,Mask D){for(int t:bits(P)){Mask b=Mask(1)<<t;Mask Q=(D&b)?P:P&~b;if(brank(pairmask(Q,D&~b))==7)return false;}return true;}
int main(){Mask unit=0;for(int j=0;j<7;j++)unit|=Mask(1)<<(1<<j);unordered_set<pair<Mask,Mask>,CH> fullseen;
 for(int h=4;h<=7;h++){int ns=(1<<h)-1;array<Mask,128>adj{};Mask even=0;for(int a=1;a<128;a++){if(!(pc(a&ns)%2)&&pc(a)>1)even|=Mask(1)<<a;for(int b=a+1;b<128;b++)if(!(pc(a&b&ns)%2)&&pc(a&b)!=1){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}}
 auto perms=blockperms(h);unordered_set<Mask,MH> marked;unordered_set<pair<Mask,Mask>,CH> seen;long cl=0,feas=0,reps=0,config=0,valids=0,addfull=0,minfull=0,newfull=0,attempt=0;map<int,long>sizes;
 auto cb=[&](Mask T){cl++;if(!valid_h(T,T&even,h))return;feas++;if(marked.count(T))return;reps++;for(auto&f:perms)marked.insert(permute(T,f));auto ts=bits(T);
  auto rec=[&](auto&&self,int i,Mask P,Mask D)->void{if(i<(int)ts.size()){int t=ts[i];Mask b=Mask(1)<<t;self(self,i+1,P,D);self(self,i+1,P|b,D);if(even&b)self(self,i+1,P|b,D|b);return;}if(!seen.insert({P,D}).second)return;config++;if(!valid_h(P,D,h))return;valids++;Mask base=pairmask(P,D);assert(!(base&unit)&&brank(base)<7);auto present=bits(P);
   for(int t=1;t<128;t++){Mask b=Mask(1)<<t;if(D&b)continue;Mask rows=base;for(int a:present)if(a&t)rows|=Mask(1)<<(a&t);if(rows&unit||brank(rows)<7)continue;addfull++;Mask Q=P|b,E=D|((P&b)?b:0);assert(valid(Q,E)&&pairmask(Q,E)==rows);if(!minimal_full(Q,E))continue;minfull++;if(!fullseen.insert({Q,E}).second)continue;newfull++;sizes[pc(Q)+pc(E)]++;auto rr=gen(Q,E);long long d=0;for(int sh=0;sh<(int)rr.size()&&!d;sh++){attempt++;d=verify(rr,choose(rr,sh),1);}if(d!=1){cerr<<"FAILED h="<<h<<" types="<<(uint64_t)(Q>>64)<<":"<<(uint64_t)Q<<" doubles="<<(uint64_t)(E>>64)<<":"<<(uint64_t)E<<" generators="<<rr.size()<<" d="<<d<<"\n";exit(1);}}
  };rec(rec,0,0,0);
 };bk(adj,0,ALL,0,cb);assert(marked.size()==(size_t)feas);cout<<"h "<<h<<" cliques "<<cl<<" feasible "<<feas<<" reps "<<reps<<" configs "<<config<<" valid-h "<<valids<<" full additions "<<addfull<<" minimal additions "<<minfull<<" new minimal "<<newfull<<" attempts "<<attempt<<" sizes";for(auto [k,n]:sizes)cout<<" "<<k<<":"<<n;cout<<" PASS\n"<<flush;}
 cout<<"TOTAL minimal configurations checked "<<fullseen.size()<<" PASS\n";}
