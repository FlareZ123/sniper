// A21 independent characteristic-11, delayed-moment search for C44 -> C88.
// Input: row-major CRT C11 x C4 multiplicities; duplicates normalized internally.
// No mod-2/mod-8 parity tables or affine binary lifting constraints are used.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint8_t;using I=__int128_t;using W=uint64_t;
constexpr int P=11,R=39,K=10,B=1+8*K;
using V=array<U,B>;using F=array<U,R+1>;
U addT[121][121],mulT[121][121],negT[121],invT[121],scaleT[11][121];
int bc[11][11];U a[8];
int mod(int x){x%=11;return x<0?x+11:x;}
U elt(int x,int y=0){return mod(x)+11*mod(y);}
U add(U x,U y){return addT[x][y];}U mul(U x,U y){return mulT[x][y];}U neg(U x){return negT[x];}U sub(U x,U y){return add(x,neg(y));}U sc(U x,int t){return scaleT[mod(t)][x];}
int id(int s,int j){assert(j>0&&j<=K);return 1+s*K+j-1;}int pole(int i){return (i-1)/K;}int ord(int i){return (i-1)%K+1;}
void initfield(){
 for(int x=0;x<121;x++)for(int y=0;y<121;y++){addT[x][y]=elt(x%11+y%11,x/11+y/11);mulT[x][y]=elt((x%11)*(y%11)-(x/11)*(y/11),(x%11)*(y/11)+(x/11)*(y%11));}
 for(int x=0;x<121;x++){negT[x]=elt(-x%11,-(x/11));for(int y=1;y<121;y++)if(mul(x,y)==1)invT[x]=y;for(int y=0;y<11;y++)scaleT[y][x]=mul(x,y);if(x)assert(invT[x]);}
 a[0]=1;a[1]=elt(4,-4);for(int s=2;s<8;s++)a[s]=mul(a[s-1],a[1]);assert(a[2]==11&&a[4]==10&&mul(a[7],a[1])==1);
 for(int i=0;i<=K;i++){bc[i][0]=bc[i][i]=1;for(int j=1;j<i;j++)bc[i][j]=(bc[i-1][j-1]+bc[i-1][j])%11;}
}
struct Term{U i,c;};
vector<Term> prod[B][B];
void vplus(V&v,const V&w,U c=1){if(c)for(int i=0;i<B;i++)if(w[i])v[i]=add(v[i],mul(c,w[i]));}
void sparseadd(V&v,const vector<Term>&w,U c){if(c)for(auto t:w)v[t.i]=add(v[t.i],mul(c,t.c));}
vector<Term> sparse(const V&v){vector<Term>w;for(int i=0;i<B;i++)if(v[i])w.push_back({U(i),v[i]});return w;}
// basis: 1 and D_s^{-j}, D_s=1+a_s*z. Partial-fraction product identity
// D_s^{-i}D_t^{-j}=(a_t D_s^{-(i-1)}D_t^{-j}-a_s D_s^{-i}D_t^{-(j-1)})/(a_t-a_s).
void initprod(){
 for(int i=0;i<B;i++)prod[0][i]=prod[i][0]={{U(i),1}};
 for(int total=2;total<=K;total++)for(int s=0;s<8;s++)for(int t=0;t<8;t++)for(int j=1;j<total;j++){
  int k=total-j,i=id(s,j),l=id(t,k);if(s==t){prod[i][l]={{U(id(s,total)),1}};continue;}
  U den=invT[sub(a[t],a[s])],u=mul(a[t],den),v=neg(mul(a[s],den));V z{};
  sparseadd(z,prod[j==1?0:id(s,j-1)][l],u);sparseadd(z,prod[i][k==1?0:id(t,k-1)],v);prod[i][l]=sparse(z);
 }
}
V H[8][K+1],Delta[4][K+1];
void inith(){
 // H_k(u)=(u d/du in z notation)^{k-1} U, U=1-D^-1.
 // H_{k+1}=U(1-U)*dH_k/dU; equivalently z*d(D^-j)/dz=-j D^-j+j D^-(j+1).
 for(int s=0;s<8;s++){H[s][1][0]=1;H[s][1][id(s,1)]=10;
  for(int k=1;k<K;k++)for(int j=1;j<=k;j++){U c=H[s][k][id(s,j)];H[s][k+1][id(s,j)]=add(H[s][k+1][id(s,j)],sc(c,-j));H[s][k+1][id(s,j+1)]=add(H[s][k+1][id(s,j+1)],sc(c,j));}
 }
 for(int s=0;s<4;s++)for(int k=1;k<=K;k++){Delta[s][k]=H[s+4][k];vplus(Delta[s][k],H[s][k],10);}
}
// Multiply rational functions with total pole-order bound <=10.
V product(const V&v,const V&w){V z{};auto x=sparse(v),y=sparse(w);for(auto i:x)for(auto j:y){assert(!prod[i.i][j.i].empty());sparseadd(z,prod[i.i][j.i],mul(i.c,j.c));}return z;}
struct Scalar{
 array<int,8> n{}; F f{};V lin{};U pair[B][B]{};U ec[4][K+1]{};
 Scalar(int pat){int total[]={24,16,23,15},lo[]={11,7,11,7};f[0]=1;
  for(int s=0;s<4;s++){n[s+4]=lo[s]+(pat>>s&1);n[s]=total[s]-n[s+4];}
  for(int s=0;s<8;s++)for(int j=0;j<n[s];j++)for(int d=R;d>0;d--)f[d]=add(f[d],mul(a[s],f[d-1]));
  lin[0]=f[R];assert(!lin[0]);
  for(int s=0;s<8;s++){F q=f;for(int j=1;j<=K;j++){for(int d=1;d<=R;d++)q[d]=sub(q[d],mul(a[s],q[d-1]));lin[id(s,j)]=q[R];}}
  for(int i=0;i<B;i++)for(int j=0;j<B;j++){U x=0;for(auto t:prod[i][j])x=add(x,mul(t.c,lin[t.i]));pair[i][j]=x;}
  for(int s=0;s<4;s++)for(int k=1;k<=K;k++)ec[s][k]=dot(Delta[s][k]);
  // Check the structural delay: E0 and E1 after cancelling the even complete
  // 11-block have degree <=3 for every allowed first even moment.
  // At J1 only zero-excess even poles contribute, and their coefficients are
  // linearly independent over F11; exhaustive 11^2 check independent of input profile.
  vector<int>zero;for(int s=0;s<8;s+=2)if(n[s]==11)zero.push_back(s);
  assert(zero.size()==1||zero.size()==2);assert(zero.size()==(pat&1?1:2));
  for(int x=0;x<11;x++)for(int y=0;y<(zero.size()==2?11:1);y++){
   U v=sc(dot(H[zero[0]][1]),x);if(zero.size()==2)v=add(v,sc(dot(H[zero[1]][1]),y));assert(bool(v)==bool(x||y));}
  for(int s=0;s<8;s++)if((s&1)||n[s]>11)assert(!dot(H[s][1]));
  for(int s:{1,3})for(int k=1;k<=7;k++)assert(!ec[s][k]);
 }
 U dot(const V&v)const{U c=0;for(int i=0;i<B;i++)if(v[i])c=add(c,mul(v[i],lin[i]));return c;}
 U bil(const V&v,const V&w)const{U c=0;auto x=sparse(v),y=sparse(w);for(auto i:x)for(auto j:y)c=add(c,mul(mul(i.c,j.c),pair[i.i][j.i]));return c;}
};
struct Node{array<int,11>ch{};W code=0,count=0;};
struct Trie{vector<Node>t{Node{}};int s;array<int,11>nn{};int goal;int powx[11][K+1]{};
 Trie(const vector<int>&n,int s_,int g):s(s_),goal(g){for(int x=0;x<11;x++){nn[x]=n[4*x+s];powx[x][0]=1;for(int k=1;k<=K;k++)powx[x][k]=powx[x][k-1]*x%11;}array<int,K+1>h{};rec(0,0,0,h);}
 void insert(W code,const array<int,K+1>&h){int q=0;t[q].count++;for(int k=1;k<=K;k++){int c=h[k];if(!t[q].ch[c]){t[q].ch[c]=t.size();t.emplace_back();}q=t[q].ch[c];t[q].count++;}assert(t[q].count==1);t[q].code=code;}
 void rec(int x,int n,W code,array<int,K+1>h){if(n>goal)return;int left=0;for(int y=x;y<11;y++)left+=nn[y];if(n+left<goal)return;if(x==11){assert(n==goal);insert(code,h);return;}for(int c=0;c<=nn[x];c++){rec(x+1,n+c,code|(W(c)<<(3*x)),h);for(int k=1;k<=K;k++)h[k]=(h[k]+powx[x][k])%11;}}
 vector<pair<int,int>> children(int q)const{vector<pair<int,int>>v;for(int x=0;x<11;x++)if(t[q].ch[x])v.push_back({x,t[q].ch[x]});return v;}
 void leaves(int q,vector<W>&v)const{bool leaf=true;for(int i:t[q].ch)if(i){leaf=false;leaves(i,v);}if(leaf)v.push_back(t[q].code);}
};
struct Stats{array<W,K+1>nodes{},volume{};W exact=0,uniform=0;void show(int orb,int pat){cerr<<"ORBIT "<<orb<<" PAT "<<pat<<" nodes";for(int k=1;k<=K;k++)cerr<<' '<<nodes[k];cerr<<" volume";for(int k=1;k<=K;k++)cerr<<' '<<volume[k];cerr<<" exact "<<exact<<" uniform "<<uniform<<'\n';}};
// exact subset DP in cyclic C88 (128-bit count sufficient).
bool exact(const vector<int>&n){array<array<I,88>,R+1>dp{};dp[0][0]=1;int used=0;for(int x=0;x<11;x++)for(int s=0;s<8;s++)for(int j=0;j<n[8*x+s];j++){
 int q=x;while(q%8!=s)q+=11;used++;for(int k=min(used,R);k>0;k--)for(int y=0;y<88;y++)dp[k][(q+y)%88]+=dp[k-1][y];}
 assert(used==78);I N=1;for(int j=1;j<=39;j++)N=N*(79-j)/j;return all_of(dp[R].begin(),dp[R].end(),[&](I x){return x==N/88;});}
