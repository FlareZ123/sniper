// Exact signed mass-17, 5 distinct negative points, 9 balanced directions.
#include <array>
#include <algorithm>
#include <vector>
#include <set>
#include <map>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <chrono>
#include <atomic>
#include <omp.h>
using namespace std;
using S5=array<int,5>;using V=vector<int>;using U=uint32_t;using W=uint64_t;
int m(int x){int a=x%17;return a<0?a+17:a;}
int invs[17],pw[17][16];int x(int i){return i/17;}int y(int i){return i%17;}
int det(int a,int b,int c,int d){return m(a*d-b*c);}
S5 canon(const S5 &S){S5 C={289,289,289,289,289};for(int i:S)for(int j:S)if(i!=j)for(int k:S)if(k!=i&&k!=j){int a=m(x(j)-x(i)),b=m(x(k)-x(i)),c=m(y(j)-y(i)),d=m(y(k)-y(i));int e=det(a,b,c,d);if(!e)continue;int f=invs[e];S5 R;for(int z=0;z<5;z++){int X=x(S[z])-x(i),Y=y(S[z])-y(i);R[z]=17*m(f*(d*X-b*Y))+m(f*(-c*X+a*Y));}sort(R.begin(),R.end());C=min(C,R);}return C;}
S5 canon1(const S5&S){S5 C={289,289,289,289,289};for(int i:S)for(int j:S)if(i!=j){S5 R;int f=invs[m(x(j)-x(i))];for(int z=0;z<5;z++)R[z]=17*m(f*(x(S[z])-x(i)));sort(R.begin(),R.end());C=min(C,R);}return C;}
uint64_t mass(const S5&S,bool col){uint64_t aut=0;for(int i:S)for(int j:S)if(i!=j){if(col){S5 R;int f=invs[m(x(j)-x(i))];for(int z=0;z<5;z++)R[z]=17*m(f*(x(S[z])-x(i)));sort(R.begin(),R.end());aut+=R==S;continue;}for(int k:S)if(k!=i&&k!=j){int a=m(x(j)-x(i)),b=m(x(k)-x(i)),c=m(y(j)-y(i)),d=m(y(k)-y(i));int e=det(a,b,c,d);if(!e)continue;int f=invs[e];S5 R;for(int z=0;z<5;z++){int X=x(S[z])-x(i),Y=y(S[z])-y(i);R[z]=17*m(f*(d*X-b*Y))+m(f*(-c*X+a*Y));}sort(R.begin(),R.end());aut+=R==S;}}uint64_t g=col?272ull:289ull*288*272;assert(aut&&g%aut==0);return g/aut;}
uint64_t choose5(uint64_t n){return n*(n-1)*(n-2)*(n-3)*(n-4)/120;}
int proj[18][289];int dir[289][289];
struct Bits{array<W,5>a={};void set(int p){a[p/64]|=1ull<<(p%64);}void clear(int p){a[p/64]&=~(1ull<<(p%64));}bool test(int p)const{return (a[p/64]>>(p%64))&1;}int size()const{int s=0;for(auto u:a)s+=__builtin_popcountll(u);return s;}Bits operator|(const Bits&b)const{Bits c;for(int i=0;i<5;i++)c.a[i]=a[i]|b.a[i];return c;}Bits operator&(const Bits&b)const{Bits c;for(int i=0;i<5;i++)c.a[i]=a[i]&b.a[i];return c;}};
Bits fibers[18][17],ALL;
vector<U> masks;
struct Shape{S5 N;array<int,18> nc={};array<array<int,17>,18> need={};Bits pos;Bits half[5][2][512];Shape(S5 s):N(s){pos=ALL;for(int p:N)pos.clear(p);for(int d=0;d<18;d++){need[d].fill(1);for(int p:N)need[d][proj[d][p]]++;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(dir[N[i]][N[j]]==d)nc[d]++;}for(int q=0;q<5;q++)for(int h=0;h<2;h++)for(int mask=1;mask<512;mask++){int i=__builtin_ctz(mask);half[q][h][mask]=half[q][h][mask^(1<<i)]|(fibers[h*9+i][proj[h*9+i][N[q]]]&pos);}}
 // Return exact sets of weights 0..5, using bit-sliced addition.
 int weights(U mask,array<Bits,6>&B)const{int n=0;for(U u=mask;u;u&=u-1)n+=nc[__builtin_ctz(u)];int target=20-2*n;int low=mask&511,hi=mask>>9;int cnt[6]={};for(int k=0;k<5;k++){W a[5];for(int q=0;q<5;q++)a[q]=half[q][0][low].a[k]|half[q][1][hi].a[k];W b0=a[0]^a[1],b1=a[0]&a[1];W c0=a[2]^a[3],c1=a[2]&a[3];W d0=b0^c0,d1=b1^c1^(b0&c0),d2=(b1&c1)|(b1&b0&c0)|(c1&b0&c0);W e0=d0^a[4],carry=d0&a[4],e1=d1^carry,e2=d2^(d1&carry);W w[6]={~e2&~e1&~e0,~e2&~e1&e0,~e2&e1&~e0,~e2&e1&e0,e2&~e1&~e0,e2&~e1&e0};for(int i=0;i<6;i++){B[i].a[k]=w[i]&pos.a[k];cnt[i]+=__builtin_popcountll(B[i].a[k]);}}
 int left=22,min=0;for(int i=5;i>=0&&left;i--){int k=std::min(left,cnt[i]);min+=(5-i)*k;left-=k;}assert(!left);return min<=target?target:-1;}
 // Use each prescribed direction's exact fiber demands to bound the deficit.
 bool fiberBound(U mask,const array<Bits,6>&B,int target)const{for(U u=mask;u;u&=u-1){int d=__builtin_ctz(u),sum=0;for(int a=0;a<17;a++){int left=need[d][a];for(int w=5;w>=0&&left;w--){int z=(B[w]&fibers[d][a]).size();int c=min(left,z);sum+=c*(5-w);left-=c;}assert(!left);if(sum>target)return false;}}return true;}
};
constexpr U ALL17=(1u<<17)-1;
U rot(U u,int a){return ((u<<a)|(u>>(17-a)))&ALL17;}
struct Cap{array<U,6>a={ALL17,0,0,0,0,0};void add(int t){U b=1u<<t;int k=1;while(k<6&&(a[k]&b))k++;assert(k<6);a[k]|=b;}void take(int t){U b=1u<<t;assert(a[0]&b);int k=5;while(!(a[k]&b))k--;a[k]^=b;}};
int binom[18][7];
struct Search{
 const Shape& sh;U mask;array<int,9>D;int table[17][17],need[17],shift[8][17];U allow[17],wb[17][6];int wgt[17][17];array<Cap,8>initial;array<int,22>pts;int np=0;uint64_t nodes=0,sols=0;
 Search(const Shape& s,U mask,const array<Bits,6>&B):sh(s),mask(mask){int k=0;for(U u=mask;u;u&=u-1)D[k++]=__builtin_ctz(u);assert(k==9); // Prefer a row direction separating the negative points.
  for(int j=1;j<9;j++)if(sh.nc[D[j]]<sh.nc[D[0]])swap(D[0],D[j]);
  int d0=D[0],d1=D[1];for(int p=0;p<289;p++)table[proj[d0][p]][proj[d1][p]]=p;
  for(int u=0;u<17;u++){need[u]=sh.need[d0][u];allow[u]=0;for(int k=0;k<6;k++)wb[u][k]=0;for(int v=0;v<17;v++){int p=table[u][v];if(!sh.pos.test(p))continue;allow[u]|=1u<<v;int j=0;while(j<6&&!B[j].test(p))j++;assert(j<6);wgt[u][v]=5-j;wb[u][5-j]|=1u<<v;}}
  for(int j=0;j<8;j++){int d=D[j+1],A=proj[d][table[1][0]],B=proj[d][table[0][1]];assert(B);int s=m(A*invs[B]);for(int u=0;u<17;u++)shift[j][u]=m(s*u);for(int p:sh.N)initial[j].add(m(proj[d][p]*invs[B]));}
 }
 void leaf(const array<Cap,8>&cap,int rem){assert(!rem&&np==22);for(auto c:cap)for(U a:c.a)assert(!a);sols++;auto pp=pts;sort(pp.begin(),pp.end());U bm=0;int idx=16;for(int d=0;d<18;d++){int cnt[17]={};for(int p:pp)cnt[proj[d][p]]++;for(int p:sh.N)cnt[proj[d][p]]--;bool ok=true;for(int c:cnt)ok&=c==1;if(ok)bm|=1u<<d;}assert((bm&mask)==mask);for(int e=1;e<16&&idx==16;e++)for(int j=0;j<=e;j++){int s=0;for(int p:pp)s+=pw[x(p)][j]*pw[y(p)][e-j];for(int p:sh.N)s-=pw[x(p)][j]*pw[y(p)][e-j];if(m(s))idx=e;}
 #pragma omp critical
 {cout<<"SOL mask "<<mask<<" balanced "<<bm<<" index "<<idx<<" NEG";for(int p:sh.N)cout<<" "<<p;cout<<" POS";for(int p:pp)cout<<" "<<p;cout<<endl;}
 }
 void choose(U rows,int u,int k,U mb,array<Cap,8>cap,int rem){if(!k){rec(rows,cap,rem);return;}for(U a=mb;a;a&=a-1){if(__builtin_popcount(a)<k)break;int v=__builtin_ctz(a),w=wgt[u][v];if(w>rem)continue;auto c=cap;for(int j=0;j<8;j++){int q=v+shift[j][u];if(q>=17)q-=17;c[j].take(q);}pts[np++]=table[u][v];choose(rows,u,k-1,a&(a-1),c,rem-w);np--;}}
 void rec(U rows,const array<Cap,8>&cap,int rem){nodes++;if(!rows){if(!rem)leaf(cap,rem);return;}int best=100000,ubest=-1,totalMin=0,totalMax=0;U mb=0;for(U a=rows;a;a&=a-1){int u=__builtin_ctz(a);U c=allow[u];for(int j=0;j<8;j++)c&=rot(cap[j].a[0],17-shift[j][u]);int n=__builtin_popcount(c);if(n<need[u])return;int l=need[u],vmin=0;for(int w=0;w<6&&l;w++){int q=min(l,__builtin_popcount(c&wb[u][w]));l-=q;vmin+=w*q;}totalMin+=vmin;if(totalMin>rem)return;l=need[u];for(int w=5;w>=0&&l;w--){int q=min(l,__builtin_popcount(c&wb[u][w]));l-=q;totalMax+=w*q;}
 int opts=binom[n][need[u]];if(opts<best){best=opts;ubest=u;mb=c;}}
 if(totalMax<rem)return;choose(rows^(1u<<ubest),ubest,need[ubest],mb,cap,rem);
 }
};
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(m(i*j)==1)invs[i]=j;for(int i=0;i<17;i++){pw[i][0]=1;for(int j=1;j<16;j++)pw[i][j]=m(i*pw[i][j-1]);}for(int p=0;p<289;p++){ALL.set(p);for(int d=0;d<18;d++){int u=d==17?x(p):m(y(p)-d*x(p));proj[d][p]=u;fibers[d][u].set(p);}}for(int p=0;p<289;p++)for(int q=0;q<289;q++)if(p!=q){dir[p][q]=x(p)==x(q)?17:m((y(p)-y(q))*invs[m(x(p)-x(q))]);assert(proj[dir[p][q]][p]==proj[dir[p][q]][q]);}
 set<S5> ss;for(int a=0;a<289;a++)if(a!=0&&a!=1&&a!=17)for(int b=a+1;b<289;b++)if(b!=0&&b!=1&&b!=17){S5 S={0,1,17,a,b};ss.insert(canon(S));}for(int a=2;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++){S5 S={0,17,a*17,b*17,c*17};ss.insert(canon1(S));}vector<S5> shapes(ss.begin(),ss.end());assert(shapes.size()==800);W nc=0,cc=0;for(auto s:shapes){bool col=true;for(int p:s)col&=x(p)*y(s[1])==y(p)*x(s[1]);if(col)cc+=mass(s,true);else nc+=mass(s,false);}assert(cc==6188&&nc==16223747904);
 for(U mask=0;mask<(1u<<18);mask++)if(__builtin_popcount(mask)==9)masks.push_back(mask);assert(masks.size()==48620);
 for(int n=0;n<18;n++)for(int k=0;k<7;k++){int a=1;for(int j=0;j<k;j++)a=a*(n-j)/(j+1);binom[n][k]=(k<=n?a:0);}
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):800;W tested=0,weight=0,fiber=0,nodes=0,sols=0;
 #pragma omp parallel for schedule(dynamic,1) reduction(+:tested,weight,fiber,nodes,sols)
 for(int i=lo;i<hi;i++){Shape sh(shapes[i]);W w=0,f=0,n=0,ss=0;for(U mask:masks){array<Bits,6>B;int target=sh.weights(mask,B);if(target<0)continue;w++;if(!sh.fiberBound(mask,B,target))continue;f++;
 Search search(sh,mask,B);search.rec(ALL17,search.initial,target);n+=search.nodes;ss+=search.sols;
 }
 tested+=masks.size();weight+=w;fiber+=f;nodes+=n;sols+=ss;
 #pragma omp critical
 {cout<<"SHAPE "<<i<<" weight "<<w<<" fiber "<<f<<" nodes "<<n<<" sols "<<ss<<" NEG";for(int p:sh.N)cout<<" "<<p;cout<<endl;}
 }
 cout<<"TOTAL "<<tested<<" weight "<<weight<<" fiber "<<fiber<<" nodes "<<nodes<<" sols "<<sols<<endl;
}
