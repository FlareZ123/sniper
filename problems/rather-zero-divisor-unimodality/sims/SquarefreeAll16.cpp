#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint64_t;using W=__uint128_t;using Z=boost::multiprecision::uint256_t;
constexpr U S=1ULL<<32;
U ceildiv(W a,W b){assert(b);W q=a/b+(a%b!=0);assert(q<=numeric_limits<U>::max());return U(q);}
U mul(U a,U b){return ceildiv(W(a)*b,S);}
U eupper(W num,W den){assert(den);W q=32*den;U a=ceildiv(q*S,q+num);for(int i=0;i<5;i++)a=mul(a,a);return a;}
// Upper tangents for ln(1+x), all intercepts and slopes rational.
U logup(U x){U z=x;z=min(z,ceildiv(W(24)*S,1000)+ceildiv(W(4)*x,5));z=min(z,ceildiv(W(218)*S,3000)+ceildiv(W(2)*x,3));z=min(z,ceildiv(W(194)*S,1000)+ceildiv(x,2));z=min(z,ceildiv(W(1297)*S,3000)+ceildiv(x,3));z=min(z,ceildiv(W(810)*S,1000)+ceildiv(x,5));return z;}
U moment(U a){return ceildiv(W(a)*a,S)+2*a+2*S;}
struct Stats{U n,N;W S1,S2;};
Stats stats(const vector<U>&p){U n=1,phi=1;W p1=1,p2=1;for(U q:p){n*=q;phi*=q-1;p1*=2*q-1;p2*=W(q)*q+q-1;}return{n,n-phi-1,p1-2*W(n)+1,p2-W(n)*n-2*p1+3*W(n)-1};}
bool early(const Stats&st,U J){if(J<=1)return true;U N=st.N;W T=st.S1,N2=W(N)*N;if(W(J-1)*(2*N+4*T)<=N2&&W(2)*T*(W(J)*J-1)<W(N)*(N+1))return true;if(W(J)*(2*N+4*T)>N2)return false;W q=(W(2)*J*T+N-1)/N;if(q+J>=N)return false;U L=N-J-U(q);Z l=L,j=J;return j*j*Z(st.S2)*l+j*j*j*Z(T)*Z(T)<l*l*l*l;}
struct Pair{U delta,b;};
struct Tuple{U D=0;vector<Pair>p;Tuple(const vector<U>&a){int w=a.size();vector<U> v(1ULL<<w,1);for(U j=1;j<v.size();j++){int i=__builtin_ctzll(j);v[j]=v[j&(j-1)]*(a[i]-1);}U full=v.back();for(U j=1;j<v.size()/2;j++){U u=v[j],z=full/u,b=min(u,z),a=max(u,z);D+=a;p.push_back({a-b,b});}assert(D%2==0);}};
U farbound(U hi,U s,U exp,U num,U den){if(exp<s)return numeric_limits<U>::max()/4;U d=exp-s;W a=W(hi)*num*S;if(d>=120)return 1;W b=W(den)<<d;if(b==0|| (b>>d)!=den)return 1;return ceildiv(a,b);}
struct Count{U total=0,early=0,low=0,interval=0,split=0,fail=0,minJ=100000000000ULL,maxL=0;};
// Weighted entropy certificate for an entire low interval, using epsilon=1/8,
// gamma=9/10, lambda=3/2 and the exact occupied-light-class partition.
bool interval(const Tuple&v,U lo,U hi,U &out){U D=v.D,s=v.p.size();assert(lo>=6&&hi<D/2&&lo<=hi);if(lo+1<=s)return false;U f1=farbound(hi,s,10*(lo-1)/63,1,1),f2=farbound(1,s,10*(lo+1)/56,s*s,2*(lo+1));if(W(21)*(W(f1)+f2)>10*W(S))return false;
 U a=0,b=0;for(auto q:v.p){U cap=min(S,ceildiv(W(8)*(hi+1)*q.b*S,W(7)*D));U e1=eupper(W(lo)*q.delta,W(10)*D),e2=eupper(W(lo)*q.delta,D);a+=logup(mul(cap,e1));b+=logup(ceildiv(W(9)*mul(cap,e2),2));}
 U A=moment(a),B=moment(b);Z num=Z(400)*hi*D*D*A,den=Z(81)*(D-hi)*(7*D-8*hi+8)*lo*lo;Z first=(num+den-1)/den;Z second=(Z(2)*B+9*(lo+1-s)-1)/(9*(lo+1-s));Z L=first+second+f1+f2;if(21*L<=10*Z(S)){out=U(L);return true;}return false;}
