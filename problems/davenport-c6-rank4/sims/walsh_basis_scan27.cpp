// Independent Walsh-coordinate two-basis contraction census over F5.
// Ahat_i=e_i; Bhat_i=columns b_i; Z_i=T(Chat_i,-,-).
// G2/G3 and Fourier G4 Q/R equivalent to the physical 56 equations.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;
struct F{U a,b,c;};
F add5(F x,F y){U s=x.a^y.a,t=x.a&y.a,u=x.b^y.b,v=x.b&y.b,w=u^t,k=v|(u&t);U j=x.c^y.c,l=j^k,h=(x.c&y.c)|(j&k);U ge=h|(l&(w|s)),bor=ge&~s;return {s^ge,w^bor,l^ge^(bor&~w)};}
F times(F x,int n){F r{};for(int i=0;i<n;i++)r=add5(r,x);return r;}
F sh(F x,int n){return {x.a<<n,x.b<<n,x.c<<n};}
F join(F x,F y){assert(!((x.a|x.b|x.c)&(y.a|y.b|y.c)));return {x.a|y.a,x.b|y.b,x.c|y.c};}
int at(F x,int i){return ((x.a>>i)&1)+2*((x.b>>i)&1)+4*((x.c>>i)&1);}
F bit(int x,int i){return {(U)(x&1)<<i,(U)((x>>1)&1)<<i,(U)((x>>2)&1)<<i};}
constexpr U MASK=(1ULL<<40)-1;
struct Sys{F p[40][5];U used=0;
 bool add(F r){for(;;){U z=(r.a|r.b|r.c)&MASK;if(!z)return at(r,40)==0;int j=__builtin_ctzll(z),v=at(r,j);if(!(used>>j&1)){static constexpr int inv[]={0,1,3,2,4};F f=times(r,inv[v]);p[j][4]=f;p[j][3]=add5(f,f);p[j][2]=add5(p[j][3],f);p[j][1]=add5(p[j][2],f);used|=1ULL<<j;return true;}r=add5(r,p[j][v]);}}
};
array<array<int,4>,625> V;uint16_t ad[625][625],sc[5][625];F bil[625][625];int pi[4][4],E[]={1,5,25,125};
int code(array<int,4> v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
int chi(int i,int j){return __builtin_parity(i&j)?-1:1;}
struct G{array<int,4> p;array<uint16_t,625> map;};vector<G> group;vector<int> reps;
uint16_t canonical_sign[625];int sign[625];
void prep(){for(int a=0;a<5;a++)for(int b=0;b<5;b++)assert(at(add5(bit(a,0),bit(b,0)),0)==(a+b)%5);for(int i=0;i<625;i++){int v=i;for(auto&j:V[i]){j=v%5;v/=5;}}int k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)pi[i][j]=pi[j][i]=k++;
 for(int i=0;i<625;i++){for(int k=0;k<5;k++){array<int,4>w;for(int h=0;h<4;h++)w[h]=k*V[i][h]%5;sc[k][i]=code(w);}for(int j=0;j<625;j++){array<int,4>w;for(int h=0;h<4;h++)w[h]=(V[i][h]+V[j][h])%5;ad[i][j]=code(w);int z[10]={};for(int h=0;h<4;h++)for(int k=0;k<4;k++)z[pi[h][k]]+=V[i][h]*V[j][k];F r{};for(int h=0;h<10;h++)r=join(r,bit(z[h]%5,h));bil[i][j]=r;}}
 for(int i=0;i<625;i++){canonical_sign[i]=min(i,(int)sc[4][i]);sign[i]=i==canonical_sign[i]?1:4;}
 array<int,4> p={0,1,2,3};do{for(int a=0;a<4;a++){G g;g.p=p;for(int x=0;x<625;x++){array<int,4>w;for(int i=0;i<4;i++)w[i]=(chi(i,a)==1?V[x][p[i]]:4*V[x][p[i]]%5);g.map[x]=code(w);}group.push_back(g);}}while(next_permutation(p.begin()+1,p.end()));assert(group.size()==24);
 for(int i=1;i<625;i++){bool ok=true;for(auto&g:group)if(g.map[i]<i)ok=false;if(ok)reps.push_back(i);}
}
// Check the known prefix against any row transformation fixing b0; minimize col signs.
bool canon(const int*b,int n,const vector<const G*>&stab){for(auto*g:stab){int v[4],sg[4]={1,1,1,1};bool same=true;for(int j=1;j<n;j++){int k=g->p[j];if(k>=n)break;int z=g->map[b[k]];if(j<=2){v[j]=canonical_sign[z];sg[j]=sign[z];}else v[j]=sc[sg[1]*sg[2]%5][z];if(v[j]<b[j])return false;if(v[j]>b[j]){same=false;break;}}(void)same;}return true;}
F prefix[4][625][8];int lens[]={4,8,8,8};
void makeprefix(int b0){for(int j=0;j<4;j++)for(int b=1;b<625;b++)for(int k=0;k<4;k++){
 prefix[j][b][k]=join(sh(bil[E[k^j]][b],10*k),bit(j==0&&k==0?3:0,40));if(j){F z=add5(bil[E[k^j]][E[k^j]],bil[b][b]);z=add5(z,times(add5(bil[E[k]][E[k]],bil[b0][b0]),4));prefix[j][b][4+k]=join(sh(z,10*k),bit(k==0?4:0,40));}}}