// Direct check of derivative constraints at chosen primitive root, using raw
// sum powers of actual indexed selections. Used for every terminal candidate.
array<U,K+1> direct(const vector<int>&n){array<array<U,K+1>,R+1>f{};f[0][0]=1;int used=0;for(int x=0;x<11;x++)for(int s=0;s<8;s++)for(int j=0;j<n[8*x+s];j++){
 array<int,K+1>px{};px[0]=1;for(int k=1;k<=K;k++)px[k]=px[k-1]*x%11;used++;for(int d=min(used,R);d>0;d--)for(int k=0;k<=K;k++){U z=0;for(int l=0;l<=k;l++)z=add(z,sc(f[d-1][l],bc[k][l]*px[k-l]));f[d][k]=add(f[d][k],mul(a[s],z));}}
 assert(used==78);return f[R];}
struct Search{
 const Scalar &z;const vector<int>&n;array<Trie,4>tr;int base[4][K+1]{};
 struct Jet{V l{},b{},fun{};U value=0;};
 array<unordered_map<W,Jet>,K+1> enext,onext,ecache,ocache;
 array<const Jet*,K+1> e{},o{};Jet one;
 // A cache key is a pair of immutable trie nodes, so all earlier moments are fixed.
 static W key(int a,int b){return W(uint32_t(a))<<32|uint32_t(b);}
 static U oddDot(const V&f,const V&b,int d){U z=mul(f[0],b[0]);for(int s=1;s<8;s+=2)for(int j=1;j<=d;j++)z=add(z,mul(f[id(s,j)],b[id(s,j)]));return z;}
 void functional(Jet&v,int k){for(int s=1;s<8;s+=2)for(int j=1;j<=K-k;j++){U w=0;int t=id(s,j);for(int i=0;i<B;i++)if(v.b[i])w=add(w,mul(v.b[i],z.pair[i][t]));v.fun[t]=w;}v.fun[0]=z.dot(v.b);}
 const Jet& next(bool even,int k,int a,int b){auto &cache=(even?enext:onext)[k];W h=key(a,b);auto it=cache.find(h);if(it!=cache.end())return it->second;
  Jet v;v.l=lbase(even?0:1,k);v.b=v.l;const auto &arr=even?e:o;for(int j=1;j<k;j++){auto w=product(arr[j]->l,arr[k-j]->b);vplus(v.b,w,bc[k-1][j-1]);}v.value=z.dot(v.b);return cache.emplace(h,v).first->second;}
 const Jet& advance(bool even,int k,const Jet&v,int a,int b,int i,int j){auto &cache=(even?ecache:ocache)[k];W h=key(i,j);auto it=cache.find(h);if(it!=cache.end())return it->second;
  Jet w=v;int s=even?0:1;vplus(w.l,Delta[s][k],a);vplus(w.l,Delta[s+2][k],b);vplus(w.b,Delta[s][k],a);vplus(w.b,Delta[s+2][k],b);if(even&&k>=2&&k<K)functional(w,k);return cache.emplace(h,w).first->second;}

