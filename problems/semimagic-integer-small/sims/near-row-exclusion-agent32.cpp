// Exact affine exclusion and signed symmetry classification. Build g++ -O3 -std=c++17.
#define main repeated_row_program
#include "repeated-row-minimum-agent32.cpp"
#undef main
namespace affine {
struct Form{M b;int g,offset;};struct Group{A a;vector<Form>forms;int c;array<array<uint64_t,WORDS>,8>bits;};
vector<Group> groups;vector<Form>midforms;vector<int> g0,g1,g2;int H=47; M delta;
uint64_t testedmid,validmid,tests0,tests1,checks;
int floordiv(int x,int y){assert(y>0);int q=x/y;return q-(x%y<0);}
int dot(M a,M b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2]+a[3]*b[3];}
int ctz(U x){assert(x);uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
U ones(int n){assert(n>=0&&n<128);return (U(1)<<n)-1;}
void prepare(Group& g,const M& m,int amin,int amax){
 for(int r=0;r<g.c;r++)g.bits[r].fill(0);
 for(auto f:g.forms){int t=-dot(f.b,m)-f.offset;if(t%f.g)continue;t/=f.g;if(t<amin||t>amax)continue;
  int q=floordiv(t,g.c),r=t-q*g.c,i=q+CENTER;assert(i>=0&&i<WORDS*64);g.bits[r][i>>6]|=uint64_t(1)<<(i&63);}
}
U window(const Group&g,int t,int lo){
 int q=floordiv(t,g.c),r=t-q*g.c,i=q+lo+CENTER;assert(i>=0&&i+128<WORDS*64);
 int j=i>>6,s=i&63;const auto&b=g.bits[r];U x=(U(b[j+1])<<64)|b[j];if(!s)return x;return (x>>s)|(U(b[j+2])<<(128-s));
}
bool checkmid(const M& m,int s){
 for(auto w:midforms)if(dot(w.b,m)+w.offset==0)return false;
 int lo[4],hi[4];for(int i=0;i<4;i++){lo[i]=max(-H,s-2*m[i]-delta[i]-H);hi[i]=min(H,s-2*m[i]-delta[i]+H);if(lo[i]>hi[i])return false;}
 hi[0]=min(hi[0],floordiv(s-2*m[0]-delta[0],2));if(lo[0]>hi[0])return false;
 if(accumulate(lo,lo+4,0)>s||accumulate(hi,hi+4,0)<s)return false;validmid++;
 auto prep=[&](const vector<int>& ids){for(int j:ids){auto&g=groups[j];int amin=0,amax=0;for(int i=0;i<3;i++){amin+=g.a[i]*(g.a[i]>=0?lo[i]:hi[i]);amax+=g.a[i]*(g.a[i]>=0?hi[i]:lo[i]);}prepare(g,m,amin,amax);}};prep(g0);bool p1=false,p2=false;
 int l0=max(lo[0],s-hi[1]-hi[2]-hi[3]),h0=min(hi[0],s-lo[1]-lo[2]-lo[3]);if(l0>h0)return false;U mask0=ones(h0-l0+1);
 for(int j:g0){mask0&=~window(groups[j],0,l0);if(!mask0)return false;}
 while(mask0){int x=l0+ctz(mask0);mask0&=mask0-1;tests0++;
  int l1=max(lo[1],s-x-hi[2]-hi[3]),h1=min(hi[1],s-x-lo[2]-lo[3]);if(2*x==s-2*m[0]-delta[0])h1=min(h1,floordiv(s-2*m[1]-delta[1],2));if(l1>h1)continue;
  if(!p1){prep(g1);p1=true;}U mask1=ones(h1-l1+1);for(int j:g1){auto&g=groups[j];mask1&=~window(g,g.a[0]*x,l1);if(!mask1)break;}
  while(mask1){int y=l1+ctz(mask1);mask1&=mask1-1;tests1++;
   int l2=max(lo[2],s-x-y-hi[3]),h2=min(hi[2],s-x-y-lo[3]);if(2*x==s-2*m[0]-delta[0]&&2*y==s-2*m[1]-delta[1])h2=min(h2,floordiv(s-2*m[2]-delta[2],2));if(l2>h2)continue;
   if(!p2){prep(g2);p2=true;}U mask2=ones(h2-l2+1);for(int j:g2){auto&g=groups[j];checks++;mask2&=~window(g,g.a[0]*x+g.a[1]*y,l2);if(!mask2)break;}
   if(mask2){int z=l2+ctz(mask2),w=s-x-y-z;M top{x,y,z,w};V v{x,y,z,m[0],m[1],m[2],m[0]+delta[0],m[1]+delta[1],m[2]+delta[2],s};
    for(auto&kv:normals)assert(inner_product(kv.first.begin(),kv.first.end(),v.begin(),0)!=0);
    cout<<"FOUND H="<<H<<" s="<<s<<"\n";for(int t:top)cout<<t<<" ";cout<<"\n";for(int j=0;j<2;j++){for(int i=0;i<4;i++)cout<<m[i]+j*delta[i]<<" ";cout<<"\n";}for(int i=0;i<4;i++)cout<<s-2*m[i]-delta[i]-top[i]<<" ";cout<<"\n";return true;}
  }
 }
 return false;
}

void run(M d0,uint64_t nf,uint64_t nm,uint64_t nt,uint64_t nv,uint64_t nx,uint64_t ny){
 delta=d0;groups.clear();midforms.clear();g0.clear();g1.clear();g2.clear();
 testedmid=validmid=tests0=tests1=checks=0;
 set<array<int,8>> restricted;
 for(auto&kv:normals){const V&w=kv.first;array<int,8> q{};for(int i=0;i<3;i++){q[i]=w[3+i]+w[6+i]+w[9];q[4+i]=w[i];q[7]+=w[6+i]*delta[i];}q[3]=w[9];canonical(q);restricted.insert(q);}
 assert(restricted.size()==nf);
 map<A,vector<Form>>gmap;
 for(auto w:restricted){M b{w[0],w[1],w[2],w[3]};A a{w[4],w[5],w[6]};int g=0;for(int x:a)g=gcd(g,abs(x));int off=w[7];if(!g){midforms.push_back({b,0,off});continue;}int last=2;while(!a[last])last--;if(a[last]<0){for(auto& x:a)x=-x;for(auto& x:b)x=-x;off=-off;}for(auto& x:a)x/=g;gmap[a].push_back({b,g,off});}
 for(auto&[a,f]:gmap){int j=groups.size(),k=2;while(!a[k])k--;Group g{};g.a=a;g.forms=f;g.c=a[k];assert(g.c>0&&g.c<=8);groups.push_back(g);(k==0?g0:k==1?g1:g2).push_back(j);}
 auto sortg=[&](vector<int>&v){stable_sort(v.begin(),v.end(),[&](int i,int j){auto&a=groups[i];auto&b=groups[j];return a.forms.size()*b.c>b.forms.size()*a.c;});};sortg(g0);sortg(g1);sortg(g2);
 assert(groups.size()==61&&midforms.size()==nm&&g0.size()==1&&g1.size()==9&&g2.size()==51);
 auto sorted_mid=[](M m){for(int i=0;i<4;i++){int j=i+1;while(j<4&&delta[j]==delta[i])j++;sort(m.begin()+i,m.begin()+j);i=j-1;}return m;};
 auto swapped=[&](M m){M n;for(int i=0;i<4;i++)n[i]=m[3-i]+delta[3-i];return sorted_mid(n);};
 auto negated=[&](M m){for(int i=0;i<4;i++)m[i]=-m[i]-delta[i];return sorted_mid(m);};
 for(int i=0;i<4;i++)assert(delta[i]==-delta[3-i]);
 int low[4],high[4];for(int i=0;i<4;i++){low[i]=max(-H,-H-delta[i]);high[i]=min(H,H-delta[i]);}
 for(int a=low[0];a<=high[0];a++){if(a==0||a+delta[0]==0)continue;for(int b=max(low[1],delta[0]==delta[1]?a:-H);b<=high[1];b++){if(b==0||b+delta[1]==0)continue;for(int c=max(low[2],delta[1]==delta[2]?b:-H);c<=high[2];c++){if(c==0||c+delta[2]==0)continue;for(int d=max({low[3],delta[2]==delta[3]?c:-H,-a-b-c});d<=high[3];d++){if(d==0||d+delta[3]==0)continue;M m{a,b,c,d};int s=a+b+c+d;
 if(m>swapped(m))continue;if(s==0&&m>min(negated(m),swapped(negated(m))))continue;
 testedmid++;assert(!checkmid(m,s));
 }}}}
 cout<<"delta=";for(int t:delta)cout<<t<<",";cout<<" H="<<H<<" tested="<<testedmid<<" feasible="<<validmid<<" x="<<tests0<<" xy="<<tests1<<" checks="<<checks<<"\n";
 assert(testedmid==nt&&validmid==nv&&tests0==nx&&tests1==ny);
}
}
using Mat=array<array<int,4>,4>;
Mat unpack(V v){Mat m{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)m[i][j]=v[3*i+j];for(int i=0;i<3;i++){m[i][3]=v[9];m[3][i]=v[9];for(int j=0;j<3;j++){m[i][3]-=m[i][j];m[3][i]-=m[j][i];}}m[3][3]=v[9]-m[3][0]-m[3][1]-m[3][2];return m;}
V pack(Mat m){V v{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)v[3*i+j]=m[i][j];v[9]=accumulate(m[0].begin(),m[0].end(),0);return v;}
void symmetry(){
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){V w{};for(int t=0;t<10;t++){V e{};e[t]=1;w[t]=unpack(e)[i][j];}canonical(w);assert(normals.count(w));}
 array<M,5> perms{M{0,1,2,3},M{1,0,2,3},M{1,0,3,2},M{1,2,0,3},M{1,2,3,0}};
 int total=0,possible=0;
 auto test=[&](int i,int j,int sign,bool trans){
  M p=perms[i],q=perms[j];auto apply=[&](V v){Mat m=unpack(v),n{};for(int a=0;a<4;a++)for(int b=0;b<4;b++)n[a][b]=sign*(trans?m[b][p[a]]:m[p[a]][q[b]]);return pack(n);};
  array<V,10> cols{};int order=1;
  for(int t=0;t<10;t++){V e{},x{};e[t]=1;x=e;int n=0;do{x=apply(x);n++;assert(n<=24);}while(x!=e);order=lcm(order,n);}
  for(int t=0;t<10;t++){V x{};x[t]=1;for(int k=0;k<order;k++){for(int l=0;l<10;l++)cols[t][l]+=x[l];x=apply(x);}V e{};e[t]=1;assert(x==e);}
  bool forbidden=false;for(auto&kv:normals){bool zero=true;for(auto&x:cols)if(inner_product(kv.first.begin(),kv.first.end(),x.begin(),0)!=0){zero=false;break;}if(zero){forbidden=true;break;}}
  bool allowed=!trans&&sign==1&&j==0&&i<=1;assert(allowed==!forbidden);total++;possible+=allowed;
 };
 for(int i=0;i<5;i++)for(int j=0;j<=i;j++)for(int sign:{1,-1})test(i,j,sign,false);
 for(int i=0;i<5;i++)for(int sign:{1,-1})test(i,0,sign,true);
 assert(total==40&&possible==2);cout<<"symmetry classes: "<<total<<" checked, "<<possible<<" allowed\n";
}
int main(){setup();symmetry();affine::run({-1,0,0,1},5612,39,9551716,4424561,13330706,88741);affine::run({-1,-1,1,1},6280,53,4577989,1871616,1247225,9029);}
