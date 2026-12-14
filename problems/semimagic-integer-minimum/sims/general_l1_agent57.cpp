#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;using R=array<int,4>;using N=array<int,10>;using A3=array<int,3>;using ll=long long;
struct M{U a=0,b=0;explicit operator bool()const{return a||b;}};
M operator&(M x,M y){return{x.a&y.a,x.b&y.b};}M operator~(M x){return{~x.a,~x.b};}M&operator&=(M&x,M y){return x=x&y;}
int B,K;ll rcount=0,roots=0,eligible=0,levels[3]={};
int fd(int a,int b){int q=a/b,r=a%b;return q-(r<0);}int cd(int a,int b){return -fd(-a,b);}int mod(int a,int b){int x=a%b;return x<0?x+b:x;}
U low128(int n){return n<=0?0:n>=128?~U(0):(U(1)<<n)-1;}M low(int n){return{low128(n),low128(n-128)};}
M interval(int l,int h){l=max(l,-B);h=min(h,B);return l>h?M{}:low(h+B+1)&~low(l+B);}
int pop(M&m){U &a=m.a?m.a:m.b;int p=(uint64_t)a?__builtin_ctzll((uint64_t)a):64+__builtin_ctzll((uint64_t)(a>>64));if(!m.a)p+=128;a&=a-1;return p-B;}
constexpr int OFF=2048,W=64;
struct Group{A3 d;int w;vector<N> n;array<array<uint64_t,W>,5> bits;};
vector<Group> G[6];
vector<N> pre;
U get(const array<uint64_t,W>&a,int j){int p=j/64,h=j%64;U v=U(a[p])|(U(a[p+1])<<64);v>>=h;if(h)v|=U(a[p+2])<<(128-h);return v;}
M mask(const Group&g,int S){int q=fd(S,g.w),r=mod(S,g.w),j=q-B+OFF;assert(j>=0&&j+256<64*W);auto&a=g.bits[r];return{get(a,j),get(a,j+128)};}
int rdot(const N&n,const R&r,int s){return n[0]*r[0]+n[1]*r[1]+n[2]*r[2]+n[9]*s;}
int udot(const N&n,const R&u){return n[3]*u[0]+n[4]*u[1]+n[5]*u[2];}
int dot3(A3 d,const R&u){return d[0]*u[0]+d[1]*u[1]+d[2]*u[2];}
void prep(Group&g,const R&r,int s,const R* u=nullptr){assert(g.w>0&&g.w<=5);for(int i=0;i<g.w;i++)g.bits[i].fill(0);for(auto&n:g.n){int k=-rdot(n,r,s)-(u?udot(n,*u):0),q=fd(k,g.w)+OFF,e=mod(k,g.w);assert(q>=0&&q<64*W);g.bits[e][q/64]|=1ull<<(q%64);}}
void init(){map<array<int,4>,vector<N>> ms[6];ifstream in("norms.txt");assert(in);int count=0;while(in){N n;if(!(in>>n[0]))break;for(int i=1;i<10;i++)in>>n[i];assert(in);count++;int j=8;while(j>=3&&!n[j])j--;if(j<3){pre.push_back(n);continue;}if(n[j]<0)for(int &x:n)x=-x;array<int,4> k{};if(j<=5){for(int i=3;i<j;i++)k[i-3]=n[i];}else if(j==6){for(int i=3;i<=5;i++)k[i-3]=n[i];}else{for(int i=6;i<j;i++)k[i-6]=n[i];}k[3]=n[j];ms[j-3][k].push_back(n);}assert(count==7813);for(int j=0;j<6;j++){for(auto &[k,n]:ms[j])G[j].push_back({{k[0],k[1],k[2]},k[3],n,{}});sort(G[j].begin(),G[j].end(),[](const Group&a,const Group&b){return a.n.size()*b.w>b.n.size()*a.w;});cerr<<"G"<<j<<" "<<G[j].size()<<"\n";}cerr<<"pre "<<pre.size()<<endl;}
int dist(int x,int a,int b){return max({0,a-x,x-b});}
pair<int,int> idist(int a,int b,int c,int d,int R){if(R<0||a-d>R||c-b>R)return{1,0};return {max({a-R,c-R,cd(a+c-R,2)}),min({b+R,d+R,fd(b+d+R,2)})};}
int norm(const R&r){return abs(r[0])+abs(r[1])+abs(r[2])+abs(r[3]);}
M forbid0(M m,int l,int h,int d){if(d<=0)return m;return m&~interval(l-d+1,h+d-1);}
bool solve(const R&r,const R&u,int p,int q,int s){roots++;
 // Known exact two-match exclusion at K<=290. Also remove column ties in the first two rows.
 int matches=0;for(int j=0;j<4;j++)matches+=(r[j]==u[j]);if(matches>=2)return false;for(int j=1;j<4;j++)if(r[j]==r[j-1]&&u[j]<=u[j-1])return false;
 R L,H,md,t;int base=p+q,minD=0;for(int j=0;j<4;j++){t[j]=s-r[j]-u[j];L[j]=min(0,t[j]);H[j]=max(0,t[j]);int z=abs(r[j])+abs(u[j])+abs(t[j]);base+=abs(t[j]);md[j]=max(0,cd(p-z,2));minD+=md[j];}if(base>K)return false;int D=(K-base)/2;if(D<minD)return false;if(dist(s,accumulate(L.begin(),L.end(),0),accumulate(H.begin(),H.end(),0))>D)return false;eligible++;
 auto[l0,h0]=idist(L[0],H[0],s-H[1]-H[2]-H[3],s-L[1]-L[2]-L[3],D);M b0=forbid0(interval(l0,min(h0,fd(t[0],2))),L[0],H[0],md[0]);if(!b0)return false;for(auto&g:G[3]){b0&=~mask(g,dot3(g.d,u));if(!b0)return false;}
 for(auto&g:G[4])prep(g,r,s,&u);bool done=false;while(b0){int x=pop(b0);levels[0]++;int D1=D-dist(x,L[0],H[0]);if(D1<md[1]+md[2]+md[3])continue;auto[l1,h1]=idist(L[1],H[1],s-x-H[2]-H[3],s-x-L[2]-L[3],D1);M b1=forbid0(interval(l1,h1),L[1],H[1],md[1]);for(auto&g:G[4]){b1&=~mask(g,g.d[0]*x);if(!b1)break;}if(!b1)continue;if(!done){for(auto&g:G[5])prep(g,r,s,&u);done=true;}while(b1){int y=pop(b1);levels[1]++;int D2=D1-dist(y,L[1],H[1]);if(D2<md[2]+md[3])continue;auto[l2,h2]=idist(L[2],H[2],s-x-y-H[3],s-x-y-L[3],D2);M b2=forbid0(interval(max(l2,s-x-y-B),min(h2,s-x-y+B)),L[2],H[2],md[2]);b2=forbid0(b2,s-x-y-H[3],s-x-y-L[3],md[3]);for(auto&g:G[5]){b2&=~mask(g,g.d[0]*x+g.d[1]*y);if(!b2)break;}while(b2){int z=pop(b2);R b{x,y,z,s-x-y-z},c;for(int j=0;j<4;j++)c[j]=t[j]-b[j];if(norm(b)<q||norm(c)<q)continue;int l1=p+q+norm(b)+norm(c);assert(l1<=K);levels[2]++;cout<<"WITNESS K="<<K<<" norm="<<l1<<" matrix";for(int a:r)cout<<' '<<a;for(int a:u)cout<<' '<<a;for(int a:b)cout<<' '<<a;for(int a:c)cout<<' '<<a;cout<<endl;return true;}}}return false;}
