// Exact residual search for the marked (2,2,2) high profile.
// High odd labels independent; normalize to e1,e2,e3. A fourth active
// label is e4. Enumerate the remaining six active labels by CRT covers.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <map>
#include <set>
#include <immintrin.h>
using namespace std;
using Mask=array<uint64_t,10>;using Vec=array<int,4>;using State=array<int,3>;using P=array<unsigned char,625>;
const int N=625;int pw[]={1,5,25,125,625,3125,15625};
array<unsigned char,6> digits[15625],counts[4096];unsigned char dotv[15625][4096],support[4096];
int a4[N][4],ad[N][N],neg[N],mul[5][N],proj[N];
vector<vector<int>>classes;vector<int>good;vector<vector<array<int,12>>>profiles;
int m[12],num[12],req[4096],weight[4096],mark=0;int id0;
int moncap[10][625],nmon[10];const int CAP[4]={2,2,2,3};const int TOP=2+2*5+2*25+3*125;
long long tested=0,covers=0,top_pass=0,terminal=0,stages[6]{},linear_reject[6]{},domain_reject[6]{};
int mod(int x){x%=5;return x<0?x+5:x;}int xorcode(int mask){int b=0;for(int i=0;i<12;i++)if(mask>>i&1)b^=i+4;return b;}
void init(){
 for(int x=0;x<15625;x++){int z=x;for(int j=0;j<6;j++){digits[x][j]=z%5;z/=5;}}
 for(int r=0;r<4096;r++)for(int j=0;j<6;j++){counts[r][j]=(r>>(2*j))&3;if(counts[r][j])support[r]|=1<<j;}
 
 for(int x=0;x<N;x++){int z=x,d=0;bool fits=true;for(int j=0;j<4;j++){a4[x][j]=z%5;z/=5;d+=a4[x][j];if(a4[x][j]>CAP[j])fits=false;}if(fits)moncap[d][nmon[d]++]=x;}
 for(int x=0;x<N;x++)for(int r=0;r<5;r++){int z=0;for(int j=0;j<4;j++)z+=mod(r*a4[x][j])*pw[j];mul[r][x]=z;}for(int x=0;x<N;x++){neg[x]=mul[4][x];for(int y=0;y<N;y++){int z=0;for(int j=0;j<4;j++)z+=mod(a4[x][j]+a4[y][j])*pw[j];ad[x][y]=z;}}
 fill(proj,proj+N,-1);int pc=0;for(int x=1;x<N;x++)if(proj[x]<0){for(int r=1;r<5;r++)proj[mul[r][x]]=pc;pc++;}assert(pc==156);
 int W[16]{};for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
 map<int,vector<int>>C;for(int x=0;x<4096;x++)if(__builtin_popcount(x)==3){int key=x;for(int w:W)key=min(key,x^w);C[key].push_back(x);}for(auto&c:C){classes.push_back(c.second);if(c.second.size()==1)good.push_back(c.second[0]);}assert(classes.size()==116&&good.size()==28);
}
void loadProfiles(const char*path){ifstream in(path);int n;while(in>>n){vector<array<int,12>>o(n);for(auto&d:o)for(int&i:d)in>>i;profiles.push_back(o);}assert(profiles.size()==322);}
void setupReq(){for(int s=0;s<4096;s++){int w=0;for(int i=0;i<12;i++)if(s>>i&1)w+=m[i];weight[s]=w;int best=0;for(int x:good)best=max(best,__builtin_popcount(x&s));req[s]=(w+best+3)/4;if(w>=7)req[s]=max(req[s],3);if(w>=10)req[s]=4;}
 for(auto&o:profiles){bool ok=true;for(int i=0;i<12;i++)if(o[0][i]+m[i]<0||o[0][i]>m[i]+1-(i==mark)){ok=false;break;}if(!ok)continue;for(int s=0;s<4096;s++){int b=99;for(auto&d:o){int z=0;for(int i=0;i<12;i++)if(s>>i&1)z+=d[i];b=min(b,z);}req[s]=max(req[s],(weight[s]+b+3)/4);}}
}
P multiply(const P&A,int d,int y){P B{};for(int k=0;k<nmon[d];k++){int x=moncap[d][k];if(A[x])for(int j=0;j<4;j++)if(a4[y][j]&&a4[x][j]<CAP[j])B[x+pw[j]]=(B[x+pw[j]]+A[x]*a4[y][j])%5;}return B;}
bool complete(const vector<int>&cl,int known){for(int x:cl)if(x&~known)return false;return true;}
bool usable(const vector<int>&cl){if(cl.size()==1)return true;for(int x:cl)if(x&1)return false;return true;}
int rankSmall(vector<int>v){int A[4][4]{},piv=0;for(int x:v){int r[4];copy(a4[x],a4[x]+4,r);for(int j=0;j<4;j++)if(r[j]){if(!A[j][j]){int k[]={0,1,3,2,4};for(int l=j;l<4;l++)A[j][l]=mod(r[l]*k[r[j]]);piv++;break;}int a=r[j];for(int l=j;l<4;l++)r[l]=mod(r[l]-a*A[j][l]);}}return piv;}
// Check the known product and all complete cubic/singleton rows in a
// homogeneous residual factor of degree rem. No factorization assumption.
bool topLinear(const array<int,12>&ys,int known,int basis,int rem){int d=6-rem;assert(d>=0&&rem>=0);P A{};A[0]=1;int k=0;for(int i=0;i<12;i++)if((known>>i&1)&&!(basis>>i&1))A=multiply(A,k++,ys[i]);assert(k==d);bool nz=false;for(int i=0;i<nmon[d];i++)nz|=A[moncap[d][i]]!=0;if(!nz)return false;
 int n=nmon[rem];assert(n<=20);unsigned char E[20][21]{};bool piv[20]{};int inv[]={0,1,3,2,4};auto insert=[&](unsigned char*r){for(int i=0;i<n;i++)if(r[i]){if(!piv[i]){int c=inv[r[i]];for(int j=i;j<=n;j++)E[i][j]=r[j]*c%5;piv[i]=true;return true;}int c=r[i];for(int j=i;j<=n;j++)r[j]=(r[j]+5-c*E[i][j]%5)%5;}return !r[n];};
 for(auto&cl:classes){if(!usable(cl)||!complete(cl,known))continue;unsigned char row[21]{};row[n]=3;for(int x:cl){P B=A;int t=d;for(int i=0;i<12;i++)if(x>>i&1)B=multiply(B,t++,ys[i]);for(int i=0;i<n;i++)row[i]=(row[i]+B[TOP-moncap[rem][i]])%5;}if(rem==0&&row[0]!=3)return false;if(!insert(row))return false;}
 for(int i=0;i<12;i++)if((known>>i&1)&&!(basis>>i&1)){P B=A;for(int j=0;j<3;j++)B=multiply(B,d+j,ys[i]); // e1,e2,e3 cubes vanish; e4 cube subtract
  for(int j=0;j<nmon[d];j++){int x=moncap[d][j];if(!a4[x][3])B[x+375]=mod(B[x+375]-a4[ys[i]][3]*A[x]);}
  unsigned char row[21]{};row[n]=mod(1-a4[ys[i]][0]-a4[ys[i]][1]-a4[ys[i]][2]-a4[ys[i]][3]);for(int j=0;j<n;j++)row[j]=B[TOP-moncap[rem][j]];if(rem==0&&row[0]!=row[n])return false;if(!insert(row))return false;
 }return true;}
