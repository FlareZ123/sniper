// Exact affine pair exclusion for signed 4x4 semimagic squares. C++17; assertions enabled.
#include <bits/stdc++.h>
using namespace std;
using V=array<int,10>; using M=array<int,16>; constexpr int P=65537,D=10;
vector<V>ps,ns;set<V>normals,saturated;V basis[9];int pivot[9],inv[P];long long nodes=0,leaves=0;
int mod(int64_t x){x%=P;return x<0?x+P:x;}
void dfs(int start,int rank,int prod){++nodes;if(rank==9){++leaves;V w{};int mask=0;for(int i=0;i<9;++i)mask|=1<<pivot[i];int f=__builtin_ctz((~mask)&1023);w[f]=prod;for(int i=8;i>=0;--i){int64_t s=0;for(int j=0;j<D;++j)s+=int64_t(basis[i][j])*w[j];w[pivot[i]]=mod(-s);}int g=0;for(auto& x:w){if(x>P/2)x-=P;g=gcd(g,abs(x));assert(abs(x)<=512);}for(auto& x:w)x/=g;for(int x:w)if(x){if(x<0)for(auto&y:w)y=-y;break;}normals.insert(w);if(g==1)saturated.insert(w);return;}
for(int i=start;i<=int(ps.size())-(9-rank);++i){V x=ps[i];for(int k=0;k<rank;++k){int a=x[pivot[k]];if(a)for(int j=0;j<D;++j)x[j]=mod(x[j]-int64_t(a)*basis[k][j]);}int j=0;while(j<D&&!x[j])++j;if(j==D)continue;int val=x[j];pivot[rank]=j;for(int a=0;a<D;++a)basis[rank][a]=mod(int64_t(x[a])*inv[val]);dfs(i+1,rank+1,mod(int64_t(prod)*val));}}
int dot(V a,V b){return inner_product(a.begin(),a.end(),b.begin(),0);}
M unpack(V v){M m{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)m[i*4+j]=v[3*i+j];for(int i=0;i<3;i++){m[i*4+3]=m[12+i]=v[9];for(int j=0;j<3;j++){m[i*4+3]-=m[i*4+j];m[12+i]-=m[j*4+i];}}m[15]=v[9]-m[12]-m[13]-m[14];return m;}
V pack(M m){V v{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)v[3*i+j]=m[4*i+j];v[9]=accumulate(m.begin(),m.begin()+4,0);return v;}
void init(){inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int(int64_t(P/i)*inv[P%i]%P);array<int,4>p{0,1,2,3};do{V v{};for(int i=0;i<3;++i)if(p[i]<3)v[3*i+p[i]]=1;v[9]=1;ps.push_back(v);}while(next_permutation(p.begin(),p.end()));dfs(0,0,1);assert(nodes==1494234&&leaves==854144&&normals.size()==7813);assert(saturated==normals);ns.assign(normals.begin(),normals.end());}

