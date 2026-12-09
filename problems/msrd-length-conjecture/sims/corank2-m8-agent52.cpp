#include <array>
#include <vector>
#include <set>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <numeric>
using namespace std;
constexpr int Q=256,m=8,k=6;
using Mask=array<uint64_t,4>;using V=array<uint8_t,k>;
uint8_t M[Q][Q],I[Q],F[m][Q];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=283;}return c;}
bool has(const Mask&a,int i){return (a[i>>6]>>(i&63))&1;}
void put(Mask &a,int i){a[i>>6]|=uint64_t(1)<<(i&63);}
Mask span(Mask a,int i){Mask b=a;for(int l=0;l<4;l++){auto w=a[l];while(w){int j=__builtin_ctzll(w)+64*l;w&=w-1;put(b,i^j);}}return b;}
vector<int> basis(Mask a){Mask b{1,0,0,0};vector<int>v;for(int i=1;i<Q;i++)if(has(a,i)&&!has(b,i)){v.push_back(i);b=span(b,i);}assert(b==a);return v;}
vector<Mask> spaces(int d){set<Mask> S{{1,0,0,0}};for(int r=0;r<d;r++){set<Mask>T;for(auto a:S)for(int i=1;i<Q;i++)if(!has(a,i))T.insert(span(a,i));S=move(T);cerr<<"space "<<r+1<<" count="<<S.size()<<endl;assert(S.size()==(r==0?255:r==1?10795:97155));}return {S.begin(),S.end()};}
int dot(V a,V b){return M[a[0]][b[0]]^M[a[1]][b[1]]^M[a[2]][b[2]]^M[a[3]][b[3]]^M[a[4]][b[4]]^M[a[5]][b[5]];}
int dot5(V a,V b){return M[a[0]][b[0]]^M[a[1]][b[1]]^M[a[2]][b[2]]^M[a[3]][b[3]]^M[a[4]][b[4]];}
void print(V a){for(int x:a)cout<<x<<",";}
int powr(int a,int e){int b=1;while(e){if(e&1)b=M[a][b];a=M[a][a];e>>=1;}return b;}
vector<int> ratio_reps(int a,int b){bool seen[Q]{};vector<int>out;int d=((1<<b)-(1<<a)+(Q-1))%(Q-1);for(int x=1;x<Q;x++)if(!seen[x]){out.push_back(x);for(int u=1;u<Q;u++)seen[M[x][powr(u,d)]]=true;}assert(out.size()==size_t(gcd(d,Q-1)));return out;}
void shuffle_vec(vector<V>&N){uint64_t rng=0x9e3779b97f4a7c15ULL;for(int i=N.size()-1;i>0;i--){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;swap(N[i],N[rng%(i+1)]);}}
int main(int argc,char**argv){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)M[a][b]=mul(a,b);for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(M[a][b]==1){I[a]=b;break;}assert(I[a]);}for(int x=0;x<Q;x++){F[0][x]=x;for(int e=1;e<m;e++)F[e][x]=M[F[e-1][x]][F[e-1][x]];}
auto S=spaces(3);assert(S.size()==97155);cout<<"3-spaces="<<S.size()<<endl;
for(int s=1;s<=3;s+=2){if(argc>1&&stoi(argv[1])!=s)continue;vector<int>E;for(int e=1;e<m;e++)if(e!=s)E.push_back(e);set<V> ns;for(auto a:S){auto b=basis(a);int x=b[0],y=b[1],z=b[2];int A=M[y][F[s][z]]^M[z][F[s][y]],B=M[x][F[s][z]]^M[z][F[s][x]],C=M[x][F[s][y]]^M[y][F[s][x]];V n{};for(int j=0;j<k;j++){int e=E[j];n[j]=M[A][F[e][x]]^M[B][F[e][y]]^M[C][F[e][z]];}for(int a:n)if(a){for(uint8_t &v:n)v=M[v][I[a]];break;}assert(n!=V{});ns.insert(n);}vector<V>N(ns.begin(),ns.end());array<int,k> zero{};for(auto n:N)for(int j=0;j<k;j++)zero[j]+=n[j]==0;int last=max_element(zero.begin(),zero.end())-zero.begin();swap(E[last],E[k-1]);for(auto& n:N)swap(n[last],n[k-1]);cout<<"s="<<s<<" exp=";for(int e:E)cout<<e<<",";cout<<" normals="<<N.size()<<" zero=";for(int n:zero)cout<<n<<",";cout<<" last="<<last<<endl;
vector<V>N0,N1;for(auto n:N){if(!n[k-1])N0.push_back(n);else{int a=I[n[k-1]];for(uint8_t&v:n)v=M[v][a];N1.push_back(n);}}shuffle_vec(N0);shuffle_vec(N1);cout<<"prefilter="<<N0.size()<<" other="<<N1.size()<<endl;
uint64_t checked=0,tested=0,pref=0,passed=0,fulltested=0;vector<V>good;
auto check=[&](V a){checked++;for(auto b:N){tested++;if(!dot(a,b))return;}good.push_back(a);print(a);cout<<endl;};
auto check_prefix=[&](V a){pref++;for(auto b:N0){tested++;if(!dot5(a,b))return;}passed++;array<uint64_t,4> mask{};int cnt=0;for(auto b:N1){fulltested++;int x=dot5(a,b);uint64_t w=uint64_t(1)<<(x&63);if(!(mask[x>>6]&w)){mask[x>>6]|=w;cnt++;if(cnt==Q)return;}}for(int x=0;x<Q;x++)if(!has(mask,x)){a[k-1]=x;good.push_back(a);print(a);cout<<endl;}};
for(int i=0;i<k;i++){V a{};a[i]=1;check(a);for(int j=i+1;j<k;j++){auto reps=ratio_reps(E[i],E[j]);for(int b:reps){a={};a[i]=1;a[j]=b;if(j==k-1){check(a);continue;}uint64_t n=uint64_t(1)<<(m*(k-j-2));for(uint64_t u=0;u<n;u++){for(int l=j+1;l<k-1;l++)a[l]=(u>>(m*(l-j-1)))&(Q-1);check_prefix(a);}}}}
cout<<"checked_direct="<<checked<<" prefixes="<<pref<<" passed="<<passed<<" tests="<<tested<<" fulltests="<<fulltested<<" good_orbit_reps="<<good.size()<<endl;assert(N.size()==97155 && checked==27 && pref==17040660 && passed==1447271 && good.size()==2);set<int> ex;for(auto a:good){int n=0,e=0;for(int j=0;j<k;j++)if(a[j]){n++;e=E[j];assert(a[j]==1);}assert(n==1);ex.insert(e);}assert((ex==set<int>{(m-s)%m,(2*s)%m}));
}
}