bool verify(const Tuple&v,U lo,U hi,Count&ct){if(lo>hi)return true;ct.interval++;U out=0;if(interval(v,lo,hi,out)){ct.maxL=max(ct.maxL,out);return true;}if(lo==hi){cerr<<"LOWFAIL k="<<lo<<" D="<<v.D<<endl;return false;}ct.split++;U m=lo+(hi-lo)/2;return verify(v,lo,m,ct)&&verify(v,m+1,hi,ct);}
// Exact number of upper ideals of the Boolean lattice on six coordinates.
U dedekind6(){array<U,64>up{};for(int a=0;a<64;a++)for(int b=a;b<64;b++)if((a&b)==a)up[a]|=1ULL<<b;U count=0;function<void(int,U)>dfs=[&](int i,U forced){while(i<64&&(forced>>i&1))i++;if(i==64){count++;return;}dfs(i+1,forced);dfs(i+1,forced|up[i]);};dfs(0,0);return count;}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;U M=dedekind6();assert(M==7828354);cout<<"M6="<<M<<endl;vector<U> sm={2,3,5,7,11,13,17,19,23,29,31,37,41,43,47};for(int w=8;w<=14;w++){if(only>=0&&w!=only)continue;U K=5000ULL<<(2*(w-8)),C=9*K*K;U denom=1;for(int i=2;i<w-1;i++)denom*=sm[i];U lim=C/denom+1;vector<U>P;vector<bool>s(lim+1,true);s[0]=s[1]=false;for(U i=2;i<=lim;i++)if(s[i]){P.push_back(i);if(i*i<=lim)for(U j=i*i;j<=lim;j+=i)s[j]=false;}
 Count ct;vector<U>p(w);function<void(int,int,U,U)>dfs=[&](int i,int st,U prod,U cutoff){if(i==w){ct.total++;auto st=stats(p);if(early(st,K-1)){ct.early++;return;}U l=1,h=K-1;while(l+1<h){U m=l+(h-l)/2;if(early(st,m))l=m;else h=m;}ct.minJ=min(ct.minJ,l);ct.low++;Tuple v(p);assert(v.D/2>K);if(!verify(v,l+1,K-1,ct)){ct.fail++;cerr<<"FAIL w="<<w<<" n="<<st.n<<" J="<<l<<" p=";for(U q:p)cerr<<q<<',';cerr<<endl;}return;}
 for(int j=st;j<(int)P.size();j++){U q=P[j];W next=W(prod)*q;U b=i==0?C*q*q:cutoff;int rem=w-i-1;W mp=next;for(int z=0;z<rem&&mp<b;z++)mp*=q;if(mp>=b){if(i==0){W t=1;for(int z=0;z<w-2&&t<C;z++)t*=q;if(t>=C)break;continue;}break;}p[i]=q;dfs(i+1,j+1,U(next),b);}};dfs(0,0,1,0);cout<<"w="<<w<<" K="<<K<<" lim="<<lim<<" tuples="<<ct.total<<" early="<<ct.early<<" low="<<ct.low<<" intervals="<<ct.interval<<" splits="<<ct.split<<" fail="<<ct.fail<<" minJ="<<ct.minJ<<" maxL="<<ct.maxL<<endl;
 }}
