// Independent aligned-subpencil census for beta=4, Agent31, 2026-12-07.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <algorithm>
using namespace std;
using M=uint16_t;
int m[16][16],iv[16],sq[16],tr[16],pj[256],pH[16],hcontains[65536],project[17][256],eval[17][65536];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=0x13;}return z;}
int e(int a,int b,int c,int d,int x,int y){return (m[a][x]^m[b][y])|((m[c][x]^m[d][y])<<4);}
int proj(int v){assert(v);return v>>4 ? 1+m[v&15][iv[v>>4]]:0;}
int quotient(int p,int v){return p? (v&15)^m[p-1][v>>4] : v>>4;}
int eval4(const int vs[4], int a){int r=0;while(a){int i=__builtin_ctz((unsigned)a);r^=vs[i];a^=1<<i;}return r;}
int enc(int a,int b,int c,int d){return a|(b<<4)|(c<<8)|(d<<12);}
int det[65536],inv[65536];
int matmul(int a,int b){int x=a&15,y=a>>4&15,z=a>>8&15,w=a>>12;int r=b&15,s=b>>4&15,t=b>>8&15,u=b>>12;return enc(m[x][r]^m[y][t],m[x][s]^m[y][u],m[z][r]^m[w][t],m[z][s]^m[w][u]);}
uint32_t wedge(int a,int b){uint32_t r=0;int k=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++,k++)if((((a>>i)&(b>>j))^((a>>j)&(b>>i)))&1)r|=1u<<k;return r;}
int sc(int a,int x){return m[a][x&15]|(m[a][x>>4]<<4);}
int evvec(int C,int t){return e(C&15,C>>4&15,C>>8&15,C>>12,t&15,t>>4);}
// Returns output-line mask for which quotient image is contained in some scalar H plane. Also records compatible planes for each output.
struct Opt{int p,h;};
struct Opts{int n=0;array<Opt,5> v;}; // each output needs >=3 nonzero vectors of 15, at most 5
Opts options(const int vs[4],int excluded){int cnt[17]{};int vv[16]{};for(int a=1;a<16;a++){int i=__builtin_ctz((unsigned)a);int v=vv[a]=vv[a^(1<<i)]^vs[i];assert(v);cnt[pj[v]]++;}Opts r;for(int p=0;p<17;p++)if(p!=excluded&&cnt[p]>=3){int h=32767;for(int i=0;i<4;i++)h&=pH[project[p][vs[i]]];if(h){assert(r.n<5);r.v[r.n++]={p,h};}}
 return r;}
