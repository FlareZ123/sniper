// Agent32: exact height-48 minimum for repeated rows/columns.
#include <array>
#include <algorithm>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <cassert>
#include <numeric>
#include <cstdint>
#include <cmath>
using namespace std;
using V=array<int,10>; using R=array<int,7>; using A=array<int,3>; using M=array<int,4>; using U=unsigned __int128;
constexpr int P=65537,D=10,CENTER=512,WORDS=16;
vector<V> ps; map<V,bool> normals; V basis[9]; int pivot[9],inv[P]; uint64_t nodes=0,leaves=0;
int mod(int64_t x){x%=P;return x<0?x+P:x;}
template<class T> int canonical(T& v){
 int g=0;for(int x:v)g=gcd(g,abs(x));assert(g);for(auto&x:v)x/=g;
 for(int x:v)if(x){if(x<0)for(auto&y:v)y=-y;break;}return g;
}
void census(int start,int rank,int prod){
 ++nodes;
 if(rank==9){++leaves;V w{};int mask=0;for(int i=0;i<9;i++)mask|=1<<pivot[i];int free=__builtin_ctz((~mask)&1023);w[free]=prod;
  for(int i=8;i>=0;i--){int64_t s=0;for(int j=0;j<D;j++)s+=int64_t(basis[i][j])*w[j];w[pivot[i]]=mod(-s);}
  for(auto&x:w){if(x>P/2)x-=P;assert(abs(x)<=512);}int g=canonical(w);normals[w]|=g==1;return;
 }
 for(int i=start;i<=int(ps.size())-(9-rank);i++){V x=ps[i];for(int k=0;k<rank;k++){int a=x[pivot[k]];if(a)for(int j=0;j<D;j++)x[j]=mod(x[j]-int64_t(a)*basis[k][j]);}
  int j=0;while(j<D&&!x[j])j++;if(j==D)continue;int val=x[j];pivot[rank]=j;for(int a=0;a<D;a++)basis[rank][a]=mod(int64_t(x[a])*inv[val]);census(i+1,rank+1,mod(int64_t(prod)*val));
 }
}
void setup(){
 for(int i=2;i*i<=P;i++)assert(P%i);inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int(int64_t(P/i)*inv[P%i]%P);
 array<int,4>p{0,1,2,3};do{V v{};for(int i=0;i<3;i++)if(p[i]<3)v[3*i+p[i]]=1;v[9]=1;ps.push_back(v);}while(next_permutation(p.begin(),p.end()));
 census(0,0,1);assert(nodes==1494234&&leaves==854144&&normals.size()==7813);for(auto&kv:normals)assert(kv.second);
 array<int,10>inds{0,1,2,3,4,6,8,9,12,18}; V bs[10];for(int i=0;i<10;i++)bs[i]=ps[inds[i]];int det=1;
 for(int j=0;j<10;j++){int k=j;while(k<10&&!bs[k][j])k++;assert(k<10);if(k!=j){swap(bs[k],bs[j]);det=mod(-det);}int a=bs[j][j];det=mod(int64_t(det)*a);for(int i=j+1;i<10;i++){int b=mod(int64_t(bs[i][j])*inv[a]);for(int l=j;l<10;l++)bs[i][l]=mod(bs[i][l]-int64_t(b)*bs[j][l]);}}
 // Hadamard <=1024, hence residue 1 certifies exact determinant 1.
 assert(det==1);
 V witness{46,46,-43,-44,-30,37,-44,-30,37,6};for(auto&kv:normals)assert(inner_product(kv.first.begin(),kv.first.end(),witness.begin(),0)!=0);
}
struct Form{M b;int g;};struct Group{A a;vector<Form>forms;int c;array<array<uint64_t,WORDS>,8>bits;};
vector<Group> groups;vector<M>midforms;vector<int> g0,g1,g2;int H;
uint64_t testedmid,validmid,tests0,tests1,checks;
int floordiv(int x,int y){assert(y>0);int q=x/y;return q-(x%y<0);}
int dot(M a,M b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2]+a[3]*b[3];}
int ctz(U x){assert(x);uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
U ones(int n){assert(n>=0&&n<128);return (U(1)<<n)-1;}
void prepare(Group& g,const M& m,int amin,int amax){
 for(int r=0;r<g.c;r++)g.bits[r].fill(0);
 for(auto f:g.forms){int t=-dot(f.b,m);if(t%f.g)continue;t/=f.g;if(t<amin||t>amax)continue;
  int q=floordiv(t,g.c),r=t-q*g.c,i=q+CENTER;assert(i>=0&&i<WORDS*64);g.bits[r][i>>6]|=uint64_t(1)<<(i&63);}
}
U window(const Group&g,int t,int lo){
 int q=floordiv(t,g.c),r=t-q*g.c,i=q+lo+CENTER;assert(i>=0&&i+128<WORDS*64);
 int j=i>>6,s=i&63;const auto&b=g.bits[r];U x=(U(b[j+1])<<64)|b[j];if(!s)return x;return (x>>s)|(U(b[j+2])<<(128-s));
}
bool checkmid(const M& m,int s){
 for(auto w:midforms)if(dot(w,m)==0)return false;
 int lo[4],hi[4];for(int i=0;i<4;i++){lo[i]=max(-H,s-2*m[i]-H);hi[i]=min(H,s-2*m[i]+H);if(lo[i]>hi[i])return false;}
 hi[0]=min(hi[0],floordiv(s-2*m[0],2));if(lo[0]>hi[0])return false;
 if(accumulate(lo,lo+4,0)>s||accumulate(hi,hi+4,0)<s)return false;validmid++;
 for(auto&g:groups){int amin=0,amax=0;for(int i=0;i<3;i++){amin+=g.a[i]*(g.a[i]>=0?lo[i]:hi[i]);amax+=g.a[i]*(g.a[i]>=0?hi[i]:lo[i]);}prepare(g,m,amin,amax);}
 int l0=max(lo[0],s-hi[1]-hi[2]-hi[3]),h0=min(hi[0],s-lo[1]-lo[2]-lo[3]);if(l0>h0)return false;U mask0=ones(h0-l0+1);
 for(int j:g0){mask0&=~window(groups[j],0,l0);if(!mask0)return false;}
 while(mask0){int x=l0+ctz(mask0);mask0&=mask0-1;tests0++;
  int l1=max(lo[1],s-x-hi[2]-hi[3]),h1=min(hi[1],s-x-lo[2]-lo[3]);if(2*x==s-2*m[0])h1=min(h1,floordiv(s-2*m[1],2));if(l1>h1)continue;
  U mask1=ones(h1-l1+1);for(int j:g1){auto&g=groups[j];mask1&=~window(g,g.a[0]*x,l1);if(!mask1)break;}
  while(mask1){int y=l1+ctz(mask1);mask1&=mask1-1;tests1++;
   int l2=max(lo[2],s-x-y-hi[3]),h2=min(hi[2],s-x-y-lo[3]);if(2*x==s-2*m[0]&&2*y==s-2*m[1])h2=min(h2,floordiv(s-2*m[2],2));if(l2>h2)continue;
   U mask2=ones(h2-l2+1);for(int j:g2){auto&g=groups[j];checks++;mask2&=~window(g,g.a[0]*x+g.a[1]*y,l2);if(!mask2)break;}
   if(mask2){int z=l2+ctz(mask2),w=s-x-y-z;M top{x,y,z,w};V v{x,y,z,m[0],m[1],m[2],m[0],m[1],m[2],s};
    for(auto&kv:normals)assert(inner_product(kv.first.begin(),kv.first.end(),v.begin(),0)!=0);
    cout<<"FOUND H="<<H<<" s="<<s<<"\n";for(int t:top)cout<<t<<" ";cout<<"\n";for(int j=0;j<2;j++){for(int t:m)cout<<t<<" ";cout<<"\n";}for(int i=0;i<4;i++)cout<<s-2*m[i]-top[i]<<" ";cout<<"\n";return true;}
  }
 }
 return false;
}
void makegroups(){
 set<R> restricted;
 for(auto&kv:normals){const V&w=kv.first;R q{};for(int i=0;i<3;i++){q[i]=w[3+i]+w[6+i]+w[9];q[4+i]=w[i];}q[3]=w[9];canonical(q);restricted.insert(q);}
 assert(restricted.size()==3000);
 for(int i=0;i<4;i++){R q{};q[i]=1;assert(restricted.count(q));for(int j=i+1;j<4;j++){R r=q;r[j]=-1;assert(restricted.count(r));}}
 map<A,vector<Form>>gmap;
 for(R w:restricted){M b{w[0],w[1],w[2],w[3]};A a{w[4],w[5],w[6]};int g=0;for(int x:a)g=gcd(g,abs(x));if(!g){midforms.push_back(b);continue;}
  int last=2;while(!a[last])last--;if(a[last]<0){for(auto&x:a)x=-x;for(auto&x:b)x=-x;}for(auto&x:a)x/=g;gmap[a].push_back({b,g});}
 for(auto&kv:gmap){const A&a=kv.first;int j=groups.size(),k=2;while(!a[k])k--;Group g{};g.a=a;g.forms=kv.second;g.c=a[k];assert(g.c>0&&g.c<=8);groups.push_back(g);(k==0?g0:k==1?g1:g2).push_back(j);}
 auto sortg=[&](vector<int>&v){stable_sort(v.begin(),v.end(),[&](int i,int j){auto&a=groups[i];auto&b=groups[j];return a.forms.size()*b.c>b.forms.size()*a.c;});};sortg(g0);sortg(g1);sortg(g2);
 assert(groups.size()==61&&midforms.size()==25&&g0.size()==1&&g1.size()==9&&g2.size()==51);
}
bool run(int h){
 H=h;assert(2*H+1<128);testedmid=validmid=tests0=tests1=checks=0;
 bool found=false;for(int a=-H;a<=H&&!found;a++){if(a==0)continue;for(int b=a+1;b<=H&&!found;b++){if(b==0)continue;for(int c=b+1;c<=H&&!found;c++){if(c==0)continue;for(int d=max(c+1,-a-b-c);d<=H;d++){if(d==0)continue;M m{a,b,c,d};int s=a+b+c+d;
  if(s==0&&m>M{-d,-c,-b,-a})continue;testedmid++;if(checkmid(m,s)){found=true;break;}
 }}}}
 cout<<"H="<<H<<" found="<<found<<" testedmid="<<testedmid<<" validmid="<<validmid<<" tests0="<<tests0<<" tests1="<<tests1<<" checks="<<checks<<"\n";
 if(H==47){assert(testedmid==1525291&&validmid==864881&&tests0==3269485&&tests1==1772014);}
 return found;
}
int main(){setup();makegroups();assert(!run(47));assert(run(48));}