bool row(const R&r,int p){rcount++;int s=accumulate(r.begin(),r.end(),0);int Q=(K-p)/3;
 for(auto&n:pre)if(!rdot(n,r,s))return false;
 for(int j=0;j<4;j++)for(auto&g:G[j])prep(g,r,s);
 M m0=interval(cd(s-Q,2),fd(s+Q,2));
 for(auto&g:G[0]){m0&=~mask(g,0);if(!m0)return false;}
 while(m0){int a=pop(m0);int R1=Q-abs(a),T1=s-a;if(abs(T1)>R1)continue;M m1=interval(cd(T1-R1,2),fd(T1+R1,2));if(r[0]==r[1])m1&=interval(a+1,B);for(auto&g:G[1]){m1&=~mask(g,g.d[0]*a);if(!m1)break;}while(m1){int b=pop(m1);int R2=R1-abs(b),T2=T1-b;if(abs(T2)>R2)continue;M m2=interval(max(cd(T2-R2,2),T2-B),min(fd(T2+R2,2),T2+B));if(r[1]==r[2])m2&=interval(b+1,B);if(r[2]==r[3])m2&=interval(-B,fd(T2-1,2));for(auto&g:G[2]){m2&=~mask(g,g.d[0]*a+g.d[1]*b);if(!m2)break;}while(m2){int c=pop(m2);R u{a,b,c,T2-c};int q=norm(u);if(q<p||q>Q)continue;if(solve(r,u,p,q,s))return true;}}}return false;}
int main(int argc,char**argv){assert(argc>=4);K=atoi(argv[1]);B=K/4;int p0=atoi(argv[2]),p1=atoi(argv[3]);assert(K<=290&&p0>=0&&p1<=B+1);init();for(int p=p0;p<p1;p++){for(int a=-p;a<=p;a++){if(!a)continue;for(int b=a;b<=p-abs(a);b++){if(!b||abs(a)+abs(b)>p)continue;for(int c=b;c<=p-abs(a)-abs(b);c++){if(!c||abs(a)+abs(b)+abs(c)>p)continue;int e=p-abs(a)-abs(b)-abs(c);if(!e)continue;for(int d:{-e,e}){if(d<c)continue;R r{a,b,c,d};int s=accumulate(r.begin(),r.end(),0);if(s<0)continue;if(s==0&&r>R{-d,-c,-b,-a})continue;if(row(r,p))return 0;}}}}cout<<"END p="<<p<<" rows="<<rcount<<" roots="<<roots<<" eligible="<<eligible<<" levels="<<levels[0]<<','<<levels[1]<<','<<levels[2]<<endl;}cout<<"DONE K="<<K<<" p="<<p0<<':'<<p1<<" rows="<<rcount<<" roots="<<roots<<" eligible="<<eligible<<" levels="<<levels[0]<<','<<levels[1]<<','<<levels[2]<<endl;}
