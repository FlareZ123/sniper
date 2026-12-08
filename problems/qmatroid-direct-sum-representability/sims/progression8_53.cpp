// Exhaustive restricted quartic-ratio search for U_{2,5}(3)+U_{1,2}(3).
// K=GF(3^8), E=GF(3^4). S0={(x,x^(3^i)+omega*x^(3^j)):x in E}.
// Enumerates s5 outside E x K modulo addition of S0 and ground scalars.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int q=3,m=8,Q=6561,N=6560;
vector<uint16_t> addtab(size_t(Q)*Q); int neg[Q],lg[Q],ex[2*N],pw[m+1];
int add(int a,int b){return addtab[size_t(a)*Q+b];}
int sub(int a,int b){return add(a,neg[b]);}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[N-lg[a]];}
int power(int a,int k){return k==0?1:a?ex[(int64_t(lg[a])*k)%N]:0;}
int poly_mul(int a,int b,int mod){int c[15]={},aa[8],bb[8];for(int i=0;i<8;i++){aa[i]=a%3;a/=3;bb[i]=b%3;b/=3;}for(int i=0;i<8;i++)for(int j=0;j<8;j++)c[i+j]=(c[i+j]+aa[i]*bb[j])%3;int p[8];for(int i=0;i<8;i++){p[i]=mod%3;mod/=3;}for(int i=14;i>=8;i--)if(c[i])for(int j=0;j<8;j++)c[i-8+j]=(c[i-8+j]+(3-c[i])*p[j])%3;int out=0;for(int i=7;i>=0;i--)out=3*out+c[i];return out;}
int setup(){pw[0]=1;for(int i=1;i<=m;i++)pw[i]=pw[i-1]*3;int mod=0;for(int p=1;p<Q;p++)if(p%3){fill(lg,lg+Q,-1);int x=1,k=0;for(;k<N;k++){if(!x||lg[x]>=0)break;lg[x]=k;ex[k]=x;x=poly_mul(x,3,p);}if(k==N&&x==1){mod=p;break;}}assert(mod);for(int i=0;i<N;i++)ex[N+i]=ex[i];for(int a=0;a<Q;a++){int x=a,s=0;for(int k=0;k<8;k++){s+=(3-x%3)%3*pw[k];x/=3;}neg[a]=s;}for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;for(int i=0;i<8;i++){z+=((x%3+y%3)%3)*pw[i];x/=3;y/=3;}addtab[size_t(a)*Q+b]=z;}return mod;}
int frank(vector<int> a){int p[8]={},r=0;for(int x:a){for(int i=7;i>=0&&x;i--){int d=x/pw[i]%3;if(!d)continue;if(!p[i]){p[i]=d==1?x:neg[x];r++;break;}x=sub(x,d==1?p[i]:neg[p[i]]);}}return r;}
struct Pair{int x,y;};
Pair pa(Pair a,Pair b){return {add(a.x,b.x),add(a.y,b.y)};}
int det(Pair a,Pair b){return sub(mul(a.x,b.y),mul(a.y,b.x));}
vector<int> span(const vector<int>& a){vector<int>s{0};for(int x:a){int n=s.size();for(int i=0;i<n;i++)s.push_back(add(s[i],x));for(int i=0;i<n;i++)s.push_back(sub(s[i],x));}return s;}
bool ground(int x){return x==0||x==1||x==2;}
int canon(int x){return min(x,neg[x]);}


