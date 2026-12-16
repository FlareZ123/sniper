#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;using V=array<int,7>;using R=array<int,4>;using ll=long long;
struct M {U a=0,b=0;explicit operator bool()const{return a||b;}};
M operator&(M x,M y){return{x.a&y.a,x.b&y.b};} M operator~(M x){return{~x.a,~x.b};} M&operator&=(M&x,M y){x=x&y;return x;}
struct Group{int a,b,w;vector<R> r;array<array<uint64_t,128>,5> bits;};
vector<R> pre;vector<Group> G[3];int B,K;ll roots=0,eligible=0,levels[3]={};
int dot(R a,R b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2]+a[3]*b[3];}
int fd(int a,int b){int q=a/b,r=a%b;return q-(r<0);}
int cd(int a,int b){return -fd(-a,b);}
int mod(int a,int b){int x=a%b;return x<0?x+b:x;}
constexpr int OFF=4096;
U low128(int n){return n<=0?0:n>=128?~U(0):(U(1)<<n)-1;}
M low(int n){return{low128(n),low128(n-128)};}
M interval(int l,int h){l=max(l,-B);h=min(h,B);return l>h?M{}:low(h+B+1)&~low(l+B);}
int pop(M&m){U &a=m.a?m.a:m.b;int p=(uint64_t)a?__builtin_ctzll((uint64_t)a):64+__builtin_ctzll((uint64_t)(a>>64));if(!m.a)p+=128;a&=a-1;return p-B;}
U get(const array<uint64_t,128>&a,int j){int p=j/64,h=j%64;U v=U(a[p])|(U(a[p+1])<<64);v>>=h;if(h)v|=U(a[p+2])<<(128-h);return v;}
M mask(const Group&g,int S){int q=fd(S,g.w),r=mod(S,g.w),j=q-B+OFF;assert(j>=0&&j+256<8192);const auto&a=g.bits[r];return{get(a,j),get(a,j+128)};}
void prep(Group&g,R r){assert(g.w>0&&g.w<=5);for(int i=0;i<g.w;i++)g.bits[i].fill(0);for(auto c:g.r){int k=-dot(c,r),q=fd(k,g.w)+OFF,e=mod(k,g.w);assert(q>=0&&q<8192);g.bits[e][q/64]|=1ull<<(q%64);}}
void init(){map<array<int,3>,vector<R>> ms[3];ifstream in("repeat_norms.txt");assert(in);int count=0;while(in){V a;if(!(in>>a[0]))break;for(int i=1;i<7;i++)in>>a[i];assert(in);count++;int j=6;while(j>=4&&!a[j])j--;if(j<4){pre.push_back({a[0],a[1],a[2],a[3]});continue;}if(a[j]<0)for(int &x:a)x=-x;array<int,3> k{a[4],a[5],a[6]};ms[j-4][k].push_back({a[0],a[1],a[2],a[3]});}assert(count==3000);for(int j=0;j<3;j++){for(auto &[k,r]:ms[j])G[j].push_back({j>=1?k[0]:0,j>=2?k[1]:0,k[j],r,{}});sort(G[j].begin(),G[j].end(),[](const Group&a,const Group&b){return a.r.size()*b.w>b.r.size()*a.w;});}cerr<<"forms "<<pre.size()<<" groups "<<G[0].size()<<' '<<G[1].size()<<' '<<G[2].size()<<endl;}
int dist(int x,int a,int b){return max({0,a-x,x-b});}
// All x with dist(x,[a,b]) + dist(x,[c,d]) <= R.
pair<int,int> intersect_dist(int a,int b,int c,int d,int R){if(R<0||a-d>R||c-b>R)return{1,0};return {max({a-R,c-R,cd(a+c-R,2)}),min({b+R,d+R,fd(b+d+R,2)})};}
bool solve(R r){roots++;int s=accumulate(r.begin(),r.end(),0),base=0;R L,H;for(int j=0;j<4;j++){int t=s-2*r[j];L[j]=min(0,t);H[j]=max(0,t);base+=2*abs(r[j])+abs(t);}if(base>K)return false;int D=(K-base)/2; if(dist(s,accumulate(L.begin(),L.end(),0),accumulate(H.begin(),H.end(),0))>D)return false;for(auto c:pre)if(dot(c,r)==0)return false;eligible++;
 auto [l0,h0]=intersect_dist(L[0],H[0],s-H[1]-H[2]-H[3],s-L[1]-L[2]-L[3],D);M b0=interval(l0,min(h0,fd(s-2*r[0],2)));if(!b0)return false;for(auto &g:G[0]){prep(g,r);b0&=~mask(g,0);}if(!b0)return false;
 for(auto&g:G[1])prep(g,r);bool done=false;while(b0){int x=pop(b0);levels[0]++;int D1=D-dist(x,L[0],H[0]);auto [l1,h1]=intersect_dist(L[1],H[1],s-x-H[2]-H[3],s-x-L[2]-L[3],D1);M b1=interval(l1,h1);for(auto&g:G[1]){b1&=~mask(g,g.a*x);if(!b1)break;}if(!b1)continue;if(!done){for(auto&g:G[2])prep(g,r);done=true;}while(b1){int y=pop(b1);levels[1]++;int D2=D1-dist(y,L[1],H[1]);auto [l2,h2]=intersect_dist(L[2],H[2],s-x-y-H[3],s-x-y-L[3],D2); // b3 bound follows from total norm <=K, but enforce explicitly
 M b2=interval(max(l2,s-x-y-B),min(h2,s-x-y+B));for(auto&g:G[2]){b2&=~mask(g,g.a*x+g.b*y);if(!b2)break;}if(b2){int z=pop(b2);levels[2]++;R b{x,y,z,s-x-y-z};int l1=0;for(int j=0;j<4;j++)l1+=2*abs(r[j])+abs(b[j])+abs(s-2*r[j]-b[j]);assert(l1<=K);cout<<"WITNESS K="<<K<<" norm="<<l1<<" matrix";for(int j=0;j<2;j++)for(int a:r)cout<<' '<<a;for(int a:b)cout<<' '<<a;for(int j=0;j<4;j++)cout<<' '<<s-2*r[j]-b[j];cout<<endl;return true;}}}return false;}
int main(int argc,char**argv){assert(argc>=2);K=atoi(argv[1]);B=K/4;assert(B>=0&&B<=127);int i0=argc>2?atoi(argv[2]):-B,i1=argc>3?atoi(argv[3]):B+1;assert(i0>=-B&&i1<=B+1);init();for(int a=i0;a<i1;a++){for(int b=a;b<=B;b++)for(int c=b;c<=B;c++)for(int d=c;d<=B;d++){R r{a,b,c,d};if(r>R{-d,-c,-b,-a})continue;if(2*(abs(a)+abs(b)+abs(c)+abs(d))>K)continue;if(solve(r))return 0;}cout<<"END first="<<a<<" roots="<<roots<<" eligible="<<eligible<<" levels="<<levels[0]<<','<<levels[1]<<','<<levels[2]<<endl;}cout<<"DONE K="<<K<<" roots="<<roots<<" eligible="<<eligible<<" levels="<<levels[0]<<','<<levels[1]<<','<<levels[2]<<endl;}
