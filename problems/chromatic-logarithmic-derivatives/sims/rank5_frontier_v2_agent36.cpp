// Agent36: exact noncoloop-shifted quotient curvature census, using prior Agent6 moment intervals.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <queue>
#include <sstream>
#include <cstring>
#include <set>
using namespace std;
using I=__int128_t; using ll=long long;
constexpr int N=4096,ZMAX=3796,S=56;
constexpr ll T=1LL<<18,W=1LL<<28;
struct Pow {alignas(64) ll lo[S]{},hi[S]{},ml[S]{},mh[S]{},ah[S]{};};
Pow powers[N+1];
struct Term {int mask,k,c;};
struct Basis {int mask,Ia,Ea;};
struct Core {int id,p;vector<vector<int>> aut;vector<Term> terms;vector<int> words;vector<Basis> bases;};
struct Moment {ll lo,hi;I V,E;ll Zlo,Zhi;};
struct H {alignas(64) ll c[S]{};int d=0;};
struct Lift {int id,v;vector<int> g;};
vector<Core> Q,orig;vector<vector<Lift>> lifts;vector<vector<int>> splitmasks;
int L=12,cap=43;ll tests=0,failed=0,nodes=0,deepest=0,tangent_pass=0,cap_pass=0,oseq_pass=0,lift_raw=0,lift_nonsimple=0,lift_prior=0,lift_test=0,lift_fail=0,lift_nodes=0,lift_profiles=0;
ll scaled_floor(ll a,ll b){assert(a>=0&&b>0);ll q=ll(double(a)*double(T)/double(b));I n=I(a)*T;while(I(q)*b>n)--q;while(I(q+1)*b<=n)++q;return q;}
ll scaled_ceil(ll a,ll b){ll q=scaled_floor(a,b);return q+(I(q)*b!=I(a)*T);}
Moment moment(const H&h,int z){ll s=0,S0=0,m=0,M=0,A=0;const Pow&p=powers[z];for(int j=0;j<=h.d;++j){ll u=h.c[j];s+=u*p.lo[j];S0+=u*p.hi[j];m+=u*p.ml[j];M+=u*p.mh[j];A+=u*p.ah[j];}assert(s>0);ll lo=scaled_floor(m,S0),hi=scaled_ceil(M,s),a=scaled_ceil(A,s);I v=I(a)*T-I(lo)*lo;return {lo,hi,v,v+I(hi)*T,s,S0};}
I maxquad4(I a,I b,I D){I diff=a>=b?a-b:b-a;if(D==0||diff>=D)return 4*max(a,b);return (2*D*(a+b)+D*D+diff*diff+D-1)/D;}
ll caps[S],oseq[S];
constexpr int LOW[51]={0,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,2410,2319,2295,2293,2302,2316,2334,2353,2374,2395,2416,2437,2457,2477,2497,2516,2535,2553,2570,2587,2604,2620,2635,2650,2665,2679,2693,2706,2719,2732,2744,2756,2767,2779,2790,2800,2811,2821,2831,2840};
constexpr int HIGH[51]={3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,2744,2961,3095,3195,3275,3340,3395,3442,3483,3519,3551,3580,3605,3628,3649,3669,3686,3702,3717,3731,3744,3756,3767,3778,3787,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796};
struct Line{ll m;I b;};
I floordiv(I x,I y){assert(y>0);return x/y-(x<0&&x%y!=0);}
ll dual_pass=0,dual_calls=0;
I dualchain(const H&h,const array<ll,S>&f){
 int d=h.d;ll mass=0,total=0,prev=0;for(int j=0;j<d;++j)total+=h.c[j];
 vector<Line> H{{0,0}},out;H.reserve(128);out.reserve(384);
 for(int j=0;j<d;++j){ll cj=h.c[j],uj=min(total,caps[d-1-j]),fj=f[j];mass+=cj;ll aj=j==d-1?0:min(mass,oseq[j]);
  int n=H.size();for(int k=1;k<n;++k)if(H[k-1].m< -fj&&-fj<H[k].m){auto a=H[k-1],b=H[k];H.push_back({-fj,floordiv(a.b*(b.m+fj)+b.b*(-a.m-fj),b.m-a.m)});break;}
  out.clear();for(auto l:H){ll t=l.m+fj;I base=l.b+I(fj)*cj;if(t>=0){out.push_back({-fj,base});out.push_back({l.m,base-I(t)*cj});if(j)out.push_back({ll(I(t)*j/(j+4))-fj,base});}else{out.push_back({-fj,base+I(t)*prev});out.push_back({l.m,base+I(t)*(uj-cj)});}}
  sort(out.begin(),out.end(),[](Line a,Line b){return a.m<b.m||(a.m==b.m&&a.b>b.b);});H.clear();for(auto l:out){if(!H.empty()&&H.back().m==l.m)continue;while(H.size()>=2){auto a=H[H.size()-2],b=H.back();if((a.b-b.b)*(l.m-b.m)>=(b.b-l.b)*(b.m-a.m))H.pop_back();else break;}H.push_back(l);}size_t start=0;while(start+1<H.size()&&H[start+1].b>=H[start].b)++start;if(start)H.erase(H.begin(),H.begin()+start);while(H.size()>1&&I(H.back().m)*aj+H.back().b<=I(H[H.size()-2].m)*aj+H[H.size()-2].b)H.pop_back();prev=aj;
 }
 I v=H[0].b;for(auto l:H)v=max(v,l.b);return v;
}
// All source units j of C match destination k>=j in D0=B/z, k<=d-1.
bool tangent(const H&h,int a,int b,Moment A,Moment B,I e,int shift,int mode){
 int d=h.d,s=L;I delta=I(shift)*(T/4);assert(!h.c[d]);
 ll suffix=INT64_MAX;I sum=0;array<ll,S> f;
 for(int j=d-1;j>=0;--j){I t=I(j+s)*T-delta;I dist=max({I(0),A.lo-t,t-B.hi});I g=dist*dist+I(j-d)*T*T;I gp=g*(g>=0?powers[a].lo[j]:powers[b].hi[j]);f[j]=gp>=0?ll(gp>>28):-ll((-gp+W-1)>>28);suffix=min(suffix,f[j]);sum+=I(suffix)*h.c[j];}
 I ex=e+4*delta*delta-4*I(T)*T*(d+L);I left=ex*(ex>=0?B.Zhi:A.Zlo);
 auto pass=[&](I cost){I right=4*cost*(cost>=0?powers[a].lo[s]:powers[b].hi[s]);return left<right;};
 if(pass(sum))return true;
 if(mode>=1){
  using Pair=pair<ll,ll>;array<Pair,S> Q;int size=0;sum=0;
  auto push=[&](Pair p){Q[size++]=p;push_heap(Q.begin(),Q.begin()+size,greater<Pair>());};
  auto pop=[&](){pop_heap(Q.begin(),Q.begin()+size,greater<Pair>());return Q[--size];};
  for(int j=d-1;j>=0;--j){push({f[j],caps[d-j-1]});ll rem=h.c[j];while(rem){if(!size)return true;auto [cost,c]=pop();ll k=min(rem,c);sum+=I(cost)*k;rem-=k;c-=k;if(c)push({cost,c});}}
  if(pass(sum)){++cap_pass;return true;}
 }
 if(mode>=2){
  // D0=C-(1-z)A_del. O-sequence constraint: A_del_j/binom(4+j,4) nonincreasing.
  // Bound sum D0_j f_j >= sum C_j f_j - max sum A_del_j (f_j-f_{j+1}).
  I base=0,pref=0,best=0;for(int j=0;j<d;++j){base+=I(h.c[j])*f[j];if(j<d-1){pref+=I(oseq[j])*(f[j]-f[j+1]);best=max(best,pref);}}
  if(pass(base-best)){++oseq_pass;return true;}
  // Independent upper bounds on A_del_j and prefix capacity, stronger in low degree.
  I penalty=0;ll mass=0;for(int j=0;j<d-1;++j){mass+=h.c[j];if(f[j]>f[j+1])penalty+=I(min(mass,oseq[j]))*(f[j]-f[j+1]);}if(pass(base-penalty)){++oseq_pass;return true;}
  if(mode>=3){++dual_calls;if(pass(dualchain(h,f))){++dual_pass;return true;}}
 }
 return false;
}
bool interval(const H&h,int a,int b,Moment A,Moment B,int dep){++nodes;deepest=max(deepest,ll(dep));I delta=B.hi-A.lo;assert(delta>=0);I DD=delta*delta;I e=maxquad4(A.E,B.E,DD),v=maxquad4(A.V,B.V,DD);
 I alpha=I(L)*T-B.hi;I m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;I k=powers[b].hi[L];assert(k<W);I excess=e-4*I(T)*T*(h.d+L);if(excess*(W-k)+k*max(I(0),v-4*m)<0)return true;
 if(a>0&&b-a<=512){for(int sh:{0,-4,-8,-16,-24,-32,-40,-48,-2,-6,-12,-20,-28,-36,-44})if(tangent(h,a,b,A,B,e,sh,0)){++tangent_pass;return true;}}
 if(a>0&&b-a<=128){for(int sh:{0,-1,-2,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,e,sh,1)){return true;}}
 if(a>0&&b-a<=32){for(int sh:{0,-1,-2,-3,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,e,sh,2)){return true;}}
 if(a>0&&b-a<=8){for(int sh:{0,-2,-4,-6,-8,-12,-16,-20,-24,-32,-40,-48})if(tangent(h,a,b,A,B,e,sh,3)){return true;}}
 if(b-a<=1)return false;int mid=(a+b)/2;Moment C=moment(h,mid);return interval(h,a,mid,A,C,dep+1)&&interval(h,mid,b,C,B,dep+1);
}
bool safe_quot(const H&h){int d=h.d+L-1;assert(d>=1&&d<=50);int a=LOW[d],b=HIGH[d];if(a>=b)return true;for(int c:{3072,3328,3584,ZMAX}){if(c<=a)continue;int z=min(c,b);if(!interval(h,a,z,moment(h,a),moment(h,z),0))return false;a=z;if(a==b)break;}return true;}
bool canonical(const Core&C,const vector<int>&l,int filled){for(auto&a:C.aut){for(int i=0;i<filled;++i){int j=a[i];if(j>=filled)break;if(l[i]<l[j])break;if(l[i]>l[j])return false;}}return true;}
H poly(const Core&C,const vector<int>&l,int M,int r){H h;h.d=M-r;int half=C.p/2,sz1=1<<half,sz2=1<<(C.p-half),a[64]={},b[64]={};for(int x=1;x<sz1;++x)a[x]=a[x&(x-1)]+l[__builtin_ctz(unsigned(x))];for(int x=1;x<sz2;++x)b[x]=b[x&(x-1)]+l[half+__builtin_ctz(unsigned(x))];for(auto t:C.terms){int j=a[t.mask&(sz1-1)]+b[t.mask>>half]-t.k;assert(j>=0&&j<=M);h.c[j]+=t.c;}for(int j=0;j<r;++j)for(int k=1;k<=M;++k)h.c[k]+=h.c[k-1];for(int j=0;j<=M;++j){assert(h.c[j]>=0);if(j>=h.d)assert(h.c[j]==0);}assert(h.c[0]==1);return h;}
bool simple(const Core&C,const vector<int>&l){for(int x:C.words){int s=0;for(int w=x;w;w&=w-1)s+=l[__builtin_ctz(unsigned(w))];if(s<3)return false;}return true;}
bool safe_lift(const H&h,int a,int b,Moment A,Moment B){++lift_nodes;I DD=I(B.hi-A.lo)*(B.hi-A.lo);I E=maxquad4(A.E,B.E,DD),Tau=I(N-a)*(N-a);if(E*Tau<4*I(T)*T*(I(h.d)*Tau+I(N)*N))return true;if(b-a<=1)return false;int mid=(a+b)/2;Moment C=moment(h,mid);return safe_lift(h,a,mid,A,C)&&safe_lift(h,mid,b,C,B);}
bool prior(const Core&C,const vector<int>&l){int mn=*min_element(l.begin(),l.end()),mx=*max_element(l.begin(),l.end());return mx-mn<=2||mn>=5||(C.p>=11&&mn>=4)||(C.p==12&&count_if(l.begin(),l.end(),[](int a){return a<4;})==1);}
void eval_lift(const Core&C,const vector<int>&l,int v,int M){for(auto&a:C.aut)if(a[v]==v){for(int i=0;i<C.p;++i){if(l[i]<l[a[i]])break;if(l[i]>l[a[i]])return;}}++lift_raw;if(!simple(C,l)){++lift_nonsimple;return;}if(prior(C,l)){++lift_prior;return;}++lift_test;H h=poly(C,l,M,5);if(safe_lift(h,0,ZMAX,moment(h,0),moment(h,ZMAX)))return;++lift_fail;cerr<<"LIFTFAIL "<<C.id<<" v="<<v<<" M="<<M<<":";for(int x:l)cerr<<" "<<x;cerr<<"\n";}
void enumerate_lifts(const Core&C,const vector<vector<int>>&G,const vector<int>&q,vector<int>&l,int v,int pos,int M){if(pos==int(G.size())){eval_lift(C,l,v,M);return;}auto&g=G[pos];int len=q[pos];assert(g.size()==1||g.size()==2);if(g.size()==1){if(len>L)return;l[g[0]]=len;enumerate_lifts(C,G,q,l,v,pos+1,M);}else for(int a=max(1,len-L);a<=min(L,len-1);++a){l[g[0]]=a;l[g[1]]=len-a;enumerate_lifts(C,G,q,l,v,pos+1,M);}}
void profile(int id,const vector<int>&q,int M){++lift_profiles;set<vector<int>> orbit;for(auto&a:Q[id].aut){vector<int>w(q.size());for(int i=0;i<int(q.size());++i)w[i]=q[a[i]];orbit.insert(w);}ll b=lift_raw,t=lift_test,f=lift_fail;for(auto&u:lifts[id]){auto&C=orig[u.id];vector<vector<int>> G(q.size());for(int i=0;i<C.p;++i)if(i!=u.v)G[u.g[i]].push_back(i);vector<int>l(C.p);l[u.v]=L;for(auto&w:orbit)enumerate_lifts(C,G,w,l,u.v,0,M+L);}if(lift_fail>f){cerr<<"PROFILEFAIL "<<id<<" M="<<M<<":";for(int x:q)cerr<<" "<<x;cerr<<" raw "<<lift_raw-b<<" tested "<<lift_test-t<<" failed "<<lift_fail-f<<"\n";}}
bool possible(const Core&C,const vector<int>&l){int must=0,cannot=0;for(int i=0;i<C.p;++i){if(l[i]>L)must|=1<<i;if(l[i]==1)cannot|=1<<i;}for(int m:splitmasks[C.id])if((must&m)==must&&!(cannot&m))return true;return false;}
void run(const Core&C,vector<int>&l,int pos,int M,ll&orbits,ll&simp,ll&poss,int amin,int amax){if(pos==C.p){++orbits;if(orbits%1000000==0)cerr<<"PROGRESS core="<<C.id<<" orbits="<<orbits<<" tested="<<simp<<" quotient_failed="<<failed<<" lift_test="<<lift_test<<" lift_fail="<<lift_fail<<"\n";if(!possible(C,l))return;++poss;if(!simple(C,l))return;++simp;++tests;H h=poly(C,l,M,4);if(!safe_quot(h)){++failed;profile(C.id,l,M);}return;}for(int a=pos?1:amin;a<=(pos?2*L:min(2*L,amax))&&M+a+C.p-pos-1<=cap;++a){l[pos]=a;if(canonical(C,l,pos+1))run(C,l,pos+1,M+a,orbits,simp,poss,amin,amax);}}
int main(int argc,char**argv){assert(argc>=9);L=stoi(argv[3]);cap=stoi(argv[4]);assert(cap<=49&&L>=2&&L<=24);for(int z=0;z<=N;++z){auto&p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<S;++j){p.lo[j]=p.lo[j-1]*z/N;p.hi[j]=(p.hi[j-1]*z+N-1)/N;p.ml[j]=j*p.lo[j];p.mh[j]=j*p.hi[j];p.ah[j]=j*j*p.hi[j];}}
 for(int k=0;k<S;++k){const int c[]={12,53,70,30,3};for(int j=0;j<=4&&j<=k;++j){ll n=k-j+3;caps[k]+=c[j]*n*(n-1)*(n-2)/6;}oseq[k]=ll(k+1)*(k+2)*(k+3)*(k+4)/24;}
 ifstream in(argv[1]);int count,r;in>>r>>count;assert(r==4);for(int c=0;c<count;++c){Core C;int A,R,B,K,u;in>>C.id>>C.p>>A>>R>>B>>K;for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;C.bases.resize(K);for(auto&t:C.bases)in>>t.mask>>t.Ia>>t.Ea;Q.push_back(C);}
 ifstream in5(argv[2]);in5>>count;for(int c=0;c<count;++c){Core C;int A,R,B,u;in5>>C.id>>C.p>>A>>R>>B;for(int j=0;j<C.p;++j)in5>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in5>>x;C.terms.resize(R);for(auto&t:C.terms)in5>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in5>>x;orig.push_back(C);}
 in5>>count;lifts.resize(count);splitmasks.resize(count);for(int i=0;i<count;++i){int id,k;in5>>id>>k;assert(id==i);set<int> masks;for(int j=0;j<k;++j){Lift u;in5>>u.id>>u.v;u.g.resize(orig[u.id].p);for(int&x:u.g)in5>>x;lifts[i].push_back(u);vector<int>cnt(Q[i].p);for(int g:u.g)if(g>=0)cnt[g]++;for(auto&a:Q[i].aut){int m=0;for(int z=0;z<Q[i].p;++z)if(cnt[a[z]]==2)m|=1<<z;masks.insert(m);}}splitmasks[i].assign(masks.begin(),masks.end());}assert(in&&in5);
 int first=stoi(argv[5]),last=stoi(argv[6]),amin=stoi(argv[7]),amax=stoi(argv[8]);for(int i=first;i<last;++i){auto&C=Q[i];vector<int>l(C.p);ll orbits=0,simp=0,poss=0,before=failed;run(C,l,0,0,orbits,simp,poss,amin,amax);cout<<"core "<<C.id<<" p "<<C.p<<" orbits "<<orbits<<" possible "<<poss<<" simple "<<simp<<" quotient_failed "<<failed-before<<"\n"<<flush;}
 cout<<"tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" tangent_pass "<<tangent_pass<<" cap_pass "<<cap_pass<<" oseq_pass "<<oseq_pass<<" dual_calls "<<dual_calls<<" dual_pass "<<dual_pass<<" maxdepth "<<deepest<<" lift_profiles "<<lift_profiles<<" raw "<<lift_raw<<" nonsimple "<<lift_nonsimple<<" prior "<<lift_prior<<" lift_test "<<lift_test<<" lift_fail "<<lift_fail<<" lift_nodes "<<lift_nodes<<"\n";return lift_fail?1:0;}
