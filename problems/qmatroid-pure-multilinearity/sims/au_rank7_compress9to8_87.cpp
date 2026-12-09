// Exact exclusion of every one-column field compression 9 -> 8 for binary AU(3,7).
// C++17, assertions enabled. Arguments Pbegin Pend Ebegin Eend, half-open.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
constexpr int N=512,M=9,MOD=529,Q=128;
int prod[N][N],inv[N];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=MOD;}return c;}
int par(int x){return __builtin_parity((unsigned)x);}
struct Mask { U w[8]={}; void add(int x){w[x>>6]|=1ull<<(x&63);} bool has(int x) const{return (w[x>>6]>>(x&63))&1;} void merge(const Mask&b){for(int i=0;i<8;i++)w[i]|=b.w[i];} int count()const{int n=0;for(U a:w)n+=__builtin_popcountll(a);return n;} };
vector<int> span(vector<int>const&v){vector<int>s{0};for(int a:v){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
vector<int> basis(vector<int>const&S){vector<int>b,s{0};for(int a:S)if(find(s.begin(),s.end(),a)==s.end()){b.push_back(a);int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return b;}
int ratio_class(int a,int b){int t=prod[a][inv[b]];return min({t,t^1,inv[t],inv[t^1],prod[t][inv[t^1]],prod[t^1][inv[t]]});}
// All inverse-affine P, up to scaling and Frobenius. The same reversed
// RREF enumeration as au_inverse_compression87.cpp, but independently
// canonicalized under the full semilinear group.
int affine_rank(const vector<int>& S){
 int piv[M]={},rnk=0;for(int s:S)if(s){int r=(inv[s]<<1)|1;while(r>1){int b=31-__builtin_clz((unsigned)r);if(piv[b-1])r^=piv[b-1];else{piv[b-1]=r;++rnk;r=0;break;}}if(r==1)return -1;}return rnk;
}
vector<int> semilinear_canon(vector<int> S){
 vector<int> best;for(int j=0;j<M;j++){
  for(int s:S)if(s){vector<int>T;for(int x:S)T.push_back(prod[x][inv[s]]);sort(T.begin(),T.end());if(best.empty()||T<best)best=T;}
  for(int&x:S)x=prod[x][x];
 }return best;
}
int normalized_count=0, passing_count=0;
map<vector<int>,int> P_orbits;
void enumerate_P(int d,int last,int used,const vector<int>&S){
 if(d==4){++normalized_count;int r=affine_rank(S);if(r<0)return;assert(r==9);++passing_count;++P_orbits[semilinear_canon(S)];return;}
 for(int p=last+1;p<M-(4-d-1);p++)for(int x=1<<p;x<(1<<(p+1));x++)if(!(x&used)){vector<int>T=S;for(int a:S)T.push_back(a^x);enumerate_P(d+1,p,used|(1<<p),T);}
}
void verify_P_orbits(const vector<vector<int>>& pbs){
 enumerate_P(1,0,1,{0,1});assert(normalized_count==97155&&passing_count==540&&P_orbits.size()==4);
 set<vector<int>> seen;for(auto const&b:pbs){auto S=span(b),T=semilinear_canon(S);assert(P_orbits.at(T)==135);assert(seen.insert(T).second);}
 assert(seen.size()==P_orbits.size());
}
vector<int> E_reps(){set<int>s;for(int a=2;a<N;a++)s.insert(ratio_class(a,1));assert(s.size()==85);return vector<int>(s.begin(),s.end());}
// Returns all nonzero z for which the two shifted bottom equations
// have a solution with w in H. Bit 0 marks a zero field determinant.
Mask badpair(int p,int s,int dp,int ds,vector<int>const&E,int c){Mask B;for(int e:E)for(int f:E){int t=prod[s][dp^e]^prod[p][ds^f];if(!t){B.add(0);return B;}for(int a=1;a<4;a++){int z=prod[((a&1)?s:0)^((a&2)?p:0)][inv[t]];int w=prod[inv[p]][prod[z][dp^e]^((a&1)?1:0)];if(!par(c&w))B.add(z);}}return B;}
// XOR permutation of bits in a word; used for exact triangle extension.
inline U xorperm(U x,int a){if(a&1)x=((x&0x5555555555555555ull)<<1)|((x&0xaaaaaaaaaaaaaaaaull)>>1);if(a&2)x=((x&0x3333333333333333ull)<<2)|((x&0xccccccccccccccccull)>>2);if(a&4)x=((x&0x0f0f0f0f0f0f0f0full)<<4)|((x&0xf0f0f0f0f0f0f0f0ull)>>4);if(a&8)x=((x&0x00ff00ff00ff00ffull)<<8)|((x&0xff00ff00ff00ff00ull)>>8);if(a&16)x=((x&0x0000ffff0000ffffull)<<16)|((x&0xffff0000ffff0000ull)>>16);if(a&32)x=(x<<32)|(x>>32);return x;}
// Any complete binary 3-space in B intersects any codimension-two Z.
// Find an explicit 3-space, or return false (not a proof of feasibility).
bool contains3(const Mask&B){
 // For speed test at most the first 12 triangles. The subsequent exact
 // affine consistency check is used for every remaining case.
 int tested=0;
 for(int a=1;a<N;a++)if(B.has(a))for(int b=a+1;b<N;b++)if((a^b)>b&&B.has(b)&&B.has(a^b)){
  ++tested;int d=a^b;
  for(int j=0;j<8;j++)if(B.w[j]&xorperm(B.w[j^(a>>6)],a&63)&xorperm(B.w[j^(b>>6)],b&63)&xorperm(B.w[j^(d>>6)],d&63))return true;
  if(tested==12)return false;
 }
 return false;
}
// Exact test: is there an F2-linear map K -> F2^2 nonzero on all B?
// For each possible first coordinate, solve the affine system for the
// second coordinate on its zero part. Rank<=2 suffices (can extend to
// rank2 if needed), so this is precisely existence of a 7-space avoiding B.
bool feasible(const Mask&B,int*first=nullptr,int*second=nullptr){
 if(B.has(0)||B.count()>384)return false;
 if(contains3(B))return false;
 vector<int> pts;for(int j=0;j<8;j++)for(U w=B.w[j];w;w&=w-1)pts.push_back(j*64+__builtin_ctzll(w));
 for(int a=1;a<N;a++){
  int pivot[M]={};bool ok=true;
  for(int x:pts)if(!par(a&x)){int r=(x<<1)|1;while(r>1){int b=31-__builtin_clz((unsigned)r);if(pivot[b-1])r^=pivot[b-1];else{pivot[b-1]=r;r=0;break;}}if(r==1){ok=false;break;}}
  if(ok){if(first)*first=a;if(second){*second=-1;for(int b=1;b<N;b++){bool yes=true;for(int x:pts)if(!par(a&x)&&!par(b&x)){yes=false;break;}if(yes){*second=b;break;}}assert(*second>=0);}return true;}
 }
 return false;
}
struct Case {
 vector<int>P,E,rep;int c;int idx[N];
 vector<vector<Mask>> tab; vector<pair<int,int>> pairs;int pi[16][16];
 uint64_t depth2=0,depth3=0,feas3=0,depth4=0,feas4=0;
 Case(vector<int>P_,int e):P(move(P_)),E{0,1,e,1^e}{
  int n=0;for(int a=0;a<N;a++){int mn=N;for(int b:E)mn=min(mn,a^b);if(mn==a){idx[a]=n++;rep.push_back(a);}else idx[a]=idx[mn];}assert(n==Q);
  for(int a=0;a<N;a++)for(int b=0;b<N;b++)assert(idx[a^b]==(idx[a]^idx[b]));
  c=-1;for(int a=1;a<N;a++){bool yes=true;for(int p:P)if(p&&!par(a&inv[p])){yes=false;break;}if(yes){assert(c==-1);c=a;}}assert(c>=0);
  memset(pi,-1,sizeof pi); // only build tables when needed
 }
 int getid(int p,int s){assert(p<s);if(pi[p][s]>=0)return pi[p][s];int id=tab.size();pi[p][s]=id;pairs.push_back({p,s});tab.emplace_back(Q*Q);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)tab[id][a*Q+b]=badpair(P[p],P[s],rep[a],rep[b],E,c);return id;}
 void build(int d){int m=1<<d;for(int p=1;p<m;p++)for(int s=p+1;s<m;s++)getid(p,s);}
 bool add_new(int d,int const*f,Mask&B){int m=1<<d,h=m/2;for(int p=1;p<m;p++)for(int s=max(p+1,h);s<m;s++){auto const&T=tab[pi[p][s]][f[p]*Q+f[s]];if(T.has(0))return false;B.merge(T);}return true;}
 bool run(){build(3);int f[16]={};for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
 f[1]=a;f[2]=b;f[3]=a^b;Mask B;if(!add_new(2,f,B))continue;++depth2;
 for(int d=0;d<Q;d++){for(int j=0;j<4;j++)f[4+j]=d^f[j];Mask C=B;if(!add_new(3,f,C))continue;++depth3;if(!feasible(C))continue;++feas3;
 if(feas3==1)build(4);
 for(int e=0;e<Q;e++){for(int j=0;j<8;j++)f[8+j]=e^f[j];Mask D=C;if(!add_new(4,f,D))continue;++depth4;int l1,l2;if(!feasible(D,&l1,&l2))continue;++feas4;cout<<"LOCAL SURVIVOR d="<<rep[a]<<","<<rep[b]<<","<<rep[d]<<","<<rep[e]<<" constraints="<<l1<<","<<l2<<" bad="<<D.count()<<endl;return true;}
 }}return false;}
};
int main(int argc,char**argv){for(int a=0;a<N;a++)for(int b=0;b<N;b++){prod[a][b]=mul(a,b);if(prod[a][b]==1){assert(!inv[a]);inv[a]=b;}}for(int a=1;a<N;a++)assert(inv[a]);
 vector<vector<int>> pbs={{1,2,8,128},{1,2,52,384},{1,2,80,316},{1,2,148,296}};verify_P_orbits(pbs);auto es=E_reps();int p0=argc>1?atoi(argv[1]):0,p1=argc>2?atoi(argv[2]):p0+1,e0=argc>3?atoi(argv[3]):0,e1=argc>4?atoi(argv[4]):e0+1;
 assert(0<=p0&&p0<p1&&p1<=4&&0<=e0&&e0<e1&&e1<=85);
 auto start=chrono::steady_clock::now();for(int i=p0;i<p1;i++)for(int j=e0;j<e1;j++){Case C(span(pbs[i]),es[j]);bool yes=C.run();cout<<"P "<<i<<" E "<<j<<" "<<es[j]<<" d2 "<<C.depth2<<" d3 "<<C.depth3<<" f3 "<<C.feas3<<" d4 "<<C.depth4<<" f4 "<<C.feas4<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(yes||C.feas3!=0)return 1;}
 return 0;}