// Independent literal zero-sum-prefix check and completion. No cubic
// criterion is used to accept a sequence; full actual group sums are checked.
int addg(int a,int b){return ((a/N)^(b/N))*N+ad[a%N][b%N];}
void finish(array<int,12>ys,int active){vector<int>S{0};bool seen[10000]{};seen[0]=true;for(int i=0;i<12;i++)if(active>>i&1){int v=(i+4)*N+ys[i],len=S.size(),z=0;for(int r=1;r<=num[i];r++){z=addg(z,v);for(int j=0;j<len;j++){int t=addg(z,S[j]);if(!t)return;if(!seen[t]){seen[t]=true;S.push_back(t);}}}}
 int a=-1,b=-1;for(int i=0;i<12;i++)if(!(active>>i&1)){if(a<0)a=i;else b=i;}assert(a>=0&&b>=0&&num[a]==1&&num[b]==1);vector<int>D,E;for(int v=1;v<N;v++){if(!seen[(a+4)*N+neg[v]])D.push_back(v);if(!seen[(b+4)*N+neg[v]])E.push_back(v);}for(int u:D)for(int v:E)if(!seen[((a+4)^(b+4))*N+neg[ad[u][v]]]){ys[a]=u;ys[b]=v;int sum=0;for(int i=0;i<12;i++)sum=ad[sum][mul[num[i]%5][ys[i]]];int z=neg[sum];if(!z||z==ys[mark])continue;terminal++;cout<<"SOLUTION "<<id0<<" outlier "<<z;for(int x:ys)cout<<' '<<x;cout<<endl;}
}
// Domain propagation in the full group, with the four normalized basis
// types already represented by their complete subset sum set.
Mask tab[12][10000],linmask[625][5],allowed[4][16][625];
int markbasis,baseg[4],bm,actmask,assigned;array<int,12>ys;
vector<int>lines,incP[156],incH[156];vector<array<int,6>>planes;int pmask[806],hmask[156],lmask[156];
long long nodes[13]{},tried[13]{},domrej[13]{},caprej[13]{},linrej[13]{},derivrej[13]{};uint32_t seenstamp[10000],stamp=0;
void setbit(Mask&x,int i){x[i>>6]|=1ull<<(i&63);}void clrbit(Mask&x,int i){x[i>>6]&=~(1ull<<(i&63));}bool getbit(const Mask&x,int i){return (x[i>>6]>>(i&63))&1;}
int pop(const Mask&a){int s=0;for(uint64_t u:a)s+=__builtin_popcountll(u);return s;}
bool inter(Mask&a,const Mask&b){uint64_t z=0;for(int i=0;i<10;i++){a[i]&=b[i];z|=a[i];}return z!=0;}
Mask allmask(){Mask a{};for(int i=1;i<625;i++)setbit(a,i);return a;}
void geometry(){lines.resize(156);for(int y=1;y<625;y++)if(!lines[proj[y]])lines[proj[y]]=y;set<array<int,6>>ss;for(int i=0;i<156;i++)for(int j=i+1;j<156;j++){array<int,6>a; a[0]=i;for(int r=0;r<5;r++)a[r+1]=proj[ad[lines[j]][mul[r][lines[i]]]];sort(a.begin(),a.end());ss.insert(a);}for(auto a:ss){int k=planes.size();planes.push_back(a);for(int l:a)incP[l].push_back(k);}assert(planes.size()==806);
 for(int l=0;l<156;l++)for(int h=0;h<156;h++){int s=0;for(int i=0;i<4;i++)s+=a4[lines[l]][i]*a4[lines[h]][i];if(s%5==0)incH[l].push_back(h);}for(int i=0;i<156;i++){assert(incP[i].size()==31&&incH[i].size()==31);}
 for(int a=0;a<625;a++)for(int y=1;y<625;y++){int z=0;for(int j=0;j<4;j++)z+=a4[a][j]*a4[y][j];setbit(linmask[a][z%5],y);}
}
bool affinePlane(int s,int y){int b=0;for(int h=0;h<12;h++)if(s>>h&1&&proj[ys[h]]!=proj[y]){b=ys[h];break;}if(!b){for(int h=0;h<12;h++)if(s>>h&1&&ys[h]!=y)return false;return true;}int v[5];for(int c=0;c<5;c++)v[c]=ad[mul[c][y]][mul[mod(1-c)][b]];for(int h=0;h<12;h++)if(s>>h&1&&find(v,v+5,ys[h])==v+5)return false;return true;}
bool capacity(int g,int y){int l=proj[y],bit=1<<g,s=lmask[l]|bit;if(req[s]>1)return false;if(weight[s]>=2)for(int h=0;h<12;h++)if(lmask[l]>>h&1&&ys[h]!=y)return false;for(int p:incP[l]){s=pmask[p]|bit;if(req[s]>2)return false;if(weight[s]>=6&&!affinePlane(pmask[p],y))return false;}for(int h:incH[l])if(req[hmask[h]|bit]>3)return false;for(int h=0;h<12;h++)if(assigned>>h&1){if(ys[h]==neg[y]||(h/4==g/4&&proj[ys[h]]==l&&ys[h]!=y))return false;}return true;}
void put(int g,int y){int l=proj[y],bit=1<<g;assert(!(assigned&bit));assigned|=bit;ys[g]=y;lmask[l]|=bit;for(int p:incP[l])pmask[p]|=bit;for(int h:incH[l])hmask[h]|=bit;}
void unput(int g){int l=proj[ys[g]],bit=1<<g;assert(assigned&bit);assigned^=bit;ys[g]=0;lmask[l]^=bit;for(int p:incP[l])pmask[p]^=bit;for(int h:incH[l])hmask[h]^=bit;}
void setupDom(array<Mask,12>&D){vector<int>B{0};for(int i=0;i<4;i++){int g=baseg[i],v=(g+4)*625+pw[i],z=0,len=B.size();for(int r=1;r<=num[g];r++){z=addg(z,v);for(int j=0;j<len;j++)B.push_back(addg(B[j],z));}}bool forbid[10000]{};for(int b:B){int v=(b/625)*625+neg[b%625];assert(!forbid[v]);forbid[v]=true;}Mask all=allmask();for(int b=0;b<16;b++)for(int z=0;z<625;z++)for(int r=1;r<=3;r++)allowed[r][b][z]=all;
 for(int b=0;b<16;b++)for(int v=0;v<625;v++)if(forbid[b*625+v])for(int z=0;z<625;z++){int a=ad[v][neg[z]];clrbit(allowed[1][b][z],a);clrbit(allowed[2][b][z],mul[3][a]);clrbit(allowed[3][b][z],mul[2][a]);}
 for(int g=0;g<12;g++)if(!(bm>>g&1)){for(int s=0;s<10000;s++){int b=s/625,z=s%625;Mask a=allowed[1][b^(g+4)][z];if(num[g]>=2)inter(a,allowed[2][b][z]);if(num[g]>=3)inter(a,allowed[3][b^(g+4)][z]);tab[g][s]=a;}D[g]=tab[g][0];for(int y=1;y<625;y++)if(getbit(D[g],y)&&(!capacity(g,y)||(m[g]&&g<baseg[3]&&a4[y][3])))clrbit(D[g],y);}
}
// Linear relaxation using all feasible punctured profiles whose unknown
// factors have unchanged exponents. For residual degree <=2 the residual
// polynomial is the ordinary (untruncated) homogeneous polynomial.
struct PR{vector<array<int,12>> ex;};vector<PR>pr[4096];int fullmon[17][625],fulln[17];
void fullsetup(){for(int x=0;x<625;x++){int d=0;for(int j=0;j<4;j++)d+=a4[x][j];fullmon[d][fulln[d]++]=x;}}
P fullmul(const P&A,int d,int y){P B{};for(int k=0;k<fulln[d];k++){int x=fullmon[d][k];if(A[x])for(int j=0;j<4;j++)if(a4[y][j]&&a4[x][j]<4)B[x+pw[j]]=(B[x+pw[j]]+A[x]*a4[y][j])%5;}return B;}
void setupPR(){for(auto&v:pr)v.clear();for(auto&o:profiles){bool ok=true;for(int i=0;i<12;i++)if(o[0][i]+m[i]<0||o[0][i]>m[i]+1-(i==0))ok=false;if(!ok)continue;int changed=0;for(auto&d:o)for(int i=0;i<12;i++)if(d[i])changed|=1<<i;for(int todo=0;todo<4096;todo++){if(todo&~(actmask^bm)||__builtin_popcount((unsigned)todo)>2||(todo&changed))continue;int known=actmask^todo;if(changed&~known)continue;PR x;for(auto&d:o){array<int,12>e;for(int i=0;i<12;i++)e[i]=m[i]+d[i]-((todo>>i&1)?m[i]:0);x.ex.push_back(e);}pr[todo].push_back(move(x));}}
 for(auto&v:pr)sort(v.begin(),v.end(),[](auto&a,auto&b){return a.ex.size()<b.ex.size();});}