// augmenting path matcher
bool aug(int a,const Opts opts[17],int match[17],int &seen){for(int j=0;j<opts[a].n;j++){int i=opts[a].v[j].p;if(seen>>i&1)continue;seen|=1<<i;if(match[i]<0||aug(match[i],opts,match,seen)){match[i]=a;return true;}}return false;}
struct Rep {int c; array<array<M,5>,17> h;};
uint64_t checked[2]{},ok[2]{},matchok[2]{},scalar[2]{},repcount[2]{},ext[2]{},full[2]{},pass[2]{},commute[2]{};
bool moment(const int U[64]){for(int x=1;x<256;x++)if(__builtin_popcount((unsigned)x)<=2){uint32_t z=0;for(int j=1;j<64;j++){int D=inv[U[j]],y=evvec(D,x);z^=wedge(y,sc(2,y));}if(z!=wedge(x,sc(4,x)))return false;}return true;}
void extend(int type,const Opts opts[17],const int B[4]){int U0[16]{};for(int a=1;a<16;a++)U0[a]=eval4(B,a);array<int,17> order;for(int t=0;t<17;t++)order[t]=t;sort(order.begin(),order.end(),[&](int a,int b){return opts[a].n<opts[b].n;});
 for(int l=1;l<=(type?15:1);l++){
  vector<Rep> reps[2];bool allowed[3][64]{};int labs[3]={l,m[l][2],m[l][3]};
  for(int j=0;j<3;j++)for(int v=0;v<64;v++){
    int a=type?labs[j]:0,c=type?0:labs[j],b=v&15,d=a^(v>>4);int C=enc(a,b,c,d);bool yes=true;
    for(int u:U0)if(!det[C^u]){yes=false;break;}if(!yes)continue;
    if(j==2){allowed[j][v]=true;continue;}
    Rep R;R.c=v;
    for(int t:order){int e=eval[t][C];bool some=false;for(int k=0;k<opts[t].n;k++){auto o=opts[t].v[k];M h=o.h&pH[project[o.p][e]];R.h[t][k]=h;some|=h!=0;}if(!some){yes=false;break;}}
    if(yes){reps[j].push_back(R);repcount[type]++;}
  }
  if(reps[0].empty()||reps[1].empty())continue;
  for(auto &A:reps[0])for(auto &B1:reps[1])if(allowed[2][A.c^B1.c]){ext[type]++;bool good=true;int used=0;for(int t:order){int pos=-1;for(int k=0;k<opts[t].n;k++)if(A.h[t][k]&B1.h[t][k]){assert(pos<0);pos=opts[t].v[k].p;}if(pos<0||(used>>pos&1)){good=false;break;}used|=1<<pos;}if(!good)continue;full[type]++;
   int C1=enc(type?labs[0]:0,A.c&15,type?0:labs[0],(type?labs[0]:0)^(A.c>>4));int C2=enc(type?labs[1]:0,B1.c&15,type?0:labs[1],(type?labs[1]:0)^(B1.c>>4));int U[64];for(int i=0;i<64;i++)U[i]=U0[i&15]^((i&16)?C1:0)^((i&32)?C2:0);
   if(!moment(U))continue;pass[type]++;int G[6]={B[0],B[1],B[2],B[3],C1,C2};int Gi=inv[G[0]];for(int &g:G)g=matmul(g,Gi);bool comm=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(matmul(G[i],G[j])!=matmul(G[j],G[i]))comm=false;if(comm)commute[type]++;else printf("NONCOMMUTING type=%d\n",type);
   printf("PASS type=%d B0=%04x B1=%04x B2=%04x B3=%04x C1=%04x C2=%04x comm=%d\n",type,B[0],B[1],B[2],B[3],C1,C2,comm);
  }
 }
}
int main(){for(int a=0;a<16;a++){for(int b=0;b<16;b++)m[a][b]=mul(a,b);sq[a]=m[a][a];if(a)for(int b=1;b<16;b++)if(m[a][b]==1)iv[a]=b;int r=a,t=a;for(int i=0;i<3;i++){t=mul(t,t);r^=t;}tr[a]=r;}for(int v=1;v<256;v++)pj[v]=proj(v);for(int i=0;i<17;i++)for(int v=0;v<256;v++)project[i][v]=quotient(i,v);for(int l=1;l<16;l++)for(int h:{0,l,m[l][2],m[l][3]})pH[h]|=1<<(l-1);for(int C=0;C<65536;C++){int a=C&15,b=C>>4&15,c=C>>8&15,d=C>>12;det[C]=m[a][d]^m[b][c];if(det[C]){int D=iv[det[C]];inv[C]=enc(m[D][d],m[D][b],m[D][c],m[D][a]);}for(int p=0;p<17;p++)eval[p][C]=e(a,b,c,d,p?p-1:1,p?1:0);}
 vector<int> bs;for(int bb=0;bb<65536;bb++){int B[4];for(int i=0;i<4;i++)B[i]=(bb>>(4*i))&15;int v=0;for(int a=1;a<16;a++)if(eval4(B,a)==0){v=1;break;}if(!v)bs.push_back(bb);}printf("invertible B=%zu\n",bs.size());
 for(int type=0;type<2;type++)for(int T=0;T<256;T++){
 int a[4],d[4];for(int i=0;i<4;i++){a[i]=1<<i;d[i]=((T>>(2*i))&3)^(type?0:a[i]);}if(!type){bool ok=true;for(int i=1;i<16;i++)if(!eval4(d,i)){ok=false;break;}if(!ok)continue;}
 for(int bb=0;bb<65536;bb++){
  if(type&&!binary_search(bs.begin(),bs.end(),bb))continue;
  int B[4];for(int i=0;i<4;i++)B[i]=(bb>>(4*i))&15;
  checked[type]++;
  int G[4];for(int i=0;i<4;i++)G[i]=type?enc(0,B[i],a[i],d[i]):enc(a[i],B[i],0,d[i]);
  Opts opts[17];opts[0].n=1;opts[0].v[0]={type,32767};
  bool yes=true;for(int p=1;p<17;p++){
    int vs[4];for(int i=0;i<4;i++)vs[i]=eval[p][G[i]];
    opts[p]=options(vs,type);if(!opts[p].n){yes=false;break;}
  }if(!yes)continue;ok[type]++;
  int mt[17];fill(mt,mt+17,-1);for(int p=0;p<17;p++){int seen=0;if(!aug(p,opts,mt,seen)){yes=false;break;}}if(!yes)continue;matchok[type]++;
  bool sc=true;for(int i=0;i<4;i++)if(B[i]!=m[B[0]][a[i]]||d[i]!=m[d[0]][a[i]])sc=false;
  if(sc)scalar[type]++; // still extend scalar case as a cross-check; proof handles independently.
  extend(type,opts,G);
 }
 if(T%32==31){fprintf(stderr,"type=%d T=%02x match=%llu full=%llu pass=%llu\n",type,T,(unsigned long long)matchok[type],(unsigned long long)full[type],(unsigned long long)pass[type]);}
 }
 for(int t=0;t<2;t++)printf("type=%d checked=%llu local=%llu matching=%llu scalar=%llu reps=%llu ext=%llu full=%llu pass=%llu commute=%llu\n",t,(unsigned long long)checked[t],(unsigned long long)ok[t],(unsigned long long)matchok[t],(unsigned long long)scalar[t],(unsigned long long)repcount[t],(unsigned long long)ext[t],(unsigned long long)full[t],(unsigned long long)pass[t],(unsigned long long)commute[t]);
}
