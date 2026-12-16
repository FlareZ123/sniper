// Exact reverse-prefix automaton for extending a shifted P-independent support.
// F(s)(t)=min(r,floor((t-s(t))/2)); G(s)(t)=min(r,min_{v>=t}(v-2s(v))).
// For invalid G keep sentinel -1; nested transforms on invalid parents irrelevant.
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;using ld=long double;using u64=uint64_t;
const int N=7;
struct State{int s,g,gf,gg,flags,allow,pos;};
u64 enc(State a){return (u64)a.s|((u64)(a.g+1)<<7)|((u64)(a.gf+1)<<14)|((u64)(a.gg+1)<<21)|((u64)a.flags<<28)|((u64)a.allow<<40)|((u64)a.pos<<41);}
State dec(u64 x){return{int(x&127),int((x>>7)&127)-1,int((x>>14)&127)-1,int((x>>21)&127)-1,int((x>>28)&4095),int((x>>40)&1),int((x>>41)&7)};}
vector<int> pow3={1,3,9,27,81,243,729};
// H state ternary 0=failed lower, 1=alive no hit, 2=alive hit
State upd(State a,int r,int t,int u,int q){int F=min(r,(t-a.s)/2);a.g=max(-1,min(a.g,t-2*a.s));a.gf=max(-1,min(a.gf,t-2*F));a.gg=max(-1,min(a.gg,t-2*a.g));int vals[]={a.s,F,a.g,min(r,(t-F)/2),a.gf,min(r,(t-a.g)/2),a.gg};int flags=0;for(int j=0;j<N;j++){int z=a.flags/pow3[j]%3;if(z&&vals[j]>=0&&2*u+vals[j]>t)flags+=pow3[j]*(z==2||vals[j]>=u?2:1);}a.flags=flags;a.allow|=3*a.s>t;if(t==q){a.pos=(3*a.s>t)+2*(3*F>t)+4*(3*a.g>t);}return a;}
struct Result{ld a,h,n,h1,n1;long long peak;};
template<class Int>auto run(int r,vector<int>const&u,int q,bool verbose){int n=3*r+1;unordered_map<u64,Int>cur,nxt;int flags=0;for(int j=0;j<N;j++)flags+=pow3[j];cur[enc(upd({r,r,r,r,flags,0,0},r,n,u[n],q))]=1;size_t peak=0;for(int t=n-1;t>=0;t--){nxt.clear();nxt.reserve(cur.size()*2);for(auto const&[key,weight]:cur){State a=dec(key);for(int k=0;k<2;k++){State b=a;b.s-=k;if(b.s<0||b.s>t||b.s<r-(n-t))continue;b=upd(b,r,t,u[t],q);nxt[enc(b)]+=weight;}}cur.swap(nxt);peak=max(peak,cur.size());if(verbose&&t%20==0)cerr<<"t "<<t<<" states "<<cur.size()<<"\n";}
 array<Int,6> res{};for(auto const&[key,w]:cur){State a=dec(key);bool h[N];for(int j=0;j<N;j++)h[j]=a.flags/pow3[j]%3==2;bool baseN=h[1]||h[2];bool newH=h[0]||(!baseN&&(a.pos&1));bool newN=baseN||((a.pos&2)&&!h[3]&&!h[4])||((a.pos&4)&&a.g>=0&&!h[5]&&!h[6]);res[0]+=w;if(a.allow){res[1]+=w;if(h[0])res[2]+=w;if(baseN)res[3]+=w;if(newH)res[4]+=w;if(newN)res[5]+=w;if(newH&&newN){cerr<<"inconsistent H and N "<<key<<"\n";exit(5);}}}cerr<<"peak "<<peak<<"\n";return res;}
int main(int argc,char**argv){if(argc<3)return 1;int r=atoi(argv[1]);int q=atoi(argv[2]);if(r<1||r>125||q<1||q>3*r+1)return 1;vector<int>u;int x;while(cin>>x)u.push_back(x);if(u.size()!=3*r+2)return 2;for(int t=0;t<(int)u.size();t++)if(3*u[t]<=t||u[t]>r+1)return 3;bool exact=argc>3;if(exact){auto a=run<cpp_int>(r,u,q,true);for(auto const&x:a)cout<<x<<" ";cout<<"\n";}else{auto a=run<ld>(r,u,q,false);cout<<setprecision(15)<<r<<" "<<q;for(auto x:a)cout<<" "<<x/a[0];cout<<" "<<(3*a[1]+a[4]-a[5])/(6*a[0])-(ld)(5*r+1)/(9*r+3)<<"\n";}}