// Build actual full product for one term by extracting its basis powers.
// This handles negative delta on the normalized basis, unlike the usual
// residual cubic relaxation.
array<int,10> profileRow(const PR&r,int rem){array<int,10>row{};for(auto&e:r.ex){P A{};int x=0,d=0;for(int i=0;i<4;i++){if(e[baseg[i]]>4){x=-1;break;}x+=e[baseg[i]]*pw[i];d+=e[baseg[i]];}if(x<0)continue;A[x]=1;for(int i=0;i<12;i++)if(!(bm>>i&1)&&e[i]){assert(assigned>>i&1);for(int j=0;j<e[i];j++)A=fullmul(A,d++,ys[i]);}assert(d==16-rem);for(int j=0;j<fulln[rem];j++)row[j]=(row[j]+A[624-fullmon[rem][j]])%5;}return row;}
// Ordinary complete class rows plus unbalanced punctured profiles, over
// the same degree-rem polynomial. Return exact affine echelon.
struct Sys{int n,rank=0;uint8_t E[10][11]{};bool piv[10]{};bool add(array<int,10>r,int b){int inv[]={0,1,3,2,4};for(int i=0;i<n;i++)if(r[i]){if(!piv[i]){int k=inv[r[i]];for(int j=i;j<n;j++)E[i][j]=r[j]*k%5;E[i][n]=b*k%5;piv[i]=true;rank++;return true;}int k=r[i];for(int j=i;j<n;j++)r[j]=mod(r[j]-k*E[i][j]);b=mod(b-k*E[i][n]);}return b==0;}};
bool makeSys(const P&A,int d,int todo,Sys&sys){int rem=__builtin_popcount((unsigned)todo);assert(rem<=2);sys.n=fulln[rem];for(auto&cl:classes){if(!usable(cl)||!complete(cl,assigned))continue;array<int,10>row{};for(int x:cl){P B=A;int t=d;for(int i=0;i<12;i++)if(x>>i&1)B=multiply(B,t++,ys[i]);for(int i=0;i<sys.n;i++)row[i]=(row[i]+B[TOP-fullmon[rem][i]])%5;}if(!sys.add(row,3))return false;}
 for(int g=0;g<12;g++)if((assigned>>g&1)&&!(bm>>g&1)){P B=A;for(int j=0;j<3;j++)B=multiply(B,d+j,ys[g]);for(int j=0;j<nmon[d];j++){int x=moncap[d][j];if(!a4[x][3])B[x+375]=mod(B[x+375]-a4[ys[g]][3]*A[x]);}array<int,10>row{};for(int j=0;j<sys.n;j++)row[j]=B[TOP-fullmon[rem][j]];if(!sys.add(row,mod(1-a4[ys[g]][0]-a4[ys[g]][1]-a4[ys[g]][2]-a4[ys[g]][3])))return false;}
 // Only a bounded prefix is needed for a sound rejection. Sort by number
 // of orbit terms so the cheap independent rows are tried first.
 int n=0;for(auto&r:pr[todo]){if(n++>=32)break;if(!sys.add(profileRow(r,rem),3))return false;}return true;}