bool pre(Sys&s,int j,int b){for(int k=0;k<lens[j];k++)if(!s.add(prefix[j][b][k]))return false;return true;}
bool finish(Sys&s,const int*b){
 // R: for each ell != 0, d perpendicular; the two complementary Walsh pairs.
 for(int e=1;e<4;e++){int d=0,u=0,v=0;for(int i=1;i<4;i++){if(chi(e,i)==1)d=i;if(i!=e){if(!u)u=i;else v=i;}}F a=add5(bil[E[0]][E[e]],times(bil[E[u]][E[v]],4));F q=add5(bil[b[0]][b[e]],times(bil[b[u]][b[v]],4));F qn=times(q,4);for(int k=0;k<4;k++)if(!s.add(join(sh(a,10*k),sh(chi(k,d)==1?qn:q,10*(k^e)))))return false;}
 // W diagonal-shift orbit sums.
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){F r=bit(j==0&&k==0?1:0,40);for(int h=0;h<4;h++)r=join(r,sh(bil[E[h]][b[j^h]],10*(k^h)));if(!s.add(r))return false;}return true;
}
int det3(const array<int,4>&a,const array<int,4>&b,const array<int,4>&c,int omit){int J[3],n=0;for(int i=0;i<4;i++)if(i!=omit)J[n++]=i;int i=J[0],j=J[1],k=J[2];return (a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i]));}
uint8_t outside[625][625];void prepoutside(){for(int n=1;n<625;n++)for(int x=1;x<625;x++){int z=0;for(int i=0;i<4;i++)z+=V[n][i]*V[x][i];outside[n][x]=z%5!=0;}}
struct Count{U pair=0,triple=0,all=0,pref=0,pass=0,assign=0;array<U,41> dims{};};
Count run(int b0,int start,int stop,ostream&out){vector<const G*>stab;for(auto&g:group)if(g.map[b0]==b0)stab.push_back(&g);makeprefix(b0);Count n;Sys s;assert(pre(s,0,b0));U root=s.used;int b[4]={b0,0,0,0};
 for(b[1]=max(start,1);b[1]<min(stop,625);b[1]++){if(b[1]!=canonical_sign[b[1]]||!canon(b,2,stab))continue;bool dep=false;for(int k=1;k<5;k++)dep|=sc[k][b0]==b[1];if(dep)continue;s.used=root;if(!pre(s,1,b[1]))continue;n.pair++;U m1=s.used;bool plane[625]={};for(int i=0;i<5;i++)for(int j=0;j<5;j++)plane[ad[sc[i][b0]][sc[j][b[1]]]]=true;
  for(b[2]=1;b[2]<625;b[2]++){if(b[2]!=canonical_sign[b[2]]||plane[b[2]]||!canon(b,3,stab))continue;s.used=m1;if(!pre(s,2,b[2]))continue;n.triple++;U m2=s.used;array<int,4>normal;for(int i=0;i<4;i++){int x=(i%2?-1:1)*det3(V[b0],V[b[1]],V[b[2]],i);normal[i]=(x%5+5)%5;}int nn=code(normal);assert(nn);
   for(b[3]=1;b[3]<625;b[3]++){if(!outside[nn][b[3]]||!canon(b,4,stab))continue;n.all++;s.used=m2;if(!pre(s,3,b[3]))continue;n.pref++;if(!finish(s,b))continue;n.pass++;int d=40-__builtin_popcountll(s.used);n.dims[d]++;U v=1;for(int i=0;i<d;i++){assert(v<=UINT64_MAX/5);v*=5;}n.assign+=v;out<<b0<<" "<<b[1]<<" "<<b[2]<<" "<<b[3]<<" "<<40-d<<"\n";
   }
  }
 }return n;
}
int main(int argc,char**argv){prep();if(argc==1){cout<<"reps "<<reps.size()<<"\n";for(int i:reps)cout<<i<<" ";cout<<"\n";return 0;}assert(argc==5);prepoutside();int b0=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]);assert(find(reps.begin(),reps.end(),b0)!=reps.end());ofstream out(argv[4]);assert(out);auto n=run(b0,lo,hi,out);cout<<b0<<" "<<lo<<" "<<hi<<" pairs "<<n.pair<<" triples "<<n.triple<<" final "<<n.all<<" prefix "<<n.pref<<" pass "<<n.pass<<" assignments "<<n.assign<<" dims";for(int i=0;i<41;i++)if(n.dims[i])cout<<" "<<i<<":"<<n.dims[i];cout<<endl;}
