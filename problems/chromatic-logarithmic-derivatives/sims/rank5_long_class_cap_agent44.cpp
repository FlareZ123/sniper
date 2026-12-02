// Exact long-class exclusion by brank-four residual moment bounds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <queue>
#include <sstream>
using namespace std;
using I=__int128_t; using ll=long long;
constexpr int N=4096, ZMAX=3796, MAXM=50;
constexpr ll T=1LL<<18,W=1LL<<28;
ll plo[N+1][MAXM+1],phi[N+1][MAXM+1];
struct Term {int mask,k,c;};
struct Core {int id,p; vector<vector<int>> aut; vector<Term> terms; vector<int> words;};
struct Moment {ll lo,hi; I V,E; ll Zlo,Zhi;};
vector<Core> cores; int L=24, cap=31, brank=4;
ll ceildiv(I a,I b){return ll((a+b-1)/b);}
Moment moment(const vector<ll>&h,int z){
 I s=0,S=0,m=0,M=0,A=0;
 for(int j=0;j<int(h.size());++j){I u=I(h[j])*plo[z][j],v=I(h[j])*phi[z][j];s+=u;S+=v;m+=u*j;M+=v*j;A+=v*j*j;}
 assert(s>0);
 ll lo=ll(m*T/S),hi=ceildiv(M*T,s),a=ceildiv(A*T,s);
 I v=I(a)*T-I(lo)*lo;
 return {lo,hi,v,v+I(hi)*T,ll(s),ll(S)};
}
ll nodes=0, deepest=0,failed=0,tests=0,tangent_pass=0,cap_pass=0;int maxfail=1000000;

// B is stochastically later than h, has the same total mass, and support [0,d].
// Test an upper tangent to curvature after subtracting the geometric tail.
bool tangent(const vector<ll>&h,int a,int b,Moment A,Moment B,int L,I e,int shift,bool capped=false){
 int d=int(h.size())-1,s=L-1; I delta=I(shift)*(T/4);
 I suffix=I(1)<<120, sum=0; array<I,MAXM+1> f;
 for(int j=d;j>=0;--j){
  I t=I(j+s)*T-delta;I dist=max({I(0),A.lo-t,t-B.hi});
  I g=dist*dist+I(j-d-1)*T*T;
  f[j]=g*(g>=0?plo[a][j]:phi[b][j]);suffix=min(suffix,f[j]);sum+=suffix*h[j];
 }
 I ex=e+4*delta*delta-4*I(T)*T*(d+L);
 I left=ex*(ex>=0?B.Zhi:A.Zlo)*W;
 I right=4*sum*(sum>=0?plo[a][s]:phi[b][s]);
 if(left<right)return true;
 if(!capped)return false;
 // Exact capacity-constrained monotone transport; cheapest eligible destination first.
 static ll caps[MAXM+1]={};
 if(!caps[0]){const int c[]={12,53,70,30,3};for(int k=0;k<=MAXM;++k)for(int j=0;j<=4&&j<=k;++j){ll n=k-j+3;caps[k]+=c[j]*n*(n-1)*(n-2)/6;}}
 priority_queue<pair<I,ll>,vector<pair<I,ll>>,greater<pair<I,ll>>> Q;
 sum=0;
 for(int j=d;j>=0;--j){Q.push({f[j],caps[d-j]});ll rem=h[j];while(rem){if(Q.empty())return true;auto [cost,c]=Q.top();Q.pop();ll k=min(rem,c);sum+=cost*k;rem-=k;c-=k;if(c)Q.push({cost,c});}}
 right=4*sum*(sum>=0?plo[a][s]:phi[b][s]);return left<right;
}

