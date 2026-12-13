#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;using R=array<int,4>;using C=array<int,5>;using V=array<int,8>;using ll=long long;
struct Group{int a,b,w;vector<C> r;array<array<uint64_t,128>,5> bits;};
vector<C> pre;vector<Group> G[3];int B;R d;ll roots=0,eligible=0,levels[3]={};
int dot(C a,R b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2]+a[3]*b[3]+a[4];}
int fd(int a,int b){int q=a/b,r=a%b;return q-(r<0);}
int mod(int a,int b){int x=a%b;return x<0?x+b:x;}
constexpr int OFF=4096;
U low(int n){return n<=0?0:n>=128?~U(0):(U(1)<<n)-1;}
U interval(int l,int h){l=max(l,-B);h=min(h,B);return l>h?0:low(h+B+1)&~low(l+B);}
int pop(U& m){int p=(uint64_t)m?__builtin_ctzll((uint64_t)m):64+__builtin_ctzll((uint64_t)(m>>64));m&=m-1;return p-B;}
U mask(const Group&g,int S){int q=fd(S,g.w),r=mod(S,g.w),j=q-B+OFF;assert(j>=0&&j+128<8192);const auto& a=g.bits[r];int p=j/64,h=j%64;U v=U(a[p])|(U(a[p+1])<<64);v>>=h;if(h)v|=U(a[p+2])<<(128-h);return v;}
void prep(Group&g,R r){assert(g.w>0&&g.w<=5);for(int i=0;i<g.w;i++)g.bits[i].fill(0);for(auto c:g.r){int k=-dot(c,r),q=fd(k,g.w)+OFF,e=mod(k,g.w);assert(q>=0&&q<8192);g.bits[e][q/64]|=1ull<<(q%64);}}
void init(){map<array<int,3>,vector<C>> ms[3];ifstream in("lattice.txt");assert(in);set<V> forms;int count=0;while(in){array<int,10> n;if(!(in>>n[0]))break;for(int i=1;i<10;i++)in>>n[i];int tmp;for(int j=0;j<10;j++)in>>tmp;assert(in);count++;V a{n[0]+n[3]+n[9],n[1]+n[4]+n[9],n[2]+n[5]+n[9],n[9],n[6],n[7],n[8],n[3]*d[0]+n[4]*d[1]+n[5]*d[2]};int g=0;for(int x:a)g=gcd(g,x);assert(g);for(int &x:a)x/=g;for(int x:a)if(x){if(x<0)for(int &y:a)y=-y;break;}forms.insert(a);}assert(count==7813);
for(V a:forms){int j=6;while(j>=4&&!a[j])j--;if(j<4){pre.push_back({a[0],a[1],a[2],a[3],a[7]});continue;}if(a[j]<0)for(int &x:a)x=-x;array<int,3> k{a[4],a[5],a[6]};ms[j-4][k].push_back({a[0],a[1],a[2],a[3],a[7]});}for(int j=0;j<3;j++){for(auto &[k,r]:ms[j])G[j].push_back({j>=1?k[0]:0,j>=2?k[1]:0,k[j],r,{}});sort(G[j].begin(),G[j].end(),[](const Group&a,const Group&b){return a.r.size()*b.w>b.r.size()*a.w;});}cerr<<"forms "<<forms.size()<<" pre "<<pre.size()<<" groups "<<G[0].size()<<' '<<G[1].size()<<' '<<G[2].size()<<endl;}
bool solve(R r){roots++;for(auto c:pre)if(dot(c,r)==0)return false;int s=r[0]+r[1]+r[2]+r[3];R L,H;for(int j=0;j<4;j++){L[j]=max(-B,s-2*r[j]-d[j]-B);H[j]=min(B,s-2*r[j]-d[j]+B);if(L[j]>H[j])return false;}H[0]=min(H[0],fd(s-2*r[0]-d[0],2));if(L[0]>H[0]||accumulate(L.begin(),L.end(),0)>s||accumulate(H.begin(),H.end(),0)<s)return false;eligible++;
 int lo=max(L[0],s-H[1]-H[2]-H[3]),hi=min(H[0],s-L[1]-L[2]-L[3]);U b0=interval(lo,hi);if(!b0)return false;for(auto &g:G[0]){prep(g,r);b0&=~mask(g,0);}if(!b0)return false;
 for(auto&g:G[1])prep(g,r);bool done=false;while(b0){int x=pop(b0);levels[0]++;U b1=interval(max(L[1],s-x-H[2]-H[3]),min(H[1],s-x-L[2]-L[3]));for(auto&g:G[1]){b1&=~mask(g,g.a*x);if(!b1)break;}if(!b1)continue;if(!done){for(auto&g:G[2])prep(g,r);done=true;}while(b1){int y=pop(b1);levels[1]++;U b2=interval(max(L[2],s-x-y-H[3]),min(H[2],s-x-y-L[3]));for(auto&g:G[2]){b2&=~mask(g,g.a*x+g.b*y);if(!b2)break;}if(b2){int z=pop(b2);levels[2]++;cout<<"WITNESS B="<<B<<" matrix";for(int j=0;j<4;j++)cout<<' '<<r[j];for(int j=0;j<4;j++)cout<<' '<<r[j]+d[j];R b{x,y,z,s-x-y-z};for(int a:b)cout<<' '<<a;for(int j=0;j<4;j++)cout<<' '<<s-2*r[j]-d[j]-b[j];cout<<endl;return true;}}}return false;}
int main(int argc,char**argv){assert(argc>=3);B=atoi(argv[1]);int k=atoi(argv[2]);assert(B>=0&&B<=63&&k>0&&k<=2*B);d={k,0,0,-k};int i0=argc>3?atoi(argv[3]):-B,i1=argc>4?atoi(argv[4]):B-k+1;assert(i0>=-B&&i1<=B-k+1);init();for(int a=i0;a<i1;a++){for(int e=-B+k;e<=B;e++){// swap rows0,1 and cols0,3, which preserves d
 if(a>e-k)continue;
 for(int b=-B;b<=B;b++)for(int c=b;c<=B;c++){R r{a,b,c,e}; // swap cols1,2; negate + swap rows0,1
 R q{-a-k,-c,-b,-e+k}; if(q[0]>q[3]-k)swap(q[0],q[3]),q[0]-=k,q[3]+=k;
 if(r>q)continue;
 if(solve(r))return 0;}}cout<<"END first="<<a<<" roots="<<roots<<" eligible="<<eligible<<" levels="<<levels[0]<<','<<levels[1]<<','<<levels[2]<<endl;}cout<<"DONE B="<<B<<" d="<<k<<" roots="<<roots<<" eligible="<<eligible<<" levels="<<levels[0]<<','<<levels[1]<<','<<levels[2]<<endl;}
