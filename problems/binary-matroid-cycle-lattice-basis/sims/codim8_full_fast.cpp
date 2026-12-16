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
#include <iomanip>
#include <limits>
using namespace std;
// A fixed 256-bit mask with explicit limb operations; all shift counts are checked.
struct Mask {
 array<uint64_t,4> a{};
 Mask(uint64_t x=0){a[0]=x;}
 explicit operator bool()const{return a[0]||a[1]||a[2]||a[3];}
 explicit operator uint64_t()const{return a[0];}
 bool operator==(const Mask&x)const{return a==x.a;}
 bool operator!=(const Mask&x)const{return !(*this==x);}
 Mask operator~()const{Mask z;for(int i=0;i<4;i++)z.a[i]=~a[i];return z;}
 Mask operator&(const Mask&x)const{Mask z;for(int i=0;i<4;i++)z.a[i]=a[i]&x.a[i];return z;}
 Mask operator|(const Mask&x)const{Mask z;for(int i=0;i<4;i++)z.a[i]=a[i]|x.a[i];return z;}
 Mask operator^(const Mask&x)const{Mask z;for(int i=0;i<4;i++)z.a[i]=a[i]^x.a[i];return z;}
 Mask&operator&=(const Mask&x){return *this=*this&x;}
 Mask&operator|=(const Mask&x){return *this=*this|x;}
 Mask&operator^=(const Mask&x){return *this=*this^x;}
 Mask operator-(uint64_t x)const{Mask z=*this;uint64_t old=z.a[0];z.a[0]-=x;if(old<x){for(int i=1;i<4;i++)if(z.a[i]--!=0)break;}return z;}
 Mask operator<<(int n)const{assert(n>=0&&n<256);Mask z;int q=n/64,r=n%64;for(int i=q;i<4;i++){z.a[i]=a[i-q]<<r;if(r&&i>q)z.a[i]|=a[i-q-1]>>(64-r);}return z;}
 Mask operator>>(int n)const{assert(n>=0&&n<256);Mask z;int q=n/64,r=n%64;for(int i=0;i<4-q;i++){z.a[i]=a[i+q]>>r;if(r&&i+q+1<4)z.a[i]|=a[i+q+1]<<(64-r);}return z;}
 friend ostream&operator<<(ostream&o,const Mask&x){for(int i=3;i>=0;i--)o<<x.a[i]<<(i?":":"");return o;}
};
using V=array<long long,8>; using Mat=array<V,8>;
const Mask ALL=~Mask(1);
int pc(Mask x){int n=0;for(auto a:x.a)n+=__builtin_popcountll(a);return n;}
int first(Mask x){assert(x);for(int i=0;i<4;i++)if(x.a[i])return 64*i+__builtin_ctzll(x.a[i]);abort();}
vector<int> bits(Mask x){vector<int>v;while(x){v.push_back(first(x));x&=x-1;}return v;}
struct MH{size_t operator()(Mask x)const{size_t v=0;for(auto a:x.a)v=v*0x9e3779b97f4a7c15ull+a;return v;}};
struct CH{size_t operator()(const pair<Mask,Mask>&x)const{return MH{}(x.first)*0x517cc1b727220a95ull+MH{}(x.second);}};
V bv(int t){V v{};for(int j=0;j<8;j++)v[j]=t>>j&1;return v;}
long long det(Mat a){long long prev=1,sign=1;for(int k=0;k<7;k++){int p=k;while(p<8&&!a[p][k])p++;if(p==8)return 0;if(p!=k){swap(a[p],a[k]);sign=-sign;}long long x=a[k][k];for(int i=k+1;i<8;i++){for(int j=k+1;j<8;j++){__int128 t=(__int128)x*a[i][j]-(__int128)a[i][k]*a[k][j];assert(t%prev==0);t/=prev;assert(t>=numeric_limits<long long>::min()&&t<=numeric_limits<long long>::max());a[i][j]=(long long)t;}a[i][k]=0;}prev=x;}return sign*a[7][7];}
template<class F> void bk(const array<Mask,256>&adj,Mask R,Mask P,Mask X,F&callback){if(!(P|X)){callback(R);return;}int u=-1,best=-1;for(Mask s=P|X;s;s&=s-1){int i=first(s),n=pc(P&adj[i]);if(n>best){best=n;u=i;}}for(Mask s=P&~adj[u];s;s&=s-1){int v=first(s);Mask b=Mask(1)<<v;bk(adj,R|b,P&adj[v],X&adj[v],callback);P^=b;X|=b;}}
Mask pairmask(Mask T,Mask doubles){Mask p=doubles;for(Mask s=T;s;s&=s-1){int a=first(s);for(Mask t=s&(s-1);t;t&=t-1){int b=first(t);if(a&b)p|=Mask(1)<<(a&b);}}return p;}
int brank(Mask rows){int basis[8]{},r=0;for(int t:bits(rows))for(int j=7;j>=0;j--)if(t>>j&1){if(basis[j])t^=basis[j];else{basis[j]=t;r++;break;}}return r;}
bool valid(Mask T,Mask D){auto ts=bits(T);for(int i=0;i<8;i++){int n=0;for(int t:ts)if(t>>i&1)n+=1+bool((D>>t)&1);if(n<2)return false;for(int j=0;j<i;j++){bool diff=false;for(int t:ts)if((t>>i&1)!=(t>>j&1))diff=true;if(!diff)return false;}}return true;}
vector<V> gen(Mask T,Mask D){auto ts=bits(T);assert(ts.size()<=16);vector<V> rows;vector<array<unsigned char,8>> counts(1<<ts.size());for(int s=1;s<(int)counts.size();s++){int i=__builtin_ctz(s);counts[s]=counts[s&(s-1)];V v{};for(int j=0;j<8;j++){counts[s][j]+=ts[i]>>j&1;v[j]=counts[s][j]/2;}if(v!=V{})rows.push_back(v);}for(int t:bits(D))rows.push_back(bv(t));sort(rows.begin(),rows.end());rows.erase(unique(rows.begin(),rows.end()),rows.end());return rows;}
// Candidate search only. Determinant certificate below is independent of pivot heuristic.
Mat choose(const vector<V>&rows,int shift){int m=rows.size();vector<V>D;vector<int>I;for(int i=0;i<m;i++){int j=(i+shift)%m;D.push_back(rows[j]);I.push_back(j);}long long prev=1;for(int k=0;k<8;k++){int pi=-1,pj=-1,w=100;for(int i=k;i<m;i++)for(int j=k;j<8;j++)if(D[i][j]){int z=__builtin_ctzll((uint64_t)llabs(D[i][j]));if(z<w){w=z;pi=i;pj=j;}}if(pi<0)return {};swap(D[pi],D[k]);swap(I[pi],I[k]);if(pj!=k)for(auto&r:D)swap(r[pj],r[k]);long long p=D[k][k];for(int i=k+1;i<m;i++){long long c=D[i][k];for(int j=k+1;j<8;j++){__int128 x=(__int128)p*D[i][j]-(__int128)c*D[k][j];assert(x%prev==0);x/=prev;assert(x>=numeric_limits<long long>::min()&&x<=numeric_limits<long long>::max());D[i][j]=(long long)x;}D[i][k]=0;}prev=p;}Mat B{};for(int j=0;j<8;j++)B[j]=rows[I[j]];return B;}
long long verify(const vector<V>&rows,const Mat&B,int lb){long long d=llabs(det(B));if(!d)return 0;if(d==lb)return d;if(d%lb)return 0;for(auto&r:rows)for(int j=0;j<8;j++){auto A=B;A[j]=r;if(det(A)%d)return 0;}return d;}
vector<array<int,256>> permutations(int h){vector<array<int,256>> out;array<int,8>p{0,1,2,3,4,5,6,7};do{array<int,256> f{};for(int x=0;x<256;x++)for(int j=0;j<8;j++)if(x>>j&1)f[x]|=1<<p[j];out.push_back(f);}while(next_permutation(p.begin(),p.end()) && all_of(p.begin(),p.begin()+h,[&](int i){return i<h;}));return out;}
// All permutations preserving the two blocks; enumerate independently.
vector<array<int,256>> blockperms(int h){vector<array<int,256>>out;array<int,8>p{0,1,2,3,4,5,6,7};do{do{array<int,256>f{};for(int x=0;x<256;x++)for(int j=0;j<8;j++)if(x>>j&1)f[x]|=1<<p[j];out.push_back(f);}while(next_permutation(p.begin()+h,p.end()));}while(next_permutation(p.begin(),p.begin()+h));return out;}
Mask permute(Mask T,const array<int,256>&f){Mask U=0;for(Mask s=T;s;s&=s-1)U|=Mask(1)<<f[first(s)];return U;}

