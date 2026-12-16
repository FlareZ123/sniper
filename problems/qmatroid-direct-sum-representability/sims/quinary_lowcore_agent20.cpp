// Quinary completely split nonmonomial core extension exclusion.
// Exact scalar/Frobenius and swap reductions; quotient prefilter and
// PGL2(F5) ratio-orbit masks. No sampling or probabilistic acceptance.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
constexpr int Q=125,Q2=Q*Q,K=Q2*Q,G=K-1,M=G/4,ORB=16276,NEXT=31*125,WORDS=64;
using Mask=unsigned __int128;
constexpr Mask ALL=(Mask(1)<<125)-1;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],fq[Q],norm[Q],P[Q],scale[Q];
int rr[3],ss[3],lg[K],ex[G],orbit[M],canon[K];
vector<int> reps,theta_reps;
vector<pair<int,int>> planes,outerplanes,denoms;
int addE(int a,int b){int z=0,m=1;for(int i=0;i<3;i++,m*=5){z+=(a%5+b%5)%5*m;a/=5;b/=5;}return z;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int z=0,m=1;for(int i=0;i<3;i++,m*=5)z+=(c[i]%5+5)%5*m;return z;}
int powE(int a,int n){int z=1;for(;n;n>>=1,a=mu[a][a])if(n&1)z=mu[z][a];return z;}
inline int addK(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int scK(int a,int b){return mu[a%Q][b]+Q*mu[a/Q%Q][b]+Q2*mu[a/Q2][b];}
int mulK(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=ad[c[i+j]][mu[x[i]][y[j]]];for(int i=0;i<3;i++)c[i]=ad[c[i]][ad[mu[c[3]][rr[i]]][mu[c[4]][ss[i]]]];return c[0]+Q*c[1]+Q2*c[2];}
int powK(int a,int n){int z=1;for(;n;n>>=1,a=mulK(a,a))if(n&1)z=mulK(z,a);return z;}
inline int addlog(int a,int b){int z=a+b;return z>=G?z-G:z;}
inline int sublog(int a,int b){int z=a-b;return z<0?z+G:z;}
inline int prlog(int a){return a%M;}
inline int rorb(int a,int b){int d=a-b;if(d<0)d+=M;assert(d>0&&orbit[d]>=0);return orbit[d];}
int dot(int a,int b){int z=0;for(int i=0;i<3;i++){z+=(a%5)*(b%5);a/=5;b/=5;}return z%5;}
int coord(int a,int i){while(i--)a/=5;return a%5;}
void init(){
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}
 for(int a=0;a<Q;a++){ne[a]=mu[a][4];fq[a]=powE(a,5);norm[a]=powE(a,31);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);}}
 for(int a=1;a<Q;a++){int z=a;for(int s=2;s<5;s++)z=min(z,mu[a][s]);if(z==a)reps.push_back(a);}
 assert(reps.size()==31);for(int i=0;i<31;i++)for(int s=1;s<5;s++){P[mu[reps[i]][s]]=i;scale[mu[reps[i]][s]]=iv[s];}
 // Reuse the fixed cubic tower from the earlier exact census: T^3=1+7T.
 rr[0]=1;rr[1]=7;rr[2]=0;ss[0]=0;ss[1]=1;ss[2]=7;
 for(int x=0;x<Q;x++)assert(ad[mu[mu[x][x]][x]][ne[ad[1][mu[7][x]]]]!=0);
 int g=Q;for(;g<K;g++){if(powK(g,G/2)==1||powK(g,G/19)==1||powK(g,G/31)==1||powK(g,G/829)==1)continue;break;}assert(g<K);
 fill(lg,lg+K,-1);int x=1;for(int i=0;i<G;i++){assert(x&&lg[x]==-1);lg[x]=i;ex[i]=x;x=mulK(x,g);}assert(x==1);
 for(int a=1;a<K;a++)assert(lg[a]>=0);for(int a=1;a<5;a++)assert(lg[a]%M==0);
 vector<array<int,4>> gl;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if((a*d-b*c)%5){array<int,4> v{a,b,c,d};int i=0;while(!v[i])i++;if(v[i]==1)gl.push_back(v);}assert(gl.size()==120);
 fill(orbit,orbit+M,-1);int n=0;for(int x=5;x<K;x++)if(orbit[prlog(lg[x])]<0){int k=0;for(auto [a,b,c,d]:gl){int u=addK(scK(x,a),b),v=addK(scK(x,c),d);assert(u&&v);int h=prlog(sublog(lg[u],lg[v]));assert(h);if(orbit[h]<0){orbit[h]=n;k++;}else assert(orbit[h]==n);}assert(k==30);n++;}assert(n==ORB&&orbit[0]==-1);
 for(int h=1;h<M;h++)assert(orbit[h]>=0);
 for(int normal:reps){vector<int> v;for(int x:reps)if(dot(x,normal)==0)v.push_back(x);assert(v.size()==6);planes.emplace_back(v[0],v[1]);for(int d:v)denoms.emplace_back(d,d==v[0]?v[1]:v[0]);}
 for(int x:reps){int k=0;while(!coord(x,k))k++;for(int y=0;y<Q;y++)if(!coord(y,k))outerplanes.emplace_back(x,y);}
 assert(planes.size()==31&&outerplanes.size()==775&&denoms.size()==186);
 mt19937 rng(20261207);shuffle(outerplanes.begin(),outerplanes.end(),rng);
 vector<int> h;for(int x=1;x<Q;x++)if(norm[x]==1)h.push_back(x);assert(h.size()==31);
 fill(canon,canon+K,-1);for(int theta=Q;theta<K;theta++)if(canon[theta]<0){theta_reps.push_back(theta);int t=theta;for(int i=0;i<9;i++){for(int z:h){int u=scK(t,z);assert(u>=Q&&canon[u]<0);canon[u]=theta;}t=ex[(5LL*lg[t])%G];}assert(t==theta);}
 assert(theta_reps.size()==7000);for(int t=Q;t<K;t++)assert(canon[t]>=Q);
 cout<<"INIT generator="<<g<<" ratio_orbits="<<n<<" theta_core_orbits="<<theta_reps.size()<<endl;
}
int th[Q],th2,th2sc[Q],inverse_basis[3][3];
void settheta(int theta){for(int x=0;x<Q;x++)th[x]=scK(theta,x);th2=mulK(theta,theta);for(int x=0;x<Q;x++)th2sc[x]=scK(th2,x);
 int R[3][6]={{1,theta%Q,th2%Q,1,0,0},{0,theta/Q%Q,th2/Q%Q,0,1,0},{0,theta/Q2,th2/Q2,0,0,1}};
 for(int i=0;i<3;i++){int j=i;while(j<3&&!R[j][i])j++;assert(j<3);for(int k=0;k<6;k++)swap(R[i][k],R[j][k]);int z=iv[R[i][i]];for(int k=0;k<6;k++)R[i][k]=mu[R[i][k]][z];for(int j=0;j<3;j++)if(j!=i){int u=ne[R[j][i]];for(int k=0;k<6;k++)R[j][k]=ad[R[j][k]][mu[u][R[i][k]]];}}
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)inverse_basis[i][j]=R[i][j+3];
}
inline array<int,3> coords(int x){int a=x%Q,b=x/Q%Q,c=x/Q2;array<int,3> z;for(int i=0;i<3;i++)z[i]=ad[mu[a][inverse_basis[i][0]]][ad[mu[b][inverse_basis[i][1]]][mu[c][inverse_basis[i][2]]]];return z;}
struct Core{
 int a,b,c,d;int inv00,inv01,inv10,inv11;int pt[Q],pl[Q],fl[Q],offset[Q];
 Core(int a_,int b_,int c_,int d_):a(a_),b(b_),c(c_),d(d_){int delta=ad[mu[a][d]][ne[mu[b][c]]];assert(delta);int z=iv[delta];inv00=mu[d][z];inv01=mu[ne[b]][z];inv10=mu[ne[c]][z];inv11=mu[a][z];
 for(int x=0;x<Q;x++){int u=ad[mu[a][fq[x]]][mu[b][x]],v=ad[mu[c][fq[x]]][mu[d][x]];pt[x]=addK(u,th[v]);offset[x]=addK(mu[a][x],th[mu[c][x]]);if(x){assert(pt[x]);fl[x]=lg[pt[x]];pl[x]=prlog(fl[x]);}else{assert(!pt[x]);fl[x]=pl[x]=-1;}}
 }
 inline int qindex(int w)const{auto z=coords(w);if(!z[2])return -1;int u=ad[mu[inv00][z[0]]][mu[inv01][z[1]]],v=ad[mu[inv10][z[0]]][mu[inv11][z[1]]];int l=mu[ad[u][ne[fq[v]]]][scale[z[2]]];return 125*P[z[2]]+l;}
 inline int outer(int e,int l)const{return addK(th2sc[reps[e]],offset[l]);}
};
// Masks across all 31 leading directions, 125 constants per direction.
struct alignas(64) Row{Mask m[32];};
Row masks[ORB];
long long tested_theta=0,core_edges=0,skip_swap=0,a_live=0,b_live=0,b_tests=0,visits=0,witnesses=0,quotient_marks=0;
int pop(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
void make_masks(const Core&A){for(auto &r:masks)for(auto &m:r.m)m=0;
 for(auto [x,y]:planes){auto &r=masks[rorb(A.pl[x],A.pl[y])];for(int e=0;e<31;e++)r.m[e]=ALL;}
 int os[Q];for(int e=0;e<31;e++)for(int l=0;l<Q;l++){int w=A.outer(e,l);for(int y=0;y<Q;y++)os[y]=prlog(lg[addK(w,A.pt[y])]);Mask bit=Mask(1)<<l;for(auto [x,y]:outerplanes)masks[rorb(os[y],A.pl[x])].m[e]|=bit;}
}
// All extensions B that survive against A0. For each A0 plane, each
// denominator d and a complement c, mark (c/d)B0 modulo B0.
int filter(const Core&A,const Core&B,bool live[NEXT]){fill(live,live+NEXT,true);for(auto [d,c]:denoms){int r=sublog(A.fl[c],A.fl[d]);for(int y:reps){int w=ex[addlog(r,B.fl[y])];int i=B.qindex(w);if(i>=0){live[i]=false;quotient_marks++;}}}return count(live,live+NEXT,true);}
void verify_filter(const Core&A,const Core&B,const bool live[NEXT]){bool cor[ORB]={};for(auto [x,y]:planes)cor[rorb(A.pl[x],A.pl[y])]=true;for(auto [x,y]:planes)assert(!cor[rorb(B.pl[x],B.pl[y])]);for(int e=0;e<31;e++)for(int l=0;l<Q;l++){int w=B.outer(e,l);bool ok=true;int os[Q];for(int y=0;y<Q;y++)os[y]=prlog(lg[addK(w,B.pt[y])]);for(auto [x,y]:outerplanes)if(cor[rorb(B.pl[x],os[y])]){ok=false;break;}assert(ok==live[125*e+l]);}}
void direct(const Core&A,const Core&B,int ae,int al,int be,int bl){vector<int>a,b;for(int x:reps){a.push_back(A.pl[x]);b.push_back(B.pl[x]);}for(int x=0;x<Q;x++){a.push_back(prlog(lg[addK(A.outer(ae,al),A.pt[x])]));b.push_back(prlog(lg[addK(B.outer(be,bl),B.pt[x])]));}vector<int>p;for(int x:a)for(int y:b){int z=x+y;if(z>=M)z-=M;p.push_back(z);}sort(p.begin(),p.end());assert(p.size()==24336&&adjacent_find(p.begin(),p.end())==p.end());}
// Precompute active leading rows; compact each B extension's mask as
// lanes die.  No false eliminations: every clearing orbit is a ratio
// belonging to both actual four-spaces.
void test_edge(const Core&A,const Core&B,int theta,int family,bool verify){
 Mask active[31];fill(active,active+31,ALL);
 for(auto [x,y]:planes){auto &r=masks[rorb(B.pl[x],B.pl[y])];for(int e=0;e<31;e++)active[e]&=~r.m[e];}
 int ae0[31],na=0,ac=0;for(int e=0;e<31;e++)if(active[e]){ae0[na++]=e;ac+=pop(active[e]);}core_edges++;a_live+=ac;if(!ac)return;
 bool live[NEXT];int bc=filter(A,B,live);b_live+=bc;
 if(verify){verify_filter(A,B,live);bool x[NEXT];int av=filter(B,A,x);assert(av==ac);for(int e=0;e<31;e++)for(int l=0;l<Q;l++)assert(x[e*125+l]==bool((active[e]>>l)&1));}
 for(int i=0;i<NEXT;i++)if(live[i]){b_tests++;int be=i/125,bl=i%125,w=B.outer(be,bl),os[Q];for(int y=0;y<Q;y++)os[y]=prlog(lg[addK(w,B.pt[y])]);
  Mask left[31];int ids[31];for(int t=0;t<na;t++){ids[t]=ae0[t];left[t]=active[ids[t]];}int n=na;
  for(auto [x,y]:outerplanes){const Row&r=masks[rorb(B.pl[x],os[y])];int j=0;for(int t=0;t<n;t++){Mask z=left[t]&~r.m[ids[t]];if(z){ids[j]=ids[t];left[j]=z;j++;}}n=j;visits++;if(!n)break;}
  for(int j=0;j<n;j++)for(int al=0;al<Q;al++)if((left[j]>>al)&1){direct(A,B,ids[j],al,be,bl);witnesses++;cout<<"WITNESS theta="<<theta<<" family="<<family<<" a="<<B.a<<" c="<<B.c<<" d="<<B.d<<" ae="<<ids[j]<<" al="<<al<<" be="<<be<<" bl="<<bl<<endl;}
 }
}
// Four types suffice under swap, with 31 norm-one possibilities each.
// Self-inverse types may further skip reversed canonical core orbits.
const array<array<int,3>,4> types{{{3,4,1},{2,2,3},{4,3,1},{2,1,2}}};
void process(int theta,bool verify,int family_limit){settheta(theta);Core A(1,0,0,1);make_masks(A);
 for(int i=0;i<family_limit;i++){auto [a0,c,d0]=types[i];for(int a=1;a<Q;a++)if(norm[a]==norm[a0]){int d=mu[mu[mu[a0][d0]][iv[a]]][1];assert(mu[a][d]==mu[a0][d0]);Core B(a,1,c,d);
  int t=ex[sublog(lg[addK(1,th[d])],lg[addK(a,th[c])])];assert(t>=Q);
  if((i==1||i==2)&&canon[t]<theta){skip_swap++;continue;}
  test_edge(A,B,theta,i,verify&&a==a0);
 }}tested_theta++;
}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):1,nf=argc>3?atoi(argv[3]):4;assert(0<=lo&&lo<hi&&hi<=7000&&nf>=1&&nf<=4);auto start=chrono::steady_clock::now();for(int i=lo;i<hi;i++){process(theta_reps[i],i==lo,nf);if(i==lo||(i-lo+1)%10==0||i+1==hi)cout<<"PROGRESS "<<lo<<":"<<hi<<" i="<<i<<" theta="<<tested_theta<<" edges="<<core_edges<<" skip="<<skip_swap<<" a_live="<<a_live<<" b_live="<<b_live<<" b_tests="<<b_tests<<" visits="<<visits<<" marks="<<quotient_marks<<" witnesses="<<witnesses<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}assert(tested_theta==hi-lo&&core_edges+skip_swap==tested_theta*31*nf&&b_tests==b_live);cout<<"TOTAL "<<lo<<":"<<hi<<" theta="<<tested_theta<<" edges="<<core_edges<<" skip="<<skip_swap<<" a_live="<<a_live<<" b_live="<<b_live<<" b_tests="<<b_tests<<" visits="<<visits<<" marks="<<quotient_marks<<" witnesses="<<witnesses<<endl;}