 Stats st;int stop;int orb,pat;
 Search(const Scalar&z_,const vector<int>&n_,int p,int i,int lim):z(z_),n(n_),tr{Trie(n,0,z.n[4]),Trie(n,1,z.n[5]),Trie(n,2,z.n[6]),Trie(n,3,z.n[7])},stop(lim),orb(i),pat(p){one.b[0]=1;e[0]=o[0]=&one;
  for(int s=0;s<4;s++)for(int x=0;x<11;x++){int y=1;for(int k=0;k<=K;k++){base[s][k]=(base[s][k]+n[4*x+s]*y)%11;y=y*x%11;}}}
 V lbase(int s,int k)const{V v{};vplus(v,H[s][k],base[s][k]);vplus(v,H[s+2][k],base[s+2][k]);return v;}
 void terminal(const array<int,4>&q){vector<W>v[4];for(int s=0;s<4;s++)tr[s].leaves(q[s],v[s]);for(W a:v[0])for(W b:v[1])for(W c:v[2])for(W d:v[3]){
  W codes[]={a,b,c,d};vector<int>nn(88);for(int x=0;x<11;x++)for(int s=0;s<4;s++){int h=codes[s]>>(3*x)&7;assert(h<=n[4*x+s]);nn[8*x+s]=n[4*x+s]-h;nn[8*x+s+4]=h;}
  // J_9 and J_10 don't involve odd moments above order 8 by the delay.
  auto jets=direct(nn);for(int k=0;k<=stop;k++)assert(!jets[k]);st.exact++;if(stop<K){if(getenv("DIAGNOSTIC")){cout<<orb<<' '<<pat;for(int x:nn)cout<<' '<<x;cout<<" jets";for(int x:jets)cout<<' '<<x;cout<<'\n';}continue;}if(exact(nn)){st.uniform++;cout<<orb<<' '<<pat;for(int x:nn)cout<<' '<<x;cout<<'\n';}
 }}
 void rec(int k,array<int,4>q){if(k>stop){if(stop==K||getenv("DIAGNOSTIC"))terminal(q);return;}int d=k-2;
  const Jet &E=next(true,k,q[0],q[2]);const Jet *O=d>0?&next(false,d,q[1],q[3]):nullptr;
  U c=E.value,ce0=z.ec[0][k],ce2=z.ec[2][k],co1=0,co3=0;
  if(k>=3){for(int j=3;j<k;j++)c=add(c,sc(oddDot(e[j]->fun,o[k-j]->b,k-j),bc[k][j]));c=add(c,sc(oddDot(e[2]->fun,O->b,d),bc[k][2]));co1=sc(oddDot(e[2]->fun,Delta[1][d],d),bc[k][2]);co3=sc(oddDot(e[2]->fun,Delta[3][d],d),bc[k][2]);}
  const auto &A=tr[0].t[q[0]].ch,&C=tr[2].t[q[2]].ch;
  auto go=[&](array<int,4>r){st.nodes[k]++;W vol=1;for(int s=0;s<4;s++)vol*=tr[s].t[r[s]].count;st.volume[k]+=vol;rec(k+1,r);};
  if(k<=2){for(int a=0;a<11;a++)if(A[a])for(int b=0;b<11;b++)if(C[b]&&!add(c,add(sc(ce0,a),sc(ce2,b)))){
   e[k]=&advance(true,k,E,a,b,A[a],C[b]);
   if(k==1){for(int s=0;s<8;s+=2)if(z.n[s]==11){int h=s==4?a:s==6?b:s==0?base[0][1]-a:base[2][1]-b;assert(!mod(h));}}
   go({A[a],q[1],C[b],q[3]});
  }return;}
  struct Pair{int a,b,next;};Pair p[121];int head[121],cnt=0;fill(head,head+121,-1);const auto&Bb=tr[1].t[q[1]].ch,&D=tr[3].t[q[3]].ch;
  for(int a=0;a<11;a++)if(Bb[a])for(int b=0;b<11;b++)if(D[b]){int h=add(sc(co1,a),sc(co3,b));p[cnt]={a,b,head[h]};head[h]=cnt++;}
  for(int a=0;a<11;a++)if(A[a])for(int b=0;b<11;b++)if(C[b]){U h=neg(add(c,add(sc(ce0,a),sc(ce2,b))));if(head[h]<0)continue;
   e[k]=&advance(true,k,E,a,b,A[a],C[b]);
   for(int j=head[h];j>=0;j=p[j].next){int u=p[j].a,v=p[j].b;o[d]=&advance(false,d,*O,u,v,Bb[u],D[v]);go({A[a],Bb[u],C[b],D[v]});}
  }
 }

};
int main(int argc,char**argv){initfield();initprod();inith();int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):54,stop=argc>3?atoi(argv[3]):10;
 assert(stop>=1&&stop<=K);vector<int>n(44);set<vector<int>> all;int input=0;while(cin>>n[0]){input++;for(int j=1;j<44;j++)assert(bool(cin>>n[j]));for(int x:n)assert(x>=1&&x<=4);int sums[]={24,16,23,15};for(int s=0;s<4;s++){int sum=0;for(int x=0;x<11;x++)sum+=n[4*x+s];assert(sum==sums[s]);}vector<int>c=n;for(int u=2;u<11;u++){vector<int>b(44);for(int x=0;x<11;x++)for(int s=0;s<4;s++)b[4*x+s]=n[4*(u*x%11)+s];c=min(c,b);}all.insert(c);}assert(input==90||input==54);assert(all.size()==54);
 const int exc[44]={2,1,2,2,2,1,2,1,2,2,2,1,2,2,2,1,3,1,2,2,2,1,3,2,2,1,2,1,3,2,2,1,2,2,2,1,2,2,2,1,2,1,2,2};vector<int> exception(44);for(int j=0;j<44;j++)exception[4*(j%11)+j%4]=exc[j];assert(*next(all.begin(),12)==exception);
 int id=-1;array<W,K+1>total{},vol{};W ex=0,un=0;for(auto &n:all){id++;if(id<first||id>=last)continue;if(n==exception&&!getenv("INCLUDE_EXCEPTION"))continue;for(int x:n)assert(x>=1&&x<=4);auto t=chrono::steady_clock::now();for(int p=0;p<16;p++){if(((p&5)==5||(p&10)==10)&&!getenv("ALL_PATTERNS"))continue;Scalar z(p);Search S(z,n,p,id,stop);S.rec(1,{0,0,0,0});S.st.show(id,p);for(int k=1;k<=K;k++){total[k]+=S.st.nodes[k];vol[k]+=S.st.volume[k];}ex+=S.st.exact;un+=S.st.uniform;}cerr<<"elapsed "<<id<<' '<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"s\n";}
 cerr<<"TOTAL nodes";for(int k=1;k<=K;k++)cerr<<' '<<total[k];cerr<<" volume";for(int k=1;k<=K;k++)cerr<<' '<<vol[k];cerr<<" exact "<<ex<<" uniform "<<un<<'\n';
}