bool interval(const vector<ll>&h,int a,int b,Moment A,Moment B,int L,int dep){
 ++nodes;deepest=max(deepest,ll(dep));
 I delta=B.hi-A.lo;assert(delta>=0);I DD=delta*delta;
 I e=4*max(A.E,B.E)+DD, v=4*max(A.V,B.V)+DD;
 I alpha=I(L-1)*T-B.hi;
 I m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;
 I k=phi[b][L-1];assert(k<W);
 I excess=e-4*I(T)*T*(int(h.size())-1+L);
 if(excess*(W-k)+k*max(I(0),v-4*m)<0)return true;
 if(a>0 && b-a<=1024){for(int sh:{0,-4,-8,-16,-24,-32,-40,-48,-2,-6,-12,-20,-28,-36,-44})if(tangent(h,a,b,A,B,L,e,sh)){++tangent_pass;return true;}}
 if(a>0 && b-a<=256){for(int sh:{0,-1,-2,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,true)){++cap_pass;return true;}}
 if(b-a<=1)return false;
 int mid=(a+b)/2;Moment C=moment(h,mid);
 return interval(h,a,mid,A,C,L,dep+1)&&interval(h,mid,b,C,B,L,dep+1);
}
bool canonical(const Core& C,const vector<int>&l,int filled){
 for(auto &a:C.aut){for(int i=0;i<filled;++i){int j=a[i];if(j>=filled)break;if(l[i]<l[j])break;if(l[i]>l[j])return false;}}
 return true;
}
void run(const Core&C,vector<int>&l,int pos,int M,ll&orbits,ll&simple){
 if(pos==C.p){++orbits;for(int x:C.words){int s=0;for(int j=0;j<C.p;++j)if(x>>j&1)s+=l[j];if(s<3)return;}
 ++simple;++tests;
 int d=M-brank;vector<int> sums(1<<C.p);for(int x=1;x<(1<<C.p);++x){int j=__builtin_ctz(unsigned(x));sums[x]=sums[x&(x-1)]+l[j];}
 vector<ll> h(M+1);for(auto t:C.terms){int j=sums[t.mask]-t.k;assert(j>=0&&j<=M);h[j]+=t.c;}
 for(int j=0;j<brank;++j)for(int k=1;k<=M;++k)h[k]+=h[k-1];
 for(int j=0;j<=M;++j){assert(h[j]>=0);if(j>d)assert(h[j]==0);}h.resize(d+1);assert(h[0]==1);
 if(!interval(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0)){++failed;if(failed<=maxfail){cerr<<"FAIL "<<C.id<<" M="<<M<<":";for(int u:l)cerr<<" "<<u;cerr<<" h:";for(ll u:h)cerr<<" "<<u;cerr<<"\n";}}return;}
 for(int a=1;M+a+C.p-pos-1<=cap;++a){l[pos]=a;if(canonical(C,l,pos+1))run(C,l,pos+1,M+a,orbits,simple);}
}
int main(int argc,char**argv){
 assert(argc>=2);if(argc>2)L=stoi(argv[2]);if(argc>3)cap=stoi(argv[3]);assert(cap<=MAXM&&L>=2&&L<=MAXM);
 for(int z=0;z<=N;++z){plo[z][0]=phi[z][0]=W;for(int j=1;j<=MAXM;++j){plo[z][j]=plo[z][j-1]*z/N;phi[z][j]=(phi[z][j-1]*z+N-1)/N;}}
 if(string(argv[1])=="--replay"){
  string line;while(getline(cin,line)){if(line.rfind("FAIL ",0)!=0)continue;size_t at=line.find(" h:");assert(at!=string::npos);istringstream ss(line.substr(at+3));vector<ll> h;ll x;while(ss>>x)h.push_back(x);assert(!h.empty()&&h[0]==1);++tests;if(!interval(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0)){++failed;cout<<line<<"\n";}}
  cout<<"replay tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" tangent_pass "<<tangent_pass<<" cap_pass "<<cap_pass<<" maxdepth "<<deepest<<"\n";return failed?1:0;
 }
 ifstream in(argv[1]);int count;in>>brank>>count;
 for(int c=0;c<count;++c){Core C;int A,R,B,u;in>>C.id>>C.p>>A>>R>>B;for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;cores.push_back(C);}
 int first=argc>4?stoi(argv[4]):0,last=argc>5?stoi(argv[5]):count;
 for(int i=first;i<last;++i){auto&C=cores[i];vector<int> l(C.p);ll orbits=0,simple=0,before=failed;run(C,l,0,0,orbits,simple);cout<<"core "<<C.id<<" p "<<C.p<<" orbits "<<orbits<<" simple "<<simple<<" failed "<<failed-before<<"\n"<<flush;}
 cout<<"tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" tangent_pass "<<tangent_pass<<" cap_pass "<<cap_pass<<" maxdepth "<<deepest<<"\n";return failed?1:0;
}