#include <map>
#include <cstring>
#include <omp.h>
constexpr int W=103;
struct Basis8 {int p[8]={};int rank=0;void ins(int x){for(int i=7;i>=0&&x;i--){int d=x/pw[i]%3;if(!d)continue;if(!p[i]){p[i]=d==1?x:neg[x];rank++;return;}x=sub(x,d==1?p[i]:neg[p[i]]);}}int rem(int x) const {for(int i=7;i>=0;i--)if(p[i]){int d=x/pw[i]%3;if(d)x=sub(x,d==1?p[i]:neg[p[i]]);}return x;}};
struct Dir{array<int,5> c;int p,idx,dim;};
int add4[81][81],sub4[81][81],neg4[81],lineid[81],spanidx[81*81];vector<array<int,4>> lines;
void init4(){int lp[4]={1,3,9,27};for(int a=0;a<81;a++){int x=a,s=0;for(int k=0;k<4;k++){s+=(3-x%3)%3*lp[k];x/=3;}neg4[a]=s;}for(int a=0;a<81;a++)for(int b=0;b<81;b++){int x=a,y=b,z=0;for(int k=0;k<4;k++){z+=((x%3+y%3)%3)*lp[k];x/=3;y/=3;}add4[a][b]=z;}for(int a=0;a<81;a++)for(int b=0;b<81;b++)sub4[a][b]=add4[a][neg4[b]];int n=0;for(int a=1;a<81;a++)if(a<neg4[a]){lineid[a]=lineid[neg4[a]]=n++;}assert(n==40);map<array<int,4>,int> ss;fill(spanidx,spanidx+81*81,-1);for(int a=1;a<81;a++)for(int b=1;b<81;b++)if(a!=b&&a!=neg4[b]){array<int,4> k{lineid[a],lineid[b],lineid[add4[a][b]],lineid[sub4[a][b]]};sort(k.begin(),k.end());auto [it,new0]=ss.emplace(k,ss.size());if(new0)lines.push_back(k);spanidx[a*81+b]=it->second;}assert(lines.size()==130);}
int coeffSum(const array<int,5>&c,const array<int,5>&f){int v=0;for(int j=0;j<5;j++)if(c[j])v=add(v,c[j]==1?f[j]:neg[f[j]]);return v;}
vector<Dir> dirs;vector<int> rs;
void ratio_orbits(){bool seen[Q]={};int tot=0;for(int r=1;r<Q;r++)if(power(r,81)!=r){tot++;if(seen[r])continue;rs.push_back(r);for(int k=0;k<8;k++){int s=power(r,pw[k]);for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3){int den=add(c,mul(d,s));assert(den);int v=mul(add(a,mul(b,s)),inv(den));seen[v]=true;}}}assert(tot==6480);cerr<<"ratio orbits "<<rs.size()<<"\n";for(int i=0;i<int(rs.size());i++)cerr<<i<<":"<<rs[i]<<" ";cerr<<"\n";}
struct Stats{uint64_t A=0,B=0,C13=0,C40=0,full=0,tests=0;};
int main(int argc,char**argv){int ri=argc>1?atoi(argv[1]):0,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):Q;int mode=argc>4?atoi(argv[4]):0;int mod=setup();init4();ratio_orbits();if(mode==1)return 0;assert(0<=ri&&ri<int(rs.size()));int r=rs[ri];int rpow[6]={1};for(int k=1;k<6;k++)rpow[k]=mul(rpow[k-1],r);for(int dim=1;dim<=5;dim++)for(int z=pw[dim-1];z<pw[dim];z++){int t=z;while(t%3==0)t/=3;if(t%3!=1)continue;array<int,5> c{};t=z;int idx=-1,p=0;for(int k=0;k<5;k++){c[k]=t%3;t/=3;if(c[k]){if(idx<0)idx=k;p=add(p,c[k]==1?rpow[k]:neg[rpow[k]]);}}assert(p);dirs.push_back({c,p,idx,dim});}assert(dirs.size()==121&&dirs[12].dim==3&&dirs[39].dim==4&&dirs[120].dim==5);
 vector<vector<uint16_t>> px(121,vector<uint16_t>(Q)),rpx(121,vector<uint16_t>(Q));for(int a=0;a<121;a++)for(int x=0;x<Q;x++){px[a][x]=mul(dirs[a].p,x);rpx[a][x]=mul(r,px[a][x]);}
 vector<Stats> out(hi-lo);auto st=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,1)
 for(int A=lo;A<hi;A++){
  Stats &s=out[A-lo];array<int,5> f{0,1,A,0,0};int d1=sub(A,r);Basis8 D1;D1.ins(1);D1.ins(r);D1.ins(d1);D1.ins(mul(r,d1));if(D1.rank!=4)continue;
  int fu[13];Basis8 ws[13];bool ok=true;for(int a=0;a<13;a++){auto u=dirs[a];fu[a]=coeffSum(u.c,f);for(int k=0;k<3;k++)if(k!=u.idx){int d=sub(mul(u.p,f[k]),mul(rpow[k],fu[a]));ws[a].ins(d);ws[a].ins(mul(r,d));}if(ws[a].rank!=4){ok=false;break;}}if(!ok)continue;s.A++;
  // Quotient F3^8/W_u for each direction of the three-dimensional block.
  vector<int16_t> bs(13*Q);vector<uint64_t> allow(size_t(13)*130*W);
  for(int a=0;a<13;a++){
   auto &w=ws[a];int bmap[8],freeidx[8],nf=0;for(int j=0;j<8;j++)if(!w.p[j])freeidx[nf++]=j;assert(nf==4);for(int j=0;j<8;j++){int t=w.rem(pw[j]),v=0;for(int k=3;k>=0;k--)v=3*v+t/pw[freeidx[k]]%3;bmap[j]=v;}
   uint8_t red[Q]={};for(int j=0;j<8;j++){int step=pw[j];for(int x=0;x<step;x++){red[x+step]=add4[red[x]][bmap[j]];red[x+2*step]=add4[red[x]][neg4[bmap[j]]];}}
   int b0=red[mul(rpow[3],fu[a])],b1=red[mul(rpow[4],fu[a])],c0=b1,c1=red[mul(rpow[5],fu[a])];uint64_t lm[40][W]={},valid[W]={};for(int x=0;x<Q;x++){int z0=red[px[a][x]],z1=red[rpx[a][x]];bs[a*Q+x]=spanidx[sub4[z0][b0]*81+sub4[z1][b1]];int si=spanidx[sub4[z0][c0]*81+sub4[z1][c1]];if(si>=0){uint64_t bit=uint64_t(1)<<(x&63);int w0=x>>6;valid[w0]|=bit;for(int l:lines[si])lm[l][w0]|=bit;}}
   for(int si=0;si<130;si++){auto ls=lines[si];auto *dest=&allow[(a*130+si)*W];for(int w0=0;w0<W;w0++)dest[w0]=valid[w0]&~(lm[ls[0]][w0]|lm[ls[1]][w0]|lm[ls[2]][w0]|lm[ls[3]][w0]);}
  }
  for(int B=0;B<Q;B++){
   const uint64_t* ptr[13];int a=0;for(;a<13;a++){int si=bs[a*Q+B];if(si<0)break;ptr[a]=&allow[(a*130+si)*W];}if(a<13)continue;
   int d2=sub(B,mul(r,A));Basis8 D2=D1;D2.ins(d2);D2.ins(mul(r,d2));if(D2.rank!=6)continue;s.B++;
   vector<int> cs;for(int w=0;w<W;w++){uint64_t bits=ptr[0][w]&ptr[1][w]&ptr[2][w]&ptr[3][w]&ptr[4][w]&ptr[5][w]&ptr[6][w]&ptr[7][w]&ptr[8][w]&ptr[9][w]&ptr[10][w]&ptr[11][w]&ptr[12][w];while(bits){int j=__builtin_ctzll(bits);bits&=bits-1;int C=64*w+j;assert(C<Q);s.C13++;int d3=sub(C,mul(r,B));Basis8 D3=D2;D3.ins(d3);D3.ins(mul(r,d3));if(D3.rank==8)cs.push_back(C);}}
   if(cs.empty())continue;f[3]=B;
   for(int a=13;a<40&&!cs.empty();a++){auto u=dirs[a];int fu0=coeffSum(u.c,f);Basis8 w;for(int k=0;k<4;k++)if(k!=u.idx){int d=sub(mul(u.p,f[k]),mul(rpow[k],fu0));w.ins(d);w.ins(mul(r,d));}if(w.rank!=6){cs.clear();break;}int off=mul(rpow[4],fu0);int off1=mul(r,off);int n=0;for(int C:cs){Basis8 t=w;t.ins(sub(px[a][C],off));t.ins(sub(rpx[a][C],off1));s.tests++;if(t.rank==8)cs[n++]=C;}cs.resize(n);}
   s.C40+=cs.size();for(int C:cs){f[4]=C;bool pass=true;for(int a=40;a<121;a++){auto u=dirs[a];int fu0=coeffSum(u.c,f);Basis8 w;for(int k=0;k<5;k++)if(k!=u.idx){int d=sub(mul(u.p,f[k]),mul(rpow[k],fu0));w.ins(d);w.ins(mul(r,d));}s.tests++;if(w.rank!=8){pass=false;break;}}if(pass){s.full++;
    #pragma omp critical
    {cout<<"WITNESS ratio "<<r<<" A B C "<<A<<" "<<B<<" "<<C<<"\n";cout.flush();}
   }}f[4]=0;
  }
 }
 Stats s;for(auto a:out){s.A+=a.A;s.B+=a.B;s.C13+=a.C13;s.C40+=a.C40;s.full+=a.full;s.tests+=a.tests;}cout<<"SUMMARY ratio "<<ri<<" r "<<r<<" range "<<lo<<" "<<hi<<" A "<<s.A<<" B "<<s.B<<" C13 "<<s.C13<<" C40 "<<s.C40<<" full "<<s.full<<" tests "<<s.tests<<"\n";cerr<<"seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";
}