bool valid_h(Mask T,Mask D,int h){auto ts=bits(T);for(int i=0;i<h;i++){int n=0;for(int t:ts)if(t>>i&1)n+=1+bool((D>>t)&1);if(n<2)return false;for(int j=0;j<i;j++){bool diff=false;for(int t:ts)if((t>>i&1)!=(t>>j&1))diff=true;if(!diff)return false;}}return true;}
using Basis=array<int,8>;
int insert(Basis&B,int t){for(int j=7;j>=0;j--)if(t>>j&1){if(B[j])t^=B[j];else{B[j]=t;return 1;}}return 0;}
struct Info{Basis p{},t{};int pr=0,tr=0;};
Info getinfo(Mask P,Mask D){Info z;for(int a:bits(pairmask(P,D)))z.pr+=insert(z.p,a);for(int a:bits(P))z.tr+=insert(z.t,a);return z;}
int rankplus(const Info&z,int t){Basis b=z.p;int r=z.pr;for(int a:z.t)if(a)r+=insert(b,a&t);return r;}
int main(int argc,char**argv){Mask unit=0;for(int j=0;j<8;j++)unit|=Mask(1)<<(1<<j);unordered_set<pair<Mask,Mask>,CH> fullseen;
 for(int h=4;h<=8;h++){if(argc>1&&h!=atoi(argv[1]))continue;int ns=(1<<h)-1;array<Mask,256>adj{};Mask even=0;for(int a=1;a<256;a++){if(!(pc(a&ns)%2)&&pc(a)>1)even|=Mask(1)<<a;for(int b=a+1;b<256;b++)if(!(pc(a&b&ns)%2)&&pc(a&b)!=1){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}}
 auto perms=blockperms(h);unordered_set<Mask,MH> marked;unordered_set<pair<Mask,Mask>,CH> seen;long cl=0,feas=0,reps=0,config=0,valids=0,essential=0,addfull=0,minfull=0,newfull=0,attempt=0;map<int,long>sizes;
 auto cb=[&](Mask T){cl++;if(!valid_h(T,T&even,h))return;feas++;if(marked.count(T))return;reps++;for(auto&f:perms)marked.insert(permute(T,f));auto ts=bits(T);
  auto rec=[&](auto&&self,int i,Mask P,Mask D)->void{if(i<(int)ts.size()){int t=ts[i];Mask b=Mask(1)<<t;self(self,i+1,P,D);self(self,i+1,P|b,D);if(even&b)self(self,i+1,P|b,D|b);return;}if(!seen.insert({P,D}).second)return;config++;if(!valid_h(P,D,h))return;valids++;Mask base=pairmask(P,D);Info info=getinfo(P,D);assert(!(base&unit)&&info.pr<8);auto present=bits(P);vector<Info> del;for(int a:present){Mask b=Mask(1)<<a;Info z=getinfo((D&b)?P:P&~b,D&~b);if(z.pr==info.pr&&z.tr==info.tr)return;del.push_back(z);}essential++;
   for(int t=1;t<256;t++){Mask b=Mask(1)<<t;if(D&b)continue;bool bad=false;for(int a:present)if(pc(a&t)==1){bad=true;break;}if(bad||rankplus(info,t)<8)continue;addfull++;bool minimal=true;for(auto&z:del)if(rankplus(z,t)==8){minimal=false;break;}if(!minimal)continue;Mask Q=P|b,E=D|((P&b)?b:Mask(0));assert(valid(Q,E)&&brank(pairmask(Q,E))==8);minfull++;if(!fullseen.insert({Q,E}).second)continue;newfull++;sizes[pc(Q)+pc(E)]++;auto rr=gen(Q,E);long long d=0;for(int sh=0;sh<(int)rr.size()&&!d;sh++){attempt++;d=verify(rr,choose(rr,sh),1);}if(d!=1){cerr<<"FAILED h="<<h<<" types="<<Q<<" doubles="<<E<<" generators="<<rr.size()<<" d="<<d<<"\n";exit(1);}}
  };rec(rec,0,0,0);
 };bk(adj,0,ALL,0,cb);assert(marked.size()==(size_t)feas);cout<<"h "<<h<<" cliques "<<cl<<" feasible "<<feas<<" reps "<<reps<<" configs "<<config<<" valid-h "<<valids<<" essential old "<<essential<<" full additions "<<addfull<<" minimal additions "<<minfull<<" new minimal "<<newfull<<" attempts "<<attempt<<" sizes";for(auto [k,n]:sizes)cout<<" "<<k<<":"<<n;cout<<" PASS\n"<<flush;}
 cout<<"TOTAL minimal configurations checked "<<fullseen.size()<<" PASS\n";}