Mask linearDomain(Mask D,Sys&sys){assert(sys.n==4);for(int i=0;i<4;i++)if(sys.piv[i]){int a=0;for(int j=0;j<4;j++)a+=sys.E[i][j]*pw[j];if(!inter(D,linmask[a][sys.E[i][4]]))break;}return D;}
Mask bilinearDomain(Mask D,Sys&sys,int y){assert(sys.n==10);for(int i=0;i<10;i++)if(sys.piv[i]){int a=0;for(int j=0;j<4;j++){int b=0;for(int k=0;k<4;k++){int u=pw[j]+pw[k],l=0;while(fullmon[2][l]!=u)l++;b+=sys.E[i][l]*a4[y][k];}a+=mod(b)*pw[j];}if(!inter(D,linmask[a][sys.E[i][10]]))break;}return D;}
bool extendUpdate(const vector<int>&S,int g,int y,const vector<int>&order,array<Mask,12>&D,vector<int>&out){int v=(g+4)*625+y,z=0;vector<int>ns;++stamp;if(!stamp){fill(seenstamp,seenstamp+10000,0);++stamp;}for(int s:S)seenstamp[s]=stamp;for(int r=1;r<=num[g];r++){z=addg(z,v);for(int s:S){int t=addg(s,z);if(seenstamp[t]==stamp)continue;seenstamp[t]=stamp;for(int h:order)if(!inter(D[h],tab[h][t]))return false;ns.push_back(t);}}out=S;out.insert(out.end(),ns.begin(),ns.end());return true;}
void dfs(const vector<int>&S,const array<Mask,12>&D,const P&A,int d,int todo,int missing,int depth){nodes[depth]++;int rem=__builtin_popcount((unsigned)todo);if(!todo){covers++;Sys sys{};if(!makeSys(A,d,0,sys)){linrej[depth]++;return;}top_pass++;finish(ys,actmask);return;}
 int g=-1,best=626;for(int i=0;i<12;i++)if(todo>>i&1){int n=pop(D[i]);if(n<best){best=n;g=i;}}if(!best)return;int rest=todo^(1<<g),other=rem==2?__builtin_ctz((unsigned)rest):-1;Mask dom=D[g];Sys sys{};if(rem<=2){if(!makeSys(A,d,todo,sys)){linrej[depth]++;return;}if(rem==1){dom=linearDomain(dom,sys);if(!pop(dom))return;}}
 vector<int>order;for(int h=0;h<12;h++)if((rest|missing)>>h&1)order.push_back(h);sort(order.begin(),order.end(),[&](int a,int b){return pop(D[a])<pop(D[b]);});
 for(int k=0;k<10;k++)for(uint64_t bits=dom[k];bits;bits&=bits-1){int y=64*k+__builtin_ctzll(bits);tried[depth]++;if(!capacity(g,y)){caprej[depth]++;continue;}auto D2=D;if(rem==2){D2[other]=bilinearDomain(D2[other],sys,y);if(!pop(D2[other])){linrej[depth]++;continue;}}P B=multiply(A,d,y);bool nz=false;for(int i=0;i<nmon[d+1];i++)nz|=B[moncap[d+1][i]]!=0;if(!nz)continue;put(g,y);vector<int>S2;if(!extendUpdate(S,g,y,order,D2,S2)){domrej[depth]++;unput(g);continue;}
 // Standard relaxation at residual degree 3, with unbalanced rows
 // applied in the next node at degree two.
 if(rem==4&&!topLinear(ys,assigned,bm,3)){linrej[depth]++;unput(g);continue;}
 dfs(S2,D2,B,d+1,rest,missing,depth+1);unput(g);
 }
}
void runbasis(array<int,3>hi,int g){assigned=bm=0;ys.fill(0);fill(lmask,lmask+156,0);fill(pmask,pmask+806,0);fill(hmask,hmask+156,0);for(int j=0;j<3;j++)baseg[j]=hi[j];baseg[3]=g;for(int j=0;j<4;j++){if(!capacity(baseg[j],pw[j]))return;put(baseg[j],pw[j]);bm|=1<<baseg[j];}setupPR();array<Mask,12>D{};setupDom(D);P A{};A[0]=1;long long before=covers,oldtop=top_pass;cerr<<"START basis "<<g<<" active "<<actmask<<endl;dfs(vector<int>{0},D,A,0,actmask^bm,4095^actmask,0);cerr<<"DONE basis "<<g<<" covers "<<covers-before<<" top "<<top_pass-oldtop<<" nodes ";for(auto x:nodes)cerr<<x<<',';cerr<<" tried ";for(auto x:tried)cerr<<x<<',';cerr<<" dom ";for(auto x:domrej)cerr<<x<<',';cerr<<" lin ";for(auto x:linrej)cerr<<x<<',';cerr<<endl;}
int main(int argc,char**argv){assert(argc>=3);init();geometry();fullsetup();loadProfiles(argv[2]);ifstream in(argv[1]);string profile,s;int index;while(in>>id0>>profile>>index>>s){assert(profile=="marked_222"&&s[0]=='1');array<int,3>hi;vector<int>act;int n=0;actmask=0;for(int i=0;i<12;i++){m[i]=s[i]-'0';num[i]=2*m[i]+1-(i==0);if(m[i]==2)hi[n++]=i;else if(m[i]==1)act.push_back(i);if(m[i])actmask|=1<<i;}assert(n==3&&act.size()==7);setupReq();cerr<<"PATTERN "<<id0<<' '<<index<<' '<<s<<endl;for(int g:act)runbasis(hi,g);cerr<<"DONE PATTERN "<<id0<<" covers "<<covers<<" top "<<top_pass<<" terminal "<<terminal<<endl;if(terminal)break;}}