int floordiv(int a,int b){assert(b>0);return a/b-(a%b<0);}int ceildiv(int a,int b){return -floordiv(-a,b);}
int height(M m){int h=0;for(int x:m)h=max(h,abs(x));return h;}
void print(V v,int nzero,int iter){M m=unpack(v);cout<<"best "<<nzero<<" at "<<iter<<" H="<<height(m)<<" s="<<v[9]<<" v=";for(int x:v)cout<<x<<",";cout<<"\n";for(int i=0;i<4;i++){for(int j=0;j<4;j++)cout<<m[i*4+j]<<" ";cout<<"\n";}cout<<flush;}
using R=array<int,4>;using A=array<int,3>;using U=unsigned __int128;constexpr int CENTER=512,WORDS=16;
struct Form{R b;int g,offset;};struct Group{A a;vector<Form>forms;int c;array<array<uint64_t,WORDS>,8>bits;};
vector<Group> groups;vector<Form>midforms;vector<int> g0,g1,g2;int H=47;R delta;int alo=-1000,ahi=1000;int closest;
uint64_t testedmid,validmid,tests0,tests1,checks;
struct F0{R b;int shift;vector<uint64_t> table;int size;};vector<F0> fast0;
void build_fast0(){fast0.clear();map<R,vector<Form>> fs;
 for(auto f:groups[g0[0]].forms){int d=0;for(int x:f.b)d=gcd(d,abs(x));if(d){for(int x:f.b)if(x){if(x<0)d=-d;break;}for(int& x:f.b)x/=d;}else d=0;R b=f.b;f.b={d,0,0,0};fs[b].push_back(f);}
 for(auto &[b,forms]:fs){int w=0;for(int x:b)w+=abs(x)*H;F0 f{b,w,vector<uint64_t>(2*w+1),int(forms.size())};for(int t=-w;t<=w;t++)for(auto z:forms){int q=-t*z.b[0]-z.offset;if(q%z.g)continue;q/=z.g;if(q>=-H&&q<=H)f.table[t+w]|=uint64_t(1)<<(q+H);}fast0.push_back(move(f));}
 sort(fast0.begin(),fast0.end(),[](auto&a,auto&b){return a.size>b.size;});
}
int dot4(R a,R b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2]+a[3]*b[3];}
int ctz(U x){assert(x);uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
U ones(int n){assert(n>=0&&n<128);return (U(1)<<n)-1;}
void prepare(Group& g,const R& m,int amin,int amax){
 for(int r=0;r<g.c;r++)g.bits[r].fill(0);
 for(auto f:g.forms){int t=-dot4(f.b,m)-f.offset;if(t%f.g)continue;t/=f.g;if(t<amin||t>amax)continue;
  int q=floordiv(t,g.c),r=t-q*g.c,i=q+CENTER;assert(i>=0&&i<WORDS*64);g.bits[r][i>>6]|=uint64_t(1)<<(i&63);}
}
U window(const Group&g,int t,int lo){
 int q=floordiv(t,g.c),r=t-q*g.c,i=q+lo+CENTER;assert(i>=0&&i+128<WORDS*64);
 int j=i>>6,s=i&63;const auto&b=g.bits[r];U x=(U(b[j+1])<<64)|b[j];if(!s)return x;return (x>>s)|(U(b[j+2])<<(128-s));
}
bool checkmid(const R& m,int s){
 // The selected pair minimizes the sup distance over all row and column pairs.

 int lo[4],hi[4];for(int i=0;i<4;i++){lo[i]=max(-H,s-2*m[i]-delta[i]-H);hi[i]=min(H,s-2*m[i]-delta[i]+H);if(lo[i]>hi[i])return false;}
 hi[0]=min(hi[0],floordiv(s-2*m[0]-delta[0],2));if(lo[0]>hi[0])return false;
 if(accumulate(lo,lo+4,0)>s||accumulate(hi,hi+4,0)<s)return false;
 int mx[5]={};for(int i=0;i<4;i++){int b0=s-2*m[i]-delta[i],n=m[i]+delta[i];
  mx[0]=max(mx[0],max(abs(lo[i]-m[i]),abs(hi[i]-m[i])));
  mx[1]=max(mx[1],max(abs(lo[i]-n),abs(hi[i]-n)));
  mx[2]=max(mx[2],max(abs(b0-hi[i]-m[i]),abs(b0-lo[i]-m[i])));
  mx[3]=max(mx[3],max(abs(b0-hi[i]-n),abs(b0-lo[i]-n)));
  mx[4]=max(mx[4],max(abs(2*lo[i]-b0),abs(2*hi[i]-b0)));
 }
 for(int x:mx)if(x<closest)return false;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
  int t=max(abs(m[i]-m[j]),abs(m[i]+delta[i]-m[j]-delta[j]));
  if(t>=closest)continue;
  int bi=s-2*m[i]-delta[i],bj=s-2*m[j]-delta[j];
  t=max(t,max(abs(lo[i]-hi[j]),abs(hi[i]-lo[j])));
  t=max(t,max(abs(bi-hi[i]-bj+lo[j]),abs(bi-lo[i]-bj+hi[j])));
  if(t<closest)return false;
 }
 for(auto w:midforms)if(dot4(w.b,m)+w.offset==0)return false;
 validmid++;
 uint64_t prepared=0;auto prep=[&](int j){if(prepared>>j&1)return;prepared|=1ull<<j;auto&g=groups[j];int amin=0,amax=0;for(int i=0;i<3;i++){amin+=g.a[i]*(g.a[i]>=0?lo[i]:hi[i]);amax+=g.a[i]*(g.a[i]>=0?hi[i]:lo[i]);}prepare(g,m,amin,amax);};
 int l0=max(lo[0],s-hi[1]-hi[2]-hi[3]),h0=min(hi[0],s-lo[1]-lo[2]-lo[3]);if(l0>h0)return false;U mask0=ones(h0-l0+1);
 if(H<=31){uint64_t m0=uint64_t(mask0)<<(l0+H);for(auto &f:fast0){m0&=~f.table[dot4(f.b,m)+f.shift];if(!m0)return false;}mask0=m0>>(l0+H);}
 else for(int j:g0){for(auto f:groups[j].forms){int t=-dot4(f.b,m)-f.offset;if(t%f.g)continue;t/=f.g;if(t>=l0&&t<=h0){mask0&=~(U(1)<<(t-l0));if(!mask0)return false;}}}
 while(mask0){int x=l0+ctz(mask0);mask0&=mask0-1;tests0++;
  int l1=max(lo[1],s-x-hi[2]-hi[3]),h1=min(hi[1],s-x-lo[2]-lo[3]);if(2*x==s-2*m[0]-delta[0])h1=min(h1,floordiv(s-2*m[1]-delta[1],2));if(l1>h1)continue;
  U mask1=ones(h1-l1+1);for(int j:g1){prep(j);auto&g=groups[j];mask1&=~window(g,g.a[0]*x,l1);if(!mask1)break;}
  while(mask1){int y=l1+ctz(mask1);mask1&=mask1-1;tests1++;
   int l2=max(lo[2],s-x-y-hi[3]),h2=min(hi[2],s-x-y-lo[3]);if(2*x==s-2*m[0]-delta[0]&&2*y==s-2*m[1]-delta[1])h2=min(h2,floordiv(s-2*m[2]-delta[2],2));if(l2>h2)continue;
   U mask2=ones(h2-l2+1);for(int j:g2){prep(j);auto&g=groups[j];checks++;mask2&=~window(g,g.a[0]*x+g.a[1]*y,l2);if(!mask2)break;}
   if(mask2){int z=l2+ctz(mask2);V v{x,y,z,m[0],m[1],m[2],m[0]+delta[0],m[1]+delta[1],m[2]+delta[2],s};for(V w:ns)assert(dot(w,v)!=0);M mm=unpack(v);assert(height(mm)<=H);print(v,0,0);return true;}
  }
 }
 return false;
}
template<class T>bool canonical(T& v){int g=0;for(int x:v)g=gcd(g,abs(x));if(!g)return false;for(int&x:v)x/=g;for(int x:v)if(x){if(x<0)for(int&y:v)y=-y;break;}return true;}
bool run(R d0){
 delta=d0;closest=max(-delta[0],delta[3]);groups.clear();midforms.clear();g0.clear();g1.clear();g2.clear();testedmid=validmid=tests0=tests1=checks=0;
 set<array<int,8>> restricted;
 for(auto w:ns){array<int,8> q{};for(int i=0;i<3;i++){q[i]=w[3+i]+w[6+i]+w[9];q[4+i]=w[i];q[7]+=w[6+i]*delta[i];}q[3]=w[9];if(!canonical(q)){cout<<"identically zero normal for delta ";for(int t:delta)cout<<t<<",";cout<<"\n";return false;}restricted.insert(q);}
 map<A,vector<Form>>gmap;
 for(auto w:restricted){R b{w[0],w[1],w[2],w[3]};A a{w[4],w[5],w[6]};int g=0;for(int x:a)g=gcd(g,abs(x));int off=w[7];if(!g){midforms.push_back({b,0,off});continue;}int last=2;while(!a[last])last--;if(a[last]<0){for(auto& x:a)x=-x;for(auto& x:b)x=-x;off=-off;}for(auto& x:a)x/=g;gmap[a].push_back({b,g,off});}
 for(auto&[a,f]:gmap){int j=groups.size(),k=2;while(!a[k])k--;Group g{};g.a=a;g.forms=f;g.c=a[k];assert(g.c>0&&g.c<=8);groups.push_back(g);(k==0?g0:k==1?g1:g2).push_back(j);}
 auto sortg=[&](vector<int>&v){stable_sort(v.begin(),v.end(),[&](int i,int j){auto&a=groups[i];auto&b=groups[j];return a.forms.size()*b.c>b.forms.size()*a.c;});};sortg(g0);sortg(g1);sortg(g2);
 assert(groups.size()==61&&g0.size()==1&&g1.size()==9&&g2.size()==51);if(H<=31)build_fast0();
 auto sorted_mid=[](R m){for(int i=0;i<4;i++){int j=i+1;while(j<4&&delta[j]==delta[i])j++;sort(m.begin()+i,m.begin()+j);i=j-1;}return m;};
 bool symmetric=true;for(int i=0;i<4;i++)symmetric&=(delta[i]==-delta[3-i]);
 auto swapped=[&](R m){R n;for(int i=0;i<4;i++)n[i]=m[3-i]+delta[3-i];return sorted_mid(n);};
 auto negated=[&](R m){for(int i=0;i<4;i++)m[i]=-m[i]-delta[i];return sorted_mid(m);};
 int low[4],high[4];for(int i=0;i<4;i++){low[i]=max(-H,-H-delta[i]);high[i]=min(H,H-delta[i]);}
 // Disjoint positions cannot be equal: corresponding difference normals occur.
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){V w{};M em{};for(int k=0;k<10;k++){V e{};e[k]=1;M z=unpack(e);w[k]=z[4+i]-z[8+j];}canonical(w);assert(normals.count(w));}
 auto bad=[&](int i,int j,int a,int b){return a==b+delta[j]||b==a+delta[i];};
 bool found=false;for(int a=max(low[0],alo);a<=min(high[0],ahi)&&!found;a++){if(a==0||a+delta[0]==0)continue;for(int b=max(low[1],delta[0]==delta[1]?a:-H);b<=high[1]&&!found;b++){if(b==0||b+delta[1]==0||bad(0,1,a,b))continue;for(int c=max(low[2],delta[1]==delta[2]?b:-H);c<=high[2]&&!found;c++){if(c==0||c+delta[2]==0||bad(0,2,a,c)||bad(1,2,b,c))continue;for(int d=max({low[3],delta[2]==delta[3]?c:-H,-a-b-c});d<=high[3];d++){if(d==0||d+delta[3]==0||bad(0,3,a,d)||bad(1,3,b,d)||bad(2,3,c,d))continue;R m{a,b,c,d};int s=a+b+c+d;
 if(symmetric&&m>swapped(m))continue;if(s==0&&m>(symmetric?min(negated(m),swapped(negated(m))):negated(m)))continue;
 testedmid++;if(checkmid(m,s)){found=true;break;}
 }}}}
 cout<<"delta=";for(int t:delta)cout<<t<<",";cout<<" H="<<H<<" forms="<<restricted.size()<<" midforms="<<midforms.size()<<" tested="<<testedmid<<" feasible="<<validmid<<" x="<<tests0<<" xy="<<tests1<<" checks="<<checks<<" found="<<found<<"\n"<<flush;return found;
}
int main(int argc,char**argv){init();if(argc==2&&string(argv[1])=="dump"){for(V w:ns){for(int i=0;i<10;i++)cout<<w[i]<<(i==9?'\n':' ');}return 0;}assert(argc>=3);H=atoi(argv[1]);assert(H>=1&&H<=47);int D0=atoi(argv[2]);int first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):100000;if(argc>5)alo=atoi(argv[5]);if(argc>6)ahi=atoi(argv[6]);vector<R> ds;for(int a=-D0;a<=0;a++)for(int b=a;b<=D0;b++)for(int c=b;c<=D0;c++){int d=-a-b-c;if(d<c||d>D0)continue;R r{a,b,c,d},rev{-d,-c,-b,-a};if(r>rev||max(-a,d)!=D0)continue;ds.push_back(r);}cout<<"delta count="<<ds.size()<<"\n"<<flush;for(int i=first;i<min(last,int(ds.size()));i++){cout<<"index="<<i<<"\n"<<flush;if(run(ds[i]))return 2;}return 0;}
