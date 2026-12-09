// Exact shift-normalized closest-pair census for signed integer 4x4 semimagic squares.
// C++17, assertions enabled. All arithmetic except timing is integral.
#include "semimagic_normal_census_agent47.hpp"
using R=array<int,4>; using A=array<int,3>; using U=unsigned __int128;
constexpr int CENTER=512,WORDS=16;
int H,distD; R delta;
uint64_t shapes,shapeOK,shifts,validmid,xcount,xycount,checks;
int floordiv(int a,int b){assert(b>0);return a/b-(a%b<0);}int ceildiv(int a,int b){return -floordiv(-a,b);}
int ctz(U x){assert(x);uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
U ones(int n){assert(n>=0&&n<128);return (U(1)<<n)-1;}
U mask(int l,int h){return l>h?U(0):ones(h-l+1)<<(l+H);}
int dot4(const R& a,const R& b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2]+a[3]*b[3];}
int dot3(const A&a,const R&m){return a[0]*m[1]+a[1]*m[2]+a[2]*m[3];}
int height(M m){int h=0;for(int x:m)h=max(h,abs(x));return h;}
template<class T>int prim(T& v){int g=0;for(int x:v)g=gcd(g,abs(x));if(!g)return 0;for(int x:v)if(x){if(x<0)g=-g;break;}for(int&x:v)x/=g;return g;}
struct Form{R b;int g,offset;};
struct Table{R b;int shift;vector<U> v;uint64_t score;};
struct MTable{A b;int shift;vector<U> v;uint64_t score;};
struct Group{A a;vector<Form> forms;int c;array<array<uint64_t,WORDS>,8> bits;};
struct Order{R d;vector<Group> groups;vector<int> g0,g1,g2;vector<Table> fast0;bool built=false;};
array<Order,4> order;
vector<MTable> midtab;
// Each original normal transforms into b*m + a*t + offset.
array<int,8> restrictform(V w,R d){array<int,8> q{};for(int i=0;i<3;i++){q[i]=w[3+i]+w[6+i]+w[9];q[4+i]=w[i];q[7]+=w[6+i]*d[i];}q[3]=w[9];return q;}
// Returns false if a normal vanishes on the whole affine delta family.
bool buildmid(){
 midtab.clear();set<array<int,5>> forms;
 for(V w:ns){if(w[0]||w[1]||w[2])continue;auto q=restrictform(w,delta);array<int,5> f{q[0],q[1],q[2],q[3],q[7]};if(!prim(f))return false;forms.insert(f);}
 struct F{int mult,slope,off;};map<A,vector<F>> mp;
 for(auto f:forms){A b{f[1],f[2],f[3]};int mul=prim(b);mp[b].push_back({mul,f[0]+f[1]+f[2]+f[3],f[4]});}
 for(auto &[b,fs]:mp){int span=0;for(int z:b)span+=abs(z)*2*H;MTable t{b,span,vector<U>(2*span+1),0};for(int p=-span;p<=span;p++){U v=0;for(auto f:fs){int val=f.mult*p+f.off;if(!f.slope){if(!val){v=ones(2*H+1);break;}continue;}if(val%f.slope)continue;int k=-val/f.slope;if(k>=-H&&k<=H)v|=U(1)<<(k+H);}t.v[p+span]=v;t.score+=__builtin_popcountll(uint64_t(v))+__builtin_popcountll(uint64_t(v>>64));}t.score=t.score*100000/t.v.size();midtab.push_back(move(t));}
 sort(midtab.begin(),midtab.end(),[](auto&a,auto&b){return a.score>b.score;});return true;
}
void buildorder(int j){auto&o=order[j];if(o.built)return;o.built=true;o.d=delta;swap(o.d[0],o.d[j]);
 set<array<int,8>> restricted;for(auto w:ns){auto q=restrictform(w,o.d);assert(prim(q));restricted.insert(q);}
 map<A,vector<Form>> gmap;
 for(auto w:restricted){R b{w[0],w[1],w[2],w[3]};A a{w[4],w[5],w[6]};int g=0;for(int x:a)g=gcd(g,abs(x));int off=w[7];if(!g)continue;int last=2;while(!a[last])last--;if(a[last]<0){for(auto& x:a)x=-x;for(auto& x:b)x=-x;off=-off;}for(auto& x:a)x/=g;gmap[a].push_back({b,g,off});}
 for(auto&[a,f]:gmap){int k=o.groups.size(),last=2;while(!a[last])last--;Group g{};g.a=a;g.forms=f;g.c=a[last];assert(g.c>0&&g.c<=8);o.groups.push_back(move(g));(last==0?o.g0:last==1?o.g1:o.g2).push_back(k);}
 auto sortg=[&](vector<int>&v){stable_sort(v.begin(),v.end(),[&](int i,int j){auto&a=o.groups[i];auto&b=o.groups[j];return a.forms.size()*b.c>b.forms.size()*a.c;});};sortg(o.g0);sortg(o.g1);sortg(o.g2);
 assert(o.groups.size()==61&&o.g0.size()==1&&o.g1.size()==9&&o.g2.size()==51);
 map<R,vector<Form>> fs;for(auto f:o.groups[o.g0[0]].forms){int d=prim(f.b);R b=f.b;f.b={d,0,0,0};fs[b].push_back(f);}
 for(auto &[b,forms]:fs){int w=0;for(int x:b)w+=abs(x)*H;Table f{b,w,vector<U>(2*w+1),0};for(int t=-w;t<=w;t++)for(auto z:forms){int q=-t*z.b[0]-z.offset;if(q%z.g)continue;q/=z.g;if(q>=-H&&q<=H)f.v[t+w]|=U(1)<<(q+H);}for(U v:f.v)f.score+=__builtin_popcountll(uint64_t(v))+__builtin_popcountll(uint64_t(v>>64));f.score=f.score*100000/f.v.size();o.fast0.push_back(move(f));}
 sort(o.fast0.begin(),o.fast0.end(),[](auto&a,auto&b){return a.score>b.score;});
}
void prepare(Group& g,const R& m,int amin,int amax){
 for(int r=0;r<g.c;r++)g.bits[r].fill(0);
 for(auto f:g.forms){int t=-dot4(f.b,m)-f.offset;if(t%f.g)continue;t/=f.g;if(t<amin||t>amax)continue;
  int q=floordiv(t,g.c),r=t-q*g.c,i=q+CENTER;assert(i>=0&&i<WORDS*64);g.bits[r][i>>6]|=uint64_t(1)<<(i&63);}
}
U window(const Group&g,int t,int lo){
 int q=floordiv(t,g.c),r=t-q*g.c,i=q+lo+CENTER;assert(i>=0&&i+128<WORDS*64);
 int j=i>>6,s=i&63;const auto&b=g.bits[r];U x=(U(b[j+1])<<64)|b[j];if(!s)return x;return (x>>s)|(U(b[j+2])<<(128-s));
}
// A true closest-pair witness is never pruned by these interval upper bounds.
bool closestPossible(const R&m,const R&b,const R&lo,const R&hi){
 int mx[5]={};for(int i=0;i<4;i++){int n=m[i]+delta[i];mx[0]=max(mx[0],max(abs(lo[i]-m[i]),abs(hi[i]-m[i])));mx[1]=max(mx[1],max(abs(lo[i]-n),abs(hi[i]-n)));mx[2]=max(mx[2],max(abs(b[i]-hi[i]-m[i]),abs(b[i]-lo[i]-m[i])));mx[3]=max(mx[3],max(abs(b[i]-hi[i]-n),abs(b[i]-lo[i]-n)));mx[4]=max(mx[4],max(abs(2*lo[i]-b[i]),abs(2*hi[i]-b[i])));}
 for(int x:mx)if(x<distD)return false;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){int t=max(abs(m[i]-m[j]),abs(m[i]+delta[i]-m[j]-delta[j]));if(t>=distD)continue;t=max(t,max(abs(lo[i]-hi[j]),abs(hi[i]-lo[j])));t=max(t,max(abs(b[i]-hi[i]-b[j]+lo[j]),abs(b[i]-lo[i]-b[j]+hi[j])));if(t<distD)return false;}
 return true;
}
bool checkmid(R m){
 int s=accumulate(m.begin(),m.end(),0);R b,lo,hi;for(int i=0;i<4;i++){b[i]=s-2*m[i]-delta[i];lo[i]=max(-H,b[i]-H);hi[i]=min(H,b[i]+H);if(lo[i]>hi[i])return false;}
 int slo=accumulate(lo.begin(),lo.end(),0),shi=accumulate(hi.begin(),hi.end(),0);if(slo>s||shi<s)return false;
 // tighten all coordinate intervals using the common row sum
 for(int i=0;i<4;i++){int L=max(lo[i],s-shi+hi[i]),U=min(hi[i],s-slo+lo[i]);lo[i]=L;hi[i]=U;assert(L<=U);}
 if(!closestPossible(m,b,lo,hi))return false;
 int j=0;for(int i=1;i<4;i++)if(hi[i]-lo[i]<hi[j]-lo[j])j=i;
 buildorder(j);auto&o=order[j];swap(m[0],m[j]);swap(b[0],b[j]);swap(lo[0],lo[j]);swap(hi[0],hi[j]);
 // Canonical orientation of the two outer rows in this column order.
 hi[0]=min(hi[0],floordiv(b[0],2));if(lo[0]>hi[0])return false;
 validmid++;
 int l0=max(lo[0],s-hi[1]-hi[2]-hi[3]),h0=min(hi[0],s-lo[1]-lo[2]-lo[3]);if(l0>h0)return false;
 U mask0=mask(l0,h0);for(auto&f:o.fast0){mask0&=~f.v[dot4(f.b,m)+f.shift];if(!mask0)return false;}
 uint64_t prepared=0;auto prep=[&](int j){if(prepared>>j&1)return;prepared|=1ull<<j;auto&g=o.groups[j];int amin=0,amax=0;for(int i=0;i<3;i++){amin+=g.a[i]*(g.a[i]>=0?lo[i]:hi[i]);amax+=g.a[i]*(g.a[i]>=0?hi[i]:lo[i]);}prepare(g,m,amin,amax);};
 while(mask0){int x=ctz(mask0)-H;mask0&=mask0-1;xcount++;
  int l1=max(lo[1],s-x-hi[2]-hi[3]),h1=min(hi[1],s-x-lo[2]-lo[3]);if(2*x==b[0])h1=min(h1,floordiv(b[1],2));if(l1>h1)continue;
  U mask1=ones(h1-l1+1);for(int gidx:o.g1){prep(gidx);auto&g=o.groups[gidx];mask1&=~window(g,g.a[0]*x,l1);if(!mask1)break;}
  while(mask1){int y=l1+ctz(mask1);mask1&=mask1-1;xycount++;
   int l2=max(lo[2],s-x-y-hi[3]),h2=min(hi[2],s-x-y-lo[3]);if(2*x==b[0]&&2*y==b[1])h2=min(h2,floordiv(b[2],2));if(l2>h2)continue;
   U mask2=ones(h2-l2+1);for(int gidx:o.g2){prep(gidx);auto&g=o.groups[gidx];checks++;mask2&=~window(g,g.a[0]*x+g.a[1]*y,l2);if(!mask2)break;}
   if(mask2){int z=l2+ctz(mask2);V v{x,y,z,m[0],m[1],m[2],m[0]+o.d[0],m[1]+o.d[1],m[2]+o.d[2],s};for(V w:ns)assert(dot(w,v)!=0);M mm=unpack(v);assert(height(mm)<=H);cout<<"WITNESS H="<<height(mm)<<" sum="<<s<<"\n";for(int i=0;i<4;i++){for(int k=0;k<4;k++)cout<<mm[4*i+k]<<" ";cout<<"\n";}cout<<flush;return true;}
  }
 }
 return false;
}
R canon(R x){for(int i=0;i<4;){int j=i+1;while(j<4&&delta[j]==delta[i])j++;sort(x.begin()+i,x.begin()+j);i=j;}int a=x[0];for(int&i:x)i-=a;return x;}
bool symmetric;
bool canonicalShape(const R&m){R n;for(int i=0;i<4;i++)n[i]=-m[i]-delta[i];if(canon(n)<m)return false;if(symmetric){R t;for(int i=0;i<4;i++)t[i]=m[3-i]+delta[3-i];if(canon(t)<m)return false;for(int i=0;i<4;i++)t[i]=-m[3-i];if(canon(t)<m)return false;}return true;}
bool checkshape(R m,int mn,int mx){if(!canonicalShape(m))return false;shapes++;U k=mask(-H-mn,H-mx);for(auto&t:midtab){k&=~t.v[dot3(t.b,m)+t.shift];if(!k)return false;}shapeOK++;
 while(k){int d=ctz(k)-H;k&=k-1;shifts++;R v=m;for(int&i:v)i+=d;if(checkmid(v))return true;}return false;
}
bool bad(int i,int j,int a,int b){return a==b+delta[j]||b==a+delta[i];}
R m{};
bool shapeDFS(int i,int mn,int mx){if(i==4)return checkshape(m,mn,mx);int lo=max(mx-2*H,mx-2*H-delta[i]),hi=min(mn+2*H,mn+2*H-delta[i]);if(delta[i]==delta[i-1])lo=max(lo,m[i-1]);for(int x=lo;x<=hi;x++){bool valid=true;for(int j=0;j<i;j++)if(bad(j,i,m[j],x)){valid=false;break;}if(!valid)continue;m[i]=x;int l=min(mn,min(x,x+delta[i])),h=max(mx,max(x,x+delta[i]));if(shapeDFS(i+1,l,h))return true;}return false;}
bool run(R d){delta=d;distD=max(-d[0],d[3]);for(auto&o:order)o=Order{};shapes=shapeOK=shifts=validmid=xcount=xycount=checks=0;
 bool b=buildmid();bool found=false;if(b){symmetric=true;for(int i=0;i<4;i++)symmetric&=(delta[i]==-delta[3-i]);m[0]=0;found=shapeDFS(1,min(0,delta[0]),max(0,delta[0]));}
 cout<<"delta=";for(int t:d)cout<<t<<",";cout<<" H="<<H<<" ident="<<!b<<" shapes="<<shapes<<" shapeOK="<<shapeOK<<" shifts="<<shifts<<" validmid="<<validmid<<" x="<<xcount<<" xy="<<xycount<<" checks="<<checks<<" found="<<found<<"\n"<<flush;return found;
}
int main(int argc,char**argv){init();assert(argc>=3);H=atoi(argv[1]);assert(H>=1&&H<=47);int D0=atoi(argv[2]);assert(D0>=0&&D0<=2*H);int first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):100000;vector<R> ds;for(int a=-D0;a<=0;a++)for(int b=a;b<=D0;b++)for(int c=b;c<=D0;c++){int d=-a-b-c;if(d<c||d>D0)continue;R r{a,b,c,d},rev{-d,-c,-b,-a};if(r>rev||max(-a,d)!=D0)continue;ds.push_back(r);}cout<<"delta count="<<ds.size()<<"\n"<<flush;for(int i=first;i<min(last,int(ds.size()));i++){cout<<"index="<<i<<"\n"<<flush;if(run(ds[i]))return 2;}return 0;}
